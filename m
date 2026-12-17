Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504556;
	b=XA32vZ0jXjHCM4UuUGZ2GqTBs8QTcu99zbIIjUmZWhleQVRREYT6HZ94ozolkmOwZe4D
	 1Rv5DHcf2dxZFsWVMDe6M6Kf6JYloJ1midAhLKtpxMDlxh081T/Dpau8ERJB0pnHIVgQp
	 qvq/FHKlxHkbtHRs0Z4ZikM1DmHq6HxjehHcArZ1ilgeWsI9ixdWHSI03GUpYu3brrmdV
	 sdReqcy70mjnqY1IRT3iCqmWmQFbYpZV8qeSJ8rpBRuU19UEv4HVhjYvIuC1K/+MrG6s3
	 YhMndppGc7cSCFCty6vSEAkpFPNoTgdWWdsgVLrjhk8fhyly1SgRiVC1KcxZsrjlskw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504556;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=M752E1Wh37IM+i2epA/ieRqZ/fbpbFCoUjLKh/9YDZ8=;
	b=bXzo9cik5QFWY7F84ffmnZyOEL9xi+W/WXDxZsdwdv3gLsIo9CmtmXc9dtg67BhmX/+6
	 d0eKEziXnMsAmq+OfAX34Y+yOCW299/KtsMV1XbDCBRWHaWQ/58Pwv5gGhV2XPQ5mztho
	 qVkxNOPwSMYsi1LsR5QQoz36GkZXD/L3+yR1cRCEbPL18BbZs2lmzfBMNI6W3QdmUn3px
	 aO9htXOfb5C7gvTyzFP+d77Svxd0viIdRXN3XIRKDFWH+b7zKNlSvHJD3ENCA7bD5Bb27
	 2eTbzbzoouB5OeH2XvzEV+OYwb22hQBwdrpBgtgnmNfHr5Orw5JN5D4vCPIJiJoPT2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=WHCaHfLN;
	arc=none smtp.remote-ip=203.254.224.34
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2269B606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 10:49:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2269B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=WHCaHfLN
Received: from epcas5p4.samsung.com (unknown [182.195.41.42])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261217104906epoutp04dc981e640664c40187426f450ee0dbfc~yBNyb3NFq1003110031epoutp04O
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 10:49:06 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261217104906epoutp04dc981e640664c40187426f450ee0dbfc~yBNyb3NFq1003110031epoutp04O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797504546;
	bh=M752E1Wh37IM+i2epA/ieRqZ/fbpbFCoUjLKh/9YDZ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=WHCaHfLNnrfK6A2Y0f9OneimGbdSWD18Fc4JzOL1khNE3AbcWWzZUx6YxBqzGGfDy
	 I1lBMdA/D0LUCsAFKPhf71VUy3C+X/r+OKDXRGEnR4WxWEZYAXd419c3rgwbTG+zvF
	 HwiQ6lBtaNPd/mWXeBxoS2GJJkgPbCzvr6qtfIbQ=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPS id
	20261217104906epcas5p209c6e4562c756a38732f9d6b9133335a~yBNyAdqVo2863028630epcas5p2r;
	Thu, 17 Dec 2026 10:49:06 +0000 (GMT)
