Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385184;
	b=xud1ybwXbGkNn/D8nzXrsCCUIyKOJ/6xqReSs7JUXvPuLMYMpd8jMmHkPctN1gwlPoNv
	 evO0R7Nl4NE0DODkAAHVK1I0wk/YKnTJNeswtDOlTBqPNUt3Iv4kzDhP7me84N7sAta1F
	 y5iR5EGkbpRgZkC9eG91ifuWRkR7szlZ25GSuLCwVuCex/OMupdJEwBnZo5mA8wqJYnE8
	 +PjZNhbhBgMd1EUBr0JumpfA1vo6Vx4M+XN2m7ohHR/BxbyFHOVuUHDUb3Jp5ZErZykv0
	 pDTZj/aNsKGEeyZQD/9JXeTsRoVdZ/w8QjWNQ9Hln8lxwWheaLv3FVqpClenHsW5Rfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L/Gu4yY66pFdExqXTIK/ZJ0JUZGlxnXfB9gK6vOH+bM=;
	b=c9vgyw3tuUKl6GTwvOOfds/RFDTBGEkrmiTBRlQyqB9/uP/jOiFCRa4CKiw7DmC9NfH7
	 e5vDz7YpzwJBNb4jkhVpHig2ETZqBh7UmfTZSY12yWVOlgO5vMzwkfjhZ6c35V8A3WOyh
	 yJdzn/I0OWdkWcLQbbeVNmxuAo5LLSN7PaNsCLSzsxe8SsA8XQGlTF7WYQHQpzGJ+6P17
	 oT3cORwmMijwwxwt6yrr2r9cE0fxchNAIa/b+gQSh5PZ10awuqoP7W24M6Ajc0TyNId2f
	 ZpDTrofX9dhdqsmYYCLdFkTf6RLhmTy767RZVWI1YHMA4UADzVeCOu10QWyEuq6wZKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BWxIJdc6;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63280606A31D
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 01:39:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63280606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BWxIJdc6
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a43c0b706so2238896eec.0
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 17:39:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797385183; x=1797989983; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L/Gu4yY66pFdExqXTIK/ZJ0JUZGlxnXfB9gK6vOH+bM=;
        b=BWxIJdc6HBbA/33jhiCNWNu/+VX50WgOoOjyN5qzR5jCw/DjQWEHD0WVOGbXWT0iNE
         nt73fKMdiIBbQBm5/CGlWfOqvIGjlnwvVurMeplMXSbtk8gzmg3ajnsOzTcPnz5QKZBT
         0+cxIQIFagzgZ/CpAPPx/RQR9kN1qLjvJrFP72TKtKq8r1Uo5t+jXX8+pkvVi9mwYtKZ
         SB8W7X6LGkc3L9BhHXv7ItF6pEWyxhB/l8oTg5tHPlj0EvESqgHZ/F2+Yea82UILi0W0
         s4J/R9swJ9ZSifh/9ebhwbxL5Yc2tjSOR8RSyRi8DO8fmvfK8Rd/BL/tEOluEVM+cvkk
         azRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385183; x=1797989983;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L/Gu4yY66pFdExqXTIK/ZJ0JUZGlxnXfB9gK6vOH+bM=;
        b=Zp3NsNzg2ORh2zxG60Be6zE/dvHEK5j9qbrGO5auRBL7Uiqcu2AuRgcO8ndfr/Wiu/
         Y3/PIWTC4D95xGH2PUmbQnwsTzemo2qiSGW0/n4bAhXIUICkZONGgF1RcgRtLejp+9KR
         EyaZeBRFhTmuHtj+LqMJr+TUKplp54c0iDYnK4h1tvzI5yfOehkOrgiR9DNxzZUN7tks
         fK5j0wr2cKVjp44Ma0unPkvHRffYWUse1WXvGOVnUQirfIsvGdTrvrglhC4t8gT77wVc
         XlvSrNKs8WVK58b8TYYL13ltgTXBF/DlOaysTZJHbZFGyp2T2ngjHblAzs3w6zE3JhNW
         Pqkw==
X-Gm-Message-State: AB4q+uH2ciNnR4c0CnaeykMzkH2Qs99p8SPAsWNUI6HzOuS8WgVmA4ly
	YqQILT7se4Bh32ApXl1zmdnIdeOgXdFbH0B2nzlrUhBckluEdlQmIgUxZeRR7SJc
