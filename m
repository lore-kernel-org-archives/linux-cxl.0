Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504578;
	b=j5hm/gkUEWOgL4urW2FSUTOz7jj9cwTh8qvK2XHU9UJSAxAEEgbXKdOZMbhmKTbswwLt
	 wZgIjjtbUGFzhZS5PQeBJt15Gs/ibQUyFGTXDWKKMj6jIJOfK+BKxJWWQTFTjX1T+qOI1
	 +/y0qHVSvPmQXGtm47kTwjqwrBlot76DHiu1ipoxoQWFLlknuYYleiQx52RZFbpWcWWGt
	 M5zIihKgm0BZb5fc7bVdudzdJviVBT8Ymo8QNWa17HZwMxCq8/Iugz8XUzvV/+tDpp50T
	 nwNF3mEK/aq2S381yozybH/TiXM7Jp+wSCFCvoLzlTWmVU1ln6vKVs02GZq1MfK2ThA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504578;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=Se6n+3PqOXvcEHKpTmFwMSpRz3s6r4le7haV0skFWmY=;
	b=gBREHPWoH5Qts5EFHlmGOzvDGISm2zPlPqbM+FHBkowsB8m23B8BJ4IkaaVZRyJSXjVM
	 OvhZ92/KCbWzE7RIjQhJlbMsZR7Kq2+73eBlxlLXx/jJ4LBdOwFL2AlqB5y2D3NWenKKw
	 1BZ6gMgTo9ooODcHmLEI/ET0RYDvqnMQzh/TdgpeM/2T+DVXIHLfJ43bkYrcphOt5QAOa
	 6g1CaPk8gwZ9n5KBuHLzgHXVCsvwQ0+FLVoWVzxpQy4nfxu13l2AZM0dO5ADIF89EOSMn
	 cYoCsvz+n/bVJ8LoftQep5iC5Fs32XXapDsrnZYVFnIuSA9iHB4N9uVMqon1b41bGkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=gP5n8GE8;
	arc=none smtp.remote-ip=203.254.224.34
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03F9E606A329
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 10:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03F9E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=gP5n8GE8
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261217104936epoutp04b3fbc492eb1d7c4430dcefc6f3d7b5b2~yBON-5TWm1128011280epoutp04z
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 10:49:36 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261217104936epoutp04b3fbc492eb1d7c4430dcefc6f3d7b5b2~yBON-5TWm1128011280epoutp04z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797504576;
	bh=Se6n+3PqOXvcEHKpTmFwMSpRz3s6r4le7haV0skFWmY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=gP5n8GE82ZNUCOOhT4R3JdlS71lUTtdLVH8asSeWEtHaFLAh6CoCy/Q7lm59st7JJ
	 mr6yKHzkt6e+c7ZWyPc9OZBqiXVGh6fu56MRVvNS8ZV0AgJQwWg+7DmOClqFXWPkqG
	 FORxrvffflIRIhSnHOINR348vksuiSOB1VmcICVg=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPS id
	20261217104935epcas5p4ea0783ff750414a363dca37d84a62b4c~yBONg7RbH3108531085epcas5p4T;
	Thu, 17 Dec 2026 10:49:35 +0000 (GMT)
