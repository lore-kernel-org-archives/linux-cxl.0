Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.223.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226283;
	b=FFkLagSRLZhL9OKlfjfTZgaDLjB4LXQV58gTRdQ3UbO9ChewOsD3Nm+Lfg1nHfYETrg6
	 rrkuKW3hNv4S92B6VFbXDpwdDRonBW24uZTPyFYYqY5LiW2sI+skD07KKhZEUPIDyDKx2
	 M9QfkLX1KqebPitKNfNsz044K984+RpG/z19YXFvP2Q+JYy0nBzm2UqSXVU4dyQbL9XIk
	 gujgDB87Sj8dBg+2TI9lY6m/xD+tCQyyEzzDT+BDMR/9tUd9dHshBbBefiR+jvpeCT0vZ
	 oyDknhqqg+wKZTLbiRDQTO8vwkVGJJMfoI65neybqybG+4VshEQpKyhJld2RX40uToQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226283;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Arch-Print:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=42jeIgaEiwLCfOq/udjgAedKmZiTSlmopIrPBcOO+Wc=;
	b=H4w+Ej5URDBWF7HYj3ZyTuGO707/2AQ9sKLBJ7JCQ4k6RaYrEn4lJzV+59MZbbIZQdZY
	 tr14kUZmRLueRdQn/ZAJK0Z4S0MuIx20w6BUNz4eRj/d6sTwgA6R1JIOzpgcOwtLVLjmr
	 j/ANCyPo7S3BYT6EAf5pzkYRwYWGsSgD8ejAKK23Rd8DtCkk3Wkru/VElGYsDfd3uVNer
	 FNWihGjxXTdMUJIHN5/mmdfxKrjHH6wQsuyJxNPp+VXefnTyuHEPcbPc6gllihSoO24RV
	 QKANoxdsV04eye8Mv3q5qrknKRwb/CEDduvLB+kPyL3GNFy94bfxVVW5oFPzCr8gAAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stgolabs.net;
	spf=fail smtp.mailfrom=stgolabs.net;
	dkim=pass header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=iDarKxfz;
	arc=none smtp.remote-ip=23.83.223.195
