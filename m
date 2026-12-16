Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385252;
	b=2KhDgByxQkY7Klq5tio8S73aveUA8netCZs52VUt2BskGZyZtfSgcljH0XiwIN/xKCkK
	 +BMwT8PDWvyJMLk8KQ7r8+NFs8I8KkAOOEc+wdV7+2MTag5VD1fouA4vbXVICiR2HcEqf
	 wNMcDklLEB5qvX5X6Lrj3mZd67KJRvqkqbWJynT0zqJUs9ERNk8nEQoMiafUu32cGSYeP
	 kvN1/EXqzsrRsKKzHxEi43/IVQ2gOmulPMXaXuNJrsHsLbrJfbTrxF0rngWJPbPQL+wwK
	 V255EP4c+SpyduPyA+YihZgwSILsce2LUMljHkuM59nOiyYEoIz/kzjJsfkmoQKifrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D+ssVVfkMWXFbgYrbhAx9+OSvHDbvpuHois5/e3PmVQ=;
	b=Vf64PGntivjX/f8J7H8O+IgSmlbSfAJFJFDHQdzhl7fkVn9IyMcdu67nKTPZcU6FL9Jf
	 kEbkB65f6oRv9WEacjjRlJo5GlFA8mdvvouAynZNcZJB17QEGjimM/hq+SaCpQVIgiK94
	 hdxyWFDr1O9bIN70TqrYHgKC5DJ3S1x3QbVKs09zeKGvtRuZUSUco27fxLQAjpxpd2Oo8
	 cwmNQCCUcs9OnFMvjLw/MaVFmWyMCI1paWaF9bc8enHikEc+IEUYgIuNYvmH/UEFrtPV0
	 6fDM5yzWvtRrgHBxzxcca1ZaCdwx/zGUIosBFlbCjp6jJQK4cdK3uRRcm8WDxWkr7Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p40ieEmq;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B190606A31D
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 01:40:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B190606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p40ieEmq
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ffcf1681so1806792c88.1
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 17:40:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797385251; x=1797990051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D+ssVVfkMWXFbgYrbhAx9+OSvHDbvpuHois5/e3PmVQ=;
        b=p40ieEmqNQe/g/K1imk/ltJuFvwMRqXhnUS0El3lHaV/d9s17jGsw7N97uz/RJQi7P
         XBOxadbXay8q5hvubJFijVctdOYRDvbcCTN+Fme/TTZlw4cegl6XHHqb0aGB09j5Z4ad
         vhpzyL4VIohJDJJvB3nWKaCjAgNQhcohId/uQrs+jTjsVr30ZG4ofDH7CbSnJodPf2Qq
         y2LLQsepZVRvhs+r/HUtyS+skH1bTwOQCK6eMG2fsdqJpJ8O0m0jQ5C1qksyrZYDp5/t
         QWOD81EK6AYKPoYKqjHAlW6F5X6YuYIfw1up1P6uHhFNQQpyUOiG0HD5qx1PfHtLdIF0
         P4KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385251; x=1797990051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D+ssVVfkMWXFbgYrbhAx9+OSvHDbvpuHois5/e3PmVQ=;
        b=n9mhF2cqvZ5O9hAbGykSn444ndYTteF0Qr9ZqVpCeTzMVTfrYf+5O4F7R5JsNfTbJf
         QHnWNe9NtZeg/27Ic7ElI6plkgGB6jI6UGYyGdM8nqGlIqZfnEaSVYFWFURaZOnoIvay
         DuY61INONthc9Ec+UuJkkCFP0ZvO4rVCIqNpFELkf0zd9EZQZ/fX938ZFLAW4RRbNUoI
         oYyCZMtADBaRlJwNDdZonBrXyYe+aKslx87hDm/QxO73QabJTWDrtyTb+B8R5gurW1tB
         GCc/qnwIgce2eemc/ijQ1b6ljaUs1jk+dcX7nGA6bKu3xNBkbIrw98bWYnQC+ERrWsBD
         HODg==
X-Gm-Message-State: AB4q+uGgxPwmb5rEsOuhoD58Ia1yEzNPYZhBoPcE/h8f6r2WUTArWpXc
	p55K5bpfwNlo2ceucvBsuhGNGEBS0SLfusALPhIfCHEiEDl+6CYXCkWzZ4b+PrNP
