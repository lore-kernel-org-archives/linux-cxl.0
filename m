Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796174277;
	b=2+XJm6rR0fMy16bPVxgMa9TUZprrVPBwW40ZS9gvAG6oAOXR90PPTF7rDykkaZMW8cEa
	 8UPQMdDqh2h/NpcgrzEiX6/h4HJGrWAzvI0Oi2gF5cBUp6hKUTrJ56pGCbl2/LbN1BGY+
	 x1rwVnxoh3UaPWXd0HXsFZr0i4T8wJ4urcvBxXtpB7EJWFUmbVxNVH1ZeTXNp0hX5012D
	 jYlAmKgZQjy3WJuaqo09IAF5h6kC7yvawk7FIKSmG0s3xfFTzECmOqcvbj4wtiRqwE+4u
	 xh3QypDAz3nZR1yL1ZXkek2Jl96O9SoS4J3m6axig5Jz6e4uykFneMtlFhyl5XANTGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=t8gdyQTJE18u+rc2hBZlJ8wGp+RMhvsj43rr5PGjllw=;
	b=YlDLkM/1siYxLToZhDOZiL58bNIUje1A8ZIq+HN/JQ2GovTdO4vE1fbZ57TxbOvKixBr
	 WH9hmFCXkrbGi7B2LASOx5bha+vkPMjPc/cwHL/sS97HuO3fsVkA9hKuaCY08LxZIDpuE
	 G0hlsfU75SBy9XUFsFZF+QenD1xrl1jjvMJboInkPU6Kcnv4I3w0z2AyXHIZrs7tdSzX5
	 vnWfUrqNmVkX9YjLCPpJcL8aNwCZ0/TnfdlEs15/lsC9jdGQDWfKGUNqRMjGLBK6ew+gn
	 +WJSKMZvLmkyQgRuxx64Co3G7P69VpwYAKcmhq5iKKWsyOLQYrXbHF/251cv4Bn3vnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tkTqRek2;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33B9B606A323
	for <linux-cxl@vger.kernel.org>; Wed,  2 Dec 2026 01:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33B9B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tkTqRek2
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso5399315a91.1
        for <linux-cxl@vger.kernel.org>; Tue, 01 Dec 2026 17:17:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796174276; x=1796779076; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=t8gdyQTJE18u+rc2hBZlJ8wGp+RMhvsj43rr5PGjllw=;
        b=tkTqRek2b4btS5VC7MUsHRhzzIQYpxR2JA+a1lO91bkaEz1AGbjuYd7SsMkMOsE3jO
         DPCXlgIJsiHs1FwMHJ1UF1dAoUKEWk9D3EU35rbFibfK/JtRwnRXbjF988EsNKnfyae4
         br9zxjtLqfZBLr5pqgRU/T9jM5NgZf7t7ll8tTiqvm/1qOfuXC+gbpaJtpNYG4YnACEQ
         G4Nb1chH5V+l8ZJd4XT88CryRJw8MvKs7xlyW/vIdcuHVupGqdRdIcFDVHXCrsYNcL/k
         psPekDPMkjEFI9J9f8FTYFLgK5MguWnovw/sfxwrjNN7NPpcbjip7mErn205YL3luaoi
         TtBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796174276; x=1796779076;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=t8gdyQTJE18u+rc2hBZlJ8wGp+RMhvsj43rr5PGjllw=;
        b=tehfsa4l3/Pfo7w+Fd0uILegpVOJlnnD0a9cPSU1YFpEGbbAdEcPW0iuCjngZs/RLT
         Qs7if2L8cPg9tKl7M2IV7uTN6t7PBfbWCqyPU23a8RTdISi3qTKcUtg4k6gnwgfLT7oe
         4xjoL6nNekiemiphKYKVuHc99oOVXLkDhDtcZrD8nPcj2o1kpBdrBonwAn0MGRak8G6C
         evzzRQKk4Y7AL8TgIuv8NA3u69Jce9vEadDD5A1HnnkqFdWxj1I9/NCgJ3k/YoSKU8xM
         aMEsQP6nr8dGVqhRL+fgPlL1kwgC5updGGwS9vnkyAFUW+VeQgVF/bd5zGFSV9JzbGEt
         8tFQ==
