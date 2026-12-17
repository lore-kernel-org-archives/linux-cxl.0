Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504593;
	b=CXyUoDp18ggptougvJc2Td2zbuXIP3BMMgqLz8ZjwLE9/DEWqPpQFED6FQ2k5v0ePJTs
	 4DzURLM+i02CcBuxMmoRH0iqSDlvB4H8qsZplZNrrLSLtz9omBJBHX0oX8ljLRKjEQDBx
	 0fRqdxUsBD8TFTTqCQ/9bCKcrbvaZ7Wu5UbFac6cWn6x83HUytStFe7cnQNeh1T03ja8R
	 lQy0QMtglFzSea6oSy32mr6YnifFA4L1geTIdTYrPdiDr5TbFWOrGJq5FFJOI+kZV/i+t
	 Q5xko1tJ7/31S4vNPPS8EAws4/lHXVqWuKR0nt245B2nhfCgdMX6dxKz3VXxwmWoNMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504593;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=OtcQ9KzWVnq3TS3k9hqIHIv6o8TDIX7QzaAmfPY8lho=;
	b=jTy67GqmzE8fdgeTtM1xCqbFgKajD/0P7jCsawI62sk3we23bTVrQn68WbVfoKPFn9Ga
	 XmY2TXknxzuYySf04YpDevg3nnonNpPU5WUe15kIPaZn4bGt/VK9mOGttNCn3sM+Dwlux
	 uRRKXBkptT7yEZqtfmuo+svjt2fpadDzxZ9bz+mosEdouR9Rxx6t2qUC51TvpxZaY681J
	 mXNAvx97Lhu4QHYf+eCHqJM6KYwVMN/uMm6J1eGOvb5a6oOnOhgPQsIQStmZYxcevtp26
	 59vN7SvW4BJNZD1o+BC6YLOobmlYJc22CC3kcikv/P5rV0HCxt+xpTpRYbUcoW3coww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b="KYsLX/78";
	arc=none smtp.remote-ip=203.254.224.34
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 311F2606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 10:49:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 311F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=KYsLX/78
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261217104951epoutp04149a3fda3ae0cd3baf1520e151279c94~yBOb9AX651290912909epoutp04E
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 10:49:51 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261217104951epoutp04149a3fda3ae0cd3baf1520e151279c94~yBOb9AX651290912909epoutp04E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797504591;
	bh=OtcQ9KzWVnq3TS3k9hqIHIv6o8TDIX7QzaAmfPY8lho=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=KYsLX/78Jz+ePeJfiU3rZE/l3ZNeEgp1lmizsP+uYiH+W2V7eVrc9aZVhLPRQlcPV
	 llIFUm4aH4I3ZfeEx3UouP7zN4eJwiqv7AbYaL6zBk9j5nF1nohfaVnpiwxiuKCyeB
	 XltG6Ztd4H7c0xJ/Z+7/Co5UUR1FVO0gYMYUzUuI=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPS id
	20261217104950epcas5p3b12a7ec60e22c55d9ec7810aa77ca0e2~yBObbsRs_1204812048epcas5p3a;
	Thu, 17 Dec 2026 10:49:50 +0000 (GMT)