X-Gm-Gg: AZFdTZd69sbvFfNmMnx8n2mtfWcOnDSulM/1hAaV8Qp90dcMl049KPix9qrm2MdFVQf
	xBk8AsxoDy2jPuBMfJvignMICTwutL9d42fOAy0I2BVeAItR97+f6C0go+TSAZm4Bs83T6gfpE/
	+nC8GGjypDUNpGQsXa49n3Tiaic2E6adIt4PMrT+ruAcG43udxhzbfcvZf0ZgyHbGDQEFjqQKiS
	oFgmcS5r1y9y9TK0erBbyFPlAFNNYlipeZWAttlMCdnCQZC0tm0vOmmUC0QfM6o41N0FnmlK7WR
	A3kjwk4yZWzlAht5iwdnbiTdhgHxjZo/oaDeuKwoooOH5XDLuy0faVjZ9fhw485ivyz/gy6lnTq
	91TMs0F0HvgTr2cpsy1SG4Y1REjq7jhEi3Y4QoB1Nw3uIH9k54jCOv82qlafCL6lrFWHhOR1HOe
	AxBYrVs5F5PX8Wfmj84wNf0tfl0qS6rCCjlOpQH/KjPGqC23BNGUJzE5ZQNSKflOd53cYMuGw12
	sUMp+Jdc2Q1UrpoEHUj4U6gmy59OHmK/alKIgFUNYV2koi2GIlIFLZboYnAzco42KeJnhlUHce2
	efvkD4MLeOK/+8zL7m/H214gqvRtsyPGP7grRD9nYicntyzBg3gb+egctOgSQ6lfigyKTh2vF3I
	TAMrcPmvU
X-Received: by 2002:a05:7301:e0a:b0:389:cbf4:eb31 with SMTP id 5a478bee46e88-38a540bcffdmr1617884eec.8.1797385251298;
        Tue, 15 Dec 2026 17:40:51 -0800 (PST)
Received: from cxlqual.. ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1da8sm7978385eec.2.2026.12.15.17.40.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:40:50 -0800 (PST)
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
Subject: [PATCH v2 15/20] cxl/mem: Expose dynamic ram 1 partition in sysfs
Date: Wed, 16 Dec 2026 10:36:33 +0900
Message-ID: <20261216014157.17959-16-anisa.su887@gmail.com>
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

To properly configure CXL regions user space will need to know the
details of the dynamic ram partition.

Expose the first dynamic ram partition through sysfs as
memX/dynamic_ram_1/, with its size, qos_class, and the shareable and
read-only properties the device reports for it in CDAT DSMAS. The
directory is positional, named after the partition's place among the
device's DC partitions in DPA order; the properties are files within it
because they are reported after the memdev registers, and because a
partition may be any combination of them. The two property files tell
user space which selector to write to an endpoint decoder's 'mode' to
point at this partition.

The group is visible only while DCD is enabled for the device: the
partition stays in the DPA layout when the CDAT check disables DCD
after probe, so key visibility on the flag rather than on partition
size and re-evaluate the group at that point.

Signed-off-by: Ira Weiny <iweiny@kernel.org>
Co-developed-by: Anisa Su <anisa.su@samsung.com>
Signed-off-by: Anisa Su <anisa.su@samsung.com>
Tested-by: Wonjae Lee <wj28.lee@samsung.com>
Tested-by: Junhee Park <jh9934.park@samsung.com>
Tested-by: Heesoo Kim <habil.kim@samsung.com>
---
 Documentation/ABI/testing/sysfs-bus-cxl |  43 ++++++++++
 drivers/cxl/core/cdat.c                 |   5 ++
 drivers/cxl/core/memdev.c               | 103 ++++++++++++++++++++++++
 drivers/cxl/pci.c                       |  13 ++-
 include/cxl/cxl.h                       |   2 +
 5 files changed, 165 insertions(+), 1 deletion(-)

diff --git a/Documentation/ABI/testing/sysfs-bus-cxl b/Documentation/ABI/testing/sysfs-bus-cxl
index 0d4baf77283c..de3a5f76cfc1 100644
--- a/Documentation/ABI/testing/sysfs-bus-cxl
+++ b/Documentation/ABI/testing/sysfs-bus-cxl
@@ -89,6 +89,49 @@ Description:
 		and there are platform specific performance related
 		side-effects that may result. First class-id is displayed.
 
