Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428833;
	b=K5wOUcUkXnxRh4w5qu3UwYlqSZNBH75v8NlzMAldobr3XonVkcVTpJ1GX+A5VGzyrPd0
	 s8GJL/flf6fpopUrLOzCBY0A4IN5xbs3Z0RH7A9UpC5breR4JdQWX6MwVBGLxdbfMwtKS
	 bH4mcI+/iqJyD85mLr4XQNz9EUHvilpcpVLnI1FRlxqpua9JYvVljyJ8UEDphpwtnzVhO
	 t0Vy2cBOTnEzJ6K0UoyHJeI4VfmO8DJ7Qp5kSZBP5/lszp0RGkq2ac2ZD1GUAZg3FEx8q
	 B0nf57Ww6AMwKGxu1u8flxB/n0QujeaNxw9rs5dYGSKf3xEOOfr6XCU9GoS7ZWtwIOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=oWwg7YGnDFST/y0cES1Maihfz1J9JqZifoXZBQVUclM=;
	b=XAsk5eNNCBRZeoPaIWI8ap0SZr/dtHOPgfNbtZaT+zQxPlLePGq9hd3niVGLX7z4B3rW
	 hlfIxgTKUPLB4uWW9XARoNyWG4QyI15TlOo5At+Xc05yrWg9HB6nz6D0N6ZjnOsXJbsS5
	 9nUfJFKIAvQRIO0VlpObd3PwlOCiBQcNYm0VDvILeVHngkp/TTlVK4DICK5VMucVc3E5r
	 mlToOtrQ1PV9zyjMVxGl/hep/JvHvB5O3WD8eenjs+kx81VR4ohwemFAKoXN9RCYVksLo
	 PjpPNZV7SJAALxHw09+07StauAgbHe/E0aHwDM+/FDCRIOYs0KHEmcxu/MYhI8WGDdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PBBoAfy5;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BA77606A33D
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 13:47:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BA77606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PBBoAfy5
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so11800285e9.3
        for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 05:47:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797428831; x=1798033631; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oWwg7YGnDFST/y0cES1Maihfz1J9JqZifoXZBQVUclM=;
        b=PBBoAfy5VYFzuqpgS9bj6/SdA61SCtPtjrPm85eRxZMlJkAw6cs6fAnJaciawRN2h2
         W9aeU9SAFG/Wz0jLKDCE87RoG2u1x85/W+RxL5Dd0LsIj4cN4CxGFkJUaZYJ7FaPtAs1
         FvWUyd0kfTq1gXNc3C+c+vx8py7UMHu7Xy+lpIXe3v8pHwnAKJ9yrOESvt7fSqv7f2UW
         CLlB5razUiHuHkg52PXhFQagE9Vaa630UWSDKEmsoRlRJisV0dsBTUk7TpBe9D57pn/V
         0/M62msfCzZngmbOLEc/JKSB027ekO/cjyN0uvsywwEM/7saF+RgGfy7YBRxf1nvqn2U
         kTuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428831; x=1798033631;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oWwg7YGnDFST/y0cES1Maihfz1J9JqZifoXZBQVUclM=;
        b=kOHjFXNZCT3vdO9A+r+nUTEZsbGPgwGi8eCouTH+FkevM5TTsPQxCGMY248hu9BtHV
         4MOuC33Xg1+myqnC7q2csQSPe6WAGLVH5xLxAzBiwiMhfwDEbEdqCdGsaNbNaA25MwhU
         eYkRrh+div9JkBKwRsP9Jg8NysOkfrDeNQHUsOZBpIkS45kJePYwMj7ydTrvz33tFugQ
         gwzmKhRmlMoRCBGuSD8GA5mCDXPCW12jGcqZjTdwZIjs78Mls3FGJ0MQX5UP8jeDhMIz
         Q54ZCKsUvvpWu1+4f5mXgXCMpGNkY6NCdCC5o+MIdDPs5vrwSEWZ/x9tqqGLO7IrjaEu
         qkCw==
X-Forwarded-Encrypted: i=1; AL+hErHtFJxQKlqQXGNA+CQrdC/gYiIGoFR5B7yNU2gQQ9pSQ6rohzQG3HaXYECRU8PYwW8vqRhhUOKyNPQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmE5DMKOaxd6c3ZUmd5I7ay6gm6g56hoFRYZ+cw/kzUvQtFWDj
	UKq76bDJJfOwthg2V4eWrHobssctCt3hpSzF5ZDuYc78ofoojyiB21Wd5+b++P8Tp+0=
