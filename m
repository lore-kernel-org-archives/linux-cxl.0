Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385267;
	b=ihI0xuNZNEPTLE7dj6paa8uFp3DP5JS5h2UvikHuW0SZx1GjohZgBY1a206snx5h0qZ3
	 wDXRxI+U+xoi466n10NT4pgpGGlSnrgEbvs4QMEgvrWX2TkH4HVRkQS4CIg1P8BtcUKz1
	 ERGedzIy+TnzUYxKQ3tEIN/DaO5eOolnk2JpeadmS+PDORfkx8ojLm9iSPhPWJOh+zzjg
	 QrtlFeKH/bSBHbXzOC26fBC5HNmUJVw1nckWESKjrrgeO7VlWL3LcQWzo1Czug44w5PQ0
	 bsLE2MhCuPJE1l6CMjKSnLLQvbKt16dpKYLer76AdBamcQnktE1pWuXTRDS4kI5ihSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3WG0GGMFsiQUNqvavmqd6UXKaKcvZiDY14aFeTIDvUs=;
	b=bl6YW0+zZFuXICjs28/bOP4dl+ys6CiBoJ3c/IIr6xLJtsp2ZhJS7J0WV7lKqNxuAvU+
	 300PjI4VSMjGeGWijPl26baZwjiqd5LTpkNKfJAUrigwVLmb+9Y+vzl4dcIdgijsFGzgi
	 C+t8JtVWI8JkxEesvyugGm1w2Qdtn1anKytAk7teWardhCqC0z0EIJK6+2+g1LGDe44ad
	 3yvYDegfCzMKnA3hGRuy+4rE6E/vn1HldP8dSQOiiUU8P7dv5Jjs7tfC4wtM2Z9g0FVvg
	 Xapqrxcb96Efu8+563I+WIWPqgDLG1J4StHS4R2yE0uq++lmlS+lR9FcNa6hqpiITfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UqnZxuZ2;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 257EA606A31D
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 01:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 257EA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UqnZxuZ2
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3874cf7625cso2036376eec.0
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 17:41:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797385266; x=1797990066; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3WG0GGMFsiQUNqvavmqd6UXKaKcvZiDY14aFeTIDvUs=;
        b=UqnZxuZ2lXLbhThVQU5WL+NLaXHSwGFMVE2NetMDpyKgD/wo7U1dFUZlW+eFSWtYAe
         DnmWE7efMlm+IsBFcONy3HGSxF1kg4q1k08ZAU3plSRKsCL3n2sEUhA6ailo7XwUfQQB
         0+OGjKqrfrAvL1/7E2REqGOdy4k1mKjTCxEscVm+1hoLN/DafFwtkYcZGY3RnyU53Pf2
         vy4pDcmROCymOxLmGNabwnop/MCfyRHhcpLVJY86azbZw/gBzMKi/WLZ1AoLq6Sl0fgS
         Zd40wFD7H4Iht9JOz+WMaDp7+AD4N49xoez10XEVvetaSK94addTxLeIxsMzRrGgaSlJ
         UiNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385266; x=1797990066;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3WG0GGMFsiQUNqvavmqd6UXKaKcvZiDY14aFeTIDvUs=;
        b=K6OJbdDr3e606ktJtzcawre1E3+0TPnUewfcv61I1tnntb/HC4voUkUL1spZcUe0AP
         Oy12rMyA39HxgOq3hmL8ORjEqdN341kQD5rPm9dVX7XIcvw42a/J7UNp1pVcxR4D0wY0
         G70BxVrVXC7K3aJkZnEjooZJbegrjSN/TkS9TsfN/WTHSfqJNvPBEPsxVFEUQEYDSE3g
         xC38zYJTucZQqW8N2RDwYVzgsmL2Ev/4MY6Hh7UyH5SBoiRgZ8gkjvSRy7lCrR9tuhld
         nEyKG9FKdf3AGo4mezoJVxDorLunQR2lpSo+weOIRQ+pnrF7VH1Br5voglcoNxGp2Z9S
         pJrw==