X-Forwarded-Encrypted: i=1; AL+hErEJGbNR5DXAwcbgyuCcYxpfAja4yta1PsTPrcZ4y3sYodZ5i6bJBG8ZCulgjKB+2cNeJ4zh4+5ZzZ8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CTZTRTXlfuOQ7eGW8l/iAiAT0oVDmxU6NYwFz3/j01deOy4Dc
	MQ0v3RYcfaOCwY96KywRJM5G+rspFD7VwXdHbUM3MO1zMtcJuJotOb8J6um7poRn
X-Gm-Gg: AZFdTZfR+loOkvU1JpUhb5onjFQ4JW01zD2AbUyOgOplK5FBnM4hsI4fKonRPgKcsbE
	BDA9PWXIYpZmbiiWjZrx0gWHhkbRpl55sbSHsUckzmvMMeSUMBMw1S+u0mKGtlrbA1INoVwaQhI
	b/D+rvYdeeGYEdavuAae9EmD9FvPP/tgBNb1hT6dgsneF4PQorMG3Sj2NNOZohY8tmuoLHT1+oY
	krs4OSWrHKmTPq+rwhEcHzenwbz7g2WbW04ItUYmKEtDHrJmPf73CGt7HSIkBsqWQIkrLp8G/v/
	zr/t9Bn9oMZy9mGvqlcWLRIVZHVfzUtU9GxPkWDeyVGnkO4EhC32exgNsiRkRhuZnKYzYHMkVf1
	xHdXs1XvjKhhItBKa+2Fb3ggDmunfIO1AgC410j290wzflvMksjRTwiccuTKOmRtjkyc1Hd5Z2g
	OqtJj167k6XgARMgJK7GeBVIPJ0Uepeoru1HSbm/K1jhHn1wrONio5mXjCfVYDyZ/pMqjezJUCW
	szBhbyriGyZMGpYGzKtS14mR0wXsceOiXlsVpVI4wzGONtCnBTuyuhkF++/9N83AkU1M+Vjg+RU
	mpsg9fRNm7XXDyrz7ohdYbM/8COfFDvHVeno44iaWbde8jObWynr692vLPXh/4GR7RrrNrsRV5s
	XqKpmjE5CBTGxkWctkWJvTizPYNqrKdM=
X-Received: by 2002:a17:90a:e7d0:b0:3ac:929e:691 with SMTP id 98e67ed59e1d1-3b41c8d5a52mr36996993a91.17.1796174276412;
        Tue, 01 Dec 2026 17:17:56 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org. [2605:bc80:3010:104:21e:67ff:fefd:7034])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5210be133sm28397262a91.11.2026.12.01.17.17.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:17:55 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 01:17:55 +0000
Subject: [PATCH v2] hw/cxl/switch-mailbox-cci: Convert to Resettable
 interface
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
Message-Id: <20261202-cxl-resettable-v2-1-18362e101f79@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNyw6CMBBFf4XM2hraFAyu/A/DorQDjOGVTm0wh
 H+34NrlSc49dwNGT8hwzzbwGIlpnhKoSwa2N1OHglxiULkqpVSVsOsgPDKGYJoBhdV5o0utyqp
 ASKPFY0vrGXzWP+Z380Ibjsph9MRh9p/zMcrD+xuPUkhRVLkzVrubas2jGw0NVzuPUO/7/gU7d
 Kw5vgAAAA==
X-Change-ID: 20261129-cxl-resettable-c40b4642695e
To: qemu-devel@nongnu.org
Cc: Jonathan Cameron <jic23@kernel.org>, Junjie Cao <junjie.cao@linux.dev>, 
 Anisa Su <anisa.su@samsung.com>, linux-cxl@vger.kernel.org, 
 Bin Meng <bmeng.cn@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0

Replace the deprecated device_class_set_legacy_reset() with the
three-phase ResettableClass interface, chaining the hold phase to the
parent class for consistency with other CXL devices.