+What:		/sys/bus/cxl/devices/memX/dynamic_ram_1/size
+Date:		November, 2026
+KernelVersion:	v7.5
+Contact:	linux-cxl@vger.kernel.org
+Description:
+		(RO) The first Dynamic RAM partition capacity as bytes. The
+		dynamic_ram_1 directory is present only when the driver has
+		enabled dynamic capacity for the device.
+
+
+What:		/sys/bus/cxl/devices/memX/dynamic_ram_1/qos_class
+Date:		November, 2026
+KernelVersion:	v7.5
+Contact:	linux-cxl@vger.kernel.org
+Description:
+		(RO) For CXL host platforms that support "QoS Telemetry"
+		this attribute conveys a comma delimited list of platform
+		specific cookies that identifies a QoS performance class
+		for the partition of the CXL mem device. These
+		class-ids can be compared against a similar "qos_class"
+		published for a root decoder. While it is not required
+		that the endpoints map their local memory-class to a
+		matching platform class, mismatches are not recommended
+		and there are platform specific performance related
+		side-effects that may result. First class-id is displayed.
+
+
+What:		/sys/bus/cxl/devices/memX/dynamic_ram_1/shareable
+What:		/sys/bus/cxl/devices/memX/dynamic_ram_1/read_only
+Date:		November, 2026
+KernelVersion:	v7.5
+Contact:	linux-cxl@vger.kernel.org
+Description:
+		(RO) 1 if the device reports the partition as shareable,
+		respectively read-only, in its CDAT DSMAS flags, 0 otherwise.
+		Present once the device's CDAT has been read, which happens
+		when its endpoint port probes; absent until then.
+		Both properties are fixed by the device: shareable capacity
+		may be offered to more than one host, and read-only capacity
+		drops writes. Together they select the dynamic capacity
+		selector a decoder must be written with to point at this
+		partition, see /sys/bus/cxl/devices/decoderX.Y/mode.
+
 
 What:		/sys/bus/cxl/devices/memX/serial
 Date:		January, 2022
diff --git a/drivers/cxl/core/cdat.c b/drivers/cxl/core/cdat.c
index f5f86b69c86d..fc2a831546dc 100644
--- a/drivers/cxl/core/cdat.c
+++ b/drivers/cxl/core/cdat.c
@@ -290,6 +290,8 @@ static void cxl_dcd_dsmas_missing(struct cxl_dev_state *cxlds, const char *why)
 	dev_warn(cxlds->dev, "DC partition has no valid DSMAS entry (%s), disabling DCD\n",
 		 why);
 	cxl_disable_dcd(mds);
