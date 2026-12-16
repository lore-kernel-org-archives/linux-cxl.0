Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385189;
	b=RKm7B2N0gI8nQ8W065A0ohl2B5u+aub6YavE5ceplB9TRrpZHlWkdKIz00HEj3ziySXV
	 tlHcDKoOVZYK0AVUqlwda6KFPB0HTwrhcSmJkGj1ijbxjadkO06MklB/GYwEMss3/5O9B
	 3ZSaDaOSRl0IUwfWA07JM7dxI1gDmbA4Uwqk69mISiZF7/DBtw/D6ObsYSMtpMH/BxAkP
	 WW/e8Y8/ELnKi7uNpKS2V5NLzeDVYV0L2zrOdxK/tl5OC3xET7iTe2X+LHqEpcgO8a5Td
	 lJIezWtQu5E1jQNvbCIShhwPQawRYi+6WPgeD7Y4NeY9ofeeXPdY+Lin946GwJrLh4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E+eTGFOdrNfm7/aD76yf4YpG7s3dUdH72h6FSymj3fg=;
	b=hYTTDioYM99cIdbXHBVn0ZgYcs2Y7mNkNCC526w8iLrLC7mx7ImhJtoLT6bKyS4rEdph
	 myhEp4jlxJEwLPQ94ue8sGwi3k/foQfJdmzqitX74N5YM5GIKQcPoBFzJaMLAbesoYPYG
	 0zm4xi95qSZBirVcai2NdXdYXRfeC6hQws3nwUR3VK0aTnx5FJ6135g35jaYV+/RVzWPv
	 vWri3OxqBRnhrnoTgKXLILWp13bT8DXN8KtCoaNbjgwXkGcJK7sE6maKUvTqOGyHTkpT4
	 CnxxwLkMmCxy9ajKoVVor6aMKHzXELVFdUD4jxiRx/dJOPl/6gd0uxJN8/ZtZe/WRow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rfuHgwQQ;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70FAC606A31D
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 01:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70FAC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rfuHgwQQ
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3869f03af6aso1733920eec.1
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 17:39:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797385188; x=1797989988; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E+eTGFOdrNfm7/aD76yf4YpG7s3dUdH72h6FSymj3fg=;
        b=rfuHgwQQBX32Ra+mEKLTK8dUUcqkjbN3h/FyvjiXpjOZ6TWOXtKdBTvadVtGU9xBAg
         uKsZrwXj+GCsLHiOjbfboT5Zw0NeTKUMwgFcAZKdi/V3jqU7OFjEN+IcBv760F4sX4V+
         7rBI+CMrCghsL7wezXkgHIXAP5vSfAC2KyGTCOOKabG9ON0hnYa2+wcLfxzUBgeOf7Ib
         RepZouDfFrmKKE/0pX+H1Gt2AS1uxB7OBoGSefkA+bXM/1GjKaYnfA5Be5y+xCi0tZp3
         WWxJb+uF8uNQaoFMhUWAmQCnvCKOe0p2JPB42tD00c4T8OG2Mkvwl3Q0rJTuh3vDgitu
         9b8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385188; x=1797989988;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E+eTGFOdrNfm7/aD76yf4YpG7s3dUdH72h6FSymj3fg=;
        b=Tx1HiyTWEjb7Y46lpgljBhRBxldymzAR3jUoVmxu9F34c0luTRPIsuXEvZOgVTy0Oq
         ErT2cQAyb3ZRHyK4HMn1uxbmEbmJVC4MpP5kP2P+GWwprPGcdw4u0mgraa8iootq/Pjf
         tUFjSp7S9w3v70TNlgYoFuGxsRb6qDhBAYHTbNtnih7RGj1T4QX1LIQEBtISll86lSS6
         B/o5dCjWLuH17pv1Pc71pmsaxMnMqVFbBtUZ2m1d0DFC6Pc3s4bcACoVSDtWaB6A7GcN
         KF6ATY8WpySHwPoqLBEbbGnlZbeBYEI8gzverdvH13z14tl1rFSdc7NDG+3kBOBmT0f/
         OCXA==