X-Gm-Message-State: AB4q+uE2oxRxmmQ08z5efzk8kEa0ns/lPD5NuUdWxXoV7tuB/0Ils9Xs
	HKHdecmOye26EsS924LEM3/rOkIAPog9dzOmUTqeSwMlA23Gxaa8MnT/jnjTO5R4
X-Gm-Gg: AZFdTZe8U4pvB6Cp/bU/12o1nPlAQiwku3VucSFi2fBa9g8TwMKwJ70uQuqT4O8MF6r
	2qOLXCxEbORb5+sq/YEkoWKLh+M2Xv22YOKbCUKxxL1sZuFuSeCFAsqe9rXsq3Nl06e5CSLrtQv
	qY/AAM/wpjO170QJZV2wCrfvhF7fqh5o0nptCfeLUcN0FtNq1y8x0GCyRJfG0bP+Ww4s4zp/A3j
	BcNQpSdUaetnzQ5OZlmMTKHGWvGbydjCzWxKYSFtiEKYlmuqUT1h2AGO+zTkElnlDbWdttbVnl9
	UQMJf04iEaMgWL0ZcVf9RmLSAA09O12NLkYtlRTc14sbS3e2zvqpNqfEp9Pt7snQ8u28lxrotgG
	v0+ea9V6QaJ8Swl8tBWApnF4PVH3BFtIVQosA2G0gW6fwx9scCLqiFlcsyT03t+UI+eocFzMrPC
	2ViE8949+lmDp5ljGOqG6wnMi8pk3nN6vufjfPzgw3DebyZ28iE8I+tabo+nRsoc8G1993oa0L8
	2Zy8UUede+6CNAvkoC9Dvk+2eQQNoziC29tAcJvOI11FauBicI0gm/dPpCBWrEK3G2qn8QDzONM
	pLgGgSkDLptmF21e5wZKZSatNeYNCgMBd/hfGeiGsfhPAWLccNBPn/Qwk5Rhkjm0i51R3c74TbJ
	vDjQps0ur
X-Received: by 2002:a05:7300:7309:b0:385:3595:5e87 with SMTP id 5a478bee46e88-38a57695edbmr636286eec.16.1797385265840;
        Tue, 15 Dec 2026 17:41:05 -0800 (PST)
Received: from cxlqual.. ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1da8sm7978385eec.2.2026.12.15.17.41.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:41:05 -0800 (PST)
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
	Anisa Su <anisa.su@samsung.com>
Subject: [PATCH v2 18/20] cxl/region: Add create_dynamic_ram*_region to root decoders
Date: Wed, 16 Dec 2026 10:36:36 +0900
Message-ID: <20261216014157.17959-19-anisa.su887@gmail.com>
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

Dynamic regions can so far only be assembled from committed decoders.
Add root decoder files to create one by hand:

  create_dynamic_ram_region
  create_dynamic_ram_shareable_region
  create_dynamic_ram_ro_region
  create_dynamic_ram_shareable_ro_region

Each file fixes the shareable and read-only properties the region is
created with, matching the selectors the endpoint decoder 'mode' file
accepts. Attach already refuses a decoder on a partition whose
properties differ.

The files are visible whenever create_ram_region is; a root decoder
has no memdev to consult. With DCD disabled, attaching a decoder to
the resulting region fails with -ENXIO.

Signed-off-by: Anisa Su <anisa.su@samsung.com>
---
 Documentation/ABI/testing/sysfs-bus-cxl | 27 ++++++++++++--------
 drivers/cxl/core/core.h                 |  4 +++
 drivers/cxl/core/port.c                 | 11 +++++++++
 drivers/cxl/core/region.c               | 33 ++++++++++++++++++++++---
 4 files changed, 61 insertions(+), 14 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-bus-cxl b/Documentation/ABI/testing/sysfs-bus-cxl
index 05e7ff699762..358a5a31594b 100644
--- a/Documentation/ABI/testing/sysfs-bus-cxl
+++ b/Documentation/ABI/testing/sysfs-bus-cxl
@@ -467,19 +467,26 @@ Description:
 
 What:		/sys/bus/cxl/devices/decoderX.Y/create_pmem_region
 What:		/sys/bus/cxl/devices/decoderX.Y/create_ram_region
