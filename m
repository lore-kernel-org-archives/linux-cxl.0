Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797166994;
	b=Jkyff3uphx+irpD/j+l4Rto3IndSbvYFOrY5vjRoWGy0B6XTxR/2T19NiblYhXJotj5t
	 vOQ0eC8yLwfWkaXospdgzY85QdMWeVn52XDDd2AR2eEomRuQU+HA8B5pGzWDyJTrfrrX6
	 AMyxkYFtgPTx5zLz9lVWnt8AVLcRWvKcCyRBrDzTyucwPytxcgboiJIV/rQEiWd75+8j8
	 iDHksv731VwV1pT6zEEn6DfcJMBDDYB0tYnzi8ldlG1cMHHCy8ESSkSL8vsOQt9gq2SSK
	 MojM0Fvah492CPMEKwKCaHMs42ZIxm6t/92dxman6Ys9nYtCNvupOlf0ZnDqO13adOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797166994;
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
	bh=jI4qdEOlHVt9pCKDJLCAlWYRyPelRr2Dl5fuHuVEW4A=;
	b=U3jsk2NILN5PAIteyoF8cXM4yLlKuTwSHjTRzgQO6JH0xKMooexhfsTKj7lxEDLc4P9a
	 AsRq1xctatNLjd+EKfCcb0DrZKdI+1Z8H49dMpv1JWmfACjp6nS/h5YhcAKJRIMQq6fmv
	 irIhfUNtrixUsFXWsMT1PCkRfvOCCQVQHMEAeYCC/OtWIxGnItE13d8moL8ohuNpWnzN2
	 SKGK6FUZqkF7eMp8+2d+TBtOmbGE9ONw9Ix0KcedB1SlWrACSwYkAgIDZSvTSTg1LJRRI
	 y4y08wnvUFlkMa7w1++fKpfnvzmWmjDjNKwEcNs+37HYQ+QQapYLNkUOIaffo87vTHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="TIhT/8uh";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.49
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013049.outbound.protection.outlook.com [40.107.201.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DD1B606A31D;
	Sun, 13 Dec 2026 13:03:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DD1B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=TIhT/8uh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rc++mhMGqid8WzhTJlHf8leVn88PAPJ+tfkj1lKwKjNLXhsvTIgpA9tTHpjmPncU6CkYwWePFsYYbNRTt5sQ4K93E6TC8YIrhJh0/8klke/+ZhILaxLXtqY25YnOq0nSMAT9MfKeTRjtGvuoGvL77zVjB+kO4qLBr+ACkIi3MzTfX0txowou/yCoybxqqe1HBANE8/2WUUvXQid0JDZa90o3O+ttbI/bmgZxrR/T+CTnnlnfutrnHbTC8ZVUsak+yMD/llbwTibdpFSamUOeaxdot4q95g8szN1+C89rcYJnBnZw/WWymKN5DP+su4KDjZp7OqoqNQhzPhF1sRNCMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jI4qdEOlHVt9pCKDJLCAlWYRyPelRr2Dl5fuHuVEW4A=;
 b=dB4rxb/8kNFLhJJNHsrFufWAYU68+yQ/rcuKYlxYUBKgnHrIZq4728QMOTNozEOzLnn3Nd+0IoC1NEYQpk7ALZItE1hVxEIxMCvarOkJ35pw0g3H3agDCWVLg8Dceoasx7xyE5pk3GpfzsyVIvGu3GY8GXJuvpy4mJviIw7LLJ6QTnBCCUWN5DSS1Et/CCRmx6AgYl4gF8exd8ZPXKnrEHqYRJBA9f4dkGIHgtRMU27rRwVjN0W0Uu1ZDgN1YUU0fVI17jmOZnEKFsdzA+3SDJiK5KgbWnP4DyJb4Uf776xOshIZ/SGySoZ8DwwHsklY03FYAt0nZBPmni5og8U+ew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=shazbot.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jI4qdEOlHVt9pCKDJLCAlWYRyPelRr2Dl5fuHuVEW4A=;
 b=TIhT/8uhG+8Qz8yT/r3ZpcPYp0alxMJsVX9M/zP9j2Yu/m3d7laXtTFzsHj/cpqsu6m5LtLnoQwQ5sy1iBgjlMavHccTriuQbcaJncXpb4gBndk47zaq+JHoN/syTSIlA0QbW5laszZirgBOzdOlvexi7NlUlhp/dbb/SZ2xlLvx7+FA6JDAHO1nvNsK95bIKaMWCHAdVOy2cyS0hAGqGC+tV59USTllLO1L2JuEphmyorm8Q210XiNP1jbCzWZGKfRQF63sQDmGszTT0CdJ85vbjEeJxbtZF2eIrvYANDGw9I40OJZ2Y469jusqk9javFlt4wB+TbdaxadFGDrLGQ==
Received: from CY5PR15CA0020.namprd15.prod.outlook.com (2603:10b6:930:14::27)
 by SA1PR12MB6774.namprd12.prod.outlook.com (2603:10b6:806:259::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 13:03:09 +0000
Received: from CY8PEPF0000005B.namprd21.prod.outlook.com
 (2603:10b6:930:14:cafe::11) by CY5PR15CA0020.outlook.office365.com
 (2603:10b6:930:14::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 13:03:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CY8PEPF0000005B.mail.protection.outlook.com (10.167.247.25) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Sun, 13 Dec 2026 13:03:09 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 05:02:57 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 05:02:54 -0800
From: <mhonap@nvidia.com>
To: <alex@shazbot.org>, <ankita@nvidia.com>, <icheng@nvidia.com>,
	<satyanarayana.k.v.p@intel.com>
CC: <kjaju@nvidia.com>, <mhonap@nvidia.com>, <kvm@vger.kernel.org>,
	<linux-cxl@vger.kernel.org>
Subject: [PATCH v3 0/2] vfio/pci: CXL DVSEC config space fixes
Date: Sun, 13 Dec 2026 18:32:33 +0530
Message-ID: <20261213130236.3683937-1-mhonap@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CY8PEPF0000005B:EE_|SA1PR12MB6774:EE_
X-MS-Office365-Filtering-Correlation-Id: ea0d7a6f-b958-4c03-8693-08df59196fb6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|36860700016|376014|82310400026|18002099003|10067099003|56012099006|261026140227099003|261022105027099003|261102123227099003|261026121527099003|261028144727099003|261021121427099003|261021123027099003|261009223027099003|6133799003|11063799006|5023799004|13003099007;
X-Microsoft-Antispam-Message-Info:
	pqRrKpaLv4i7d9VBvglBoYd2DyO6cqw99l6MDNfvuzdUHXZ+DHwBC/Vpog1ox5WzcbtZr08DXITprChyLgggYLA/5CjxjyH2EmRYQoPXoFo5MmRD0AHpom6UHKf/O0x8PvqvTDxNJSnnkcAgGzTdi9H1Qhko+881wo97/LfSmsAQLrLcU6+IBH+f2CiMB97px1ztnlFHpaaosWIXyjhtKdE2d32d1wZZylCGvbV/1jGS1E1iH/7JoE2FeTcSZb7bSgd0ydkYG3T6Hb8e9+ufswFol6/z31Ea+LmpfWE0bHrX2Vsp1PgFq8Lwn0waHYnKp27ofMHtL1a8nd4wzkS3SjeQxsSf7MH3me/FdUzOIsvS/Z+/8OdMEkCMcVn6xWTMoHIpJ+yRcKucfMDxuN2Uiw0BCCqMCvp/n6+Ae6PmUTjDyJA3ldv9ImSAi49hZBd+ur19qmvRiNt3G3Mlw6A8ZawrnAPOZX30R1Yr541/TthVkojAVDrCUfFVJzHNlEK4fpLXgYJdNh4QTce/y5qlvdA0JY3zMonwgaS3OXCTFgPa4UjFIQ5otFNMxqWYrAxviq2fyfzb+ZtG7NOD4p/UrZdmT/qcAxsbjEaPP6/KfRPDJ6NQ/r2ehizqQVtUuZWiJVN2IS4hB6mjPda5VbTEvPK5pPwGW/dIZaai0759Urjj+ICpht0gtYu8bGMdIQ13iO8+mShcmh3irOO71/RX3g==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(36860700016)(376014)(82310400026)(18002099003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261102123227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223027099003)(6133799003)(11063799006)(5023799004)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	HkkagjTb1e9rr1GUOheSIeGrwesUjlf231poLhiVLySgq91fqi4vobpGccCb1ub/kCH5NeHbIB9xWeUqRBCJ7U6OUCK85NnzBrEB0gBihnDlBptttl6jqHUNsQqnRJbhADS1TZwNROasbmJH3o/PPRlhwgv8TUJTtMN1AR59WEPbnIFqsAeM6xW4kJKlttr6kAGfSbjcQdKaQsqj88Uo1nrt2ALzTlUC76TtHTPkljRuObPGurick586TW3VL4gjoZV2YXFNh3HWeG6wSx+/7o1kHUV5yZixQUcM1t6weFAHNmBsOKqvYE+E5AFa6IIbhL4ciNDhlAHMa1h1ULc6V8aUkjL6yzEH8yp+bIuvirdJdvnlXovm5olQkErdMfTDy8IGZQFZknM/fZYMrLeiYruJn34BVR5iDwkBSjwyPBElDkKD+8cPDZiQvO8vmZOe
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 13:03:09.2177
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ea0d7a6f-b958-4c03-8693-08df59196fb6
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY8PEPF0000005B.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6774

From: Manish Honap <mhonap@nvidia.com>

Since commit 6467d0740a2b ("vfio/pci: Add DVSEC PCI Extended Config
Capability to user visible list."), vfio-pci shows every DVSEC to the
user and passes writes to the device.

Two fixes:
Patch 1: for two capabilities with the same ID back to back, vfio
returns the header of the second one from the device instead of
vconfig (The start for abutting capabilities is calculated today to
first such capability and an offset into the second) The user then
follows the physical capability chain, including the capabilities vfio
hides. Standard and extended capabilities both have this.

Patch 2: every DVSEC with the CXL vendor ID becomes read-only. Before
6467d0740a2b vfio-pci hid DVSECs, and since then the user can write
them. With this patch the user can read the CXL DVSECs, and vfio-pci
drops writes to them.

Changes since v2 [1]:
Patch 1:
- vfio_find_cap_start() takes the start from marks that
  vfio_cap_init() and vfio_ecap_init() set while they build the map.
  v2 walked the chains in vconfig, which a malformed list or a user
  write can change.

- A capability that overlaps another clears the marks under it. The
  bytes left over from the overlapped capability are served from
  vconfig, so a byte does not take the start of another capability.

- Minimum lengths are set in vfio_cap_len() and vfio_ext_cap_len(),
  where vfio reads the lengths from the device, instead of in the init
  loops:
  - a word for the Vendor-Specific Capability
  - a dword for the Vendor-Specific Extended Capability
  - the header up to Header 2 for a DVSEC
  A capability of these types that reports length 0 is now shown with
  its header.

- A capability that runs past config space is hidden. The minimums
  can make a capability at the end of config space run past it.

- An access is also split at a mark, so two capabilities with the
  same ID in one dword are not handled as one. The Vendor-Specific
  minimum can put two of them in one dword when a Next pointer has
  bits 1:0 set.

Patch 2:
- Comment on the dropped writes rewritten.

- The placeholder for a hidden first extended capability is mapped
  with a fake ID above PCI_EXT_CAP_ID_MAX, so an ID whose low byte is
  PCI_EXT_CAP_ID_DVSEC does not get the DVSEC writefn. For example, a
  hidden first capability with the unknown ID 0x0123 was mapped as 0x23,
  and a write to 0x100 read the DVSEC vendor ID from vconfig at 0x104.

Changes since v1 [2]:

Patch 1:
- The walk covers standard capabilities too. The walk-back loop and
  its XXX comment are removed. IDs outside the chains get a
  WARN_ON_ONCE().
- A capability shorter than 4 bytes gets its whole header mapped,
  since the walk reads Next from vconfig (Sashiko).

Patch 2:
- Restrict every CXL DVSEC. This is wider than my reply to v6 11/31
  [3] promised. The writefn tests the vendor ID that vfio_ecap_init()
  already copied to vconfig, so it does not need a second lookup or a
  new field.
- A DVSEC that reports a length too short to hold its vendor ID is
  mapped up to the vendor ID, so the ID is in vconfig (Sashiko). Such
  a length also covers an unknown extended ID ending in 0x23.

Testing:
 - Tested with a passthrough ubuntu guest on VR-NVL72 system with
   running CUDA/UVM workloads in guest.

[1] https://lore.kernel.org/all/20261206123637.1726947-1-mhonap@nvidia.com/
[2] https://lore.kernel.org/all/20261202091105.1674275-1-mhonap@nvidia.com/
[3] https://lore.kernel.org/all/20261106151043.4f47679f@shazbot.org/

Manish Honap (2):
  vfio/pci: Find the start of abutting capabilities with the same ID
  vfio/pci: Make the CXL DVSECs read-only

 drivers/vfio/pci/vfio_pci_config.c | 110 +++++++++++++++++++++++------
 include/linux/vfio_pci_core.h      |   1 +
 2 files changed, 89 insertions(+), 22 deletions(-)


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.53.0

