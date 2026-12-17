Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504591;
	b=jB80rW7s9aLH4gSduaJRbO00E7Ihv9MzAp8f0bxnqI0zjBAsrvHX9VPTrBy6Ha+Ff8xJ
	 /c6ZO5LFOjWEGiSWpj8hi4Z/EN+32YWuuCg4eaUQqXjF/m13KtB4h5tjJ4XexfJ67x5xc
	 mv/Aqubn1nUor8EjiO8h7DGjMa96FjyPwthtWsNJYeyVFhLMV3qgkeO0t0/VdaXWj2zCR
	 C8RQb/OUhvLDFcQ2oD1J9o7/tjlNr0JqzaF9HS2SkO9ssZ5EjrUGZlGKJ7pRYdR3j3fmv
	 3HfaR9LZOv9DFWJORKx+gsRJXZUycncsLZl3qbjRP0ZAWjAnnfV697DblPEBZJIKcGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504591;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=U6lRHAp3WdYgXeASn9U2aoO2hb8Lkh289IW6gIr5d/Y=;
	b=BEuCpvNkuefoQWJra79boC5DWGBWQ+m7/gvyp/qmOz//FSQ1voVuh3v1ksnN+POjDHDf
	 uZ2/llzAyUAijhBVVD9tdwprIrvPa1dRimB6S+ngB00+8WaFyz4Nk3lM1DPvZ/eicR6pX
	 R9F+X7ruwcUZGDw63Pjz5ggUg+pEtrMYDtyqGTwx7iy4VmFq824Pcg7lAb/LtE0avUuq3
	 WaOVaq7ezJQBgFVqxC3BWJfqA91TaTUanqMPQw2Y9YUHupTh5nlA41+lb103gdqM/zgRE
	 ULqRJyLDyPCZPk/TL0wawX4sgknpcs/mm+ZOkCKGBffWQ7gwsCbjVc4e+Aa/kAR51Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=ekjqU9aF;
	arc=none smtp.remote-ip=203.254.224.33
