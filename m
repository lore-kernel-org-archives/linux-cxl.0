Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174457;
	b=tFD9uGO2yskY/TpjMiV5h71DOUw/WP84GVo+8z6hSEMMfoDsBkqiy6XHvYNXeWlegy6n
	 hKVkee+PuEsysoKzHmwbVK4LcoPw3UkqFDjxddwewkYQorzeoEmyvwlBno2Tn0l8DS9GL
	 Xn698LEez/GGpzorV2MdxEnXwM4dF87GDZrHj9kxtfrqJNoP0VaP/tYoc1JgCD87n7tGL
	 iUsUdZ7nrQTDs/m2H22WsXky6Lfn61dc0Ru9N/EE8LqrfkKkhMcoCQcwsoJcL0kMdX2Cy
	 nKq1ntmRDMIzWTpmfRq/RtvyQIctxD/Dr3m0KzNSl+oqD6XHpsCttlGB9RapJL5YdUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=04sgD5YdXBRGg8VtqzFrpU3Py794m6dVAjRErkkPKwk=;
	b=XxcP6XV2eDg2cPoSFpCnSr75D4XIcVmKP74y+fI85utsyJgy2+10Ke0NpfH2+E94Pvnq
	 zYwzKoSvbAOfj9MmLwdR1eYYjyTwCgV7zgLu1nwYqzjlYTBQ4X8KXA/8YiNkzsoZ2KZF1
	 9VQqCtko/Fy5V1gUcvqZaI/hji+cQ5RuNEqwQ/Yxm8h6QlAEdpN4ZzA1yL+xjTwURmMr3
	 XMZK1xfPmHfSUSPTtGwmcd3+jvxyvNBPBeIPuQPDPd4JH1lVihbqcLCW0OMDCwtZWxmh6
	 o9uJJBd8EjsncSErjNebuVasijx3Emxd7XXBS0r6m8S8xWbGObcQO6AFjqMmLHhcsag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uipfXhjB;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31027606A33C
	for <linux-cxl@vger.kernel.org>; Sun, 13 Dec 2026 15:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31027606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uipfXhjB
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3869f03af6aso2776951eec.1
        for <linux-cxl@vger.kernel.org>; Sun, 13 Dec 2026 07:07:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797174456; x=1797779256; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=04sgD5YdXBRGg8VtqzFrpU3Py794m6dVAjRErkkPKwk=;
        b=uipfXhjBniurDYnSbDEs44UJWXPBEPzeOyVJl7wMQvP1q4PXAi7UT4o9iRpxeUmsqg
         M2U+E+tbIDdQH9QiogUZ+qtrEfLA4Qnrn89WdETYCNanwXcNlrjX3YUljFYhz0EsQHHK
         KMy0wLfbq2zcGze2epM5w305RO2QAichTUT9DN0Dv92mJRHt6UmsGOMFhb0Nd1bZ5Ufk
         X+btBRUnvgxZF8Sya1Hg5EN6ik/WzeDc5ayF8rA4cLyfZavbc3rfIooWing/JDex7ZjH
         Hoh9nWPJ/8c72bG+fVb0ByvHWgaUHItyXbGdAeTy9ogecQLTPwKTD4aCwhpj3ZFmrXMF
         Nojg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174456; x=1797779256;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=04sgD5YdXBRGg8VtqzFrpU3Py794m6dVAjRErkkPKwk=;
        b=Dg782Xm/ZARhgfQMAtNdLEuFpO675GxmvUxTjQPNlpSZU3i26pz00TuaptdErydvd4
         ZxfA+HZSNdBCV5hv8XV/T50TM86gKO2XTLUg8wdPs02DzeLoIt/rerM0eyeocrGtbF4a
         w8HRSHS2MD30KIndrU5095IPqePEQJV+GUyWdhQDu/sP9OgTFHyyuoCcSifRK92lSw3B
         bJrZ/FP+JfUlTHoMng0YoJe31LD8D+tjo/oiOKAP3dUx4TGcMO5iQm9ieh7UTuXS/6k2
         Zf1AbAGP35YxksJzuvHJHikq1Fknp5/q5MozcygFX+aWcc1/UzU7uVhgYj8+H3j2IREY
         fDSw==
X-Gm-Message-State: APuU4Z8uxp01jCr7FIsIB+CEH4bXXTUYlbONSDLmQ71qBa97mshzRTkF
	I0UERRb3TE+KJH9HNqc+4OLBGP6BKlNB7LEv4exx5ZngzB9OMcDxA0vqkx5w5g==