-Date:		May, 2022, January, 2023
-KernelVersion:	v6.0 (pmem), v6.3 (ram)
+What:		/sys/bus/cxl/devices/decoderX.Y/create_dynamic_ram_region
+What:		/sys/bus/cxl/devices/decoderX.Y/create_dynamic_ram_shareable_region
+What:		/sys/bus/cxl/devices/decoderX.Y/create_dynamic_ram_ro_region
+What:		/sys/bus/cxl/devices/decoderX.Y/create_dynamic_ram_shareable_ro_region
+Date:		May, 2022, January, 2023, November, 2026
+KernelVersion:	v6.0 (pmem), v6.3 (ram), v7.5 (dynamic_ram)
 Contact:	linux-cxl@vger.kernel.org
 Description:
 		(RW) Write a string in the form 'regionZ' to start the process
-		of defining a new persistent, or volatile memory region
-		(interleave-set) within the decode range bounded by root decoder
-		'decoderX.Y'. The value written must match the current value
-		returned from reading this attribute. An atomic compare exchange
-		operation is done on write to assign the requested id to a
-		region and allocate the region-id for the next creation attempt.
-		EBUSY is returned if the region name written does not match the
-		current cached value.
+		of defining a new persistent, volatile, or dynamic RAM memory
+		region (interleave-set) within the decode range bounded by root
+		decoder 'decoderX.Y'. The value written must match the current
+		value returned from reading this attribute.  An atomic compare
+		exchange operation is done on write to assign the requested id
+		to a region and allocate the region-id for the next creation
+		attempt.  EBUSY is returned if the region name written does not
+		match the current cached value. The dynamic_ram files each fix
+		the shareable and read-only properties that every endpoint
+		decoder attached to the region must have; the names follow the
+		selectors accepted by /sys/bus/cxl/devices/decoderX.Y/mode.
 
 
 What:		/sys/bus/cxl/devices/decoderX.Y/delete_region