X-Gm-Gg: AZFdTZcVOf5R259CPPz3962tvg34/PhW4TXxKNskMkPiP4YaT9vMCe2Z/HT7oAojFhS
	0tqim1N1d2ABu4r9MyEQKDh9VR7jmwCywHQwhnDd58Mnqv7EMXXqaFghrM10vgdJoLbVUABeivn
	Y4eIEVA+x3ow234yN22Dey6EuaFrAslf+dDp9z4OPxhkH7mGgAt/ccQ9L1TOk+EkecaT59SBci9
	wbnWD5dOMG+l7RrO2wN66PNJdv0ATxadaGsogk8ZmEGRYruKaZ8vfi70pv1RAZnEGnvVnK3hWbs
	iKMD0kQUWIvj+6nVMZsKsYzLPSe0vIxXykezn/UT6AMU7uflYSev1B5K9rsDTAU0shnavRdq/XK
	4d8LfU3o2zpp3t7HwQz+3e7MRUpVa9oGp4TI9Hh+MWBCzfLVioZyXCR/Gk0Ga9x/vqkUpSLWd+Z
	U/+zqds4GnUbpKDmFmdklUOhhyahPukF7zX6OZhIoKKVgCPyixIRiaSUuTxRIa+pPBYTrfGTaMR
	oVLKd7bMuTLHJQfsUBTHVP3O9IVFv85cJvFLk9KbQsq8jeX/OC5siQ6eow62G/3fjSwc4o75yp2
	oydzZfjyh/FyF3UozOPdYZfe5J4L93WPoais7dqIOV1cqMtFaiTGK02zxroE51qVGSwg+jfGQZ3
	XapqSpk5e
X-Received: by 2002:a05:7300:540f:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-38a5745f038mr717677eec.3.1797385183242;
        Tue, 15 Dec 2026 17:39:43 -0800 (PST)
Received: from cxlqual.. ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1da8sm7978385eec.2.2026.12.15.17.39.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:39:42 -0800 (PST)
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
	Anisa Su <anisa.su@samsung.com>,
	Wonjae Lee <wj28.lee@samsung.com>,
	Junhee Park <jh9934.park@samsung.com>,
	Heesoo Kim <habil.kim@samsung.com>
Subject: [PATCH v2 02/20] cxl/port: Add dynamic capacity options to endpoint decoder mode
Date: Wed, 16 Dec 2026 10:36:20 +0900
Message-ID: <20261216014157.17959-3-anisa.su887@gmail.com>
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

From: Anisa Su <anisa.su@samsung.com>

Endpoints can now carry a dynamic ram partition following the
persistent memory partition. A DC partition is further described by
two properties reported in its CDAT DSMAS entry: shareable and
read-only.

Expand the decoder mode to accept 'dynamic_ram', 'dynamic_ram_shareable',
'dynamic_ram_ro' and 'dynamic_ram_shareable_ro'. cxl_dpa_set_part()
selects the first dynamic ram partition whose properties match exactly.

DCD may be disabled during validation after the DC partition(s) were
added to the DPA layout, so a decoder may only be assigned to a DC
partition while DCD is enabled for its memdev. Add a helper,
cxled_dcd_enabled(), to check cxl_dcd_supported().

Signed-off-by: Anisa Su <anisa.su@samsung.com>
Tested-by: Wonjae Lee <wj28.lee@samsung.com>
Tested-by: Junhee Park <jh9934.park@samsung.com>
Tested-by: Heesoo Kim <habil.kim@samsung.com>

---
Changes:
1. The shareable selectors are 'dynamic_ram_shareable' and
   'dynamic_ram_shareable_ro' (Jonathan Cameron).
2. cxl_dc_mode_parse() is static to port.c; nothing else uses it.
---
 Documentation/ABI/testing/sysfs-bus-cxl | 25 +++++++----
 drivers/cxl/core/core.h                 | 22 +++++++++-
 drivers/cxl/core/hdm.c                  | 21 ++++++++--
 drivers/cxl/core/port.c                 | 55 ++++++++++++++++++++++---
 4 files changed, 104 insertions(+), 19 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-bus-cxl b/Documentation/ABI/testing/sysfs-bus-cxl
index 7352dbd70bc7..d5dc69a39dc1 100644
--- a/Documentation/ABI/testing/sysfs-bus-cxl
+++ b/Documentation/ABI/testing/sysfs-bus-cxl
@@ -339,22 +339,29 @@ Description:
 
 
 What:		/sys/bus/cxl/devices/decoderX.Y/mode
-Date:		May, 2022
-KernelVersion:	v6.0
+Date:		May, 2022, November, 2026
+KernelVersion:	v6.0, v7.5 (dynamic_ram)
 Contact:	linux-cxl@vger.kernel.org
 Description:
 		(RW) When a CXL decoder is of devtype "cxl_decoder_endpoint" it
 		translates from a host physical address range, to a device
 		local address range. Device-local address ranges are further
