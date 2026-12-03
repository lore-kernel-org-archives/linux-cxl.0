Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.209.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796340807;
	b=qAh9XZ5YFn4b7SJexE8v/smc1tf7hSjOdpTOAAcl6oNYuJfTsDF4UQ9ceNPJNefKlA2O
	 pMjIqACJFPBO1r+w2GQ35u7ezvPoypPNgNUiH8Q73zQmxYSMC6ju5d02GKtIY0Vxpy9rw
	 YSHtoNS2qRkiXpjFCduGWd0g7xKB0arLEHtJhDLMjY0qJCUh4I2IoQxslXIGCPU3uOTAZ
	 4gPDPFn5eBM0sSdlaaPTlg8KQU7seQEtP4dvzUE/oK5O9lmvUWeLxB4m0PpnlCHVrhG1V
	 Lg1WvO4RFzw8nCe76yjJeG9v+x5YUGiQjb/rq9fLKCA/Fc9Pwwl/BWcaRVB1xzQFXCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796340807;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Illustrious-Left:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fhn/H2dVAnsdw4utBhou0LjMZeTxhwJdE3EGzsnpM6w=;
	b=nqku3XE/Bwv0rvvswJgm9Yn+XBGbbAVT3OPx+rwn/VFXGNrqtGXYGdc3p5vZ0bjLwwCB
	 f15Nf4nweddfm6HIl7c407gtBC8c2RyvwzYwHhGC1zeGOz1CClUOzDAdwUvHtqLTAoqm5
	 VI36e+OLoz/y5uvyMsqQIpWQKy0bzsDxq9aIG24uegAmvjV4XE54Aydd2xBfyRYiA59ro
	 4YZBMPRl0x6zGxt5VXBv3wj29LN4LayO6zEuwKdi+XWehnFzBkrEBqy5sj4Rd2O91ii7A
	 Dj88a0/sSzni7cO1wf5dq3wHoxsz9iGwyGpsOHbT53t7AWXLlauudGAuUBvTtUMolJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stgolabs.net;
	spf=fail smtp.mailfrom=stgolabs.net;
	dkim=pass header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=Hi2YVFTJ;
	arc=none smtp.remote-ip=23.83.209.135
