Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504560;
	b=NmelePaGMEnkcER+Rg+3sA99Fu/2W1aGc2AXid4dfUlq2ORkrcXglu81bDD6EtFqh5O9
	 /YCkAsEqhk0yHEmmpqC+ZeLtvMmPSl358yW+jadbAYoEXNMfmfNd8vuHXiKwy9KR1ZupQ
	 nlt40I8iKxywDk30DUAiPlSB6DLgEBoi7M5OGioSq6WSSCfD7zqDbiXzYNmm4HsqE2L60
	 lC30Q0UlEGtDymWgizw1TaN/OfaTLPFXcUqntw6VIE82AvUyFJyC/ypVciMSxHZLOi3Jb
	 7+cG2yZNOeq4uKUbSwZFuRfCGEgn4jCOLHL7q6Poz/foCxzQsxZ7T1HxW/8Dfqtqmng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504560;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=wLK7h2cZie2En6sWZvXuFSAADf7MQtop6jCLzT3TgZI=;
	b=Da0Mu1lgxS0Ni5P2xpaUmSjctEZtk0EyAlZjAsuy8g4OIBk2qwJH8NmKiF0LHuLkFEEq
	 BLEci7Znw0Ja5Edw/6a9Rt40L8t3ZT8LmPTGNRtdm9vd74bs4rj6xSsWAy/w+flpv2Ppl
	 68Yt5UxjER2uVXZiy5BPBHoHf1tGV1hWuCEcoAY5VT56dC8MH24RklZ1eQ6CBra1ljPWH
	 RRud8bP4Z51LvLwK/2JFRtUldiCBVRyXKJsEPQdVEaGWdSV5stSbGQHl8rH8+C//W6BQJ
	 MfbLya/3A6kJM282MuQ38VZbWRS/YhZz8oUgTPaZXVcPt7W2eF+N+MUIp1PdCeQzAjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=bZTH4UMf;
	arc=none smtp.remote-ip=203.254.224.34
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33CAF606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 10:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33CAF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=bZTH4UMf
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261217104918epoutp04fe202febc429cacc18387d5bc321a092~yBN9UGPtC1128011280epoutp04n
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 10:49:18 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261217104918epoutp04fe202febc429cacc18387d5bc321a092~yBN9UGPtC1128011280epoutp04n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797504558;
	bh=wLK7h2cZie2En6sWZvXuFSAADf7MQtop6jCLzT3TgZI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=bZTH4UMfP+MLgqerKsEjmwMJp0F52LmJNIuYSE9ALrN7Xevyu+l7afGJqAEUY4lRA
	 yvYCQ5kGTSp4cgQa8Sez8zASt442sWqe23wx1FVsDvRO0e3ZflrbvQXZmjv6C+EFqP
	 E3YHrxeKCsgM3jiUEHJ2lz8+m75PU80RBmVXLmso=