X-Gm-Message-State: AB4q+uF4HhJGreKJoyims88+NIxHIztAT2vsk3IucvBZq/PAr0RvH8pT
	/2nDs8SRhWYvBO/GFCdx4JVwYHbb6vCGgB9sH8z7DM8QfqspeLUxIcwQqhvC2OOx
X-Gm-Gg: AZFdTZeuw40lV5vrZg5iDl9aqEJb9ezI3vhma3FYZwId6FwXuVG/m/G4I52kNJ8AHZp
	Kq6zSsf9/5ioWtEs7/EfcXsS5H1URUU3vHjIfNDrX/lu7GNEPnxLbYgDVsZvCYhadfjTQuPtS+6
	vWSDUIvLAK24Hq3tEIaNLI9YLYyOyximZFVGdnGqXTNyDt4aMvDOwlUWqJrQ4kG9rfgBF6AEoLU
	CbZ/219ls0DcvuFQF4pFO85L9oGAjkXvGq7umF8TxHvLSCfjah56DFmPXxSKHmlidRKaoA/7zme
	4H2oNVCozm0hsMEqmIUuucnkKv9oOReg7j7f/3JRM/FnyLvS6YVcGRTXsJUuPSlUYujx9+35cXo
	cwKjWdPrd2LKTIAGhTe3ykmzm4OYKTy1GGd3oohm/bAt2II5UpXbpVPDU1BjxHintCY1vqZApg9
	1f57+0a29/qI/1ItKK9yLlULi8Jkt9dd3qONGbm7J78ezOyFdNyvnfl1ghoVX8QKxU3SdNpgm8S
	GZ5EdjFBlGZIbsjuB29U7SyrE2Cd8ItYObps/OaxcVFdJJkSwRd64YG+0PCu1xAbxrJMW21Wwlz
	w5q61f+s12RBm/9VG9ZkSUkFAdSfzZOWef6LvPh4roxHQadGedzuPJgSodcKekovo8IP1yj01tY
	i5Pr/PmKvUEI8/7H85HKc9Cp6G/5PE/4=
X-Received: by 2002:a05:7300:b58d:b0:386:6c8e:b4f7 with SMTP id 5a478bee46e88-38a57b3280cmr770008eec.12.1797385188149;
        Tue, 15 Dec 2026 17:39:48 -0800 (PST)
Received: from cxlqual.. ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1da8sm7978385eec.2.2026.12.15.17.39.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:39:47 -0800 (PST)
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
Subject: [PATCH v2 03/20] cxl/region: Add dynamic DAX region support
Date: Wed, 16 Dec 2026 10:36:21 +0900
Message-ID: <20261216014157.17959-4-anisa.su887@gmail.com>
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

CXL DAX regions must allow memory to be added or removed dynamically
to support DCD. In addition to the quantity of memory available, the
location of the memory within a DC partition is dynamic, based on the
extents offered by a device. CXL DAX regions must accommodate the
dynamic movement of this memory in the management of DAX regions and
devices.

Introduce the concept of a dynamic DAX region. A dynamic region
carries the shareable and read-only properties of the partitions it
decodes, fixed when the region is created: every endpoint decoder
attached to it must point at a partition with exactly those
properties, and the region's 'mode' reports the matching selector.

A dynamic region has no capacity when it is created, so the DAX device
that cxl_dax_region_probe() creates for every region gets size 0
instead of the region size: a seed that claims no capacity, as the
device has not offered any yet. Its dax_region reports 0 bytes
available and is created with IORESOURCE_DAX_DCD rather than
IORESOURCE_DAX_KMEM, so the DAX devices on it bind to device_dax and
not to kmem.

While DCD is disabled, auto region creation and the region 'target'
write refuse endpoint decoders on a DC partition with -ENXIO, as the
decoder 'mode' write already does.

Additionally, dynamic regions complicate the range mapping of dax
devices. There is no known use case for range mapping on dynamic
regions. Avoid the complication by preventing range mapping of dax
devices on dynamic regions.