Received: from epcas5p1.samsung.com (unknown [182.195.38.93]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jqnb54NTLz6B9m9; Thu, 17 Dec
	2026 10:49:05 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPA id
	20261217100646epcas5p34a6ddcee10f34a674a0c4c6677ff59a9~yAo0tUKao3128831288epcas5p3Z;
	Thu, 17 Dec 2026 10:06:46 +0000 (GMT)
Received: from arun-B560M-DS3H-V2.samsungds.net (unknown [107.99.41.170]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261217100644epsmtip10580aab3f9870bc337a33cf7d2e879e8~yAozI8Fq-2996129961epsmtip1G;
	Thu, 17 Dec 2026 10:06:44 +0000 (GMT)
From: Arun George <arun.george@samsung.com>
To: linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net,
	jic23@kernel.org, dave@stgolabs.net, david@kernel.org, ljs@kernel.org
Cc: arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com,
	Arun George <arun.george@samsung.com>, Vikash Kumar <vikash.k5@samsung.com>
Subject: [RFC PATCH 01/14] cxl/cram: introduce CRAM core driver and add
 detection
Date: Thu, 17 Dec 2026 23:23:40 +0530
Message-Id: <20261217175353.3734845-2-arun.george@samsung.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217175353.3734845-1-arun.george@samsung.com>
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
X-CMS-MailID: 20261217100646epcas5p34a6ddcee10f34a674a0c4c6677ff59a9
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261217100646epcas5p34a6ddcee10f34a674a0c4c6677ff59a9
References: <20261217175353.3734845-1-arun.george@samsung.com>
	<CGME20261217100646epcas5p34a6ddcee10f34a674a0c4c6677ff59a9@epcas5p3.samsung.com>

Add a CRAM core driver that takes ownership of a CXL Compressed RAM
(CRAM) region when a matching vendor driver binds. It otherwise leaves
it as DAX in the normal enumeration sequence. The CRAM core provides
the vendor registration infra, mailbox helpers, and probe/teardown.

Detection is done through the auxiliary bus at region probe. It should
ideally be done through CDAT DSMAS entries where the CRAM region is
indicated though specific bits. But none such support is standardized
yet. So falling back to auxilary bus method.

Adds a config option CONFIG_CXL_CRAM to enable/disable CRAM feature.

Signed-off-by: Vikash Kumar <vikash.k5@samsung.com>
Signed-off-by: Arun George <arun.george@samsung.com>
---
 drivers/cxl/Kconfig       |   2 +
 drivers/cxl/Makefile      |   3 +
 drivers/cxl/core/region.c |  53 +++++++++++++
 drivers/cxl/cram/Kconfig  |  16 ++++
 drivers/cxl/cram/Makefile |   5 ++
 drivers/cxl/cram/cram.c   | 153 ++++++++++++++++++++++++++++++++++++++
 drivers/cxl/cram/cram.h   |  35 +++++++++
 drivers/cxl/cram/vendor.c | 104 ++++++++++++++++++++++++++
 include/cxl/cram_vendor.h |  43 +++++++++++
 9 files changed, 414 insertions(+)
 create mode 100644 drivers/cxl/cram/Kconfig
 create mode 100644 drivers/cxl/cram/Makefile
 create mode 100644 drivers/cxl/cram/cram.c
 create mode 100644 drivers/cxl/cram/cram.h
 create mode 100644 drivers/cxl/cram/vendor.c
 create mode 100644 include/cxl/cram_vendor.h

diff --git a/drivers/cxl/Kconfig b/drivers/cxl/Kconfig
index 80aeb0d556bd..62790febcb9b 100644
--- a/drivers/cxl/Kconfig
+++ b/drivers/cxl/Kconfig
@@ -243,4 +243,6 @@ config CXL_ATL
 	depends on CXL_REGION
 	depends on ACPI_PRMT && AMD_NB
 
+source "drivers/cxl/cram/Kconfig"
+
 endif
diff --git a/drivers/cxl/Makefile b/drivers/cxl/Makefile
index 2caa90fa4bf2..a17737b0b559 100644
--- a/drivers/cxl/Makefile
+++ b/drivers/cxl/Makefile
@@ -2,12 +2,15 @@
 
 # Order is important here for the built-in case:
 # - 'core' first for fundamental init
+# - 'cram' next so that its aux driver could be checked and falls back
+#   when nobody claims it
 # - 'port' before platform root drivers like 'acpi' so that CXL-root ports
 #   are immediately enabled
 # - 'mem' and 'pmem' before endpoint drivers so that memdevs are
 #   immediately enabled
 # - 'pci' last, also mirrors the hardware enumeration hierarchy
 obj-y += core/
+obj-$(CONFIG_CXL_CRAM) += cram/
 obj-$(CONFIG_CXL_PORT) += cxl_port.o
 obj-$(CONFIG_CXL_ACPI) += cxl_acpi.o
 obj-$(CONFIG_CXL_PMEM) += cxl_pmem.o
diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
index 1e211542b6b6..3410782ccfed 100644
--- a/drivers/cxl/core/region.c
+++ b/drivers/cxl/core/region.c
@@ -4,6 +4,7 @@
 #include <linux/genalloc.h>
 #include <linux/debugfs.h>
 #include <linux/device.h>
+#include <linux/auxiliary_bus.h>
 #include <linux/module.h>
 #include <linux/memory.h>
 #include <linux/slab.h>
@@ -4190,6 +4191,50 @@ static bool cxl_region_has_memdev_attach(struct cxl_region *cxlr)
 	return false;
 }
 
+#ifdef CONFIG_CXL_CRAM
+/*
+ * Attempt CRAM creation on a CXL Region.
+ *
+ * The CRAM core creates a "cxl.cram" auxiliary device and binds its
+ * driver synchronously. Return: 1 if CRAM claimed the region, 0 if not,
+ * or -errno on errors.
+ */
+static int cxl_region_claim_cram(struct cxl_region *cxlr)
+{
+	struct auxiliary_device *auxdev;
+	bool bound;
+
+	auxdev = auxiliary_device_create(&cxlr->dev, "cxl", "cram", cxlr,
+					 cxlr->id);
+	if (!auxdev) {
+		dev_dbg(&cxlr->dev, "cxl.cram aux create failed\n");
+		return 0;
+	}
+
+	device_lock(&auxdev->dev);
+	bound = device_is_bound(&auxdev->dev);
+	device_unlock(&auxdev->dev);
+
+	if (!bound) {
+		auxiliary_device_destroy(auxdev);
+		dev_dbg(&cxlr->dev, "no CRAM driver bound\n");
+		return 0;
+	}
+
+	if (devm_add_action_or_reset(&cxlr->dev,
+				     auxiliary_device_destroy, auxdev))
+		return -ENOMEM;
+
+	return 1;
+}
+#else
+static int cxl_region_claim_cram(struct cxl_region *cxlr)
+{
+	(void)cxlr;
+	return 0;
+}
+#endif
+
 static int cxl_region_probe(struct device *dev)
 {
 	struct cxl_region *cxlr = to_cxl_region(dev);
@@ -4247,6 +4292,14 @@ static int cxl_region_probe(struct device *dev)
 					p->res->start, p->res->end, cxlr,
 					is_system_ram) > 0)
 			return 0;