Received: from epsnrtp02.localdomain (unknown [182.195.42.154]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPS id
	20261217104918epcas5p38d8cecd9c86ffa6cb2edef906582d3bc~yBN84zBPj1805618056epcas5p3w;
	Thu, 17 Dec 2026 10:49:18 +0000 (GMT)
Received: from epcas5p2.samsung.com (unknown [182.195.38.89]) by
	epsnrtp02.localdomain (Postfix) with ESMTP id 4jqnbK0y4Fz2SSKZ; Thu, 17 Dec
	2026 10:49:17 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPA id
	20261217100648epcas5p3c69ae19ecd0ffae9a29b09732b8e727c~yAo2vfKvu1057510575epcas5p3D;
	Thu, 17 Dec 2026 10:06:48 +0000 (GMT)
Received: from arun-B560M-DS3H-V2.samsungds.net (unknown [107.99.41.170]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261217100646epsmtip10ddca86073f917190d493da1c1534fc5~yAo09T2272727027270epsmtip1W;
	Thu, 17 Dec 2026 10:06:46 +0000 (GMT)
From: Arun George <arun.george@samsung.com>
To: linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net,
	jic23@kernel.org, dave@stgolabs.net, david@kernel.org, ljs@kernel.org
Cc: arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com,
	Arun George <arun.george@samsung.com>, Vikash Kumar <vikash.k5@samsung.com>
Subject: [RFC PATCH 02/14] cxl/cram: hotplug the region as a private NUMA
 node
Date: Thu, 17 Dec 2026 23:23:41 +0530
Message-Id: <20261217175353.3734845-3-arun.george@samsung.com>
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
X-CMS-MailID: 20261217100648epcas5p3c69ae19ecd0ffae9a29b09732b8e727c
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261217100648epcas5p3c69ae19ecd0ffae9a29b09732b8e727c
References: <20261217175353.3734845-1-arun.george@samsung.com>
	<CGME20261217100648epcas5p3c69ae19ecd0ffae9a29b09732b8e727c@epcas5p3.samsung.com>

CXL Compressed RAM (CRAM) leverages privagte node infra for MM
interfacing. The isolation at MM buddy allocator is provided by private
node layer. And all the MM callbacks to CRAM should route through private
nodes.

This commit register the region as an N_MEMORY_PRIVATE node, online it
MOVABLE. The capabilities HOTUNPLUG, RECLAIM and DEMOTION are enabled
for now. Rest will be enabled as needed.

Signed-off-by: Vikash Kumar <vikash.k5@samsung.com>
Signed-off-by: Arun George <arun.george@samsung.com>
---
 drivers/cxl/cram/Kconfig  |   2 +
 drivers/cxl/cram/Makefile |   2 +-
 drivers/cxl/cram/cram.c   |  18 ++++++
 drivers/cxl/cram/cram.h   |  10 ++++
 drivers/cxl/cram/node.c   | 112 ++++++++++++++++++++++++++++++++++++++
 5 files changed, 143 insertions(+), 1 deletion(-)
 create mode 100644 drivers/cxl/cram/node.c

diff --git a/drivers/cxl/cram/Kconfig b/drivers/cxl/cram/Kconfig
index b69de1acf2a2..f91c03cd94fd 100644
--- a/drivers/cxl/cram/Kconfig
+++ b/drivers/cxl/cram/Kconfig
@@ -3,6 +3,8 @@ config CXL_CRAM
 	bool "CXL: CRAM compressed memory core driver"
 	depends on CXL_REGION
 	depends on CXL_MEM
+	depends on MEMORY_HOTPLUG
+	depends on NUMA
 	select AUXILIARY_BUS
 	help
 	  Core driver for CXL Type-3 compressed-memory (CRAM) devices.
diff --git a/drivers/cxl/cram/Makefile b/drivers/cxl/cram/Makefile
index 2efe1d7f8048..c82f81ba5513 100644
--- a/drivers/cxl/cram/Makefile
+++ b/drivers/cxl/cram/Makefile
@@ -2,4 +2,4 @@
 ccflags-y += -I$(srctree)/drivers/cxl
 
 obj-$(CONFIG_CXL_CRAM) += cxl_cram.o
-cxl_cram-y := cram.o vendor.o
+cxl_cram-y := cram.o node.o vendor.o
diff --git a/drivers/cxl/cram/cram.c b/drivers/cxl/cram/cram.c
index cbe728d2fd40..928c5a1b64a0 100644
--- a/drivers/cxl/cram/cram.c
+++ b/drivers/cxl/cram/cram.c
@@ -95,12 +95,21 @@ static int cxl_cram_probe(struct auxiliary_device *auxdev,
 		goto err_free;
 	}
 
+	rc = cxl_cram_node_register(ctx);
+	if (rc) {
+		dev_err(&auxdev->dev, "node registration failed: %d\n", rc);
+		goto err_vendor;
+	}
+
 	dev_set_drvdata(&auxdev->dev, ctx);
 	dev_info(&auxdev->dev,
 		 "CRAM core bound: vendor %s, nid=%d, range=%pra\n",
 		 vops->name, nid, &ctx->range);
 	return 0;
 
+err_vendor:
+	if (vops->remove)
+		vops->remove(ctx->vendor_data);
 err_free:
 	kfree(ctx);
 err_module:
@@ -115,6 +124,14 @@ static void cxl_cram_remove(struct auxiliary_device *auxdev)
 	if (!ctx)
 		return;
 
+	/* Node removal. A busy node makes offline fail with -EBUSY. */
+	if (cxl_cram_node_unregister(ctx)) {
+		dev_warn(&auxdev->dev,
+			 "node %d removal failed\n",
+			 ctx->nid);
+		return;
+	}
+
 	if (ctx->vops->remove)
 		ctx->vops->remove(ctx->vendor_data);
 	module_put(ctx->vops->owner);
@@ -144,6 +161,7 @@ static int __init cxl_cram_init(void)
 static void __exit cxl_cram_exit(void)
 {
 	auxiliary_driver_unregister(&cxl_cram_driver);
+	cxl_cram_memory_types_release();
 }
 module_init(cxl_cram_init);
 module_exit(cxl_cram_exit);
diff --git a/drivers/cxl/cram/cram.h b/drivers/cxl/cram/cram.h
index 134e7054a452..61873dc446dc 100644
--- a/drivers/cxl/cram/cram.h
+++ b/drivers/cxl/cram/cram.h
@@ -8,11 +8,13 @@
 
 #include <linux/types.h>
 #include <linux/range.h>
+#include <linux/node_private.h>
 #include <cxl/cxl.h>
 #include "cxl.h"
 #include "cxlmem.h"
 
 struct cxl_cram_vendor_ops;
+struct memory_dev_type;
 
 /* Per-device CRAM driver context. */
 struct cxl_cram_ctx {
@@ -24,6 +26,10 @@ struct cxl_cram_ctx {
 
 	int			nid;
 	struct range		range;
+
+	/* node lifecycle */
+	struct node_private	np;
+	struct memory_dev_type	*mtype;
 };
 
 /* vendor lookup */
@@ -32,4 +38,8 @@ const struct cxl_cram_vendor_ops *cxl_cram_vendor_lookup(u16 vendor_id,
 /* Helper to make sure that cram is attached after vendor registration */
 void cxl_cram_attach_pending(void);
 
+int cxl_cram_node_register(struct cxl_cram_ctx *ctx);
+int cxl_cram_node_unregister(struct cxl_cram_ctx *ctx);
+void cxl_cram_memory_types_release(void);
+
 #endif /* _CXL_CRAM_INTERNAL_H */
diff --git a/drivers/cxl/cram/node.c b/drivers/cxl/cram/node.c
new file mode 100644
index 000000000000..1116ee1c2eed
--- /dev/null
+++ b/drivers/cxl/cram/node.c
@@ -0,0 +1,112 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * node.c - private NUMA node lifecycle for the CRAM core driver
+ *
+ * A CRAM region is hotplugged as an N_MEMORY_PRIVATE node owned by this.
+ */
+
+#include <linux/module.h>
+#include <linux/list.h>
+#include <linux/node_private.h>
+#include <linux/memory_hotplug.h>
+#include <linux/memory-tiers.h>
+#include <linux/swap.h>
+#include <cxl/cxl.h>
+#include "cxl.h"
+#include "cxlmem.h"
+#include "cram.h"
+
+/*
+ * The node sits below DRAM.  adistance algorithms can override this
+ * when available.
+ */
+#define CRAM_DEFAULT_ADISTANCE	(MEMTIER_ADISTANCE_DRAM * 5)
+
+#define CRAM_NP_CAPS							\
+	(NODE_PRIVATE_CAP_RECLAIM | NODE_PRIVATE_CAP_HOTUNPLUG |	\
+	 NODE_PRIVATE_CAP_DEMOTION)
+
+static LIST_HEAD(cram_memory_types);
+
+/**
+ * cxl_cram_node_register() - hotplug the region as a private NUMA node
+ * @ctx: device context
+ *
+ * Binds the node to a CRAM memory type, registers the node owner and
+ * hotplugs the region online-movable.
+ *
+ * Return: 0 on success, -errno otherwise.
+ */
+int cxl_cram_node_register(struct cxl_cram_ctx *ctx)
+{
+	struct memory_dev_type *mtype;
+	int adist, rc;
+
+	/* Pin the core for the node's lifetime. */
+	if (!try_module_get(THIS_MODULE))
+		return -ENODEV;
+
+	adist = CRAM_DEFAULT_ADISTANCE;
+	mt_calc_adistance(ctx->nid, &adist);
+	mtype = mt_find_alloc_memory_type(adist, &cram_memory_types);
+	if (IS_ERR(mtype)) {
+		rc = PTR_ERR(mtype);
+		goto err_module;
+	}
+	init_node_memory_type(ctx->nid, mtype);
+	ctx->mtype = mtype;
+
+	ctx->np.owner = ctx;
+	ctx->np.caps = CRAM_NP_CAPS;
+
+	rc = add_private_memory_driver_managed(ctx->nid, ctx->range.start,
+					       range_len(&ctx->range),
+					       "System RAM (cram)",
+					       MHP_MERGE_RESOURCE,
+					       MMOP_ONLINE_MOVABLE, &ctx->np);
+	if (rc)
+		goto err_memtype;
+
+	/* Start kswapd on the private node for LRU aging and writeback. */
+	kswapd_run(ctx->nid);
+
+	dev_info(ctx->cxlds->dev, "node %d up: range=%pra\n",
+		 ctx->nid, &ctx->range);
+	return 0;
+
+err_memtype:
+	clear_node_memory_type(ctx->nid, mtype);
+err_module:
+	module_put(THIS_MODULE);
+	return rc;
+}
+
+/**
+ * cxl_cram_node_unregister() - remove the private node
+ * @ctx: device context
+ *
+ * Offlines and removes the node's whole range.  On failure the node
+ * stays up and the caller must retain @ctx.
+ *
+ * Return: 0 when the node is gone, -errno when it could not be removed.
+ */
+int cxl_cram_node_unregister(struct cxl_cram_ctx *ctx)
+{
+	int rc;
+
+	rc = offline_and_remove_memory_ranges(&ctx->range, 1);
+	if (rc)
+		return rc;
+
+	kswapd_stop(ctx->nid);
+	clear_node_memory_type(ctx->nid, ctx->mtype);
+	module_put(THIS_MODULE);
+
+	dev_info(ctx->cxlds->dev, "node %d down\n", ctx->nid);
+	return 0;
+}
+
+void cxl_cram_memory_types_release(void)
+{
+	mt_put_memory_types(&cram_memory_types);
+}
