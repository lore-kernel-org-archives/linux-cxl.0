Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428830;
	b=U4htXyYUJ/K7U3z9289DUBnewWzLTkph7GrkFCD7vNkGVSTOooTMf6dK9HZRZIjF7FaV
	 wCVAZuvw0sb16nbIc0XEr+HZknmrhB/as+1vYA9u9Ysdc5og4IPwODpveLxFZ7RLZpMkI
	 h8Xa+XK51hYPFgBxthNaz6uBcM/Y41a2/RlexJuFevlCNyNUKPUU8Ifnf+5/+JUuhVRVP
	 +u4NxamwW+iFacsZ0yMZg06JUBUkpBlqq993ZLifNTKOs8Ja+u6f/vL0spl0ljwK0bq8w
	 AbECvQBhVpu7uSFWLvMBudrliNCwITSQJNgQCs2Yx2SgIo7QceIBtJ9E4j0aqTlgyrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Ab6LdJ+h1eWhqFWd3k8j7UrtuEZBApA2RrkGOaKmkV8=;
	b=vxwxqalhr8R8U+eKV0nHcZxAOOI/Q2E5r3TKv6L4UARVqhDejDJED+wJ9zqy2N/h/1CO
	 yhw9yS2NIazrUA5BK9ThvCkbXHy12FoaFLXP/1ewjgkLyOQDkGNkHqpE0PmJT9VpwwIb3
	 Hh4rIXZeT4Xdp6SRfICrwkov4NGLp9GJIgubj60yVbrnGbswx28DdcksFVA9qSRI+mX8J
	 Q2XS9yKh+DSe5/wvaaA2kjhDhwY/VOuwoun8zyq66BrglB3jmRJ/T2kKgecFhZ+JHAC8I
	 LOpbGD4tJaTySsgLPp2TYm4FpvzFvrNt/FLC48KdLVhUiaWNksaMR3QnFd1XcQxv0+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QLurMRDt;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F591606A337
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 13:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F591606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QLurMRDt
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so14679245e9.3
        for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 05:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797428828; x=1798033628; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ab6LdJ+h1eWhqFWd3k8j7UrtuEZBApA2RrkGOaKmkV8=;
        b=QLurMRDtNyzXHUl0W633Jyt0jBocH8g1W9qvGtUisfli4duq3VYOsvi+Qk4h+O9hnJ
         1bM+5oHT1TkqDoorE0Lcq7NolEBwP/ktsyvik9E706e1yp4es/LiehchRhtXU/ZsHUSX
         g7lEXeF/uWK/sQiVvpqjvqUZlXAp3/NdfUx7svKeXPA/Idg5PsfAczupXe74F5Jrfw0f
         5oeggtcxKvbpkbjARf3lwApu+1U82QPkpCQthaCG9Fs25ziSjp7RvuaU7IDE7y2NoMAw
         XBzlmMoSZt7LD9xr7fNIl3GHNsevwI7/2ZLbPkakNXjOn3mzQSQIKr0EHGsL6TqZu0/5
         CcUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428828; x=1798033628;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ab6LdJ+h1eWhqFWd3k8j7UrtuEZBApA2RrkGOaKmkV8=;
        b=uZlvbTcHi929ufNNgrk/kTZHkOL+yG/IN+E3yk+sIId9J6wLWvNcdx/BCwuQcs4uU8
         NSgBn96KAG68RVG1cZV3dzJNujd5Kh9xwaE63ZumHL3AP7+GkGg42963wkJmyO2PZOIs
         Q1nOhNqwd2ny71Oz0NSWSYk5x6/hQcynm93SFQagojI99Nt89FMS/Ia6Z/StXQhGfki6
         kS+NqDcVwtkYKywKpy0+e+EfvabCUBQ1k/Wc011EMwESWhjDFFL6gvXvO+Kp6Ir1FRyf
         m4q+MCpkBPVYC3/gUBgKv9ngKVjQC5jBfJMlxCDPcmgi91RKNHrCLFmgoQ3l6KAeYie/
         i1rA==
X-Forwarded-Encrypted: i=1; AL+hErGtfOPUhp+hMCnNdPtpWxm62i5Hc+cISIgdSvd6/ElEwNx3uMMi307a21pWcvqfN9UKhHdtJb4THyE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFddRCTGcAsYhI+DEmRyI9zMy0jqpGEKDGQtK7LXTk4d+PREafN
	Q6rBBBoOdBQ/NM0TJSvTiZZKAdtoqn3TIRyrNXgwIlR7TTyXK0b/RYB0iBafiWDygok=
