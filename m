Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796560642;
	b=fUzWj8yfx60cBH6PHj6UXX/OCIyic0rpjiwaAwNeja9s3PTutbeA93SM/Va/gJPc1Hp3
	 HE3B+TDxMGAI/m3viFTsi0EGtu5eZSyxFB/9vZI0/owXOG/FmkiLuNBM01PFDC7RmEz/O
	 7QBZfGc4pAyF7vcTqpKrtKWpHuz6vvxHL7EjXqMQx0qh8inh+VsialkV6WNy20uvYp8os
	 3yqiPfWHgOS724OgtFk7/SFztDwMQYGi85dCJ4UdR0WumJPBfJDo6S19x6kKXEfylokjt
	 1qf3lETy8UOZb7xYr/svyJxXocpB6a1Hmm5IstYuV20eLNOzOarGUOWxXDRoJWxHwJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796560642;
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
	bh=XYzGLGtLfqsIBMNEmymLPaP2TFIm+IbVks6+rE+DDbc=;
	b=oFAAuOXPBTcRmdOUreMDIYS1JYOQFin3Nzg4uvSFx6zQhFHkiivmogPCLI4o31ylBH3u
	 nsS/CAFFP15XoNGCemiHQKXF2UXvwSWBTNqsLrGNCxC7swvYXeACqnbV8MbXqjbccAyPq
	 OaoQtjSIYKX0PNbHJJ9V3UemT33M195bw43kongS9l2npmPZjxPFQfUID9mVxh9wlI4kO
	 6zSyF9KBagYg3OuYfolahQWX8L22jjE5/19v0zfsLcZUsKGBcoMEHJmepVAZAwe96SKtq
	 928/z0iLAtjo40VaDoiiEGBdSnoMfYXiIIgeAkFmMsC3Y6GA/He4/oI53nSqpfSBNaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cPFbWu08;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.34
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010034.outbound.protection.outlook.com [40.93.198.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B955D606A31F;
	Sun,  6 Dec 2026 12:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B955D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cPFbWu08
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DdyrnbqtCG8ud5M4hMap2vrwCv7QhHXBXYmkGwaEA1S+Eu83JeaP19I6VcGb3XwOmx2lb8RL9iJYNX6I+8KW2YTB9tDUQ75T/B0Rij/uWlX//fWqaL+fnWX12JaXzgPwPAletgxNVr2HENwr2wFFKxFNpi+7hxpoE6zVGBobHLZgvPn6ieG3yc2sR6z/x/vm/odBxOxmd9mapd5nUDD8/TngVe5zRtiEdfTuBgY02JOjp1fbj+O8nI9udCTb9nLcgdGpsoO3r3FXLZtWsgSo350ZMOMryfRwkK4VECLjriaQ2h4faN3yvqrveP/bjGHEOXJ15Xgl5yEkotGUu2BngA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XYzGLGtLfqsIBMNEmymLPaP2TFIm+IbVks6+rE+DDbc=;
 b=pMoLCIPUDBHYjp2aK3cwQobII7etvCA42XIheORUw8yrw9JMCxX5yasLkgCbAO6bjPYhQ0kbifIbHY+thCoDkRMvA+VbjCJzKa8qZhbEbfUCMXxrTDeCYCxWaP5mw8jclEnph30KUDvBhSc+XbJEGpKtDnUZPGYvgocxmf9mZsd7a56//5iaCWp7DkutyADpD+g5EuMKv98HSdyLRLyhNa7uITrxmJvHk6N3UPr9zP9pXQL1FhRJuPp147EVvxRY7/IJ8eYxFXIXg0rwTwQFgwc+Ovl5y1IegI0c7LBS6MSIkdrK2gRp+qy35FpJh6OLHMXSP0rZPsBysGHSF/hHsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=shazbot.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XYzGLGtLfqsIBMNEmymLPaP2TFIm+IbVks6+rE+DDbc=;
 b=cPFbWu084l789iRplRLKue31zYmeckWaD0ii++uj7P7R50aCQXgPAxgnqAXyKzRKErUz66V3IIMx7C8x2d6BJfsrVnD622qBbX9AUKqorJBzUHZSlWNawbHRkcBGpSX3Kjke6fv8LUcLv0OafhOzvrjF57Kpwms4H3pbeMvhFqfmYnjdMixvhwYmNGo33971M6nIZ3BA/R1bcntUP/m/TlbaaOGgdyhI19vFPgUHHQUr+BPRdYJ5KqY1gbumvQpE/PSz/9bnbhAqr+3YyfFvNm1LqIzTGEeDRX7K4DFpn+zPEvwdpx8xse1Fdl+m6aI1aHtqI2I1/dAALN2nH0nv6A==
Received: from SJ0PR03CA0141.namprd03.prod.outlook.com (2603:10b6:a03:33c::26)
 by DM6PR12MB4451.namprd12.prod.outlook.com (2603:10b6:5:2ab::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sun, 6 Dec
 2026 12:37:18 +0000
Received: from PH4PEPF0000B60D.namprd21.prod.outlook.com
 (2603:10b6:a03:33c:cafe::43) by SJ0PR03CA0141.outlook.office365.com
 (2603:10b6:a03:33c::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Sun, 6
 Dec 2026 12:37:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 PH4PEPF0000B60D.mail.protection.outlook.com (10.167.243.88) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Sun, 6 Dec 2026 12:37:17 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 04:37:02 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 04:36:59 -0800
From: <mhonap@nvidia.com>
To: <alex@shazbot.org>, <ankita@nvidia.com>, <satyanarayana.k.v.p@intel.com>
CC: <kjaju@nvidia.com>, <mhonap@nvidia.com>, <kvm@vger.kernel.org>,
	<linux-cxl@vger.kernel.org>
Subject: [PATCH v2 2/2] vfio/pci: Make the CXL DVSECs read-only
Date: Sun, 6 Dec 2026 18:06:37 +0530
Message-ID: <20261206123637.1726947-3-mhonap@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206123637.1726947-1-mhonap@nvidia.com>
References: <20261206123637.1726947-1-mhonap@nvidia.com>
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
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60D:EE_|DM6PR12MB4451:EE_
X-MS-Office365-Filtering-Correlation-Id: 7e5f5f75-444a-4d3b-a4b9-08df5395a9f0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|376014|23010399003|1800799024|11063799006|261009223027099003|261021123027099003|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	e00VdpszIaylI21GQEp6xFdhuCKaS0FyG5UW2ezSmAGLQf39D+p16hBXUSyc/GunyHrqvgweFKbiQOj0KWfXcvWUuL3l03qqYKf+XyJNayW5B5/p5ZvxtMfOAE9JPvczqYFlqRQ6V9fOrNn3VOnEud/N72dKFQ2U5efyN0y+upbkE4BVchLaYBcWFCGtplkItRiVIM6dKVrrlOwvQm/VEBxqB1XNrCeV1FFOkBbtarJTubtxPNGjv5hrLKums6+Qw5fvtD991hqNci2+A9zVJrdn5pAat7rMUynXwIpZSDUlTrZGEG4XoNiIOoWyj9K72Ks1rhL7FktlAl/aOwQkCFMauA3bGHWbxuKDqcxeO4XMRAezrawk8DB1Q+KQ3jtwt3xrXpetxXtWv534plYuiv1pjLeh8uA/NmAG0eae0+DFdLW2vmBLEXrQVmQQqBsCC9xaTji7ZnwbpNiHIlSfB+f43+It30jcQy2abhqIu0tK/SpdwCwKDos/Ln/b4kfQZjtMHzLK0dQ3zQNs/73hnmQzB96GY/2NapqNIt/1woXvU4yEJAnsFfC859Kw2DyEdR9TZL9AZ5UwnsLWrgfJc+yPoHvmcDMiQA72r3qnqpSV7RRUSaocNZC7Vjt12/+n1//QEaTD7HBtUsGQmlTVqbWBlGRG2cutWAKbZm0XyTr3KzrYjxU5xyA5H8FkDXVMXgNVzHnTmBK7xY0zDwtqvw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(376014)(23010399003)(1800799024)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	1trnWutkf8i9MhA369Ha5z+YHjOxhJnxoOaa2ZdZKqU3+1SuDHbW9JdJqTw4VR9O2t3eu7r98dhsz7RUQ7etJma7pfFqIRL5Z3jT9rR3jd+XCiNj2NkdOePuBw3FWEyaBRu8TveFHLTvIQzQ8TfB5uPtNE05b7mTzZ1LKTqhcxnzbMoGWi87cvd9hnCX4UJI6ztWlg6/R7BC5yIgtoa02TcB2UCidfTHTGnz5nNqkT3gv509usP0M3se0ggmJBUSknQaCJqWvst6+bCNGpcAnK0TyPJwUkEDQEmyd2qCXwZ9/uflo1iZf38dQnLBmDSx426TLR25DfuUhbehfX03hQFH/23eITjYWux5Kg48YdtoDgRaJRosqqp478QbS8ITAZ0+jRzKAibsoSjw6pG9NCSHH8rxniQLlFNsX12o5FBZ41ngP+6GUQy85tKUr9mn
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 12:37:17.5331
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e5f5f75-444a-4d3b-a4b9-08df5395a9f0
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH4PEPF0000B60D.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4451

From: Manish Honap <mhonap@nvidia.com>

Since commit 6467d0740a2b ("vfio/pci: Add DVSEC PCI Extended Config
Capability to user visible list."), user writes to every DVSEC reach
the device. Every CXL device has the PCIe DVSEC for CXL Devices (CXL
r4.0 Table 8-2), whether it supports CXL.cache, CXL.mem or both.

In it the user can:
- clear Cache_Enable or Mem_Enable (sec 8.1.3.2),
- start a CXL Reset
- cache write back and invalidation the host does not know about
  (sec 8.1.3.4)
- set CONFIG_LOCK, which only a Conventional Reset clears (sec 8.1.3.6)
- optional Test Capability DVSEC has writable fields too (sec 14.16.1)

vfio-pci gives the user no CXL.cache or CXL.mem resources. Drop writes
to every DVSEC with the CXL vendor ID in the DVSEC writefn. Map at
least up to the vendor ID of a DVSEC that reports a shorter length, so
that the vendor ID is in vconfig. Reads still return the device values.

Fixes: 6467d0740a2b ("vfio/pci: Add DVSEC PCI Extended Config Capability to user visible list.")
Cc: Ankit Agrawal <ankita@nvidia.com>
Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/vfio/pci/vfio_pci_config.c | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/drivers/vfio/pci/vfio_pci_config.c b/drivers/vfio/pci/vfio_pci_config.c
index 7eb174b6d5fc..44494b33ebab 100644
--- a/drivers/vfio/pci/vfio_pci_config.c
+++ b/drivers/vfio/pci/vfio_pci_config.c
@@ -283,6 +283,24 @@ static int vfio_raw_config_write(struct vfio_pci_core_device *vdev, int pos,
 	return count;
 }
 
+static int vfio_dvsec_config_write(struct vfio_pci_core_device *vdev, int pos,
+				   int count, struct perm_bits *perm,
+				   int offset, __le32 val)
+{
+	int start = pos - offset;
+
+	/*
+	 * Writes to CXL DVSECs can disable CXL.mem or CXL.cache, start a CXL
+	 * Reset or set CONFIG_LOCK (CXL r4.0 sec 8.1.3); vfio-pci does not
+	 * track this.
+	 */
+	if (le16_to_cpu(*(__le16 *)&vdev->vconfig[start + PCI_DVSEC_HEADER1]) ==
+	    PCI_VENDOR_ID_CXL)
+		return count;
+
+	return vfio_raw_config_write(vdev, pos, count, perm, offset, val);
+}
+
 static int vfio_raw_config_read(struct vfio_pci_core_device *vdev, int pos,
 				int count, struct perm_bits *perm,
 				int offset, __le32 *val)
@@ -1121,7 +1139,7 @@ int __init vfio_pci_init_perm_bits(void)
 	ret |= init_pci_ext_cap_err_perm(&ecap_perms[PCI_EXT_CAP_ID_ERR]);
 	ret |= init_pci_ext_cap_pwr_perm(&ecap_perms[PCI_EXT_CAP_ID_PWR]);
 	ecap_perms[PCI_EXT_CAP_ID_VNDR].writefn = vfio_raw_config_write;
-	ecap_perms[PCI_EXT_CAP_ID_DVSEC].writefn = vfio_raw_config_write;
+	ecap_perms[PCI_EXT_CAP_ID_DVSEC].writefn = vfio_dvsec_config_write;
 
 	if (ret)
 		vfio_pci_uninit_perm_bits();
@@ -1709,6 +1727,10 @@ static int vfio_ecap_init(struct vfio_pci_core_device *vdev)
 
 		len = max(len, PCI_CAP_SIZEOF);
 
+		/* vfio_dvsec_config_write() reads the vendor ID from vconfig */
+		if ((u8)ecap == PCI_EXT_CAP_ID_DVSEC)
+			len = max(len, PCI_DVSEC_HEADER1 + 2);
+
 		for (i = 0; i < len; i++) {
 			if (likely(map[epos + i] == PCI_CAP_ID_INVALID))
 				continue;
-- 
2.53.0

