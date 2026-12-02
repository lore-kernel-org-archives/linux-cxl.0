Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.222.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226288;
	b=f0iqQQoe/DiydYKi98+6kVDVpP1o2MkiKAM+nq8YPlut80b6lCddZk++DXarSoliV3Un
	 khtikQFo9WnX9xKw5dmw34McsapcpdOhTLpdesyhtNnggQruExADBz1JAqddnGn7dFNNi
	 gx3eIbXlfzZY1a99B9Wx/F8uy0xb8h4euizauEPBlc8vmGSf27q8xjO3jdbCN3ibk+UPJ
	 l1cQbhQYAkRf64Jlr0iYefC717a6qOMstu7iqCxthJ9w+yeK9D3k+IY3P5WaunUAbPX0D
	 ti2c/GMiSWxpgRlXmGf4hrYQfPjw4Y/Z1YmDRtUBEifo7SYCBZ6fL2twoPW47iRK4tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226288;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Whimsical-Whimsical:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xsYtyTrNkxN6/G+tdx6X/OETbY8zXrlKFeWW/XjY7/0=;
	b=fxC6FecgqyG60RGaLQLsGAkdlSQnmH2Aoh3oAbB3va7JQX3wFLaHrJwJptPyoCbNiLSX
	 Zu5bfeXkDfHd/2ZNbKAatR2pEDYrn8qe+BZFFEiddlnShHFOHEs4JGWYcMxPLDIhlSlo+
	 TccoS78lHzcweSs/NTGg8+RVQ2mwOZP0rslbgVR/QW29ZZYhrLcItSRIsQ/BB7RjkjB7O
	 B7+0SuwWltE4Chj2PXw+RXATNkD61uT9oe5H/Cc0JtxOiwOnBhCUk9IwAIgWRCXTcVSOw
	 3+cPJEPAxkHmo6+94R5pF0U2ZTajvxMi5seTBFzwTdssKComSe6ErHkVszZryLqAseQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stgolabs.net;
	spf=fail smtp.mailfrom=stgolabs.net;
	dkim=pass header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=oG64hAYw;
	arc=none smtp.remote-ip=23.83.222.64