X-Gm-Gg: AZFdTZcrgPUWEJYMwg56kK+KdrAtea1liOFu2JYpeE9sWAgZBbFBqYjtjcr3JCQc92k
	rNSYQ7ssbwLClWq4GjMGhVavrPPOcQ3IowILbXOeDDhgoCwxpA4CS56IN+5XIYiQCl6le5LWXmh
	VfTpztIMP8u30bQAWrFplpcLPn+EZp431nWdYcEkABj7XwhmR/WUw5iUKEB3Jt7+ACZMmCwNThd
	PQLoxhqNLwOnN+dXBJddli6t5wj4QEt+kxeHEgy7c9FRJ2V3SEwkv5CKCjWWDwUGXv3vQpG+hpL
	zv0We2cw7eS+3Z9aq5d2WdzPwfupTzYdeKM5udtpYQRbhc9LzZUQZ+t1p1T7ThDqx9xEUqESGt5
	BQYchZXjD217bb8eX3jOUB9aBkS7GfN3QirUyklA20MQBGI/JuyzyZqnMhlRPyXjObb2KsZ17ND
	THecaBTiId4amL+4r9sfv1CHG1H87+S7RZRfPr8Bg3tUMqyDn63dCq9BEsmBA8q9EQNCq0165K3
	R14+fjlavIBsJXlszqz/fqol2vPISTbU4KBzP8PlzzE4NOyzOasyn05aE20S+LYIQXuyau2JPe8
	/d/Ca6+ys/FwHB8QOOvRF8bRqnKlW26jaiSGbvVs8sLK26VsYG1svg==
X-Received: by 2002:a05:600c:348a:b0:4bb:5de1:e90f with SMTP id 5b1f17b1804b1-4bd936c96efmr47395385e9.31.1797428828297;
        Wed, 16 Dec 2026 05:47:08 -0800 (PST)
Received: from [127.0.1.1] ([2a10:d582:31e:0:a887:2811:1ec:97fa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm106553005e9.6.2026.12.16.05.47.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:47:08 -0800 (PST)
From: Jim MacArthur <jim.macarthur@linaro.org>
Date: Wed, 16 Dec 2026 13:46:54 +0000
Subject: [PATCH v2 1/5] hw/pci-bridge: Add pcie_add_dvsec_capability helper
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
Message-Id: <20261216-jmac-pcie-rme-extensions-v2-1-1e16da9033a4@linaro.org>
References: <20261216-jmac-pcie-rme-extensions-v2-0-1e16da9033a4@linaro.org>
In-Reply-To: <20261216-jmac-pcie-rme-extensions-v2-0-1e16da9033a4@linaro.org>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jonathan Cameron <jic23@kernel.org>, Junjie Cao <junjie.cao@linux.dev>, 
 Anisa Su <anisa.su@samsung.com>, linux-cxl@vger.kernel.org, 
 Jim MacArthur <jim.macarthur@linaro.org>
X-Mailer: b4 0.17-dev-6be7c

Helper for the Designated Vendor-Specific Extended Capability (DVSEC) as
defined in the PCI Express base specification 6.4, section 7.9.6. The
meaning of the capability is vendor-defined, and will be used by a later
patch to add the Arm RMEDA capability.

Signed-off-by: Jim MacArthur <jim.macarthur@linaro.org>
---
 hw/pci/pcie.c         | 19 +++++++++++++++++++
 include/hw/pci/pcie.h |  3 +++
 2 files changed, 22 insertions(+)

diff --git a/hw/pci/pcie.c b/hw/pci/pcie.c
index bd00305ecc..68b397d4bf 100644
--- a/hw/pci/pcie.c
+++ b/hw/pci/pcie.c
@@ -1175,6 +1175,25 @@ void pcie_add_capability(PCIDevice *dev,
     memset(dev->cmask + offset, 0xFF, size);
 }
 
+/*
+ * Add a DVSEC capability. As per pcie_add_capability, the caller must
+ * ensure (dvsec_length, size) does not overlap any other capability or extend
+ * past the extended configuration space.
+ */
+void pcie_add_dvsec_capability(PCIDevice *device, uint32_t offset,
+                               uint16_t dvsec_length, uint16_t dvsec_vendor_id,
+                               uint8_t dvsec_revision, uint16_t dvsec_id)
+{
+    pcie_add_capability(device, PCI_EXT_CAP_ID_DVSEC, 1, offset, dvsec_length);
+
+    assert((dvsec_length & ~0xfff) == 0);
+    assert((dvsec_revision & ~0xf) == 0);
+
+    pci_set_long(device->config + offset + PCIE_DVSEC_HEADER1_OFFSET,
+                 dvsec_length << 20 | dvsec_revision << 16 | dvsec_vendor_id);
+    pci_set_word(device->config + offset + PCIE_DVSEC_ID_OFFSET, dvsec_id);
+}
+
 /*
  * Sync the PCIe Link Status negotiated speed and width of a bridge with the
  * downstream device.  If downstream device is not present, re-write with the
diff --git a/include/hw/pci/pcie.h b/include/hw/pci/pcie.h
index ec25e7a7de..e19aa6973d 100644
--- a/include/hw/pci/pcie.h
+++ b/include/hw/pci/pcie.h
@@ -133,6 +133,9 @@ uint16_t pcie_find_capability(PCIDevice *dev, uint16_t cap_id);
 void pcie_add_capability(PCIDevice *dev,
                          uint16_t cap_id, uint8_t cap_ver,
                          uint16_t offset, uint16_t size);
+void pcie_add_dvsec_capability(PCIDevice *device, uint32_t offset,
+                               uint16_t dvsec_length, uint16_t dvsec_vendor_id,
+                               uint8_t dvsec_version, uint16_t dvsec_id);
 bool pcie_insert_capability(PCIDevice *dev, uint16_t cap_id, uint8_t cap_ver,
                             uint16_t offset, uint16_t size);
 void pcie_sync_bridge_lnk(PCIDevice *dev);

-- 
2.43.0