Interleaving is deferred for now: set_interleave_ways() and auto region
creation refuse a dynamic region with more than one way.

Based on an original patch by Navneet Singh.

Signed-off-by: Ira Weiny <iweiny@kernel.org>
Co-developed-by: Anisa Su <anisa.su@samsung.com>
Signed-off-by: Anisa Su <anisa.su@samsung.com>
Tested-by: Wonjae Lee <wj28.lee@samsung.com>
Tested-by: Junhee Park <jh9934.park@samsung.com>
Tested-by: Heesoo Kim <habil.kim@samsung.com>

---
Changes:
1. Auto region creation refuses an interleaved dynamic region in
   construct_region(), before anything is assembled, instead of at
   region probe (Alison Schofield).
2. The DCD check for an attach is in cxl_region_attach(), which every
   attach goes through, instead of in store_targetN(), which is left
   with a __free(put_device) reference and early returns in place of
   the goto the check had needed (Sashiko).
---
 Documentation/ABI/testing/sysfs-bus-cxl |  5 +-
 drivers/cxl/core/region.c               | 74 ++++++++++++++++++++-----
 drivers/cxl/cxl.h                       |  4 ++
 drivers/dax/bus.c                       | 10 ++++
 drivers/dax/bus.h                       |  1 +
 drivers/dax/cxl.c                       | 17 +++++-
 6 files changed, 94 insertions(+), 17 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-bus-cxl b/Documentation/ABI/testing/sysfs-bus-cxl
index d5dc69a39dc1..0d4baf77283c 100644
--- a/Documentation/ABI/testing/sysfs-bus-cxl
+++ b/Documentation/ABI/testing/sysfs-bus-cxl
@@ -543,7 +543,10 @@ Description:
 		(RO) The mode of a region is established at region creation time
 		and dictates the mode of the endpoint decoder that comprise the
 		region. For more details on the possible modes see
-		/sys/bus/cxl/devices/decoderX.Y/mode
+		/sys/bus/cxl/devices/decoderX.Y/mode. A dynamic capacity
+		region reports the selector it was created with: 'dynamic_ram',
+		'dynamic_ram_shareable', 'dynamic_ram_ro' or
+		'dynamic_ram_shareable_ro'.
 
 
 What:		/sys/bus/cxl/devices/regionZ/resource
diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
index 58ed0735fcc2..0c393bc10395 100644
--- a/drivers/cxl/core/region.c
+++ b/drivers/cxl/core/region.c
@@ -495,6 +495,11 @@ static int set_interleave_ways(struct cxl_region *cxlr, int val)
 	int save, rc;
 	u8 iw;
 
+	if (cxlr->mode == CXL_PARTMODE_DYNAMIC_RAM && val != 1) {
+		dev_dbg(&cxlr->dev, "Interleaving DC not supported\n");
+		return -EINVAL;
+	}
+
 	rc = ways_to_eiw(val, &iw);
 	if (rc)
 		return rc;
