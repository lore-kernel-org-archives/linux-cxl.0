Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428831;
	b=F8FV0fZLmJSIdN6d09zp7s6aOwvgZs2yrp4qKkJ7IOH4Ted/Z6dw4VoLJI9IS/ibPJMw
	 Qh/RvmeZhz9HugJUbzpFRTGnogXefL3gIo1086S+nyNHGDzwCfTE7QlsIBJndPhJzcUdq
	 ctf30dqdP1N2tUsQ+CxVqamruYBdML3D9va055DmCxJVVqXAeXvXmztnJbQeSHDhRPzCK
	 6mnp38DLhgEGGzqvbnM10mmpvCq4ouAcKIDQBFvKYzD9Eqbc2svXzUSvrrvt1311fQX2k
	 tbzIl6mcur/xbSZ/mraEGJ+sXgP3dEW9wfhoibGbYHasr0Fek/L8622HzeJZSFdTjmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=DergJVn4t08gUEJ/4KjEMB+BwXZaPpGskAsq0ofz7Gw=;
	b=LpR4zkCR4WiZ16qI3br/uLI3Qg11O4KOmyRWcS3aagmE3fdM2uVwK24FUd29o63+HvMU
	 dU2MH1YW6rV6wqugbs9B3uZgUfVGFaQLQSUAhdouscSJNUkPLls0BR3oxfY5+A1laFhgj
	 Bnt03h1P4Dhn8YoaYQ/0HVh0tdv4UIX1w2c3ayZ0ptzXKrU8oXpi875p+MrCyG3rJzjCs
	 9Hejqk7G7/h4u/HBH5PyC7W3ZEbnh8HitiWxCTnJFnZIY6OdP5rVxXyw76KPu0kr/e01v
	 BK9euz0grBKsdhI6wR0/gFe81tyChGk1Bvs5+5OfakUvkwFM4YDUoUJCgZ2tqUG9oMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="vFIm/JTU";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8324606A337
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 13:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8324606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vFIm/JTU
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so16914635e9.1
        for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 05:47:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797428829; x=1798033629; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DergJVn4t08gUEJ/4KjEMB+BwXZaPpGskAsq0ofz7Gw=;
        b=vFIm/JTURM0Ct4zMOxJrlHgj8CtFOCZhCZgWJ2jLeZ/vC0vMYK+lEhEQhhgiPMMEvL
         PRYSvMTnDfhZk7pVpMoUmrsF0IqH4orG0Pn6zFMkJ+N4IkkuLJGWK4yCnm3WoSPCXkHI
         aJSbrq+kkJHcMjyZ+roTuB3UNyFZK0TDFJl4mJaEiyyHMwKVfO8+QKZX/04eJ2OqlLYj
         Kad6YPWxXAim7WDZFd/ICNLQifIuyIkGVEfRcXRAbEZbLgLYk3n5j8qAVOvNFPBwvS7V
         /37b4Jy5UZJcpqhvHBds8u1DRyTA4NhxbrTD3qih3XnHuSse2TcSNsV4UaySCUfNFZpz
         83Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428829; x=1798033629;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DergJVn4t08gUEJ/4KjEMB+BwXZaPpGskAsq0ofz7Gw=;
        b=lhXzxV53UVlujPxDf3aduuVLYylnEk3y4LciPRu+g/NdpTR9rB8405F4l4zonuxwG/
         5NWoIiiVMzuxIcWm0snqVF2kt6MSrLnIaWap2p7NchGn3d5AH2wsNHFlJnoXRz7g/a0p
         EgMZQgaPK+8BTCO7Xt9PZq7gUb7g4cm3UEzALYOeAGlxqZOVTqTI0HY4IBdD1+sZgGAB
         JOFs37aZy31+GOrIV97DPp0ddPuZS5LmmXarm2xj1t5Fx77iU0FkaEdP5n0AbEKQ0cur
         MB1kFPofa9IayJYgw1MiLmSqz723Uwg0T0QyemFHqGjw3W4XohCxkrfPXIu4SRQltPtQ
         0hsQ==
X-Forwarded-Encrypted: i=1; AL+hErFgp6C+irI4Ty5BrtZYBISf7TqkhrdWLvsszkbzf/40XyHLgTVURUS9TDSBbmYQYVDIxYJ/CH1CvKA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuURjYaxk++sJkgVpCH2I0lOO2jI3TnSMzRb1LSkw4zEr0qoq7
	qOnMLw4ay0McdpfWctRMkyj8w/N1VRxbLudlczynQbKoqaLaZbEojdRO5GgkjBs8P7H+tQvCl/p
	CpYaniA4=
