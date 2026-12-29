Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798568025;
	b=H5Gi5JyXgBlm8tVdgAPuTTcoZyzWcofKqRo4pdLog8oE0lIuhyX1y/pD+8UNmuF0ZoOd
	 PGQ6ZxZrwpbyqNrHWwJVh7AXCTha8hMdCBOLXEzhiKueEZSNMcdEzUoFGnbnieNtCYhnw
	 0bFOhVOAYXBlv4//co4pqtOSpDq2ly/nmKM0Iy5/s9rTbEtu5/H+f1ZUv+uBsoNaavo9h
	 a9aQPiKyw6mrkPtS+t6rfxmu0MGJO9v6WUzIVhVGU3RWjGnKBA/rrnQBhBa+ao3Pic6lG
	 k0MuxiQDI4kF+oFOomU1jPvm5T0utEx+D1HNmErLu3sZzcpihJ6NBhYbvXMGcntVDpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798568025;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=A5UhvysZYoSpw8/V+Uvm/rWkpED4u4cc9+8/SzihUpM=;
	b=nYqOV8xm5OW9tDy0cX+lEuO4FZ8/ikBUDbEA1nLNBD6oyFKy32A34/NMgXeFXKhoEbvt
	 iYywR6nCajmyxl0EQu3pz1kO+lfDvn1vveWAPxJAaKrap6QFxkq34olt8XWkPfNuGyiAg
	 Vm04fI1KoTn+dyNw+Nx5Z+qbR4GTvrMOl8oXwrUAuzvAT1PI1t8Hk1jg+fTIbg+CdELbq
	 4qq7dMbl0mIzsuDsMiXQfIwL0I4J6tHacekx/IcJWjLkQ6O952NVUQ2UzPNDMYRfVUmuy
	 WNiqSUYqoOHdsu8gJKAucppCRECpgag1Rpzl2I+WcHZZaaATH4Xks0RKfAT6r/ewB5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="Wk/NN0xl";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.37
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011037.outbound.protection.outlook.com [52.101.52.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 013C7606A31F
	for <linux-cxl@vger.kernel.org>; Tue, 29 Dec 2026 18:13:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 013C7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Wk/NN0xl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j2E8yDJ1fzcq0vc95xP2ke++WSQu4/YtHtoAfNlDcMfz51wpEM8f9Q3nw0mqb1IENnyt29twJoiRfpug/dfKgOF+Uo9Y8JhOPRptBsqt2308t4BhJ3pXppuMzULjfvrjn7aUmacrp26Ctw2Y1CaPK5tyM2AG5h+wujCHpqNAV4PWEZ+PejDDARxZ1xLEgLifBQEvhCQFiJLBVDL0ip+l0Vnkx21HZyqdFuYXN7y2qOn3nRVX5AKN4d4pzErnxqVtQQNOQp7sQALqY238Cjp06xTkCWkcPyJuLf5bzSmEf+kE9wy+nEDlSNJYJ9gniIKHIVkBkV+GVlP7v2UlGlOJzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=A5UhvysZYoSpw8/V+Uvm/rWkpED4u4cc9+8/SzihUpM=;
 b=hSr8Smbq3UiZQG9LOOD/dJpONwbTXRaJOf+bXzl9JG9799MWsDh8JetKaizMBIdmZcxbVfLnVuYNbnBSA9uPKnXZHqcpfmMtxJvDyEcA8AfgzsLZB77IMd1dzSEeElqlLZyaqKVe30Auy4BJi5W9N6qLIUF/bIklRyDLEfdTGT+Qnat8D0EDyjl3h1fDEm/zM41rsze3NfonH2wnoF7ykZsXOqZjJwO5RR5Je4DMevAJTdj3T21cD6m8pCpHcus+LdMWMjsKU325qQ1XZwaaz2YrWxZojPBd4yLSfVS8AoDJhrCq3Bpp6fyk+qQVfmZUHXZ+S1OqrmPJEqYAZfbDUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=valinux.co.jp smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=A5UhvysZYoSpw8/V+Uvm/rWkpED4u4cc9+8/SzihUpM=;
 b=Wk/NN0xllKXkt0oj5VJIhLMc4kCt47p/+YtZaz41IGc5RV/gYLp5DhCKwisOEt6HjjYsqXzEjvgwUI7BqOjywFaIfh62F2bVk8nWYAoL+rUGFwj45rJQNu31vgDlWOi+IFOq0066qBebTNToQb+ZJ/MBc8PztVhEh9OIShveu5i8w8lZ7gilOoOHxdtNSFtudEuC4M5LL2JgRhEDuPitOJ+VQc4o9P/mB+bhksFqcsyMC48lVSAASTtwhCP268gu6wlWNLmJ5yICyNiNYxRMnS2M1V9qcDkP02Vwi6M+QyYi6YG/2gHK3njkP+F2R/LSwfbEE/xz7pRgQjXX93U/Cg==
Received: from MW4PR04CA0187.namprd04.prod.outlook.com (2603:10b6:303:86::12)
 by DS6PR12MB851160.namprd12.prod.outlook.com (2603:10b6:8:416::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Tue, 29 Dec
 2026 18:13:39 +0000
Received: from CO1PEPF00018869.namprd03.prod.outlook.com
 (2603:10b6:303:86:cafe::3d) by MW4PR04CA0187.outlook.office365.com
 (2603:10b6:303:86::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Tue, 29
 Dec 2026 18:13:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CO1PEPF00018869.mail.protection.outlook.com (10.167.249.154) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 18:13:38 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 10:13:17 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 10:13:10 -0800
From: <mhonap@nvidia.com>
To: <ankita@nvidia.com>, <alex@shazbot.org>, <dave@stgolabs.net>,
	<jic23@kernel.org>, <dave.jiang@intel.com>, <alison.schofield@intel.com>,
	<vishal.l.verma@intel.com>
CC: <kjaju@nvidia.com>, <iweiny@kernel.org>, <ming.li@zohomail.com>,
	<icheng@nvidia.com>, <benjamin.cheatham@amd.com>, <alucerop@amd.com>,
	<gourry@gourry.net>, <linux-cxl@vger.kernel.org>, <terry.bowman@amd.com>,
	<kanie@linux.alibaba.com>, <den@valinux.co.jp>, <junjie.cao@intel.com>,
	Manish Honap <mhonap@nvidia.com>
Subject: [PATCH 5/5] cxl/regs: Map component registers in a BAR the driver already owns
Date: Tue, 29 Dec 2026 23:42:17 +0530
Message-ID: <20261229181217.1604355-6-mhonap@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229181217.1604355-1-mhonap@nvidia.com>
References: <20261229181217.1604355-1-mhonap@nvidia.com>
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
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF00018869:EE_|DS6PR12MB851160:EE_
X-MS-Office365-Filtering-Correlation-Id: 82dd57a6-c066-47ac-ada4-08df65d7763e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|36860700016|23010399003|1800799024|82310400026|376014|7416014|18002099003|22082099003|10067099003|260925021311599003|260925021911599003|260925022911599003|261022105027099003|261009223027099003|261102123227099003|261102130727099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261028144727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	2t8skvCtWCfQn+h3tAqtyiFv2heMSqmhjpz/xIATXxmQX4AC9Q7AsVu0zHiiczhTdTWZzdezHXutlMuIy7cysDB6021HojIZZj+7V8EXpmXVleKsHPJ6VYbTy2t2zZ1GOu2+1RxXem0QwcbCo0b5ITK1oC/nk9BpAnLq5upV/iAChz0u6Kf1E9otDV5QWrvEanf9WSFMqtEPLjZPcwyTXdJVmm0JozgpbmOQD1kXzazX36tDTAnIczZbO1rlbQNUqZqqqL5Ab4Qt56hi6x335K+bFZudntpzVUe0a36cTaBPdScsyh/RlEsZwUDPAQyhLRycLBwtJYSz6qNGLJk2E66GMSuMGSIZS9dIuxCDIT9ATzGbLxDZg8CrunJ9pRn8CnaXnqT+dthM9xoc4TuJGi9t4U1lssuKjp41hCNcWzrvkokIHkLVwdsqnUsHk1CWZHcBdQ9osRkc8sJszYpxiSB6HXe+gRYp3F5aItgZPAmcz8I7IA31fUuSZMw4D4VmoYoTgWzBGb+H5TpVJh5yiDsOIf9u7coXGgAAQ1lcaAG2ypo7sJ6JKNTQwK0v8mI335iqSsqrJnIlEpYjORFHV2dgdTN2kaSmEuXe9xdJbinHRSHeK0+LenwNN/knV2jWtYsJ27Xa7rRQq+faov+gzMj+nybUluHIze6PGthLDYGbpdcms+cWV5//DImBNRH+CrNmbO8nK7mLjvz4raEdhw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(261223233116899003)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(7416014)(18002099003)(22082099003)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(261022105027099003)(261009223027099003)(261102123227099003)(261102130727099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261028144727099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	0ndODKH/UCiU9Gqj8kqoDT3UVMTk/f2dUF+LdnBV0MaBgjF3X4afcqhNnVDjfT7P9HLvR1pCEKHjlZO4IBQ9TuskWzAUreyxqmuEoBYAiTyAmX5U1xo8UiPF4OdiwVPeZSh4ykSv2cPHgDFrcn4W6X7Cc2WQNCi7eAAX9O2t0BakSYQxmc6eR32/4lJGoAbnZC/3kZmtR0czwI3HlShGbY8hj/pLL5aX+6mIoTkpDFsFlO8AvL+CCL3pRSqErMtQlMX65qI9sZzhELU/jlzKc7M5EhFevY22pYA4M4DQvQsImUoXTH7bGncAyoB5uOmvgDg0jnE1uaGJrBemoG8gzm4aQ+wbs4gowK2GlYJxsVPrtikVrdDU14XKa2cf3d8MVPJ18pgk8LY1wmue+0ErWUBgfx+IvIEShruAXmUK+x7RyxJjidUBoQXfjZQp0tSs
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 18:13:38.5115
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 82dd57a6-c066-47ac-ada4-08df65d7763e
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF00018869.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB851160

From: Manish Honap <mhonap@nvidia.com>

vfio-cxl will reserve the whole BAR that has the component registers
before it creates a CXL memdev. cxl_map_component_regs() requests each
register block before it maps it. That request fails while the driver
holds the BAR, and the HDM decoder and RAS registers stay unmapped.

Add cxl_reg_map_set_owned_resource() to record the BAR that the driver
holds. cxl_map_component_regs() maps a block inside that BAR without a
request. A block outside it fails with -ENXIO.

Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/cxl/core/regs.c | 43 ++++++++++++++++++++++++++++++++++++++++-
 include/cxl/cxl.h       |  2 ++
 include/cxl/pci.h       |  3 +++
 3 files changed, 47 insertions(+), 1 deletion(-)

diff --git a/drivers/cxl/core/regs.c b/drivers/cxl/core/regs.c
index 4b24ce6225fa..f70b609f0b93 100644
--- a/drivers/cxl/core/regs.c
+++ b/drivers/cxl/core/regs.c
@@ -215,6 +215,38 @@ void __iomem *devm_cxl_iomap_block(struct device *dev, resource_size_t addr,
 	return ret_val;
 }
 
+/**
+ * cxl_reg_map_set_owned_resource() - record the BAR a driver owns
+ * @map: register map of the component register block
+ * @res: resource of the whole component register BAR
+ *
+ * The caller has requested @res and holds it while the blocks of @map are
+ * mapped. cxl_map_component_regs() then maps the blocks inside @res without
+ * requesting them again and refuses any block outside it. A register map has
+ * at most one owned resource.
+ *
+ * Call this after cxl_pci_setup_regs() has filled @map: enumeration rewrites
+ * the whole map and drops a previously recorded owned resource.
+ *
+ * Return: 0 on success, -EBUSY if an owned resource is already set, or
+ * -EINVAL if @map has not been set up or its block lies outside @res.
+ */
+int cxl_reg_map_set_owned_resource(struct cxl_register_map *map,
+				   struct resource *res)
+{
+	struct resource block = DEFINE_RES_MEM(map->resource, map->max_size);
+
+	if (WARN_ON_ONCE(map->owned))
+		return -EBUSY;
+	if (WARN_ON_ONCE(map->resource == CXL_RESOURCE_NONE ||
+			 !resource_contains(res, &block)))
+		return -EINVAL;
+
+	map->owned = res;
+	return 0;
+}
+EXPORT_SYMBOL_NS_GPL(cxl_reg_map_set_owned_resource, "CXL");
+
 int cxl_map_component_regs(const struct cxl_register_map *map,
 			   struct cxl_component_regs *regs,
 			   unsigned long map_mask)
@@ -233,6 +265,7 @@ int cxl_map_component_regs(const struct cxl_register_map *map,
 		struct mapinfo *mi = &mapinfo[i];
 		resource_size_t addr;
 		resource_size_t length;
+		struct resource res;
 
 		if (!mi->rmap->valid)
 			continue;
@@ -240,7 +273,15 @@ int cxl_map_component_regs(const struct cxl_register_map *map,
 			continue;
 		addr = map->resource + mi->rmap->offset;
 		length = mi->rmap->size;
-		*(mi->addr) = devm_cxl_iomap_block(host, addr, length);
+		res = DEFINE_RES_MEM(addr, length);
+
+		if (map->owned) {
+			if (!resource_contains(map->owned, &res))
+				return -ENXIO;
+			*mi->addr = devm_cxl_ioremap_block(host, addr, length);
+		} else {
+			*mi->addr = devm_cxl_iomap_block(host, addr, length);
+		}
 		if (!*(mi->addr))
 			return -ENOMEM;
 	}
diff --git a/include/cxl/cxl.h b/include/cxl/cxl.h
index 8163002f9b16..1c41046077d3 100644
--- a/include/cxl/cxl.h
+++ b/include/cxl/cxl.h
@@ -99,6 +99,7 @@ struct cxl_pmu_reg_map {
  * @resource: physical resource base of the register block
  * @max_size: maximum mapping size to perform register search
  * @reg_type: see enum cxl_regloc_type
+ * @owned: driver-owned resource whose sub-blocks are mapped without re-requesting
  * @component_map: cxl_reg_map for component registers
  * @device_map: cxl_reg_maps for device registers
  * @pmu_map: cxl_reg_maps for CXL Performance Monitoring Units
@@ -109,6 +110,7 @@ struct cxl_register_map {
 	resource_size_t resource;
 	resource_size_t max_size;
 	u8 reg_type;
+	struct resource *owned;
 	union {
 		struct cxl_component_reg_map component_map;
 		struct cxl_device_reg_map device_map;
diff --git a/include/cxl/pci.h b/include/cxl/pci.h
index 3e0000015871..037bc4d701ff 100644
--- a/include/cxl/pci.h
+++ b/include/cxl/pci.h
@@ -16,7 +16,10 @@ enum cxl_regloc_type {
 
 struct cxl_register_map;
 struct pci_dev;
+struct resource;
 
 int cxl_pci_setup_regs(struct pci_dev *pdev, enum cxl_regloc_type type,
 		       struct cxl_register_map *map);
+int cxl_reg_map_set_owned_resource(struct cxl_register_map *map,
+				   struct resource *res);
 #endif
-- 
2.53.0

