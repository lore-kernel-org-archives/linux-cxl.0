Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798568010;
	b=OqI7b1OSo/9s+7U9qHJzUVP3SclQCld50y6kGkN9DUXuC8PdpSpm0QApoU86PXXDhfdC
	 /fiv7i/HlqW0RPYS9iAJrz7FABTNk4nkLsvU07Yhjav+f1SQ47x6pbcLAF7rzj/Lhlwil
	 cpr7lD0V4RmjJnQKn0rslADj855tMjf3hyoOK1PQt6QBXA7aanxLQnGQnJRkYYm/B9qTQ
	 rxolFb2RELW4tCYEklw5mXkAn97p+yqG6ZFsTiyvRENtd1ryd9Cj0p0MGm9WAzia3zzfr
	 xMDaO+PB4kzii/fhhhhpKCw1SOtVpA0Am/TQPHV9g4DXR1mDFPGazerT5Fm6knQSjOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798568010;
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
	bh=e1WnLEzwvnQERoPGcqgNHQ7xqwBmNI8fQKwWN8OZ4gU=;
	b=RcjkDysupFxh2Uie+H1/F4T1dfHWNCSoafps4L1At7fDWtz2luFB2r+VUAfbsKwF7NNy
	 qK7nMbyl9qKY0Pc0e5NNbm+XA3gEP4TdBRGr7XXpHzjy26KOykrrziV7I2ewOnTlRaUDa
	 UP9ls5yLihgZb8uU4EfGKAlgV+JjXoZLOhbwWjNRPPe6546UqwdT2VM6k3zliWfmnU8fW
	 Bwa1fMxfBSqKUM/WQQ5Lt4hnmDVR2Lm2BcPSC1xCeRiAgk1hU32RtBdUSJFhG7qPI35Dz
	 XX6E46rYAo/Kp8sY2FapYAa60/pOaS5gpieJBcd9GYQnrv+FRptm1tkp9EjXrdyzC9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iLDrjYfJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.46
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012046.outbound.protection.outlook.com [40.93.195.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 623B5606A335
	for <linux-cxl@vger.kernel.org>; Tue, 29 Dec 2026 18:13:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 623B5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iLDrjYfJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wpf2S+z29+vOlqvH2Qxo8cj/lfXaajQCFMnC2DOnRlcWJROI+Ba781GuaSzzDDrdhvQQ62SGZ99X/5zR2or+bwkJC/DFGaKNremDsC5znenTNkX/QfwUkdkdKhsJ3AH+07DaiYV8M1Qom9pFnBGXreQUxyn9BCvnqO09SEslUVjvYZ/inrgsh9pYwwBJ3arvLFuE7ERsVKwMrLxzSeuzkVbT/SNSGCh3On2RHXnmI/egKRnnYgVdPeJLUnMqfBLiOQxaFwKGlIKmkou0iQohV2qLT8vAuhjPrzXSvyn6fMr960+4Lt6W72I8ahQdHGKraKTIZOz8PnE7+yNtV2bXiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=e1WnLEzwvnQERoPGcqgNHQ7xqwBmNI8fQKwWN8OZ4gU=;
 b=zHU2LjaXFwdeipOjZrPPv3KEWvATyH+5Q3ekzaMAfSAeJZvDBt6XTxX3Na42M/Jr2g9WzehGPFNSPH2G29/zX59/GBHzebGM6hmum6qZw9zEoBi5/ZRKFyUvJ2Da0l20ejTOpX1Rvc0tHf7N4KLsj9VMWV5rLvioFyUSt4Yp+1+Tpret9PhRSPFWgXts995J8GjQkos8GsBrYqAL+n5X08U9I83CALO81CBV99Iy9cGfP8Hzw2jEUQ2uFwE0KlXlUiOU/uXzxkOLDihuX35pX9Sj4Vr5yo/U+ozkmrj3EV/NI6jrVgUh58TUDoNjYNHv3yCk2toVb/zmo5Eguyb7RQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=intel.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=e1WnLEzwvnQERoPGcqgNHQ7xqwBmNI8fQKwWN8OZ4gU=;
 b=iLDrjYfJHD44mzo8qADt6DfWCqaB8rTaFU+fxYwOe3nvOXjsTb3U9TznEmnINi2vtQmugLRJ/1XDLIMp2Q0zDF6xZQm0PHDjVvijLGLvaF5i/kTETo3alK4Pa7d+MCwAaQViMm9Ksz9117xyxUypR31y/bWwVXjzXetP/DiLbCUwJXJIVlM1fJvh8rlLErd0uuxrXtMcVH5vo5gK5nM58/zDpvYNUG2YKAN/ok325A6EAyG/EJ8cmLXtgvAkOZT+qXnSSp1znty6ih0x8HSdq2sA12wDhCdY98/og0KLQOzFwVm7ApgppOP+SlW87xkfBVr7Xdkux5UKBrHRB2upjA==
Received: from BYAPR01CA0055.prod.exchangelabs.com (2603:10b6:a03:94::28) by
 SN7PR12MB6768.namprd12.prod.outlook.com (2603:10b6:806:268::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.14; Tue, 29 Dec 2026 18:13:26 +0000
Received: from SJ1PEPF000037AE.namprd03.prod.outlook.com
 (2603:10b6:a03:94:cafe::a7) by BYAPR01CA0055.outlook.office365.com
 (2603:10b6:a03:94::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Tue, 29
 Dec 2026 18:13:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 SJ1PEPF000037AE.mail.protection.outlook.com (10.167.244.183) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 18:13:26 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 10:13:10 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 10:13:03 -0800
From: <mhonap@nvidia.com>
To: <ankita@nvidia.com>, <alex@shazbot.org>, <dave@stgolabs.net>,
	<jic23@kernel.org>, <dave.jiang@intel.com>, <alison.schofield@intel.com>,
	<vishal.l.verma@intel.com>
CC: <kjaju@nvidia.com>, <iweiny@kernel.org>, <ming.li@zohomail.com>,
	<icheng@nvidia.com>, <benjamin.cheatham@amd.com>, <alucerop@amd.com>,
	<gourry@gourry.net>, <linux-cxl@vger.kernel.org>, <terry.bowman@amd.com>,
	<kanie@linux.alibaba.com>, <den@valinux.co.jp>, <junjie.cao@intel.com>,
	Manish Honap <mhonap@nvidia.com>, Jonathan Cameron
	<jonathan.cameron@oss.qualcomm.com>
Subject: [PATCH 4/5] cxl/regs: Split the BAR block request and ioremap helpers
Date: Tue, 29 Dec 2026 23:42:16 +0530
Message-ID: <20261229181217.1604355-5-mhonap@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037AE:EE_|SN7PR12MB6768:EE_
X-MS-Office365-Filtering-Correlation-Id: 09a613e4-2255-4569-4a08-08df65d76eeb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|261223233116899003|82310400026|36860700016|23010399003|1800799024|11063799006|56012099006|22082099003|18002099003|261026140227099003|261026121527099003|261102123227099003|261102130727099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Qc63NjfItzS/WyiV5l3cUy/AXVWZ1dfljELWg5v7U5MupyuCc+lNOekZumy84kK2dWhD7xJT5qN/5kkbFjzK0LQ+pFO3JwdqiwctvGEBzbhX7u6M2WxRQfu+neeZDEA8SnmEGQ87pCRSRKmAFBH2Sc4lZSoBoi57uHKknjta+2M3PtOoiK1c5c+OwGbSdRVbw3KQluscn41QrUoB4eerafru7DshiWXQ5Zuw1ww0r6lmoZn2VTV/yCWg9ulXr/Rw4yVcCeY4TvYBSMga5TLgZPd2hoXQKEBLl6y0S5CulrnzOwj64K0y/MUlP2kXRShys7p/HCQibeKs7+b8xhu9omvYO/1iqNmobn+qe5M4xaRw1bMpKuZCYBPaRRsAsRsF+3Wspz86yqVTOPL1l/XrJ+N0BAWvixtV6KIbIaTJIWkHr4k52gXD8RqjDOW0MN7JIFdsnzc8llP3m3yT72rlc4SWj3l9DUdNrOre18tNfIruKdddQSq2fJ0mbTTlNsalsAPDTT5Hnxj46B8GfA9tHxDZT0aORP2tJSSVB1r4/536J2qJX1+UQJ9urWubKtkgJMxz+2d84IqgxDVLs++MIbMo14f+eXEMHPahKuT/4nEid0JnIkgmW6fRo9hT4kbAe+qq+ckcMEixLspuUqtKLU1CXQPE6o0ew7nayQPLhMWweRsOsf5bUjSFXS4kK2JzQgIBMrX0BDcoW1MxYbPSoQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(7416014)(376014)(261223233116899003)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(22082099003)(18002099003)(261026140227099003)(261026121527099003)(261102123227099003)(261102130727099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	RY+N+gD4aKx9qshe1AmBAmTcI1AS0ZIFRjRvf3VTlUbnR+oBdDiU4U3ZHuJMjp2Yc154HoRdey/mnK6aVCK61gtn1fvn8VR85euw32/6oXQgZV6XQIg56lXB8lNkqraX/UU5O5vDjAUK+0aSJ2QihdDZ4BXrXaAUs2CRIt2VscBPfHw6Ku9kHTLoUiJTsmzOKx+xM0Soj+o2l5VsnL/qi+ROCUsyqnQfrp7Mcr8vA1CJSCZmvZCTUmIWHr5q91GAZMPjNeh8RDD6kMB2GLg9Oqk/iYTd+KLHXN26UE8j4wrjGR1IEYprUj3guDZXdiK+gkuxJdWdMbr5sM+tJIKKs5VUwYIyixnG6IojW2oHLpH8FnGl/5YOH7yjZuOQNnA7bTHLIEttgxrPOGY8L3m3fWTYPAuMymbTV/PIBBO59CifZ8VBL/B8l6MUuNYDZglQ
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 18:13:26.2865
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 09a613e4-2255-4569-4a08-08df65d76eeb
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037AE.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6768

From: Manish Honap <mhonap@nvidia.com>

devm_cxl_iomap_block() does two steps: it requests a register block and
then maps it. A driver that already owns the whole BAR needs only the
second step.

Split the steps into devm_cxl_request_block() and
devm_cxl_ioremap_block(). devm_cxl_iomap_block() calls both, so its
behavior stays the same.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/cxl/core/regs.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/cxl/core/regs.c b/drivers/cxl/core/regs.c
index 41416fa2ce4a..4b24ce6225fa 100644
--- a/drivers/cxl/core/regs.c
+++ b/drivers/cxl/core/regs.c
@@ -177,6 +177,20 @@ void cxl_probe_device_regs(struct device *dev, void __iomem *base,
 }
 EXPORT_SYMBOL_NS_GPL(cxl_probe_device_regs, "CXL");
 
+static struct resource *devm_cxl_request_block(struct device *dev,
+					       resource_size_t addr,
+					       resource_size_t length)
+{
+	return devm_request_mem_region(dev, addr, length, dev_name(dev));
+}
+
+static void __iomem *devm_cxl_ioremap_block(struct device *dev,
+					    resource_size_t addr,
+					    resource_size_t length)
+{
+	return devm_ioremap(dev, addr, length);
+}
+
 void __iomem *devm_cxl_iomap_block(struct device *dev, resource_size_t addr,
 				   resource_size_t length)
 {
@@ -186,7 +200,7 @@ void __iomem *devm_cxl_iomap_block(struct device *dev, resource_size_t addr,
 	if (WARN_ON_ONCE(addr == CXL_RESOURCE_NONE))
 		return NULL;
 
-	res = devm_request_mem_region(dev, addr, length, dev_name(dev));
+	res = devm_cxl_request_block(dev, addr, length);
 	if (!res) {
 		resource_size_t end = addr + length - 1;
 
@@ -194,7 +208,7 @@ void __iomem *devm_cxl_iomap_block(struct device *dev, resource_size_t addr,
 		return NULL;
 	}
 
-	ret_val = devm_ioremap(dev, addr, length);
+	ret_val = devm_cxl_ioremap_block(dev, addr, length);
 	if (!ret_val)
 		dev_err(dev, "Failed to map region %pr\n", res);
 
-- 
2.53.0

