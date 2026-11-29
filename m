Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795946951;
	b=5uGi3Ke9tpxPMkK+ER8dwVnMaPrEca2Db9rXm3P/4J7/ylgk5863em3+RXXnp8sZIgId
	 JyYUQItnQ0fZG00ZQUYYvPFLwitCAmpCV2shpMQ0XVJJduUmoy7yJ1K3HWQCI9XoWAdn4
	 cWN6t5zfLj3lJ7T1w7Uwgot0cez1hLh0jaQd88mpfc6ivzAanRTmBpbPMPiSK/zjHT002
	 IZjNlQURUJN6scSKEi92H0pWw1hc/cBMf9cCufEE8DbhGQNz7DiTb8ipNr9gjkx0Mto7F
	 MSqdZcMuknTMQBkzhcfm2NcKgSDsaZBPyfSa2UyFvUOTaz1sUiKxgy7h7xIrd92flKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795946951;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qbCQ5R6PbV/EsJLtswhQf92fs5tltMDUfu4hdVUAz5w=;
	b=H4hAeuSIuTbz/0o/yTui6lO31Gwx8+XljI3BPoaCNO7BxqkSSbg2S0T8ajYRwle63xQJ
	 LDlvD0Qm8xxyDC2WZ+9Co5JXUP0AxPNfWdSESKdF25IZgaSuQx1kknDg/LBf2OJAZZwS6
	 fw8Q+D7enLlLuLWut3JLk8nzQn26WiM6I37dvLB67lart0ybo6Tahl0ZanyPeRgGBWdz7
	 YJg1X2/cibf7KEAyZd/t54iczrJbVUvzH/x38SJ/TjmO951vlBH1vh4GP65/0zNbt2eei
	 +vI9D2iB7HXS0cfKYkjmNWP+oAnOerrtz3DSFYfGUUez4pjmJFd8jxZFuHO4VcxSJqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8udjvDS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92835606A323;
	Sun, 29 Nov 2026 10:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8udjvDS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C70F01F0093B;
	Sun, 29 Nov 2026 10:08:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795946950;
	bh=qbCQ5R6PbV/EsJLtswhQf92fs5tltMDUfu4hdVUAz5w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=A8udjvDSzcKbNuRJoLshJEgChVlZlLfn6UC6VxgBdbO1YxlSPmWhAfPmYUzDrkE7K
	 Qfv1fJ6JnyqNw5skJAYb8C+L5zPzkdzi7cuRX8sSU4NSb+M1xnKm2tsDoIn0JIiHdq
	 4JwcT3Tb7bIdpXaBuhcr6zuDM2KzSByk6duWICrpWzhVoWwSJSFMUcjxLDLina6JXM
	 llCwwkhzHtqiwZPVMeTU9DzX0ItUczIiKqmzwZpPMq6IOR78Q51ki6fCD2dr52exXa
	 EoN2dHX+naAJmlK+XPyBOWeaAK4NZ83iS13YznVcRakJ33YqUsrLc2d7MUm37+jbjB
	 +8LlaYZjWNYHw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:38 +0100
Subject: [PATCH 07/32] mm/khugepaged: check the VMA before walking page
 tables when collapsing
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
Message-Id: <20261129-fixes_core_3-v1-7-f66094116801@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2939; i=david@kernel.org;
 h=from:subject:message-id; bh=v18LjUKX2xXVMC/ffVr+r77098g5DslESQaba6SkGTk=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f2ovu7ebtW/+KbvAEK6wuqgs8+QvmuE/3385dXLmz
 euuiYZfOkpZGMQ4GGTFFFmCgu8bvHy5rrbajY8ZZg4rE8gQBi5OAZjIAlOGP3zKHFycwty+33rm
 iQQUvYxLW9nNVNKxXH596pHDvQ3XAxkZHtW5xBR3SJ6fz5pQrz7d1U0jk3dWN28A85erP6LZzIW
 5AA==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

MADV_COLLAPSE and khugepaged can end up traversing page tables of a VMA
through find_pmd_or_thp_or_none() before verifying that the VMA is still
as expected.

Calling find_pmd_or_thp_or_none() on a mapping with PUDs
(hugetlb/dax/PFNMAP) is invalid, as it treats every present PUD entry as
a pointer to a PMD table.

Consequently, we can end up interpreting the memory mapped by a PUD leaf
as a PMD table.

Let's fix it by performing the thp_vma_allowable_order() check before
the page table walk.

Further, let's also make find_pmd_or_thp_or_none() harder to get wrong
by rejecting any pgd/p4d/pud leaves.

This has high urgency, as unprivileged users can trigger it, although
getting relevant PUD mappings (e.g., hugetlb) should be rather uncommon
in most setups.

Fixes: 58ac9a8993a1 ("mm/khugepaged: attempt to map file/shmem-backed pte-mapped THPs by pmds")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/khugepaged.c | 10 +++++-----
 mm/rmap.c       |  6 +++---
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index 93d4a6f159e81..b133c378dac72 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -1894,11 +1894,6 @@ static enum scan_result try_collapse_pte_mapped_thp(struct mm_struct *mm, unsign
 	    !range_in_vma(vma, haddr, haddr + HPAGE_PMD_SIZE))
 		return SCAN_VMA_CHECK;
 
-	/* Fast check before locking page if already PMD-mapped */
-	result = find_pmd_or_thp_or_none(mm, haddr, &pmd);
-	if (result == SCAN_PMD_MAPPED)
-		return result;
-
 	/*
 	 * If we are here, we've succeeded in replacing all the native pages
 	 * in the page cache with a single hugepage. If a mm were to fault-in
@@ -1909,6 +1904,11 @@ static enum scan_result try_collapse_pte_mapped_thp(struct mm_struct *mm, unsign
 	if (!thp_vma_allowable_order(vma, vma->vm_flags, TVA_FORCED_COLLAPSE, PMD_ORDER))
 		return SCAN_VMA_CHECK;
 
+	/* Quick check if already PMD-mapped before locking the folio. */
+	result = find_pmd_or_thp_or_none(mm, haddr, &pmd);
+	if (result == SCAN_PMD_MAPPED)
+		return result;
+
 	/*
 	 * Keep pmd pgtable while the uffd bit is in use; see comment in
 	 * retract_page_tables().
diff --git a/mm/rmap.c b/mm/rmap.c
index 81a97b94ca4b9..e7e2a0df1780b 100644
--- a/mm/rmap.c
+++ b/mm/rmap.c
@@ -883,15 +883,15 @@ pmd_t *mm_find_pmd(struct mm_struct *mm, unsigned long address)
 	pmd_t *pmd = NULL;
 
 	pgd = pgd_offset(mm, address);
-	if (!pgd_present(*pgd))
+	if (!pgd_present(*pgd) || pgd_leaf(*pgd))
 		goto out;
 
 	p4d = p4d_offset(pgd, address);
-	if (!p4d_present(*p4d))
+	if (!p4d_present(*p4d) || p4d_leaf(*p4d))
 		goto out;
 
 	pud = pud_offset(p4d, address);
-	if (!pud_present(*pud))
+	if (!pud_present(*pud) || pud_leaf(*pud))
 		goto out;
 
 	pmd = pmd_offset(pud, address);

-- 
2.56.1

