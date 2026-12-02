Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.222.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226286;
	b=m6c7sGcFlE/6lt4JGzV/BmwwQm1twti5zui2ai1Ik+47T+g8Afor1V3CSz5NMFE/5lSL
	 GdeVne4ghR0V46NRPRaNSaENczHS7hdFOvgh6/SfFng//O/TD1w/Ru2L3O8Sk/Jxo9+AR
	 f5ccWRIirVag1/ZwL8OvR7sMIOlOpDgN8ZreoQZhF8FHKUez7b0Xh03pwECFuZnS4rARV
	 XaBWIgVeGZUzzImGv9HxzdHLOpzwL7l+mpEoH99Pt68865upvThYPjnMha+zfsqFEl8JA
	 MNdyCD8jn/l6KNtGgx/iBx0Uqfs3TceZy+KoY0rJKrKBHnzBn5QD3CX8jzmaDnmDUCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226286;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Left-Broad:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=S+cV6/+INRj6lTrsc/6C6JPVYg08Bi9gcepneKymE9w=;
	b=Z6iUYZn1OSrnVp3Wmvjw3/ruJPozNzcSln3I8uleWVRVmaaWSw4kHvjVQDqzWLoPYPTU
	 wrx6eOfqlyJs6O6HoHmwRMgG2XfiTneIeiRdqRy+ba1jFvobwXDqO4QyyZrBDLLAANZ2s
	 cO7GTIL+ip7FKjAvnqujR+yQdADIctbAktG7C4r9Obs+7ANU+1yol1DpyFeuTfNy0JkHq
	 PC2ZWVSlDQ0pGjRiF2py2Z16uNJM0zlyNfzBM6BQZqtsNecyepwYePq+K5Frbw6szJqI9
	 IEgAAfz46ro/I4Q2ynudvSBnrIC5qbT5WmymEH0VRbtxX1oZAYhgL9Kjj37Z6Dlfrzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stgolabs.net;
	spf=fail smtp.mailfrom=stgolabs.net;
	dkim=pass header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=rXGwcoI0;
	arc=none smtp.remote-ip=23.83.222.66