-		split into a 'ram' (volatile memory) range and 'pmem'
-		(persistent memory) range. The 'mode' attribute emits one of
-		'ram', 'pmem', or 'none'. The 'none' indicates the decoder is
-		not actively decoding, or no DPA allocation policy has been
-		set.
+		split into a 'ram' (volatile memory) range, 'pmem' (persistent
+		memory) range, and dynamic capacity ranges. The 'mode'
+		attribute emits one of 'ram', 'pmem', 'none', or a dynamic
+		capacity selector: 'dynamic_ram', 'dynamic_ram_shareable',
+		'dynamic_ram_ro' or 'dynamic_ram_shareable_ro', composed from the
+		shareable and read-only properties of the partition the decoder
+		points at. The 'none' indicates the decoder is not actively
+		decoding, or no DPA allocation policy has been set.
 
 		'mode' can be written, when the decoder is in the 'disabled'
-		state, with either 'ram' or 'pmem' to set the boundaries for the
-		next allocation.
+		state, with 'ram', 'pmem', or one of the dynamic capacity
+		selectors to set the boundaries for the next allocation. A
+		selector picks the first dynamic capacity partition whose
+		shareable and read-only properties match it exactly, and is
+		accepted only while the driver has dynamic capacity enabled
+		for the device.
 
 
 What:		/sys/bus/cxl/devices/decoderX.Y/dpa_resource
diff --git a/drivers/cxl/core/core.h b/drivers/cxl/core/core.h
index 8a81be004d00..807c3179a822 100644
--- a/drivers/cxl/core/core.h
+++ b/drivers/cxl/core/core.h
@@ -6,6 +6,7 @@
 
 #include <cxl/mailbox.h>
 #include <linux/rwsem.h>
+#include <cxlmem.h>
 
 extern const struct device_type cxl_nvdimm_bridge_type;
 extern const struct device_type cxl_nvdimm_type;
@@ -18,6 +19,24 @@ enum cxl_detach_mode {
 	DETACH_INVALIDATE,
 };
 
+static inline struct cxl_memdev_state *
+cxled_to_mds(struct cxl_endpoint_decoder *cxled)
+{
+	struct cxl_memdev *cxlmd = cxled_to_memdev(cxled);
+
+	return to_cxl_memdev_state(cxlmd->cxlds);
+}
+
+/* Type-2 devices have no memdev state, so @mds is NULL for them */
+static inline bool cxled_dcd_enabled(struct cxl_endpoint_decoder *cxled)
+{
+	struct cxl_memdev_state *mds = cxled_to_mds(cxled);
+
+	return mds && cxl_dcd_supported(mds);
+}
+
+const char *cxl_dc_mode_name(bool shareable, bool read_only);
+
 #ifdef CONFIG_CXL_REGION
 
 struct cxl_region_context {
@@ -104,7 +123,8 @@ void __iomem *devm_cxl_iomap_block(struct device *dev, resource_size_t addr,
 
 struct dentry *cxl_debugfs_create_dir(const char *dir);
 int cxl_dpa_set_part(struct cxl_endpoint_decoder *cxled,
-		     enum cxl_partition_mode mode);
+		     enum cxl_partition_mode mode, bool shareable,
+		     bool read_only);
 struct cxl_memdev_state;
 int cxl_mem_get_partition_info(struct cxl_memdev_state *mds);
 int cxl_dpa_alloc(struct cxl_endpoint_decoder *cxled, u64 size);
diff --git a/drivers/cxl/core/hdm.c b/drivers/cxl/core/hdm.c
index 6329eb3b9214..57d2b0fc8507 100644
--- a/drivers/cxl/core/hdm.c
+++ b/drivers/cxl/core/hdm.c
@@ -619,8 +619,14 @@ int cxl_dpa_free(struct cxl_endpoint_decoder *cxled)
 	return 0;
 }
 
