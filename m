Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796560639;
	b=Ilmr1SrRAkgLbIbFyT+P6oJsdpRjVlhRvTD34KoLuXuVlDnC5fO4Vzl3eq4+4BBhYOOl
	 Q3/NuCL7XJmSf1lCLE78TTKSt3yuX0Vj1auaUG/L1VVUCDqGkN9PlovdkKJMBzxsiig9R
	 tEVktjyvuNJzjSWrClC+VS9dWZghWuGH6REjuT29u1eG1otEh1sXvEJwinL1vR0GmBmSb
	 TrNNMjlBQcM5vvb0rQ4N/NX7iCP53fH6Hm4sQZvoyNsVfDlbw5opB8jyUA9k3y8+RhgFN
	 bjL+r6TXwQESM1M3UK608O6pBBxUmVJ9KCfDfDJyAjibCs49RgmLl2yiTRApGbGEAIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796560639;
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
	bh=ps4J9B/Ju2EB7s+JfZbt/Z+uRm03wZMvVX0IeUTo+Qs=;
	b=d6QAtIfw84gqMEG0Ghs7HVYOUlIrYDTG0Xq0a4mWA8jPS7RMPP4Hfc2x46fWSCyrZgB5
	 pvvzqmVb+mTAIDjstIpXaP+7FB8vvqrzVQ8Mv8ZONQux+W+z9rLV0IyckiX3PAugjdEyC
	 NYutirkXvMuu/YxnFm9GQq6mHntmCCc5eCc4HS/Q9tPTok8MTp8YRkfK9R4x1WSsF1cfC
	 Bj0Xv4uVyl0JQC3wUaLe9IxJAVYg6RyCQZqoHnVs2N5zBVyRH/8VRDI9mhkGedDeDHmT/
	 ltIOqOhBu0raVe4FDdnCmgrjocZtVkTMv8l5hzbxGc+OASA4gK3XKyM2aDJyvn4Sm3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bxkWb0Ib;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.54
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013054.outbound.protection.outlook.com [40.93.201.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07E0C606A321;
	Sun,  6 Dec 2026 12:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07E0C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bxkWb0Ib
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qXiH24ss/YgA8kqQGomwGP1FYnd+5nvM8JuvL7Jp8vwUrxbVpEsUzUHmI6+Nugc97ctz5ewMksNR6UGxXqmrW9/bxhhXKoxomzY1qQrWFED0hUPYawATXD5+UDf/Z8kGiMeTePGHcRwUqvyrs9rXzX708h+b7Sm6UQT1qNK66RTKDujLs49i+9FStx6tfRJE1PgZ9nV4ryGCRoxo5jO2rpVFh2m/dqXsZNRCPaes0dkYZUN/zaQExfVyQ/1y2A3clDzy7g3y8Eb1SKEme6ZTHUDIOG4T6F//KXTBOfRt4xugYt6wZyzUZzpQTPvgrTo4mXZ2YtFmp9ST6QngpDVU7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ps4J9B/Ju2EB7s+JfZbt/Z+uRm03wZMvVX0IeUTo+Qs=;
 b=rjLw25sqC12ujMiAhg6Kde5KsG03g3pN9gCtqlBmfN2b4mPM1mgqhIumSEAF9jiFzbaaa3vOwRquOY6tiylaEII6f5Y1A/9NJuPSRoIutR3rovuNiuSiQEASPr53AqTlm5YZKpm+4xzwTSjTZe1aVz1NrgmxWTM/oIo7WWza3aVZzqyYDoJ9+QyqY+MOm2nHdHuWMjzprpV6KKxQkybfEeE9utG0+yyEpo1mk3tc14giFU+rgVA5nGuC09+hSsL0YOgXOosKFuNXK+SbjdwqdBkyWtBB67z93pwuvFeRn/x48BYJSCPg0o+OmCMYfB0FKl2dKeQi3w98ht4yMLyxeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=shazbot.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ps4J9B/Ju2EB7s+JfZbt/Z+uRm03wZMvVX0IeUTo+Qs=;
 b=bxkWb0Ib67Hmq9sYep2fTSa0VQ+lzKNEwaSQmK1WkosC5TqhWVD4v828ivP6CNn44Xn+Yl3U63pFomGg3m0E8j0MXPI9Fio7iVGDTeOtBf5+kD2p/C25mGZMWPY83dtqKuDNXZixi+s5qelh6SDWMi30KC27PcnS/5c595VtXstXS1a7f9zbRauH9t2S4zrB0TdMoocP6lO02ISpCa1Lbor0H/FMcAHxLZfoNQxzYmwC1ywnIPKVFviVMwJlkK6NsGIemcMpo/sXBVGW5TB7Vt1wjR9KZ3jzn54uWBqZ2+K4VwGMfkp5nMb8Y7G9PQmCZSdP6G+wr7bmmEoAMX0B8w==
Received: from MW4PR03CA0291.namprd03.prod.outlook.com (2603:10b6:303:b5::26)
 by DS8PR12MB333896.namprd12.prod.outlook.com (2603:10b6:8:447::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sun, 6 Dec
 2026 12:37:15 +0000
Received: from MW3PEPF00001656.namprd21.prod.outlook.com
 (2603:10b6:303:b5:cafe::8e) by MW4PR03CA0291.outlook.office365.com
 (2603:10b6:303:b5::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Sun, 6
 Dec 2026 12:37:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 MW3PEPF00001656.mail.protection.outlook.com (10.167.249.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Sun, 6 Dec 2026 12:37:15 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 04:37:00 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 04:36:57 -0800
From: <mhonap@nvidia.com>
To: <alex@shazbot.org>, <ankita@nvidia.com>, <satyanarayana.k.v.p@intel.com>
CC: <kjaju@nvidia.com>, <mhonap@nvidia.com>, <kvm@vger.kernel.org>,
	<linux-cxl@vger.kernel.org>
Subject: [PATCH v2 1/2] vfio/pci: Find the start of abutting capabilities with the same ID
Date: Sun, 6 Dec 2026 18:06:36 +0530
Message-ID: <20261206123637.1726947-2-mhonap@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: MW3PEPF00001656:EE_|DS8PR12MB333896:EE_
X-MS-Office365-Filtering-Correlation-Id: 936bacb4-0fec-426f-95e8-08df5395a8a8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|5023799004|6133799003|261009223027099003|261021121427099003|261021123027099003|22082099003|18002099003|56012099006|261022105027099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	+DrJnuNcHToSiiGIwSJYWnYkh/ih9pn4d5E0Mk89or42UdQRJvKPvLrPqB/nasGT0siNtFccdCUBxIa89fZBxHgYGm1j5PR3DRuf6h/a67PDjS+SMXOSRcDi4SmqIMbHqfH9FeGwZ6Cv7U4etWUgtF6pWmBhvZbdi+Ws60Vo2dPCd1X2edpj94l5IQ55VNnA4n+uCLk6gbLkfMJLWpmNp9OS1AmGVLXooDl5aGlvNjQYIazIZzVsd1+0Ae42QjO8UWzrSRqPUXiALvQf5ah1Sd9L4I51YibthE87ZlhLXPPjOarkWLmRKUfVFf8vwAfJwQPdmLVwZQPYgOgUg8cgbrwwnSYzIyayUlOW1KpPax6TMiioyjui5dmodTA1szj+xMi90Beh2sgIcqJHTk83Nt6V+OAp6gJkB5s3++z3oRKIUYGaiHHKdvPrZtPTwXITXFgTNMXyMcPj95IYPJcEJHLb0JFmddCH60jTuhh+yBve7qCsd1V/3JxhtQbZae02FjQHG9A8RgXCpdADbi+mgM/L/fQZXNngALg652la823enIhN3piREMRZSszgDC6KdoZG3OCruScRiB2VEOsXKufQqnFX+FbnHWWr7cs9XsCdJVR053pbYtSC3LaQ12UEdlkgkizhl1VjIGcrqNQFJly4pKdLOdcSuOw1v0z5zJHJQqrpg2xqQ+pxvg/VQQy6twOcQLhMWhLOgYCXUy8ngQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(5023799004)(6133799003)(261009223027099003)(261021121427099003)(261021123027099003)(22082099003)(18002099003)(56012099006)(261022105027099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	BptIyWXD3JA1opFvxwcilsN1UCkVg1HcFLdjh57GNCO1LOQ/qjrPRoUt3e9XQztWLPphcAiA0ff1fo2S6YV0qUScfETDWqReQjgNszVy+SbVSANToXa+C4G3XhzjsUhusISgzCMzLlabk9ASrZqNJ6gBJ9kUG6KR1idQvcye26Shm+eC+APxt/FFFkymGg5Z5+BZtX1MCRfJPQxV3wRlLjczJdXshgg3D6pZyB+PzjU4Wmg5KrAgr6N3a/ohet4N8Wh6bIyH0UU+aX2bvM1peIby+9PYojaRm5Cly2AjxURRAsEDl6gf7CwfVVfdZdkINcEW4LWyNlgYZX6t5Jb+7Uplq0+QjsoPRhrqZM7QgjWetnlbWgX9bFTX1xI4u5tlXopM+2Be01P7kkrHr/cg/DNoctmr9e8JeorIRaLaaA5gJ/EBTmBmAd4tgnWDmrQx
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 12:37:15.3727
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 936bacb4-0fec-426f-95e8-08df5395a8a8
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW3PEPF00001656.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS8PR12MB333896

From: Manish Honap <mhonap@nvidia.com>

vfio_find_cap_start() walks back through pci_config_map while the bytes
hold the same capability ID. For two capabilities with the same ID back
to back, such as two DVSECs or two Vendor-Specific capabilities
(PCI_CAP_ID_VNDR), it returns the start of the first one for an offset
in the second. The header of the second one is then at a non-zero
offset, and vfio_direct_config_read() returns its ID and Next pointer
from the device instead of vconfig. The user leaves the virtualized
capability chain there and follows the physical one, which includes the
capabilities vfio hides.

Take the start from the capability chains in vconfig, which skip hidden
capabilities as pci_config_map does. Map at least a full header for a
capability that reports a shorter length, so that the chain in vconfig
is complete.

Fixes: 89e1f7d4c66d ("vfio: Add PCI device driver")
Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/vfio/pci/vfio_pci_config.c | 48 +++++++++++++++++++++++-------
 1 file changed, 37 insertions(+), 11 deletions(-)

diff --git a/drivers/vfio/pci/vfio_pci_config.c b/drivers/vfio/pci/vfio_pci_config.c
index 9914f3ac69ae..7eb174b6d5fc 100644
--- a/drivers/vfio/pci/vfio_pci_config.c
+++ b/drivers/vfio/pci/vfio_pci_config.c
@@ -1129,21 +1129,42 @@ int __init vfio_pci_init_perm_bits(void)
 	return ret;
 }
 
+/* Abutting capabilities with the same ID cannot be told apart in the map */
 static int vfio_find_cap_start(struct vfio_pci_core_device *vdev, int pos)
 {
-	u8 cap;
-	int base = (pos >= PCI_CFG_SPACE_SIZE) ? PCI_CFG_SPACE_SIZE :
-						 PCI_STD_HEADER_SIZEOF;
-	cap = vdev->pci_config_map[pos];
+	int loops = (PCI_CFG_SPACE_SIZE - PCI_STD_HEADER_SIZEOF) / PCI_CAP_SIZEOF;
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
+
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
 
-	/* XXX Can we have to abutting capabilities of the same type? */
-	while (pos - 1 >= base && vdev->pci_config_map[pos - 1] == cap)
-		pos--;
+		if (epos <= pos && epos > start && map[epos] == map[pos])
+			start = epos;
+		epos = PCI_EXT_CAP_NEXT(header);
+	}
 
-	return pos;
+	return start;
 }
 
 static int vfio_msi_config_read(struct vfio_pci_core_device *vdev, int pos,
@@ -1594,6 +1615,9 @@ static int vfio_cap_init(struct vfio_pci_core_device *vdev)
 			continue;
 		}
 
+		/* vfio_find_cap_start() reads the header from vconfig */
+		len = max(len, PCI_CAP_SIZEOF);
+
 		/* Sanity check, do we overlap other capabilities? */
 		for (i = 0; i < len; i++) {
 			if (likely(map[pos + i] == PCI_CAP_ID_INVALID))
@@ -1683,6 +1707,8 @@ static int vfio_ecap_init(struct vfio_pci_core_device *vdev)
 			hidden = true;
 		}
 
+		len = max(len, PCI_CAP_SIZEOF);
+
 		for (i = 0; i < len; i++) {
 			if (likely(map[epos + i] == PCI_CAP_ID_INVALID))
 				continue;
@@ -1931,7 +1957,7 @@ ssize_t vfio_pci_config_rw_single(struct vfio_pci_core_device *vdev,
 			else
 				perm = &ecap_perms[cap_id];
 
-			cap_start = vfio_find_cap_start(vdev, *ppos);
+			cap_start = vfio_find_ecap_start(vdev, *ppos);
 		} else {
 			WARN_ON(cap_id > PCI_CAP_ID_MAX);
 
-- 
2.53.0

