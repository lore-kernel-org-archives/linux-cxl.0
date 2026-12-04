Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388866;
	b=RYzy2jePPWC+AZiZ6LCwILp5PXq0FsxLN3rxcQEyfzjsiK20rFotn3vBYKVbmjKnxQyY
	 rPaH3mIXV3GTvY0BtrrVAILt2rVeCjWjRH06L3nDhNTVttwd5xCl844KC9Alilu4c0ivz
	 JyqjivZum4HELi90QniqmnS9kgecpRxk/ZKX38E6qAg+F1uNcEDrazSOkPU82Z0ohM6Ps
	 pGchuc8vzuAuOlmv/5c45Xu4++OtuRNxOTj6bbUkwPwE4G8hUN02SGjeTdzt3I3gDOCBP
	 e06cwJD1DZggk0X13blXAPwO0ihpWR/GVZBqocLAoIr6HmeP8wBc+WdnR1SLmpXgV4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388866;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=MUxWP6srNddUi88RojYz7R6iK56Etq721QTpLcDbnVI=;
	b=icM/MDRIPTyg+gvzakXBAlMYlTydrqkzsrf7bXyNksOI5xsyXlipgI7Cu0uFNeb0xHt1
	 j9zG3H2sLRbu+c3qdoDv/8+Lc2EHgGMr1rFlMJrTA6g+1au6R4laL6DrlM751rl5JD6gr
	 kIDhuyXpzcfDZpHB8gVTIHeDJI83oM6BGK3M6OOx/+w5Jwv06IDRvthohTuT4a0WLQPWu
	 jQMgf9FImHCquw48UKpbYzefMSxaKu5DxMhTxglqJMObD8z0axyMeOQgdc/RBKahW0HNu
	 U6aHhFZONBDbWWIFgj0rU6dIAg3Y+1d/4fnIsgzl80D5Jm/bDuvIa7eLs2CyPVvdMtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k0RQlbKq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7432E606A32D;
	Fri,  4 Dec 2026 12:54:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k0RQlbKq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB15D1F0092C;
	Fri,  4 Dec 2026 12:54:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388866;
	bh=MUxWP6srNddUi88RojYz7R6iK56Etq721QTpLcDbnVI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=k0RQlbKqdI4rIJuXg7ro/bbxnE5hng0i8gatlPQIefa0V5lXv6of5SLVGsfxuvxRG
	 l/sfFVek9oteEUjogDlchWCgP/EZV4K8wMyrMsidIoy370pIO5a4dvh00v/RBZ+flX
	 ufVj0Tt9dfPsR5/RMtJvzQx6eUULvSHIyjDiIIPt/SlTeKkyyDx2KxXEW3F7/4O3BN
	 0NeemNYL8Z6RM6YpA05X/qaljy/pNsw3gMO4y2IaeaO9krnE6vtvhidhLxq8K39KFb
	 wlfhFd5r1suGgaTSKvmohiz4enEwUg9jm0hkk5WT+wAxVkWALm5WylE+ovuHX4AkV4
	 aumsloqCsqS8w==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:50:04 +0100
Subject: [PATCH v2 13/31] mm/khugepaged: stop MADV_COLLAPSE on a fatal
 signal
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
Message-Id: <20261204-fixes_core_3-v2-13-9aad65727632@kernel.org>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
In-Reply-To: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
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
 Chris Mason <mason@kernel.org>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1692; i=david@kernel.org;
 h=from:subject:message-id; bh=YymgsucDoxzvPrOGwl2IEtBsZNClnTXE2aKoSzlIW/w=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtv1/7X/hv+isgzcP3L/YZuvK37HuofCvSqMT+pfjO
 GN5dvW0d5SyMIhxMMiKKbIEBd83ePlyXW21Gx8zzBxWJpAhDFycAjCRtU8ZGRZyLrul94YlR0rT
 6FDEw3OtejevcHw9y/7teaP/3BerbPcz/Hd8dVrr1dIfP79OSX15d5fd2X77sGJrhVSflA2ndl0
 WNuEBAA==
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
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Acked-by: Zi Yan <ziy@nvidia.com>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Reviewed-by: Dev Jain <dev.jain@arm.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/khugepaged.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index de00e0d2a6d5f..1c9fb79abd627 100644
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
@@ -3368,6 +3369,9 @@ int madvise_collapse(struct vm_area_struct *vma, unsigned long start,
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