X-Gm-Gg: AZFdTZf2hIBRfqiEreMTMrLi0z+yeUUQ5LoOl3eadRnMBCrEvlu1j+3MVHLQ48DRRQ3
	feipg2y1HxSAHqeQigEwSJ+LVcPpFOETdlwWccAzuB3yA+akA2zoUWTiYQZBH6/xIQBYY9FwwaD
	UT96qb763JXhc2BE5KQXKfAwC/ptCimItv3LV9HkSHkjPj9zot0WXG4lpIl/MSV74TXMA4NSJVp
	uonZUI6uPpxS1wqmGlbm4WudQ/QiGnWxIYgK0XKa79C7WA+MX721cHT3aqwIbGkxcx+SbSoH4hk
	Ric94g46Wv7/ksYzGPG0UL/Mj1AlmcvQKLzZoxNQiuYfC3nb0vqjq5dWSfIldiDvPfMw6knkRae
	A0eSYJZUJ0S4P+vzn89/nYxuuHPcRtX2qG/YaB5vvOHsRbGLib6ETHYRxcJHB4wZXAYexo5ZS0M
	WTbeFx+yC3GcXjub0V4DzuWwwUW6FNxY8aJDLMfbgGG7I8vYmk9Jb7EpsA1jI2Zi7C6c2j/GUwp
	pobKAztIkwuZPBT/OCMohDrkwPM1gNkbGUdYt/40ZGAHUoTIW0WVAAPYaym0ylz8I2dpN0wYLQj
	86Uy6UG3tS1nKmAVk1aWWkfnzLQL6lQ9NaCEv+tSviA61+9JUzUUBg==
X-Received: by 2002:a05:600d:2:b0:4bd:86e1:712c with SMTP id 5b1f17b1804b1-4bd936d124emr38669355e9.27.1797428829051;
        Wed, 16 Dec 2026 05:47:09 -0800 (PST)
