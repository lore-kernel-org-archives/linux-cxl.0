Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.222.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796330673;
	b=uNb+Cm9aQ3QtZgvG1OXdsm2qtteqhRHydhqOvYbJkuzOXHvI+qpoS3pUjCYJE7CJlJgV
	 hNsuiKNEuNx3sHfxN3ESaabmJ/XOxBTdqub1SdE4TQo/6X8ScmSJEdWMQ6Is9hgHPaTDi
	 y6OeazFOmZj4Q4e6ifbVqrNfmer2v+bwOaqvHkwXHLY0yL6tVgj/JO7y41FbN3AaubC5s
	 pxo1hDVjNDuHIubH5IbSfavk+Db9ztAv3JFHzlFH7vC+Po1N1ysgK5ReZSWvK69p7pGRa
	 Z+1s45nlurlcWa6mPMf1OOtjDYuhdWIzeTRDXduXv68t/abgxQZASv7bFDLVuM+1Xdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796330673;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Belong-Suffer:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NQmQQze6rttxzsGNpWC8I5ddgB6YS3tIJpIzYucVYFY=;
	b=aNG+7yIADtDIszEALV6yz2FQSK0fv/pmwfNoXWBeCzHDBbDE+E5GcYu9tEcj2jT6OTH3
	 /N31Kr9G2BGQYlWx7MuMAUOIC5gCyuJLQGHXYPRWhh7Po4MbIc7nL2z1/jiRVktNaafcQ
	 FB9EFBHKpj4A/PDjUIa5Ytf4QqJNlowRPJR+JW7A8n9uB7M+LcpQ5Gb/lN20RsgKupeom
	 H75XGS9QHOlKQu6Fxv+tH0fzo1VjuuYEvEGSlS7BaZMW0rD01vjm5RzYZ63tE9y92hBlj
	 WaCwbOTsMMqKzH0psga6jJWAKCl7Lp6O6aXhvA9147By5ip/OqMiTj5cVQr7txTFUrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stgolabs.net;
	spf=fail smtp.mailfrom=stgolabs.net;
	dkim=pass header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b="D/4qk8H4";
	arc=none smtp.remote-ip=23.83.222.63