Received: from epcas5p1.samsung.com (unknown [182.195.38.89]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jqnbf6pVnz6B9mB; Thu, 17 Dec
	2026 10:49:34 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
	20261217100702epcas5p26d5db06c8395334226a7620ecb31f333~yApDA1riU2668726687epcas5p2P;
	Thu, 17 Dec 2026 10:07:02 +0000 (GMT)
Received: from arun-B560M-DS3H-V2.samsungds.net (unknown [107.99.41.170]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261217100700epsmtip15a6ec6f0ff238371f42c065faf36680b~yApBb9CS_2987429874epsmtip1b;
	Thu, 17 Dec 2026 10:07:00 +0000 (GMT)
From: Arun George <arun.george@samsung.com>
To: linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net,
	jic23@kernel.org, dave@stgolabs.net, david@kernel.org, ljs@kernel.org
Cc: arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com,
	Arun George <arun.george@samsung.com>, Vikash Kumar <vikash.k5@samsung.com>
Subject: [RFC PATCH 08/14] mm: enable private-node wralloc placements
Date: Thu, 17 Dec 2026 23:23:47 +0530
Message-Id: <20261217175353.3734845-9-arun.george@samsung.com>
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
X-CMS-MailID: 20261217100702epcas5p26d5db06c8395334226a7620ecb31f333
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261217100702epcas5p26d5db06c8395334226a7620ecb31f333
References: <20261217175353.3734845-1-arun.george@samsung.com>
	<CGME20261217100702epcas5p26d5db06c8395334226a7620ecb31f333@epcas5p2.samsung.com>

Add private-node wralloc callbacks so the memory-policy allocation path can
admit CPU-writable placements on a private node and account whether the
reservation landed.

Three entry points drive the interface:

- wralloc_reserve() asks the node owner to reserve the requested order
  before allocation.  A refusal strips private nodes from the candidate
  mask and retries on DRAM, or fails a forced private-only request.
- wralloc_commit() reports the page that landed on the private node so the
  owner can account the placement.
- wralloc_abort() releases the reservation when allocation fails or lands
  on another node.

alloc_pages_mpol() is just one entry point used here to show how this
interfacing works.  Other allocation entry points are not controlled or
showcased yet.

Signed-off-by: Arun George <arun.george@samsung.com>
Signed-off-by: Vikash Kumar <vikash.k5@samsung.com>
---
 include/linux/node_private.h | 67 ++++++++++++++++++++++++++++++++++++
 mm/mempolicy.c               | 47 ++++++++++++++++++++++++-
 2 files changed, 113 insertions(+), 1 deletion(-)

diff --git a/include/linux/node_private.h b/include/linux/node_private.h
index 3b7b127fb27f..30a0ebe03ee4 100644
--- a/include/linux/node_private.h
+++ b/include/linux/node_private.h
@@ -33,6 +33,9 @@ struct pglist_data;
  *	  individual capabilities are defined and consumed by later changes)
  * @allow_placement: optional batch admission for demotion
  * @placement_done: optional completion hook for @allow_placement
+ * @wralloc_reserve: optional admission for CPU-writable placements
+ * @wralloc_commit: optional commit hook for @wralloc_reserve
+ * @wralloc_abort: optional abort hook for @wralloc_reserve
  */
 struct node_private {
 	void *owner;
@@ -42,6 +45,11 @@ struct node_private {
 	void (*placement_done)(struct node_private *np,
 			       unsigned long nr_granted,
 			       unsigned long nr_succeeded);
+	unsigned long (*wralloc_reserve)(struct node_private *np,
+					 unsigned int order);
+	void (*wralloc_commit)(struct node_private *np, unsigned int order,
+			       struct page *page);
+	void (*wralloc_abort)(struct node_private *np, unsigned int order);
 };
 
 #ifdef CONFIG_NUMA
@@ -202,6 +210,51 @@ static inline bool node_private_admit_demotion(int nid, unsigned long nr_pages,
 	return *granted > 0;
 }
 
+/* Take a write-allocation reservation. */
+static inline unsigned long node_wralloc_reserve(int nid, unsigned int order)
+{
+	struct node_private *np;
+	unsigned long ret;
+
+	if (!node_state(nid, N_MEMORY_PRIVATE))
+		return ULONG_MAX;
+	rcu_read_lock();
+	np = rcu_dereference(NODE_DATA(nid)->node_private);
+	ret = np && np->wralloc_reserve ? np->wralloc_reserve(np, order)
+				       : ULONG_MAX;
+	rcu_read_unlock();
+	return ret;
+}
+
+/* Report the pages a wralloc reservation landed on. */
+static inline void node_wralloc_commit(int nid, unsigned int order,
+				       struct page *page)
+{
+	struct node_private *np;
+
+	if (!node_state(nid, N_MEMORY_PRIVATE))
+		return;
+	rcu_read_lock();
+	np = rcu_dereference(NODE_DATA(nid)->node_private);
+	if (np && np->wralloc_commit)
+		np->wralloc_commit(np, order, page);
+	rcu_read_unlock();
+}
+
+/* Return a wralloc reservation that did not land. */
+static inline void node_wralloc_abort(int nid, unsigned int order)
+{
+	struct node_private *np;
+
+	if (!node_state(nid, N_MEMORY_PRIVATE))
+		return;
+	rcu_read_lock();
+	np = rcu_dereference(NODE_DATA(nid)->node_private);
+	if (np && np->wralloc_abort)
+		np->wralloc_abort(np, order);
+	rcu_read_unlock();
+}
+
 /**
  * node_allows_numa_balancing - may NUMA balancing scan/migrate this node?
  * @nid: the node to test
@@ -291,6 +344,20 @@ static inline void node_private_placement_done(int nid,
 {
 }
 
+static inline unsigned long node_wralloc_reserve(int nid, unsigned int order)
+{
+	return ULONG_MAX;
+}
+
+static inline void node_wralloc_commit(int nid, unsigned int order,
+				       struct page *page)
+{
+}
+
+static inline void node_wralloc_abort(int nid, unsigned int order)
+{
+}
+
 static inline bool node_allows_numa_balancing(int nid)
 {
 	return true;
diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 23c4c2509745..772e33dd983f 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -2603,6 +2603,23 @@ static inline unsigned int mpol_alloc_flags(struct mempolicy *pol)
 					       ALLOC_DEFAULT;
 }
 
+/*
+ * Report the fate of an admitted wralloc reservation to the node owner:
+ * commit the pages that actually landed on @nid, abort a reservation
+ * whose allocation failed or came back on another node.  No-op when this
+ * allocation did not take a reservation.
+ */
+static inline void wralloc_settle(int nid, unsigned int order,
+				  struct page *page, bool admitted)
+{
+	if (!admitted)
+		return;
+	if (page && page_to_nid(page) == nid)
+		node_wralloc_commit(nid, order, page);
+	else
+		node_wralloc_abort(nid, order);
+}
+
 /**
  * alloc_pages_mpol - Allocate pages according to NUMA mempolicy.
  * @gfp: GFP flags.
@@ -2617,8 +2634,10 @@ static struct page *alloc_pages_mpol(gfp_t gfp, unsigned int order,
 		struct mempolicy *pol, pgoff_t ilx, int nid)
 {
 	nodemask_t *nodemask;
+	nodemask_t mask;
 	struct page *page;
 	unsigned int aflags = mpol_alloc_flags(pol);
+	bool admitted = false;
 
 	nodemask = policy_nodemask(gfp, pol, ilx, &nid);
 
@@ -2626,6 +2645,29 @@ static struct page *alloc_pages_mpol(gfp_t gfp, unsigned int order,
 		return alloc_pages_preferred_many(gfp, order, nid, nodemask,
 						  aflags);
 
+	/*
+	 * A private node is a CPU-writable candidate only if its wralloc
+	 * gate admits this order.  On refusal, strip all private nodes and
+	 * retry on DRAM; fail if that leaves no candidate.
+	 */
+	if (unlikely(node_is_private(nid))) {
+		nodemask_t *work = nodemask;
+
+		if (node_wralloc_reserve(nid, order) == 0) {
+			if (work)
+				mask = *work;
+			else
+				mask = node_online_map;
+			nodes_andnot(mask, mask, node_states[N_MEMORY_PRIVATE]);
+			if (nodes_empty(mask))
+				return NULL;
+			nodemask = &mask;
+			nid = NUMA_NO_NODE;
+		} else {
+			admitted = true;
+		}
+	}
+
 	if (IS_ENABLED(CONFIG_TRANSPARENT_HUGEPAGE) &&
 	    /* filter "hugepage" allocation, unless from alloc_pages() */
 	    is_pmd_order(order) && ilx != NO_INTERLEAVE_INDEX) {
@@ -2649,8 +2691,10 @@ static struct page *alloc_pages_mpol(gfp_t gfp, unsigned int order,
 			page = __alloc_frozen_pages_noprof(
 				gfp | __GFP_THISNODE | __GFP_NORETRY, order,
 				nid, NULL, aflags);
-			if (page || !(gfp & __GFP_DIRECT_RECLAIM))
+			if (page || !(gfp & __GFP_DIRECT_RECLAIM)) {
+				wralloc_settle(nid, order, page, admitted);
 				return page;
+			}
 			/*
 			 * If hugepage allocations are configured to always
 			 * synchronous compact or the vma has been madvised
@@ -2673,6 +2717,7 @@ static struct page *alloc_pages_mpol(gfp_t gfp, unsigned int order,
 		}
 	}
 
+	wralloc_settle(nid, order, page, admitted);
 	return page;
 }
 