Received: from mailout3.samsung.com (mailout3.samsung.com [203.254.224.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56CEA606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 10:49:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56CEA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=ekjqU9aF
Received: from epcas5p2.samsung.com (unknown [182.195.41.40])
	by mailout3.samsung.com (KnoxPortal) with ESMTP id 20261217104948epoutp03e6953815e83afda8234abb110d8d8761~yBOZULaDo0565905659epoutp03z
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 10:49:48 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout3.samsung.com 20261217104948epoutp03e6953815e83afda8234abb110d8d8761~yBOZULaDo0565905659epoutp03z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797504588;
	bh=U6lRHAp3WdYgXeASn9U2aoO2hb8Lkh289IW6gIr5d/Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ekjqU9aFzsj7amk9UlQW/erFbv+FZTfPFAF2OfsvU01bCvlGtiW0vHhmWEOFsq0Fk
	 7By0h98yfIQasBACS46YRrMfeL4/cgKtclbeu3p5ecov95FC3InkKdMrBxq6D0EV7i
	 SHKUKK46oDXB00dknLPVHzwrG4SHgonI8gkzVRx8=
Received: from epsnrtp02.localdomain (unknown [182.195.42.154]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPS id
	20261217104948epcas5p1ddd0dfaf40c2562c4ddeb2b31bfd6255~yBOY2xXdj1609016090epcas5p1L;
	Thu, 17 Dec 2026 10:49:48 +0000 (GMT)
Received: from epcas5p4.samsung.com (unknown [182.195.38.95]) by
	epsnrtp02.localdomain (Postfix) with ESMTP id 4jqnbv2cpsz2SSKZ; Thu, 17 Dec
	2026 10:49:47 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPA id
	20261217100709epcas5p1f879c4c992d685b6bf3f593fcbc492a8~yApKRUdYT1947219472epcas5p1h;
	Thu, 17 Dec 2026 10:07:09 +0000 (GMT)
Received: from arun-B560M-DS3H-V2.samsungds.net (unknown [107.99.41.170]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261217100708epsmtip1b7a67f48d8bc63c44ee8eca33df7edb7~yApIufuLJ3009130091epsmtip1N;
	Thu, 17 Dec 2026 10:07:08 +0000 (GMT)
From: Arun George <arun.george@samsung.com>
To: linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net,
	jic23@kernel.org, dave@stgolabs.net, david@kernel.org, ljs@kernel.org
Cc: arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com,
	Arun George <arun.george@samsung.com>, Vikash Kumar <vikash.k5@samsung.com>
Subject: [RFC PATCH 12/14] cxl/cram: introduce rate-limiter for cram credit
 pool
Date: Thu, 17 Dec 2026 23:23:51 +0530
Message-Id: <20261217175353.3734845-13-arun.george@samsung.com>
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
X-CMS-MailID: 20261217100709epcas5p1f879c4c992d685b6bf3f593fcbc492a8
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261217100709epcas5p1f879c4c992d685b6bf3f593fcbc492a8
References: <20261217175353.3734845-1-arun.george@samsung.com>
	<CGME20261217100709epcas5p1f879c4c992d685b6bf3f593fcbc492a8@epcas5p1.samsung.com>

Some compressed memories might require to throttle write bandwidth
while dealing with highly compressible workloads; hence adding a
rate-limiter for the same.

Add a token bucket (pages/sec, 0=off) and spend tokens before credit
admission, so deferred pages do not consume budget.  Refill from the
sweep, capped at one second of tokens.

The sweep worker thread now runs even without a trim source because
it does the refill for rate-limiter as well.

Signed-off-by: Vikash Kumar <vikash.k5@samsung.com>
Signed-off-by: Arun George <arun.george@samsung.com>
---
 drivers/cxl/cram/cram.c |  11 ++++
 drivers/cxl/cram/cram.h |   7 +++
 drivers/cxl/cram/node.c | 112 ++++++++++++++++++++++++++++++++--------
 3 files changed, 108 insertions(+), 22 deletions(-)

diff --git a/drivers/cxl/cram/cram.c b/drivers/cxl/cram/cram.c
index cff4ece2c7f9..1fcd9fe0cebe 100644
--- a/drivers/cxl/cram/cram.c
+++ b/drivers/cxl/cram/cram.c
@@ -39,6 +39,17 @@ module_param(provision, uint, 0444);
 MODULE_PARM_DESC(provision,
 		 "node provisioning: 0=write-controlled (default), 1=writeable");
 
+/*
+ * Demotion ingest cap in pages per second, 0 for unlimited.  THIN
+ * admission has no rate brake while compression holds, so a dump of
+ * compressible pages can overrun the device at full kswapd speed.
+ * Throttling defers admission but does not close the reclaim probe.
+ */
+unsigned int demotion_rate_limit;
+module_param(demotion_rate_limit, uint, 0644);
+MODULE_PARM_DESC(demotion_rate_limit,
+		 "cap demotion into the node at N pages/sec (0=off)");
+
 static enum cram_provision cram_provision_mode(void)
 {
 	if (provision > CRAM_PROV_WRITEABLE) {
diff --git a/drivers/cxl/cram/cram.h b/drivers/cxl/cram/cram.h
index b36a35cf04d4..cff50d34b4bf 100644
--- a/drivers/cxl/cram/cram.h
+++ b/drivers/cxl/cram/cram.h
@@ -36,6 +36,9 @@ enum cram_provision {
 	CRAM_PROV_WRITEABLE = 1,
 };
 
+/* Demotion-rate limit (cram.c), pages/sec, 0 for unlimited. */
+extern unsigned int demotion_rate_limit;
+
 /* Per-device CRAM driver context. */
 struct cxl_cram_ctx {
 	struct cxl_region	*cxlr;
@@ -76,6 +79,10 @@ struct cxl_cram_ctx {
 	unsigned long		wralloc_pfn_base;
 	unsigned long		wralloc_pfn_cnt;
 
+	/* demotion token bucket, refilled by the sweep (node.c) */
+	atomic_long_t		demote_tokens;
+	unsigned long		demote_refill;
+
 	/* trim sweep (node.c) */
 	struct workqueue_struct	*trim_wq;
 	struct delayed_work	sweep_work;
diff --git a/drivers/cxl/cram/node.c b/drivers/cxl/cram/node.c
index 1383a1fcef82..3e28eabdb3c2 100644
--- a/drivers/cxl/cram/node.c
+++ b/drivers/cxl/cram/node.c
@@ -47,6 +47,37 @@
 
 static LIST_HEAD(cram_memory_types);
 
+static unsigned long cram_demote_rate(void)
+{
+	return min_t(u64, READ_ONCE(demotion_rate_limit), LONG_MAX);
+}
+
+/*
+ * Take up to @want pages from the rate-limit bucket.  Lockless; runs
+ * under RCU from demotion target selection.
+ */
+static unsigned long cram_demote_take(struct cxl_cram_ctx *ctx,
+				      unsigned long want)
+{
+	long rate = cram_demote_rate();
+	long tokens;
+
+	if (!rate || !want)
+		return want;
+
+	tokens = atomic_long_read(&ctx->demote_tokens);
+	for (;;) {
+		unsigned long take;
+
+		if (tokens <= 0)
+			return 0;
+		take = min_t(unsigned long, tokens, want);
+		if (atomic_long_try_cmpxchg(&ctx->demote_tokens, &tokens,
+					    tokens - (long)take))
+			return take;
+	}
+}
+
 /*
  * Admission fn for node_private.allow_placement. Book the batch from
  * the credit pool; the completion hook retires it.
@@ -56,9 +87,15 @@ static unsigned long cram_np_allow_placement(struct node_private *np,
 {
 	struct cxl_cram_ctx *ctx =
 		container_of(np, struct cxl_cram_ctx, np);
+	unsigned long admitted, granted;
 
-	return mem_credit_begin(&ctx->demotion_client, MEM_CREDIT_THIN,
-				nr_pages);
+	admitted = cram_demote_take(ctx, nr_pages);
+	granted = mem_credit_begin(&ctx->demotion_client, MEM_CREDIT_THIN,
+				   admitted);
+	if (granted < admitted && READ_ONCE(demotion_rate_limit))
+		atomic_long_add(admitted - granted, &ctx->demote_tokens);
+
+	return granted;
 }
 
 /*
@@ -512,6 +549,32 @@ static void cxl_cram_sweep_fn(struct work_struct *work)
 		}
 	}
 
+	/*
+	 * Refill for the time since the last pass, capped at one second's
+	 * worth so an idle interval cannot bank a burst.  Advance only on
+	 * whole tokens so sub-second passes keep their fraction.
+	 */
+	if (READ_ONCE(demotion_rate_limit)) {
+		long rate = cram_demote_rate();
+		unsigned long now = jiffies;
+		u64 add = (u64)rate * (now - ctx->demote_refill) / HZ;
+
+		if (add) {
+			long cur;
+
+			ctx->demote_refill = now;
+			cur = atomic_long_read(&ctx->demote_tokens);
+			while (cur < rate) {
+				long new = cur + min_t(u64, add,
+						       (u64)(rate - cur));
+
+				if (atomic_long_try_cmpxchg(&ctx->demote_tokens,
+							    &cur, new))
+					break;
+			}
+		}
+	}
+
 	if (did_work)
 		interval = CRAM_SWEEP_BUSY_INTERVAL_MS;
 
@@ -643,20 +706,27 @@ int cxl_cram_node_register(struct cxl_cram_ctx *ctx,
 		}
 
 		mutex_init(&ctx->trim_lock);
-		ctx->trim_wq = alloc_workqueue("cram_trim%d", WQ_UNBOUND, 1,
-					       ctx->nid);
-		if (!ctx->trim_wq) {
-			rc = -ENOMEM;
-			goto err_mutex;
-		}
+	}
 
-		INIT_DELAYED_WORK(&ctx->sweep_work, cxl_cram_sweep_fn);
-		WRITE_ONCE(ctx->sweep_stopped, false);
-		atomic_long_set(&ctx->trim_ok, 0);
-		atomic_long_set(&ctx->trim_fail, 0);
-		atomic_long_set(&ctx->fence_timeout, 0);
+	/*
+	 * The sweep also refills the demotion bucket, so it runs even
+	 * without a vendor trim source.
+	 */
+	ctx->trim_wq = alloc_workqueue("cram_trim%d", WQ_UNBOUND, 1,
+				       ctx->nid);
+	if (!ctx->trim_wq) {
+		rc = -ENOMEM;
+		goto err_mutex;
 	}
 
+	INIT_DELAYED_WORK(&ctx->sweep_work, cxl_cram_sweep_fn);
+	WRITE_ONCE(ctx->sweep_stopped, false);
+	atomic_long_set(&ctx->trim_ok, 0);
+	atomic_long_set(&ctx->trim_fail, 0);
+	atomic_long_set(&ctx->fence_timeout, 0);
+	atomic_long_set(&ctx->demote_tokens, cram_demote_rate());
+	ctx->demote_refill = jiffies;
+
 	rc = add_private_memory_driver_managed(ctx->nid, ctx->range.start,
 					       range_len(&ctx->range),
 					       "System RAM (cram)",
@@ -683,10 +753,10 @@ int cxl_cram_node_register(struct cxl_cram_ctx *ctx,
 			dev_warn(ctx->cxlds->dev,
 				 "free page reporting not registered: %d; falling back to bounded sweep trim\n",
 				 rc);
-
-		queue_delayed_work(ctx->trim_wq, &ctx->sweep_work, 0);
 	}
 
+	queue_delayed_work(ctx->trim_wq, &ctx->sweep_work, 0);
+
 	rc = mem_credit_replenish_start(&ctx->credits,
 					CRAM_REPLENISH_INTERVAL_MS);
 	if (rc)
@@ -738,14 +808,12 @@ int cxl_cram_node_unregister(struct cxl_cram_ctx *ctx)
 	 * in-flight reporting cycle, and sweep_stopped makes the sweep
 	 * exit instead of re-arming.
 	 */
-	if (ctx->trim_enabled) {
-		WRITE_ONCE(ctx->sweep_stopped, true);
-		if (ctx->reporting_registered) {
-			page_reporting_unregister(&ctx->prdev);
-			ctx->reporting_registered = false;
-		}
-		cancel_delayed_work_sync(&ctx->sweep_work);
+	WRITE_ONCE(ctx->sweep_stopped, true);
+	if (ctx->reporting_registered) {
+		page_reporting_unregister(&ctx->prdev);
+		ctx->reporting_registered = false;
 	}
+	cancel_delayed_work_sync(&ctx->sweep_work);
 
 	/* Stop admission before offlining. */
 	mem_credit_replenish_stop(&ctx->credits);