Received: from frog.ash.relay.mailchannels.net (frog.ash.relay.mailchannels.net [23.83.222.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F577606A322
	for <linux-cxl@vger.kernel.org>; Thu,  3 Dec 2026 20:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F577606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=D/4qk8H4
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id EAA99462195;
	Thu, 03 Dec 2026 20:44:24 +0000 (UTC)
Received: from pdx1-sub0-mail-a228.dreamhost.com (100-96-6-118.trex-nlb.outbound.svc.cluster.local [100.96.6.118])
	(Authenticated sender: dreamhost)
	by relay.mailchannels.net (Postfix) with ESMTPA id A5D7F460614;
	Thu, 03 Dec 2026 20:44:20 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Belong-Suffer: 0f26ed1638d42f9c_1796330664875_3653621483
X-MC-Loop-Signature: 1796330664875:3386729635
X-MC-Ingress-Time: 1796330664874
Received: from pdx1-sub0-mail-a228.dreamhost.com (pop.dreamhost.com
 [64.90.62.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.96.6.118 (trex/8.0.2);
	Thu, 03 Dec 2026 20:44:24 +0000
Received: from offworld.tailf5af7a.ts.net (unknown [76.167.199.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dave@stgolabs.net)
	by pdx1-sub0-mail-a228.dreamhost.com (Postfix) with ESMTPSA id 4jgRSN0Drbz12b;
	Thu,  3 Dec 2026 12:44:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
	s=dreamhost; t=1796330660;
	bh=NQmQQze6rttxzsGNpWC8I5ddgB6YS3tIJpIzYucVYFY=;
	h=From:To:Cc:Subject:Date:Content-Transfer-Encoding;
	b=D/4qk8H4xVNKzqS6/K9PZultNrriSHG+Kty10EclpPThG6y7EU2YehE8PlpDRYzsM
	 Epf1LSta3hCNXdgFfQwPkAAloS38ubM9aQ4veGKO+zxGwmZ5TWpe/zal/5nVKfwLmJ
	 eGw16P2U2E82I2Pfiyju3zFiG2Mkgj/5BmNh3/SpigjYmMc+TUh+eI1PcdUxE6H+iZ
	 MkX+niGUhQNrGJJW+dHNZ2RUDgFfUgPSTu5xsH09MVZCuOeHTVrSyRUUA52q4yoXda
	 sMnVj2GVV1Lqi7WEklk09ZwQsgAsjUZVby+XWQ0JfaH0dcE+UZTmcWfTK6N0GN7/gU
	 cCFlcz/b0G9lg==
From: Davidlohr Bueso <dave@stgolabs.net>
To: mst@redhat.com,
	jic23@kernel.org
Cc: junjie.cao@linux.dev,
	anisa.su@samsung.com,
	qemu-devel@nongnu.org,
	linux-cxl@vger.kernel.org,
	dave@stgolabs.net,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: [PATCH v2 2/4] hw/cxl: Fix CEL command effect bit positions
Date: Thu,  3 Dec 2026 12:44:09 -0800
Message-Id: <20261203204411.4126019-3-dave@stgolabs.net>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261203204411.4126019-1-dave@stgolabs.net>
References: <20261203204411.4126019-1-dave@stgolabs.net>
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

The command effects from bit 7 onwards are off by one, and one of them
is there twice. Per CXL r4.0 Table 8-254 (CEL Entry Structure), bit 7
is Secondary Mailbox Supported, bit 8 Request Abort Background
Operation Supported, bit 9 CEL[11:10] Valid, and bits 10 and 11 the
configuration changes after a Conventional and after a CXL Reset.

As a result every abortable background command advertised Secondary
Mailbox Supported instead, so software could not find out that Request
Abort Background Operation applies to it, and the FM DCD commands set
the reserved bit 12.

Fixes: 98cbac128f1c ("hw/cxl: Support aborting background commands")
Fixes: 1befc7bde30d ("hw/cxl: mailbox-utils: 0x5602 - FMAPI Set DC Region Config")
Reviewed-by: Anisa Su <anisa.su@samsung.com>
Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>
---
 include/hw/cxl/cxl_mailbox.h | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/include/hw/cxl/cxl_mailbox.h b/include/hw/cxl/cxl_mailbox.h
index a05d7cb5b7d1..752758219792 100644
--- a/include/hw/cxl/cxl_mailbox.h
+++ b/include/hw/cxl/cxl_mailbox.h
@@ -15,11 +15,10 @@
 #define CXL_MBOX_IMMEDIATE_LOG_CHANGE (1 << 4)
 #define CXL_MBOX_SECURITY_STATE_CHANGE (1 << 5)
 #define CXL_MBOX_BACKGROUND_OPERATION (1 << 6)
-#define CXL_MBOX_BACKGROUND_OPERATION_ABORT (1 << 7)
-#define CXL_MBOX_SECONDARY_MBOX_SUPPORTED (1 << 8)
-#define CXL_MBOX_REQUEST_ABORT_BACKGROUND_OP_SUPPORTED (1 << 9)
-#define CXL_MBOX_CEL_10_TO_11_VALID (1 << 10)
-#define CXL_MBOX_CONFIG_CHANGE_CONV_RESET (1 << 11)
-#define CXL_MBOX_CONFIG_CHANGE_CXL_RESET (1 << 12)
+#define CXL_MBOX_SECONDARY_MBOX_SUPPORTED (1 << 7)
+#define CXL_MBOX_BACKGROUND_OPERATION_ABORT (1 << 8)
+#define CXL_MBOX_CEL_10_TO_11_VALID (1 << 9)
+#define CXL_MBOX_CONFIG_CHANGE_CONV_RESET (1 << 10)
+#define CXL_MBOX_CONFIG_CHANGE_CXL_RESET (1 << 11)
 
 #endif
-- 
2.39.5