Received: from fuchsia.ash.relay.mailchannels.net (fuchsia.ash.relay.mailchannels.net [23.83.222.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B053606A333
	for <linux-cxl@vger.kernel.org>; Wed,  2 Dec 2026 15:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B053606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=oG64hAYw
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id 2FD2D7A24D3;
	Wed, 02 Dec 2026 15:44:41 +0000 (UTC)
Received: from pdx1-sub0-mail-a229.dreamhost.com (100-96-8-134.trex-nlb.outbound.svc.cluster.local [100.96.8.134])
	(Authenticated sender: dreamhost)
	by relay.mailchannels.net (Postfix) with ESMTPA id EA59B7A1570;
	Wed, 02 Dec 2026 15:44:40 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Whimsical-Whimsical: 5a6fd1c83020b617_1796226281083_1179809096
X-MC-Loop-Signature: 1796226281083:167238918
X-MC-Ingress-Time: 1796226281082
Received: from pdx1-sub0-mail-a229.dreamhost.com (pop.dreamhost.com
 [64.90.62.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.96.8.134 (trex/8.0.2);
	Wed, 02 Dec 2026 15:44:41 +0000
Received: from offworld.tailf5af7a.ts.net (unknown [76.167.199.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dave@stgolabs.net)
	by pdx1-sub0-mail-a229.dreamhost.com (Postfix) with ESMTPSA id 4jfhs41VfHzQ1;
	Wed,  2 Dec 2026 07:44:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
	s=dreamhost; t=1796226280;
	bh=xsYtyTrNkxN6/G+tdx6X/OETbY8zXrlKFeWW/XjY7/0=;
	h=From:To:Cc:Subject:Date:Content-Transfer-Encoding;
	b=oG64hAYwAmXKwwBFyRuTCb4KIWbWCIYVthy1SAFCPmMd/jv7LwlxZSS7lYrZzbNmR
	 QC8b5EVmbH7PGm4/nolz7oFGH7adv+6Y77f8UUGPEWHe94hO0iYkAogC9VcvyG/TH7
	 K2LRceqx0KS0g4GxgxtUJHGnxxGC2pzlcrbkrOzpri0PvTuZUG9yMCwbf9Dq06BB9v
	 mhNn7Y+SuwtmDiREEtyWtnYM6ToyuiwV1y8+e4KlSRDt3gN6WmtfmQlwpDYAUWILs3
	 VUko/Wldi5FzdV6gyJn+FUrPIpLd/CKy1GE3G5M+qeAQPWWxHe67PQIvXpPFMOiHY2
	 c78X1G/k5ZhHQ==
From: Davidlohr Bueso <dave@stgolabs.net>
To: dave.jiang@intel.com
Cc: jic23@kernel.org,
	alison.schofield@intel.com,
	ming.li@zohomail.com,
	icheng@nvidia.com,
	benjamin.cheatham@amd.com,
	unsung0317@gmail.com,
	linux-cxl@vger.kernel.org,
	dave@stgolabs.net,
	Ravi Shankar <ravis.opensrc@micron.com>
Subject: [PATCH v2 10/10] cxl/mbox: Add Populate Log support
Date: Wed,  2 Dec 2026 07:44:04 -0800
Message-Id: <20261202154404.4016305-11-dave@stgolabs.net>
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

From: Ravi Shankar <ravis.opensrc@micron.com>

Adding UAPI support for
  CXL r4.0 8.2.10.5.5 Populate Log.

Populate Log may run in the background, in which case the command
returns once the device has started it and the kernel does not report
its outcome. For the Component State Dump Log this is observed through
Get Log (8.2.10.5.2.3): it returns Retry Required until the log is
fully populated, and then the log, with the length and the timestamp
of the data in its header.

Signed-off-by: Ravi Shankar <ravis.opensrc@micron.com>
Reviewed-by: Jonathan Cameron <jic23@kernel.org>
[ dave: track it as a background command, expand changelog ]
Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>
---
 drivers/cxl/core/mbox.c      | 4 ++++
 drivers/cxl/cxlmem.h         | 2 ++
 drivers/cxl/pci.c            | 2 ++
 include/uapi/linux/cxl_mem.h | 1 +
 4 files changed, 9 insertions(+)

diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
index 017e1b9319a3..fcb3807d2581 100644
--- a/drivers/cxl/core/mbox.c
+++ b/drivers/cxl/core/mbox.c
@@ -59,6 +59,7 @@ static struct cxl_mem_command cxl_mem_commands[CXL_MEM_COMMAND_ID_MAX] = {
 	CXL_CMD(GET_LOG_CAPS, 0x10, 0x4, 0),
 	CXL_CMD(CLEAR_LOG, 0x10, 0, 0),
 	CXL_CMD(GET_SUP_LOG_SUBLIST, 0x2, CXL_VARIABLE_PAYLOAD, 0),
+	CXL_CMD(POPULATE_LOG, 0x10, 0, 0),
 	CXL_CMD(SET_PARTITION_INFO, 0x0a, 0, 0),
 	CXL_CMD(SET_LSA, CXL_VARIABLE_PAYLOAD, 0, 0),
 	CXL_CMD(GET_ALERT_CONFIG, 0, 0x10, 0),
@@ -244,6 +245,9 @@ static bool cxl_set_bgcmd_enabled(struct cxl_background_state *bg, u16 opcode)
 	case CXL_MBOX_OP_ACTIVATE_FW:
 		set_bit(CXL_BG_ENABLED_ACTIVATE_FW, bg->enabled_cmds);
 		break;
+	case CXL_MBOX_OP_POPULATE_LOG:
+		set_bit(CXL_BG_ENABLED_POPULATE_LOG, bg->enabled_cmds);
+		break;
 	case CXL_MBOX_OP_DO_MAINTENANCE:
 		set_bit(CXL_BG_ENABLED_DO_MAINTENANCE, bg->enabled_cmds);
 		break;
diff --git a/drivers/cxl/cxlmem.h b/drivers/cxl/cxlmem.h
index 70037e526e01..ba28d34fe6a4 100644
--- a/drivers/cxl/cxlmem.h
+++ b/drivers/cxl/cxlmem.h
@@ -303,6 +303,7 @@ enum security_cmd_enabled_bits {
 enum background_cmd_enabled_bits {
 	CXL_BG_ENABLED_TRANSFER_FW,
 	CXL_BG_ENABLED_ACTIVATE_FW,
+	CXL_BG_ENABLED_POPULATE_LOG,
 	CXL_BG_ENABLED_DO_MAINTENANCE,
 	CXL_BG_ENABLED_SCAN_MEDIA,
 	CXL_BG_ENABLED_SANITIZE,
@@ -524,6 +525,7 @@ enum cxl_opcode {
 	CXL_MBOX_OP_GET_LOG		= 0x0401,
 	CXL_MBOX_OP_GET_LOG_CAPS	= 0x0402,
 	CXL_MBOX_OP_CLEAR_LOG           = 0x0403,
+	CXL_MBOX_OP_POPULATE_LOG        = 0x0404,
 	CXL_MBOX_OP_GET_SUP_LOG_SUBLIST = 0x0405,
 	CXL_MBOX_OP_GET_SUPPORTED_FEATURES	= 0x0500,
 	CXL_MBOX_OP_GET_FEATURE		= 0x0501,
diff --git a/drivers/cxl/pci.c b/drivers/cxl/pci.c
index a036f327ec7d..2e38d3cf4310 100644
--- a/drivers/cxl/pci.c
+++ b/drivers/cxl/pci.c
@@ -201,6 +201,8 @@ static inline bool cxl_is_background_cmd(struct cxl_memdev_state *mds,
 		return test_bit(CXL_BG_ENABLED_TRANSFER_FW, mds->bg.enabled_cmds);
 	case CXL_MBOX_OP_ACTIVATE_FW:
 		return test_bit(CXL_BG_ENABLED_ACTIVATE_FW, mds->bg.enabled_cmds);
+	case CXL_MBOX_OP_POPULATE_LOG:
+		return test_bit(CXL_BG_ENABLED_POPULATE_LOG, mds->bg.enabled_cmds);
 	case CXL_MBOX_OP_DO_MAINTENANCE:
 		return test_bit(CXL_BG_ENABLED_DO_MAINTENANCE, mds->bg.enabled_cmds);
 	case CXL_MBOX_OP_SCAN_MEDIA:
diff --git a/include/uapi/linux/cxl_mem.h b/include/uapi/linux/cxl_mem.h
index c6c0fe27495d..ca7fbd1be873 100644
--- a/include/uapi/linux/cxl_mem.h
+++ b/include/uapi/linux/cxl_mem.h
@@ -50,6 +50,7 @@
 	___C(GET_LOG_CAPS, "Get Log Capabilities"),			  \
 	___C(CLEAR_LOG, "Clear Log"),					  \
 	___C(GET_SUP_LOG_SUBLIST, "Get Supported Logs Sub-List"),	  \
+	___C(POPULATE_LOG, "Populate Log"),				  \
 	___C(MAX, "invalid / last command")
 
 #define ___C(a, b) CXL_MEM_COMMAND_ID_##a
-- 
2.39.5

