Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428833;
	b=B4CpayqYt22uFUTiIKf5lLzZX3qYaUCy2YFmC1TMBbtOERptNxigqwJjg6vcKgJPM6Lr
	 r/+ZCscmRiuc3sLEQqG8YEZjRjHDvFE1LZ2Nm0Uf6TcElh6hV7xSP+XLijaAxz3KSRsUC
	 dkCkWP7h1govPJaIjdYp4dgMcIHP7UGwQu8FwPXusxHZuC7irvESj++oZaT07SJvsdVco
	 cJ3fl0orPBcleFIr0PZnQqlcKQ6gMfD5Lg6GQpWeCb/pM6Vl2xYuANSt7WWInynP/EUXC
	 L0So7hZVtXk71m1/uJtL7iYqtul/2eH7GAoRIxsjIX+SJLhe78kr0bA6mzdx1wiN5zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=5QJjxSTOB2OkV1HLNVc2NYa9iBPDP+cXUU2kAaSwQW8=;
	b=OAEy78OlELx13kp3tcx1lqgW52McajMq15C9KmESiX5datDldFYCINtOcYj1oV0nt8/B
	 sS/IyXaAyUO8eUctZ/yRAmPGB9sIpM+8u6+Sa4sF45RqG/GJv5MrA+hL7HRUjQ6FuoWUf
	 /W12CBI4fca4Mi57rRMS0XqTjhHftxZ4qlbRvCQ4EPE+AGAKKsc25QmCp7qlCX9F6sXeY
	 JiqTI1IqOQA0CVHrhGLHA8YQivc383eph7wymZTqArJNBLtY060mmkWwn7zxYeRzzLJEH
	 ty5d2ygCb/lzLGgSzrqn0EiCaDbn37u8WTxJsOYQo8lpqJN8njkjIO+d/u3gjZtUP8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jp40lCpX;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE57A606A337
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 13:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE57A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jp40lCpX
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1053485f8f.2
        for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 05:47:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797428831; x=1798033631; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5QJjxSTOB2OkV1HLNVc2NYa9iBPDP+cXUU2kAaSwQW8=;
        b=jp40lCpXa9Nxj8tz7uVXJL+WG/qvzLJrvsXHVV00ky0RJx0Atey6GgVp8wdfED3JDl
         MdAyWAkevtHjcIJHT65Lat2DnL35dtaHqjJx6g0RJz6K1moLl/CCAFw8pbVMt0C/QN+9
         9z7utBm1H/i0RHQatEP49CfmVB2vtEHpwrcFcOBIrZKU7cSm8aiMYhNASYApZ6pqQX5s
         25qG6QHRLsGw5gVuFt13D7HG+xxKxDP4So2wKdfJLUzttZPoQJfUGQO+OgHHyKWi9tyD
         QjnOl+IqcKBfNEN3sAMXTy/kCOiH7do/Fx6pOlXEViszDAGLWfiN1m5jVm+hQeBr6V8R
         5SqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428831; x=1798033631;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5QJjxSTOB2OkV1HLNVc2NYa9iBPDP+cXUU2kAaSwQW8=;
        b=aDsX1RxKlfvcrYUHyFo3rgp9608JghB8W4dolrMQrYXmSTrp/fb4EW9dAmdB9+v146
         4cMycNWoE5gADxbKrOTBJEYQR6TlkyJKoGyjnFm4nfbeLlMWv5KPN5CP3Vctx7P8WJAW
         i11QkX+4ZqJvrrSkHKbpf3kUzycDXyEFIKxoMPAtqaAXK6RAjXkkbVWU6HkCE2gEACrz
         nYq9mm/CypiELUA3gyDv6YnC4JZAlygAUNqWWvzfUApVxvoviFlFq4lqAWMM7Z5iVfBy
         ov9aw2mRYiML073WeJ9eGrHs7T5KT8ZvK95n4FvXhyC72C+PKI0HnHKNzJJfN6rbCXxR
         C3xw==
X-Forwarded-Encrypted: i=1; AL+hErG35KPxn3VWsl3H8+9wqIgm0p/A418lWMblswtn4g6nW0hSkhWD9ZtU0vqMrBl6378tht8NY+DHg/g=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7JoUiDkMFETHsUdjw5DQINhhwM0gHKKR5JG3vY6DjQXXTZJTW
	KshVWN5o/bf4lMeRgpB3bSoJhtGtD2fg615wf10965/o+Pc/zodEQROJvFe5daolyXE=