X-Gm-Gg: AZFdTZdeZ5IcnjMIk1YjMSLPLA6684WdMoxLt3m1JuIWB/Uqi06o/sjASe6M/w2z8CY
	LU6/8aiwqMhsKB/Nnao0JW7D05X2DtO8KRRyCn+aAPHJ3N9n2z2a2lVsS6xSf063pW6JdJPheza
	fT/OpPWJ9xo/eH4cgv63B+GCaiU2rI+WsmjNtWdLeCLtYk9lOrSDRcE7f/DJqSuBOlHvPdDCqMA
	8udb/Y5yimfpySqINvlwdNJrejGz7F0NA8z3TveMnJN7E9xoe1K/TXM2gSn3DyZenSyVJVrIVx4
	JXEmvqlY6pB/S/egywGaZVbVclc4MlLCtdX74ya2IAPmIAzLdS+Ob6Ec+yW8eWXk/yy8lNYiQTK
	NTBbaPkuAGnZAE2PrMADbRD+XGLr+fZgLrbmAyeM+R+rsWjM+4ksCA4XCfOh02wE5h1QcbbdiZ3
	zywHt7/+ApO+OeTuEC6Pb5fqA0E9x0hSEiBFMskqPauO+w9gah4FyHla2uouthfllcPBu24jRIp
	x8c7sgKks55Gw7pe9Xz8QdpcZgTun2x749N9uAxMgelvZWRjY6zxTaSMnvAMoW5Ftn445olpY3J
	X8I7Bid2OcWcaAfeSSpn9CWecefMrsiynMrM80jQW8TxnPX7q+m2C/A=
X-Received: by 2002:a05:7300:26a0:b0:386:a10b:f709 with SMTP id 5a478bee46e88-389f492b499mr4879314eec.21.1797174456180;
        Sun, 13 Dec 2026 07:07:36 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7702c4asm18536129eec.22.2026.12.13.07.07.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:07:35 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: nvdimm@lists.linux.dev
Cc: linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Pavithra Prakash <pavrampu@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-mm@kvack.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [PATCH 2/3] dax/bus: fix device name leak in __devm_create_dev_dax() error paths
Date: Sun, 13 Dec 2026 20:37:16 +0530
Message-Id: <e1980fb12d61ed42c35d427384240da068e20f7c.1797170921.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797170921.git.ritesh.list@gmail.com>
References: <cover.1797170921.git.ritesh.list@gmail.com>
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

__devm_create_dev_dax() calls device_initialize() and dev_set_name()
before it allocates the initial range, the pgmap copy and the dax_device.
When one of those three steps fails, the err_range, err_pgmap and
err_alloc_dax exits free the dev_dax with kfree(). The name that
dev_set_name() allocated belongs to the embedded kobject and is only
freed when the last reference is dropped with put_device(), so it is
leaked.

While at it, let's improve the error handling and route every failure to
err_put, after the device_initialize() is called.

Fixes: c2f3011ee697 ("device-dax: add an allocation interface for device-dax instances")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 drivers/dax/bus.c | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/drivers/dax/bus.c b/drivers/dax/bus.c
index 83442430dc01..7c750665ae74 100644
--- a/drivers/dax/bus.c
+++ b/drivers/dax/bus.c
@@ -1486,11 +1486,12 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 
 	dev = &dev_dax->dev;
 	device_initialize(dev);
+	dev->type = &dev_dax_type;
 	dev_set_name(dev, "dax%d.%d", dax_region->id, dev_dax->id);
 
 	rc = alloc_dev_dax_range(dev_dax, dax_region->res.start, data->size);
 	if (rc)
-		goto err_range;
+		goto err_put;
 
 	if (data->pgmap) {
 		dev_WARN_ONCE(parent, !is_static(dax_region),
@@ -1500,7 +1501,7 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 				sizeof(struct dev_pagemap), GFP_KERNEL);
 		if (!dev_dax->pgmap) {
 			rc = -ENOMEM;
-			goto err_pgmap;
+			goto err_put;
 		}
 	}
 
@@ -1511,7 +1512,7 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 	dax_dev = alloc_dax(dev_dax, NULL);
 	if (IS_ERR(dax_dev)) {
 		rc = PTR_ERR(dax_dev);
-		goto err_alloc_dax;
+		goto err_put;
 	}
 	set_dax_synchronous(dax_dev);
 	set_dax_nocache(dax_dev);
@@ -1531,14 +1532,11 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 	dev->devt = inode->i_rdev;
 	dev->bus = &dax_bus_type;
 	dev->parent = parent;
-	dev->type = &dev_dax_type;
 
 	rc = device_add(dev);
 	if (rc) {
 		kill_dev_dax(dev_dax);
-		free_dev_dax_ranges(dev_dax);
-		put_device(dev);
-		return ERR_PTR(rc);
+		goto err_put;
 	}
 
 	rc = devm_add_action_or_reset(dax_region->dev, unregister_dev_dax, dev);
@@ -1554,12 +1552,11 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 
 	return dev_dax;
 
-err_alloc_dax:
-	kfree(dev_dax->pgmap);
-err_pgmap:
+err_put:
+	/* dev_dax_release() frees the name, the id, the pgmap and dev_dax */
 	free_dev_dax_ranges(dev_dax);
-err_range:
-	free_dev_dax_id(dev_dax);
+	put_device(dev);
+	return ERR_PTR(rc);
 err_id:
 	kfree(dev_dax);
 
-- 
2.39.5

