Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504585;
	b=I0CojKpwuDGn7GvTQZMaI9xVARHyXcoikt1m0MbjOIU3gsGBhAAeEJmyrC5Rt9ghqxU5
	 QZVDtyNK/LZcMrrjNu/hxLZO/b8kftIAtnGPXKl5gl+cT6+krgooGGYvFU10z/crLkRvO
	 l6Lwf1m+85Rphrq8U/UsSEuI3UNPa44oNgSMPVa8I0tdzYy+iTL3W/jG2LMSuM6EqHeTb
	 tx6QPwKk9JRp7oT5tfy/YuPCDmKdj69Ql26rJRMxMbHTN4ymegfSPqvxOMNVjEDEkfZ3y
	 hIk5byNoScviDIzbotjjlxkk8jB02zQvwNHC/j2VcyxUw3gQn9zLw0L5wOpec9qMjVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504585;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=f2dzRn+B0xPIM3iaxroLUEZT4pb666DT4zmkVyZyIis=;
	b=RFUJLHD4jQ/RFQW2La7qi4XWWGDgQcNavQ+UaN5UP7yLtiJEB+w/CwWhacg+jj424Mml
	 elxvixyzqD4l2z4N5t3Lig0u98QLYkNkJTuibD57nI59uOiJy4v+wSGN40tA5eNCtGW4C
	 uDW6pBcdzaxg+iqKy9A81RlBForg1SscutQo93ZWWgOiHVynRQTqAwKFSqhQr8fUA8+4E
	 5j1ngdqCd52B1jC6Rwr3v7j8USe25vn/0z/VvKJ/q9CEk4now+sV2s5ZN+liElRQm+THM
	 eS3Xy2Ms7BqQJyy38qoFwGo/05vDcDF6oKamfSXDuP8FaTRIiaDGVTH8zq+RGJmqtBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=iTMf0R2i;
	arc=none smtp.remote-ip=203.254.224.33
