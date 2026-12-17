Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504588;
	b=mflWKBXDF24ig+ZQLQTmb+QoQlZhS5z7vMPwOiKXhoR4PH0Ykms2OndwWHeijy7NyxxL
	 ZfBgW3Ly41aIkvup3rMqkjnFaTqepakItLQMiGf3JSEbkh8S2935PISWglm6M01GuOx5h
	 LZpLT0RnJwADFmroot8dq35Lqf3hJ6/iJSYYV3TC5ExD/ipEyvnR+qPVMgxHRm7HJRrCe
	 rh+Irf2uId1aA3pKXjwSWmdqKVxF6QodgiSC3mvsgYcJxsZ/lGe9MHZ3BoJ+9OCb71Ah4
	 AkUVY+GkVk2AEeaQGOrl+UTgNusOJYYOy5eB1fn06zsFdIjGQPWecz7usXzdFXzKS1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504588;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=lB1D8kjE2g/0udjGjc6YRfRwxUzZVitYP2DEtUXp+tA=;
	b=pOINmaFqtn2pohR+mzwAIxLmC+Y+qPkrCUxhs0rGtguDvRPkvWFR5ZF5sxEsU6XXZAJY
	 PQCQbjiFLYNjt5c/KiiQa1nxAwIkbbKuqIVPeHo7vAh26nRmTH/ao5PiLxhcG9T1QtHAq
	 A1HbwopbAcaEXTlebBP+kYP4iaUXjxl/llgrFMJrKz9lebB64TN1ss6CMDKceUw/CAipM
	 LrCrkYPv5b91tq0pFyLYGYlGeV1GXR5o2oBDuMIEpIHmSD5fj2qbqTRfhHyLhbjX1z1Qz
	 5uGTuGlUJ/IYKlrdukhgKUTKO0ZFvPT5ejsuX6ryNcieDXVAuvsG3Vge1OQxHVIItYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=eDJ3gKEK;
	arc=none smtp.remote-ip=203.254.224.33
