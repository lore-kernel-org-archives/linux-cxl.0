Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797391112;
	b=Z670KANNYysrP4AGdm1xoZCWYz2cQxxIBcAUzCuoDbiJhxZmsrU1ePptgfU6axWiI8Df
	 r5hGjMHKJ4Jk1p3K6EbNZJ7Dy3LP4VIWSmQK8UiUWJsXtNiY32QN6+P6NiwJ+L4zT+2UT
	 Qacubcv0tR/Mdk8I3/3Thm/qDkFrOefVpt6KT/+Flr44/dRJ97d9Aok+MeSrT8LClHu2T
	 wOWVsluVYbfRyEYBRJW/3u+wD2l8lLIB/mEZmbI6TSb0I/1mK55rvOvh2W6l7hM6AMB1G
	 v3zczxtQhpxFdQ9E/EAJlAArrlat+yottKim9vd/D6WTRmX4Q7SB69XANXc1yT8bCig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391112;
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
	bh=S/r93SfkbfYaDHO+8Ggd7tojfO2TbqzOfyMHTr9Xs5s=;
	b=kLZXhVJYk4ume1bIf8fH/YQrWsC7DtW2bHDUVKrdS42desfvAM6htXY1KgmiyJCLBeqH
	 X6EA83SydJ8iPRwi1jNnCJvFOaShqO97f+gRiR68CUwoREfrdIiL/AQLN30cnSfp9xyeA
	 YPbQNQePlSCHXSzz6q2w6JgAH6Gdbg+yhX6rnqPqgIaTQfrSCA6+l7K+EQXmLJiVIPvoD
	 wZADjPw7eNJmtu4opIGPqEupab3eoz3sDwSbBaY/V8GHN/QJWIxJXbvGX1H/bYRomejM4
	 U9pr4ajCBh1tZV8ou89wLeG6N5Zwen2EFV7SKB+FnuWDjTcLbfOjkRAHijKY8mcaS0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YDxnyTwe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.6
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010006.outbound.protection.outlook.com [52.101.201.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC7C606A326;
	Wed, 16 Dec 2026 03:18:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FC7C606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YDxnyTwe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tB0R9R0VN15SPhzR35DhmCSPFjjUonK4SfUci240Eog9ugN5Udw+VXrnNEiyH3MOuz/P6LcdvP6XKOsvgFjpJv34u2mRITjQBWuD66DOd6+3wPWk4jaFFROXRJYvARLLYaiys6GlcMcsylzscAOJjCwrDFn1TZzCf5W+0jkPC5w0aUW/kciQ/iuqHO8zkoPdI1DxN5mpDOEUNuLHIxkZ8oUGMSEr0aliHsFecdI4HKuPkw4xwyiQi5U0U6tJs8J8PSTIisGQzLYnZdXqy+qgKHdF1D+4H+n0NZ63/J/zJomXy1OGtukWlhzJlQRNSLe0Th1GaO5oMWJbnAhbmaZbFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S/r93SfkbfYaDHO+8Ggd7tojfO2TbqzOfyMHTr9Xs5s=;
 b=LNBb9dMmAcL1qB0o98FRWGUvchnQI00hWVU4VkrstaAUo7MkiVlhLlQqvCY//AGda4m3kEOP/hPgPlZhs7V4lbHdPq/Mw6JBPxxaAjAyb8DGalixYfX3aRt8binsWUlM1zzCVae8ewXm+Zv5KlyXMDF26r3RmgYzCoTBO1zu7AWL6ILULvbYFZr/lNoroxPR7vKNmD6/fTUuSZxxoxD0wYTNa5D5lOHEM+aQDiKRTkX6ojo5V5r7BGsOYVNG0xMyBOKaTV3FkKTLUmIPC83SsUBSuJw9GuF1KQoPxImuZry1A7Un5Sn5aBGSMwmbtjxZKixN8g6wgRHGvKRiock8sw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=shazbot.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S/r93SfkbfYaDHO+8Ggd7tojfO2TbqzOfyMHTr9Xs5s=;
 b=YDxnyTwem3skAuyTsyiVFZOKZ/Eng/jND5l9zV53hR7PyBfDvw32DF7CJH3gCZiLHI7aFi+NTzpB5NnL20u/uPAhiGiZmgqyWMrv5lJpn+osl2I4pPrZfpXNeJW0A+MvWKd+IhIJr9AGszdgbX52QQmUPFq6lnFiDztQTyq920CcrsewZF0CtV1WzHacbY+NxNf7GTBIXv3aJzqf19CxYskcPy4Vl8TIqxV3p61NiV3on7VqZmy6xqPPkOzaRQKmr6MwNabc3p+dXHyTAg/kiMxc1kQxcbKhs2GYhyjv046v/oNiP++XE//xXfZhmEl3UNlUgmf6qZOxHSFl+Y9vog==
Received: from PH8PR05CA0018.namprd05.prod.outlook.com (2603:10b6:510:2cc::21)
 by DS0PR12MB9321.namprd12.prod.outlook.com (2603:10b6:8:1b8::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 03:18:28 +0000
Received: from BY1PEPF0001AE1C.namprd04.prod.outlook.com
 (2603:10b6:510:2cc:cafe::5a) by PH8PR05CA0018.outlook.office365.com
 (2603:10b6:510:2cc::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Wed, 16
 Dec 2026 03:18:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BY1PEPF0001AE1C.mail.protection.outlook.com (10.167.242.105) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 03:18:27 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 19:18:08 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 19:18:05 -0800
From: <mhonap@nvidia.com>
To: <alex@shazbot.org>, <ankita@nvidia.com>, <icheng@nvidia.com>,
	<satyanarayana.k.v.p@intel.com>
CC: <kjaju@nvidia.com>, <mhonap@nvidia.com>, <kvm@vger.kernel.org>,
	<linux-cxl@vger.kernel.org>
Subject: [PATCH v4 2/4] vfio/pci: Fix short capability lengths read from the device
Date: Wed, 16 Dec 2026 08:47:36 +0530
Message-ID: <20261216031739.2510285-3-mhonap@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE1C:EE_|DS0PR12MB9321:EE_
X-MS-Office365-Filtering-Correlation-Id: 19818331-4f0d-4211-8a78-08df5b2340a1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|1800799024|23010399003|36860700016|11063799006|56012099006|6133799003|22082099003|18002099003|261021123027099003|261021121427099003|261009223027099003|261028144727099003|261026121527099003|261022105027099003|261026140227099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	bVnPSDCHBhmQkbhdzEctPC9I10HHQN0hLJD1xfvmlBCxkzFI9IOkZh+W6o60dW08owzKlV9mxQ1SJhuYUjm/NZkGZf4ZxMLpDppP5pEf5fdY7Z/juor/bVTcT6UZS/I0sL61rx7ZY/kjgxK4F+c4+Fxb6IFVckRawsWTyb5z+oIwmPvIIbrVaYAhqUUKttab6mpFMRaXRb4sUbHus7GQ1jqy5ldvwcidr5epIF9GPxK4GrEp05m72w8rUBGETCtVUS8rVeU6LoCAbvYGHGYDb5h3h5yYR4zlpSHp1i0aPlpZzW7Pzzm+50ItnqXg2bwLZrUY4z7e2gg4JrndaOdYICEE8TmQH+KGlwRcncbMWKdliBLjP5lnQ5kLFPXIa+qcQ5o82NjaMAT+3GMn9NTa0K7sDvwIEMZmzu9BOUSFD3dFuZBgB9mM9Rq6J3ZwkWOaaD3Ba2BqQap8c6mj08Q4w4OCYjV0gBVxkCGLxxCPpmhykUTAXcx8g5UcXkPIZsWbeNRfes03Z4RZGvskgR+nKFMw9Vgn69ZxO1IKvYXvi82BX4BlFeeTJavpJbPQE8BRDRRc6GE0bRPeHOqFV+IOJPywZj8Lf63/OJjIaZialeS77m7ZaQM1TUBkUEDPZ0IV5HfTqMEA2+nawsBhlKc9Co+DB9nioFB/7TMwLqnEFBaWHKab1IVvbS2v29dl7ZLFrNqjaU3DKZe0VnJKfS9dMg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(82310400026)(1800799024)(23010399003)(36860700016)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(261009223027099003)(261028144727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	M84dEve25ftq2v4kb9cYOhy/kpekUyJxpV6OfYQYvCvPE63TvPF/WG5iGUmjuxEvVhiidVmxidOtVkBRvWNmuU5qiENc2wUnEe/6ESKkmY7GhLDqxC+RY1n8gzjRCqIPbrdc6VjgUk3Gs+OP+jYVNZ9NUs1A2NCenl+L9BN2WHYtHm1ICkUVUQx2ezwOW8lRuIlDwyXfLSNVSQR4ZCUu/nAtKv6sdVLFEe1jiSzdHNteS3yko5++Zp5BYjrlnpUv+Nnsri/ipMNt9E5zuIOK2LiiuaAhIQpuQ90gss6mu8pGS53y7EkBxtJWK2AgY2lL5Bz3xrc3ZTQY/K3sDawX7S4ioQvPnkrpqmPNXXj4i4oj8y41oAyTYOnXT++2tOH7XP8YVck6fKcr7dUhNPWL9CdbsMoE0WHSuT4ZW8ImUctLgkqpBpn0JwVUrxzt1s1n
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 03:18:27.5866
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 19818331-4f0d-4211-8a78-08df5b2340a1
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0001AE1C.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB9321

From: Manish Honap <mhonap@nvidia.com>

vfio_direct_config_read() returns the ID and Next bytes of a standard
capability, and the header of an extended capability, from vconfig.
vconfig holds these bytes only where pci_config_map covers them.

Three capability lengths come from the device with no minimum:
- Vendor-Specific Capability
- Vendor-Specific Extended-Capability
- DVSEC

A length shorter than the header leaves header bytes unassigned. The
user then reads and writes them in the device. Next pointer is also
read from the device in this case and this can follow the physical
capability chain.

Enforce a minimum where vfio reads these lengths:
- a word for the Vendor-Specific Capability;
- a dword for the Vendor-Specific Extended Capability;
- the header up to Header 2 for a DVSEC.

A capability of these types that reports length 0 now stays in the list
with its header.

Fixes: 89e1f7d4c66d ("vfio: Add PCI device driver")
Fixes: 6467d0740a2b ("vfio/pci: Add DVSEC PCI Extended Config Capability to user visible list.")
Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/vfio/pci/vfio_pci_config.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/vfio/pci/vfio_pci_config.c b/drivers/vfio/pci/vfio_pci_config.c
index 34d8d617e0cc..1127e246b786 100644
--- a/drivers/vfio/pci/vfio_pci_config.c
+++ b/drivers/vfio/pci/vfio_pci_config.c
@@ -1353,7 +1353,8 @@ static int vfio_cap_len(struct vfio_pci_core_device *vdev, u8 cap, u8 pos)
 		if (ret)
 			return pcibios_err_to_errno(ret);
 
-		return byte;
+		/* enforce minimum cap length for sizes read from device */
+		return max_t(int, byte, PCI_CAP_FLAGS);
 	case PCI_CAP_ID_EXP:
 		if (pdev->cfg_size > PCI_CFG_SPACE_SIZE) {
 			/* Test for extended capabilities */
@@ -1410,7 +1411,8 @@ static int vfio_ext_cap_len(struct vfio_pci_core_device *vdev, u16 ecap, u16 epo
 		if (ret)
 			return pcibios_err_to_errno(ret);
 
-		return PCI_VNDR_HEADER_LEN(dword);
+		/* enforce minimum cap length for sizes read from device */
+		return max_t(int, PCI_VNDR_HEADER_LEN(dword), PCI_CAP_SIZEOF);
 	case PCI_EXT_CAP_ID_VC:
 	case PCI_EXT_CAP_ID_VC9:
 	case PCI_EXT_CAP_ID_MFVC:
@@ -1467,7 +1469,9 @@ static int vfio_ext_cap_len(struct vfio_pci_core_device *vdev, u16 ecap, u16 epo
 		ret = pci_read_config_dword(pdev, epos + PCI_DVSEC_HEADER1, &dword);
 		if (ret)
 			return pcibios_err_to_errno(ret);
-		return PCI_DVSEC_HEADER1_LEN(dword);
+		/* enforce minimum cap length for sizes read from device */
+		return max_t(int, PCI_DVSEC_HEADER1_LEN(dword),
+			     PCI_DVSEC_HEADER2 + 2);
 	default:
 		pci_warn(pdev, "%s: unknown length for PCI ecap %#x@%#x\n",
 			 __func__, ecap, epos);
-- 
2.53.0

