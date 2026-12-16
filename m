Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385180;
	b=SCCvGOP7mv312Bdxom3iNum4dbYdACM3TpViUchusSPsyIihKT7wKDWfAMhshJXcaJPD
	 DOq0Edm18WWD9Gjy2thA6oS4pX+MjrQ8or2hLV+dNZrbRGE370i8VY6FHoRQaL8SUmobt
	 DS1+haSNkPsrfeg9b/9yALJTgII73jub+rpBz2g8Q7k3CVgXu9zaB8ckfl3ycfsXzCR6V
	 l9+g8Z9QnSRVxZqvUGZmNATvDL4RubtUoS8qFtoIN6g5Qj6h7MswTF0Gc5KKC9yQL7FhA
	 ONMquI1nyUTGm3oZ6Esi1mHM7H7AjsG7JyvG2ssqo8JtDL/z6DZf2Fbgew2OAvArcBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KIqPhc1SjwbrH52CMjWtOGEYeycC5mBGkQiHOGKkp3Q=;
	b=t9azo7Fagf7M8g0dLDYad2xZqcUTDQe2zKoBy22DfTidkxvpjsRRQGSEGc6G8UL+Iq4b
	 x+ATGOQAUMDXgr7NyWNZqbE0Gqua46kP/0FglXxTy1CD+L+cDseIisIM2VPLXTmG1AqqO
	 ghLWSAtSBw01+YhYPztYuyTHhy52ZfOIuaz+/on8rOAM7nH5Q4HcqxbxvYGRcY81Siozu
	 R0DjDYJn77kNWqZoK8h0wmXS/Y3KmHHKEAmmHShj1VQfNBcuTXMzoFHSbcvJUOFkq8HuH
	 ED3LFYC88y6Uz9T6YDIppSvOfykYP0lSF09GhqDpr7fCJZ6H/f47jKti9tQ/cDp01fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dwE6vw4r;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A66606A31D
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 01:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4A66606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dwE6vw4r
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38699cf08dfso2199517eec.1
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 17:39:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797385179; x=1797989979; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KIqPhc1SjwbrH52CMjWtOGEYeycC5mBGkQiHOGKkp3Q=;
        b=dwE6vw4rxeO5yA1LoWP3rKG4Slt9GrPugt/rPZrTvZuHPj5Stx6cJv30S72VV004h0
         5m1kByBghWpMm7YwdG72JvdLc/LgHXanN/I86OOmGRsae4YVwdmbBvYqwtQnWF5hEhim
         hmLa5NCQkS+8keDsAK81PLNWCU9EX2rWscxuMdIHjofY/6k/3KZZ9F9IZrhYM2RMyUQA
         bqNgXWUy24z0UwPz2hJ/heHrsfjco6nWsKS2BlJZ5jiugbolnEps4wktj1gqr6l8goLQ
         aPSioe9W2eyVulpy6Zuwe5ydwt9mzDhwMy6u97lBRqxWuKGzYZGChRbt+A6Sr/JtYLPo
         DMcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385179; x=1797989979;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KIqPhc1SjwbrH52CMjWtOGEYeycC5mBGkQiHOGKkp3Q=;
        b=HizUo0zBeR6SwXHymztek5qSQTUtWWELY/hEvokwlKf66hHvyGlHCdoGY818SqfoSo
         mAnASzb3v8gNR4iob74ch4flxcfqWyTYQ8RmuuNXAQL464AfvX2gUyX4tMPl5EzC/pEJ
         UnY2pUiBBPVxgaIb61DqfSu2ReVATZwLns7dRe+YYHxjQsDCcCTKesl223WGnXV7nR7V
         Vp8/G3Fqin8GD66Xktu71qOoXOa8JGfh7ds3Aa5PTomqORQ6q6a1iY/SDi8XJG+EgDbY
         Nc5gVb99pmQJpAkta6beVenHnDnjnUhhsSK/p8lzwe0n9FdozMVeB1ZQRhMnZdNxTbiW
         +Kqw==
X-Gm-Message-State: AB4q+uEaOk6OYuvsWFl9+p/uTAIdZoSPjOJrd9o+CkPx8ANnOerdtfu5
	Jt/vL065QjVqnoRyXVfHEfxTuR1uB1zugN9txkBne4o1K3C1Jpk+klryHIuhUSRJ
