Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795938873;
	b=taYwdx1XF0B2+1AMW3XIeSiWcmGQp2dTI0ko030psxOMJ1zAoycFtfBlA8gFBjzXiej1
	 8gGMfkznUR9OgKvzn0E4EGhQNbYTAdXuCssSR7Z5o4BUYNSH6oKfJZ/7mV+CCpsb+FfRG
	 Cp3zHTgZoX50H9bKN7KXY5Q0zA4uoO/uG8o9hOQS6UDwtw/yEAEr86VOoeOe16JgJyf3A
	 Rz5SFDe2Dz/tJo+vguR3lY4XqKwBrL0bKS7tQlIcgVgFXYIM7KPPzaOf5eFxXYlSLLknj
	 4+smw6mcGch1cO5am3KN1+cTgBOtJPJC2XvoX5pm27Lt52DN1Ks0s3RM4uRMy3QxvxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795938873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=1yS/pXx2hfWnlmrevAZLAptTpupzxtseZOF2ozM5nE4=;
	b=43F+WgwlVIECwL4s80JjXxUe91tdHFIu6Ci7aWyRS9a7+zqR87HgI8d1NeVoNTDhnG8z
	 CL7i8536U704szfmHON9pfFqEYPF3/JoS7BcXNYCWR6i8EsoHVuHbqMJogMv9ULxRepqj
	 VYPDhgdLQioNhnPiiOYEJq7Hbs6W9k5EdZdXyc+pLfYM2vdszjXAXSTwjizFFKHqKAU/m
	 i4FIHzfa7lHXUXmIqTcWbsKq+EabbxzAww0zbNR1addAIWENoJ+T7muNnNa6lTsSdUQmc
	 rza0Y7TJS5JoHCU0kiVVAzqOe4DWqPgZWQCqlXmW8MXaQ/hur5pVIXw/SX08rFdMH0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uMOKUO6J;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C508606A31C
	for <linux-cxl@vger.kernel.org>; Sun, 29 Nov 2026 07:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C508606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uMOKUO6J
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8a06e79e152so4499794b3a.0
        for <linux-cxl@vger.kernel.org>; Sat, 28 Nov 2026 23:54:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795938872; x=1796543672; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1yS/pXx2hfWnlmrevAZLAptTpupzxtseZOF2ozM5nE4=;
        b=uMOKUO6JTY02yes0h71DfnweH3wZllqp6m2ghJZqIUsrl1TJaJaeCuKrRM+8bBVOJU
         pbm+vmUOyw0QNX05B9/OJvhOrBOQoUQxCR59tUmQzam3m56ak5LzuQEsTdkTZkaK5rXW
         Yctz804QOVqxnZ+hnhKTMQQZqcHvMSPGRtLEJOwb4+tCMxcb86fIZBqDrDaTCkZ7BaW4
         0Sd/1Yf/tSzrPf25RvPxkIe0vXiB7pQsxufrBbvVe/5lq0sqOYg4GpxepPIWtv9uhWj8
         N114jG6X8k86GGeVUbHebiLSFAgLF+A81IiLREvkZdNMYsH6kuZbcZItCR4DdVA4Ijjc
         ofZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795938872; x=1796543672;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=1yS/pXx2hfWnlmrevAZLAptTpupzxtseZOF2ozM5nE4=;
        b=f9oyPAdCmBVTp9aFNOzUQN3VfjiHerQW5SxafwEHAxFl7B/tBZ8QTBk4VDavIf4rhK
         Ac2wAADtWR8effN4W/gGFAQt9P63ev7keGmI7oHLvSJXo7Lk82o3jXLCUiTx6RfS4kSF
         XiuJupVzD6mwWDSx0AtbzKdanoXU5UF+KSm5TBK+lTHqxJ+TLhR+vlk9NxfOEF2BC8Jj
         ByS5og6nwmBS+BPs+AtotrpSnl2eb4b0+8vBsJiMZBdfgEosaCLTDbnx18R7c6dy7shg
         8guLB0A5c9m0qBkuu5yPZzm2B2QGlVjkOpPPbJybic6LPG6ILeRKJspWP1TChJoQminM
         N/Qg==
X-Forwarded-Encrypted: i=1; AL+hErHsbb2L5VTRV1qWSTepOuTC6Lp7UF+Ds6NAMaXMS08WEi5R9Y/nizYFHWAF8zWdpObFPA+tUPpLpPw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+r/DpJT44OFZuQj9HOmfuGmq2nGdbZ02Bp1k3KlkpBH+cTWYWI
	w6LvpFuqNUOKLg8fCmKF9iSSvAGvtRX6eXyW39MFF39K5Gu2bx9xaqPv
