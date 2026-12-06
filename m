Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796560635;
	b=d4fxT1yrRBvtivzimkZWzLaeYzNidr1k5CQbmuYqRNJWYB/xUKex2kYUlBTAy3J1vDbK
	 5R+THC1rI8yGyv3eSsPq/+FtZZjjsLg6KK+oyXDBMObMJtC8glyE8I8gJ+TtHNwLRSHVZ
	 e4IW5sQ3oo6eyGcqvGj0q3RFSIY/pw/u/y2nQCNl3gV/6Kqx915HhjMyWM2i1AhQabXjV
	 Fc7bn0xbiacnNrHLO3Iqt3aGvOsOVWjcydYyxKA4XhH2UXSCdFcG5Yu/SrS4l3oaI4U/E
	 /99nyOrAux45z0WEoWWtXQ2xRP02A4SwouBOMO72unT7M9KkkRNndgrMeYrCP+ibwwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796560635;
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
	bh=8rENrhmYh+N7XHEQGXFwlRHAc1DlKIj1Wmi0d2YT92Q=;
	b=31e5PmSmXlslY81L3YqSwT3Mmd45dLQUSuuMZdbh5eUIhGAtcEOWIXlEc8m+5E71p3Km
	 xKSYjCYkU1A05TgMWc79QJWHcb89F++1MRcrC8nCxul86LILwLM3DkB6PBmDiFknG8Gco
	 AVsfF1qNgdqvRxOyIJGJ35fV2MMVlet71aqcjXMZEJ4QDGuV6jQyPox5NxNbxZD3hVOge
	 ZsDCbexgLSbFZrtDr1FcDhnKwO3TgtZp/9u96qlzCrGJ0JMenijz2GhGkv0pWuKJh+OmY
	 5OPA5/FsWSWh8URcxbTCrzxLmMfEZKmIS5gRtXat7gQ94qwcWcTgyFibkGZlUPQApRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Hio95cHf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.37
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013037.outbound.protection.outlook.com [40.93.196.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E765606A31F;
	Sun,  6 Dec 2026 12:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E765606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Hio95cHf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EITh8Ve3tk72Kp3gU3wJ4qrW50a3bBjuvU/TheEgI9BlfuOifVnsqLJGsMDFEjuiax0fyRN7KTrEmIdb5y+L9asIk/ZabHwRrhjWcTlmEByJ/G7iQ6sgO8tJcWOqRBLJ9TdXTBOKEEfL6UWzlC8RuFJ7jPA6fH7oZiUcp4BdEQ+M+j8QzQ1EibUQw6lKNFNc+i4QbFPts0glUlAzq8GOo2eNncRBsMMEN+/oSsoT0TrK0N3wiUIqB/bxeqR8RmX/CIESPhIWUF5GJQ/iq5bA5EwrIDUZV/ysjhtNtMoZRFzwoow4axlzHCMULO290jr+EwqnyMS7TIzjfsehnu+46g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8rENrhmYh+N7XHEQGXFwlRHAc1DlKIj1Wmi0d2YT92Q=;
 b=h9lE6dAq8/q8ORa517IheXcp2RDbk4ukScwtF7gJSmUd5lzJBtYyl+dG01FK/gbzY+GFFJEX4AV1vDdcKCehVaeK0eAfDN+QCo3ajpExsc89PpFEzRkae36E44sAdMUYvxWmLlHleM+yyS0D8ymtSHQZqYmQh+rlLMKLn5uLoI18ssGvFCUf5yo8/w5JrswaV5+OqmVZRJwx0xktaUlfF1s2BNbJGJARfluTfMtFBA44KD5MlPjzb+/rZ6H+x/j3pbQqgfmSi/uImIBitULRt/ScbykLhR+L6sZ6iAolzmzK2BhxwBLgp2SIUkCQE9id39p/F3zk9D+bMBOjSOyWbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=shazbot.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8rENrhmYh+N7XHEQGXFwlRHAc1DlKIj1Wmi0d2YT92Q=;
 b=Hio95cHf1n3ofQt42if0vp7NljMh9cbZFSTJlTOpQcEdkP7lCjj3F4YhAhLqdOWsXeZcNVKvjlj9Z994Q5awnsSg0keDvNJn2AsPaPJyiyR/1u5QJQE4MHdPwG7yu0Ken/w/YSFLRoU79NRYM3XvZJcupJn/7LlsBZPRsXq5OugRm/O39SmhAO4tKvH5ozKShEIw146z/fc1jzfNmyp98C/2A/44l8WS0n48So9jxneXvcmGmf0y2V7A5IhauZmcefo1duMQoAa716xtk7l/VmKgp6vO9I6lolcGH76cy8feW1R0uNFWA5d3ZW++XAtE812S4vi62jePEaq863QBIA==
Received: from MW4PR03CA0290.namprd03.prod.outlook.com (2603:10b6:303:b5::25)
 by SAVPR12MB999143.namprd12.prod.outlook.com (2603:10b6:806:4e5::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 12:37:11 +0000
Received: from MW3PEPF00001656.namprd21.prod.outlook.com
 (2603:10b6:303:b5:cafe::62) by MW4PR03CA0290.outlook.office365.com
 (2603:10b6:303:b5::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Sun, 6
 Dec 2026 12:37:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 MW3PEPF00001656.mail.protection.outlook.com (10.167.249.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Sun, 6 Dec 2026 12:37:10 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 04:36:57 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 04:36:54 -0800
From: <mhonap@nvidia.com>
To: <alex@shazbot.org>, <ankita@nvidia.com>, <satyanarayana.k.v.p@intel.com>
CC: <kjaju@nvidia.com>, <mhonap@nvidia.com>, <kvm@vger.kernel.org>,
	<linux-cxl@vger.kernel.org>
Subject: [PATCH v2 0/2] vfio/pci: CXL DVSEC config space fixes
Date: Sun, 6 Dec 2026 18:06:35 +0530
Message-ID: <20261206123637.1726947-1-mhonap@nvidia.com>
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
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001656:EE_|SAVPR12MB999143:EE_
X-MS-Office365-Filtering-Correlation-Id: 5b903818-950c-4b34-76f9-08df5395a5a6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|10067099003|56012099006|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|5023799004|11063799006|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info:
	YFQq0PSaS3MNTJXUFu6XZpLXqXOtRV7eoueNNyfbnMEd1TKBVN+kkaQmdztDaDcD2zjN2ohWafMx+RceRWfud6QCW47M8tCD/9EeYYXxfxlHYYikjOQXIPyB9694LRr9vNsa7zc43VvcBCIhcJ34ImOFn6mqMNJtSF36hGycT8jB96UskWZiegX8j2QLqlRIgf7b60eog2Bc8FPNTwdvdipmSVZvjhCakjYzi/rnBI2SOLnlIUgo4/uGTaoPEXmJqb0BT9idNXbr0ejJax3HuKEAFla/gXKWe5bz7/q9o/7ioRuTW63jVuaWYf9Rzn8FX7rNHIa+0rlx3oZewTmxqq6b9NFA+SsQd76mG2X/ahEbJqQv9+fBFxOW0SQ1OPpu4Ti4DD5GCQ1E0Jm2uEjq+5PZAKbK5tlmDkLIKUe0DqjU186DsCzXJXgMaKgBnsBXizkNH4L5fB7i4X8ixVg0U2L9MwETQIrG1I2BQcn3WkemKd1N+9UlsHQexVpnTb2vo/pE0fLT+HGz6w+OR58KQbD+R+lWXvllfR4Onj6sCcXCrHVQ78l4LhfeVIe54BFZ85Pjr/zsFRTIJW+8H5BbIuN/VhKxNE2ZxrrFVFHPQAV0FEQbgdkXvgqiawQUEvCvfq+bwDf7IymahRn8yx/EYLHue4SIzXp0yt7oAgzPLiofgVsxgHtXrj54eo7uXWL5DsnFSW1Vw0vIQFKV0Izm7g==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(10067099003)(56012099006)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(5023799004)(11063799006)(6133799003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	VfrBYaBBkTzFV7Oux30YESZQLCzpZnJEZKqSJ7sbAJKUOozHxedQO5DFOJho3vM5zJIDugqHwVJSwwuvip1EsUl54mYvw3MJkMjuMy5Wvh5ZETLn3pi/rPWNKUHyxbKDrg6EpY0fqsabkk+z/pMwO7iAO8jNYMn9oSmEHFQwF79Nzm4f/6XRnp1tfaJ2O4xYtN9Ksu1DqXYOWcRlstRXzKps0YNTfHQECG+PbejCgYoGyKGwhLARbCVu7n9O5WIsgmElkseiSWd0la1I9MUDCFeRmy6ICft8CGGKoYUq8lnVYdu+bOHmLCNlo9s7dDoPafcFN0zaUARUFYJrcCz7z6RQlx73Zn2TJeTq8hHFxbVeJK6zDQoQd4TeBtmK+nZy0McBqBPVDRMLclBQSpFqFN/LVIAv/P8HCQ9TrR/eyyXX5ah/yZdZilXcULw5jpX5
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 12:37:10.3321
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b903818-950c-4b34-76f9-08df5395a5a6
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW3PEPF00001656.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAVPR12MB999143

From: Manish Honap <mhonap@nvidia.com>

Since commit 6467d0740a2b ("vfio/pci: Add DVSEC PCI Extended Config
Capability to user visible list."), vfio-pci shows every DVSEC to the
user and passes writes to the device.

Two fixes:
Patch 1: for two capabilities with the same ID back to back, the user
reads the second header from the device and follows the physical
capability chain, including the capabilities vfio hides. Standard and
extended capabilities both have this.

Patch 2: every DVSEC with the CXL vendor ID becomes read-only. DVSECs
were hidden before 6467d0740a2b and writable since; this is a third
state for the CXL ones.

Changes since v1 [1]:
Patch 1:
- Extend the walk to standard capabilities too, the walk-back
  loop and its XXX comment removed, WARN_ON_ONCE() for IDs outside the
  chains.
- A capability shorter than 4 bytes gets its whole header mapped, since
  the walk reads Next from vconfig (Sashiko).
Patch 2:
- Restrict every CXL DVSEC. This is wider than my reply to v6 11/31 [2]
  promised. The writefn tests the vendor ID that vfio_ecap_init()
  already copied to vconfig, so there is no second lookup and no new
  field.
- A DVSEC that reports a length too short to hold its vendor ID is
  mapped up to the vendor ID, so the ID is in vconfig (sashiko)
  Such a length also covers an unknown extended ID ending in 0x23.

Testing:
 - Series applies cleanly to linux-stable v7.4-rc4 (b6a9fa34ce41)
 - Tested with a passthrough ubuntu guest on VR-NVL72 system with
   running CUDA/UVM workloads in guest.

[1] https://lore.kernel.org/all/20261202091105.1674275-1-mhonap@nvidia.com/
[2] https://lore.kernel.org/all/20261106151043.4f47679f@shazbot.org/

Manish Honap (2):
  vfio/pci: Find the start of abutting capabilities with the same ID
  vfio/pci: Make the CXL DVSECs read-only

 drivers/vfio/pci/vfio_pci_config.c | 72 +++++++++++++++++++++++++-----
 1 file changed, 60 insertions(+), 12 deletions(-)


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.53.0