+/*
+ * Select the first partition of @mode. For dynamic capacity the shareable
+ * and read-only flags must match exactly as well, so each selector names
+ * one kind of partition.
+ */
 int cxl_dpa_set_part(struct cxl_endpoint_decoder *cxled,
-		     enum cxl_partition_mode mode)
+		     enum cxl_partition_mode mode, bool shareable,
+		     bool read_only)
 {
 	struct cxl_memdev *cxlmd = cxled_to_memdev(cxled);
 	struct cxl_dev_state *cxlds = cxlmd->cxlds;
@@ -631,9 +637,16 @@ int cxl_dpa_set_part(struct cxl_endpoint_decoder *cxled,
 	if (cxled->cxld.flags & CXL_DECODER_F_ENABLE)
 		return -EBUSY;
 
-	for (part = 0; part < cxlds->nr_partitions; part++)
-		if (cxlds->part[part].mode == mode)
-			break;
+	for (part = 0; part < cxlds->nr_partitions; part++) {
+		struct cxl_dpa_partition *p = &cxlds->part[part];
+
+		if (p->mode != mode)
+			continue;
+		if (mode == CXL_PARTMODE_DYNAMIC_RAM &&
+		    (p->shareable != shareable || p->read_only != read_only))
+			continue;
+		break;
+	}
 
 	if (part >= cxlds->nr_partitions) {
 		dev_dbg(dev, "unsupported mode: %d\n", mode);
diff --git a/drivers/cxl/core/port.c b/drivers/cxl/core/port.c
index f3705ea44db7..4d0cefb41285 100644
--- a/drivers/cxl/core/port.c
+++ b/drivers/cxl/core/port.c
@@ -203,6 +203,40 @@ static ssize_t target_list_show(struct device *dev,
 }
 static DEVICE_ATTR_RO(target_list);
 
+/* Dynamic capacity selectors: the flags name one kind of DC partition */
+static const struct {
+	const char *name;
+	bool shareable;
+	bool read_only;
+} cxl_dc_modes[] = {
+	{ "dynamic_ram",		false,	false },
+	{ "dynamic_ram_shareable",	true,	false },
+	{ "dynamic_ram_ro",		false,	true },
+	{ "dynamic_ram_shareable_ro",	true,	true },
+};
+
+const char *cxl_dc_mode_name(bool shareable, bool read_only)
+{
+	for (int i = 0; i < ARRAY_SIZE(cxl_dc_modes); i++)
+		if (cxl_dc_modes[i].shareable == shareable &&
+		    cxl_dc_modes[i].read_only == read_only)
+			return cxl_dc_modes[i].name;
+	return "";
+}
+
+/* Map a dynamic_ram selector to its partition flags; -EINVAL if unknown */
+static int cxl_dc_mode_parse(const char *buf, bool *shareable, bool *read_only)
+{
+	for (int i = 0; i < ARRAY_SIZE(cxl_dc_modes); i++) {
+		if (!sysfs_streq(buf, cxl_dc_modes[i].name))
+			continue;
+		*shareable = cxl_dc_modes[i].shareable;
+		*read_only = cxl_dc_modes[i].read_only;
+		return 0;
+	}
+	return -EINVAL;
+}
+
 static ssize_t mode_show(struct device *dev, struct device_attribute *attr,
 			 char *buf)
 {
@@ -215,6 +249,9 @@ static ssize_t mode_show(struct device *dev, struct device_attribute *attr,
 
 	if (part < 0)
 		desc = "none";
+	else if (cxlds->part[part].mode == CXL_PARTMODE_DYNAMIC_RAM)
+		desc = cxl_dc_mode_name(cxlds->part[part].shareable,
+					cxlds->part[part].read_only);
 	else
 		desc = cxlds->part[part].res.name;
 
@@ -225,17 +262,25 @@ static ssize_t mode_store(struct device *dev, struct device_attribute *attr,
 			  const char *buf, size_t len)
 {
 	struct cxl_endpoint_decoder *cxled = to_cxl_endpoint_decoder(dev);
+	bool shareable = false, read_only = false;
 	enum cxl_partition_mode mode;
 	ssize_t rc;
 
-	if (sysfs_streq(buf, "pmem"))
+	if (sysfs_streq(buf, "pmem")) {
 		mode = CXL_PARTMODE_PMEM;
-	else if (sysfs_streq(buf, "ram"))
+	} else if (sysfs_streq(buf, "ram")) {
 		mode = CXL_PARTMODE_RAM;
-	else
-		return -EINVAL;
+	} else {
+		if (cxl_dc_mode_parse(buf, &shareable, &read_only))
+			return -EINVAL;
+		mode = CXL_PARTMODE_DYNAMIC_RAM;
+	}
+
+	/* The DC partition may outlive DCD support; refuse it when disabled */
+	if (mode == CXL_PARTMODE_DYNAMIC_RAM && !cxled_dcd_enabled(cxled))
+		return -ENXIO;
 
-	rc = cxl_dpa_set_part(cxled, mode);
+	rc = cxl_dpa_set_part(cxled, mode, shareable, read_only);
 	if (rc)
 		return rc;
 
-- 
2.43.0

