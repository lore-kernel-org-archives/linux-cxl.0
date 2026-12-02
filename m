Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.212.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226286;
	b=uExo+j8zm1/r5tYQxgH29lQNp7IoiZ4iAc+CfefscX3A8ue0sBaSjd0dLWLlLjwpqTmI
	 yNTQFEV1+6qTiwce3UabROyQaQm9Jz0l+e1dgk7RZy4ikF/uAbyZKR1WEh9hQWxwfUR1x
	 3DpgiU9ZlJ6zZW5ZrldR4V7cyVvNu5efjg9yNs8vhK3MJBx7cQHuWb0X4/t4Vg9r0Qqqk
	 S7ShqXoWq3wpUF8BffZF98+klgxrw/L7ZMNlI/64Yc0Cs0WSdts+s4nOYz5CMKkH7V3+M
	 DMcA/O9S9quAovhe91IQs9o+spo3D/F+KjkOda0HXJ1DbWhS0b4P697sP4XCbdKfQiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226286;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Ski-Harmony:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZeTJbAPWtuRC1hBH9QoDwdM2x2WTLCCA4tyCO7r8Aqo=;
	b=OecD6e8K8V57u+kQvXOLlIa3Y2FyiP7cZ0DW49vvCWddHUnEv6UXxJVRiXoWNSptFqhj
	 l7c5af1zX8opnkDMgCEhrCLPc/gG68SmPfCnBGwEC2p8v4YlwYtbgQvemozRIToKlY+i3
	 Xcpst5zQzaxPb/wXwSg1+z2FoJu+nFkDa330e/1/VHt1sARczvHYuHi526GPjs6s95LQ5
	 Azhwbiy+ZCU0lzHxW+N9RfLrLQbUxkGn1dld/vV0lAgeVaxyz/tmF7sWVXzS9hLF0by4L
	 k5zfXna4r+VReWue/pI56ssLy61E5IihsE+jZS7vfhEj0P/WWbDLNkxpH+XPgKdsNUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stgolabs.net;
	spf=fail smtp.mailfrom=stgolabs.net;
	dkim=pass header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=Efuf1Eq5;
	arc=none smtp.remote-ip=23.83.212.48
Received: from dog.elm.relay.mailchannels.net (dog.elm.relay.mailchannels.net [23.83.212.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DC6606A322
	for <linux-cxl@vger.kernel.org>; Wed,  2 Dec 2026 15:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90DC6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=Efuf1Eq5
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id F05D4162DB5;
	Wed, 02 Dec 2026 15:44:38 +0000 (UTC)
Received: from pdx1-sub0-mail-a229.dreamhost.com (100-96-7-102.trex-nlb.outbound.svc.cluster.local [100.96.7.102])
	(Authenticated sender: dreamhost)
	by relay.mailchannels.net (Postfix) with ESMTPA id BE202162D31;
	Wed, 02 Dec 2026 15:44:38 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Ski-Harmony: 5c734de41b2b52fd_1796226278879_2288934871
X-MC-Loop-Signature: 1796226278879:530374704
X-MC-Ingress-Time: 1796226278878
Received: from pdx1-sub0-mail-a229.dreamhost.com (pop.dreamhost.com
 [64.90.62.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.96.7.102 (trex/8.0.2);
	Wed, 02 Dec 2026 15:44:38 +0000
Received: from offworld.tailf5af7a.ts.net (unknown [76.167.199.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dave@stgolabs.net)
	by pdx1-sub0-mail-a229.dreamhost.com (Postfix) with ESMTPSA id 4jfhs205l8zYG;
	Wed,  2 Dec 2026 07:44:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
	s=dreamhost; t=1796226278;
	bh=ZeTJbAPWtuRC1hBH9QoDwdM2x2WTLCCA4tyCO7r8Aqo=;
	h=From:To:Cc:Subject:Date:Content-Transfer-Encoding;
	b=Efuf1Eq5ckWDr7q9P6oEo6SjVXwL6ZYBLZtl+9fhlmu42iUrABWVK0ivSKyq3vCbl
	 R/40g0wTD+3b+K4KQ55Nv1z0ED/+GtZmey4Wgg2SA9nTnzBqwyT+Gk/peP5HjL86PV
	 EOsWIhcai6kqzknrut0qaPCnXIyBWKy+/fS9ibgDwoV+N4nrtQPMoWd+d+FEr4aebk
	 joCaqw3hDiQ8qh6y/W8mnK5XHjvKcizOK6bnNUGgjCZciQgLOxW4LRxCmog3AnM3S5
	 +PgjT7QIIeS9gw4GLGrkL7QGMmefwCzfWgvVdLnR5sk4bs/APf8FcVqzcqJ7ztiL/r
	 Tp+y+ONVqDYJQ==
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
Subject: [PATCH v2 07/10] cxl/mbox: Add missing mailbox return codes
Date: Wed,  2 Dec 2026 07:44:01 -0800
Message-Id: <20261202154404.4016305-8-dave@stgolabs.net>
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

The mailbox return code table ends at Invalid Extent List, yet the
spec has since defined two more: Transfer Out of Order and Request
Abort Not Supported by Background Operation. The table is looked up
with whatever the device returns, unchecked, so either of them reads
beyond it.

The second one is about to become an expected answer, as the driver
will send Request Abort Background Operation without knowing whether
the running operation supports it. Add both codes, and treat any other
unknown one as a generic failure.

Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>
---
 drivers/cxl/cxlmem.h | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/cxl/cxlmem.h b/drivers/cxl/cxlmem.h
index e1d028d9af1b..1638798bceac 100644
--- a/drivers/cxl/cxlmem.h
+++ b/drivers/cxl/cxlmem.h
@@ -157,7 +157,7 @@ static inline struct cxl_ep *cxl_ep_load(struct cxl_port *port,
 }
 
 /*
- * Per CXL 3.0 Section 8.2.8.4.5.1
+ * Per CXL 4.0 Section 8.2.9.4.5.1
  */
 #define CMD_CMD_RC_TABLE							\
 	C(SUCCESS, 0, NULL),							\
@@ -191,6 +191,8 @@ static inline struct cxl_ep *cxl_ep_load(struct cxl_port *port,
 	C(FEATURETRANSFEROOO, -ENXIO, "feature transfer out of order"),		\
 	C(RESOURCEEXHAUSTED, -ENXIO, "resources are exhausted"),		\
 	C(EXTLIST, -ENXIO, "invalid Extent List"),				\
+	C(TRANSFEROOO, -ENXIO, "transfer out of order"),			\
+	C(ABORTNOTSUP, -ENXIO, "background cmd does not support abort"),	\
 
 #undef C
 #define C(a, b, c) CXL_MBOX_CMD_RC_##a
@@ -208,11 +210,15 @@ struct cxl_mbox_cmd_rc cxl_mbox_cmd_rctable[] ={ CMD_CMD_RC_TABLE };
 
 static inline const char *cxl_mbox_cmd_rc2str(struct cxl_mbox_cmd *mbox_cmd)
 {
+	if (mbox_cmd->return_code >= ARRAY_SIZE(cxl_mbox_cmd_rctable))
+		return "unknown return code";
 	return cxl_mbox_cmd_rctable[mbox_cmd->return_code].desc;
 }
 
 static inline int cxl_mbox_cmd_rc2errno(struct cxl_mbox_cmd *mbox_cmd)
 {
+	if (mbox_cmd->return_code >= ARRAY_SIZE(cxl_mbox_cmd_rctable))
+		return -ENXIO;
 	return cxl_mbox_cmd_rctable[mbox_cmd->return_code].err;
 }
 
-- 
2.39.5

