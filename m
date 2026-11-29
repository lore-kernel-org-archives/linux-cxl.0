Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795947121;
	b=Fij0LL9n/0sODe4CN0DT5EjUCzYxykTIqHbjk1vq77EpazFz4IkqHK/ScT+ExyLzgori
	 0+oLQFRexsFnLpDTPNXWrZgAwfUDCDcpJ+o+cWs4bAD6v5SSmP/rOMbOV7vrk7rwU1Fmc
	 XkJKnyCgnvpZxD3ZMGmJp+IDdHuDUUtvc02LudfuGk8WLn7gHaCm357Uj569E6Fk+EgoN
	 Ro6Mz+nCsFj4p5HMphqq1NrBYidq7P+70WUdXTPtioYYHD/JphyWlJ8ic7zCZ8izELRSQ
	 0RFEInJ3gPyFRYgYskM3zCyAyNthPvk29a0shoeaIuXcgKx6dgMOgrhCi7KR1LF6emg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795947121;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fCR6fS/9Y7qQo9I0JsECFDTPN4KqQMkt1bgO0Jnpov8=;
	b=UIqr5rX0bbGK8Bp3dAJQKi82Tlf6J8x8M5WfYo6hRXMUq3Nc73SA+8FIYoQIQhyZKJZv
	 OcQA230OMy5hja23hd0Q1iw1Y0DDqvsFS/FH0Si5dXKrd3+3K34bu2VAdHZ6XbxgBk2vE
	 oXp28PB8Rke1PIcJkwluZckY7gZnQBPEAKInk4kAFK38eNovH2rk8U8YAKO4a8wjPt6Wk
	 9BmBDYTI/lBuXzbtcM+Y/lWiBKuiL7Rs0HZWHo0iNkzgrp71bCRzxQnihzU3tUpCQ6PcG
	 mQMd0fsvY4P5mxTGn5N1vTHjzmuTOfF6oWA0xBAIzb+qWX2fHCweupOAYLpPA0qo86Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ss5R7G5Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B1CD606A31C;
	Sun, 29 Nov 2026 10:12:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ss5R7G5Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDF411F000C1;
	Sun, 29 Nov 2026 10:11:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795947120;
	bh=fCR6fS/9Y7qQo9I0JsECFDTPN4KqQMkt1bgO0Jnpov8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Ss5R7G5ZROnXEVKVYTdlI36XLTia5qQb4MnpQHHeGjO5Ev5wLHwfSSG/FIU30+SpT
	 wU0TpAsBWzeIwrDZ2r2S4nYCn0fszXDx7nUp3SzneTygXBv/Orzne63HOnuwoXmWXX
	 QnA2JFYOiOvGW2rKIsH0aitlWOqkZ8XI4Dv/p6o9tNomuqUB4hZsDhphDZVRQL1YQs
	 XYZgbRaZ6OIy7eo+IK/px8V7gSqN96lm4ixJOCF5eu3pGMlsxj/vOd4PdUNRfZkc8Z
	 kiUcTqGn1q/mdFBOPTOc891PMmFNbR8NBGLJrSWWljxGv/rQIa+8y1/6OGa932aK+A
	 BzCDH95kIczOQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:47 +0100
Subject: [PATCH 16/32] mm/memory: don't clear a PUD leaf as bad in a zap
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
Message-Id: <20261129-fixes_core_3-v1-16-f66094116801@kernel.org>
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
 "David Hildenbrand (Arm)" <david@kernel.org>, stable@vger.kernel.org, 
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3153; i=david@kernel.org;
 h=from:subject:message-id; bh=tw6Hu2YOA/LjUWBgVDflzZMkDhW1sm1csIu0xTFNfb0=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f+ruS8hdUGu3be1sk91aT4xWMGgs1nUqebJ/w9O9O
 aIVXnGyHaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEzE/hAjw6v6+1uWad1SefLY
 bKny/B9vWiyLI19L/wvyOb5y/5/Fl6IZ/gd8+3D3xLqa645vCuR/dp4/Ia/6Y1fN/sfnJsR3/RT
 +q8IGAA==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

A zap can race with a page fault that installs a PUD leaf, for example
with device-dax or VFIO huge pfnmaps: MADV_DONTNEED only holds the VMA
lock in read mode, and unmap_mapping_range() only the i_mmap_rwsem in
read mode.

zap_pud_range() reads the PUD entry multiple times without holding the
PUD lock. If it first observes an empty entry, but a concurrent fault
installs a leaf before pud_none_or_clear_bad(), pud_bad() will be true
for the leaf, and pud_clear_bad() will clear it:

    zap_pud_range()                   __handle_mm_fault()
    ===============                   ===================
    pud_trans_huge(*pud) is false
                                      create_huge_pud()
                                        insert_pud()
                                          set_pud_at()
    pud_none_or_clear_bad()
      pud_bad(*pud) is true
      pud_clear_bad()

Consequently, this leaves a stale TLB entry behind, leaks the folio
reference, etc. Worse, a concurrent zap_huge_pud() or __split_huge_pud()
can then read the cleared entry, and drop the mapcount and a reference
of an unrelated folio.

Let's fix it by reading the PUD entry once, and by reading it again only
after we split the leaf or failed to zap it. Skip a PUD leaf just like an
empty entry.

Note that, in contrast to zap_pmd_range(), there is no need to retry if
we find a PUD leaf after we split the leaf or failed to zap it: there is
no collapse that could move mapped PTEs into a PUD leaf, so such a leaf
was installed by a concurrent fault.

Keep falling through after splitting a PUD leaf, so we would zap any
page table that a split might install in the future.

This has medium urgency, as it can result in a use-after-free, but
requires PUD mappings, such as device-dax or VFIO huge pfnmaps.

Fixes: a00cc7d9dd93 ("mm, x86: add support for PUD-sized transparent hugepages")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/memory.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/mm/memory.c b/mm/memory.c
index dfa307a9228c1..1bc450cc359ca 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -2144,21 +2144,27 @@ static inline unsigned long zap_pud_range(struct mmu_gather *tlb,
 				unsigned long addr, unsigned long end,
 				struct zap_details *details)
 {
-	pud_t *pud;
+	pud_t *pud, pudval;
 	unsigned long next;
 
 	pud = pud_offset(p4d, addr);
 	do {
 		next = pud_addr_end(addr, end);
-		if (pud_trans_huge(*pud)) {
+		pudval = pudp_get(pud);
+		if (pud_trans_huge(pudval)) {
 			if (next - addr != HPAGE_PUD_SIZE)
 				split_huge_pud(vma, pud, addr);
 			else if (zap_huge_pud(tlb, vma, pud, addr))
 				goto next;
+			pudval = pudp_get(pud);
 			/* fall through */
 		}
-		if (pud_none_or_clear_bad(pud))
+		if (pud_none(pudval) || pud_trans_huge(pudval))
 			continue;
+		if (unlikely(pud_bad(pudval))) {
+			pud_clear_bad(pud);
+			continue;
+		}
 		next = zap_pmd_range(tlb, vma, pud, addr, next, details);
 next:
 		cond_resched();

-- 
2.56.1

