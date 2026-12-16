Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385211;
	b=dc5aTuV75n9yvfVG3jU+XO46AZ5yC/1xuMTpMHhGkuGoIrRr8/ob5vBBFlgAxYUwpiLv
	 JcSgLss/o5E4xg1mhiKmgdRxhX1FYjfPRQl8N7QzqLUzXinw6MukxzvOJFftA8qF3tubp
	 c6wriAtWLRyWvqy64D5/w/K52y7cBEmeRXiRL7fTauo2RLZJt3bE2AdPAOSiALN93R80s
	 cl6TYxqzsUV7waF8AUXElbv5N1fad1lMlhVN2A2qMKVtAfGRi3r7/V9SA8BwEd569IuOo
	 SEx40F+oWmpmqzjWEVOq/ldouJi0ydExc11kHqhYgiHCcCrj9anOPeCsqrBLJjMNECA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rR+4nx6uXxxKXtKH16S4WBAvSvIrc8l0UA5phcBtyEE=;
	b=WWA1V2wH02nqcwDYr4JPliF0gvBr+wX6HX/aHjlp5CenSzlPSNh61NBRBMDa3gCRFAh5
	 hwT11kuZgKZiwdaBm2aVu0QDyOB4eu8ZXPWWWfRFhl1rl3Sy2HaoE9F/cQ/3mW+mM5mRf
	 kRW5Uz/OZ4NPDWrqd5lnvGhZK4uqu84+UfCDbBmkch/u3xIy+JYDdEq2Lq6h3WpTXk2QY
	 EqdzlrMjX7XhrqSuuMMfIMTNNnEYH27kUP6kc7w11XrOzWe11i5E18Ws98bwj4aAdpx34
	 L6rrMOP+VkY5mAp99ZJswsjDI+AoWS3WoxcotQHGrlSAxnlbh2vmlW6Ge3GI/C3arHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l3U55Rtk;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99084606A334
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 01:40:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99084606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l3U55Rtk
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a18d15c4cso2190260eec.1
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 17:40:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797385210; x=1797990010; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rR+4nx6uXxxKXtKH16S4WBAvSvIrc8l0UA5phcBtyEE=;
        b=l3U55RtkA7G5vCv4PWwCdbZCV3oK4cOPzUIR3KrEjBvEW2En6/3sNsLcyVnGcDFvc6
         sQZ2z4UkD4lHk2twPupwFNNHCGJp5tzhZYCZmMQUvF0l/cGJn9I1C41/sqKQV8rrPvfj
         4Zp+yqtvy9zj1fqQhha6JJvmV8ahP0Nd+kHnAw9BoySe/WYPTnkTkKHENnpFcm2gjajJ
         F0ZvY73kxR3glmerl1EyH6RtF6cICXeMqqN94rfVOZyOKnZtBhClh9J1pkQGESDZ+R1c
         Io8zaLPq//m29ci+nQp5yj+p2rDGJn8dOS7Fb0oPWglQdREN4TCrNQ4BHjldovpcHhlt
         dTJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385210; x=1797990010;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rR+4nx6uXxxKXtKH16S4WBAvSvIrc8l0UA5phcBtyEE=;
        b=rkc3RnnaGYVNijbH434T4vAa0AmfIw6UkRPaNsMHEQN4IJ1syp/AsnmnBtl9p2rQCF
         GuB5SPJX5CN1rDiKd8y2UrNmul2HLibo0tHn09XhCWEPd2bLnYMvfYFR0+/6KC4+0kbq
         Q0Aqmw/DpjfbHXPJPNiv1Mt1OlCg4TOftMHb+3fLzGYXJn5zjSKgJaLY+kc0VVhFI/M+
         ZayFxaJeLR4bIF8DBKzEtFiYht0EhTgycQL5Z3KjKwl8SVVCxcZLmbT4MMRgZ2459xqJ
         /5Qz4kZ/aiB1yMuOn8zjJI9tZ+skgzwyrXheZpLETjw2WI91/60T/5SM/IwSPvTXWge7
         GB0w==
X-Gm-Message-State: AB4q+uFtUPhYLkSsnyBqBjJuObA3pCIvcxf7kstNReKVbKNKg1j2HdKE
	l7qMiRqG2hxUveWht+dYJXFXU9n7Ph8PXTWRwUt9zsXckTQt4gWoOFRensJZQ5Y3
X-Gm-Gg: AZFdTZeXMgekdySoXcNEr7nD5xjNXr9G+u8IMwZnxqM2QgGDKSa6OkFuWwJs5RxAfIM
	DSj2AHmZiq5otfIIPk9HeQgk/8IovT43Slm+59VCdAyld1PykX9WCcnrEVzaHJPuZZl6TeSU+Ji
	2XfoDqvaPWnw4MEtdT7kABz0zZ72l3tvxi301vEDTiKcB7f/5TCIg0MIxMfHNlI/+MxcLNPgJW7
	NVcrhvUkFZIz5OV3Zi1BrhdpXYXo1YnCHtHrY+prhvxHhaZCCiktSYkqe9uI+8o8+MfOcx1DupJ
	fSwSzjdNNAdbY//t2sttnQhZt/4M8Uubd05Nhh/tDILWITyen3q3qlygC7viZ/kgVR7m4HMQg7/
	awYbTCKQ01HFiTPyGXMAPx4/plq5gKWItDeE+sl1sddV6ezyAsJRhoB96rjsak1swlg6NKjZOZZ
	C7Yji1ACpd/OUsFmq1eZbP5yrySG29D2nLQdaHxUQuDyMbYMy8cCnfS/x4H6XDaZ1NW27r0R1be
	gZxfYair3nJ+bNFLi5X99+N2zIMZPRohj2Wt4BQp2LPuWt2MNoDXt0Uo0YCEkNUW2wwtzGQmJLS
	LzdN1tmOsC2by0UtruaCHs+VODt+KfBjgQRYT5bXdqyxWE7wcWfSUOtNY8xtJqo65M32Aow6PNb
	n7TIo3mma