Received: from [127.0.1.1] ([2a10:d582:31e:0:a887:2811:1ec:97fa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm106553005e9.6.2026.12.16.05.47.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:47:08 -0800 (PST)
From: Jim MacArthur <jim.macarthur@linaro.org>
Date: Wed, 16 Dec 2026 13:46:55 +0000
Subject: [PATCH v2 2/5] hw/pci: add DVSEC RMEDA capability to PCIe Root
 port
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-jmac-pcie-rme-extensions-v2-2-1e16da9033a4@linaro.org>
References: <20261216-jmac-pcie-rme-extensions-v2-0-1e16da9033a4@linaro.org>
In-Reply-To: <20261216-jmac-pcie-rme-extensions-v2-0-1e16da9033a4@linaro.org>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jonathan Cameron <jic23@kernel.org>, Junjie Cao <junjie.cao@linux.dev>, 
 Anisa Su <anisa.su@samsung.com>, linux-cxl@vger.kernel.org, 
 Jim MacArthur <jim.macarthur@linaro.org>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
X-Mailer: b4 0.17-dev-6be7c

This is an Arm-defined DVSEC capability. We set the TDISP bit
to indicate that TDISP is enabled. The feature is gated with
the x-rme-da option for the Root port, to indicate that this
feature is experimental and only applicable to machines with
FEAT_RME.

Signed-off-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
Signed-off-by: Jim MacArthur <jim.macarthur@linaro.org>
---
 hw/pci-bridge/gen_pcie_root_port.c | 49 ++++++++++++++++++++++++++++++++++++++
 include/hw/pci/pcie_regs.h         |  8 +++++++
 2 files changed, 57 insertions(+)

diff --git a/hw/pci-bridge/gen_pcie_root_port.c b/hw/pci-bridge/gen_pcie_root_port.c
index 3c0177661c..186a83228d 100644
--- a/hw/pci-bridge/gen_pcie_root_port.c
+++ b/hw/pci-bridge/gen_pcie_root_port.c
@@ -33,6 +33,8 @@ OBJECT_DECLARE_SIMPLE_TYPE(GenPCIERootPort, GEN_PCIE_ROOT_PORT)
 struct GenPCIERootPort {
     /*< private >*/
     PCIESlot parent_obj;
+    bool     rme_da; /* Arm-specific RME Device Assignment support */
+
     /*< public >*/
 
     /* additional resources to reserve */
@@ -64,6 +66,36 @@ static void gen_rp_interrupts_uninit(PCIDevice *d)
     msix_uninit_exclusive_bar(d);
 }
 
+static uint32_t add_rme_dvsec_capability(PCIDevice *device, uint32_t offset)
+{
+    /*
+     * dvsec rme-da
+     * https://developer.arm.com/documentation/den0129/latest/
+     * Arm RME System Architecture
+     * 0x0000 RMEDA_ECH See B3.2.6.2.1 RME-DA Extended Capability Header
+     * 0x0004 RMEDA_HEAD1 See B3.2.6.2.2 RME-DA DVSEC Header 1
+     * 0x0008 RMEDA_HEAD2 See B3.2.6.2.3 RME-DA DVSEC Header 2
+     * 0x000C RMEDA_CTL1 See B3.2.6.2.4 RME-DA Control register 1
+     * 0x0010 RMEDA_CTL2 See B3.2.6.2.5 RME-DA Control register 2
+     */
+    const uint32_t ARM_PCI_VID = 0x13b5;
+    const uint32_t RME_DA_DVSEC_ID = 0xFF01;
+
+    pcie_add_dvsec_capability(device, offset, PCI_RME_DVSEC_SIZE, ARM_PCI_VID,
+                              PCI_RME_DVSEC_VER, RME_DA_DVSEC_ID);
+    pci_set_long(device->config + offset + 0xC, 1); /* TDISP Enabled */
+    pci_set_long(device->config + offset + 0x10, 0); /* Stream unlocked */
+    device->wmask[offset + 0xC] = 0xff;
+    device->wmask[offset + 0xC + 1] = 0xff;
+    device->wmask[offset + 0xC + 2] = 0xff;
+    device->wmask[offset + 0xC + 3] = 0xff;
+    device->wmask[offset + 0x10] = 0xff;
+    device->wmask[offset + 0x10 + 1] = 0xff;
+    device->wmask[offset + 0x10 + 2] = 0xff;
+    device->wmask[offset + 0x10 + 3] = 0xff;
+    return offset + PCI_RME_DVSEC_SIZE;
+}
+
 static void gen_rp_realize(DeviceState *dev, Error **errp)
 {
     PCIDevice *d = PCI_DEVICE(dev);
@@ -71,6 +103,7 @@ static void gen_rp_realize(DeviceState *dev, Error **errp)
     GenPCIERootPort *grp = GEN_PCIE_ROOT_PORT(d);
     PCIERootPortClass *rpc = PCIE_ROOT_PORT_GET_CLASS(d);
     Error *local_err = NULL;
+    uint32_t next_cap_offset;
 
     rpc->parent_realize(dev, &local_err);
     if (local_err) {
@@ -100,6 +133,20 @@ static void gen_rp_realize(DeviceState *dev, Error **errp)
         d->wmask[PCI_IO_BASE] = 0;
         d->wmask[PCI_IO_LIMIT] = 0;
     }
+
+    /*
+     * d->exp.acs_cap was set during parent_realize, so was not available
+     * at the start of the function.
+     */
+    next_cap_offset = d->exp.acs_cap + PCI_ACS_SIZEOF;
+
+    /*
+     * The final value of next_cap_offset is unused here, but will be used
+     * in a future patch for more capabilties.
+     */
+    if (grp->rme_da) {
+        next_cap_offset = add_rme_dvsec_capability(d, next_cap_offset);
+    }
 }
 
 static const VMStateDescription vmstate_rp_dev = {
@@ -133,6 +180,8 @@ static const Property gen_rp_props[] = {
                                 speed, PCIE_LINK_SPEED_64),
     DEFINE_PROP_PCIE_LINK_WIDTH("width", PCIESlot,
                                 width, PCIE_LINK_WIDTH_32),
+    DEFINE_PROP_BOOL("x-rme-da", GenPCIERootPort,
+                     rme_da, false),
 };
 
 static void gen_rp_dev_class_init(ObjectClass *klass, const void *data)
diff --git a/include/hw/pci/pcie_regs.h b/include/hw/pci/pcie_regs.h
index 33a22229fe..0a072f179d 100644
--- a/include/hw/pci/pcie_regs.h
+++ b/include/hw/pci/pcie_regs.h
@@ -182,4 +182,12 @@ typedef enum PCIExpLinkWidth {
 #define PCI_DOE_VER                     0x1
 #define PCI_DOE_SIZEOF                  24
 
+/* IDE */
+#define PCI_IDE_VER                     0x1
+#define PCI_IDE_SIZEOF                  12
+
+/* Arm RME DVSEC capability */
+#define PCI_RME_DVSEC_VER               0x1
+#define PCI_RME_DVSEC_SIZE              20
+
 #endif /* QEMU_PCIE_REGS_H */

-- 
2.43.0