X-Gm-Gg: AZFdTZfHeszMNvkMFDSHIhSQIv56AWc0c3PiF+1klTUN3LVgqfR8UFruMATdvsUOXck
	0X8x4yS0LJU1Jdrk7/RKg8VLyFztAzba5EV/Uz7bOJ1tlcGD3GC4yecbKaXOHqjYKS0cpyCfbOt
	FeoSEv5xuod/sm82IINsG/fW+S9cOCkZQB41psm8bbCw7ImEx77PE9uafqAv9D625teNKZkd5qg
	ZRx+wGiWkks1NLMIzM9SO8Nm0++TCD+sovGIlYkj/L77jPm1/bWTmFpugeXmxwwPrfHt9VW2PMw
	3UOOm8Vpq3fSmY38+eK/nWSUrn56EpYdYZaZQjA6WP7AKrNGWzPCTll+SnS+lp/++AZW4aFwzSO
	91R0sbHOqWJ0psH2eo7BQw+xtSf/o0AcQ/DS+ath0Iml8f7xWFUrgsQTQYbrRm3bX0ZzDN9TxJg
	zHNDirzDju3He5ulRS6jkYziEmfFterzTpEPh/+EQ4eg4MNaqidJ9H24YDRnk1ZU4/ek7zRlr6B
	1Eh/4OesiOzfLd+LuFxE4qRAjabos3b7OrVhDLrT6knJPmLgDOb9DHsyiRV7ahU0iqw7ESSMtm8
	0B1V7260TDWjKqiVK29lqzxhghDBM63zLI8dGp1sVDFo32qVeHiZ4A==
X-Received: by 2002:a05:600c:524a:b0:4bd:828c:2304 with SMTP id 5b1f17b1804b1-4bd92c72b39mr53103855e9.1.1797428831528;
        Wed, 16 Dec 2026 05:47:11 -0800 (PST)
Received: from [127.0.1.1] ([2a10:d582:31e:0:a887:2811:1ec:97fa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm106553005e9.6.2026.12.16.05.47.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:47:11 -0800 (PST)
From: Jim MacArthur <jim.macarthur@linaro.org>
Date: Wed, 16 Dec 2026 13:46:58 +0000
Subject: [PATCH v2 5/5] hw/pci: Add some more comments in pcie.c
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
Message-Id: <20261216-jmac-pcie-rme-extensions-v2-5-1e16da9033a4@linaro.org>
References: <20261216-jmac-pcie-rme-extensions-v2-0-1e16da9033a4@linaro.org>
In-Reply-To: <20261216-jmac-pcie-rme-extensions-v2-0-1e16da9033a4@linaro.org>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jonathan Cameron <jic23@kernel.org>, Junjie Cao <junjie.cao@linux.dev>, 
 Anisa Su <anisa.su@samsung.com>, linux-cxl@vger.kernel.org, 
 Jim MacArthur <jim.macarthur@linaro.org>
X-Mailer: b4 0.17-dev-6be7c

I added these comments while working to try and make the distinction between
PCI and PCIe capability spaces more clear, and thought they might be useful.

Signed-off-by: Jim MacArthur <jim.macarthur@linaro.org>
---
 hw/pci/pcie.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/hw/pci/pcie.c b/hw/pci/pcie.c
index e7efa15788..83ac565139 100644
--- a/hw/pci/pcie.c
+++ b/hw/pci/pcie.c
@@ -1035,12 +1035,16 @@ bool pcie_cap_is_arifwd_enabled(const PCIDevice *dev)
  * uint16_t ext_cap_size
  */
 
-/* Passing a cap_id value > 0xffff will return 0 and put end of list in prev */
+/*
+ * Looks through the capability list and finds one matching the cap_id.
+ * Passing a cap_id value > 0xffff will return 0 and put end of list in prev
+ */
 static uint16_t pcie_find_capability_list(PCIDevice *dev, uint32_t cap_id,
                                           uint16_t *prev_p)
 {
     uint16_t prev = 0;
     uint16_t next;
+    /* Find the first extended capability header, after the PCI config space */
     uint32_t header = pci_get_long(dev->config + PCI_CONFIG_SPACE_SIZE);
 
     if (!header) {
@@ -1048,6 +1052,8 @@ static uint16_t pcie_find_capability_list(PCIDevice *dev, uint32_t cap_id,
         next = 0;
         goto out;
     }
+
+    /* Iterate through the PCIe config space, using the next cap offset */
     for (next = PCI_CONFIG_SPACE_SIZE; next;
          prev = next, next = PCI_EXT_CAP_NEXT(header)) {
 
@@ -1067,11 +1073,19 @@ out:
     return next;
 }
 
+/*
+ * As above, but ignoring the 'prev' parameter.
+ * Returns offset of that capability in the config space.
+ */
 uint16_t pcie_find_capability(PCIDevice *dev, uint16_t cap_id)
 {
     return pcie_find_capability_list(dev, cap_id, NULL);
 }
 
+/*
+ * Given a capability at position pos, set that's capability's
+ * next capability offset to 'next'.
+ */
 static void pcie_ext_cap_set_next(PCIDevice *dev, uint16_t pos, uint16_t next)
 {
     uint32_t header = pci_get_long(dev->config + pos);
@@ -1101,6 +1115,7 @@ static void pcie_ext_cap_set_next(PCIDevice *dev, uint16_t pos, uint16_t next)
 bool pcie_insert_capability(PCIDevice *dev, uint16_t cap_id, uint8_t cap_ver,
                             uint16_t offset, uint16_t size)
 {
+    /* Start at the PCI Extended configuration space */
     uint16_t pos = PCI_CONFIG_SPACE_SIZE, prev = 0;
     uint32_t header;
 

-- 
2.43.0