Reviewed-by: Anisa Su <anisa.su@samsung.com>
Reviewed-by: Bin Meng <bmeng.cn@gmail.com>
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Changes in v2:
- Wrap commit message at 80 columns (Anisa Su).
- Chain parent_phases.hold via resettable_class_set_parent_phases() for
  consistency with commit ce8cae (Anisa Su).
- Link to v1: https://lore.kernel.org/qemu-devel/20261129-cxl-resettable-v1-1-590dac4d72fa@gmail.com

To: qemu-devel@nongnu.org
Cc: Jonathan Cameron <jic23@kernel.org>
Cc: Junjie Cao <junjie.cao@linux.dev>
Cc: Anisa Su <anisa.su@samsung.com>
Cc: linux-cxl@vger.kernel.org
---
 hw/cxl/switch-mailbox-cci.c | 15 ++++++++++++---
 include/hw/cxl/cxl_device.h |  5 +++++
 2 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/hw/cxl/switch-mailbox-cci.c b/hw/cxl/switch-mailbox-cci.c
index 5ba587b..157f6f6 100644
--- a/hw/cxl/switch-mailbox-cci.c
+++ b/hw/cxl/switch-mailbox-cci.c
@@ -19,9 +19,14 @@
 
 #define CXL_SWCCI_MSIX_MBOX 3
 
-static void cswmbcci_reset(DeviceState *dev)
+static void cswmbcci_reset_hold(Object *obj, ResetType type)
 {
-    CSWMBCCIDev *cswmb = CXL_SWITCH_MAILBOX_CCI(dev);
+    CSWMBCCIDev *cswmb = CXL_SWITCH_MAILBOX_CCI(obj);
+    CSWMBCCIClass *ccc = CXL_SWITCH_MAILBOX_CCI_GET_CLASS(obj);
+
+    if (ccc->parent_phases.hold) {
+        ccc->parent_phases.hold(obj, type);
+    }
     cxl_device_register_init_swcci(cswmb, CXL_SWCCI_MSIX_MBOX);
 }
 
@@ -76,6 +81,8 @@ static void cswmbcci_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
     PCIDeviceClass *pc = PCI_DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
+    CSWMBCCIClass *ccc = CXL_SWITCH_MAILBOX_CCI_CLASS(oc);
 
     pc->realize = cswbcci_realize;
     pc->exit = cswmbcci_exit;
@@ -90,7 +97,8 @@ static void cswmbcci_class_init(ObjectClass *oc, const void *data)
     pc->device_id = 0xa123;
     pc->revision = 0;
     dc->desc = "CXL Switch Mailbox CCI";
-    device_class_set_legacy_reset(dc, cswmbcci_reset);
+    resettable_class_set_parent_phases(rc, NULL, cswmbcci_reset_hold, NULL,
+                                       &ccc->parent_phases);
     device_class_set_props(dc, cxl_switch_cci_props);
 }
 
@@ -98,6 +106,7 @@ static const TypeInfo cswmbcci_info = {
     .name = TYPE_CXL_SWITCH_MAILBOX_CCI,
     .parent = TYPE_PCI_DEVICE,
     .class_init = cswmbcci_class_init,
+    .class_size = sizeof(CSWMBCCIClass),
     .instance_size = sizeof(CSWMBCCIDev),
     .interfaces = (const InterfaceInfo[]) {
         { INTERFACE_PCIE_DEVICE },
diff --git a/include/hw/cxl/cxl_device.h b/include/hw/cxl/cxl_device.h
index 608d051..35a2712 100644
--- a/include/hw/cxl/cxl_device.h
+++ b/include/hw/cxl/cxl_device.h
@@ -827,6 +827,11 @@ struct CSWMBCCIDev {
     CXLCCI *cci;
 };
 
+struct CSWMBCCIClass {
+    PCIDeviceClass parent_class;
+    ResettablePhases parent_phases;
+};
+
 #define TYPE_CXL_SWITCH_MAILBOX_CCI "cxl-switch-mailbox-cci"
 OBJECT_DECLARE_TYPE(CSWMBCCIDev, CSWMBCCIClass, CXL_SWITCH_MAILBOX_CCI)
 

---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261129-cxl-resettable-c40b4642695e

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>

