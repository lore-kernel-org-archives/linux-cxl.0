Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504596;
	b=dtoREWJSNniNTJVNHtR36Mf5pp1fSnZKPY/Wlourww8ZQeQ9a10bkm00JsWEY47oa7Y3
	 UaHL1EiBfv01GyosoWctYXS7gH9TSC7gBDbWKfSfUmNQTufBiFjPl0ycPwLGxFgXfmF3j
	 zj0iDqf+MosYRHpn7HuIZcC7TS6JgKJC+6pJWXyNuMCymvWfebP2epRujxRnrq2KjETi2
	 0EElQuqqUgbYWCVYmYfcQI8fcpvk32d01rqNNDhNsfwRQb1o15v/6VtkA6J/oF4jOlezP
	 iLj8aADAr3g2B1LxSQMkCbqLPsShfF6EGvL6IC/Q6RuZsszRmQ9typiRKjhGoWYspYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504596;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=UUf48TAJJLOc5HH3o1wR/h56ixg4tppdLQZ9mlPhy5c=;
	b=qA/9AbRxoB7o4vZSqmc2E0GExkoLPDByzFGG2AcOXUO0/St+D9e/5gyF6qLovJ/pYQGe
	 z2WRGDC6LO5Q2P4/j/Qgxk+NbLOIgToLsIS6yu/sn+VGDdqJFCBUQ9d/UhsbGVLje52lI
	 TMmrm5x1VHrr7pqf4fHXBN4f8W+aHP6I5bYX2gTOYbR6BU9NxrPiZPBvcshgYz2i8yhnh
	 41oo5EhukAaLY1cd3ANy426mEQDNgixOWIsuPD3sOvvuytAvSCUSomaMYfW4Q9B/4eMZG
	 RcdjTo4UGZ9qtLTyK+6Uk4gsSQprkn6K9sNy7pWuj0VCBTG+RQv/vPUZGt25RFHTLrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b="Jo/rjijE";
	arc=none smtp.remote-ip=203.254.224.25
Received: from mailout2.samsung.com (mailout2.samsung.com [203.254.224.25])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E24B7606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 10:49:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E24B7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Jo/rjijE
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
	by mailout2.samsung.com (KnoxPortal) with ESMTP id 20261217104954epoutp022fa34505cea0aed1e3b61fd39f1bfcb6~yBOejyYAx1868618686epoutp02Q
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 10:49:54 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.samsung.com 20261217104954epoutp022fa34505cea0aed1e3b61fd39f1bfcb6~yBOejyYAx1868618686epoutp02Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797504594;
	bh=UUf48TAJJLOc5HH3o1wR/h56ixg4tppdLQZ9mlPhy5c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Jo/rjijE7DIATAPn1ER1Tq8AGrr/QxUMeG8xh2IT3GV8WPBLMCDBT8x4Y7YNbZVOE
	 6k/42gAYSIVEpqB/QsdJxP1sgspZdH9OtCKojqx5j8nH9SVcBV0FA1sQBdcPNcWAXa
	 W+GFTl/HdQmHLr4hxfyl+tsWjRNcYTca+X0/KPfQ=
