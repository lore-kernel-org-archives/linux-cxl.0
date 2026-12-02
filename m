Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796203151;
	b=g6zhnUhRX37Jlf7h2uV3YNhaBkOgtuC0PC6uzP/JWDMJf4ZVtoAT+HqP1xPR6wH3TGeY
	 Ge1TirJS0spQxStpNIMNQcv9+IPx5XjHGh5UfBvwQ42B6sKWdWZrubeLP6gH1ARa1nCi3
	 PCiLsyQ5dTcTVklucOD45Weqhjgj9w2LrUxqSqbbwuoXQqNFp+oCbHolaEsXfc52N7FtR
	 K6lI5v3QV/KUK60zoBMwr811o386UfYTMaWV9ihiHS2W8j8eVoc3KX+IAtzxv9A7E/AVS
	 dU+VcGXDxQFbT9EwqrrnbtIde3MJEfwmUAYjhn2izeEW+708zLd4UWMVfXztV/z0wKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203151;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=qW4NBVR/7/9TycB1yOUZVnVbc2nbedeM/N8FYpJmreI=;
	b=s9w/GU4neWIBxCumBgIq5vJYupAARRWqnCBmE1Sj/GFUZ0SwAbvvw7gvMsebv/rFgkQW
	 HyMBRwkHm8rmsMt2Z9h8E2DS5YNt2L4mpBlad18H+iyrdHgjgXT5BH0HXUtRtFNwcZAnW
	 XphDm14+bdE9gzul/BM20FM1xoH2H5QsTZ4Rob6VDKQCY64rcjnvKXo69sMcMeDSN8tFr
	 pzRSxeQcyrl5Si5Nn6VMJpMYSbzutXX2Rg0Lyyt4/qZmfREhWelMcxQ87JKk1PRga0SBj
	 K4X5jN9MVB1gg/8DaQv5L5QTSlQDg3fpye77e3yjKJCvduaki/rKakjiBI8opRZzK2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=eMEqc7Gs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.68
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013068.outbound.protection.outlook.com [40.93.201.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2E74606A31A;
	Wed,  2 Dec 2026 09:19:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2E74606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=eMEqc7Gs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MTkiynGrmyk+MMeu8sYd+yZ4g4xzUnr0J+DiDurJKlrwb+iel+/ggtQbHCcr2O5BcHZu9pHTf4HfFKNxiA7WjXntC1Qp13BvLFhC0YndUsdp4ctX8+QCG0C0QTGaIxx5ZLwAmMpZkIoN96oyhVqnkMf1qCGAtelVasUkyd0BTMhSXgv7RxdSMZmXCYdHW853iBldw0vDxvc4iDFYsFx3dul3BVCZr7IB1HyzhB5XLnVRjb+X8KhYOJnWm04mQBnB/aZw5e6AgPPXPa1bVa3J30ThjJ//DDeiBzlJtf3K7ZOvLIv3bDtjPSfQ+RmuYWF3GsXO8A0icez6Ql+6HmiQWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qW4NBVR/7/9TycB1yOUZVnVbc2nbedeM/N8FYpJmreI=;
 b=YLqscLqER5CbbWen63L/pJHZv6e4Ih9ERdeAM6wXN4NRuO6s5r3jHjuDx7wskkXYapRiRUBTnPmcLmR7kPjj3Ej646swRcUvmKuZz/GHdiGbCEReZB5dC/ql2fAogLx7rdsgUg7RW1g8aSrITmEo0fWYmQuJQ43pRF7k5oLmO6nxGcRGuzkIAfzHRDDZQD4FibBUvVx8BKKy9RRCDG5QEVujQAvklCpVFs/FIj9u1KSbhkgucxxSr2+kDw+0lLCfrDm49xt2E5xTPKDNkBd9+MoWkOsZqBlmcaRa+pFMN0A1bqIvDwaw3Zaz70VmCXCRh1vA4N0oihkAiz8gH3whPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=shazbot.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qW4NBVR/7/9TycB1yOUZVnVbc2nbedeM/N8FYpJmreI=;
 b=eMEqc7GsiLpI8HKTtrQuLiiyTKBc2BoYIYmX0io5AD9SjErnk5/tYasoGgSQedaNUfo2M33qir3svtRsfGvMV72dxRY91D9hePIMwh86yiLjM3YfVToGEG18fnpY0ZrCdGOmzRKR9RHey1KqJLnwNTu3elFCDQmi1y54fQVjJAp87gCrttPxHS3SmYX+Z1MQqOCE7mD0hwEPw7tS8gxm/FLpbv2qL3tuD/JIyZKXEzlcsZZLSmgQAwBYsYtww+4Gy8LsJeYx7cxTxvPJe8LkYIAq1UaCMZ4SxsXSPUxh4xntSDsF4aQprvuH00k4jId2ngI90u04J/Y5/VO/uv6JaA==
Received: from DS1PR02CA0007.namprd02.prod.outlook.com (2603:10b6:8:452::11)
 by DM4PR12MB6087.namprd12.prod.outlook.com (2603:10b6:8:b1::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:19:06 +0000
Received: from DS8PEPF000000DD.namprd05.prod.outlook.com
 (2603:10b6:8:452:cafe::a4) by DS1PR02CA0007.outlook.office365.com
 (2603:10b6:8:452::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 09:19:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 DS8PEPF000000DD.mail.protection.outlook.com (10.167.23.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 09:19:05 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 01:18:51 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 01:18:49 -0800
From: <mhonap@nvidia.com>
To: <alex@shazbot.org>, <ankita@nvidia.com>, <icheng@nvidia.com>
CC: <kjaju@nvidia.com>, <mhonap@nvidia.com>, <kvm@vger.kernel.org>,
	<linux-cxl@vger.kernel.org>
Subject: [PATCH 1/1] vfio/pci: Refuse peer-to-peer mapping of dma-bufs that are not BAR memory
Date: Wed, 2 Dec 2026 14:48:34 +0530
Message-ID: <20261202091834.1677881-1-mhonap@nvidia.com>
X-Mailer: git-send-email 2.53.0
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
X-MS-TrafficTypeDiagnostic: DS8PEPF000000DD:EE_|DM4PR12MB6087:EE_
X-MS-Office365-Filtering-Correlation-Id: 60c492a5-9db1-46ae-776c-08df50555051
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|261009223027099003|18002099003|10067099003|56012099006|261102123227099003|261102130727099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	nSd1d1AvFME3yMvV2LLqcB2FkvJ0c0Lrx3AMBpt5dOt3K6mbwlSdh37gPM4H6RHUUHa5bCdBaRLrk53yD/G4uik5uUYSPOpACKzliSQ5xt2l+6xzhPcGBoJT0cynUXJL3C9s/KFLJ/Ow5UfXmkMc19pBVBTEC7ek1sh491deACTw2s4SW4JoRbmavWxorMz89dqkH9Kmpp4xHN8iOtfRBd/ZCsRLyrTI16f6frugScvjuytmUKC3j/hPyjYXlq1AAjiXJ9NODhMKOc+s+fjYvUjNfRjubIi+dW9gXy9VDilxRWI7vQYtxLF3VvcO9zaHMS2FwX+cxWjGClZMHPAke9qxOvIL8WzBlNnppUnV95PJujDuMXA9rj9qtPDcgj3DWM8SZYiBT2moVeABemT5wGHstDyb4pRVDJ88Udi5D/sHjnT38uvY83JltqzAeJpdpeh88DxkCH5fyVP+hPBMerbKaSiwsRg5d/nOsrq39T5rf+s4NRztrrzDM0RBUJnYJ1qqz/nDtoukra84cbkdoOGySv/1UF4ZzZEyrbpmOdRfiDaXgaO+OOxe5qYTGu71q2Wd2GYMDwQp4V4PqpjBsShoMkG/F9IK4PxsFwLIo4uSHK0MmA5FAkcTRqfTmah9KsIk3bI7Hvg28fNvttAqSarIYZ8hQC6M6p4d0WL/aNUsT5DPm9/Lai6/m4Vt7r6VNB6kw/jvVo9+q3wMWX4VQg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261102130727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	CEosmHJ4gkTmIoAP7w725tJns3X7VI+o4lFOHlPczmWVJXL3r5fNCIXiAihEC84U1t1A+2BlxK8V9QcBUqle4oCbKYIm/fieUN6rOuvI1uxFvyKLNjvUlrKf+pZdXbGppBwENz15s7Fq72GaiGVd1VpsBF5JYXnZNbKbj8iOON3eSw2tjh1JT+MMSPU+yTDmbhVFYyVdSbnSFReMgs61+A1avnebW1zBdKmia2WpFTCkty95F9712XQ2oxCSjMy7ulCjHlU+yg9stFILhcLzYjG5Xd180j3BZCia0db8mzHmlPhELA/YIk/SyI4aQQ92GbnorYw8BJy4X/zGqnWAZ+tivHMgCbMAYzU+ixd09oj5lxRniUA8tzCUIvH8+UCRnaedUT0mEVdEKYZPJpChF6rXJamdIaMy2Yh6A0c/ZihMqygAoitl74y7JxDkqNuz
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:19:05.8641
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 60c492a5-9db1-46ae-776c-08df50555051
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000DD.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6087

From: Manish Honap <mhonap@nvidia.com>

vfio-cxl will export the HDM memory of a CXL device as a dma-buf. That
memory is not inside a BAR, but each dma-buf carries a struct
p2pdma_provider, and these exist only per BAR. vfio-cxl uses the one of
BAR0, as nvgrace-gpu already does for its device memory.

The bus_offset of a p2pdmap_provider is valid only for addresses
inside its BAR. When an importer maps such a dma-buf on the
PCI_P2PDMA_MAP_BUS_ADDR path, pci_p2pdma_bus_addr_map() adds the
bus_offset of BAR0 to the physical address of the memory. The peer gets
a bus address that does not fall into BAR decode range.

Mark a dma-buf whose p2pdma_provider is not the one of its region index,
and fail vfio_pci_dma_buf_map() for it with -EOPNOTSUPP. The host bridge
path does not use bus_offset, but vfio-pci cannot tell which path an
importer will take, since pci_p2pdma_map_type() is not exported. So
refuse both.

Testing:
 - Series applies cleanly to v7.4-rc4 (b6a9fa34ce41)
 - Tested with a passthrough guest on VR-NVL72 system with running
   CUDA/UVM workloads in guest.
 - Ran a host function profile of above run to confirm dma-buf
   exports through vfio_pci_core_feature_dma_buf()
 - No vfio selftests, kmemleak or sparse were run.

Reported-by: Richard Cheng <icheng@nvidia.com>
Link: https://lore.kernel.org/all/aquaxVHh2O8SUCvj@MWDK4CY14F/
Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/vfio/pci/vfio_pci_dmabuf.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/vfio/pci/vfio_pci_dmabuf.c b/drivers/vfio/pci/vfio_pci_dmabuf.c
index c16f460c01d6..7d1d34029b95 100644
--- a/drivers/vfio/pci/vfio_pci_dmabuf.c
+++ b/drivers/vfio/pci/vfio_pci_dmabuf.c
@@ -20,6 +20,7 @@ struct vfio_pci_dma_buf {
 	struct kref kref;
 	struct completion comp;
 	u8 revoked : 1;
+	u8 no_peer2peer : 1;
 };
 
 static int vfio_pci_dma_buf_attach(struct dma_buf *dmabuf,
@@ -59,6 +60,9 @@ vfio_pci_dma_buf_map(struct dma_buf_attachment *attachment,
 	if (priv->revoked)
 		return ERR_PTR(-ENODEV);
 
+	if (priv->no_peer2peer)
+		return ERR_PTR(-EOPNOTSUPP);
+
 	ret = dma_buf_phys_vec_to_sgt(attachment, priv->provider,
 				      priv->phys_vec, priv->nr_ranges,
 				      priv->size, dir);
@@ -281,6 +285,9 @@ int vfio_pci_core_feature_dma_buf(struct vfio_pci_core_device *vdev, u32 flags,
 	if (ret)
 		goto err_free_phys;
 
+	priv->no_peer2peer = priv->provider !=
+		pcim_p2pdma_provider(vdev->pdev, get_dma_buf.region_index);
+
 	kfree(dma_ranges);
 	dma_ranges = NULL;
 
-- 
2.53.0