X-Gm-Gg: AZFdTZfXXKsNO+gWSK9IfNAqeI8ag9MfAfNT0tzhxWwOVOP3aTQyxKyzNIl0/7k0XAC
	TBSPyTn3ukh/EPE7bH0IwV/JsawejIyoV+5PppM+4zAgz4CvH1r34DmV8q/oKGjo5DvDYj7iRzV
	CS+XlWuLRaYAqWRXX63v8Df0du3910MjYC+A6FIcIPP6JUTin4KVmDb+jbMPrsm65hvtBYJ7iBy
	p7371muOwVrIHhF34eDlcHh12nq5yxP1uAjOthy+LgAzgDn24N8cwxmR02dj0OKsvhZeQulxcHZ
	o1BOAmtr3xyzUWoTeQXeMzBemFDDxxmyXHBiSj4967AXo4ObE+FGmmmw/7G4PF+N4oAC6MUifDS
	worKg+tO0u5MtMQUfkLqiCTbfqyDghTFI6gbOpIsyPR2FWXNxCWGCsCM2NgALZEQz4fU2y+y5S8
	uxG4HvuAVkBDoCAl2lpdwgSH8x02uYlhqBhSblS/VA1cmMdK2cmyY9U4mRyiK4YVXdmr4jnaBV+
	s7Np/A9EuzWHf+QAREM5cZn4w5EE1NInSldFSTL4QpwXJWvKAGTD44G1jax+4Pe0D4pTXewiseE
	38/j4u/2HrCWVX20vdEes/5JLr9oduqrOuaOjvunXiTFdxMN02tvAg==
X-Received: by 2002:a05:600c:3e08:b0:4bd:8354:6dc8 with SMTP id 5b1f17b1804b1-4bd92e5e396mr51214925e9.32.1797428830876;
        Wed, 16 Dec 2026 05:47:10 -0800 (PST)
Received: from [127.0.1.1] ([2a10:d582:31e:0:a887:2811:1ec:97fa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm106553005e9.6.2026.12.16.05.47.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:47:10 -0800 (PST)
From: Jim MacArthur <jim.macarthur@linaro.org>
Date: Wed, 16 Dec 2026 13:46:57 +0000
Subject: [PATCH v2 4/5] hw/pci: add IDE + TEE capability to PCIe root port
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
Message-Id: <20261216-jmac-pcie-rme-extensions-v2-4-1e16da9033a4@linaro.org>
References: <20261216-jmac-pcie-rme-extensions-v2-0-1e16da9033a4@linaro.org>
In-Reply-To: <20261216-jmac-pcie-rme-extensions-v2-0-1e16da9033a4@linaro.org>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jonathan Cameron <jic23@kernel.org>, Junjie Cao <junjie.cao@linux.dev>, 
 Anisa Su <anisa.su@samsung.com>, linux-cxl@vger.kernel.org, 
 Jim MacArthur <jim.macarthur@linaro.org>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
X-Mailer: b4 0.17-dev-6be7c

Adds experimental support for adding the TEE-IO and IDE (Integrity and Data
Encryption) capabilities to the root port. These are swiched on individually
using the x-tee-cap and x-ide-cap flags for the device.

These flags merely advertise the capability and do not provide any actual
functionality, hence the x prefix for the flags. They will be used by later
code to indicate the capability to provide RME Device Assignment for emulated
Arm systems.

Signed-off-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
Signed-off-by: Jim MacArthur <jim.macarthur@linaro.org>
---
 hw/pci-bridge/gen_pcie_root_port.c | 25 +++++++++++++++++++++----
 hw/pci/pcie.c                      | 18 ++++++++++++++++++
 include/hw/pci/pcie.h              |  3 +++
 3 files changed, 42 insertions(+), 4 deletions(-)

diff --git a/hw/pci-bridge/gen_pcie_root_port.c b/hw/pci-bridge/gen_pcie_root_port.c
index 186a83228d..69e37f87c1 100644
--- a/hw/pci-bridge/gen_pcie_root_port.c
+++ b/hw/pci-bridge/gen_pcie_root_port.c
@@ -34,6 +34,8 @@ struct GenPCIERootPort {
     /*< private >*/
     PCIESlot parent_obj;
     bool     rme_da; /* Arm-specific RME Device Assignment support */
+    bool     ide_cap; /* Integrity & Data Encryption capability */
+    bool     tee_cap; /* Trusted Execution Environments capability */
 
     /*< public >*/
 
@@ -140,13 +142,24 @@ static void gen_rp_realize(DeviceState *dev, Error **errp)
      */
     next_cap_offset = d->exp.acs_cap + PCI_ACS_SIZEOF;
 
-    /*
-     * The final value of next_cap_offset is unused here, but will be used
-     * in a future patch for more capabilties.
-     */
     if (grp->rme_da) {
         next_cap_offset = add_rme_dvsec_capability(d, next_cap_offset);
     }
+
+    if (grp->ide_cap) {
+        pcie_ide_init(d, next_cap_offset);
+
+        /* Unused value, but may be useful for the next capability */
+        next_cap_offset += PCI_IDE_SIZEOF;
+    }
+
+    if (grp->tee_cap) {
+        /*
+         * Set up TEE (in the PCI config space, not an extended
+         * capability)
+         */
+        pcie_cap_tee_init(d);
+    }
 }
 
 static const VMStateDescription vmstate_rp_dev = {
@@ -182,6 +195,10 @@ static const Property gen_rp_props[] = {
                                 width, PCIE_LINK_WIDTH_32),
     DEFINE_PROP_BOOL("x-rme-da", GenPCIERootPort,
                      rme_da, false),
+    DEFINE_PROP_BOOL("x-ide-cap", GenPCIERootPort,
+                     ide_cap, false),
+    DEFINE_PROP_BOOL("x-tee-cap", GenPCIERootPort,
+                     tee_cap, false),
 };
 
 static void gen_rp_dev_class_init(ObjectClass *klass, const void *data)
diff --git a/hw/pci/pcie.c b/hw/pci/pcie.c
index 68b397d4bf..e7efa15788 100644
--- a/hw/pci/pcie.c
+++ b/hw/pci/pcie.c
@@ -986,6 +986,16 @@ void pcie_cap_flr_write_config(PCIDevice *dev,
     }
 }
 
+/*
+ * Set PCI_EXP_DEVCAP_TEE flag in the PCI Express Capability Structure
+ * (in legacy config space) indicating that we support TEE-IO.
+ */
+void pcie_cap_tee_init(PCIDevice *dev)
+{
+    pci_long_test_and_set_mask(dev->config + dev->exp.exp_cap + PCI_EXP_DEVCAP,
+                               PCI_EXP_DEVCAP_TEE);
+}
+
 /* Alternative Routing-ID Interpretation (ARI)
  * forwarding support for root and downstream ports
  */
@@ -1408,6 +1418,14 @@ uint32_t pcie_pri_get_req_alloc(const PCIDevice *dev)
     return pci_get_long(dev->config + dev->exp.pri_cap + PCI_PRI_ALLOC_REQ);
 }
 
