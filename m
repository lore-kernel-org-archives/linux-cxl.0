Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796202718;
	b=tX2cT86Fb5s8VvbePJM004sw1AFBmAWMTgFhZRfyvm1pueMVGLgS7J2++ROULzdkCp4z
	 8M2I6MJ9hPKDWs4ibSW1d3zyUAeExtat4UfcyDTbXUfMJ/7jwkbcdhc7QtO1wS51D9NcZ
	 KiM4Bxb2YqrSmP/VKm1SnU5BUxVIa4MI18DghrYan+7zyxZAD6IMy/rqspwbLu0lKTFx5
	 nEtuIUs5Vk7wamto+48w7Orgm9zbQ4HzYdc/GlSxi6hd3/LvOyDwYYnUls4KyDJVvwrKL
	 MDL1GGiRqvCS7tWn/JczSYmRAxbyfR2wxYSLDLIGmX7xYdyx6kzwzxJiIVMpjritEBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202718;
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
	bh=PMdA5fLS8tZOe+cd0hYLKEubCy+Xu2Adus0/X6GFlaI=;
	b=WpEyLqxv+vUtD3QI1bBwlzvOlcCAhOSCQixum7nFIn1S83AETG1Th9pWtyluDSYFBaOs
	 XKTvsAMzf2vrvXsCJnP6H2nudfjRu1u3bl3PaKC+BnuzBGNkfBvRqf3TJgmr6xf1nA0DA
	 rKdiwM9d1BWd6J2GCIKRbR1nGhCWQul9lHUvjcntObdmFtTn0lDdxWKE2WHDgHv0A17Rj
	 xQXzMhb1kZ27V/sJwsR+kNQu8CC6p/En/oMiqxk2NQgyKzSNjDNwFbjwZD6cGI/ylxjVX
	 ecJQXtYFcQuC0fE6PIGbs5dYy+BYCEXVKGry8BVb/Vg/uvQbsOlJXFvUoD/fnoD+Pzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=l2BRML6U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.46
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010046.outbound.protection.outlook.com [52.101.56.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CFD4606A322;
	Wed,  2 Dec 2026 09:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CFD4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=l2BRML6U
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F7GcGI4rLh9P1Nvip2iFjNDt3WSYZTNRPbDXCRRZ9EznFXPX0zEznXKD/MGDt+drYpiK5dk473KJSKaPcDYLrvbkM0geHW4tnjeWEt318lmXPbQN557vFRWcPX+qLUKlX8wchaITHj90qM1ccESBFSWkvqsT77IVh6/WSEKjkdT2GqbEK00a4apAHABUwFJ3vsYRe27L+o/B6tgNjTE6cFK0nj3AM4PQ7b3SoGmjevBcyHfWKZNdmCUPzN6rZ23DOJCOyrH+63K6/NvAKzX/jneSAI31JxdNf/ZMuON4+ct38G01hWSnQwX83BDbZmL4sI5gnhPSvEbe+5Dkt8WjFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PMdA5fLS8tZOe+cd0hYLKEubCy+Xu2Adus0/X6GFlaI=;
 b=fdrL4h13UXkHc44NIj1WXJ/lITSE9eajkeo2eXA7MQZWKQZbXmEHXhp3/4cfQI4WYeJ3D79GHPutRKI9S8WKFq0GYQtCvzJTdxRm+FHEXQ3YxuB3mqN8RkRePNsvvpVVU5mu+PCCQLZjjpPysEW6WkajmARg7wvg2HMsxyEnXzsv5Woqp/3ckQRUcQZVkM4lAt4jqSHcYuTVLk6aZ/2OWdMIzdIhphM12E7Hu7epYX64Bl7GxjJpaES6yQVPKs8fEjOXZH59BotyQYI4Oh1B5Wwp2nGQjYb4QIJRX8kCDIuGg0oKYNQ1AHhWqivdudQ6oJFYtKjeA5NVmnQxpecuVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=shazbot.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PMdA5fLS8tZOe+cd0hYLKEubCy+Xu2Adus0/X6GFlaI=;
 b=l2BRML6UuT/CTbnubmwo+A4E1BAcoi0zRmdItl04fqpTlG9lDwRJRG/G+WslFxJG2Q7IpDvesgmdvgHzL/UfHz4CiWhdbpIZgfYxbpAhHSevWPFemrwq434RUmEIBFWxTcDN0V0rUd38C/vTqMnCtXK84nKL1dARVc+8EAuTws3JCKXOgX9T1NSjAgGaqcNjSO1Z2E0k/C2f8R3rZKlVkeJsWX6iO7TsQS3DfNLcLDsRJKuUaKwdgRNUjDui4fHIrxreRcB63nMmabtwTa5Vtcnn0tPQ/zkVOtejP3zsQA2AQAf1Fja6/a4fp8/GNqsPbKgpxDsMnFOz7ujol5fokg==
Received: from CH3P220CA0049.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:13b::29)
 by SA3PR12MB7857.namprd12.prod.outlook.com (2603:10b6:806:31e::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Wed, 2 Dec 2026
 09:11:50 +0000
Received: from BN5PEPF0004698D.namprd02.prod.outlook.com
 (2603:10b6:610:13b:cafe::5d) by CH3P220CA0049.outlook.office365.com
 (2603:10b6:610:13b::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.7 via Frontend Transport; Wed, 2
 Dec 2026 09:11:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN5PEPF0004698D.mail.protection.outlook.com (10.167.245.42) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 09:11:50 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 01:11:31 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 01:11:28 -0800
From: <mhonap@nvidia.com>
To: <alex@shazbot.org>, <ankita@nvidia.com>, <satyanarayana.k.v.p@intel.com>
CC: <kjaju@nvidia.com>, <mhonap@nvidia.com>, <kvm@vger.kernel.org>,
	<linux-cxl@vger.kernel.org>
Subject: [PATCH 1/2] vfio/pci: Find the start of an abutting extended capability
Date: Wed, 2 Dec 2026 14:41:04 +0530
Message-ID: <20261202091105.1674275-2-mhonap@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202091105.1674275-1-mhonap@nvidia.com>
References: <20261202091105.1674275-1-mhonap@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN5PEPF0004698D:EE_|SA3PR12MB7857:EE_
X-MS-Office365-Filtering-Correlation-Id: 6e5ab430-423c-4952-ac9e-08df50544caf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|36860700016|82310400026|1800799024|10067099003|261028144727099003|261026140227099003|261102123227099003|56012099006|11063799006|261021121427099003|261009223027099003|261022075727099003|261022105027099003|22082099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	RF+O+LaIO2aHY/xZJ9NtpUafOB8jvvyYfDwn6XhD2PksSNXHoD2mYK4tEElIMhAI6NUDz6cmKNaX0f7FIgwlp7uvzxc6vApkIGE5mli/KICmGKvFU1yVQOXJUQpnBYWRKJr1MklKElRZY+F93GpqVM72QV4kHek5PHiVmvYYzRWsHLcDllKH5f36wsF8vFY3AQHrcCltB1hsyv9NF2YTYGAIrhu/8yGtk9DCLXhD/VebWZgSdxHcqLfQC6MyeQS1rrutVoF+UYJVn3EGawcfrdFY9mxwP7DNzYBcawKphRW2vhgOIXnVhl5QSkApCtowlu3wDnu2BrZoFOrfbiJaTnHVG2BjOgoc8yXoCoWIH8DLC53ngwZ8R2OxPNMdxr5J0boGSg2iiy7vBcGDkErZyV/w6bOHqqNCaH43gfzPmIPgH6RcYOSen0RtR0uJ4MeD3bn/5//9zRQrvsOHqKC9/dI9Gnl7U7RIhHs0afDNMxFcn5nBcNbWOMsGeXR6MF6w0vjvd/tBkeVVfVhdTR5JX6FD7fMie0k3Tp3DcF4/l6bSS4OClj5sYnIqDMJX0lQcoRDGcb6AVsEnTFhLPoCMGwinE5t3nhMLgOVhhdfB11apqbMIBjRwv4ElUNN1u3pEUFiCd2Uj5jCkGvV0GNpBRVaMLj6v9hTYJNxgdIO88i7oGueymc01T+Kqt9F4nm8bx3NVl7V9TdIUDJx0LXs2iA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(376014)(36860700016)(82310400026)(1800799024)(10067099003)(261028144727099003)(261026140227099003)(261102123227099003)(56012099006)(11063799006)(261021121427099003)(261009223027099003)(261022075727099003)(261022105027099003)(22082099003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	548xv4p8eloFCl2aMMxbWlPDFSCYHdwF260/6tykl32OYqiiQVNYPi3HkuANm7wGHIctwbPrYpIaFjyGKZpJTmSU0j4d7Fm6zw+TX5Hys9Y8DtWBD0jqBiM92iLygjRtCGRg5UxvQrSdH2Ka3Gj5j4zXuo3WpdI+DsUSMqBO7dZDxCEhsZ4Z8Ugca91nEawk+pSxSQaLC7JCHxYU9YmVaqPNC9GymchTDG0ucMvGrWw/Mud69ZoNgq2aQ3LJb1dNIXdgyjHLGcM6D+X0NN84pLdxA58V+8qKODaXWCRhwPn7tuvtwhYZwpwMw/mp8blz5/54o7nvKkjwf7oMa9d4jplvEIuSWLStTV1Tu1AQmrsuth6uoOPcJUle79KpFFD1cQA1LvWyRJGHx1WCPxKUet3MttXjpbw3crcMQoNAxKacswkivNW7APeMHb37s0Rh
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:11:50.2163
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e5ab430-423c-4952-ac9e-08df50544caf
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN5PEPF0004698D.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7857

From: Manish Honap <mhonap@nvidia.com>

vfio_find_cap_start() walks through pci_config_map while the bytes hold
same capability ID. When two DVSEC's are back-to-back, we cannot
correctly tell what is the start of second capability. Due to this
the offset into the second capability resolves to the start of first
capability.

For above case, walk the extended vconfig capability chain for
determining the correct start of the abutting capabilities.

Standard capabilities keep the walk back through the map.

Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/vfio/pci/vfio_pci_config.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/vfio/pci/vfio_pci_config.c b/drivers/vfio/pci/vfio_pci_config.c
index 9914f3ac69ae..dd0b899fbdfd 100644
--- a/drivers/vfio/pci/vfio_pci_config.c
+++ b/drivers/vfio/pci/vfio_pci_config.c
@@ -1129,6 +1129,23 @@ int __init vfio_pci_init_perm_bits(void)
 	return ret;
 }
 
+static int vfio_find_ecap_start(struct vfio_pci_core_device *vdev, int pos)
+{
+	struct pci_dev *pdev = vdev->pdev;
+	int loops = (pdev->cfg_size - PCI_CFG_SPACE_SIZE) / PCI_CAP_SIZEOF;
+	int epos = PCI_CFG_SPACE_SIZE, start = PCI_CFG_SPACE_SIZE;
+
+	while (loops-- && epos >= PCI_CFG_SPACE_SIZE) {
+		u32 header = le32_to_cpu(*(__le32 *)&vdev->vconfig[epos]);
+
+		if (epos <= pos && epos > start)
+			start = epos;
+		epos = PCI_EXT_CAP_NEXT(header);
+	}
+
+	return start;
+}
+
 static int vfio_find_cap_start(struct vfio_pci_core_device *vdev, int pos)
 {
 	u8 cap;
@@ -1139,6 +1156,10 @@ static int vfio_find_cap_start(struct vfio_pci_core_device *vdev, int pos)
 	if (cap == PCI_CAP_ID_BASIC)
 		return 0;
 
+	/* Abutting DVSECs share one map ID */
+	if (pos >= PCI_CFG_SPACE_SIZE)
+		return vfio_find_ecap_start(vdev, pos);
+
 	/* XXX Can we have to abutting capabilities of the same type? */
 	while (pos - 1 >= base && vdev->pci_config_map[pos - 1] == cap)
 		pos--;
-- 
2.53.0

