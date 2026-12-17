Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504573;
	b=XmnVPdzVw8PAEgoLGb7hqcbObYeU18t+W7Ozwm3+ekeb77W9/jY8h4S81JWSPdHo5W9d
	 MSImHMJtEHzWO3Y0DGPo6DEovb0uzAuHuK+CE7Ara2jjZRWCL4pX2fFz/vCEhueGZo3I9
	 PSFm4D+RRF5uuW/XKpjJFoEje9Qb7Co72264sqRwyLVsHBg/VVeulzipyIlReI7zc3nvB
	 +0qc9bZFBuXK4eCNNjiQ73u/PdfdTBvBShqLhK+WlXAQz4p9evMXvbJImPOFV3QEqv6FI
	 YeG0BkkGXIF2bSGyTMJ+rhE7IilQkdWSIIlDHw0ZAeOkNwE/O8wytV5yL63hTyL1siQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504573;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=ca0aeLB1G2bcryup4zYr87XDx/Bcy7/LAEeuUqD0D64=;
	b=PgW1TMrqqQt8eyiesBr0UoEkXBVyeKbVuunhG9M4H2csJSQT2OnNDqHnKOEFPWK8vhmI
	 XZqdZiJNjHymp8Q995YQo04w9pYuV8iJI7/mCWxiAWF61dw8AgdMY5W2P7oMYgGhOPJKU
	 beoC5ypt23aYQg8F/QD2cWvHHHGBjvsQ11/KjZ2uuRzgiLZAucOGnc13EbFa9EOElEo6W
	 AVSa/b0OomViMWG1XWxs7epyG1orR5TdTYmwojOFQXchGFWp03fGzzvP9BvkCnHthrgFa
	 vVpB7UQfwR4wFazwGIyOo289YphGPPd5BkTlKkyHnKI/LRlLsbc4QP6JINyeAY7pJPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=CKtH6tBl;
	arc=none smtp.remote-ip=203.254.224.24
Received: from mailout1.samsung.com (mailout1.samsung.com [203.254.224.24])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F05606A329
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 10:49:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0F05606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=CKtH6tBl
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261217104924epoutp01795796daaf708b9a8273ac1b3e754be4~yBODQvuCn0056400564epoutp01Y
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 10:49:24 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261217104924epoutp01795796daaf708b9a8273ac1b3e754be4~yBODQvuCn0056400564epoutp01Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797504564;
	bh=ca0aeLB1G2bcryup4zYr87XDx/Bcy7/LAEeuUqD0D64=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=CKtH6tBlavbpJa0CSJVvtHlhaapSDfydbGCCr2Q0cHCDhSbgKFuVIgc2jxMEG03+W
	 dhMvV1Be/1Hw56QmMlEzAFGt41icxReyEkgJ5VrB+j1ilrbS8nVPvjeNVKFnR7Eg+C
	 P9K8gq4yf7JAL8aadUVNgdia2nsvDpRlWl1bTPyU=
