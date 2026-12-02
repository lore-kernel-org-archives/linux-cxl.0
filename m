Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796202712;
	b=kXcBzon/KV5UFJTNRUNiVeNcS8TmG4ncqjWf69I4lMoKfqwUdInPGNemFElnK/Ilptwq
	 HTQC/T1uHg72pwSOUyGs6pOjFWSHHy4uAJeETGxIxCsbiVqciVW/zU2ZY/jh2PWZvdSDL
	 ZpwD4ym2w3zcinJ6qHK0Dw4vLdJiiRvY87/IDzYZfzPdx8HwLNe9ZXQeMRedk/LvZyKKp
	 x9Nc/m22BNeZN/RPJ0qBWFCLeJM5gp3uroeyuGX/Hyz7W3eNN0NpssVwHM6BKK242mZ6P
	 kmR0RO+y62qucL0gL+QbzWSdkzD2mB76EKKKLqG3ltc6N3nbGGJkCEmRArTj7iHWong==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202712;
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
	bh=wlwxn3m9KjRwd7AL/R/CO38YsZs68c35v0aLf9R2xP0=;
	b=IUoNQXdJiBhl1Fuxb919W6DCI7b1qQgnLD5nt3jwHLot7WtLi4Ie7Go2W01Z+bTSK8qp
	 hlg4mF0PnhulZWWDcXwyy4GUtcviGBCVT8xt3TL8r9Vc4YLZOzfgcblaxzUznLUsViLUZ
	 6lcu/v8a+5dNiy0saMfOKglk89n6/kDGl00yBU5IvI90x+Wuu41SEn87WZUUjlmPFX7p6
	 DPEHh5qrSUAGlsdOr8nHB47lgaLDQkJX1ABsREKxxgr4z7i7fyfGqWoahCnCzNORBHXWY
	 EWr89/liZDawz1+2xZdIIgGHWRgxgqgtz59vRtKiLzqRGIW0fiDAtzh1+Upi3EC3NWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="akAiGir/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.14
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010014.outbound.protection.outlook.com [52.101.56.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52E17606A333;
	Wed,  2 Dec 2026 09:11:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52E17606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=akAiGir/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K4C3GeY2oWGyeynloLhQ8iVT3qLOevjXr0LgJgGwqj2D5ltL+TqYF6ayvc5yypNWwy2O8QPrW/yrKiHNn1ijK2hCgPPyajCfOCpm+B6B8QeIjAR8zxZodJtLoVnQxJXZC23k8dm4qHcjTBbBhbY1A1sKqQNzuzlpaWjLbOVU0bhOU53oP0Dw7ItUGDd6JYrwINj99lBMowQvMgqQAAH3UBcIzRHK9xBOOpBU172Y8ezxXBrMZXCZcMKaH07mL4H9Oa9fI54MWghoSwDML2MM1zR1NLfYNNraGf4zKiHsqJPa5uEh5gpXse0ifG12Fvf3BVaM0DOpMnJFwUAlPeNZQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wlwxn3m9KjRwd7AL/R/CO38YsZs68c35v0aLf9R2xP0=;
 b=pTxX3NfgGAIHdVMgxIW44M5656mKMT1UtxQd5sVj97URmQnMdVXjiVgbkcm+ZJLM4Pz4a3cRlZrZ2KyMf4FOgglDRS6cwwoIQq43j9QOlF3LG8iZCdio0HS5HFtRIsRGNBhCQ8BF8sPJvAH+jpq0cyWKurzIYK4amOvh2zAW9x5RwtpvS39hbp9oWDEJQD8BJeXj5grLcxFosB5mhYuY7gqsfNiRTFAsnrb04XBpYQ++tZHI0bgfJOUsMhEn0EXCgMDyYMrtUtFPhZEcAaF9hUtY4770pnvaKTJ5IBMyvPzRqwA/CQxQJpPTkGSPcPQ5He+35QPkzOLAnhVpdXQDHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=shazbot.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wlwxn3m9KjRwd7AL/R/CO38YsZs68c35v0aLf9R2xP0=;
 b=akAiGir/7Ggsph7vip7vGRTABs1r0Ct/resPcCvN/8dosgfPlvBPGg/JUhPJkeH/OTJkIyb5gGUID+kMbjLzdMW6G/5NMnJEQcFcGv0d0fku573da7/nz9FgTGv9Omu+nSDj5j+bGYPx5t8fUMybKXPQfyUTDwiJo3LjqLgUiOSszaGzCda0wD4G5X2vxWpsDAXV3G0rf0TGX90s8eL6m164q0OEFjEAdTyvq6dwnC3N1CxZKKq9CXjAunS+E6H/1xgYXx3jgm0GbXoTbpdvIWYCNzcPBWG5oAa84jUZZK6hGMN36MPGgowcSL3sFOe3/XKZlaXVr1Ed4SYhJQ+shg==
Received: from CH0P223CA0025.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:116::23)
 by SA0PR12MB4493.namprd12.prod.outlook.com (2603:10b6:806:72::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:11:47 +0000
Received: from BN5PEPF00046987.namprd02.prod.outlook.com
 (2603:10b6:610:116:cafe::61) by CH0P223CA0025.outlook.office365.com
 (2603:10b6:610:116::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 09:11:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN5PEPF00046987.mail.protection.outlook.com (10.167.245.36) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 09:11:46 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 01:11:28 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 01:11:26 -0800
From: <mhonap@nvidia.com>
To: <alex@shazbot.org>, <ankita@nvidia.com>, <satyanarayana.k.v.p@intel.com>
CC: <kjaju@nvidia.com>, <mhonap@nvidia.com>, <kvm@vger.kernel.org>,
	<linux-cxl@vger.kernel.org>
Subject: [PATCH 0/2] vfio/pci: CXL DVSEC config space fixes
Date: Wed, 2 Dec 2026 14:41:03 +0530
Message-ID: <20261202091105.1674275-1-mhonap@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN5PEPF00046987:EE_|SA0PR12MB4493:EE_
X-MS-Office365-Filtering-Correlation-Id: 57fd4651-5148-40fa-10e4-08df50544a97
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|1800799024|376014|36860700016|11063799006|5023799004|18002099003|261009223027099003|13003099007|10067099003|56012099006|261021121427099003|261026121527099003|261028144727099003|261102123227099003|261026140227099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	Y0ovdgL+NNXRQThEGm/7Kcz7Duamx9eWrLthR5waa0/l28C7zw6GEmq6LhLcH5thr7Hb3UB7PAkGpvKpQic9Wk0eNDKxmwjcI/vZ5qkqccLBfSewyx1hjBfHM4SbVsdY7o22zFQlkS+FgXLS/tyvGvEgJ2qrwK3HGZT1vkkCKLRulqRot9XuHvwFlS6eTIhRYPt1aXlX79UA+pyEHV1X5C+lwl9f/QFC37jPRmaOeV159QKQFKfy8nn/N0O+ib/QS4dxOwu7tYXGCFrW+n6bvgqA/OwgkRqjY0kggAwYYztYTHaeW6k688AqtXVwUFc8x7LByVbtZ7xsV0gIcpcGCnYDybavpNSDGwmSp47EdpIeAXXDWB/hw+RR6QZVGQ09+6uFrrqxJsqei1SNc4KqMXut8nGRX4QznGY0A/zKaGAZ6zLUWAUYGOX/9o6MCM8jOE3nxmnKsHUkEEcDJ6BidWycByybRaUF9AH9I7FPdVcdE0/+lmZL1918LFCEJ1qeYL/4fpjUJS6/NJBvhYHRStNv54696DZDa65ovn5wyQBZUsN+Up4i8B72/IW0BC3r2F6eOolMDyoNMhvwOU/rc2Eruk0KmxLxW3v6Qvi0U4jsTdg8fB8s7h9lbMyEz0hm3DXlqeiOotWIOySQ/qz5Ci1WLAo6dadk8NDtx/VHV05lEXmJrLVByl0WV1YJjZmjaEV3Idaa33dOoQvStoODHw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(376014)(36860700016)(11063799006)(5023799004)(18002099003)(261009223027099003)(13003099007)(10067099003)(56012099006)(261021121427099003)(261026121527099003)(261028144727099003)(261102123227099003)(261026140227099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	FgLmmFJUoCdayUtinqeKWo34790jL5W5NSP8Wu0w90nRZYCc/n3IICMny4HPlVSxJygzRjm8qVK091FIewlZCV9uJnCpm06VemVpzPXWKxLelEva3/TaIS14N8ETLzrgYAjZET1CRv1ihac2fA7cypUhgz8hzlpxgDVpHPptWSpMMhnFKHWAdQCSCTa6sS6GKzpTUpPg1Fph7N8i95ie1LWgQZA/fm11/nD6C6fOTYNWQcawaLLkAbrSeqYGYCheQMFF6fIxpcShNm3dWP38EufQ7O7TyOIjae90Gp19Tl3C32JbJyctqKxyWsSoh90a6Pot1/O0Gya053+zTYh96NLkhf3gB+Dsf4UAdHxdfgz036Ee+jGYBEHOe9oxjSrJSTlk/2nsocKk4ZOockOvGUHodsNKuMkWidirGRD1qrKW8iKW72w1WYTGSEb//rBa
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:11:46.6986
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 57fd4651-5148-40fa-10e4-08df50544a97
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN5PEPF00046987.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB4493

From: Manish Honap <mhonap@nvidia.com>

Since commit 6467d0740a2b ("vfio/pci: Add DVSEC PCI Extended Config
Capability to user visible list."), vfio-pci shows every DVSEC to the
user and passes user writes to the device. The two patches posted in
this series fix two problems this can cause on CXL devices.

Patch 1 fixes how vfio-pci finds the start of an extended capability.
pci_config_map records the capability ID, and every DVSEC has ID 0x23,
so for a DVSEC that directly follows another DVSEC the start comes out
as the start of the first one. The user then reads the Next pointer
from the device and can reach a capability that vfio hid. Patch 1 takes
the start from the capability chain in vconfig.

Patch 2 makes the CXL Device DVSEC read-only on a function that is
CXL.cache and CXL.mem capable. Today the user can set Initiate CXL
Reset, which starts a reset the host does not know about, or set
CONFIG_LOCK, which stays set after the user closes the device. vfio-pci
gives such a user no device memory, so the user has nothing to enable
in the DVSEC. Patch 2 depends on patch 1 for a CXL DVSEC that follows
another DVSEC.

Both patches come from the review of 11/31 of the vfio-cxl v6 series
[1]. Alex asked for the read-only change as a separate patch with a
Fixes: tag [2].

Changes from vfio-cxl v6 11/31:
- Patch 1 is new. v6 worked around the wrong start inside the CXL DVSEC
  code only; patch 1 fixes vfio_find_cap_start() for every extended
  capability (Alex, 11/31).
- Patch 2 replaces the v6 guard map with read-only permissions for the
  whole DVSEC, and adds the Fixes: tag (Alex, 11/31).

[1] https://lore.kernel.org/all/20261016161839.2765592-1-mhonap@nvidia.com/
[2] https://lore.kernel.org/all/20261106151043.4f47679f@shazbot.org/

Testing:
 - Series applies cleanly to v7.4-rc4 (b6a9fa34ce41)
 - Tested with a passthrough guest on VR-NVL72 system with running
   CUDA/UVM workloads in guest.
 - Ran a host function profile of above run to confirm config space
   accesses through vfio_pci_config_rw_single()
 - No vfio selftests, kmemleak or sparse were run.

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f

Manish Honap (2):
  vfio/pci: Find the start of an abutting extended capability
  vfio/pci: Make the CXL DVSEC read-only

 drivers/vfio/pci/vfio_pci_config.c | 44 ++++++++++++++++++++++++++++++
 include/linux/vfio_pci_core.h      |  1 +
 2 files changed, 45 insertions(+)

-- 
2.53.0

