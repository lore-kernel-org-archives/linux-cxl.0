Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.223.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053531;
	b=Y76ujMbhA1NAxrBdrNviVQlU/TNC3hUFdimfMwkg2+u1lpWLVucyZYEk1FgEbWDY63iW
	 qshI2bvSq4oNOX1KooB/CAyai8tRbAIXc9Pbs7TNVBAxmt/DkmozleJ3VCYEcddJkRlwH
	 CANBuh0PHh70sfPH+u1BTea8pbrnhmVO7NZHG3UfEFRCZgK26oDXUrIyn0BZ1QSLuovhQ
	 5AdEV/d4cH+mXxPdsaLAOJ6BJWlo7A/1svOpnmoxenW0DePQ+9FUWwdkL5TUocNUTQh6O
	 EbQHgb6ZkfARUAyYIfIMwPWXRNbxzsBKaLHBZhlHvV/4JZCEc2i5PcAYSQE7gz1J9xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053531;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Abortive-Chief:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8WHW+cX8ti9aS5JtMmGhjCYylvPKlQMi/GUXT7Qregk=;
	b=z8/80DiqKfITezae3LMABijx/f+OhJ6b4pH/j8jlnsm6ZvM16Vo1P4mpdOM8SModo6rG
	 0yEW/7RPClivldF6Ml8NTIYUt6U73i2mhzMnggIBO8AluVUJkbX6I+ja3TPjL7RyAI0C5
	 Jgj4bw4f7wEPyAmGuZ/ZRljT1JgM5KzNZTbV6UjWrP4Oe2+j/xOC3SRiT4WoNesZQGdvz
	 FXfftChTZpCk2hWmslbExcv0g4OMd0cGi9NopC4oB0uPSEy9/wkti4hnuJpF7dNRbz9iD
	 6vszVeWInHAE/PSMize+i+HCokww40nUvgcwQMjXNtMjKG+OjCuGFmxpvmP1dZXYdog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stgolabs.net;
	spf=fail smtp.mailfrom=stgolabs.net;
	dkim=pass header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=C9wWfePr;
	arc=none smtp.remote-ip=23.83.223.169
Received: from slategray.cherry.relay.mailchannels.net (slategray.cherry.relay.mailchannels.net [23.83.223.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9442B606A32D
	for <linux-cxl@vger.kernel.org>; Mon, 30 Nov 2026 15:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9442B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=C9wWfePr
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id 610E17A2BE9;
	Mon, 30 Nov 2026 15:45:24 +0000 (UTC)
Received: from pdx1-sub0-mail-a206.dreamhost.com (100-96-4-166.trex-nlb.outbound.svc.cluster.local [100.96.4.166])
	(Authenticated sender: dreamhost)
	by relay.mailchannels.net (Postfix) with ESMTPA id 341B17A27D9;
	Mon, 30 Nov 2026 15:45:24 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Abortive-Chief: 4d1aa1c21141aac2_1796053524307_1446754332
X-MC-Loop-Signature: 1796053524307:2763144853
X-MC-Ingress-Time: 1796053524307
Received: from pdx1-sub0-mail-a206.dreamhost.com (pop.dreamhost.com
 [64.90.62.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.96.4.166 (trex/8.0.2);
	Mon, 30 Nov 2026 15:45:24 +0000
Received: from offworld.tailf5af7a.ts.net (unknown [76.167.199.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dave@stgolabs.net)
	by pdx1-sub0-mail-a206.dreamhost.com (Postfix) with ESMTPSA id 4jdSyq4wqfz2H;
	Mon, 30 Nov 2026 07:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
	s=dreamhost; t=1796053524;
	bh=8WHW+cX8ti9aS5JtMmGhjCYylvPKlQMi/GUXT7Qregk=;
	h=From:To:Cc:Subject:Date:Content-Transfer-Encoding;
	b=C9wWfePrFXWNhOQi01QehFgvM50avrsE5ONLPOAl2ENdQio7UV2wkfd240gM3oAzc
	 nZ9mY/nVum4ze2wi9vZkWTtrqmo8vQpyprDzvfvNwFWbLEJYqDSlN1VEtYqBQkIqhw
	 y2ge/wLRrTQpW5L18rk6+1Jn6oChc+GJz12y/H+tM9h4YOEKaTQO157r1faUnFpz2R
	 SDfFDh2lhyVeeZ/wB3u79sxw95n9aD4F64+jjHX8FRnyhCf3B+KJL5WgC97iTIL6HH
	 J1fMtIcJro+7YRtdp9eQYyMz48S5wxGuXrurupDi3uvAaJXT/kAlOCJ4MU7ASsuvKM
	 wuBdn942s9G4A==
From: Davidlohr Bueso <dave@stgolabs.net>
To: mst@redhat.com,
	jic23@kernel.org
Cc: junjie.cao@linux.dev,
	anisa.su@samsung.com,
	qemu-devel@nongnu.org,
	linux-cxl@vger.kernel.org,
	dave@stgolabs.net
Subject: [PATCH 2/4] hw/cxl: Fix CEL command effect bit positions
Date: Mon, 30 Nov 2026 07:45:15 -0800
Message-Id: <20261130154517.3480390-3-dave@stgolabs.net>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261130154517.3480390-1-dave@stgolabs.net>
References: <20261130154517.3480390-1-dave@stgolabs.net>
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