@@ -644,6 +649,8 @@ static ssize_t mode_show(struct device *dev, struct device_attribute *attr,
 		desc = "ram";
 	else if (cxlr->mode == CXL_PARTMODE_PMEM)
 		desc = "pmem";
+	else if (cxlr->mode == CXL_PARTMODE_DYNAMIC_RAM)
+		desc = cxl_dc_mode_name(cxlr->shareable, cxlr->read_only);
 	else
 		desc = "";
 
@@ -2085,6 +2092,24 @@ static int cxl_region_attach(struct cxl_region *cxlr,
 		return -EINVAL;
 	}
 
+	/* A DC region's flavor is fixed; every member partition must match */
+	if (cxlr->mode == CXL_PARTMODE_DYNAMIC_RAM) {
+		struct cxl_dpa_partition *part = &cxlds->part[cxled->part];
+
+		if (!cxled_dcd_enabled(cxled)) {
+			dev_dbg(&cxled->cxld.dev, "DCD not enabled\n");
+			return -ENXIO;
+		}
+		if (part->shareable != cxlr->shareable ||
+		    part->read_only != cxlr->read_only) {
+			dev_dbg(&cxlr->dev, "%s: partition is %s, region is %s\n",
+				dev_name(&cxled->cxld.dev),
+				cxl_dc_mode_name(part->shareable, part->read_only),
+				cxl_dc_mode_name(cxlr->shareable, cxlr->read_only));
+			return -EINVAL;
+		}
+	}
+
 	/* all full of members, or interleave config not established? */
 	if (p->state > CXL_CONFIG_INTERLEAVE_ACTIVE) {
 		dev_dbg(&cxlr->dev, "region already active\n");
@@ -2416,21 +2441,17 @@ static size_t store_targetN(struct cxl_region *cxlr, const char *buf, int pos,
 	if (sysfs_streq(buf, "\n"))
 		rc = detach_target(cxlr, pos);
 	else {
-		struct device *dev;
+		struct device *dev __free(put_device) =
+			bus_find_device_by_name(&cxl_bus_type, NULL, buf);
 
-		dev = bus_find_device_by_name(&cxl_bus_type, NULL, buf);
 		if (!dev)
 			return -ENODEV;
 
-		if (!is_endpoint_decoder(dev)) {
-			rc = -EINVAL;
-			goto out;
-		}
+		if (!is_endpoint_decoder(dev))
+			return -EINVAL;
 
 		rc = attach_target(cxlr, to_cxl_endpoint_decoder(dev), pos,
 				   TASK_INTERRUPTIBLE);
-out:
-		put_device(dev);
 	}
 
 	if (rc < 0)
@@ -2743,6 +2764,8 @@ void kill_regions(struct cxl_root_decoder *cxlrd)
  * @id: memregion id to create, or memregion_free() on failure
  * @mode: mode for the endpoint decoders of this region
  * @type: select whether this is an expander or accelerator (type-2 or type-3)
+ * @shareable: dynamic region: its partitions must be shareable
+ * @read_only: dynamic region: its partitions must be read-only
  *
  * This is the second step of region initialization. Regions exist within an
  * address space which is mapped by a @cxlrd.
@@ -2753,7 +2776,8 @@ void kill_regions(struct cxl_root_decoder *cxlrd)
 static struct cxl_region *devm_cxl_add_region(struct cxl_root_decoder *cxlrd,
 					      int id,
 					      enum cxl_partition_mode mode,
-					      enum cxl_decoder_type type)
+					      enum cxl_decoder_type type,
+					      bool shareable, bool read_only)
 {
 	struct cxl_port *port = to_cxl_port(cxlrd->cxlsd.cxld.dev.parent);
 	struct cxl_region *cxlr;
@@ -2765,6 +2789,8 @@ static struct cxl_region *devm_cxl_add_region(struct cxl_root_decoder *cxlrd,
 		return cxlr;
 	cxlr->mode = mode;
 	cxlr->type = type;
+	cxlr->shareable = shareable;
+	cxlr->read_only = read_only;
 
 	dev = &cxlr->dev;
 	rc = dev_set_name(dev, "region%d", id);
@@ -2808,7 +2834,8 @@ static ssize_t create_ram_region_show(struct device *dev,
 
 static struct cxl_region *__create_region(struct cxl_root_decoder *cxlrd,
 					  enum cxl_partition_mode mode, int id,
-					  enum cxl_decoder_type target_type)
+					  enum cxl_decoder_type target_type,
+					  bool shareable, bool read_only)
 {
 	int rc;
 
@@ -2818,6 +2845,7 @@ static struct cxl_region *__create_region(struct cxl_root_decoder *cxlrd,
 	switch (mode) {
 	case CXL_PARTMODE_RAM:
 	case CXL_PARTMODE_PMEM:
+	case CXL_PARTMODE_DYNAMIC_RAM:
 		break;
 	default:
 		dev_err(&cxlrd->cxlsd.cxld.dev, "unsupported mode %d\n", mode);
@@ -2833,7 +2861,8 @@ static struct cxl_region *__create_region(struct cxl_root_decoder *cxlrd,
 		return ERR_PTR(-EBUSY);
 	}
 
-	return devm_cxl_add_region(cxlrd, id, mode, target_type);
+	return devm_cxl_add_region(cxlrd, id, mode, target_type, shareable,
+				   read_only);
 }
 
 static ssize_t create_region_store(struct device *dev, const char *buf,
@@ -2851,7 +2880,8 @@ static ssize_t create_region_store(struct device *dev, const char *buf,
 	if ((rc = ACQUIRE_ERR(mutex_intr, &regions_lock)))
 		return rc;
 
-	cxlr = __create_region(cxlrd, mode, id, CXL_DECODER_HOSTONLYMEM);
+	cxlr = __create_region(cxlrd, mode, id, CXL_DECODER_HOSTONLYMEM,
+			       false, false);
 	if (IS_ERR(cxlr))
 		return PTR_ERR(cxlr);
 
@@ -3808,15 +3838,30 @@ static struct cxl_region *construct_region(struct cxl_root_decoder *cxlrd,
 	struct cxl_memdev *cxlmd = cxled_to_memdev(cxled);
 	struct cxl_dev_state *cxlds = cxlmd->cxlds;
 	int rc, part = READ_ONCE(cxled->part);
+	const struct cxl_dpa_partition *dpa_part;
 	struct cxl_region *cxlr;
 
 	if (part < 0)
 		return ERR_PTR(-EBUSY);
+	dpa_part = &cxlds->part[part];
+
+	if (dpa_part->mode == CXL_PARTMODE_DYNAMIC_RAM) {
+		if (!cxled_dcd_enabled(cxled)) {
+			dev_dbg(&cxled->cxld.dev, "DCD not enabled\n");
+			return ERR_PTR(-ENXIO);
+		}
+		if (ctx->interleave_ways != 1) {
+			dev_dbg(&cxled->cxld.dev,
+				"Interleaving DC not supported\n");
+			return ERR_PTR(-EINVAL);
+		}
+	}
 
 	do {
-		cxlr = __create_region(cxlrd, cxlds->part[part].mode,
+		cxlr = __create_region(cxlrd, dpa_part->mode,
 				       atomic_read(&cxlrd->region_id),
-				       cxled->cxld.target_type);
+				       cxled->cxld.target_type,
+				       dpa_part->shareable, dpa_part->read_only);
 	} while (IS_ERR(cxlr) && PTR_ERR(cxlr) == -EBUSY);
 
 	if (IS_ERR(cxlr)) {
@@ -4267,6 +4312,7 @@ static int cxl_region_probe(struct device *dev)
 
 		return devm_cxl_add_pmem_region(cxlr);
 	case CXL_PARTMODE_RAM:
+	case CXL_PARTMODE_DYNAMIC_RAM:
 		rc = devm_cxl_region_edac_register(cxlr);
 		if (rc)
 			dev_dbg(&cxlr->dev, "CXL EDAC registration for region_id=%d failed\n",
diff --git a/drivers/cxl/cxl.h b/drivers/cxl/cxl.h
index baa6df2d362a..d098f7f50bef 100644
--- a/drivers/cxl/cxl.h
+++ b/drivers/cxl/cxl.h
@@ -490,6 +490,8 @@ struct cxl_region_params {
  * @cxl_nvb: nvdimm bridge for coordinating @cxlr_pmem setup / shutdown
  * @cxlr_pmem: (for pmem regions) cached copy of the nvdimm bridge
  * @flags: Region state flags
+ * @shareable: (for DC regions) backing partitions must be shareable
+ * @read_only: (for DC regions) backing partitions must be read-only
  * @params: active + config params for the region
  * @coord: QoS access coordinates for the region
  * @node_notifier: notifier for setting the access coordinates to node
@@ -506,6 +508,8 @@ struct cxl_region {
 	struct cxl_nvdimm_bridge *cxl_nvb;
 	struct cxl_pmem_region *cxlr_pmem;
 	unsigned long flags;
+	bool shareable;
+	bool read_only;
 	struct cxl_region_params params;
 	struct access_coordinate coord[ACCESS_COORDINATE_MAX];
 	struct notifier_block node_notifier;
diff --git a/drivers/dax/bus.c b/drivers/dax/bus.c
index e40c25401cf0..d8cc1c012f46 100644
--- a/drivers/dax/bus.c
+++ b/drivers/dax/bus.c
@@ -177,6 +177,11 @@ static bool is_static(struct dax_region *dax_region)
 	return (dax_region->res.flags & IORESOURCE_DAX_STATIC) != 0;
 }
 
+static bool is_dcd(struct dax_region *dax_region)
+{
+	return (dax_region->res.flags & IORESOURCE_DAX_DCD) != 0;
+}
+
 bool static_dev_dax(struct dev_dax *dev_dax)
 {
 	return is_static(dev_dax->region);
@@ -300,6 +305,9 @@ static unsigned long long dax_region_avail_size(struct dax_region *dax_region)
 
 	lockdep_assert_held(&dax_region_rwsem);
 
+	if (is_dcd(dax_region))
+		return 0;
+
 	for_each_dax_region_resource(dax_region, res)
 		size -= resource_size(res);
 	return size;
@@ -1389,6 +1397,8 @@ static umode_t dev_dax_visible(struct kobject *kobj, struct attribute *a, int n)
 		return 0;
 	if (a == &dev_attr_mapping.attr && is_static(dax_region))
 		return 0;
+	if (a == &dev_attr_mapping.attr && is_dcd(dax_region))
+		return 0;
 	if ((a == &dev_attr_align.attr ||
 	     a == &dev_attr_size.attr) && is_static(dax_region))
 		return 0444;
diff --git a/drivers/dax/bus.h b/drivers/dax/bus.h
index bfc31923f3ff..c877daa8df51 100644
--- a/drivers/dax/bus.h
+++ b/drivers/dax/bus.h
@@ -15,6 +15,7 @@ struct dax_region;
 /* dax bus specific ioresource flags */
 #define IORESOURCE_DAX_STATIC BIT(0)
 #define IORESOURCE_DAX_KMEM BIT(1)
+#define IORESOURCE_DAX_DCD BIT(2)
 
 #define DAX_KMEM_UNPLUGGED	(-1) /* Do not create memory blocks */
 
diff --git a/drivers/dax/cxl.c b/drivers/dax/cxl.c
index 3ab39b77843d..43eb18c8a035 100644
--- a/drivers/dax/cxl.c
+++ b/drivers/dax/cxl.c
@@ -13,19 +13,32 @@ static int cxl_dax_region_probe(struct device *dev)
 	struct cxl_region *cxlr = cxlr_dax->cxlr;
 	struct dax_region *dax_region;
 	struct dev_dax_data data;
+	resource_size_t dev_size;
+	unsigned long flags;
 
 	if (nid == NUMA_NO_NODE)
 		nid = memory_add_physaddr_to_nid(cxlr_dax->hpa_range.start);
 
+	if (cxlr->mode == CXL_PARTMODE_DYNAMIC_RAM)
+		flags = IORESOURCE_DAX_DCD;
+	else
+		flags = IORESOURCE_DAX_KMEM;
+
 	dax_region = alloc_dax_region(dev, cxlr->id, &cxlr_dax->hpa_range, nid,
-				      PMD_SIZE, IORESOURCE_DAX_KMEM);
+				      PMD_SIZE, flags);
 	if (!dax_region)
 		return -ENOMEM;
 
+	if (cxlr->mode == CXL_PARTMODE_DYNAMIC_RAM)
+		/* Add empty seed dax device */
+		dev_size = 0;
+	else
+		dev_size = range_len(&cxlr_dax->hpa_range);
+
 	data = (struct dev_dax_data) {
 		.dax_region = dax_region,
 		.id = -1,
-		.size = range_len(&cxlr_dax->hpa_range),
+		.size = dev_size,
 		.memmap_on_memory = true,
 	};
 
-- 
2.43.0