+
+		if (IS_ENABLED(CONFIG_CXL_CRAM)) {
+			int claimed = cxl_region_claim_cram(cxlr);
+
+			if (claimed > 0)  /* claimed */
+				return 0;
+			/* Fall back on unclaimed or errors */
+		}
 		return devm_cxl_add_dax_region(cxlr);
 	default:
 		dev_dbg(&cxlr->dev, "unsupported region mode: %d\n",
diff --git a/drivers/cxl/cram/Kconfig b/drivers/cxl/cram/Kconfig
new file mode 100644
index 000000000000..b69de1acf2a2
--- /dev/null
+++ b/drivers/cxl/cram/Kconfig
@@ -0,0 +1,16 @@
+# SPDX-License-Identifier: GPL-2.0-only
+config CXL_CRAM
+	bool "CXL: CRAM compressed memory core driver"
+	depends on CXL_REGION
+	depends on CXL_MEM
+	select AUXILIARY_BUS
+	help
+	  Core driver for CXL Type-3 compressed-memory (CRAM) devices.
+
+	  The CXL core offers each CXL RAM region to this driver through a
+	  "cxl.cram" auxiliary device.  When a CRAM vendor driver claims the
+	  device, CRAM owns the region; otherwise the normal enumeration
+          continues.
+
+	  Say Y to include CRAM support.  Device-specific support is
+	  provided by vendor drivers selected separately.
diff --git a/drivers/cxl/cram/Makefile b/drivers/cxl/cram/Makefile
new file mode 100644
index 000000000000..2efe1d7f8048
--- /dev/null
+++ b/drivers/cxl/cram/Makefile
@@ -0,0 +1,5 @@
+# SPDX-License-Identifier: GPL-2.0
+ccflags-y += -I$(srctree)/drivers/cxl
+
+obj-$(CONFIG_CXL_CRAM) += cxl_cram.o
+cxl_cram-y := cram.o vendor.o
diff --git a/drivers/cxl/cram/cram.c b/drivers/cxl/cram/cram.c
new file mode 100644
index 000000000000..cbe728d2fd40
--- /dev/null
+++ b/drivers/cxl/cram/cram.c
@@ -0,0 +1,153 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * cram.c - core driver for CXL compressed-memory (CRAM) devices
+ *
+ * The CXL core offers each CXL RAM region to this driver through a
+ * "cxl.cram" auxiliary device.  A CRAM vendor driver claims the device
+ * when the endpoint's PCI vendor:device ID matches a registered ops
+ * table; if nothing claims it, the CXL core continues regular enumeration.
+ *
+ * This driver owns the per-device context and dispatches to the vendor
+ * callbacks.  Device-specific mailbox commands are implemented by vendor
+ * drivers, which register a struct cxl_cram_vendor_ops against the
+ * endpoint's PCI vendor:device ID.
+ */
+
+#include <linux/module.h>
+#include <linux/device.h>
+#include <linux/slab.h>
+#include <linux/auxiliary_bus.h>
+#include <linux/pci.h>
+#include <linux/numa.h>
+#include <cxl/cxl.h>
+#include <cxl/cram_vendor.h>
+#include "cxl.h"
+#include "cxlmem.h"
+#include "cram.h"
+
+static struct auxiliary_driver cxl_cram_driver;
+
+void cxl_cram_attach_pending(void)
+{
+	int rc = driver_attach(&cxl_cram_driver.driver);
+
+	if (rc < 0)
+		pr_debug("cxl_cram: attach pass reported %d\n", rc);
+}
+
+static int cxl_cram_probe(struct auxiliary_device *auxdev,
+			  const struct auxiliary_device_id *id)
+{
+	struct cxl_region *cxlr = auxdev->dev.platform_data;
+	struct cxl_region_params *p = &cxlr->params;
+	const struct cxl_cram_vendor_ops *vops;
+	struct cxl_endpoint_decoder *cxled;
+	struct cxl_dev_state *cxlds;
+	struct cxl_cram_ctx *ctx;
+	struct pci_dev *pdev;
+	int nid, rc;
+
+	/* Support only one target for now. */
+	if (p->nr_targets != 1)
+		return -ENXIO;
+
+	cxled = p->targets[0];
+	cxlds = cxled_to_memdev(cxled)->cxlds;
+	if (!dev_is_pci(cxlds->dev))
+		return -ENODEV;
+	pdev = to_pci_dev(cxlds->dev);
+
+	vops = cxl_cram_vendor_lookup(pdev->vendor, pdev->device);
+	if (!vops) {
+		dev_dbg(&auxdev->dev,
+			"no CRAM vendor driver for %04x:%04x\n",
+			pdev->vendor, pdev->device);
+		return -ENODEV;
+	}
+
+	if (!try_module_get(vops->owner))
+		return -ENODEV;
+
+	nid = phys_to_target_node(cxlr->hpa_range.start);
+	if (nid == NUMA_NO_NODE) {
+		dev_err(&auxdev->dev, "no NUMA node for region HPA %pra\n",
+			&cxlr->hpa_range);
+		rc = -ENXIO;
+		goto err_module;
+	}
+
+	ctx = kzalloc_obj(*ctx, GFP_KERNEL);
+	if (!ctx) {
+		rc = -ENOMEM;
+		goto err_module;
+	}
+
+	ctx->cxlr = cxlr;
+	ctx->cxlds = cxlds;
+	ctx->cxl_mbox = &cxlds->cxl_mbox;
+	ctx->nid = nid;
+	ctx->range = cxlr->hpa_range;
+	ctx->vops = vops;
+
+	rc = vops->probe(ctx, &ctx->vendor_data);
+	if (rc) {
+		dev_err(&auxdev->dev, "vendor probe failed: %d\n", rc);
+		goto err_free;
+	}
+
+	dev_set_drvdata(&auxdev->dev, ctx);
+	dev_info(&auxdev->dev,
+		 "CRAM core bound: vendor %s, nid=%d, range=%pra\n",
+		 vops->name, nid, &ctx->range);
+	return 0;
+
+err_free:
+	kfree(ctx);
+err_module:
+	module_put(vops->owner);
+	return rc;
+}
+
+static void cxl_cram_remove(struct auxiliary_device *auxdev)
+{
+	struct cxl_cram_ctx *ctx = dev_get_drvdata(&auxdev->dev);
+
+	if (!ctx)
+		return;
+
+	if (ctx->vops->remove)
+		ctx->vops->remove(ctx->vendor_data);
+	module_put(ctx->vops->owner);
+	dev_info(&auxdev->dev, "CRAM core unbound from node %d\n", ctx->nid);
+	kfree(ctx);
+	dev_set_drvdata(&auxdev->dev, NULL);
+}
+
+static const struct auxiliary_device_id cxl_cram_id_table[] = {
+	{ .name = "cxl.cram" },
+	{},
+};
+MODULE_DEVICE_TABLE(auxiliary, cxl_cram_id_table);
+
+static struct auxiliary_driver cxl_cram_driver = {
+	.name = "cram",
+	.probe = cxl_cram_probe,
+	.remove = cxl_cram_remove,
+	.id_table = cxl_cram_id_table,
+};
+
+static int __init cxl_cram_init(void)
+{
+	return auxiliary_driver_register(&cxl_cram_driver);
+}
+
+static void __exit cxl_cram_exit(void)
+{
+	auxiliary_driver_unregister(&cxl_cram_driver);
+}
+module_init(cxl_cram_init);
+module_exit(cxl_cram_exit);
+
+MODULE_DESCRIPTION("CXL: CRAM compressed memory core driver");
+MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("CXL");
diff --git a/drivers/cxl/cram/cram.h b/drivers/cxl/cram/cram.h
new file mode 100644
index 000000000000..134e7054a452
--- /dev/null
+++ b/drivers/cxl/cram/cram.h
@@ -0,0 +1,35 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * cram.h - internal shared state for the CRAM core driver
+ */
+
+#ifndef _CXL_CRAM_INTERNAL_H
+#define _CXL_CRAM_INTERNAL_H
+
+#include <linux/types.h>
+#include <linux/range.h>
+#include <cxl/cxl.h>
+#include "cxl.h"
+#include "cxlmem.h"
+
+struct cxl_cram_vendor_ops;
+
+/* Per-device CRAM driver context. */
+struct cxl_cram_ctx {
+	struct cxl_region	*cxlr;
+	struct cxl_dev_state	*cxlds;
+	struct cxl_mailbox	*cxl_mbox;
+	const struct cxl_cram_vendor_ops *vops;
+	void			*vendor_data;
+
+	int			nid;
+	struct range		range;
+};
+
+/* vendor lookup */
+const struct cxl_cram_vendor_ops *cxl_cram_vendor_lookup(u16 vendor_id,
+							 u16 device_id);
+/* Helper to make sure that cram is attached after vendor registration */
+void cxl_cram_attach_pending(void);
+
+#endif /* _CXL_CRAM_INTERNAL_H */
diff --git a/drivers/cxl/cram/vendor.c b/drivers/cxl/cram/vendor.c
new file mode 100644
index 000000000000..de16f5252348
--- /dev/null
+++ b/drivers/cxl/cram/vendor.c
@@ -0,0 +1,104 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * vendor.c - CRAM vendor interface
+ */
+
+#include <linux/module.h>
+#include <linux/device.h>
+#include <linux/xarray.h>
+#include <cxl/mailbox.h>
+#include <cxl/cram_vendor.h>
+#include "cxl.h"
+#include "cxlmem.h"
+#include "cram.h"
+
+/* Vendor registry, keyed by (vendor_id << 16) | device_id. */
+static DEFINE_XARRAY(cxl_cram_vendors);
+static DEFINE_MUTEX(cxl_cram_vendors_lock);
+
+/**
+ * cxl_cram_vendor_register() - publish vendor ops for a device
+ * @ops: callback table; @probe is required.
+ *
+ * Registering triggers a driver_attach() so a vendor that registers
+ * after the core already probed (and rejected) its auxdev gets the
+ * device re-probed.
+ */
+int cxl_cram_vendor_register(const struct cxl_cram_vendor_ops *ops)
+{
+	unsigned long key;
+	int rc;
+
+	if (!ops || !ops->name || !ops->probe)
+		return -EINVAL;
+
+	key = (unsigned long)ops->vendor_id << 16 | ops->device_id;
+
+	mutex_lock(&cxl_cram_vendors_lock);
+	rc = xa_insert(&cxl_cram_vendors, key, (void *)ops, GFP_KERNEL);
+	mutex_unlock(&cxl_cram_vendors_lock);
+
+	if (!rc)
+		cxl_cram_attach_pending();
+
+	return rc;
+}
+EXPORT_SYMBOL_NS_GPL(cxl_cram_vendor_register, "CXL_CRAM");
+
+/**
+ * cxl_cram_vendor_unregister() - remove a vendor ops table
+ * @ops: the table passed to cxl_cram_vendor_register()
+ */
+void cxl_cram_vendor_unregister(const struct cxl_cram_vendor_ops *ops)
+{
+	unsigned long key;
+
+	if (!ops)
+		return;
+
+	key = (unsigned long)ops->vendor_id << 16 | ops->device_id;
+
+	mutex_lock(&cxl_cram_vendors_lock);
+	xa_erase(&cxl_cram_vendors, key);
+	mutex_unlock(&cxl_cram_vendors_lock);
+}
+EXPORT_SYMBOL_NS_GPL(cxl_cram_vendor_unregister, "CXL_CRAM");
+
+/* Look up the ops for an endpoint. */
+const struct cxl_cram_vendor_ops *
+cxl_cram_vendor_lookup(u16 vendor_id, u16 device_id)
+{
+	unsigned long key = (unsigned long)vendor_id << 16 | device_id;
+
+	return xa_load(&cxl_cram_vendors, key);
+}
+
+/**
+ * cxl_cram_mbox() - execute one mailbox command on the bound device
+ * @ctx: device context
+ * @opcode: vendor command opcode
+ * @in: input payload (may be NULL)
+ * @size_in: size of @in, in bytes (may be 0)
+ * @out: output buffer
+ * @size_out: size of @out, in bytes; the device may return less
+ * @min_out: minimum output size the vendor expects on success
+ *
+ * Thin wrapper over the CXL mailbox transport for vendor drivers.
+ * Return: 0 on success, -errno otherwise.
+ */
+int cxl_cram_mbox(struct cxl_cram_ctx *ctx, u16 opcode,
+		  const void *in, size_t size_in,
+		  void *out, size_t size_out, size_t min_out)
+{
+	struct cxl_mbox_cmd mbox_cmd = {
+		.opcode = opcode,
+		.payload_in = (void *)in,
+		.size_in = size_in,
+		.payload_out = out,
+		.size_out = size_out,
+		.min_out = min_out,
+	};
+
+	return cxl_internal_send_cmd(ctx->cxl_mbox, &mbox_cmd);
+}
+EXPORT_SYMBOL_NS_GPL(cxl_cram_mbox, "CXL_CRAM");
diff --git a/include/cxl/cram_vendor.h b/include/cxl/cram_vendor.h
new file mode 100644
index 000000000000..febadd389efc
--- /dev/null
+++ b/include/cxl/cram_vendor.h
@@ -0,0 +1,43 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Registration API for CRAM device vendor drivers.
+ *
+ * A vendor registers device-specific callbacks by PCI vendor:device ID.
+ */
+
+#ifndef _CXL_CRAM_VENDOR_H
+#define _CXL_CRAM_VENDOR_H
+
+#include <linux/types.h>
+
+struct cxl_cram_ctx;
+struct module;
+
+/**
+ * struct cxl_cram_vendor_ops - vendor callbacks for one device
+ * @owner: module owning these ops
+ * @name: vendor name
+ * @vendor_id: PCI vendor ID of the endpoint
+ * @device_id: PCI device ID of the endpoint
+ * @probe: bind to the device and return a vendor cookie
+ * @remove: optional; free the vendor cookie
+ */
+struct cxl_cram_vendor_ops {
+	struct module *owner;
+	const char *name;
+	u16 vendor_id;
+	u16 device_id;
+
+	int (*probe)(struct cxl_cram_ctx *ctx, void **vendor_data);
+	void (*remove)(void *vendor_data);
+};
+
+int cxl_cram_vendor_register(const struct cxl_cram_vendor_ops *ops);
+void cxl_cram_vendor_unregister(const struct cxl_cram_vendor_ops *ops);
+
+/* Execute one mailbox command on the bound device. */
+int cxl_cram_mbox(struct cxl_cram_ctx *ctx, u16 opcode,
+		  const void *in, size_t size_in,
+		  void *out, size_t size_out, size_t min_out);
+
+#endif /* _CXL_CRAM_VENDOR_H */