X-Gm-Gg: AZFdTZcq3oYyAF+drabQ4y47YW7x0dkB5xgXMuiONAEAgsgZXHXuau3L8mtbrczn+f7
	nwh/Hgk8p7t69yTJ58/uLQDphT2dZLp6y5odl/imRwI1JUfoLeQzFf40DOM/eGpYb248pIwu8lI
	nCFLoqzkWRshfR/Oz/PKKXjKFeG5ytvGE6BgfU8z9W2sJ1yFH4i+9BZOnxfM/uaRp6u8EoOn5Dl
	oykgNpt5udy76jIGawidMc/2ra92tUb5udDctbP7IBdDEPH/rRx0r9hd2I6qTIWbHh5EN/AXHfl
	fVFE+T1BlBZKhYua1sVpXCcHQIn4SmjHnTErVt725FVHDIdBogQT7jWYRvzpknDciDJXz41RjNv
	HKpj4HjNaOm5SzlAgF688iC4wpvQC4f1jgdTDrmoXtbqoKaWUJtvYMgGWEm4DMak7HWJiXuNSSw
	QmRbWIz9divND59g/rIepzYb+VpzvQVR+97v/58IWb4iGuW/ZfveKt5ZCVYdcCXnp9yqDfwnY7c
	bquPJTCUsY5WIImK6Q6MHivmuKWL3pNZWcMtHwtksATeEN5bcIHwII9zHS86p92HjIltVYL9ACk
	5f9dSwzxoJUk62veCUY0Fcw0kPM6eD1sjrQkG9gYFbtUVzgGVS5S5+ffMYMUrxHzOn5BdnryEz9
	7Pik7Iv7hIQM3Cxl0O/LSB06KmjGSzQ==
X-Received: by 2002:a05:7300:fe04:b0:386:3e56:d039 with SMTP id 5a478bee46e88-38a57603bb9mr771666eec.9.1797385178487;
        Tue, 15 Dec 2026 17:39:38 -0800 (PST)
Received: from cxlqual.. ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1da8sm7978385eec.2.2026.12.15.17.39.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:39:38 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
To: linux-cxl@vger.kernel.org
Cc: Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Li Ming <ming.li@zohomail.com>,
	Gregory Price <gourry@gourry.net>,
	Richard Cheng <icheng@nvidia.com>,
	Ben Cheatham <benjamin.cheatham@amd.com>,
	John Groves <John@Groves.net>,
	Ira Weiny <iweiny@kernel.org>,
	Anisa Su <anisa.su@samsung.com>,
	Wonjae Lee <wj28.lee@samsung.com>,
	Junhee Park <jh9934.park@samsung.com>,
	Heesoo Kim <habil.kim@samsung.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Fan Ni <nifan.cxl@gmail.com>
Subject: [PATCH v2 01/20] cxl/core: Return endpoint decoder information from region search
Date: Wed, 16 Dec 2026 10:36:19 +0900
Message-ID: <20261216014157.17959-2-anisa.su887@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216014157.17959-1-anisa.su887@gmail.com>
References: <20261216014157.17959-1-anisa.su887@gmail.com>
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

From: Ira Weiny <iweiny@kernel.org>

cxl_dpa_to_region() finds the region from a <DPA, device> tuple.
The search involves finding the device endpoint decoder as well.

Dynamic capacity extent processing uses the endpoint decoder HPA
information to calculate the HPA offset. In addition, well behaved
extents should be contained within an endpoint decoder.

Return the endpoint decoder so that DC extent processing can use it.

Signed-off-by: Ira Weiny <iweiny@kernel.org>
Co-developed-by: Anisa Su <anisa.su@samsung.com>
Signed-off-by: Anisa Su <anisa.su@samsung.com>
Tested-by: Wonjae Lee <wj28.lee@samsung.com>
Tested-by: Junhee Park <jh9934.park@samsung.com>
Tested-by: Heesoo Kim <habil.kim@samsung.com>
Reviewed-by: Jonathan Cameron <jic23@kernel.org>
Reviewed-by: Fan Ni <nifan.cxl@gmail.com>
Reviewed-by: Dave Jiang <dave.jiang@intel.com>
Reviewed-by: Li Ming <ming.li@zohomail.com>
Reviewed-by: Alison Schofield <alison.schofield@intel.com>
---
 drivers/cxl/core/core.h   |  8 ++++++--
 drivers/cxl/core/mbox.c   |  2 +-
 drivers/cxl/core/memdev.c |  4 ++--
 drivers/cxl/core/region.c | 12 +++++++++++-
 4 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/drivers/cxl/core/core.h b/drivers/cxl/core/core.h