+/* IDE (Integrity & Data Encryption) */
+void pcie_ide_init(PCIDevice *dev, uint16_t offset)
+{
+    pcie_add_capability(dev, PCI_EXT_CAP_ID_IDE, PCI_IDE_VER,
+                        offset, PCI_IDE_SIZEOF);
+    pci_set_byte(dev->config + offset + PCI_IDE_CAP, PCI_IDE_CAP_SELECTIVE);
+}
+
 bool pcie_pri_enabled(const PCIDevice *dev)
 {
     if (!pci_is_express(dev) || !dev->exp.pri_cap) {
diff --git a/include/hw/pci/pcie.h b/include/hw/pci/pcie.h
index e19aa6973d..e7257a7b51 100644
--- a/include/hw/pci/pcie.h
+++ b/include/hw/pci/pcie.h
@@ -123,6 +123,8 @@ void pcie_cap_flr_init(PCIDevice *dev);
 void pcie_cap_flr_write_config(PCIDevice *dev,
                            uint32_t addr, uint32_t val, int len);
 
+void pcie_cap_tee_init(PCIDevice *dev);
+
 /* ARI forwarding capability and control */
 void pcie_cap_arifwd_init(PCIDevice *dev);
 void pcie_cap_arifwd_reset(PCIDevice *dev);
@@ -164,6 +166,7 @@ void pcie_pasid_init(PCIDevice *dev, uint16_t offset, uint8_t pasid_width,
                      bool exec_perm, bool priv_mod);
 void pcie_pri_init(PCIDevice *dev, uint16_t offset, uint32_t outstanding_pr_cap,
                    bool prg_response_pasid_req);
+void pcie_ide_init(PCIDevice *dev, uint16_t offset);
 
 uint32_t pcie_pri_get_req_alloc(const PCIDevice *dev);
 bool pcie_pri_enabled(const PCIDevice *dev);

-- 
2.43.0

