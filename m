Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388810;
	b=pxKs5I6t7R+MpgXNZUtVF8zqVg5hh5FDWC3kl5tr9JYlgU9RtHtRPZTk18T5J3tt6JyH
	 lKVA0OGrOtHqzmvrRLSU1S5/VP/LpYothI7hd5rRbe1jH6Kw13VhXDxXWieMqFzik9srv
	 HYf8Ks8u44JQBARHF1ZSPgA0+yiqQFPSk8lKo63m8f88MfiSxx4Fxy7rMJ5ULbcMiUB9l
	 g1/qTFvpB4p3S14yQkky2Z1a6AnpBXR1SAyfmCo5twuTsoiVzBVr6Y9v3z2aaRx1nM2Cf
	 HuuSKDbXdbM3UcAf71NeYZY148htLiY7hrQTC0rH7HC0syWIdVoCBjanWyG+ujf+6kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388810;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=sIsTS3wSSSG+s2og7yKelBBEPzh7yD1TvuEQZrdRfyo=;
	b=IMCh45W23pQUxhLTvtuLjCpc5863P5bqjbm8UI5+lF2u/O/TV/3HViDekHZY8daDCMmt
	 BbizjabTcVZb6Z+yD22Rl203VzFoMKKvciD65rrEHGf4Sq3c6tMLAMvxPdjKbK9f2WDMQ
	 c4qb+mP0Pcxkv0ydWgVIp9LVl/HqOqjon87MbSszmV54k5pqugo08/hMXIM9ybglLgSqA
	 5gc9Zq+oynE6vHzU/OTfr2QY6b8FwuOg5cpoukD7RRyNJQKdcYz0W98YnoNRkP5fX6bai
	 DtbghhSFPodmq6kbr4i+YxXruR4OdiqsMGwUep4/mqKsX5uXHUdYMdX+ujgW9H1Nwww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kvW1LWZF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF92C606A32C;
	Fri,  4 Dec 2026 12:53:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kvW1LWZF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 473251F00939;
	Fri,  4 Dec 2026 12:53:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388809;
	bh=sIsTS3wSSSG+s2og7yKelBBEPzh7yD1TvuEQZrdRfyo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=kvW1LWZF8HFIFVhvHFVk2jyE3Nlj5Y/32qv0tMYp1Pi7rgTZ8dL8M8jfNQ1sDW/I3
	 ZDf7iS7ldg37FzKGByDMi5M4eWgCOF5HYxZ7RBiMP6NPnrbfraDee0rEbqhkl/ainx
	 YjdlcZfZZOFCb0JdoJW/xudIOKhizbhNXID3NBJHJ2BmuWOCmA+EA7gOKBLKWWn62X
	 AgwfSuzNDLfPyD18r3kDzykCljyT7R8U3PLiIWoAz5gdBozytxVv2zu9moikv91WJw
	 k7HxMMmWzTwthbqRwJYGmPNVrUHZiqFH7syZRjdADY6QkPUF3RPQl0R4gXFARyG8YX
	 XFmBhfw+srGPg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:50:01 +0100
Subject: [PATCH v2 10/31] mm/khugepaged: don't wait for userfaultfd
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
Message-Id: <20261204-fixes_core_3-v2-10-9aad65727632@kernel.org>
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
 "David Hildenbrand (Arm)" <david@kernel.org>, stable@vger.kernel.org, 
 Chris Mason <mason@kernel.org>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1549; i=david@kernel.org;
 h=from:subject:message-id; bh=PSZSMzuyIDKA55xtNsfn/CqOJvdtd82MsvqjLD2jaVg=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtv1fe1VnrotbTHbhspP9h26XaZXLhH01C6j/xnJkB
 vuWehXGjlIWBjEOBlkxRZag4PsGL1+uq61242OGmcPKBDKEgYtTACZiMoWRYc2FnTZ3Pyydtyb7
 gMMD9st/c15d8Yy85qCu8000fMmhnfMYGabWTFykHm/UfL9LIp1Xc645V33ICU+OB7wBMnFsgmH
 rOQE=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

khugepaged and MADV_COLLAPSE can end up triggering userfaultfd faults if
MADV_DONTNEED + UFFDIO_WRITEPROTECT races with collapse on a VMA
registered for both MISSING and WP mode. The fault flags are
FAULT_FLAG_ALLOW_RETRY alone, so handle_userfault() sleeps in
TASK_UNINTERRUPTIBLE.

Consequently, khugepaged or the MADV_COLLAPSE caller can sleep forever,
if user space never resolves the fault.

Let's fix it by rejecting anything non-present that is uffd related by
checking pte_swp_uffd_any(), just like in collapse_scan_anon().

This has medium urgency, as unprivileged users can make khugepaged sleep
forever.

Fixes: 2bad466cc9d9 ("mm/uffd: UFFD_FEATURE_WP_UNPOPULATED")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/khugepaged.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index 1c439b88879d3..2e8e5b94ce8fc 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -1185,6 +1185,13 @@ static enum scan_result __collapse_huge_page_swapin(struct mm_struct *mm,
 			goto out;
 		}
 
+		if (pte_swp_uffd_any(vmf.orig_pte)) {
+			pte_unmap(pte);
+			mmap_read_unlock(mm);
+			result = SCAN_PTE_UFFD;
+			goto out;
+		}
+
 		vmf.pte = pte;
 		vmf.ptl = ptl;
 		ret = do_swap_page(&vmf);

-- 
2.56.1

