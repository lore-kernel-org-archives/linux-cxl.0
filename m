Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797391115;
	b=VN79ijY1kj3c743sseeLXR95bNYa/E7t1GhDnZhOtuWPkjzUwVIPXLLfh/U0JF4O9VVb
	 qyLwrXekX1/SuEt/1lvuCgOCVuMrPTdyVaTdAiHdgNMNg9vdBeMmhdthXrepRlgg6Y9Kw
	 9BW7yA76kTOy5OtBiJ9dYb6FJZh/GRnybZiRqI16DMpqzXk+seVf++srt7g3c18y0JokS
	 e2yBNdf6G4+KOamzcesGyAvilDjf2hbD247hCwl0HrfyQh1Hsbv66YgcDEC/AHyHuG4SP
	 d/xcL7HkOs3/OsRgG6jtEY+MhU7rxg7wYyJARywFc/QSFn451ALmAbjfqtgJ+OuaNag==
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
	bh=SPzmHSWiFKubrzlJEkEc8/xpD50wYvcyWKacL9kGjUg=;
	b=K8xcFTCjfxCqbvOK40R4qbOx7nYF7Rs5CrMU/CrLJIb4SysN8hfcIYxaNbdTlAK5crQ6
	 +S8uDHB0RCG9x4rh4Grlcp5DsjLh3qA3ZG2sMbqTUu2NwpEHKXb/zXJyXvKjEf5kHKEnc
	 nYP0hGID7Lhn/JrH3UVyGF91Q1p1N+AbQj6FeCJq8Ijj37AeY8xUprNDD2hBY2heOJHuz
	 fQlb7byw9uMsO1/79DGk97JxHprHndVcJUFOfqR4tp1jeULfL06BWvn0DDx1VXZV8E0SU
	 2nDrdU4bAm4Rwqv+VCarKIhhRqWxJHYcH3D1xA2tbXOiDHuRhp2jOHOb0hok5Z0qW8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JZyyOvBM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.2
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012002.outbound.protection.outlook.com [52.101.53.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 221AB606A31F;
	Wed, 16 Dec 2026 03:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 221AB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JZyyOvBM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=drIdOBkP9Jw0aUqU1r7p+aTgjiXfjMPm2nY01woNsdGmG/NQ+UcXuitTh7TEzh7MZ45JTs61aQL3F8FnpbPK48XyqzEnW+u6wMgDm2fzDQvTrgc9VuJoohilJbouRgx5+VMy+Tsy+2jS68vvEpEQLEH3tQN5MoeE47CeY+PcwTzG99BCkWkJoFrA5JxEXjUwWZf+mIlr8Y3cxUtzYzjhw+sbBpV3hQGCA1rOK1/+nl6pevaUkGGf7c/amLtwS80+YVFzBHZiiVekKkCkputCDqK/HuEd5QF1a2SEe0tWrGULPUxna3Yug9wrGJA14aDL5tDfoVdrXIHgdrPL2t7IMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SPzmHSWiFKubrzlJEkEc8/xpD50wYvcyWKacL9kGjUg=;
 b=y+PCOL4kyYB/ilULJoXleJjTzMFu+nsEjTc4KfTsUmVFTeFA2bryJQpaoOJlJmtPgRfxzjBXQJBMCpDXl/fTRTcO9ELwXeAf0RtBhd2tjXTyHeMf1P58Kue0e4kCwIFgCc9LscVb22mclDrpAN3Y+wImqLS9njWZCAHLslW0wYGecHShmY9olJT74B9Veg2m8p3Qx5kyua3ZHbmU0bK/LPjpyIuXd9gQ8V3Dizb/rp7Lvu4K7uvnDZkpTGnR351bvo23D0hgIQ+X15cTqAK6Rlr/R+pfC6zwTerdEkqq77XO+BC2lyHQ0yHGNwCFZ8OXqKGONKVJC9XkGASwUHuw6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=shazbot.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SPzmHSWiFKubrzlJEkEc8/xpD50wYvcyWKacL9kGjUg=;
 b=JZyyOvBMFn/xxaJAJ0OJfrmsMe9MIpT8D+N6AInIohtgu5dIVm3qMcBeZ6dzkLF84kO8ozEWSLiBuZBZWmA8uFbvGcyXwx3y1OU4LhwHpVS0m5tYfjT58nMRyaq60taWPjynySYRLsgXu8rKPNTPH9hks6bg981mvJMDuVrlEgsPlHONO+HtBEHm5+rL6J6Evdb+xUBgk7eW0HvuwySgrEZFY1HiiAFSX28KYNKPk36A7l1s0GU6ziO0SAhIt072CQkKEPiXsLaKxolS+B4rv5jtXDzdwmbzpfiSoJ2OW63kaoi5GkZFMYnIipmCGDk3f+U6npcRvoon50y6yfR8yg==
Received: from SJ0PR05CA0175.namprd05.prod.outlook.com (2603:10b6:a03:339::30)
 by IA1PR12MB6329.namprd12.prod.outlook.com (2603:10b6:208:3e5::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 03:18:26 +0000
Received: from BY1PEPF0001AE18.namprd04.prod.outlook.com
 (2603:10b6:a03:339:cafe::83) by SJ0PR05CA0175.outlook.office365.com
 (2603:10b6:a03:339::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.6 via Frontend Transport; Wed, 16
 Dec 2026 03:18:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BY1PEPF0001AE18.mail.protection.outlook.com (10.167.242.100) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 03:18:26 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 19:18:05 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 19:18:02 -0800
From: <mhonap@nvidia.com>
To: <alex@shazbot.org>, <ankita@nvidia.com>, <icheng@nvidia.com>,
	<satyanarayana.k.v.p@intel.com>
CC: <kjaju@nvidia.com>, <mhonap@nvidia.com>, <kvm@vger.kernel.org>,
	<linux-cxl@vger.kernel.org>
Subject: [PATCH v4 1/4] vfio/pci: Fix capabilities extending past config space
Date: Wed, 16 Dec 2026 08:47:35 +0530
Message-ID: <20261216031739.2510285-2-mhonap@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE18:EE_|IA1PR12MB6329:EE_
X-MS-Office365-Filtering-Correlation-Id: 58fcf6e8-a547-4c32-b366-08df5b233fcb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|36860700016|82310400026|22082099003|18002099003|261026140227099003|261026121527099003|10067099003|261028144727099003|261009223027099003|261102123227099003|261022105027099003|261021121427099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	UYcw+dSna8K4sEwny0XtUhBjLlgPk+ZG1xd4jMa3utkkjj7wdNSyAqox0/4/nahEVoqbwT413x+6lzpXhjwqIjQ7PjtxWvK4GpSoqUjLCHhQBR8knnMLqVKEQx9f0j72vSGh+J8uEghBokKRINse1aMs6MaAcVHaJdNSYsOeQdqHIJvZLbcDfVBbX14e8mI2W+JDHXcyuXjhi0PzB5k1ByxyuQh1UaaOI7ab/r033E4v/LO3e2ML033FTRPPRJiDledJwbpgh19kT1eKOFy2gbJoE7cEUdnoSd9if2yXX+Deug4mA7hy0KXjy4lyyUn+naE2rAx9lx+XO+EDR4Z6ZGYvHZQrrMU6FtRNU5VfXvUzbhtUFeGyZ4ILTuOEsd2JnKp24cHHtfMiP77mf8MVEy1KQ4qSyMzPjvOEuZztpoqwCX9hTnTiwSM8IQpdOpaJT4Eo2rp9kZVQdrSQZyHkg+TzGevU+/BFS9mm20rYYi0VEpAWqS/0T7In1wwkZn8l2ZG3X1nZoM2OuPvxPuWFXuHe15c++kB2mGESK1vxbYFaiJp03KWrER3RK7QOXenFmW6Wy/AEV1Hel7G+SwJE5Fz2Vu4XbeJAOqVVMA9JCOZLb8uI1nGwz1I/Fc19Jj6hASjJK0xP5HKVE3/POQ8m2ShIYV961szGIBkTqltsoyTrNyGH8uQn3Ws3t5VThTPM+jONj5x8AgITQDNjzTno8w==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(36860700016)(82310400026)(22082099003)(18002099003)(261026140227099003)(261026121527099003)(10067099003)(261028144727099003)(261009223027099003)(261102123227099003)(261022105027099003)(261021121427099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	igwPJGmSJ1NU1TMch3HS+WHdbkd1J78/80pBQ6tS66V1r5I22+xEh8bvR8zxUwhMayeWnUuKZUIAlhSQC7G//VgTmPV7Z8G9iYPhN/bJ/41zNBUVXcy9+A0HCHAthkekn9iOnGXJTwq50/i8Bn4IrayUssbPfnnbOyAUnRxUbabMoIqo4fI/bY//LY9JG0tIMAI06/Hjtf5R1+wPCVvVyLwudDtLJacRktzLwwFeqEAGhdH7dmAhJCrwMQULJfgiJlfNRajMBgLDk5QfCDrtsQMJVGMXbpkG8qm4yeTJNzlp3/xb6WhLu19DPgL7UegQSawdkPEA5M91hmcS2Eta4gcqzc33g6QS53aoYPdiOPwSRUaP/mOFPQceA8pB/pPHLFRVtvo1QR93LtJahKbqGnAK1JTTOCmIcGy6U2JYJBcHuhFbLwUvu/52aCqkIWlf
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 03:18:26.1822
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 58fcf6e8-a547-4c32-b366-08df5b233fcb
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0001AE18.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6329

From: Manish Honap <mhonap@nvidia.com>

vfio_cap_init() and vfio_ecap_init() take the length of a capability
from pci_cap_length/pci_ext_cap_length or from the device. They do not
check it against the size of config space. pci_config_map and vconfig
are pdev->cfg_size bytes long. For a capability that runs past the
end, the memset() of the map and vfio_fill_vconfig_bytes() write past
the end of both. quirk_citrine() and quirk_nfp6000() set cfg_size below
the offsets that capability pointers can reach.

Truncate the length at the end of config space. For the standard list
the end is at most PCI_CFG_SPACE_SIZE. A capability that starts at or
past the end gets length 0, and vfio hides it like any other
capability without a length.

Fixes: 89e1f7d4c66d ("vfio: Add PCI device driver")
Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/vfio/pci/vfio_pci_config.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/vfio/pci/vfio_pci_config.c b/drivers/vfio/pci/vfio_pci_config.c
index 9914f3ac69ae..34d8d617e0cc 100644
--- a/drivers/vfio/pci/vfio_pci_config.c
+++ b/drivers/vfio/pci/vfio_pci_config.c
@@ -1538,6 +1538,7 @@ static int vfio_cap_init(struct vfio_pci_core_device *vdev)
 {
 	struct pci_dev *pdev = vdev->pdev;
 	u8 *map = vdev->pci_config_map;
+	int end = min_t(int, pdev->cfg_size, PCI_CFG_SPACE_SIZE);
 	u16 status;
 	u8 pos, *prev, cap;
 	int loops, ret, caps = 0;
@@ -1586,6 +1587,9 @@ static int vfio_cap_init(struct vfio_pci_core_device *vdev)
 			}
 		}
 
+		if (pos + len > end)
+			len = max(end - pos, 0);
+
 		if (!len) {
 			pci_dbg(pdev, "%s: hiding cap %#x@%#x\n", __func__,
 				cap, pos);
@@ -1663,6 +1667,9 @@ static int vfio_ecap_init(struct vfio_pci_core_device *vdev)
 			}
 		}
 
+		if (epos + len > pdev->cfg_size)
+			len = max(pdev->cfg_size - epos, 0);
+
 		if (!len) {
 			pci_dbg(pdev, "%s: hiding ecap %#x@%#x\n",
 				__func__, ecap, epos);
-- 
2.53.0

