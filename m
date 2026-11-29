Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795947066;
	b=iGQTxzfhWuWNefZ9+jXDRnceJHydSE+wnB2N7YckCj+pCLN+YFj8Lz7hDmszHOVYVZjH
	 11H31U+SuoX5OJ5oHo6pHflCsfLmRNcu+Jgy+0Q6u8bh3hvaXnS7D8VBTTch4ftw/YTQZ
	 K2n0axDRMYWhfayZrtQGwM3KjWOIOca1YElR0vYFkLSSWDAc8+hR6T3Baelk1OWkXcs9v
	 jT7uZvpg1JeeCAi3XQ+3I7HcOvyyOcLHlDIXoUHNkldBLqXfGZrCUqr9AywrPUspYtmoI
	 54O3/OvU0dMKUmg/HGkhxiXk7/lNo9cVYsrO2HNIhCFszTH4oc6aUBLeEp2ExdebUwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795947066;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Wh87nwZkwpJcj4KDbv6vc5kzXHHIsX1M2GsogV+KzEA=;
	b=auuW5cLwRpG8tfgtnX5ZC30vBWYPTNr92EVeQ093aEeIFNhCzUKjyuAxihM8yA7Woq7q
	 r6b9ixQpDtYjJyaRP/L74vDbE0jhtXrD0blbFhTUrMcEKSPuWxpNp230LrSnf8tg7p7bz
	 WW+aheNO+ml6WPBHs3lpEL4CU6+KxxyKeAnmoSQhf6VY6sT7x1FE/d/TxO9iOzps8QPhr
	 YQSnhU3sg1J1xDFyMAArK6+gVjyFAJB06bRHVOrfF5g9kwZwfAVbo4i2Hgc1AMMDUmj6I
	 jJZq2xQ9GO+R2Os4J8zlZM2ltA+EDiMuAwKU/nzTbIEQFhOwQMZV4QkcovOofJpdSfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGdeC9U8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59052606A323;
	Sun, 29 Nov 2026 10:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGdeC9U8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8403D1F000C1;
	Sun, 29 Nov 2026 10:10:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795947065;
	bh=Wh87nwZkwpJcj4KDbv6vc5kzXHHIsX1M2GsogV+KzEA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ZGdeC9U8Nfm6StKwNUzD1745DeFeTC3QPpVovl6BNJilSaClPXdr036sTmgt8CWsu
	 RzJtD3BjPgLoxDymznpKKEQcxSkEAJ0DjpUBJknQSjaSFteXs2in2g2x/hfPEdM+X0
	 6WPpmUu5ELM8ezPXNY4xZ2sETQg3k54hPmM+9iNSLQwuMVgIOnpQAEGM5N2zQoFDRV
	 hiFj8NIcrxvf1Zr9BWSfz2ru3aY9LPDIRYIiuifNo4GFSRPZzr8YMMrVCD0yTA3EJu
	 0zNuTwdJpocgNq0E63AJoDjKWLsiGjgxQtUaKNjL46poJsa7gQGJlM6KxDFZXPwtXo
	 690J+r4qTzawA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:44 +0100
Subject: [PATCH 13/32] mm/khugepaged: stop MADV_COLLAPSE on a fatal signal
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-fixes_core_3-v1-13-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
To: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, 
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
 David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1389; i=david@kernel.org;
 h=from:subject:message-id; bh=j81L+An2B8yd139ANTOr7uFvofZ1EiTyQviJux/soCM=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f+pYHp9QddJ5+hQTjYYyZ5kEf6MPD9TVkrok6kSm3
 FW3My/vKGVhEONgkBVTZAkKvm/w8uW62mo3PmaYOaxMIEMYuDgFYCKlfxkZzv++9/aRdtcHp8Kq
 QoHXQm15BotK5u24zmGqx6V060/LDIbfLJrzhM8ucLtppsixsObF6n1525YdOm8aIeIX3Jcc3WL
 ODQA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

A task that gets a fatal signal during MADV_COLLAPSE keeps collapsing
the rest of the range. Consequently, the exit of the task can be delayed
for a while for a large range.

Let's fix it by checking for a fatal signal before each PMD, simply
breaking out of the loop. User space will never see the return value,
so no need to return -EINTR.

This has low urgency, as it only delays the exit of the task. No need to
CC stable.

Fixes: 7d8faaf15545 ("mm/madvise: introduce MADV_COLLAPSE sync hugepage collapse")
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/khugepaged.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index 091e4136ba037..0495fb1a9e31c 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -4,6 +4,7 @@
 #include <linux/mm.h>
 #include <linux/sched.h>
 #include <linux/sched/mm.h>
+#include <linux/sched/signal.h>
 #include <linux/mmu_notifier.h>
 #include <linux/rmap.h>
 #include <linux/swap.h>
@@ -3372,6 +3373,9 @@ int madvise_collapse(struct vm_area_struct *vma, unsigned long start,
 	for (addr = hstart; addr < hend; addr += HPAGE_PMD_SIZE) {
 		enum scan_result result = SCAN_FAIL;
 
+		if (fatal_signal_pending(current))
+			break;
+
 		if (mmap_unlocked) {
 			cond_resched();
 			mmap_read_lock(mm);

-- 
2.56.1