index 79918fde1575..8a81be004d00 100644
--- a/drivers/cxl/core/core.h
+++ b/drivers/cxl/core/core.h
@@ -47,7 +47,8 @@ int cxl_decoder_detach(struct cxl_region *cxlr,
 int cxl_region_init(void);
 void cxl_region_exit(void);
 int cxl_get_poison_by_endpoint(struct cxl_port *port);
-struct cxl_region *cxl_dpa_to_region(const struct cxl_memdev *cxlmd, u64 dpa);
+struct cxl_region *cxl_dpa_to_region(const struct cxl_memdev *cxlmd, u64 dpa,
+				     struct cxl_endpoint_decoder **cxled);
 u64 cxl_dpa_to_hpa(struct cxl_region *cxlr, const struct cxl_memdev *cxlmd,
 		   u64 dpa);
 int devm_cxl_add_dax_region(struct cxl_region *cxlr);
@@ -61,8 +62,11 @@ static inline u64 cxl_dpa_to_hpa(struct cxl_region *cxlr,
 	return ULLONG_MAX;
 }
 static inline
-struct cxl_region *cxl_dpa_to_region(const struct cxl_memdev *cxlmd, u64 dpa)
+struct cxl_region *cxl_dpa_to_region(const struct cxl_memdev *cxlmd, u64 dpa,
+				     struct cxl_endpoint_decoder **cxled)
 {
+	if (cxled)
+		*cxled = NULL;
 	return NULL;
 }
 static inline int cxl_get_poison_by_endpoint(struct cxl_port *port)
diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
index 39485b6bcb97..13a68f5cef69 100644
--- a/drivers/cxl/core/mbox.c
+++ b/drivers/cxl/core/mbox.c
@@ -966,7 +966,7 @@ void cxl_event_trace_record(struct cxl_memdev *cxlmd,
 		guard(rwsem_read)(&cxl_rwsem.dpa);
 
 		dpa = le64_to_cpu(evt->media_hdr.phys_addr) & CXL_DPA_MASK;
-		cxlr = cxl_dpa_to_region(cxlmd, dpa);
+		cxlr = cxl_dpa_to_region(cxlmd, dpa, NULL);
 		if (cxlr) {
 			u64 cache_size = cxlr->params.cache_size;
 
diff --git a/drivers/cxl/core/memdev.c b/drivers/cxl/core/memdev.c
index 787988e92965..81f1e0441787 100644
--- a/drivers/cxl/core/memdev.c
+++ b/drivers/cxl/core/memdev.c
@@ -309,7 +309,7 @@ int cxl_inject_poison_locked(struct cxl_memdev *cxlmd, u64 dpa)
 	if (rc)
 		return rc;
 
-	cxlr = cxl_dpa_to_region(cxlmd, dpa);
+	cxlr = cxl_dpa_to_region(cxlmd, dpa, NULL);
 	if (cxlr)
 		dev_warn_once(cxl_mbox->host,
 			      "poison inject dpa:%#llx region: %s\n", dpa,
@@ -378,7 +378,7 @@ int cxl_clear_poison_locked(struct cxl_memdev *cxlmd, u64 dpa)
 	if (rc)
 		return rc;
 
-	cxlr = cxl_dpa_to_region(cxlmd, dpa);
+	cxlr = cxl_dpa_to_region(cxlmd, dpa, NULL);
 	if (cxlr)
 		dev_warn_once(cxl_mbox->host,
 			      "poison clear dpa:%#llx region: %s\n", dpa,
diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
index f8c88113de35..58ed0735fcc2 100644
--- a/drivers/cxl/core/region.c
+++ b/drivers/cxl/core/region.c
@@ -3050,6 +3050,7 @@ int cxl_get_poison_by_endpoint(struct cxl_port *port)
 struct cxl_dpa_to_region_context {
 	struct cxl_region *cxlr;
 	u64 dpa;
+	struct cxl_endpoint_decoder *cxled;
 };
 
 static int __cxl_dpa_to_region(struct device *dev, void *arg)
@@ -3083,15 +3084,21 @@ static int __cxl_dpa_to_region(struct device *dev, void *arg)
 			dev_name(dev));
 
 	ctx->cxlr = cxlr;
+	ctx->cxled = cxled;
 
 	return 1;
 }
 
-struct cxl_region *cxl_dpa_to_region(const struct cxl_memdev *cxlmd, u64 dpa)
+/* @cxled receives the decoder mapping @dpa, if any, even with no region. */
+struct cxl_region *cxl_dpa_to_region(const struct cxl_memdev *cxlmd, u64 dpa,
+				     struct cxl_endpoint_decoder **cxled)
 {
 	struct cxl_dpa_to_region_context ctx;
 	struct cxl_port *port = cxlmd->endpoint;
 
+	if (cxled)
+		*cxled = NULL;
+
 	if (!cxlmd->dev.driver)
 		return NULL;
 
@@ -3101,6 +3108,9 @@ struct cxl_region *cxl_dpa_to_region(const struct cxl_memdev *cxlmd, u64 dpa)
 	if (cxl_num_decoders_committed(port))
 		device_for_each_child(&port->dev, &ctx, __cxl_dpa_to_region);
 
+	if (cxled)
+		*cxled = ctx.cxled;
+
 	return ctx.cxlr;
 }
 
-- 
2.43.0