X-Gm-Gg: AZFdTZcX0Vru4jn8ABkxpYH8MdOpxu/ZGtoPRCRqLMqf6zwArMqScAJO/NOL/V7bG/O
	UC7F1WyGTWXZNDNcuhUkd+a99xFtC6hCzduLwaukWL3ZhVFrlZZvggsOlqFq7Lc4QIKxep/qZRS
	LBWW/IcsBJ2DgzIykP/bjXl7JUS3mBEcliWo9J8RkwlApMxPF2yMX9fcGxy0ZUj4TECOeYacLWl
	UK2fxefN6u6tsVsEe7qr/BeuPiuZhutmVCy3kbn5N7c4J3gmjZ7Pq3fPNgt/TAvZHLMWN+ei5So
	O+yQHv+zLrRE3vidp/+NfJQ5IM5OfC76jNWADcGIFTc83LJshA/rXUwhrE1cLHmjHT3EZHk0Z31
	VhEIrFXvF1IaC2DhtjLRf7NK3eSgrxTZfCMFaqeHDxX5bnKl8WJlF2l3xywUyEhzHFeaIJ4L7zZ
	6gl14/C6iBvIyEVg71xi8cmwrEP19DKRSq2XR2rq7J8bebrVIWL/wQs+Qt6t8H239hpobhbzv6R
	3CgQ/6YeB0/2KqTjlzP+uwNOaz1wqR7mfvM7nammjuafqmb8QKQuYFiklJ+iShdN2Y45GNMYlWa
	gZl91N3dz5hotlrnxJ574C2wkJvRIiFJfsuoL1NxxGMs1iMZcf0cAL3JqcMPsqff/mA6JSUQ5lm
	GVPK3aUQe+bfD9+TqQUmq1/TTRIfEalE=
X-Received: by 2002:a05:6a20:2451:b0:3eb:a7b1:70aa with SMTP id adf61e73a8af0-4014dd60248mr27996968637.70.1795938872481;
        Sat, 28 Nov 2026 23:54:32 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org. [2605:bc80:3010:104:21e:67ff:fefd:7034])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1e2f3sm15027454b3a.54.2026.11.28.23.54.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 23:54:31 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Sun, 29 Nov 2026 07:54:24 +0000
Subject: [PATCH] hw/cxl/switch-mailbox-cci: Convert to Resettable interface
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261129-cxl-resettable-v1-1-590dac4d72fa@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBG4avIrA2YEAP2KuLCxL91iqhk0iKId
 zfq8lu8t5MgMoRexU4RfxZe5gxdFhTGfv5A8ZBNpjJOa9OosE0qQpBS7yeoYCtvnTWuqUE5WiP
 evN3DtnssP/9FSNeFjuMEUFVkI3IAAAA=
X-Change-ID: 20261129-cxl-resettable-c40b4642695e
To: qemu-devel@nongnu.org
Cc: Jonathan Cameron <jic23@kernel.org>, Junjie Cao <junjie.cao@linux.dev>, 
 Anisa Su <anisa.su@samsung.com>, linux-cxl@vger.kernel.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0

Replace the deprecated device_class_set_legacy_reset() with the three-phase ResettableClass interface by setting phases.hold directly, as TYPE_PCI_DEVICE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/cxl/switch-mailbox-cci.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/cxl/switch-mailbox-cci.c b/hw/cxl/switch-mailbox-cci.c
index 5ba587b..9f99c23 100644
--- a/hw/cxl/switch-mailbox-cci.c
+++ b/hw/cxl/switch-mailbox-cci.c
@@ -19,9 +19,9 @@
 
 #define CXL_SWCCI_MSIX_MBOX 3
 
-static void cswmbcci_reset(DeviceState *dev)
+static void cswmbcci_reset_hold(Object *obj, ResetType type)
 {
-    CSWMBCCIDev *cswmb = CXL_SWITCH_MAILBOX_CCI(dev);
+    CSWMBCCIDev *cswmb = CXL_SWITCH_MAILBOX_CCI(obj);
     cxl_device_register_init_swcci(cswmb, CXL_SWCCI_MSIX_MBOX);
 }
 
@@ -76,6 +76,7 @@ static void cswmbcci_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
     PCIDeviceClass *pc = PCI_DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
 
     pc->realize = cswbcci_realize;
     pc->exit = cswmbcci_exit;
@@ -90,7 +91,7 @@ static void cswmbcci_class_init(ObjectClass *oc, const void *data)
     pc->device_id = 0xa123;
     pc->revision = 0;
     dc->desc = "CXL Switch Mailbox CCI";
-    device_class_set_legacy_reset(dc, cswmbcci_reset);
+    rc->phases.hold = cswmbcci_reset_hold;
     device_class_set_props(dc, cxl_switch_cci_props);
 }
 

---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261129-cxl-resettable-c40b4642695e

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>