Received: from zebra.cherry.relay.mailchannels.net (zebra.cherry.relay.mailchannels.net [23.83.223.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D29D606A323
	for <linux-cxl@vger.kernel.org>; Wed,  2 Dec 2026 15:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D29D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=iDarKxfz
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id F1BF64C29FF;
	Wed, 02 Dec 2026 15:44:35 +0000 (UTC)
Received: from pdx1-sub0-mail-a229.dreamhost.com (100-96-6-118.trex-nlb.outbound.svc.cluster.local [100.96.6.118])
	(Authenticated sender: dreamhost)
	by relay.mailchannels.net (Postfix) with ESMTPA id C13684C27CE;
	Wed, 02 Dec 2026 15:44:35 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Arch-Print: 0b4bd2770246beea_1796226275893_1033397276
X-MC-Loop-Signature: 1796226275892:2142512022
X-MC-Ingress-Time: 1796226275892
Received: from pdx1-sub0-mail-a229.dreamhost.com (pop.dreamhost.com
 [64.90.62.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.96.6.118 (trex/8.0.2);
	Wed, 02 Dec 2026 15:44:35 +0000
Received: from offworld.tailf5af7a.ts.net (unknown [76.167.199.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dave@stgolabs.net)
	by pdx1-sub0-mail-a229.dreamhost.com (Postfix) with ESMTPSA id 4jfhrz0jLbzV3;
	Wed,  2 Dec 2026 07:44:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
	s=dreamhost; t=1796226275;
	bh=42jeIgaEiwLCfOq/udjgAedKmZiTSlmopIrPBcOO+Wc=;
	h=From:To:Cc:Subject:Date:Content-Transfer-Encoding;
	b=iDarKxfzNII5XYNM4fxM1UXPoNwEdW1aCQBBdP30lZK+7/NBKjbosZrZI548BBr9d
	 PWZB5XQqVOZtbkMyq3f5vs7qklg2EhMIXk3baBF49CzHVFf7hB6BkBoXh31LElOycU
	 cSFWJaHNMigcmypB6C8G4Wjt8e+aOpaSdCf9kqIlZ1HNx72bMULaIQD4jvamz1NusC
	 qU2f6PvKrI3hLH9rjlEO+qtffc4gbnIxh95rzYT3TRBTYdFFnK/poBzjEKi3m2JTQr
	 aSpAY9DWZtqfNgiBH7p4JKo/viE3vRJlkgmMdvBXHpP9A56k/DU+tVkxEwvNjgBRvW
	 CwuU/6AD8y1/w==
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
Subject: [PATCH v2 03/10] cxl/mbox: Track background commands from CEL
Date: Wed,  2 Dec 2026 07:43:57 -0800
Message-Id: <20261202154404.4016305-4-dave@stgolabs.net>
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

Remember whether or not a command is background-capable, per the CEL.
This will later be used to consult the bitmap to evaluate incoming
mbox commands.

Further, "enable" any background commands that didn't fall in the
uapi, poison or security categories, such as fw related. This prevents
situations where the command is incorrectly listed as unsupported by
the driver.

Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>
---
 drivers/cxl/core/mbox.c | 31 +++++++++++++++++++++++++++++++
 drivers/cxl/cxlmem.h    | 27 +++++++++++++++++++++++++++
 2 files changed, 58 insertions(+)

diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
index 39485b6bcb97..41d25880173c 100644
--- a/drivers/cxl/core/mbox.c
+++ b/drivers/cxl/core/mbox.c
@@ -235,6 +235,31 @@ static void cxl_set_poison_cmd_enabled(struct cxl_poison_state *poison,
 	}
 }
 
+static bool cxl_set_bgcmd_enabled(struct cxl_background_state *bg, u16 opcode)
+{
+	switch (opcode) {
+	case CXL_MBOX_OP_TRANSFER_FW:
+		set_bit(CXL_BG_ENABLED_TRANSFER_FW, bg->enabled_cmds);
+		break;
+	case CXL_MBOX_OP_ACTIVATE_FW:
+		set_bit(CXL_BG_ENABLED_ACTIVATE_FW, bg->enabled_cmds);
+		break;
+	case CXL_MBOX_OP_DO_MAINTENANCE:
+		set_bit(CXL_BG_ENABLED_DO_MAINTENANCE, bg->enabled_cmds);
+		break;
+	case CXL_MBOX_OP_SCAN_MEDIA:
+		set_bit(CXL_BG_ENABLED_SCAN_MEDIA, bg->enabled_cmds);
+		break;
+	case CXL_MBOX_OP_SANITIZE:
+		set_bit(CXL_BG_ENABLED_SANITIZE, bg->enabled_cmds);
+		break;
+	default:
+		return false;
+	}
+
+	return true;
+}
+
 static struct cxl_mem_command *cxl_mem_find_command(u16 opcode)
 {
 	struct cxl_mem_command *c;
@@ -794,6 +819,7 @@ static void cxl_walk_cel(struct cxl_memdev_state *mds, size_t size, u8 *cel)
 
 	for (i = 0; i < cel_entries; i++) {
 		u16 opcode = le16_to_cpu(cel_entry[i].opcode);
+		u16 effect = le16_to_cpu(cel_entry[i].effect);
 		struct cxl_mem_command *cmd = cxl_mem_find_command(opcode);
 		int enabled = 0;
 
@@ -820,6 +846,11 @@ static void cxl_walk_cel(struct cxl_memdev_state *mds, size_t size, u8 *cel)
 			enabled++;
 		}
 
+		/* may already have been detected as enabled above */
+		if (effect & CXL_CEL_BACKGROUND_OPERATION)
+			if (cxl_set_bgcmd_enabled(&mds->bg, opcode))
+				enabled++;
+
 		dev_dbg(dev, "Opcode 0x%04x %s\n", opcode,
 			enabled ? "enabled" : "unsupported by driver");
 	}
diff --git a/drivers/cxl/cxlmem.h b/drivers/cxl/cxlmem.h
index 35268d1c387c..8b0df394d231 100644
--- a/drivers/cxl/cxlmem.h
+++ b/drivers/cxl/cxlmem.h
@@ -293,6 +293,16 @@ enum security_cmd_enabled_bits {
 	CXL_SEC_ENABLED_MAX
 };
 
+/* Background-capable commands the device advertises in the CEL */
+enum background_cmd_enabled_bits {
+	CXL_BG_ENABLED_TRANSFER_FW,
+	CXL_BG_ENABLED_ACTIVATE_FW,
+	CXL_BG_ENABLED_DO_MAINTENANCE,
+	CXL_BG_ENABLED_SCAN_MEDIA,
+	CXL_BG_ENABLED_SANITIZE,
+	CXL_BG_ENABLED_MAX
+};
+
 /**
  * struct cxl_poison_state - Driver poison state info
  *
@@ -410,6 +420,15 @@ struct cxl_security_state {
 	struct kernfs_node *sanitize_node;
 };
 
+/**
+ * struct cxl_background_state - Driver background operation state info
+ *
+ * @enabled_cmds: All background commands enabled in the CEL
+ */
+struct cxl_background_state {
+	DECLARE_BITMAP(enabled_cmds, CXL_BG_ENABLED_MAX);
+};
+
 #define CXL_MAX_DC_PARTITIONS 8
 
 static inline resource_size_t cxl_part_size(struct cxl_dev_state *cxlds,
@@ -448,6 +467,7 @@ static inline struct cxl_dev_state *mbox_to_cxlds(struct cxl_mailbox *cxl_mbox)
  * @poison: poison driver state info
  * @security: security driver state info
  * @fw: firmware upload / activation state
+ * @bg: background operation state
  *
  * See CXL 3.0 8.2.9.8.2 Capacity Configuration and Label Storage for
  * details on capacity parameters.
@@ -468,6 +488,7 @@ struct cxl_memdev_state {
 	struct cxl_poison_state poison;
 	struct cxl_security_state security;
 	struct cxl_fw_state fw;
+	struct cxl_background_state bg;
 };
 
 static inline struct cxl_memdev_state *
@@ -547,6 +568,12 @@ struct cxl_mbox_get_supported_logs {
 	} __packed entry[];
 }  __packed;
 
+/*
+ * Command Effects Log (CEL)
+ * CXL 4.0 Section 8.2.10.5.2.1; Table 8-254
+ */
+#define CXL_CEL_BACKGROUND_OPERATION BIT(6)
+
 struct cxl_cel_entry {
 	__le16 opcode;
 	__le16 effect;
-- 
2.39.5