+	/* The memdev is already registered; hide its dynamic_ram_1 group */
+	cxl_memdev_update_perf(cxlds->cxlmd);
 }
 
 enum cxl_dsmas_apply {
@@ -343,6 +345,7 @@ static void cxl_memdev_apply_dsmas(struct cxl_dev_state *cxlds,
 			if (part->mode == CXL_PARTMODE_DYNAMIC_RAM) {
 				part->shareable = dent->shareable;
 				part->read_only = dent->read_only;
+				part->dsmas_applied = true;
 				dc_matched = true;
 			}
 			break;
@@ -496,6 +499,8 @@ void cxl_endpoint_parse_cdat(struct cxl_port *port)
 	if (rc) {
 		dev_dbg(&port->dev, "Failed to do perf coord calculations.\n");
 		cxl_memdev_apply_dsmas(cxlds, dsmas_xa, CXL_DSMAS_APPLY_FLAGS);
+		/* The DC partition's flags are known now; show them */
+		cxl_memdev_update_perf(cxlmd);
 		return;
 	}
 
diff --git a/drivers/cxl/core/memdev.c b/drivers/cxl/core/memdev.c
index e9ff842ebfd2..08cfc64aa742 100644
--- a/drivers/cxl/core/memdev.c
+++ b/drivers/cxl/core/memdev.c
@@ -103,6 +103,32 @@ static ssize_t pmem_size_show(struct device *dev, struct device_attribute *attr,
 static struct device_attribute dev_attr_pmem_size =
 	__ATTR(size, 0444, pmem_size_show, NULL);
 
+/* The @nth dynamic ram partition in DPA order, or NULL */
+static struct cxl_dpa_partition *cxl_dc_partition(struct cxl_dev_state *cxlds,
+						  int nth)
+{
+	for (int i = 0; i < cxlds->nr_partitions; i++) {
+		if (cxlds->part[i].mode != CXL_PARTMODE_DYNAMIC_RAM)
+			continue;
+		if (!nth--)
+			return &cxlds->part[i];
+	}
+	return NULL;
+}
+
+static ssize_t dynamic_ram_1_size_show(struct device *dev,
+				       struct device_attribute *attr, char *buf)
+{
+	struct cxl_memdev *cxlmd = to_cxl_memdev(dev);
+	struct cxl_dpa_partition *part = cxl_dc_partition(cxlmd->cxlds, 0);
+	unsigned long long len = resource_size(&part->res);
+
+	return sysfs_emit(buf, "%#llx\n", len);
+}
+
+static struct device_attribute dev_attr_dynamic_ram_1_size =
+	__ATTR(size, 0444, dynamic_ram_1_size_show, NULL);
+
 static ssize_t serial_show(struct device *dev, struct device_attribute *attr,
 			   char *buf)
 {
@@ -445,6 +471,52 @@ static struct attribute *cxl_memdev_pmem_attributes[] = {
 	NULL,
 };
 
+static ssize_t dynamic_ram_1_qos_class_show(struct device *dev,
+					    struct device_attribute *attr, char *buf)
+{
+	struct cxl_memdev *cxlmd = to_cxl_memdev(dev);
+	struct cxl_dpa_partition *part = cxl_dc_partition(cxlmd->cxlds, 0);
+
+	return sysfs_emit(buf, "%d\n", part->perf.qos_class);
+}
+
+static struct device_attribute dev_attr_dynamic_ram_1_qos_class =
+	__ATTR(qos_class, 0444, dynamic_ram_1_qos_class_show, NULL);
+
+static ssize_t dynamic_ram_1_shareable_show(struct device *dev,
+					    struct device_attribute *attr,
+					    char *buf)
+{
+	struct cxl_memdev *cxlmd = to_cxl_memdev(dev);
+	struct cxl_dpa_partition *part = cxl_dc_partition(cxlmd->cxlds, 0);
+
+	return sysfs_emit(buf, "%d\n", part->shareable);
+}
+
+static struct device_attribute dev_attr_dynamic_ram_1_shareable =
+	__ATTR(shareable, 0444, dynamic_ram_1_shareable_show, NULL);
+
+static ssize_t dynamic_ram_1_read_only_show(struct device *dev,
+					    struct device_attribute *attr,
+					    char *buf)
+{
+	struct cxl_memdev *cxlmd = to_cxl_memdev(dev);
+	struct cxl_dpa_partition *part = cxl_dc_partition(cxlmd->cxlds, 0);
+
+	return sysfs_emit(buf, "%d\n", part->read_only);
+}
+
+static struct device_attribute dev_attr_dynamic_ram_1_read_only =
+	__ATTR(read_only, 0444, dynamic_ram_1_read_only_show, NULL);
+
+static struct attribute *cxl_memdev_dynamic_ram_1_attributes[] = {
+	&dev_attr_dynamic_ram_1_size.attr,
+	&dev_attr_dynamic_ram_1_qos_class.attr,
+	&dev_attr_dynamic_ram_1_shareable.attr,
+	&dev_attr_dynamic_ram_1_read_only.attr,
+	NULL,
+};
+
 static ssize_t ram_qos_class_show(struct device *dev,
 				  struct device_attribute *attr, char *buf)
 {
@@ -521,6 +593,35 @@ static struct attribute_group cxl_memdev_pmem_attribute_group = {
 	.is_visible = cxl_pmem_visible,
 };
 
+static umode_t cxl_dynamic_ram_1_visible(struct kobject *kobj, struct attribute *a, int n)
+{
+	struct device *dev = kobj_to_dev(kobj);
+	struct cxl_memdev *cxlmd = to_cxl_memdev(dev);
+	struct cxl_dev_state *cxlds = cxlmd->cxlds;
+	struct cxl_memdev_state *mds = to_cxl_memdev_state(cxlds);
+	struct cxl_dpa_partition *part = cxl_dc_partition(cxlds, 0);
+
+	if (!mds || !cxl_dcd_supported(mds) || !part)
+		return SYSFS_GROUP_INVISIBLE;
+
+	if (a == &dev_attr_dynamic_ram_1_qos_class.attr &&
+	    part->perf.qos_class == CXL_QOS_CLASS_INVALID)
+		return 0;
+
+	if ((a == &dev_attr_dynamic_ram_1_shareable.attr ||
+	     a == &dev_attr_dynamic_ram_1_read_only.attr) &&
+	    !part->dsmas_applied)
+		return 0;
+
+	return a->mode;
+}
+
+static struct attribute_group cxl_memdev_dynamic_ram_1_attribute_group = {
+	.name = "dynamic_ram_1",
+	.attrs = cxl_memdev_dynamic_ram_1_attributes,
+	.is_visible = cxl_dynamic_ram_1_visible,
+};
+
 static umode_t cxl_memdev_security_visible(struct kobject *kobj,
 					   struct attribute *a, int n)
 {
@@ -549,6 +650,7 @@ static const struct attribute_group *cxl_memdev_attribute_groups[] = {
 	&cxl_memdev_attribute_group,
 	&cxl_memdev_ram_attribute_group,
 	&cxl_memdev_pmem_attribute_group,
+	&cxl_memdev_dynamic_ram_1_attribute_group,
 	&cxl_memdev_security_attribute_group,
 	NULL,
 };
@@ -557,6 +659,7 @@ void cxl_memdev_update_perf(struct cxl_memdev *cxlmd)
 {
 	sysfs_update_group(&cxlmd->dev.kobj, &cxl_memdev_ram_attribute_group);
 	sysfs_update_group(&cxlmd->dev.kobj, &cxl_memdev_pmem_attribute_group);
+	sysfs_update_group(&cxlmd->dev.kobj, &cxl_memdev_dynamic_ram_1_attribute_group);
 }
 EXPORT_SYMBOL_NS_GPL(cxl_memdev_update_perf, "CXL");
 
diff --git a/drivers/cxl/pci.c b/drivers/cxl/pci.c
index c2673f2f7923..8fff35e88e4f 100644
--- a/drivers/cxl/pci.c
+++ b/drivers/cxl/pci.c
@@ -918,9 +918,9 @@ static int cxl_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	struct cxl_dev_state *cxlds;
 	struct cxl_register_map map;
 	struct cxl_memdev *cxlmd;
+	bool irq_avail, dcd_supported;
 	int rc, pmu_count;
 	unsigned int i;
-	bool irq_avail;
 	u16 dvsec;
 
 	rc = pcim_enable_device(pdev);
@@ -1029,10 +1029,21 @@ static int cxl_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	if (rc)
 		dev_dbg(&pdev->dev, "No CXL FWCTL setup\n");
 
+	dcd_supported = cxl_dcd_supported(mds);
 	rc = cxl_event_config(host_bridge, mds, irq_avail);
 	if (rc)
 		return rc;
 
+	/*
+	 * cxl_event_config() may have disabled DCD; dynamic_ram_1 is keyed on
+	 * it.  The memdev lock serializes the refresh with the one the endpoint
+	 * port probe makes under cxl_mem_probe(), which holds it.
+	 */
+	if (dcd_supported && !cxl_dcd_supported(mds)) {
+		scoped_guard(device, &cxlmd->dev)
+			cxl_memdev_update_perf(cxlmd);
+	}
+
 	pmu_count = cxl_count_regblock(pdev, CXL_REGLOC_RBI_PMU);
 	if (pmu_count < 0)
 		return pmu_count;
diff --git a/include/cxl/cxl.h b/include/cxl/cxl.h
index 1c04a7823f64..40fcd525c5ca 100644
--- a/include/cxl/cxl.h
+++ b/include/cxl/cxl.h
@@ -164,6 +164,7 @@ enum cxl_partition_mode {
  * @handle: DSMAS handle that represents this partition
  * @shareable: Is the partition shareable (from its CDAT DSMAS entry)
  * @read_only: Is the partition read-only (from its CDAT DSMAS entry)
+ * @dsmas_applied: @shareable and @read_only have been read from CDAT
  */
 struct cxl_dpa_partition {
 	struct resource res;
@@ -172,6 +173,7 @@ struct cxl_dpa_partition {
 	u8 handle;
 	bool shareable;
 	bool read_only;
+	bool dsmas_applied;
 };
 
 #define CXL_NR_PARTITIONS_MAX 3
-- 
2.43.0