Received: from olivedrab.birch.relay.mailchannels.net (olivedrab.birch.relay.mailchannels.net [23.83.209.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 902AE606A32C
	for <linux-cxl@vger.kernel.org>; Thu,  3 Dec 2026 23:33:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 902AE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=Hi2YVFTJ
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id AC12B4C1C6A;
	Thu, 03 Dec 2026 23:33:20 +0000 (UTC)
Received: from pdx1-sub0-mail-a245.dreamhost.com (trex-green-1.trex.outbound.svc.cluster.local [100.96.9.252])
	(Authenticated sender: dreamhost)
	by relay.mailchannels.net (Postfix) with ESMTPA id 83D3E4C1C7E;
	Thu, 03 Dec 2026 23:33:20 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Illustrious-Left: 5ca864cc289a5010_1796340800622_2280398683
X-MC-Loop-Signature: 1796340800621:3084678628
X-MC-Ingress-Time: 1796340800621
Received: from pdx1-sub0-mail-a245.dreamhost.com (pop.dreamhost.com
 [64.90.62.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.96.9.252 (trex/8.0.2);
	Thu, 03 Dec 2026 23:33:20 +0000
Received: from offworld.tailf5af7a.ts.net (unknown [76.167.199.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dave@stgolabs.net)
	by pdx1-sub0-mail-a245.dreamhost.com (Postfix) with ESMTPSA id 4jgWCM6wBtz1055;
	Thu,  3 Dec 2026 15:33:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
	s=dreamhost; t=1796340800;
	bh=fhn/H2dVAnsdw4utBhou0LjMZeTxhwJdE3EGzsnpM6w=;
	h=From:To:Cc:Subject:Date:Content-Transfer-Encoding;
	b=Hi2YVFTJqu3EDZYJ7FxA9K29AQERJU5f6uy4kHt/HOIzHbc7sjVuTKoY3CV3yBP5L
	 R04Gbo4j4mSRNtMruE2iwsDMiLifqISpr5aAAma6DbPmVz7jOYzozeogSm4DDSUWIP
	 gxtFS47vOKQcFJv1WeMMQBk66iZrtOrarNJkcCmcv2OVCs83KVQ+jF12J3SJqcWIjK
	 MUzcUJ11+/Bl5auNdQLZNaTAebCJW7HgW9yqdk4AaJe9PjodME5p8OPEzTuDSUauhf
	 qvC0Py97iEiZ5plZXxuXcAvxEn+Re2AgWB9TcZZs2NA/t5eTIE8iDo7RXSMuhTBsYR
	 T0hjT9RdzQ9Yg==
From: Davidlohr Bueso <dave@stgolabs.net>
To: mst@redhat.com,
	jic23@kernel.org
Cc: junjie.cao@linux.dev,
	anisa.su@samsung.com,
	qemu-devel@nongnu.org,
	linux-cxl@vger.kernel.org,
	dave@stgolabs.net
Subject: [PATCH -qemu 2/2] hw/cxl: Add Clear Log
Date: Thu,  3 Dec 2026 15:32:54 -0800
Message-Id: <20261203233254.301767-3-dave@stgolabs.net>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261203233254.301767-1-dave@stgolabs.net>
References: <20261203233254.301767-1-dave@stgolabs.net>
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

Add Clear Log (0403h) and let the Component State Dump Log be cleared
with it. A fetch sequence that was under way is told the log changed
with Interrupted, unless the log was empty to begin with, which is the
case while a Populate Log runs: there is nothing to clear, and the
operation carries on. Clear Log returns Invalid Input for the CEL, and
Invalid Log for anything else.

Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>
---
 hw/cxl/cxl-mailbox-utils.c | 44 ++++++++++++++++++++++++++++++++++----
 1 file changed, 40 insertions(+), 4 deletions(-)

diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
index 5ef099ab020f..b1f39be27b03 100644
--- a/hw/cxl/cxl-mailbox-utils.c
+++ b/hw/cxl/cxl-mailbox-utils.c
@@ -85,6 +85,7 @@ enum {
         #define GET_SUPPORTED 0x0
         #define GET_LOG       0x1
         #define GET_LOG_CAPABILITIES 0x2
+        #define CLEAR_LOG     0x3
         #define POPULATE_LOG  0x4
     FEATURES    = 0x05,
         #define GET_SUPPORTED 0x0
@@ -1192,7 +1193,7 @@ static bool cxl_log_capabilities(CXLCCI *cci, const QemuUUID *uuid,
     }
 
     if (cxl_cci_has_csdl(cci) && qemu_uuid_is_equal(uuid, &csdl_uuid)) {
-        *flags = CXL_LOG_CAP_POPULATE;
+        *flags = CXL_LOG_CAP_CLEAR | CXL_LOG_CAP_POPULATE;
         return true;
     }
 
@@ -1240,9 +1241,9 @@ static CXLRetCode cmd_logs_get_supported(const struct cxl_cmd *cmd,
 /*
  * CXL r4.0 Section 8.2.10.5.2.3: Component State Dump Log
  *
- * The log only changes through Populate Log, which leaves it empty until
- * the background operation completes. A fetch sequence therefore always
- * reads the log as it was at offset 0, or is told that it changed.
+ * The log only changes through Clear Log and Populate Log, which leaves it
+ * empty until the background operation completes. A fetch sequence therefore
+ * always reads the log as it was at offset 0, or is told that it changed.
  */
 static CXLRetCode cxl_get_csdl(CXLCCI *cci, uint32_t offset, uint32_t length,
                                uint8_t *payload_out, size_t *len_out)
@@ -1348,6 +1349,39 @@ static CXLRetCode cmd_logs_get_log_capabilities(const struct cxl_cmd *cmd,
     return CXL_MBOX_SUCCESS;
 }
 
+/* CXL r4.0 Section 8.2.10.5.4: Clear Log (Opcode 0403h) */
+static CXLRetCode cmd_logs_clear_log(const struct cxl_cmd *cmd,
+                                     uint8_t *payload_in,
+                                     size_t len_in,
+                                     uint8_t *payload_out,
+                                     size_t *len_out,
+                                     CXLCCI *cci)
+{
+    QemuUUID *uuid = (void *)payload_in;
+    uint32_t flags;
+
+    if (!cxl_log_capabilities(cci, uuid, &flags)) {
+        return CXL_MBOX_INVALID_LOG;
+    }
+
+    if (!(flags & CXL_LOG_CAP_CLEAR)) {
+        return CXL_MBOX_INVALID_INPUT;
+    }
+
+    /*
+     * Only the Component State Dump Log gets here. There is nothing to
+     * clear in an empty log, such as one that is being populated.
+     */
+    if (ldl_le_p(&cci->csdl.log.data_len)) {
+        memset(&cci->csdl.log, 0, sizeof(cci->csdl.log));
+        cci->csdl.changed = true;
+    }
+
+    *len_out = 0;
+
+    return CXL_MBOX_SUCCESS;
+}
+
 /* The log was cleared when the command was accepted */
 static void __do_populate_log(CXLCCI *cci)
 {
@@ -4643,6 +4677,8 @@ static const struct cxl_cmd cxl_cmd_set[256][256] = {
     [LOGS][GET_LOG] = { "LOGS_GET_LOG", cmd_logs_get_log, 0x18, 0 },
     [LOGS][GET_LOG_CAPABILITIES] = { "LOGS_GET_LOG_CAPABILITIES",
                                      cmd_logs_get_log_capabilities, 0x10, 0 },
+    [LOGS][CLEAR_LOG] = { "LOGS_CLEAR_LOG", cmd_logs_clear_log, 0x10,
+                          CXL_MBOX_IMMEDIATE_LOG_CHANGE },
     [LOGS][POPULATE_LOG] = { "LOGS_POPULATE_LOG", cmd_logs_populate_log, 0x10,
                              (CXL_MBOX_IMMEDIATE_LOG_CHANGE |
                               CXL_MBOX_BACKGROUND_OPERATION |
-- 
2.39.5