Received: from mailout3.samsung.com (mailout3.samsung.com [203.254.224.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65298606A329
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 10:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65298606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=iTMf0R2i
Received: from epcas5p2.samsung.com (unknown [182.195.41.40])
	by mailout3.samsung.com (KnoxPortal) with ESMTP id 20261217104942epoutp036d98e084a886e20f400d31bcedccb2f3~yBOT7-m8z0371803718epoutp03f
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 10:49:42 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout3.samsung.com 20261217104942epoutp036d98e084a886e20f400d31bcedccb2f3~yBOT7-m8z0371803718epoutp03f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797504582;
	bh=f2dzRn+B0xPIM3iaxroLUEZT4pb666DT4zmkVyZyIis=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=iTMf0R2iC5XTCZb0ZTbah/52/EObn4VGyFC/4qSAFScSIlkkNsAZtNMrU9FlQQfeP
	 RBwFY4Mu983lD74bdRFipKQZwHJzwjAbhPJQpVh8Bs0PI4F13+kfKMSp3dHsTRz7xl
	 X+oyGZtqK0hA/Ylr9x81508sA3YxW3YJIAm8LCno=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPS id
	20261217104942epcas5p33316b75094bc07599549b8db19eb8005~yBOTYuMTC1204812048epcas5p3C;
	Thu, 17 Dec 2026 10:49:42 +0000 (GMT)
Received: from epcas5p2.samsung.com (unknown [182.195.38.87]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jqnbn1ldmz3hhT3; Thu, 17 Dec
	2026 10:49:41 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPA id
	20261217100705epcas5p140501981260d8c89c6fce9f17dfc7ed8~yApGnfGJD1947219472epcas5p1V;
	Thu, 17 Dec 2026 10:07:05 +0000 (GMT)
Received: from arun-B560M-DS3H-V2.samsungds.net (unknown [107.99.41.170]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261217100704epsmtip1bac985dee119b0ae121a03b2657c2c29~yApFBeNhC2997529975epsmtip1X;
	Thu, 17 Dec 2026 10:07:04 +0000 (GMT)
From: Arun George <arun.george@samsung.com>
To: linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net,
	jic23@kernel.org, dave@stgolabs.net, david@kernel.org, ljs@kernel.org
Cc: arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com,
	Arun George <arun.george@samsung.com>, Vikash Kumar <vikash.k5@samsung.com>
Subject: [RFC PATCH 10/14] mm: write-fence anon demotion onto private nodes
Date: Thu, 17 Dec 2026 23:23:49 +0530
Message-Id: <20261217175353.3734845-11-arun.george@samsung.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217175353.3734845-1-arun.george@samsung.com>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261217100705epcas5p140501981260d8c89c6fce9f17dfc7ed8
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261217100705epcas5p140501981260d8c89c6fce9f17dfc7ed8
References: <20261217175353.3734845-1-arun.george@samsung.com>
	<CGME20261217100705epcas5p140501981260d8c89c6fce9f17dfc7ed8@epcas5p1.samsung.com>

Add NODE_PRIVATE_POLICY_WRITE_FENCE for read-only private nodes.  Fenced
nodes accept anonymous base pages only; migration maps them read-only and
a later write COW-promotes them off-node.

Refuse file, shmem, hugetlb, and large folios at migration commit.  CRAM
sets the fence for WRITE_CONTROLLED regions.

Signed-off-by: Vikash Kumar <vikash.k5@samsung.com>
Signed-off-by: Arun George <arun.george@samsung.com>
---
 drivers/cxl/cram/node.c      |  6 ++++
 include/linux/node_private.h | 24 +++++++++++++
 mm/internal.h                | 65 ++++++++++++++++++++++++++++++++++++
 mm/memory.c                  | 23 +++++++++++--
 mm/migrate.c                 | 17 +++++++---
 mm/mprotect.c                | 14 ++++++--
 6 files changed, 140 insertions(+), 9 deletions(-)

diff --git a/drivers/cxl/cram/node.c b/drivers/cxl/cram/node.c
index e1bcbd01b430..1a6dfbb2d787 100644
--- a/drivers/cxl/cram/node.c
+++ b/drivers/cxl/cram/node.c
@@ -588,6 +588,12 @@ int cxl_cram_node_register(struct cxl_cram_ctx *ctx,
 	 */
 	ctx->np.owner = ctx;
 	ctx->np.caps = CRAM_NP_CAPS;
+	/*
+	 * WRITE_CONTROLLED pages are written once by migration and then
+	 * mapped read-only; a user write COW-promotes off-node.
+	 */
+	if (provision == CRAM_PROV_WRITE_CONTROLLED)
+		ctx->np.caps |= NODE_PRIVATE_POLICY_WRITE_FENCE;
 	ctx->np.allow_placement = cram_np_allow_placement;
 	ctx->np.placement_done = cram_np_placement_done;
 	ctx->np.wralloc_reserve = cram_np_wralloc_reserve;
diff --git a/include/linux/node_private.h b/include/linux/node_private.h
index 30a0ebe03ee4..260558ec487e 100644
--- a/include/linux/node_private.h
+++ b/include/linux/node_private.h
@@ -21,6 +21,10 @@ struct pglist_data;
 #define NODE_PRIVATE_CAP_NUMA_BALANCING	(1UL << 4)	/* allow NUMA balancing */
 #define NODE_PRIVATE_CAP_LTPIN		(1UL << 5)	/* allow GUP pins */
 
+/* POLICY bits share caps; CAPs grow from the low end, POLICYs from here. */
+/* anon base pages map read-only; a write must COW-promote off-node */
+#define NODE_PRIVATE_POLICY_WRITE_FENCE	(1UL << (BITS_PER_LONG - 1))
+
 /**
  * struct node_private - Per-node container for N_MEMORY_PRIVATE nodes
  *
@@ -301,6 +305,21 @@ static inline bool node_allows_ltpin(int nid)
 	return ret;
 }
 
+/* Must a write to an anon base page COW-promote? */
+static inline bool node_write_fenced(int nid)
+{
+	struct node_private *np;
+	bool ret;
+
+	if (!node_state(nid, N_MEMORY_PRIVATE))
+		return false;
+	rcu_read_lock();
+	np = rcu_dereference(NODE_DATA(nid)->node_private);
+	ret = np && (np->caps & NODE_PRIVATE_POLICY_WRITE_FENCE);
+	rcu_read_unlock();
+	return ret;
+}
+
 #else /* !CONFIG_NUMA */
 
 static inline bool folio_is_private_node(struct folio *folio)
@@ -368,6 +387,11 @@ static inline bool node_allows_ltpin(int nid)
 	return true;
 }
 
+static inline bool node_write_fenced(int nid)
+{
+	return false;
+}
+
 #endif /* CONFIG_NUMA */
 
 #if defined(CONFIG_NUMA) && defined(CONFIG_MEMORY_HOTPLUG)
diff --git a/mm/internal.h b/mm/internal.h
index 9dbc5752cd3f..da099d763928 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -188,6 +188,71 @@ static inline bool folio_longterm_pin_forbidden(struct folio *folio)
 	return !node_allows_ltpin(folio_nid(folio));
 }
 
+/*
+ * Write-fault helpers for anon base pages on a POLICY_WRITE_FENCE node.
+ * Such pages map read-only and a write must COW-promote them off-node.
+ */
+
+/**
+ * folio_must_cow() - must a write to this anon folio COW instead of reuse?
+ * @folio: the anon folio a write faults on
+ *
+ * Covers KSM pages and folios on a write-fenced node.  KSM-specific sites
+ * such as rmap, swapin and migration still need their own folio_test_ksm().
+ */
+static inline bool folio_must_cow(struct folio *folio)
+{
+	return folio_test_ksm(folio) || node_write_fenced(folio_nid(folio));
+}
+
+/*
+ * Resolve rmap flags for a folio re-installed after migration.  A
+ * write-fenced folio stays non-exclusive, so it maps read-only and a
+ * later write COW-promotes it off-node.
+ */
+static inline rmap_t migration_remap_rmap_flags(struct folio *folio,
+						bool was_read)
+{
+	if (folio_test_anon(folio) && !was_read &&
+	    !node_write_fenced(folio_nid(folio)))
+		return RMAP_EXCLUSIVE;
+	return RMAP_NONE;
+}
+
+static inline bool migration_remap_writable(struct folio *folio, bool was_write,
+					    rmap_t rmap_flags)
+{
+	if (!was_write)
+		return false;
+	/*
+	 * Anon writability requires exclusive ownership.  A fenced folio
+	 * stays non-exclusive, so it re-installs read-only.
+	 */
+	return !folio_test_anon(folio) || (rmap_flags & RMAP_EXCLUSIVE);
+}
+
+/**
+ * node_placement_check() - may @folio be migrated onto node @nid?
+ * @nid: the node the folio would be placed on
+ * @folio: the folio being migrated
+ *
+ * Checked at the migration commit point, while the source folio is locked.
+ */
+static inline bool node_placement_check(int nid, struct folio *folio)
+{
+	/*
+	 * A write-fenced node accepts anon base pages only.  File and
+	 * shmem folios have shared write paths, hugetlb has its own fault
+	 * path, and large anon folios would need PMD-level fence machinery.
+	 */
+	if (node_write_fenced(nid))
+		return folio_test_anon(folio) && !folio_test_hugetlb(folio) &&
+		       !folio_test_large(folio);
+
+	/* add a block per placement-relevant POLICY */
+	return true;
+}
+
 /*
  * Maintains state across a page table move. The operation assumes both source
  * and destination VMAs already exist and are specified by the user.
diff --git a/mm/memory.c b/mm/memory.c
index d5e87624f692..8835ec608d11 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -4366,6 +4366,15 @@ static vm_fault_t do_wp_page(struct vm_fault *vmf)
 	if (vmf->page)
 		folio = page_folio(vmf->page);
 
+	/*
+	 * A fenced anon page must never be exclusive here: the reuse gate
+	 * would map it writable in place.  folio_test_anon() is required
+	 * because PageAnonExclusive() VM_BUG_ONs on a file folio.
+	 */
+	VM_WARN_ON_FOLIO(folio && folio_test_anon(folio) &&
+			 node_write_fenced(folio_nid(folio)) &&
+			 PageAnonExclusive(vmf->page), folio);
+
 	/*
 	 * Shared mapping: we are guaranteed to have VM_WRITE and
 	 * FAULT_FLAG_WRITE set at this point.
@@ -4390,9 +4399,9 @@ static vm_fault_t do_wp_page(struct vm_fault *vmf)
 	 * is impossible. We might miss VM_WRITE for FOLL_FORCE handling.
 	 *
 	 * If we encounter a page that is marked exclusive, we must reuse
-	 * the page without further checks.
+	 * the page without further checks, unless it must COW on write.
 	 */
-	if (folio && folio_test_anon(folio) &&
+	if (folio && folio_test_anon(folio) && !folio_must_cow(folio) &&
 	    (PageAnonExclusive(vmf->page) || wp_can_reuse_anon_folio(folio, vma))) {
 		if (!PageAnonExclusive(vmf->page))
 			SetPageAnonExclusive(vmf->page);
@@ -5646,6 +5655,7 @@ void set_pte_range(struct vm_fault *vmf, struct folio *folio,
 	struct vm_area_struct *vma = vmf->vma;
 	bool write = vmf->flags & FAULT_FLAG_WRITE;
 	bool prefault = !in_range(vmf->address, addr, nr * PAGE_SIZE);
+	bool wrfence = node_write_fenced(folio_nid(folio));
 	pte_t entry;
 
 	flush_icache_pages(vma, page, nr);
@@ -5656,10 +5666,17 @@ void set_pte_range(struct vm_fault *vmf, struct folio *folio,
 	else
 		entry = pte_sw_mkyoung(entry);
 
-	if (write)
+	if (write && !wrfence)
 		entry = maybe_mkwrite(pte_mkdirty(entry), vma);
 	else if (pte_write(entry) && folio_test_dirty(folio))
 		entry = pte_mkdirty(entry);
+
+	/*
+	 * Fenced base page: map it read-only so a write faults and
+	 * promotes it off-node, even if vm_page_prot carries write.
+	 */
+	if (unlikely(wrfence))
+		entry = pte_wrprotect(entry);
 	if (unlikely(vmf_orig_pte_uffd_wp(vmf)))
 		entry = pte_mkuffd(entry);
 	/* copy-on-write page */
diff --git a/mm/migrate.c b/mm/migrate.c
index b548d79352a3..65e1de48c1fd 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -398,7 +398,12 @@ static bool remove_migration_pte(struct folio *folio,
 		else
 			pte = pte_clear_soft_dirty(pte);
 
-		if (softleaf_is_migration_write(entry))
+		rmap_flags = migration_remap_rmap_flags(folio,
+							softleaf_is_migration_read(entry));
+
+		if (migration_remap_writable(folio,
+					     softleaf_is_migration_write(entry),
+					     rmap_flags))
 			pte = pte_mkwrite(pte, vma);
 		else if (pte_swp_uffd(old_pte))
 			pte = pte_mkuffd(pte);
@@ -407,9 +412,6 @@ static bool remove_migration_pte(struct folio *folio,
 		if (pte_swp_uffd(old_pte) && userfaultfd_rwp(vma))
 			pte = pte_modify(pte, PAGE_NONE);
 
-		if (folio_test_anon(folio) && !softleaf_is_migration_read(entry))
-			rmap_flags |= RMAP_EXCLUSIVE;
-
 		if (unlikely(is_device_private_page(new))) {
 			if (pte_write(pte))
 				entry = make_writable_device_private_entry(
@@ -590,6 +592,13 @@ static int __folio_migrate_mapping(struct address_space *mapping,
 	int dirty;
 	long nr = folio_nr_pages(folio);
 
+	/*
+	 * Refuse a destination whose policy rejects the folio.  The source
+	 * folio is locked and about to be frozen, so the test is stable.
+	 */
+	if (!node_placement_check(folio_nid(newfolio), folio))
+		return -EBUSY;
+
 	if (!mapping) {
 		/* Take off deferred split queue while frozen and memcg set */
 		if (folio_test_large(folio) &&
diff --git a/mm/mprotect.c b/mm/mprotect.c
index 2888ee638d87..2485581dda11 100644
--- a/mm/mprotect.c
+++ b/mm/mprotect.c
@@ -71,9 +71,12 @@ static bool can_change_private_pte_writable(struct vm_area_struct *vma,
 	 * exclusive anonymous pages, because we know that our
 	 * write-fault handler similarly would map them writable without
 	 * any additional checks while holding the PT lock.
+	 *
+	 * A fenced page stays read-only; guard it explicitly.
 	 */
 	page = vm_normal_page(vma, addr, pte);
-	return page && PageAnon(page) && PageAnonExclusive(page);
+	return page && PageAnon(page) && PageAnonExclusive(page) &&
+	       !node_write_fenced(page_to_nid(page));
 }
 
 static bool can_change_shared_pte_writable(struct vm_area_struct *vma,
@@ -202,7 +205,7 @@ static __always_inline void set_write_prot_commit_flush_ptes(struct vm_area_stru
 	}
 
 	set_write = maybe_change_pte_writable(vma, ptent) &&
-		    (folio && folio_test_anon(folio));
+		    (folio && folio_test_anon(folio) && !folio_must_cow(folio));
 	if (!set_write) {
 		prot_commit_flush_ptes(vma, addr, ptep, oldpte, ptent, nr_ptes,
 				       /* idx = */ 0, set_write, tlb);
@@ -306,6 +309,13 @@ static __always_inline void change_present_ptes(struct mmu_gather *tlb,
 	if (userfaultfd_rwp(vma) && pte_uffd(ptent))
 		ptent = pte_modify(ptent, PAGE_NONE);
 
+	/*
+	 * pte_modify() can carry write here without consulting the gates
+	 * above.  Keep a fenced page read-only, as set_pte_range() does.
+	 */
+	if (folio && node_write_fenced(folio_nid(folio)))
+		ptent = pte_wrprotect(ptent);
+
 	/*
 	 * In some writable, shared mappings, we might want
 	 * to catch actual write access -- see