Received: from gecko.ash.relay.mailchannels.net (gecko.ash.relay.mailchannels.net [23.83.222.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7295606A329
	for <linux-cxl@vger.kernel.org>; Wed,  2 Dec 2026 15:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7295606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=rXGwcoI0
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id 2EF7D162C16;
	Wed, 02 Dec 2026 15:44:38 +0000 (UTC)
Received: from pdx1-sub0-mail-a229.dreamhost.com (100-96-12-11.trex-nlb.outbound.svc.cluster.local [100.96.12.11])
	(Authenticated sender: dreamhost)
	by relay.mailchannels.net (Postfix) with ESMTPA id F19971628DE;
	Wed, 02 Dec 2026 15:44:37 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Left-Broad: 38042fbc261182cf_1796226278091_1286007207
X-MC-Loop-Signature: 1796226278091:2570407999
X-MC-Ingress-Time: 1796226278091
Received: from pdx1-sub0-mail-a229.dreamhost.com (pop.dreamhost.com
 [64.90.62.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.96.12.11 (trex/8.0.2);
	Wed, 02 Dec 2026 15:44:38 +0000
Received: from offworld.tailf5af7a.ts.net (unknown [76.167.199.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dave@stgolabs.net)
	by pdx1-sub0-mail-a229.dreamhost.com (Postfix) with ESMTPSA id 4jfhs129D5zV3;
	Wed,  2 Dec 2026 07:44:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
	s=dreamhost; t=1796226277;
	bh=S+cV6/+INRj6lTrsc/6C6JPVYg08Bi9gcepneKymE9w=;
	h=From:To:Cc:Subject:Date:Content-Transfer-Encoding;
	b=rXGwcoI0ClY0ZGQ0pf8lhGRb/EPtFvJFehkQv9BdeWTJg0i9E07WH/P1CftIuUz1H
	 hrvsExsG/UbhDlzus2chW+LQ8uy5i+81wb609Wz3pLzVFxz0MmSoSv2CJ+VHvAgLYV
	 fXUtB/Uk3voHy/M5lE7xnTNgg4w1wrOTwRriawvN386hRQzoF4tNnqB58kfAoxD+xw
	 YQ1KhSgqUUNtECcoIp6WUU9PTCBHJt3lWz8Y5R5YqUGameviU8Yekynqvaz77H6nZj
	 36/mk/YuiVIyRkPDFMUrK/C4H8sl/6WuXnV1LuBCcuoZKN69BJC35pZoTCvrYoovTL
	 v09LZ4WEOqJww==
From: Davidlohr Bueso <dave@stgolabs.net>
To: dave.jiang@intel.com
Cc: jic23@kernel.org,
	alison.schofield@intel.com,
	ming.li@zohomail.com,
	icheng@nvidia.com,
	benjamin.cheatham@amd.com,
	unsung0317@gmail.com,
	linux-cxl@vger.kernel.org,
	dave@stgolabs.net
Subject: [PATCH v2 06/10] cxl/mbox: Stronger cxl_mbox_background_complete() semantics
Date: Wed,  2 Dec 2026 07:44:00 -0800
Message-Id: <20261202154404.4016305-7-dave@stgolabs.net>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261202154404.4016305-1-dave@stgolabs.net>
References: <20261202154404.4016305-1-dave@stgolabs.net>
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

Account for all situations where hw has no on-going background
command. Current semantics do no change with this patch, but will
serve for later supporting cancel requests. As such rename the
helper accordingly.

Reviewed-by: Jonathan Cameron <jic23@kernel.org>
Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>
---
 drivers/cxl/pci.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/cxl/pci.c b/drivers/cxl/pci.c
index 8cb9c5e48489..ef4853296e86 100644
--- a/drivers/cxl/pci.c
+++ b/drivers/cxl/pci.c
@@ -112,12 +112,12 @@ static int cxl_request_irq(struct cxl_dev_state *cxlds, int irq,
 					 dev_id);
 }
 
-static bool cxl_mbox_background_complete(struct cxl_dev_state *cxlds)
+static bool cxl_mbox_background_done(struct cxl_dev_state *cxlds)
 {
 	u64 reg;
 
-	reg = readq(cxlds->regs.mbox + CXLDEV_MBOX_BG_CMD_STATUS_OFFSET);
-	return FIELD_GET(CXLDEV_MBOX_BG_CMD_COMMAND_PCT_MASK, reg) == 100;
+	reg = readq(cxlds->regs.mbox + CXLDEV_MBOX_STATUS_OFFSET);
+	return FIELD_GET(CXLDEV_MBOX_STATUS_BG_CMD, reg) == 0;
 }
 
 static irqreturn_t cxl_pci_mbox_irq(int irq, void *id)
@@ -129,7 +129,7 @@ static irqreturn_t cxl_pci_mbox_irq(int irq, void *id)
 	struct cxl_mailbox *cxl_mbox = &cxlds->cxl_mbox;
 	struct cxl_memdev_state *mds = to_cxl_memdev_state(cxlds);
 
-	if (!cxl_mbox_background_complete(cxlds))
+	if (!cxl_mbox_background_done(cxlds))
 		return IRQ_NONE;
 
 	reg = readq(cxlds->regs.mbox + CXLDEV_MBOX_BG_CMD_STATUS_OFFSET);
@@ -159,7 +159,7 @@ static void cxl_mbox_bgpoll_work(struct work_struct *work)
 	struct cxl_mailbox *cxl_mbox = &cxlds->cxl_mbox;
 
 	mutex_lock(&cxl_mbox->mbox_mutex);
-	if (cxl_mbox_background_complete(cxlds)) {
+	if (cxl_mbox_background_done(cxlds)) {
 		mds->bg.poll_tmo_secs = 0;
 		if (mds->bg.opcode == CXL_MBOX_OP_SANITIZE &&
 		    mds->security.sanitize_node)
@@ -371,7 +371,7 @@ static int cxl_pci_mbox_send(struct cxl_mailbox *cxl_mbox,
 
 	scoped_guard(mutex, &cxl_mbox->mbox_mutex) {
 		/*
-		 * Ensure cxl_mbox_background_complete() checks are safe
+		 * Ensure cxl_mbox_background_done() checks are safe
 		 * amongst each other: no new bg operation can occur in
 		 * between while polling.
 		 */
@@ -397,7 +397,7 @@ static int cxl_pci_mbox_send(struct cxl_mailbox *cxl_mbox,
 		timeout = cmd->poll_interval_ms;
 		for (i = 0; i < cmd->poll_count; i++) {
 			if (rcuwait_wait_event_timeout(&cxl_mbox->mbox_wait,
-				       cxl_mbox_background_complete(cxlds),
+				       cxl_mbox_background_done(cxlds),
 				       TASK_UNINTERRUPTIBLE,
 				       msecs_to_jiffies(timeout)) > 0)
 				break;
@@ -408,7 +408,7 @@ static int cxl_pci_mbox_send(struct cxl_mailbox *cxl_mbox,
 		 * until the next successful command submission and the driver
 		 * can get back in sync with the hardware state.
 		 */
-		if (!cxl_mbox_background_complete(cxlds)) {
+		if (!cxl_mbox_background_done(cxlds)) {
 			dev_err(dev, "timeout waiting for background (%d ms)\n",
 				timeout * cmd->poll_count);
 			rc = -ETIMEDOUT;
-- 
2.39.5