Received: from epsnrtp01.localdomain (unknown [182.195.42.153]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPS id
	20261217104924epcas5p2d5d84fad93b939565b0dbf11c4b20514~yBOCnKVJ-0448104481epcas5p2o;
	Thu, 17 Dec 2026 10:49:24 +0000 (GMT)
Received: from epcas5p1.samsung.com (unknown [182.195.38.95]) by
	epsnrtp01.localdomain (Postfix) with ESMTP id 4jqnbR3DwLz6B9m9; Thu, 17 Dec
	2026 10:49:23 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPA id
	20261217100654epcas5p4671349c352cc2d1a14af755f04e2c595~yAo70BK7x0268302683epcas5p4L;
	Thu, 17 Dec 2026 10:06:54 +0000 (GMT)
Received: from arun-B560M-DS3H-V2.samsungds.net (unknown [107.99.41.170]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261217100652epsmtip13d52b586a26cdc835824ab1fbe3e8075~yAo5wUMH_2727027270epsmtip1Y;
	Thu, 17 Dec 2026 10:06:51 +0000 (GMT)
From: Arun George <arun.george@samsung.com>
To: linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net,
	jic23@kernel.org, dave@stgolabs.net, david@kernel.org, ljs@kernel.org
Cc: arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com,
	Arun George <arun.george@samsung.com>, Vikash Kumar <vikash.k5@samsung.com>
Subject: [RFC PATCH 04/14] cxl/cram: use credits for private-node demotion
 admission
Date: Thu, 17 Dec 2026 23:23:43 +0530
Message-Id: <20261217175353.3734845-5-arun.george@samsung.com>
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
X-CMS-MailID: 20261217100654epcas5p4671349c352cc2d1a14af755f04e2c595
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261217100654epcas5p4671349c352cc2d1a14af755f04e2c595
References: <20261217175353.3734845-1-arun.george@samsung.com>
	<CGME20261217100654epcas5p4671349c352cc2d1a14af755f04e2c595@epcas5p4.samsung.com>

Add allow_placement() and placement_done() callbacks to node_private so
the node owner can admit and retire a demotion batch.  Keep the generic
memory-tier target selection unchanged: demote_folio_list() dispatches
private targets to a private-node helper, which asks the owner to admit
the batch and falls back to another allowed target when admission is
refused.

The helper admits up to the requested page count, moves only whole
folios that fit within a partial grant, and leaves larger folios for a
later attempt.  It retires the whole grant through placement_done()
after migration, including pages that failed to migrate, so the owner
can reconcile unused backing against its own capacity telemetry.

Wire CRAM to this interface: allow_placement() books credits from the
demotion client and placement_done() retires the admitted batch.  This
prevents demotion from overrunning thin-provisioned backing while
letting the mm demotion path fall back to another target when CRAM
refuses.

Signed-off-by: Vikash Kumar <vikash.k5@samsung.com>
Signed-off-by: Arun George <arun.george@samsung.com>
---
 drivers/cxl/cram/cram.c      |  3 ++
 drivers/cxl/cram/cram.h      |  2 +
 drivers/cxl/cram/node.c      | 30 +++++++++++
 include/linux/node_private.h | 63 +++++++++++++++++++++++
 mm/vmscan.c                  | 98 ++++++++++++++++++++++++++++++++++++
 5 files changed, 196 insertions(+)

diff --git a/drivers/cxl/cram/cram.c b/drivers/cxl/cram/cram.c
index bc1a1d8ad6d1..0ba4a145f5c2 100644
--- a/drivers/cxl/cram/cram.c
+++ b/drivers/cxl/cram/cram.c
@@ -121,6 +121,8 @@ static int cxl_cram_probe(struct auxiliary_device *auxdev,
 
 	mem_credit_pool_init(&ctx->credits, MEM_CREDIT_THIN, 1,
 			     &cxl_cram_credit_ops, ctx);
+	mem_credit_client_register(&ctx->credits, &ctx->demotion_client,
+				   MEM_CREDIT_UNLIMITED);
 
 	rc = cxl_cram_node_register(ctx);
 	if (rc) {
@@ -135,6 +137,7 @@ static int cxl_cram_probe(struct auxiliary_device *auxdev,
 	return 0;
 
 err_credit:
+	mem_credit_client_unregister(&ctx->demotion_client);
 	mem_credit_close(&ctx->credits);
 	mem_credit_pool_destroy(&ctx->credits);
 err_vendor:
diff --git a/drivers/cxl/cram/cram.h b/drivers/cxl/cram/cram.h
index 82cec626924d..d752c8fb3e8e 100644
--- a/drivers/cxl/cram/cram.h
+++ b/drivers/cxl/cram/cram.h
@@ -34,6 +34,8 @@ struct cxl_cram_ctx {
 
 	/* Credit pool to manage memory overcommitment */
 	struct mem_credit_pool	credits;
+	/* demotion client management */
+	struct mem_credit_client demotion_client;
 };
 
 /* vendor lookup */
diff --git a/drivers/cxl/cram/node.c b/drivers/cxl/cram/node.c
index b861cb2f2447..ded99997c2ff 100644
--- a/drivers/cxl/cram/node.c
+++ b/drivers/cxl/cram/node.c
@@ -31,6 +31,32 @@
 
 static LIST_HEAD(cram_memory_types);
 
+/*
+ * Admission fn for node_private.allow_placement. Book the batch from
+ * the credit pool; the completion hook retires it.
+ */
+static unsigned long cram_np_allow_placement(struct node_private *np,
+					     unsigned long nr_pages)
+{
+	struct cxl_cram_ctx *ctx =
+		container_of(np, struct cxl_cram_ctx, np);
+
+	return mem_credit_begin(&ctx->demotion_client, MEM_CREDIT_THIN,
+				nr_pages);
+}
+
+static void cram_np_placement_done(struct node_private *np,
+				   unsigned long nr_granted,
+				   unsigned long nr_succeeded)
+{
+	struct cxl_cram_ctx *ctx =
+		container_of(np, struct cxl_cram_ctx, np);
+
+	/* Need to cover the admitted batch, not just the pages that landed */
+	(void)nr_succeeded;
+	mem_credit_end(&ctx->demotion_client, MEM_CREDIT_THIN, nr_granted);
+}
+
 /**
  * cxl_cram_node_register() - hotplug the region as a private NUMA node
  * @ctx: device context
@@ -61,6 +87,8 @@ int cxl_cram_node_register(struct cxl_cram_ctx *ctx)
 
 	ctx->np.owner = ctx;
 	ctx->np.caps = CRAM_NP_CAPS;
+	ctx->np.allow_placement = cram_np_allow_placement;
+	ctx->np.placement_done = cram_np_placement_done;
 
 	rc = add_private_memory_driver_managed(ctx->nid, ctx->range.start,
 					       range_len(&ctx->range),
@@ -111,6 +139,8 @@ int cxl_cram_node_unregister(struct cxl_cram_ctx *ctx)
 	if (rc)
 		return rc;
 
+	mem_credit_client_unregister(&ctx->demotion_client);
+
 	kswapd_stop(ctx->nid);
 	clear_node_memory_type(ctx->nid, ctx->mtype);
 	module_put(THIS_MODULE);
diff --git a/include/linux/node_private.h b/include/linux/node_private.h
index 6f568bc0d46c..3b7b127fb27f 100644
--- a/include/linux/node_private.h
+++ b/include/linux/node_private.h
@@ -6,6 +6,8 @@
 #include <linux/nodemask.h>
 
 struct page;
+struct list_head;
+struct pglist_data;
 
 /*
  * Per-node service opt-ins (node_private.caps).  A private node is isolated
@@ -29,10 +31,17 @@ struct page;
  * @owner: Opaque driver identifier
  * @caps: NODE_PRIVATE_CAP_* service opt-ins for the node (zero by default;
  *	  individual capabilities are defined and consumed by later changes)
+ * @allow_placement: optional batch admission for demotion
+ * @placement_done: optional completion hook for @allow_placement
  */
 struct node_private {
 	void *owner;
 	unsigned long caps;
+	unsigned long (*allow_placement)(struct node_private *np,
+					 unsigned long nr_pages);
+	void (*placement_done)(struct node_private *np,
+			       unsigned long nr_granted,
+			       unsigned long nr_succeeded);
 };
 
 #ifdef CONFIG_NUMA
@@ -145,6 +154,54 @@ static inline bool node_allows_demotion(int nid)
 	return ret;
 }
 
+/* Finish an admitted demotion batch. */
+static inline void node_private_placement_done(int nid,
+					       unsigned long nr_granted,
+					       unsigned long nr_succeeded)
+{
+	struct node_private *np;
+
+	if (!nr_granted)
+		return;
+	rcu_read_lock();
+	np = rcu_dereference(NODE_DATA(nid)->node_private);
+	if (np && np->placement_done)
+		np->placement_done(np, nr_granted, nr_succeeded);
+	rcu_read_unlock();
+}
+
+/*
+ * Ask a private target's owner to admit a demotion batch.  A node
+ * that is not private, or an owner without an admission hook, admits
+ * everything; an owner without demotion capability refuses.
+ */
+static inline bool node_private_admit_demotion(int nid, unsigned long nr_pages,
+					       unsigned long *granted)
+{
+	struct node_private *np;
+
+	if (!node_state(nid, N_MEMORY_PRIVATE)) {
+		*granted = nr_pages;
+		return true;
+	}
+
+	np = rcu_dereference(NODE_DATA(nid)->node_private);
+	if (!np || !(np->caps & NODE_PRIVATE_CAP_DEMOTION))
+		return false;
+	if (!np->allow_placement) {
+		*granted = nr_pages;
+		return true;
+	}
+
+	*granted = np->allow_placement(np, nr_pages);
+	if (unlikely(*granted > nr_pages)) {
+		WARN_ON_ONCE(1);
+		*granted = nr_pages;
+	}
+
+	return *granted > 0;
+}
+
 /**
  * node_allows_numa_balancing - may NUMA balancing scan/migrate this node?
  * @nid: the node to test
@@ -228,6 +285,12 @@ static inline bool node_allows_demotion(int nid)
 	return true;
 }
 
+static inline void node_private_placement_done(int nid,
+					       unsigned long nr_granted,
+					       unsigned long nr_succeeded)
+{
+}
+
 static inline bool node_allows_numa_balancing(int nid)
 {
 	return true;
diff --git a/mm/vmscan.c b/mm/vmscan.c
index 57b6b1766dca..a3109f82fc17 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -43,6 +43,7 @@
 #include <linux/delayacct.h>
 #include <linux/sysctl.h>
 #include <linux/memory-tiers.h>
+#include <linux/node_private.h>
 #include <linux/oom.h>
 #include <linux/folio_batch.h>
 #include <linux/prefetch.h>
@@ -996,6 +997,99 @@ static struct folio *alloc_demote_folio(struct folio *src,
 	return alloc_migration_target(src, (unsigned long)mtc);
 }
 
+/*
+ * Demote to an owner-managed private target, based on what the owner
+ * admits.  allow_placement() grants the pages one attempt may place;
+ * a refusing owner falls back to another allowed target, the same way
+ * target selection skips nodes the caller does not allow.
+ * placement_done() retires the grant even when every migration failed;
+ * the owner reconciles unconsumed backing with its own capacity telemetry.
+ */
+static unsigned int demote_folio_list_private(struct list_head *demote_folios,
+					      struct pglist_data *pgdat,
+					      int target_nid,
+					      nodemask_t *allowed_mask)
+{
+	struct migration_target_control mtc = {
+		/*
+		 * Allocate from 'node', or fail quickly and quietly.
+		 * When this happens, 'page' will likely just be discarded
+		 * instead of migrated.
+		 */
+		.gfp_mask = (GFP_HIGHUSER_MOVABLE & ~__GFP_RECLAIM) |
+			__GFP_NOMEMALLOC | GFP_NOWAIT,
+		.nmask = allowed_mask,
+		.reason = MR_DEMOTION,
+	};
+	unsigned int nr_succeeded = 0;
+	unsigned long nr_pages = 0, nr_granted = 0, nr_batch = 0;
+	nodemask_t tried = NODE_MASK_NONE;
+	struct folio *folio, *next;
+
+	list_for_each_entry(folio, demote_folios, lru)
+		nr_pages += folio_nr_pages(folio);
+	if (!nr_pages)
+		return 0;
+
+	rcu_read_lock();
+	for (;;) {
+		if (node_private_admit_demotion(target_nid, nr_pages,
+						&nr_granted))
+			break;
+		/* The owner refused; try another allowed target. */
+		node_set(target_nid, tried);
+		node_clear(target_nid, *allowed_mask);
+		target_nid = next_demotion_node(pgdat->node_id,
+						allowed_mask);
+		if (target_nid == NUMA_NO_NODE ||
+		    node_isset(target_nid, tried)) {
+			rcu_read_unlock();
+			return 0;
+		}
+	}
+	rcu_read_unlock();
+
+	if (WARN_ON_ONCE(nr_granted > nr_pages))
+		nr_granted = nr_pages;
+	if (!nr_granted)
+		return 0;
+
+	mtc.nid = target_nid;
+
+	/* Demotion ignores all cpuset and mempolicy settings */
+	if (nr_granted < nr_pages) {
+		LIST_HEAD(batch);
+
+		list_for_each_entry_safe(folio, next, demote_folios, lru) {
+			unsigned long pages = folio_nr_pages(folio);
+
+			if (pages > nr_granted - nr_batch)
+				continue;
+			list_move_tail(&folio->lru, &batch);
+			nr_batch += pages;
+			if (nr_batch == nr_granted)
+				break;
+		}
+
+		migrate_pages(&batch, alloc_demote_folio, NULL,
+			      (unsigned long)&mtc, MIGRATE_ASYNC, MR_DEMOTION,
+			      &nr_succeeded);
+
+		/* Failures stay on @batch; restore them before the
+		 * unattempted tail.
+		 */
+		list_splice_init(&batch, demote_folios);
+	} else {
+		migrate_pages(demote_folios, alloc_demote_folio, NULL,
+			      (unsigned long)&mtc, MIGRATE_ASYNC, MR_DEMOTION,
+			      &nr_succeeded);
+	}
+
+	node_private_placement_done(target_nid, nr_granted, nr_succeeded);
+
+	return nr_succeeded;
+}
+
 /*
  * Take folios on @demote_folios and attempt to demote them to another node.
  * Folios which are not demoted are left on @demote_folios.
@@ -1033,6 +1127,10 @@ static unsigned int demote_folio_list(struct list_head *demote_folios,
 		/* No lower-tier nodes or nodes were hot-unplugged. */
 		return 0;
 
+	if (node_is_private(target_nid))
+		return demote_folio_list_private(demote_folios, pgdat,
+						 target_nid, &allowed_mask);
+
 	mtc.nid = target_nid;
 
 	/* Demotion ignores all cpuset and mempolicy settings */