Received: from epsnrtp01.localdomain (unknown [182.195.42.153]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPS id
	20261217104953epcas5p1ec7096b8c22c6f2da3c4f8867981722c~yBOeK6bKi1609016090epcas5p1a;
	Thu, 17 Dec 2026 10:49:53 +0000 (GMT)
Received: from epcas5p4.samsung.com (unknown [182.195.38.91]) by
	epsnrtp01.localdomain (Postfix) with ESMTP id 4jqnc0549sz6B9m5; Thu, 17 Dec
	2026 10:49:52 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
	20261217100713epcas5p2ce739fa9c881b927e2c9ab2f1dfadb83~yApN066sX1936919369epcas5p2h;
	Thu, 17 Dec 2026 10:07:13 +0000 (GMT)
Received: from arun-B560M-DS3H-V2.samsungds.net (unknown [107.99.41.170]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261217100711epsmtip1af56eb064dc0533b02ff23c51ac534ed~yApMSS6Fz3009130091epsmtip1X;
	Thu, 17 Dec 2026 10:07:11 +0000 (GMT)
From: Arun George <arun.george@samsung.com>
To: linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net,
	jic23@kernel.org, dave@stgolabs.net, david@kernel.org, ljs@kernel.org
Cc: arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com,
	Vikash Kumar <vikash.k5@samsung.com>, Arun George <arun.george@samsung.com>
Subject: [RFC PATCH 14/14] mm: pin watermarks to zero on private nodes with
 controlled capacity
Date: Thu, 17 Dec 2026 23:23:53 +0530
Message-Id: <20261217175353.3734845-15-arun.george@samsung.com>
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
X-CMS-MailID: 20261217100713epcas5p2ce739fa9c881b927e2c9ab2f1dfadb83
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261217100713epcas5p2ce739fa9c881b927e2c9ab2f1dfadb83
References: <20261217175353.3734845-1-arun.george@samsung.com>
	<CGME20261217100713epcas5p2ce739fa9c881b927e2c9ab2f1dfadb83@epcas5p2.samsung.com>

From: Vikash Kumar <vikash.k5@samsung.com>

Add a flag for private memory nodes whose owner controls how much memory
they can hold.  When it is set, mm sets the node's watermarks and reserve
level to zero so the owner driver handles reclaim or reconcile.

Nodes that mm cannot use reclaim already use the zero watermarks method.
This adds the same method for nodes that can be reclaimed but whose
capacity is controlled by their owning driver.

CRAM sets this flag for the nodes it enables.

Signed-off-by: Vikash Kumar <vikash.k5@samsung.com>
Signed-off-by: Arun George <arun.george@samsung.com>
---
 drivers/cxl/cram/node.c      |  5 +++--
 include/linux/node_private.h | 22 ++++++++++++++++++++++
 mm/page_alloc.c              |  3 ++-
 3 files changed, 27 insertions(+), 3 deletions(-)

diff --git a/drivers/cxl/cram/node.c b/drivers/cxl/cram/node.c
index 5282d41cacc4..66450c347d74 100644
--- a/drivers/cxl/cram/node.c
+++ b/drivers/cxl/cram/node.c
@@ -31,8 +31,9 @@
 #define CRAM_DEFAULT_ADISTANCE	(MEMTIER_ADISTANCE_DRAM * 5)
 
 #define CRAM_NP_CAPS							\
-	(NODE_PRIVATE_CAP_RECLAIM | NODE_PRIVATE_CAP_HOTUNPLUG |	\
-	 NODE_PRIVATE_CAP_DEMOTION)
+	(NODE_PRIVATE_CAP_RECLAIM | NODE_PRIVATE_CAP_HOTUNPLUG |		\
+	 NODE_PRIVATE_CAP_DEMOTION |					\
+	 NODE_PRIVATE_POLICY_CREDIT_CAPACITY)
 
 /* How often the pool re-reads device free space. */
 #define CRAM_REPLENISH_INTERVAL_MS	100
diff --git a/include/linux/node_private.h b/include/linux/node_private.h
index 2b98c64c60d2..5cdfcc60395b 100644
--- a/include/linux/node_private.h
+++ b/include/linux/node_private.h
@@ -24,6 +24,8 @@ struct pglist_data;
 /* POLICY bits share caps; CAPs grow from the low end, POLICYs from here. */
 /* anon base pages map read-only; a write must COW-promote off-node */
 #define NODE_PRIVATE_POLICY_WRITE_FENCE	(1UL << (BITS_PER_LONG - 1))
+/* the owner gates capacity, not the free list: pin zone watermarks to zero */
+#define NODE_PRIVATE_POLICY_CREDIT_CAPACITY	(1UL << (BITS_PER_LONG - 2))
 
 /**
  * struct node_private - Per-node container for N_MEMORY_PRIVATE nodes
@@ -337,6 +339,21 @@ static inline bool node_write_fenced(int nid)
 	return ret;
 }
 
+/* Check if the driver controls this node's capacity, not its free pages. */
+static inline bool node_pins_watermark(int nid)
+{
+	struct node_private *np;
+	bool ret;
+
+	if (!node_state(nid, N_MEMORY_PRIVATE))
+		return false;
+	rcu_read_lock();
+	np = rcu_dereference(NODE_DATA(nid)->node_private);
+	ret = np && (np->caps & NODE_PRIVATE_POLICY_CREDIT_CAPACITY);
+	rcu_read_unlock();
+	return ret;
+}
+
 #else /* !CONFIG_NUMA */
 
 static inline bool folio_is_private_node(struct folio *folio)
@@ -414,6 +431,11 @@ static inline bool node_write_fenced(int nid)
 	return false;
 }
 
+static inline bool node_pins_watermark(int nid)
+{
+	return false;
+}
+
 #endif /* CONFIG_NUMA */
 
 #if defined(CONFIG_NUMA) && defined(CONFIG_MEMORY_HOTPLUG)
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 73461cd564f2..f4638fdc7d24 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -6659,7 +6659,8 @@ static void __setup_per_zone_wmarks(void)
 		u64 tmp;
 
 		spin_lock_irqsave(&zone->lock, flags);
-		if (!node_allows_reclaim(zone_to_nid(zone))) {
+		if (!node_allows_reclaim(zone_to_nid(zone)) ||
+		    node_pins_watermark(zone_to_nid(zone))) {
 			zone->_watermark[WMARK_MIN] = 0;
 			zone->_watermark[WMARK_LOW] = 0;
 			zone->_watermark[WMARK_HIGH] = 0;
