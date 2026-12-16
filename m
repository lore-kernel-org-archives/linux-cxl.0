Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797391130;
	b=mGPVsHnD8nUFIEpGE04GJS+wMrpQ6h0U1m1QJAJkNUlZpOiGSLqBla/ATD+7mkIK646H
	 b00eiRuHVCroitAGhiDnVCW3AUQeWr6sEyjgCyK3DehBmXb8cmIAc8ocoOjNxHCJnXtwa
	 QVpXzC/tvLb0k20znAZLtFRNApYLriTDpu6Wa+qXAnzsdIbTM0Z4LsfDXAEbVzZzNXIQA
	 ly6YQlI/Q5oTqAmA1ZdWxJY0x5GF5KXLMkg3XU6oziCxdXklK/9VZbhNW2OFRN/DxEIHu
	 W3vf4QBYeLHmbYe57ufz9ahkM9AT3Ych17U5bbb2mcxEm+tXI9OhHRbtO8QYW57BzNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391130;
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
	bh=RMGYsSkj4Cz+po6DeU2XOqTIvAV/XbWpsPBnqSUrUDQ=;
	b=f1QtU/Y7FT/BpE+uEbWSD9zq9g9XrpFDi9OICh4DvB+AdEyRarvjUSewRLiIGrKkJxOY
	 yS+01XX2DNOvNNhZHxx0phMsw/lRwffQ8ElfXIRKZ+BKG8K5zVmygQgGpeMb0I5L7b5yM
	 +HDnHG3q59o0GBtnDYr6vyS8zCcygQ4O8pbn+yE2Vnii2aWDPjaSlJFI4nWe7+seLNlEi
	 so6DJHSvJX8OGA4ycHUpE2fthaXqyx9jbG2p3P8WadIzEK/SCJUn7/fzvddJcFnfMtHvX
	 RVCLAni8/l2K15OTnTVKksLo/vCyUOmRAahrH9ZjhC1pjBLghzI2JxLTtTHZuciJ1GA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AZxrQTgF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.6
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010006.outbound.protection.outlook.com [52.101.56.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4AE3606A31D;
	Wed, 16 Dec 2026 03:18:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4AE3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AZxrQTgF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KCFFPjsRTFuM2TFP4ylARxsiD1QW67r4OEkU/hnvy+TWq246D0/ncnrREKkvAkhMQa88mf28MtRbbuwCwCc5K+5OTC2GM8fxPsbpcOm3s9z+1weVGp7ZJ04yAa7v97yNepkMCMMdr4Dn4WIBHXRpAU4En9vcdM7YsSPouARCyBX9Ys+S95kGgjRwQtucvejyS16mOWZq7L94SOMAEuDYbV7JMjUiYr9xHkVhxJ0EI1Bns2FlW/Akk2inNg1hkEKSNWw3JeXssDZ5wgxEGontmImeD7Pm+OaSk7e0zsatlagRhFDzylWkpkXoQWDG61SIFT9wNbnASdPQYtPhzPv9ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RMGYsSkj4Cz+po6DeU2XOqTIvAV/XbWpsPBnqSUrUDQ=;
 b=YMnvxSN6iI6Q60fnj8MLUc6hJAkPiltX0CXx3sj7cvo72z9+/gRfao5nb3osaj7D+X9nNxZW+HmTgQVz4dn4wuozi0c6+QD0xkniLhD7uNzFxyb/WfjDfHRMSpGvlMcyMd7MvMlUipkOpBiCU4hIgxkgup5wGfjwUqxW7/rS9/EC3upHivoDgecZYZ4FkhDGnbk2W+Zg0uDH3mfssWBT1Zrnl9g2qO9+wWa70Bh1NSaPwKfwp11Shvdq7GFbTddBx8ecIEltNU+ypkRXxEq4ygHtT2bt/nJfI7kIaq9SDeyaAjvu0zZgrMqMHvlIRYUFUBw7RraYT17UF3C54fnoew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=shazbot.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RMGYsSkj4Cz+po6DeU2XOqTIvAV/XbWpsPBnqSUrUDQ=;
 b=AZxrQTgFqLWynxAPbcmXZtvQ08+NpIZTFzH0Ll/k+pAfpJswSh4I3NYN2CVMCy4yreRpJY/Pd8PXCBwesp/s+CtUCLPjQYxoRHdlPDZzB9HPcX0WcMub8WCIH6jSAlwkKkEJkOzaJ8q2iSIZGpu19noUWbeROTuIJUFtrLJ/3lYLFo5d3xf0KvEBruZJHyttIFfz3MorROY5gsUGAphpAemJcwpZwyTYWeGxda8TSz5fQJRkCz804sgdJakQ/BeyEiRdXVYsKkmieg+4ZEk0+laVAeg9oZOreINzuLNUeCHRVLOstZ5zM2ipbdA/nnDEfUTPsLTs5l/+aV4kiloDMg==
Received: from BY3PR10CA0007.namprd10.prod.outlook.com (2603:10b6:a03:255::12)
 by BN7PPF5D27497F1.namprd12.prod.outlook.com (2603:10b6:40f:fc02::6d1) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 03:18:43 +0000
Received: from MW1PEPF0001888D.namprd03.prod.outlook.com
 (2603:10b6:a03:255:cafe::a1) by BY3PR10CA0007.outlook.office365.com
 (2603:10b6:a03:255::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 03:18:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 MW1PEPF0001888D.mail.protection.outlook.com (10.167.249.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 03:18:42 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 19:18:14 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 19:18:11 -0800
From: <mhonap@nvidia.com>
To: <alex@shazbot.org>, <ankita@nvidia.com>, <icheng@nvidia.com>,
	<satyanarayana.k.v.p@intel.com>
CC: <kjaju@nvidia.com>, <mhonap@nvidia.com>, <kvm@vger.kernel.org>,
	<linux-cxl@vger.kernel.org>
Subject: [PATCH v4 4/4] vfio/pci: Prevent user writes to CXL DVSECs
Date: Wed, 16 Dec 2026 08:47:38 +0530
Message-ID: <20261216031739.2510285-5-mhonap@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: MW1PEPF0001888D:EE_|BN7PPF5D27497F1:EE_
X-MS-Office365-Filtering-Correlation-Id: 4e9896ef-2471-47b8-e724-08df5b23499b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|56012099006|11063799006|22082099003|18002099003|261009223027099003|261026121527099003|261102123227099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	x2dZguqvVflpKRZ9Sw7EUjosx1NUWOx/EvgGi+4y/r8udBpKnaqIREgms444Mf06CF2QQ/jt9e1dnQPlXl6eI5pAP4cwFosLmaH8vJKOpc6Sdf6KugLG4BYercGclLXVuwlsAkscilOB4YY034uet0dboptbx5xc6WvI3QBwC16CDMOYabv6EzzdxHpJ4bCTaT+nhfqWYeIFsLjiv7M/n4Fu+jRwfweIEGldtoK72W2MFc8uPe0r5aLMzMXDAnBvV8HRD9gUbsaALwdojXuGJfslsIJ5b1YF4h5jsbc5L/XuB5e4J51gFlANcWII9hdewzdHvER7xk5meRv+PxPCBS/8+fQxRVX85fnBB7SqhVsuOXek5jG7Xwr7SU8iWVYCUWoRYblPWsYwSb3Cehnq3QwbDGPfDvMpUcIBtCYmiQtJlLcTM1JL+QB7ii9xNIDEANAKlZRbQEF/Kv+SKJCVe7sjow0ozZp7qe03y//+I35J2S4ABMX3JZMfMrl/c+rks/4qJ+X2s3kZsdzEbfrqWgbXbrb+hHmEyqX8KuucksGW2zAE3O9Q0Ly5TZqpuqQ3N0XTAW02BciYuTnzPrQ4u/KIyyg5h8Rj7y06NmFkV76CvLXE+VU0w4H3bFOSGXqZRmya8HjsmDjQ1BZn3jrDO4ggPzqL8deQ9Wo16d5ESZhYZ/2h+1qO/J4QJdFlUoo1XFiGYSYRit0J1SGVThM2kQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(22082099003)(18002099003)(261009223027099003)(261026121527099003)(261102123227099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	XycJaZNhQpqm4jG44f6LR1PdpdJuDFTRsFyM/dLygRJT1IqhB4K7igSY5Bx78K4q/+CGQchcNSn+4Z7pZuUEdI7bPxshme3/PdohspLHcyOFytw0OSLB++0PhnqQvtfaWZGqZoT5mA1frK0XDR7D6F7nGC5zNlo+UrvBB3myprKOcmxBgVPz2QoHvRKeQ+Ni2O4rK/Nz1G6aY69Ck95Rt5HZQFc27IbUqSVC2h59yV3NCSezsgJgtScRCVpS+79LISlwlisLt3P9r3QfRGcV3ak01Z43b6HpT1a+S28QOO9IInu3d2GicXJCuGoviPvl+76TQKnahyGxxjm3n4tZxd8HiCieKUfdQK4ytgsFKzfkevizx0v94L9yUcLRmVhatohPsV706YN8Pw8l1E2oUa0ZBdSScjRILOvI7xroXUu93eMRv8CiBnnFE8BIzqEu
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 03:18:42.5845
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4e9896ef-2471-47b8-e724-08df5b23499b
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW1PEPF0001888D.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPF5D27497F1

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

vfio-pci does not give the user CXL.cache or CXL.mem resources. Drop
writes to every DVSEC with the CXL vendor ID in the DVSEC writefn.
Reads still return the device values.

Fixes: 6467d0740a2b ("vfio/pci: Add DVSEC PCI Extended Config Capability to user visible list.")
Cc: Ankit Agrawal <ankita@nvidia.com>
Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/vfio/pci/vfio_pci_config.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/drivers/vfio/pci/vfio_pci_config.c b/drivers/vfio/pci/vfio_pci_config.c
index ab0b7c82eef7..6625ad644119 100644
--- a/drivers/vfio/pci/vfio_pci_config.c
+++ b/drivers/vfio/pci/vfio_pci_config.c
@@ -286,6 +286,27 @@ static int vfio_raw_config_write(struct vfio_pci_core_device *vdev, int pos,
 	return count;
 }
 
+static int vfio_dvsec_config_write(struct vfio_pci_core_device *vdev, int pos,
+				   int count, struct perm_bits *perm,
+				   int offset, __le32 val)
+{
+	int start = pos - offset;
+	__le32 *header1 = (__le32 *)&vdev->vconfig[start + PCI_DVSEC_HEADER1];
+
+	/*
+	 * Writes to a CXL DVSEC can disable CXL.mem or CXL.cache, start a
+	 * CXL Reset or set CONFIG_LOCK (CXL r4.0 sec 8.1.3).  vfio-pci does
+	 * not track any of this, so drop all writes to DVSECs with the CXL
+	 * vendor ID.  vfio_ext_cap_len() includes the whole DVSEC header, so
+	 * Header 1 is in vconfig.
+	 */
+	if (start + PCI_DVSEC_HEADER2 <= vdev->pdev->cfg_size &&
+	    PCI_DVSEC_HEADER1_VID(le32_to_cpu(*header1)) == PCI_VENDOR_ID_CXL)
+		return count;
+
+	return vfio_raw_config_write(vdev, pos, count, perm, offset, val);
+}
+
 static int vfio_raw_config_read(struct vfio_pci_core_device *vdev, int pos,
 				int count, struct perm_bits *perm,
 				int offset, __le32 *val)
@@ -1124,7 +1145,7 @@ int __init vfio_pci_init_perm_bits(void)
 	ret |= init_pci_ext_cap_err_perm(&ecap_perms[PCI_EXT_CAP_ID_ERR]);
 	ret |= init_pci_ext_cap_pwr_perm(&ecap_perms[PCI_EXT_CAP_ID_PWR]);
 	ecap_perms[PCI_EXT_CAP_ID_VNDR].writefn = vfio_raw_config_write;
-	ecap_perms[PCI_EXT_CAP_ID_DVSEC].writefn = vfio_raw_config_write;
+	ecap_perms[PCI_EXT_CAP_ID_DVSEC].writefn = vfio_dvsec_config_write;
 
 	if (ret)
 		vfio_pci_uninit_perm_bits();
-- 
2.53.0

