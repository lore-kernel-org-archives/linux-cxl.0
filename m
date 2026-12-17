Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504565;
	b=nOlb3bBB/nH6KCf1w0Pz3dnT10xG9SD7WuU9vRnKG9Y87k2660J6sVxdQmqAh7eTLf4t
	 7RH5x753A239yG+PQI0Is1lPcmka+m9wBp9hlrn9bB9GuNUoAuEt5Hy2JnqoQll1k3rTK
	 GXzN7VQiJ1TU6sokY6QxIKFWsfRmGE3NIoAcYSFn7dD3f8FRlEY0h6MiVnodYJ/rYxAMa
	 jDpBfqBbpuRSjc/voVwtuyV3mZopwi24SAyPRKegZ60k8H7lJ+t4CkSNS52PvvZPJCHVl
	 qc0DsENCm9GGLLnuD3T5m38sqCZiZWRsV20QgtbW/c5VZKzG0INOrzLzNV0GVSBOPYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504565;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=8657fWkZ7gFXuHExhKkjCK+z4Nxmp5mqZqgFse5vtu8=;
	b=RYTEtF7qhh4Ap7mziMZuxittSGBlUGdafLDN5wBrX8uZDFmbEG8ehBegRxq0RXU3mk3h
	 cubz5jVaNSEFN069pVNsL6qeNXg1SPUIJVWpAeMYU6KksA/nejnKJ+YNZmhhu9He1ODwa
	 lI8lLjyYf7RsY+HZz/IJH30LZE+ZfKHTteHjuZfVgcoTQSFWXxGFtbTeBmc8rCuXlChHB
	 e9Kvq83ElcULjxernxFkrVpcbbbTUF/CxnYUHCCUXQsBVu4RlbuC7kDxlTsA5aVBw+nh1
	 3DVHGnPAQ9g3cDBmHOcepiL1b0zjxl8BFIxVx7fq3b8UBLbwAy96Hw8+CZbPjbx4K+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=WivqemiB;
	arc=none smtp.remote-ip=203.254.224.33
