Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428832;
	b=QwTFMqQ2YnHa8iVSRhnjyy31WNsQlFPItMEcUBKSwpf+gZhTDb1pVyTFNSzT0m3nYOsE
	 1Y/5xeVsEZk98v8xtYDJz6N058+Gx9UiDaGZrdmXwncqXtK4CcDHCKTa8+Ze3QJVQa6tT
	 Yz2QH7Yk6dQ87+/DUxW/jXhqII/0GATrN0Kn39ma3RdDS86azq0yL04U3BjKNg1zh2TSx
	 Th4JxVZz86JAqBSL1M8bCR+UoDJSRo8x94XVTHfpzsLjIPzCR4lA0sx7IJ5CsGYijXChC
	 gRxrTVaEIDvR8/xXS5ZP8ttRvD0PFs6hCxIoXHwlqNt8azzKhSFXWscq/7n6PjEZYvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=grJCQ0pH4OyuchK++XesAGvlyUc+ueFKmC/NYOh/KVw=;
	b=i23tW6WCd2qmXO7n1vOn/7Oqva3Jt3aJjKSY+kApzicCHNW/K4lvfNNfV1qmtygE4d+9
	 2lJTTpdTV/T/6/eDDj4U5mvD5nHCynVCLYeARGKAeYfvqNcnPGx04CCZpgvoZfkRedIhh
	 PZ64xcKoLTixFWoFBzUiof1/k24TIWCxSsG/l79HKgS4aflN0yHoWodYZk9lnkHoW/Qn8
	 GKbMzsnhBf37qxUI1Itz+EJyneLiJHThsRSjzXqHLGtD112yF1IkQ/iVWbF+jxMCXTuLd
	 Hde6oHYozfVcgMcYnZIu4U3JArEu2PVZcem6pJAdKM1vQv/ai/L6+NHKoeLtz3qFeSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jEDTfsbE;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C10606A337
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 13:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5C10606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jEDTfsbE
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so16735185e9.3
        for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 05:47:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797428830; x=1798033630; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=grJCQ0pH4OyuchK++XesAGvlyUc+ueFKmC/NYOh/KVw=;
        b=jEDTfsbEiGpL9mqV2J1NIHzbx/l1RWCNpWkk2FsczRdt085To7V+5zgpgHXj4NxiM8
         T7CICwJKfQ1kMqW+opLU+rnKYss4b/8FIKS/NpQ92RNSr/GjzXl2GhMtAqTVR2WJsP8k
         z+5zKdNcZ5bJawlF9Gwk1YEkBuX3QhSpPAVIGfBY/uZk0q9rgpXz4hFlPDqjbP9Tv/sk
         shwD/DYCcNs/FC+kiopOyquzfX337TBcyMpmX5CmhjuVn/iB0OrbGhuLjZP65JhIGq71
         /8TQyBntvOmQafVW/pXj8q456G8ZCUsc8S5iPH//P1IhH8j31+XUxFZCRh+O8xzhdnPR
         Ho1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428830; x=1798033630;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=grJCQ0pH4OyuchK++XesAGvlyUc+ueFKmC/NYOh/KVw=;
        b=RgXJmcz53NERkDWL5UVUdOuFyPIxE+4lWQRU+979kvMTt2J53g8acljqATf97msuMT
         8tsDhYiVAJpY4lJPN4Fg97zRkjwWZ8dkZYg/KlTdtpzoOI7VWrdGryffSbnZfCToBKe4
         Fz80L+8jvtrhqdQH3mU/OhyCGZjJuCOkRfkPBM04bDPz4hOd9h7YqzHClWDX7DFSYIui
         ipZ2jRzrHzRY3HOl/KHuOkkeNvWvOZYYWRde3wxtqY2mFOTFCeeU3W7lLKSBazbMMW88
         GUbhdCgRrNrAeagWW0DoU2jFSU/CD/nAf3/rpURyZGx6JRGKMSSOAdYRl1ab9088sbvB
         kBkw==
X-Forwarded-Encrypted: i=1; AL+hErE9SQpV6Yf0spMxUrTc5v64LF90ihyjBQLDEODbBz2etV/mfcnonZ1oDwayoxfX8McZF+Gwd7Pw9WM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRyrSYnBeBz+JnZGH2PR9bJvlyVPA+rpKfzqP9nkI2CwAm4j1A
	0bfAK2FmTA5lAxJMhj/u60xr58EMNOKr5Nm044ZPNL5nHl4ZCl+WVkoDkrwD7ilrFOw=