Received: from epcas5p3.samsung.com (unknown [182.195.38.86]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jqnby0v35z3hhT7; Thu, 17 Dec
	2026 10:49:50 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPA id
	20261217100711epcas5p4432fd5a7b13f1c677b01d7d34f5457bd~yApMDMaop0268302683epcas5p4D;
	Thu, 17 Dec 2026 10:07:11 +0000 (GMT)
Received: from arun-B560M-DS3H-V2.samsungds.net (unknown [107.99.41.170]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261217100710epsmtip1365d44b39279198ad9489c0daca6e76a~yApKgaozP3008730087epsmtip1-;
	Thu, 17 Dec 2026 10:07:09 +0000 (GMT)
From: Arun George <arun.george@samsung.com>
To: linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net,
	jic23@kernel.org, dave@stgolabs.net, david@kernel.org, ljs@kernel.org
Cc: arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com,
	Arun George <arun.george@samsung.com>, Vikash Kumar <vikash.k5@samsung.com>
Subject: [RFC PATCH 13/14] cxl/cram: trigger replenish on credit exhaustion
Date: Thu, 17 Dec 2026 23:23:52 +0530
Message-Id: <20261217175353.3734845-14-arun.george@samsung.com>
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
X-CMS-MailID: 20261217100711epcas5p4432fd5a7b13f1c677b01d7d34f5457bd
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261217100711epcas5p4432fd5a7b13f1c677b01d7d34f5457bd
References: <20261217175353.3734845-1-arun.george@samsung.com>
	<CGME20261217100711epcas5p4432fd5a7b13f1c677b01d7d34f5457bd@epcas5p4.samsung.com>

Wake the replenish worker early when admission is refused, instead of
waiting for the next timer interval.  Kicks are rate-limited and armed
under the pool lock so stop cannot miss a late queue.

Signed-off-by: Vikash Kumar <vikash.k5@samsung.com>
Signed-off-by: Arun George <arun.george@samsung.com>
---
 drivers/cxl/cram/credit.c   | 40 ++++++++++++++++++++++++++++++++++++-
 drivers/cxl/cram/node.c     |  5 ++++-
 include/linux/mem_credits.h |  4 ++++
 3 files changed, 47 insertions(+), 2 deletions(-)

diff --git a/drivers/cxl/cram/credit.c b/drivers/cxl/cram/credit.c
index 6c4b3a2a35b5..25fe950bdf37 100644
--- a/drivers/cxl/cram/credit.c
+++ b/drivers/cxl/cram/credit.c
@@ -116,6 +116,7 @@ void mem_credit_pool_init(struct mem_credit_pool *pool,
 	INIT_DELAYED_WORK(&pool->replenish_work, mem_credit_replenish_work_fn);
 	WRITE_ONCE(pool->interval_ms, 0);
 	WRITE_ONCE(pool->idle_passes, 0);
+	pool->last_kick = 0;
 	WRITE_ONCE(pool->replenish_stopped, true);
 }
 EXPORT_SYMBOL_GPL(mem_credit_pool_init);
@@ -195,8 +196,10 @@ long mem_credit_begin(struct mem_credit_client *client,
 	 */
 	spendable = atomic_long_read(&pool->st.credits) -
 		    (long)READ_ONCE(pool->st.floor);
-	if (spendable <= 0)
+	if (spendable <= 0) {
+		mem_credit_replenish_kick(pool);
 		return 0;
+	}
 
 	avail = client_avail(client, min_t(unsigned long, spendable,
 					   nr_pages * page_cost));
@@ -209,6 +212,7 @@ long mem_credit_begin(struct mem_credit_client *client,
 	took = credit_take(&pool->st.credits, avail);
 	if (unlikely(!took)) {
 		atomic_long_sub(avail, &pool->st.held);
+		mem_credit_replenish_kick(pool);
 		return 0;
 	}
 
@@ -401,11 +405,45 @@ EXPORT_SYMBOL_GPL(mem_credit_replenish_start);
  */
 void mem_credit_replenish_stop(struct mem_credit_pool *pool)
 {
+	spin_lock(&pool->lock);
 	WRITE_ONCE(pool->replenish_stopped, true);
+	spin_unlock(&pool->lock);
 	cancel_delayed_work_sync(&pool->replenish_work);
 }
 EXPORT_SYMBOL_GPL(mem_credit_replenish_stop);
 
+/**
+ * mem_credit_replenish_kick() - wake the replenish worker early
+ * @pool: the pool
+ *
+ * Rate-limited to one kick per half-interval.  Safe in atomic/RCU
+ * context.
+ */
+void mem_credit_replenish_kick(struct mem_credit_pool *pool)
+{
+	unsigned long interval, half, now;
+
+	spin_lock(&pool->lock);
+	if (READ_ONCE(pool->replenish_stopped))
+		goto out;
+
+	interval = READ_ONCE(pool->interval_ms);
+	if (!interval)
+		goto out;
+
+	half = max_t(unsigned long, msecs_to_jiffies(interval) / 2, 1);
+	now = jiffies;
+	if (pool->last_kick &&
+	    time_before(now, pool->last_kick + half))
+		goto out;
+
+	pool->last_kick = now;
+	mod_delayed_work(system_wq, &pool->replenish_work, 0);
+out:
+	spin_unlock(&pool->lock);
+}
+EXPORT_SYMBOL_GPL(mem_credit_replenish_kick);
+
 /**
  * mem_credit_pool_read() - copy the pool counters for diagnostics
  * @pool: the pool to snapshot
diff --git a/drivers/cxl/cram/node.c b/drivers/cxl/cram/node.c
index 3e28eabdb3c2..5282d41cacc4 100644
--- a/drivers/cxl/cram/node.c
+++ b/drivers/cxl/cram/node.c
@@ -157,8 +157,11 @@ static unsigned long cram_np_wralloc_reserve(struct node_private *np,
 
 	spendable = atomic_long_read(&ctx->credits.st.credits) -
 		    (long)READ_ONCE(ctx->credits.st.floor);
-	if (spendable < (long)charge)
+	if (spendable < (long)charge) {
+		/* This refusal bypasses mem_credit_begin(). */
+		mem_credit_replenish_kick(&ctx->credits);
 		return 0;
+	}
 
 	granted = mem_credit_begin(&ctx->wralloc_client, ctx->wralloc_rate,
 				   nr_pages);
diff --git a/include/linux/mem_credits.h b/include/linux/mem_credits.h
index 567830492ffc..d6cc71adbcfa 100644
--- a/include/linux/mem_credits.h
+++ b/include/linux/mem_credits.h
@@ -71,6 +71,8 @@ struct mem_credit_pool_state {
  * @replenish_lock: serializes query and apply
  * @replenish_work: periodic reconcile worker
  * @interval_ms: worker interval
+ * @idle_passes: passes since the last budget change
+ * @last_kick: jiffies of the last exhaustion kick
  * @replenish_stopped: worker has been stopped
  */
 struct mem_credit_pool {
@@ -82,6 +84,7 @@ struct mem_credit_pool {
 	struct delayed_work		replenish_work;
 	unsigned long			interval_ms;
 	unsigned long			idle_passes;	/* since last budget change */
+	unsigned long			last_kick;
 	bool				replenish_stopped;
 };
 
@@ -160,6 +163,7 @@ void mem_credit_close(struct mem_credit_pool *pool);
 int mem_credit_replenish_start(struct mem_credit_pool *pool,
 			       unsigned long interval_ms);
 void mem_credit_replenish_stop(struct mem_credit_pool *pool);
+void mem_credit_replenish_kick(struct mem_credit_pool *pool);
 
 /* Diagnostic snapshots. */
 void mem_credit_pool_read(struct mem_credit_pool *pool,