Received: from mailout3.samsung.com (mailout3.samsung.com [203.254.224.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 078A7606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 10:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 078A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=WivqemiB
Received: from epcas5p3.samsung.com (unknown [182.195.41.41])
	by mailout3.samsung.com (KnoxPortal) with ESMTP id 20261217104922epoutp03e91f171cb468b3bcc39afc21107efc24~yBOA4j2790565905659epoutp03k
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 10:49:22 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout3.samsung.com 20261217104922epoutp03e91f171cb468b3bcc39afc21107efc24~yBOA4j2790565905659epoutp03k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797504562;
	bh=8657fWkZ7gFXuHExhKkjCK+z4Nxmp5mqZqgFse5vtu8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=WivqemiBmHAqcm57ozeNZZM41wPBGwRc7J+UDsTrUjwWH0xbDcqAq8c88Zttn5ARr
	 /PfoPiNmqJxpYOcTPGVN5wiIMx9OlJY8axZsSXY81gjS88A7bqbrgcS4+pxbqD5Lc2
	 dBsts0kufwqLXtvo3rHKdFTwXcW7e2NyQbXw4bok=
Received: from epsnrtp01.localdomain (unknown [182.195.42.153]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPS id
	20261217104921epcas5p1f960ea7aa587b70366abc89d9c997b5b~yBOASfwMD1610016100epcas5p1y;
	Thu, 17 Dec 2026 10:49:21 +0000 (GMT)
Received: from epcas5p2.samsung.com (unknown [182.195.38.88]) by
	epsnrtp01.localdomain (Postfix) with ESMTP id 4jqnbN3v9Pz6B9m6; Thu, 17 Dec
	2026 10:49:20 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
	20261217100651epcas5p243be661148bf199fe83723b07a9d8b6d~yAo5ZYKuW1248712487epcas5p2G;
	Thu, 17 Dec 2026 10:06:51 +0000 (GMT)
Received: from arun-B560M-DS3H-V2.samsungds.net (unknown [107.99.41.170]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261217100649epsmtip1e144dea5eb72f39c89751c02dcf34d36~yAo2-31aJ2993229932epsmtip1L;
	Thu, 17 Dec 2026 10:06:48 +0000 (GMT)
From: Arun George <arun.george@samsung.com>
To: linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net,
	jic23@kernel.org, dave@stgolabs.net, david@kernel.org, ljs@kernel.org
Cc: arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com,
	Arun George <arun.george@samsung.com>, Vikash Kumar <vikash.k5@samsung.com>
Subject: [RFC PATCH 03/14] cxl/cram: add credit pool for thin-provisioned
 memory
Date: Thu, 17 Dec 2026 23:23:42 +0530
Message-Id: <20261217175353.3734845-4-arun.george@samsung.com>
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
X-CMS-MailID: 20261217100651epcas5p243be661148bf199fe83723b07a9d8b6d
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261217100651epcas5p243be661148bf199fe83723b07a9d8b6d
References: <20261217175353.3734845-1-arun.george@samsung.com>
	<CGME20261217100651epcas5p243be661148bf199fe83723b07a9d8b6d@epcas5p2.samsung.com>

Add a credit pool for thin-provisioned device memory.  Credits are
assigned per 4KB backing page, and reconcile() settles consumption
against actual device free space.

A few points on credit pool:

- One available credit means host can safely write a page without
  worrying about the backing and the compression level of the data.

- One credit covers one host page (thin-provisioned page here)
  written safely once.

- The device grants credits based on its available media.

- The host takes credits before writing and releases them when the
  corresponding pages are freed.  The device replenishes credits after
  freed pages are trimmed and their backing becomes available.

- A page written once through a controlled write costs one credit.  A
  writable page may be rewritten to any compression level at any time,
  so the host reserves the compression ratio (CR) in credits and holds
  them until the page is freed.  For a 1:3 device, a writable page
  holds three credits.  This credit cost may be configurable for a
  workload whose behavior is known and deterministic.

- Credits are held, used, and released by the consumer (host).

Keep USER_NUMA and NUMA_BALANCING off until those support is added
in MM paths to CRAM.

Signed-off-by: Arun George <arun.george@samsung.com>
Signed-off-by: Vikash Kumar <vikash.k5@samsung.com>
---
 drivers/cxl/cram/Makefile   |   2 +-
 drivers/cxl/cram/cram.c     |  33 ++-
 drivers/cxl/cram/cram.h     |   4 +
 drivers/cxl/cram/credit.c   | 433 ++++++++++++++++++++++++++++++++++++
 drivers/cxl/cram/node.c     |  13 ++
 include/cxl/cram_vendor.h   |   2 +
 include/linux/mem_credits.h | 170 ++++++++++++++
 7 files changed, 655 insertions(+), 2 deletions(-)
 create mode 100644 drivers/cxl/cram/credit.c
 create mode 100644 include/linux/mem_credits.h

diff --git a/drivers/cxl/cram/Makefile b/drivers/cxl/cram/Makefile
index c82f81ba5513..f8ffe47239cf 100644
--- a/drivers/cxl/cram/Makefile
+++ b/drivers/cxl/cram/Makefile
@@ -2,4 +2,4 @@
 ccflags-y += -I$(srctree)/drivers/cxl
 
 obj-$(CONFIG_CXL_CRAM) += cxl_cram.o
-cxl_cram-y := cram.o node.o vendor.o
+cxl_cram-y := cram.o credit.o node.o vendor.o
diff --git a/drivers/cxl/cram/cram.c b/drivers/cxl/cram/cram.c
index 928c5a1b64a0..bc1a1d8ad6d1 100644
--- a/drivers/cxl/cram/cram.c
+++ b/drivers/cxl/cram/cram.c
@@ -35,6 +35,21 @@ void cxl_cram_attach_pending(void)
 		pr_debug("cxl_cram: attach pass reported %d\n", rc);
 }
 
+/*
+ * Credit layer interface: the pool reconciles against the free
+ * backing capacity, and the node's admission path leverages it.
+ */
+static u64 cxl_cram_query_capacity(void *private)
+{
+	struct cxl_cram_ctx *ctx = private;
+
+	return ctx->vops->query_capacity(ctx->vendor_data);
+}
+
+static const struct mem_credit_ops cxl_cram_credit_ops = {
+	.query_free_credits = cxl_cram_query_capacity,
+};
+
 static int cxl_cram_probe(struct auxiliary_device *auxdev,
 			  const struct auxiliary_device_id *id)
 {
@@ -95,10 +110,22 @@ static int cxl_cram_probe(struct auxiliary_device *auxdev,
 		goto err_free;
 	}
 
+	/* query_capacity is a mandatory API */
+	if (!vops->query_capacity) {
+		dev_err(&auxdev->dev,
+			"vendor %s provides no capacity telemetry\n",
+			vops->name);
+		rc = -EINVAL;
+		goto err_vendor;
+	}
+
+	mem_credit_pool_init(&ctx->credits, MEM_CREDIT_THIN, 1,
+			     &cxl_cram_credit_ops, ctx);
+
 	rc = cxl_cram_node_register(ctx);
 	if (rc) {
 		dev_err(&auxdev->dev, "node registration failed: %d\n", rc);
-		goto err_vendor;
+		goto err_credit;
 	}
 
 	dev_set_drvdata(&auxdev->dev, ctx);
@@ -107,6 +134,9 @@ static int cxl_cram_probe(struct auxiliary_device *auxdev,
 		 vops->name, nid, &ctx->range);
 	return 0;
 
+err_credit:
+	mem_credit_close(&ctx->credits);
+	mem_credit_pool_destroy(&ctx->credits);
 err_vendor:
 	if (vops->remove)
 		vops->remove(ctx->vendor_data);
@@ -135,6 +165,7 @@ static void cxl_cram_remove(struct auxiliary_device *auxdev)
 	if (ctx->vops->remove)
 		ctx->vops->remove(ctx->vendor_data);
 	module_put(ctx->vops->owner);
+	mem_credit_pool_destroy(&ctx->credits);
 	dev_info(&auxdev->dev, "CRAM core unbound from node %d\n", ctx->nid);
 	kfree(ctx);
 	dev_set_drvdata(&auxdev->dev, NULL);
diff --git a/drivers/cxl/cram/cram.h b/drivers/cxl/cram/cram.h
index 61873dc446dc..82cec626924d 100644
--- a/drivers/cxl/cram/cram.h
+++ b/drivers/cxl/cram/cram.h
@@ -9,6 +9,7 @@
 #include <linux/types.h>
 #include <linux/range.h>
 #include <linux/node_private.h>
+#include <linux/mem_credits.h>
 #include <cxl/cxl.h>
 #include "cxl.h"
 #include "cxlmem.h"
@@ -30,6 +31,9 @@ struct cxl_cram_ctx {
 	/* node lifecycle */
 	struct node_private	np;
 	struct memory_dev_type	*mtype;
+
+	/* Credit pool to manage memory overcommitment */
+	struct mem_credit_pool	credits;
 };
 
 /* vendor lookup */
diff --git a/drivers/cxl/cram/credit.c b/drivers/cxl/cram/credit.c
new file mode 100644
index 000000000000..6c4b3a2a35b5
--- /dev/null
+++ b/drivers/cxl/cram/credit.c
@@ -0,0 +1,433 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Credit-based admission policy for thin-provisioned memory.
+ *
+ * A credit-pool tracks memory writes on a device-backed thin-provisioned
+ * memory node.
+ *
+ * Clients on this pool (Ex: demotion client) draw credits
+ * when placing pages; the pool charges credits on clients based on
+ * operation. A software-mediated write would involve THIN credit cost,
+ * while a writeable mapping could cost THICK credit cost.
+ * THIN cost is set at one credit per page; while THICK cost is set at
+ * the worst-case cost for using the page (Ex: compression ratio in CRAM).
+ */
+
+#include <linux/module.h>
+#include <linux/workqueue.h>
+#include <linux/mem_credits.h>
+
+/*
+ * Take up to @nr credits from @v without going below zero.
+ * Returns the credits taken.
+ */
+static unsigned long credit_take(atomic_long_t *v, unsigned long nr)
+{
+	long old = atomic_long_read(v);
+	long take;
+
+	if (!nr || old <= 0)
+		return 0;
+
+	if (nr > LONG_MAX)
+		nr = LONG_MAX;
+
+	take = min_t(long, old, (long)nr);
+	while (!atomic_long_try_cmpxchg(v, &old, old - take)) {
+		if (old <= 0)
+			return 0;
+		take = min_t(long, old, (long)nr);
+	}
+	return take;
+}
+
+/* Credits allowed by the client limit and the pool budget. */
+static unsigned long client_avail(struct mem_credit_client *client,
+				  unsigned long requested)
+{
+	long limit = atomic_long_read(&client->st.limit);
+	long held = atomic_long_read(&client->st.held);
+	unsigned long avail = 0;
+
+	if (!requested)
+		return 0;
+	if (limit < 0)		/* MEM_CREDIT_UNLIMITED */
+		return requested;
+	if (held < limit)
+		avail = (unsigned long)(limit - held);
+	return min(avail, requested);
+}
+
+/* Record a credit grant against a client. */
+static void client_update(struct mem_credit_client *client, unsigned long credits)
+{
+	atomic_long_add(credits, &client->st.held);
+}
+
+static unsigned long credits_per_page(struct mem_credit_pool *pool,
+				      enum mem_credit_consumption_rate rate)
+{
+	if (rate == MEM_CREDIT_DEFAULT)
+		rate = READ_ONCE(pool->st.rate);
+	if (rate == MEM_CREDIT_THICK)
+		return max_t(unsigned long, READ_ONCE(pool->st.thick_cost), 1);
+	return 1;
+}
+
+static void mem_credit_replenish_work_fn(struct work_struct *work);
+
+/**
+ * mem_credit_pool_init() - set up a credit pool
+ * @pool: pool to fill in
+ * @rate: default consumption rate
+ * @thick_cost: worst-case credits per page for THICK grants; 0 means 1
+ * @ops: device query callbacks
+ * @private: argument for @ops
+ *
+ * The budget starts from the device's current free capacity and is
+ * reconciled from there.
+ */
+void mem_credit_pool_init(struct mem_credit_pool *pool,
+			  enum mem_credit_consumption_rate rate,
+			  unsigned long thick_cost,
+			  const struct mem_credit_ops *ops, void *private)
+{
+	unsigned long initial;
+
+	if (!thick_cost)
+		thick_cost = 1;
+
+	/* Seed the budget at the device's present free media capacity. */
+	initial = ops && ops->query_free_credits ?
+		(unsigned long)ops->query_free_credits(private) : 0;
+
+	atomic_long_set(&pool->st.credits, (long)initial);
+	atomic_long_set(&pool->st.held, 0);
+	WRITE_ONCE(pool->st.initial, initial);
+	WRITE_ONCE(pool->st.floor, 0); /* Default floor: none. */
+	WRITE_ONCE(pool->st.thick_cost, thick_cost);
+	WRITE_ONCE(pool->st.rate, rate);
+	WRITE_ONCE(pool->st.closed, false);
+	pool->ops = ops;
+	pool->private = private;
+	spin_lock_init(&pool->lock);
+	mutex_init(&pool->replenish_lock);
+
+	INIT_DELAYED_WORK(&pool->replenish_work, mem_credit_replenish_work_fn);
+	WRITE_ONCE(pool->interval_ms, 0);
+	WRITE_ONCE(pool->idle_passes, 0);
+	WRITE_ONCE(pool->replenish_stopped, true);
+}
+EXPORT_SYMBOL_GPL(mem_credit_pool_init);
+
+void mem_credit_pool_destroy(struct mem_credit_pool *pool)
+{
+	if (!mem_credit_pool_closed(pool))
+		WARN(1, "mem_credit: pool destroyed without close()\n");
+	if (!READ_ONCE(pool->replenish_stopped))
+		WARN(1, "mem_credit: pool destroyed with the replenish worker running\n");
+	mutex_destroy(&pool->replenish_lock);
+}
+EXPORT_SYMBOL_GPL(mem_credit_pool_destroy);
+
+/**
+ * mem_credit_client_register() - attach a consumer to a pool
+ * @pool: owning pool
+ * @client: the client
+ * @limit: maximum credits the client may hold
+ */
+void mem_credit_client_register(struct mem_credit_pool *pool,
+				struct mem_credit_client *client,
+				unsigned long limit)
+{
+	client->pool = pool;
+	atomic_long_set(&client->st.limit, (long)limit);
+	atomic_long_set(&client->st.held, 0);
+}
+EXPORT_SYMBOL_GPL(mem_credit_client_register);
+
+void mem_credit_client_unregister(struct mem_credit_client *client)
+{
+	WARN_ONCE(atomic_long_read(&client->st.held),
+		  "mem_credit: client unregistered with credits held\n");
+	client->pool = NULL;
+}
+EXPORT_SYMBOL_GPL(mem_credit_client_unregister);
+
+/* mem_credit_set_limit() - change a client's cap at run time */
+void mem_credit_set_limit(struct mem_credit_client *client, unsigned long limit)
+{
+	atomic_long_set(&client->st.limit, (long)limit);
+}
+EXPORT_SYMBOL_GPL(mem_credit_set_limit);
+
+/**
+ * mem_credit_begin() - grant credits for a consumption operation
+ * @client: consuming client
+ * @rate: THIN, THICK, or the pool default
+ * @nr_pages: pages the caller wants to place
+ *
+ * Grants up to @nr_pages at @rate and keeps the grant in the pool's
+ * held counter until mem_credit_end().
+ *
+ * Return: pages granted, or 0 if admission is closed or the client is
+ * at its limit.  A partial grant is fine.
+ */
+long mem_credit_begin(struct mem_credit_client *client,
+		      enum mem_credit_consumption_rate rate,
+		      unsigned long nr_pages)
+{
+	struct mem_credit_pool *pool = client->pool;
+	unsigned long page_cost = credits_per_page(pool, rate);
+	long spendable;
+	unsigned long avail, took, granted;
+
+	if (!nr_pages)
+		return 0;
+	if (mem_credit_pool_closed(pool))
+		return 0;
+	if (nr_pages > ULONG_MAX / page_cost)
+		nr_pages = ULONG_MAX / page_cost;
+
+	/*
+	 * Check the pool's spendable budget above the floor,
+	 * and how much of the client's allowance this grant may take.
+	 */
+	spendable = atomic_long_read(&pool->st.credits) -
+		    (long)READ_ONCE(pool->st.floor);
+	if (spendable <= 0)
+		return 0;
+
+	avail = client_avail(client, min_t(unsigned long, spendable,
+					   nr_pages * page_cost));
+	if (unlikely(!avail))
+		return 0;
+
+	/* book the credits and keep in held mode. */
+	atomic_long_add(avail, &pool->st.held);
+
+	took = credit_take(&pool->st.credits, avail);
+	if (unlikely(!took)) {
+		atomic_long_sub(avail, &pool->st.held);
+		return 0;
+	}
+
+	/* whole pages only */
+	granted = took - (took % page_cost);
+	if (granted != took)
+		/* put back the remainder a partial page could not use */
+		atomic_long_add(took - granted, &pool->st.credits);
+	if (granted != avail)
+		atomic_long_sub(avail - granted, &pool->st.held);
+
+	if (unlikely(!granted))
+		return 0;
+
+	client_update(client, granted);
+	return granted / page_cost;
+}
+EXPORT_SYMBOL_GPL(mem_credit_begin);
+
+/**
+ * mem_credit_end() - retire credits when the operation is over
+ * @client: consuming client
+ * @rate: rate used by the grant being retired
+ * @nr_pages: pages the operation is done with, landed or aborted
+ *
+ * Removes the grant from the client and the pool's held counter.  The
+ * next reconcile() settles actual credit availability.
+ */
+void mem_credit_end(struct mem_credit_client *client,
+		    enum mem_credit_consumption_rate rate,
+		    unsigned long nr_pages)
+{
+	struct mem_credit_pool *pool = client->pool;
+	unsigned long page_cost = credits_per_page(pool, rate);
+	unsigned long nr, done;
+
+	if (!nr_pages)
+		return;
+	if (nr_pages > ULONG_MAX / page_cost)
+		nr_pages = ULONG_MAX / page_cost;
+	nr = nr_pages * page_cost;
+
+	done = credit_take(&client->st.held, nr);
+	if (done != nr)
+		WARN_ONCE(1, "mem_credit: retired %lu credits, client had only %lu\n",
+			  nr, done);
+	if (done)
+		atomic_long_sub(done, &pool->st.held);
+}
+EXPORT_SYMBOL_GPL(mem_credit_end);
+
+/**
+ * mem_credit_reconcile() - realign the pool with device media free space
+ * @pool: the pool
+ * @credits_available: device free space, in credits
+ *
+ * Sets spendable credits to @credits_available - @held.
+ *
+ * Return: the applied delta, or 0 on a closed pool.
+ */
+long mem_credit_reconcile(struct mem_credit_pool *pool, u64 credits_available)
+{
+	long credits_now, held, target, delta;
+	long ret = 0;
+
+	spin_lock(&pool->lock);
+	if (mem_credit_pool_closed(pool)) {
+		spin_unlock(&pool->lock);
+		return 0;
+	}
+
+	/*
+	 * Read credits before held: a grant op books held first, so held
+	 * never trails the credits spent against it.  Doing it the other
+	 * way round could admit against space a grant already took.
+	 */
+	credits_now = atomic_long_read(&pool->st.credits);
+	held = atomic_long_read(&pool->st.held);
+	target = (long)credits_available - held;
+	delta = target - credits_now;
+
+	if (delta > 0)
+		atomic_long_add(delta, &pool->st.credits);
+	else if (delta < 0)
+		atomic_long_sub(-delta, &pool->st.credits);
+	ret = delta;
+	spin_unlock(&pool->lock);
+
+	if (ret && pool->ops && pool->ops->on_reconcile)
+		pool->ops->on_reconcile(pool->private);
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(mem_credit_reconcile);
+
+/**
+ * mem_credit_replenish() - Check the actual device capacity, then reconcile
+ * @pool: the pool to refresh
+ *
+ * A query result of 0 means unknown or full; behave the same as full.
+ *
+ * Return: the reconcile() delta.
+ */
+long mem_credit_replenish(struct mem_credit_pool *pool)
+{
+	u64 credits_available;
+	long delta;
+
+	if (!pool->ops || !pool->ops->query_free_credits)
+		return 0;
+
+	mutex_lock(&pool->replenish_lock);
+	credits_available = pool->ops->query_free_credits(pool->private);
+	delta = mem_credit_reconcile(pool, credits_available);
+	mutex_unlock(&pool->replenish_lock);
+	return delta;
+}
+EXPORT_SYMBOL_GPL(mem_credit_replenish);
+
+/**
+ * mem_credit_close() - stop admission
+ * @pool: the pool to close
+ *
+ * Grants already handed out are still retired by end().
+ */
+void mem_credit_close(struct mem_credit_pool *pool)
+{
+	WRITE_ONCE(pool->st.closed, true);
+	atomic_long_set(&pool->st.credits, 0);
+}
+EXPORT_SYMBOL_GPL(mem_credit_close);
+
+#define MEM_CREDIT_REPLENISH_MAX_BACKOFF	3
+
+/* Periodic reconcile worker. */
+static void mem_credit_replenish_work_fn(struct work_struct *work)
+{
+	struct mem_credit_pool *pool =
+		container_of(work, struct mem_credit_pool, replenish_work.work);
+	unsigned long interval, backoff;
+
+	if (READ_ONCE(pool->replenish_stopped))
+		return;
+
+	if (mem_credit_replenish(pool))
+		WRITE_ONCE(pool->idle_passes, 0);
+	else
+		WRITE_ONCE(pool->idle_passes,
+			   READ_ONCE(pool->idle_passes) + 1);
+
+	/*
+	 * replenish_stopped is set before cancel/destroy by remove; a
+	 * pass already running when it was set exits without re-arming.
+	 */
+	interval = READ_ONCE(pool->interval_ms);
+	backoff = min_t(unsigned long,
+			READ_ONCE(pool->idle_passes),
+			MEM_CREDIT_REPLENISH_MAX_BACKOFF);
+	interval <<= backoff;
+	if (READ_ONCE(pool->replenish_stopped))
+		return;
+	queue_delayed_work(system_wq, &pool->replenish_work,
+			   msecs_to_jiffies(interval));
+}
+
+/**
+ * mem_credit_replenish_start() - start the replenish worker
+ * @pool: the pool
+ * @interval_ms: reconcile cadence
+ */
+int mem_credit_replenish_start(struct mem_credit_pool *pool,
+			       unsigned long interval_ms)
+{
+	if (!interval_ms)
+		return -EINVAL;
+	if (!pool->ops || !pool->ops->query_free_credits)
+		return -EINVAL;
+
+	WRITE_ONCE(pool->interval_ms, interval_ms);
+	WRITE_ONCE(pool->idle_passes, 0);
+	WRITE_ONCE(pool->replenish_stopped, false);
+	queue_delayed_work(system_wq, &pool->replenish_work, 0);
+	return 0;
+}
+EXPORT_SYMBOL_GPL(mem_credit_replenish_start);
+
+/**
+ * mem_credit_replenish_stop() - stop the worker and wait for it
+ * @pool: the pool whose worker to stop
+ */
+void mem_credit_replenish_stop(struct mem_credit_pool *pool)
+{
+	WRITE_ONCE(pool->replenish_stopped, true);
+	cancel_delayed_work_sync(&pool->replenish_work);
+}
+EXPORT_SYMBOL_GPL(mem_credit_replenish_stop);
+
+/**
+ * mem_credit_pool_read() - copy the pool counters for diagnostics
+ * @pool: the pool to snapshot
+ * @st: destination snapshot
+ */
+void mem_credit_pool_read(struct mem_credit_pool *pool,
+			  struct mem_credit_pool_state *st)
+{
+	atomic_long_set(&st->credits, atomic_long_read(&pool->st.credits));
+	atomic_long_set(&st->held, atomic_long_read(&pool->st.held));
+	st->initial = READ_ONCE(pool->st.initial);
+	st->thick_cost = READ_ONCE(pool->st.thick_cost);
+	st->rate = READ_ONCE(pool->st.rate);
+	st->closed = mem_credit_pool_closed(pool);
+}
+EXPORT_SYMBOL_GPL(mem_credit_pool_read);
+
+/** mem_credit_client_read() - copy a client's counters for diagnostics */
+void mem_credit_client_read(struct mem_credit_client *client,
+			    struct mem_credit_client_state *st)
+{
+	atomic_long_set(&st->limit, atomic_long_read(&client->st.limit));
+	atomic_long_set(&st->held, atomic_long_read(&client->st.held));
+}
+EXPORT_SYMBOL_GPL(mem_credit_client_read);
diff --git a/drivers/cxl/cram/node.c b/drivers/cxl/cram/node.c
index 1116ee1c2eed..b861cb2f2447 100644
--- a/drivers/cxl/cram/node.c
+++ b/drivers/cxl/cram/node.c
@@ -26,6 +26,9 @@
 	(NODE_PRIVATE_CAP_RECLAIM | NODE_PRIVATE_CAP_HOTUNPLUG |	\
 	 NODE_PRIVATE_CAP_DEMOTION)
 
+/* How often the pool re-reads device free space. */
+#define CRAM_REPLENISH_INTERVAL_MS	100
+
 static LIST_HEAD(cram_memory_types);
 
 /**
@@ -70,6 +73,12 @@ int cxl_cram_node_register(struct cxl_cram_ctx *ctx)
 	/* Start kswapd on the private node for LRU aging and writeback. */
 	kswapd_run(ctx->nid);
 
+	rc = mem_credit_replenish_start(&ctx->credits,
+					CRAM_REPLENISH_INTERVAL_MS);
+	if (rc)
+		dev_warn(ctx->cxlds->dev,
+			 "credit replenish worker not started: %d\n", rc);
+
 	dev_info(ctx->cxlds->dev, "node %d up: range=%pra\n",
 		 ctx->nid, &ctx->range);
 	return 0;
@@ -94,6 +103,10 @@ int cxl_cram_node_unregister(struct cxl_cram_ctx *ctx)
 {
 	int rc;
 
+	/* Stop admission before offlining. */
+	mem_credit_replenish_stop(&ctx->credits);
+	mem_credit_close(&ctx->credits);
+
 	rc = offline_and_remove_memory_ranges(&ctx->range, 1);
 	if (rc)
 		return rc;
diff --git a/include/cxl/cram_vendor.h b/include/cxl/cram_vendor.h
index febadd389efc..51dbcf4e4f21 100644
--- a/include/cxl/cram_vendor.h
+++ b/include/cxl/cram_vendor.h
@@ -21,6 +21,7 @@ struct module;
  * @device_id: PCI device ID of the endpoint
  * @probe: bind to the device and return a vendor cookie
  * @remove: optional; free the vendor cookie
+ * @query_capacity: required; free backing in 4KB pages, 0 if unknown
  */
 struct cxl_cram_vendor_ops {
 	struct module *owner;
@@ -30,6 +31,7 @@ struct cxl_cram_vendor_ops {
 
 	int (*probe)(struct cxl_cram_ctx *ctx, void **vendor_data);
 	void (*remove)(void *vendor_data);
+	u64 (*query_capacity)(void *vendor_data);
 };
 
 int cxl_cram_vendor_register(const struct cxl_cram_vendor_ops *ops);
diff --git a/include/linux/mem_credits.h b/include/linux/mem_credits.h
new file mode 100644
index 000000000000..567830492ffc
--- /dev/null
+++ b/include/linux/mem_credits.h
@@ -0,0 +1,170 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _LINUX_MEM_CREDITS_H
+#define _LINUX_MEM_CREDITS_H
+
+#include <linux/types.h>
+#include <linux/atomic.h>
+#include <linux/spinlock_types.h>
+#include <linux/mutex.h>
+#include <linux/workqueue.h>
+
+/*
+ * Credit-based admission for thin-provisioned, device-backed memory.
+ * One credit is one 4K backing page.
+ *
+ * reconcile() resets spendable credits from actual device free space;
+ * begin() books a grant and end() retires it without refunding.
+ * Freed backing returns on the next reconcile().
+ */
+
+#define MEM_CREDIT_UNLIMITED	ULONG_MAX
+
+/**
+ * enum mem_credit_consumption_rate - rate used to charge a grant
+ * @MEM_CREDIT_DEFAULT: use the pool's default rate.
+ * @MEM_CREDIT_THIN: one credit per page.
+ * @MEM_CREDIT_THICK: thick_cost credits per page.
+ */
+enum mem_credit_consumption_rate {
+	MEM_CREDIT_DEFAULT,
+	MEM_CREDIT_THIN,
+	MEM_CREDIT_THICK,
+};
+
+/**
+ * struct mem_credit_ops - device queries
+ * @query_free_credits: free backing in credits; 0 means unknown or full
+ *	and is treated as no free capacity.
+ * @on_reconcile: optional callback after a budget change.
+ */
+struct mem_credit_ops {
+	u64 (*query_free_credits)(void *private);
+	void (*on_reconcile)(void *private);
+};
+
+/**
+ * struct mem_credit_pool_state - pool counters and configuration
+ * @credits: spendable budget, may go negative when over-committed
+ * @held: outstanding grants
+ * @initial: initial budget, for logs and tunables
+ * @floor: minimum spendable credits; grants stop at this floor
+ * @thick_cost: worst-case credits per page for THICK grants
+ * @rate: default consumption rate
+ * @closed: admission stopped
+ */
+struct mem_credit_pool_state {
+	atomic_long_t			credits;
+	atomic_long_t			held;
+	unsigned long			initial;
+	unsigned long			floor;
+	unsigned long			thick_cost;
+	enum mem_credit_consumption_rate	rate;
+	bool				closed;
+};
+
+/**
+ * struct mem_credit_pool - one thin-provisioned store's budget
+ * @st: counters and configuration
+ * @ops: device queries
+ * @private: argument for @ops
+ * @lock: serializes reconcile() calls
+ * @replenish_lock: serializes query and apply
+ * @replenish_work: periodic reconcile worker
+ * @interval_ms: worker interval
+ * @replenish_stopped: worker has been stopped
+ */
+struct mem_credit_pool {
+	struct mem_credit_pool_state	st;
+	const struct mem_credit_ops	*ops;
+	void				*private;
+	spinlock_t			lock;	/* serialize reconcile */
+	struct mutex			replenish_lock;	/* serialize replenish */
+	struct delayed_work		replenish_work;
+	unsigned long			interval_ms;
+	unsigned long			idle_passes;	/* since last budget change */
+	bool				replenish_stopped;
+};
+
+/**
+ * struct mem_credit_client_state - one consumer's state
+ * @limit: cap on this consumer's credits
+ * @held: credits currently held
+ */
+struct mem_credit_client_state {
+	atomic_long_t		limit;
+	atomic_long_t		held;
+};
+
+/**
+ * struct mem_credit_client - one consumer's share of a pool
+ * @st: this consumer's counters
+ * @pool: owning pool
+ *
+ * Register before use and unregister after all call sites are idle.
+ */
+struct mem_credit_client {
+	struct mem_credit_client_state	st;
+	struct mem_credit_pool		*pool;
+};
+
+/** mem_credit_pool_closed() - has admission been stopped? */
+static inline bool mem_credit_pool_closed(struct mem_credit_pool *pool)
+{
+	return READ_ONCE(pool->st.closed);
+}
+
+/**
+ * mem_credit_has_budget() - non-consuming admission probe
+ * @pool: the pool
+ *
+ * True when the pool is open and credits remain above the floor.
+ */
+static inline bool mem_credit_has_budget(struct mem_credit_pool *pool)
+{
+	return !mem_credit_pool_closed(pool) &&
+	       atomic_long_read(&pool->st.credits) >
+		       (long)READ_ONCE(pool->st.floor);
+}
+
+void mem_credit_pool_init(struct mem_credit_pool *pool,
+			  enum mem_credit_consumption_rate rate,
+			  unsigned long thick_cost,
+			  const struct mem_credit_ops *ops, void *private);
+void mem_credit_pool_destroy(struct mem_credit_pool *pool);
+
+void mem_credit_client_register(struct mem_credit_pool *pool,
+				struct mem_credit_client *client,
+				unsigned long limit);
+void mem_credit_client_unregister(struct mem_credit_client *client);
+void mem_credit_set_limit(struct mem_credit_client *client,
+			  unsigned long limit);
+
+long mem_credit_begin(struct mem_credit_client *client,
+		      enum mem_credit_consumption_rate rate,
+		      unsigned long nr_pages);
+void mem_credit_end(struct mem_credit_client *client,
+		    enum mem_credit_consumption_rate rate,
+		    unsigned long nr_pages);
+
+/** mem_credit_begin_default() - begin() at the pool's default rate */
+static inline long mem_credit_begin_default(struct mem_credit_client *client,
+					    unsigned long nr_pages)
+{
+	return mem_credit_begin(client, MEM_CREDIT_DEFAULT, nr_pages);
+}
+
+long mem_credit_reconcile(struct mem_credit_pool *pool, u64 credits_available);
+long mem_credit_replenish(struct mem_credit_pool *pool);
+void mem_credit_close(struct mem_credit_pool *pool);
+
+int mem_credit_replenish_start(struct mem_credit_pool *pool,
+			       unsigned long interval_ms);
+void mem_credit_replenish_stop(struct mem_credit_pool *pool);
+
+/* Diagnostic snapshots. */
+void mem_credit_pool_read(struct mem_credit_pool *pool,
+			  struct mem_credit_pool_state *st);
+void mem_credit_client_read(struct mem_credit_client *client,
+			    struct mem_credit_client_state *st);
+
+#endif /* _LINUX_MEM_CREDITS_H */