X-Gm-Gg: AZFdTZfuidPT46X3XF16G3HgtkXx1k+X+M3BlybjuIpOL088rADg1fyj2jDxiKeK8jj
	/Risj8gk99bm5E5+bVrFhQKuLRhOErQow2U+VevliRrS8JJpcPcLZmketalrcRO9JV6Fa9CuZF0
	LV6jO5dhkHQf84H57Q36RVbQFQdG2f1n1eUCFxj+nxKMXtfPmKRzHJcc7Wq4slEIG9R0tjaV+IZ
	FRJKuwJOrTknsWPIIMH6g1fyJ7Yo7FADd8P1X4lBFdnEWQdrxh6N2Y4mg1rLTR3qenSyNM5pRU/
	JF6jNpoZZjm75hElYaU1jZ46UBMLGmiWIV5XNIpHXRlDeVcwaPvyAh4gz0Kd+7oDK9IB5fMfcYI
	aFlcTYiMnV04962+JFq2c8KT0Rc9b/GBmEMDvo0FO4OLwe/9hkYM3IDdAsRnfqye70Z36n6kgVm
	oiv/zPzzaYfvlBQHtZfj4tL3rc+enObr8XQO/e784VS6JK0sdTWkpBBTs3vma99QG/2ogiovsNH
	DQzVF4adlZR2hGc9W4WYnw8Ol8RhJtmtt48Tmr0dhHQiy/RKnVeWGC1TUj5xIsu+MtLEQCYZZCr
	ulC7qJVX7QPGBKI/gvvTabYTcTrptC3DqN8fXAriOXO2xdkG36/dNg==
X-Received: by 2002:a05:600c:19c6:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bd936b8a43mr47221435e9.17.1797428830157;
        Wed, 16 Dec 2026 05:47:10 -0800 (PST)
Received: from [127.0.1.1] ([2a10:d582:31e:0:a887:2811:1ec:97fa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm106553005e9.6.2026.12.16.05.47.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:47:09 -0800 (PST)
From: Jim MacArthur <jim.macarthur@linaro.org>
Date: Wed, 16 Dec 2026 13:46:56 +0000
Subject: [PATCH v2 3/5] hw/cxl: Use pcie_add_dvsec_capability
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
Message-Id: <20261216-jmac-pcie-rme-extensions-v2-3-1e16da9033a4@linaro.org>
References: <20261216-jmac-pcie-rme-extensions-v2-0-1e16da9033a4@linaro.org>
In-Reply-To: <20261216-jmac-pcie-rme-extensions-v2-0-1e16da9033a4@linaro.org>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jonathan Cameron <jic23@kernel.org>, Junjie Cao <junjie.cao@linux.dev>, 
 Anisa Su <anisa.su@samsung.com>, linux-cxl@vger.kernel.org, 
 Jim MacArthur <jim.macarthur@linaro.org>
X-Mailer: b4 0.17-dev-6be7c

Since we added pcie_add_dvsec_capability, use it to simplify
cxl_component_create_dvsec.

Signed-off-by: Jim MacArthur <jim.macarthur@linaro.org>
---
 hw/cxl/cxl-component-utils.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/hw/cxl/cxl-component-utils.c b/hw/cxl/cxl-component-utils.c
index a624357978..a3da5d3191 100644
--- a/hw/cxl/cxl-component-utils.c
+++ b/hw/cxl/cxl-component-utils.c
@@ -492,10 +492,7 @@ void cxl_component_create_dvsec(CXLComponentState *cxl,
     assert((rev & ~0xf) == 0);
 
     /* Create the DVSEC in the MCFG space */
-    pcie_add_capability(pdev, PCI_EXT_CAP_ID_DVSEC, 1, offset, length);
-    pci_set_long(pdev->config + offset + PCIE_DVSEC_HEADER1_OFFSET,
-                 (length << 20) | (rev << 16) | CXL_VENDOR_ID);
-    pci_set_word(pdev->config + offset + PCIE_DVSEC_ID_OFFSET, type);
+    pcie_add_dvsec_capability(pdev, offset, length, CXL_VENDOR_ID, rev, type);
     memcpy(pdev->config + offset + sizeof(DVSECHeader),
            body + sizeof(DVSECHeader),
            length - sizeof(DVSECHeader));

-- 
2.43.0