diff --git a/drivers/cxl/core/core.h b/drivers/cxl/core/core.h
index 08e1aaa94ffa..cd77acd04114 100644
--- a/drivers/cxl/core/core.h
+++ b/drivers/cxl/core/core.h
@@ -51,6 +51,10 @@ struct cxl_region_context {
 
 extern struct device_attribute dev_attr_create_pmem_region;
 extern struct device_attribute dev_attr_create_ram_region;
+extern struct device_attribute dev_attr_create_dynamic_ram_region;
+extern struct device_attribute dev_attr_create_dynamic_ram_shareable_region;
+extern struct device_attribute dev_attr_create_dynamic_ram_ro_region;
+extern struct device_attribute dev_attr_create_dynamic_ram_shareable_ro_region;
 extern struct device_attribute dev_attr_delete_region;
 extern struct device_attribute dev_attr_region;
 extern const struct device_type cxl_pmem_region_type;
diff --git a/drivers/cxl/core/port.c b/drivers/cxl/core/port.c
index 4d0cefb41285..62a738c62147 100644
--- a/drivers/cxl/core/port.c
+++ b/drivers/cxl/core/port.c
@@ -388,6 +388,10 @@ static struct attribute *cxl_decoder_root_attrs[] = {
 	&dev_attr_qos_class.attr,
 	SET_CXL_REGION_ATTR(create_pmem_region)
 	SET_CXL_REGION_ATTR(create_ram_region)
+	SET_CXL_REGION_ATTR(create_dynamic_ram_region)
+	SET_CXL_REGION_ATTR(create_dynamic_ram_shareable_region)
+	SET_CXL_REGION_ATTR(create_dynamic_ram_ro_region)
+	SET_CXL_REGION_ATTR(create_dynamic_ram_shareable_ro_region)
 	SET_CXL_REGION_ATTR(delete_region)
 	NULL,
 };
@@ -417,6 +421,13 @@ static umode_t cxl_root_decoder_visible(struct kobject *kobj, struct attribute *
 	if (a == CXL_REGION_ATTR(create_ram_region) && !can_create_ram(cxlrd))
 		return 0;
 
+	if ((a == CXL_REGION_ATTR(create_dynamic_ram_region) ||
+	     a == CXL_REGION_ATTR(create_dynamic_ram_shareable_region) ||
+	     a == CXL_REGION_ATTR(create_dynamic_ram_ro_region) ||
+	     a == CXL_REGION_ATTR(create_dynamic_ram_shareable_ro_region)) &&
+	    !can_create_ram(cxlrd))
+		return 0;
+
 	if (a == CXL_REGION_ATTR(delete_region) &&
 	    !(can_create_pmem(cxlrd) || can_create_ram(cxlrd)))
 		return 0;
diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
index d54359049050..be73bcffb4c9 100644
--- a/drivers/cxl/core/region.c
+++ b/drivers/cxl/core/region.c
@@ -2866,7 +2866,8 @@ static struct cxl_region *__create_region(struct cxl_root_decoder *cxlrd,
 }
 
 static ssize_t create_region_store(struct device *dev, const char *buf,
-				   size_t len, enum cxl_partition_mode mode)
+				   size_t len, enum cxl_partition_mode mode,
+				   bool shareable, bool read_only)
 {
 	struct cxl_root_decoder *cxlrd = to_cxl_root_decoder(dev);
 	struct cxl_region *cxlr;
@@ -2881,7 +2882,7 @@ static ssize_t create_region_store(struct device *dev, const char *buf,
 		return rc;
 
 	cxlr = __create_region(cxlrd, mode, id, CXL_DECODER_HOSTONLYMEM,
-			       false, false);
+			       shareable, read_only);
 	if (IS_ERR(cxlr))
 		return PTR_ERR(cxlr);
 
@@ -2892,7 +2893,8 @@ static ssize_t create_pmem_region_store(struct device *dev,
 					struct device_attribute *attr,
 					const char *buf, size_t len)
 {
-	return create_region_store(dev, buf, len, CXL_PARTMODE_PMEM);
+	return create_region_store(dev, buf, len, CXL_PARTMODE_PMEM, false,
+				   false);
 }
 DEVICE_ATTR_RW(create_pmem_region);
 
@@ -2900,10 +2902,33 @@ static ssize_t create_ram_region_store(struct device *dev,
 				       struct device_attribute *attr,
 				       const char *buf, size_t len)
 {
-	return create_region_store(dev, buf, len, CXL_PARTMODE_RAM);
+	return create_region_store(dev, buf, len, CXL_PARTMODE_RAM, false,
+				   false);
 }
 DEVICE_ATTR_RW(create_ram_region);
 
+/* One create file per DC flavor; the region's flavor is fixed at creation */
+#define CXL_DC_CREATE_REGION_ATTR(name, shareable, read_only)		\
+static ssize_t name##_show(struct device *dev,				\
+			   struct device_attribute *attr, char *buf)	\
+{									\
+	return __create_region_show(to_cxl_root_decoder(dev), buf);	\
+}									\
+static ssize_t name##_store(struct device *dev,				\
+			    struct device_attribute *attr,		\
+			    const char *buf, size_t len)		\
+{									\
+	return create_region_store(dev, buf, len,			\
+				   CXL_PARTMODE_DYNAMIC_RAM, shareable,	\
+				   read_only);				\
+}									\
+DEVICE_ATTR_RW(name)
+
+CXL_DC_CREATE_REGION_ATTR(create_dynamic_ram_region, false, false);
+CXL_DC_CREATE_REGION_ATTR(create_dynamic_ram_shareable_region, true, false);
+CXL_DC_CREATE_REGION_ATTR(create_dynamic_ram_ro_region, false, true);
+CXL_DC_CREATE_REGION_ATTR(create_dynamic_ram_shareable_ro_region, true, true);
+
 static ssize_t region_show(struct device *dev, struct device_attribute *attr,
 			   char *buf)
 {
-- 
2.43.0

