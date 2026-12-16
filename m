Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797391115;
	b=mX7v9U8G3TfHvKXLWYJAuenADdsWbNhl8zMsOVZeTvz50TMqYAxKaxl930w/A9twcncU
	 JN/XtrNQE8oZAmSIG4PL8pKhBtMFCKuFeeBkvki4zqhPP+BDTHgJpTIRWbIywCodVklVd
	 XTwYdQm8WGF2UsfrR/iWJheVUvPz38BR4YdUkDA9Ii+YIgAd3pnR4Mfg0T7Ohv2zGkY8l
	 SxPF81gjbqCiWLArVQi/L/eq+10W7WlO5FaD8Ig3Uz7gzeqmqBYnHIPU5GU3IOFu1vejd
	 ZT6LxCl2zux/rG8uS0JSR2CJYwGvX7CAovEl4kTRpsiOlwPO7o/jzpkMgE/9wWjX0og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391115;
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
	bh=i9ysf+g9xl79RumzKOyXpNc6sfXR1rntAeyZtLU94WY=;
	b=oYfFdzkIpaNHhD/57M+kZVtfL2CDF5GsrmLUP+dubp54xpwdWqLe9nFKh79sUEBt/S99
	 52+jNyjqiHnlGXXkI8iq4C8XXWkqXAxZCMj5vzTIOq/WZiedwxLwR2Ke7OPy9/7/qg0M+
	 aG4qHK/7Pf1qxEPf4xpHLpHzJZvCnGK5excoR8WX+IiidDbycw77DQMkaNJYjCIO7BHU5
	 vbXgn1OsgITWVNBJDADqcUcetmI5afGO3FhZs9lhYESSTb5Bdouud7m8THEVL0RGRgbnq
	 eED8Eg7TKBguBzuIyW0ME/cOnTfWfj8ma7NK6Fx/+ZcOzUltn+fxLfLSe/BpiNzDYGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UUUv0dH6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.35
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010035.outbound.protection.outlook.com [52.101.85.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4517606A33A;
	Wed, 16 Dec 2026 03:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4517606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UUUv0dH6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ok/Jy+Xj3A5xa47Mut54BdI2L/blQFcGnLmWj7Tb7r7UH1/yZOvh6qB902JBpdwXL8bJEFImtH/BZCoMWX9WLhhjLAk6xgQQAUK81i0q7FiipwwL7gs90hayvblUA2Rsvrxk2NU9kNuPPcCXTb5qKDHbmo37tzAenBbPHgySE2ub3VSg7AZ6kIXMh+RgapMftOIxBDdlD0huyJmk1VMEt3HZmxZQ4w4s1xP4yGm38dLw085z9o3k8zdiD/U4kvpyKKY1PuSyLBkA9NJ9bo7igXXNRejNRPy2t4quDbo8iXb1aOKlylaF30kjdZhv/tev7/6+9OxeCUEc9FTP56AJdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=i9ysf+g9xl79RumzKOyXpNc6sfXR1rntAeyZtLU94WY=;
 b=qojOyTLlFvZmMbP+flKojeAd7aDib1w7uptC8naojqBLe+rvp1uQ6tKQ6kv+UcR0agSeyKoNwDHzDqGCGWDn4NL+77x2uIDZg1zvg3S5urV2bDdOxTmd3r5VduY66Iw8EQaVfLCFO3hi5asYz8WsQRkkdjxV/1k531TfxxkpUbAGZe5m4JTaQphSE5T1VrmvARqN6GikxXrvGn+x5MVtBBvMmzVcJjNtLXsVaj/eG/J/qEMJW2TBGzK7/GBj6D3BVT4kJZ4lJyZOTUvNet5hgiDprChho2VZvUsVNlm5YZ+2k7K1PELlM/VDDzbWnvapla/1lpTbZxk1N2jU+2HJlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=shazbot.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=i9ysf+g9xl79RumzKOyXpNc6sfXR1rntAeyZtLU94WY=;
 b=UUUv0dH6MLtqMr6bEsPUMod0tm+Z90TXW9kwNwRxL1tVdzeKDUKkqoFFvVmyp74bC8OA6bOpmZstgdBB9Ru0Y4cSGq5TjihDHAnv3+jpIKlBGtnAs1OneEM3QkrIK+OWNFoYdhLiG2VGyOHlw+B0UmPGCmee9PS+Zd3+d954s+wUrTpiO1/pCeBqod7jQ/PomZMln0QxIh9dsNkQr0Lpj+HLAlP9mT+PEfnXNB4t3JYFebc3fzpznom+9P1kO5431VlfcUAnW09bNxBjOO173obaLUo1Ffxck/bQFQto5SfGV8Qlk3NikJJ49hlX4UGvDDaLY5FxzZ6E5W5DZ8Y+Hg==
Received: from PH8PR05CA0024.namprd05.prod.outlook.com (2603:10b6:510:2cc::12)
 by PH0PR12MB5646.namprd12.prod.outlook.com (2603:10b6:510:143::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 03:18:30 +0000
Received: from BY1PEPF0001AE1C.namprd04.prod.outlook.com
 (2603:10b6:510:2cc:cafe::9e) by PH8PR05CA0024.outlook.office365.com
 (2603:10b6:510:2cc::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Wed, 16
 Dec 2026 03:18:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BY1PEPF0001AE1C.mail.protection.outlook.com (10.167.242.105) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 03:18:29 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 19:18:11 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 19:18:08 -0800
From: <mhonap@nvidia.com>
To: <alex@shazbot.org>, <ankita@nvidia.com>, <icheng@nvidia.com>,
	<satyanarayana.k.v.p@intel.com>
CC: <kjaju@nvidia.com>, <mhonap@nvidia.com>, <kvm@vger.kernel.org>,
	<linux-cxl@vger.kernel.org>
Subject: [PATCH v4 3/4] vfio/pci: Fix the start of abutting capabilities with the same ID
Date: Wed, 16 Dec 2026 08:47:37 +0530
Message-ID: <20261216031739.2510285-4-mhonap@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216031739.2510285-1-mhonap@nvidia.com>
References: <20261216031739.2510285-1-mhonap@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE1C:EE_|PH0PR12MB5646:EE_
X-MS-Office365-Filtering-Correlation-Id: 30c15172-f668-49db-8580-08df5b2341f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|36860700016|1800799024|82310400026|22082099003|18002099003|10067099003|261009223027099003|261102123227099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|6133799003|5023799004|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	2FUwGlb6+3fm68YWNfPpjJ1sgPJA6nwwgY8xG+qOXAIXxTKjK+BbljFVSmpFJh/xbS80G24HFGnE1oZZH4wX5puDnnTiA59Pzb+DdmyScWzyqzlQIRBiSebd7MzHOA2CzvblZrQMiZt714WSBft0WBxeEQLoNyXjoycncX6IhUivke4ScFuoMvBpjDtPTLtHQ0u/k9OMYJCyqsoXNgySpF+Lr6YCSsxjEvVs58DloJZxyknVknwgyUMYsvFYNm4rCpLw39YOyuvxrD2EVwVa34TvF8C+LaUcG3wlEb/GctuJEU199jsCwgXrIG+VeTLwUQu9xs1swcxKGOM5qyumpcYJpliI4O0I30xtZFeopOeY5Dl9K+dn0pfVitb8+mQXW/yLqfVoses1NLIlvpnlft/PvFt78brMl9eIqFIH2egQveuKT7DgXoZCkEOcWvoySWl7z70rnZQ8HWBwukix8v6XREsrEHO8UQAb77E6ChD23aDBFvvZueQsuhCGyFbeIcK7sTtnfznmCRS7tReQ4ilo0wbYVItdvRq4Cdaxx9OL95Rtdx03FgtpVZOOIaA9QGVcJA/5wN6q/R15JkM2+X2Rmbv6dCt49RMHAI6ii4efubKUlCEYWGt5vzA3dvpXm0LzgLoJqPhast6Gpigfdzqdq1N6ufmimr8PZBFq2d8i02td5KGKoqbZ0Kyp9VOJilbUQ/ey7Tg2sZso+DT1mg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(23010399003)(36860700016)(1800799024)(82310400026)(22082099003)(18002099003)(10067099003)(261009223027099003)(261102123227099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(6133799003)(5023799004)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	cBtav3iQ08wL/kfc4DByysrh4akjPx1nhP1GPB2tzR+aDqabcGVIItVZSt0u/b85678209E5As7qku14y14eXH+ckiXOPdP+N+adclml7tUhtj0w/4/6vkOK7cVsb07u84OlD1j1M0+oBREOkm+jDhLrNl1TcH7WNLc8Q1yDnOWrxwPKlaWlxvCFadK5ZQRJzHX28UcaSvLK2ARBHq791PL7sLzKtVfLm2hfox4JofGusarm2xU+88kwAYiPLp7zr+f0MptPvtNfbeNJV1KUvesTqmSanf7xC4HQXQbVwtosISdneB42aiAYHeNlI+/BOSjwAB1Qt0zlwRqfVSocbLwQxuamdTe0qEdCydZjiTYZTuJ2dhGruijXhkZF41gFhL/9bdstEQI58p2Y8V+/GuTH/iPLPROG7W5FGOagmMQ9fKztQhfC1O9bITc98rW2
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 03:18:29.7936
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 30c15172-f668-49db-8580-08df5b2341f5
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0001AE1C.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB5646

From: Manish Honap <mhonap@nvidia.com>

vfio_find_cap_start() walks back through pci_config_map while the bytes
hold the same capability ID. For two capabilities with the same ID back
to back, such as two DVSECs or two Vendor-Specific capabilities
(PCI_CAP_ID_VNDR), it returns the start of the first one for an offset
in the second. The header of the second one is then at a non-zero
offset, and vfio_direct_config_read() returns its ID and Next pointer
from the device instead of vconfig. The user leaves the virtualized
capability chain there and follows the physical one, which can include
the capabilities vfio hides.

Take the start from the capability chains in vconfig, which skip hidden
capabilities.

Fixes: 89e1f7d4c66d ("vfio: Add PCI device driver")
Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/vfio/pci/vfio_pci_config.c | 48 ++++++++++++++++++++++--------
 1 file changed, 36 insertions(+), 12 deletions(-)

diff --git a/drivers/vfio/pci/vfio_pci_config.c b/drivers/vfio/pci/vfio_pci_config.c
index 1127e246b786..ab0b7c82eef7 100644
--- a/drivers/vfio/pci/vfio_pci_config.c
+++ b/drivers/vfio/pci/vfio_pci_config.c
@@ -31,6 +31,9 @@
 /* Fake capability ID for standard config space */
 #define PCI_CAP_ID_BASIC	0
 
+#define VFIO_PCI_CAP_MAX_LOOPS	\
+	((PCI_CFG_SPACE_SIZE - PCI_STD_HEADER_SIZEOF) / PCI_CAP_SIZEOF)
+
 #define is_bar(offset)	\
 	((offset >= PCI_BASE_ADDRESS_0 && offset < PCI_BASE_ADDRESS_5 + 4) || \
 	 (offset >= PCI_ROM_ADDRESS && offset < PCI_ROM_ADDRESS + 4))
@@ -1129,21 +1132,42 @@ int __init vfio_pci_init_perm_bits(void)
 	return ret;
 }
 
+/* Abutting capabilities with the same ID cannot be told apart in the map */
 static int vfio_find_cap_start(struct vfio_pci_core_device *vdev, int pos)
 {
-	u8 cap;
-	int base = (pos >= PCI_CFG_SPACE_SIZE) ? PCI_CFG_SPACE_SIZE :
-						 PCI_STD_HEADER_SIZEOF;
-	cap = vdev->pci_config_map[pos];
+	int loops = VFIO_PCI_CAP_MAX_LOOPS;
+	u8 *map = vdev->pci_config_map;
+	u8 cpos = vdev->vconfig[PCI_CAPABILITY_LIST];
+	int start = 0;
 
-	if (cap == PCI_CAP_ID_BASIC)
-		return 0;
+	WARN_ON_ONCE(map[pos] >= PCI_CAP_ID_INVALID_VIRT);
+
+	while (cpos && loops--) {
+		if (cpos <= pos && cpos > start && map[cpos] == map[pos])
+			start = cpos;
+		cpos = vdev->vconfig[cpos + PCI_CAP_LIST_NEXT];
+	}
+
+	return start;
+}
 
-	/* XXX Can we have to abutting capabilities of the same type? */
-	while (pos - 1 >= base && vdev->pci_config_map[pos - 1] == cap)
-		pos--;
+static int vfio_find_ecap_start(struct vfio_pci_core_device *vdev, int pos)
+{
+	int loops = (vdev->pdev->cfg_size - PCI_CFG_SPACE_SIZE) / PCI_CAP_SIZEOF;
+	int epos = PCI_CFG_SPACE_SIZE, start = 0;
+	u8 *map = vdev->pci_config_map;
+
+	WARN_ON_ONCE(map[pos] >= PCI_CAP_ID_INVALID_VIRT);
+
+	while (loops-- && epos >= PCI_CFG_SPACE_SIZE) {
+		u32 header = le32_to_cpu(*(__le32 *)&vdev->vconfig[epos]);
+
+		if (epos <= pos && epos > start && map[epos] == map[pos])
+			start = epos;
+		epos = PCI_EXT_CAP_NEXT(header);
+	}
 
-	return pos;
+	return start;
 }
 
 static int vfio_msi_config_read(struct vfio_pci_core_device *vdev, int pos,
@@ -1563,7 +1587,7 @@ static int vfio_cap_init(struct vfio_pci_core_device *vdev)
 	prev = &vdev->vconfig[PCI_CAPABILITY_LIST];
 
 	/* We can bound our loop, capabilities are dword aligned */
-	loops = (PCI_CFG_SPACE_SIZE - PCI_STD_HEADER_SIZEOF) / PCI_CAP_SIZEOF;
+	loops = VFIO_PCI_CAP_MAX_LOOPS;
 	while (pos && loops--) {
 		u8 next;
 		int i, len = 0;
@@ -1942,7 +1966,7 @@ ssize_t vfio_pci_config_rw_single(struct vfio_pci_core_device *vdev,
 			else
 				perm = &ecap_perms[cap_id];
 
-			cap_start = vfio_find_cap_start(vdev, *ppos);
+			cap_start = vfio_find_ecap_start(vdev, *ppos);
 		} else {
 			WARN_ON(cap_id > PCI_CAP_ID_MAX);
 
-- 
2.53.0