X-Received: by 2002:a05:7300:1913:b0:386:9ba8:2864 with SMTP id 5a478bee46e88-38a53bcb67cmr1819786eec.0.1797385209542;
        Tue, 15 Dec 2026 17:40:09 -0800 (PST)
Received: from cxlqual.. ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1da8sm7978385eec.2.2026.12.15.17.40.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:40:09 -0800 (PST)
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
	Heesoo Kim <habil.kim@samsung.com>
Subject: [PATCH v2 07/20] cxl/extent: Validate DC extents against their partition
Date: Wed, 16 Dec 2026 10:36:25 +0900
Message-ID: <20261216014157.17959-8-anisa.su887@gmail.com>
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

Extend cxl_validate_extent(), the per-extent check of the add pipeline,
with the rules that depend on the extent's DC partition.

An extent that fits its endpoint decoder lies in that decoder's
partition. Shareability is a property of the partition, taken from its
CDAT DSMAS entry.

An extent from a shareable partition must carry a non-null tag, since hosts
sharing the allocation key on that tag. A null tag there is a device
firmware bug; reject the extent.

A non-shareable extent must carry 0 in shared_extn_seq (CXL r4.0 Table
8-230); a non-zero value is rejected the same way. The dense 0..n-1
check for shareable groups needs the whole tag group in order, so it is
not done here.

Based on patches by John Groves.

Signed-off-by: Ira Weiny <iweiny@kernel.org>
Co-developed-by: John Groves <John@Groves.net>
Signed-off-by: John Groves <John@Groves.net>
Co-developed-by: Anisa Su <anisa.su@samsung.com>
Signed-off-by: Anisa Su <anisa.su@samsung.com>
Tested-by: Wonjae Lee <wj28.lee@samsung.com>
Tested-by: Junhee Park <jh9934.park@samsung.com>
Tested-by: Heesoo Kim <habil.kim@samsung.com>

---
Changes:
1. The partition comes from the endpoint decoder the extent resolved
   to, not from a second lookup over the device's partitions;
   cxl_extent_dc_partition() is gone (Alison Schofield).
---
 drivers/cxl/core/extent.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/cxl/core/extent.c b/drivers/cxl/core/extent.c
index ed638b94267e..33e34d0bc0a4 100644
--- a/drivers/cxl/core/extent.c
+++ b/drivers/cxl/core/extent.c
@@ -156,6 +156,7 @@ static int cxl_validate_extent(struct cxl_memdev_state *mds,
 	u64 start_dpa = le64_to_cpu(extent->start_dpa);
 	u64 length = le64_to_cpu(extent->length);
 	struct cxl_memdev *cxlmd = mds->cxlds.cxlmd;
+	struct device *dev = mds->cxlds.dev;
 	struct cxl_endpoint_decoder *cxled;
 	struct cxl_region *cxlr;
 	struct range ext_range = (struct range) {
@@ -164,9 +165,10 @@ static int cxl_validate_extent(struct cxl_memdev_state *mds,
 	};
 	u64 hpa;
 	struct range ed_range;
+	uuid_t uuid;
 
 	if (!length || start_dpa + length - 1 < start_dpa) {
-		dev_err_ratelimited(mds->cxlds.dev,
+		dev_err_ratelimited(dev,
 				    "DC extent DPA %#llx length %#llx (%pU): invalid length (firmware bug)\n",
 				    start_dpa, length, extent->uuid);
 		return -EINVAL;
@@ -199,6 +201,22 @@ static int cxl_validate_extent(struct cxl_memdev_state *mds,
 		return -ENXIO;
 	}
 
+	/* The decoder's partition says what its extents carry (Table 8-230) */
+	import_uuid(&uuid, extent->uuid);
+	if (mds->cxlds.part[cxled->part].shareable) {
+		if (uuid_is_null(&uuid)) {
+			dev_err_ratelimited(dev,
+					    "DC extent DPA %pra: shareable-partition extent has null tag (firmware bug)\n",
+					    &ext_range);
+			return -ENXIO;
+		}
+	} else if (le16_to_cpu(extent->shared_extn_seq)) {
+		dev_err_ratelimited(dev,
+				    "DC extent DPA %pra (%pU): non-shareable partition but shared_extn_seq=%u (firmware bug)\n",
+				    &ext_range, &uuid, le16_to_cpu(extent->shared_extn_seq));
+		return -ENXIO;
+	}
+
 	*out_cxled = cxled;
 	*out_cxlr_dax = cxlr->cxlr_dax;
 	*out_ext_range = ext_range;
-- 
2.43.0