Received: from mailout3.samsung.com (mailout3.samsung.com [203.254.224.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F87606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 10:49:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17F87606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=eDJ3gKEK
Received: from epcas5p2.samsung.com (unknown [182.195.41.40])
	by mailout3.samsung.com (KnoxPortal) with ESMTP id 20261217104946epoutp037971eaabd5f9caa0f1059ef0ddba268e~yBOXQL9Nl0531605316epoutp03J
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 10:49:46 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout3.samsung.com 20261217104946epoutp037971eaabd5f9caa0f1059ef0ddba268e~yBOXQL9Nl0531605316epoutp03J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797504586;
	bh=lB1D8kjE2g/0udjGjc6YRfRwxUzZVitYP2DEtUXp+tA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=eDJ3gKEKmR55pKBn33OMgxK4JvdEOS9jfMnZlvdRjv9TGAf0xirXbLgi3C/A7ejxc
	 3wrJmxO4ILm2ZNAgDYxA84AZL2uF7i3hF6MRlfPF6dhnInViNslHE3DIcthXvxUdJ/
	 ceGUJRXdRKtn+aJ1xcCM1BfOnMa3iBxQfjvl6a8U=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPS id
	20261217104945epcas5p3fc6c7cbfa37f87c370d7cd8b9ae1e1c6~yBOW3WXo_1204812048epcas5p3L;
	Thu, 17 Dec 2026 10:49:45 +0000 (GMT)
Received: from epcas5p1.samsung.com (unknown [182.195.38.90]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jqnbs04G9z6B9mB; Thu, 17 Dec
	2026 10:49:45 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPA id
	20261217100707epcas5p1208628e3ecc6f001966dfd36abc6ae59~yApIfwIU21947219472epcas5p1b;
	Thu, 17 Dec 2026 10:07:07 +0000 (GMT)
Received: from arun-B560M-DS3H-V2.samsungds.net (unknown [107.99.41.170]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261217100706epsmtip19e0956a0aa2ffddca8395887924728cc~yApG2pzH63009130091epsmtip1M;
	Thu, 17 Dec 2026 10:07:06 +0000 (GMT)
From: Arun George <arun.george@samsung.com>
To: linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net,
	jic23@kernel.org, dave@stgolabs.net, david@kernel.org, ljs@kernel.org
Cc: arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com,
	Arun George <arun.george@samsung.com>, Vikash Kumar <vikash.k5@samsung.com>
Subject: [RFC PATCH 11/14] mm: gate demotion target selection on node
 availability
Date: Thu, 17 Dec 2026 23:23:50 +0530
Message-Id: <20261217175353.3734845-12-arun.george@samsung.com>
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
X-CMS-MailID: 20261217100707epcas5p1208628e3ecc6f001966dfd36abc6ae59
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261217100707epcas5p1208628e3ecc6f001966dfd36abc6ae59
References: <20261217175353.3734845-1-arun.george@samsung.com>
	<CGME20261217100707epcas5p1208628e3ecc6f001966dfd36abc6ae59@epcas5p1.samsung.com>

Add a non-consuming node_private.demotion_open() probe on top of
CAP_DEMOTION, so target selection can skip private nodes whose owner has
no budget.  Actual admission remains allow_placement().

CRAM reports its budget with mem_credit_has_budget().

Signed-off-by: Vikash Kumar <vikash.k5@samsung.com>
Signed-off-by: Arun George <arun.george@samsung.com>
---
 drivers/cxl/cram/node.c      | 13 +++++++++++++
 include/linux/node_private.h | 22 ++++++++++++++++++++++
 mm/vmscan.c                  |  7 +++++++
 3 files changed, 42 insertions(+)

diff --git a/drivers/cxl/cram/node.c b/drivers/cxl/cram/node.c
index 1a6dfbb2d787..1383a1fcef82 100644
--- a/drivers/cxl/cram/node.c
+++ b/drivers/cxl/cram/node.c
@@ -61,6 +61,18 @@ static unsigned long cram_np_allow_placement(struct node_private *np,
 				nr_pages);
 }
 
+/*
+ * node_private.demotion_open: non-consuming target-selection probe.  Actual
+ * admission is still cram_np_allow_placement(), which books the batch.
+ */
+static bool cram_np_demotion_open(struct node_private *np)
+{
+	struct cxl_cram_ctx *ctx =
+		container_of(np, struct cxl_cram_ctx, np);
+
+	return mem_credit_has_budget(&ctx->credits);
+}
+
 static void cram_np_placement_done(struct node_private *np,
 				   unsigned long nr_granted,
 				   unsigned long nr_succeeded)
@@ -594,6 +606,7 @@ int cxl_cram_node_register(struct cxl_cram_ctx *ctx,
 	 */
 	if (provision == CRAM_PROV_WRITE_CONTROLLED)
 		ctx->np.caps |= NODE_PRIVATE_POLICY_WRITE_FENCE;
+	ctx->np.demotion_open = cram_np_demotion_open;
 	ctx->np.allow_placement = cram_np_allow_placement;
 	ctx->np.placement_done = cram_np_placement_done;
 	ctx->np.wralloc_reserve = cram_np_wralloc_reserve;
diff --git a/include/linux/node_private.h b/include/linux/node_private.h
index 260558ec487e..2b98c64c60d2 100644
--- a/include/linux/node_private.h
+++ b/include/linux/node_private.h
@@ -35,6 +35,7 @@ struct pglist_data;
  * @owner: Opaque driver identifier
  * @caps: NODE_PRIVATE_CAP_* service opt-ins for the node (zero by default;
  *	  individual capabilities are defined and consumed by later changes)
+ * @demotion_open: optional non-consuming demotion probe
  * @allow_placement: optional batch admission for demotion
  * @placement_done: optional completion hook for @allow_placement
  * @wralloc_reserve: optional admission for CPU-writable placements
@@ -44,6 +45,7 @@ struct pglist_data;
 struct node_private {
 	void *owner;
 	unsigned long caps;
+	bool (*demotion_open)(struct node_private *np);
 	unsigned long (*allow_placement)(struct node_private *np,
 					 unsigned long nr_pages);
 	void (*placement_done)(struct node_private *np,
@@ -166,6 +168,21 @@ static inline bool node_allows_demotion(int nid)
 	return ret;
 }
 
+/* Is a private node currently open to demotion? */
+static inline bool node_demotion_open(int nid)
+{
+	struct node_private *np;
+	bool ret;
+
+	if (!node_state(nid, N_MEMORY_PRIVATE))
+		return true;
+	rcu_read_lock();
+	np = rcu_dereference(NODE_DATA(nid)->node_private);
+	ret = np && np->demotion_open && np->demotion_open(np);
+	rcu_read_unlock();
+	return ret;
+}
+
 /* Finish an admitted demotion batch. */
 static inline void node_private_placement_done(int nid,
 					       unsigned long nr_granted,
@@ -357,6 +374,11 @@ static inline bool node_allows_demotion(int nid)
 	return true;
 }
 
+static inline bool node_demotion_open(int nid)
+{
+	return true;
+}
+
 static inline void node_private_placement_done(int nid,
 					       unsigned long nr_granted,
 					       unsigned long nr_succeeded)
diff --git a/mm/vmscan.c b/mm/vmscan.c
index a3109f82fc17..366c0206fe27 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -331,6 +331,7 @@ static bool can_demote(int nid, struct scan_control *sc,
 		       struct mem_cgroup *memcg)
 {
 	struct pglist_data *pgdat = NODE_DATA(nid);
+	int target;
 	nodemask_t allowed_mask;
 
 	if (!pgdat || !numa_demotion_enabled)
@@ -344,6 +345,12 @@ static bool can_demote(int nid, struct scan_control *sc,
 
 	/* Filter out nodes that are not in cgroup's mems_allowed. */
 	mem_cgroup_node_filter_allowed(memcg, &allowed_mask);
+
+	/* Filter out private nodes whose owner has no demotion budget. */
+	for_each_node_mask(target, allowed_mask)
+		if (!node_demotion_open(target))
+			node_clear(target, allowed_mask);
+
 	return !nodes_empty(allowed_mask);
 }
 
