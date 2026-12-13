Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797167004;
	b=bhJN4rEzb2oqyyq0FrjcKQw28I9sNUzozNW/a0LHvtxpQrtHA2U7tpL0vLJ7n1N2hLZf
	 SLT0uFNkMaOBhNp/3ny/mGC87kOp9YcDJz4igiDURQkttoU41xXaWNbiaLHI0ZF724sj+
	 ul90XPGvuVBjMkDNpn5Pc0ZFvoruGswIvH4cmA2mcjUXN+AYskrPwUiBsY7Sm/J7cVhS6
	 8l0XchTT9owPMWZvbfYUbkl8I0tDg+IJri6lPGmXJuZNTHa8d3xE32WJL/mxu9UKhpuR9
	 a4kkAH8KVyotwCSaHBlaPA6WI+U/C+Ygg5VFm05n72PG+JWQG6NoDfL/nHFk9XTjuug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797167004;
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
	bh=kGZ/Fy5rjbPEy0b3faJqRrN0GmOIj9RKtaVtEL1xFs8=;
	b=pJmB9dP7JSfn9ld5SSIhUL8RTYxVzSq66aPepQLc3F5JDc7xI5fl9zaU7ekQ99zjRwQF
	 ezEuqc8eTTOZh/dmdgVNauQQz596w7VjlTFnM8X41yuE7ziwcYHViP7oL+tulcnhyUoAe
	 XbMdIPGcETbWW+QUNIrcio3NC3bEC82IGzvM1akLvdJv7LlXmigkSoFikZwDaiVUO3FaG
	 rrD3MpeOMYNAmkRed46Dj4sUMPEFtpEE1OMPmwjndNXEF2H0kGhqbglsuw1hDusBJV+ZN
	 RYh1xSdCYwGb3Mk9QlUKcKn/QqEKYNXOblKWVqSL1pHgz+/qbSh8dHNE52oGNoCqaBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Tnwb4Klf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.57
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012057.outbound.protection.outlook.com [52.101.53.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58269606A31D;
	Sun, 13 Dec 2026 13:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58269606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Tnwb4Klf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=riMxXKr/Ykm5GoN/8PQkd3PT+eG4IRTOeseeSGnWDIicccNIqTsW528g1uKKZXaPF29dPBbc4iL1qOE1jRPYYIb6j12tbbSRHzfPOPlb2MZQEQ/LcLZ52jh/0Daqr6NJjVjTuBbaal7ydasbSekxdyMw/GjZJpgJ/t6PcpKaFfmjVibJM1WABNhL9ZP5ZMPBOAc5R1Qn0sczcyF8RX9Dj0L5icn+/3TZ/EK5PXYYEaD8XGKkFM8o71+lBPjn+7xvLsQAvjday0pZhpaCo7rd79ASPPXoBnThxeyTt3jNpnXrbTxox988HMMvma3e+q3H/aY2e/td17RXiE3AiXBKUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kGZ/Fy5rjbPEy0b3faJqRrN0GmOIj9RKtaVtEL1xFs8=;
 b=SUaqJ9QbyvDvM6OEG67SYYG6VY9woaeClvSSfYpsmMXMWRp/CT0GaG+HDvZYZJVkad+VJm+JwBmqgD0776ITgWZGBHTOEEmKGcqkg71sMdeGLP/WXIhwWwZY/hRM0GvEWTFUY1QYzNbvQxDCb1Cc7E2mM/qrxXNF1q2rejNhRh9BBybsHjyKjeJakSB+PY856WNqDEcY37v9ocL3v6tUbloFC5tx9RZ69c8Nfg0AkQkkZO1rGsix7WrMs1lZ3ujPCoC0BazDegN+vE/eb+rTEWYU44PFfC9vdJQ97J09TY0OmK/fL7//Lc7qXbIMayLhXcmF2eWfYZVVwVGYn6JlXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=shazbot.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kGZ/Fy5rjbPEy0b3faJqRrN0GmOIj9RKtaVtEL1xFs8=;
 b=Tnwb4KlfG1kbp7GK/cWNtUqVzlo1tIulG2w3gL68pnTu6PVmiApUfxekBbJ8PaSYgHvwXDrTc56rklTWhPOuLwl3ziCaL2kVWVU9LegZ1iIpI21xi3VGUm9YByBIiZJnRd/RSrNjIHKA/2Vx1Vl5lch+FsjuCuPcBYIi5YuYbCuiB+/XAmbpSy4r7fms5bthxSEOKSvlsxU/SLws/i9SO++FOciRj0X5mu7ULMx+rA3R3VWLzwNhV5LocvUAoWRwwBa8pttj6WHUEqYjvULFL2WCuZyk12Pr5BHQYGq+tyInCu4rj/lzo3WhKXqTmjwPSZSD1A6r9RkjesRqVRPYDA==
Received: from PH7P221CA0088.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:328::20)
 by MN2PR12MB4485.namprd12.prod.outlook.com (2603:10b6:208:269::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Sun, 13 Dec
 2026 13:03:19 +0000
Received: from CY8PEPF00000058.namprd21.prod.outlook.com
 (2603:10b6:510:328:cafe::89) by PH7P221CA0088.outlook.office365.com
 (2603:10b6:510:328::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 13:03:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CY8PEPF00000058.mail.protection.outlook.com (10.167.247.21) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.0 via Frontend Transport; Sun, 13 Dec 2026 13:03:18 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 05:03:03 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 05:03:00 -0800
From: <mhonap@nvidia.com>
To: <alex@shazbot.org>, <ankita@nvidia.com>, <icheng@nvidia.com>,
	<satyanarayana.k.v.p@intel.com>
CC: <kjaju@nvidia.com>, <mhonap@nvidia.com>, <kvm@vger.kernel.org>,
	<linux-cxl@vger.kernel.org>
Subject: [PATCH v3 2/2] vfio/pci: Make the CXL DVSECs read-only
Date: Sun, 13 Dec 2026 18:32:35 +0530
Message-ID: <20261213130236.3683937-3-mhonap@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213130236.3683937-1-mhonap@nvidia.com>
References: <20261213130236.3683937-1-mhonap@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CY8PEPF00000058:EE_|MN2PR12MB4485:EE_
X-MS-Office365-Filtering-Correlation-Id: 6573e4b9-36b1-457a-7cbf-08df59197516
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|82310400026|1800799024|376014|5023799004|56012099006|11063799006|6133799003|10067099003|18002099003|22082099003|261021121427099003|261026121527099003|261009223027099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	3YH+3eQpjXU+Jiz9is4Sk3wedsP4TBG6sQpa/zk5Ff0GSO4QiPcOSP46T91zHm4+F8EbCeAHrQizYuGOYVa/4En8J3PMaNuysgJCCy31IobVm/ILezDA/u0poGcb1J7f1elybfJRm6Kmzj2HGDwLkIxAzXuB9Ho5P8uGTjCv5XZeVidNM7XwGD6KGCVHZfKVD/z28zI3WeaiA4EfUHXQJK/wiNRs18UNhrzsSlu2O3vnl4/u1IlEAVlONsUtfjCqQLRdI0d3P6GNGO4Eqb3x8dABA6R6KXEEDjeE2yltIZifeDNQjN2E7svR9Xaag6HoWzYw8K9omjmiOrtdA8E1bZFm+//K1AfrhmhR/0hDV6CtfTDs6btanBx18tUXQwMSuFAEcSgVvUniPixmBWld9J2p9k/ryuFqCpwwo2gW8GkP/ftbBvRyB1GlQwO1sbnYZ/K88wfIcQDVJ96tj5ueJO8KG1oGdCXoM9Gj3zt11ZGIjDTIpFh6ZCJ1ZaEcnI8HB/qWuX+OjAh2K52L2gTF0r4IXTXhUaVUAXIBO7Jbvn+v4rvN016j7oSJKTVFMSkZSXFn/vV4EEitY/UfhldzYnEittLHRmaNq2ouljAbXI5P4ku641v9G6cZTTMgQJ7udk5dHEQ5WGYVK4U1krHkdJGHgQG8gpMjaGElIVX1qUGK6nCXA/iW5extadOtMdSAPsGv3hUBDQiGEfi5blSfAg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(82310400026)(1800799024)(376014)(5023799004)(56012099006)(11063799006)(6133799003)(10067099003)(18002099003)(22082099003)(261021121427099003)(261026121527099003)(261009223027099003)(261021123027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	sP9oX8+20WQfOKcEa0fd9su7I1DVH5NOWksCilru4RM80fCwlCswYC+Rwp2utuww8Ef0P3yR+AUx+TbadmEslBrinXyfagCaOa/HtYklrbfIkONOiRtPFKr7/w70TtBadjO1YwT+kUZB4N1m2qpkfDyfsBJTjVbq42T2MeJCd9HSB1pgdIjg2DC9DJKuFWNSnBRO8L0/mj+kxmeXTFLvP7Ddtsvf73VSzKvBwSrPEAw/6TqZ83M9P7PwzJz13mBFFa0gvvWvKC4cjrvzw5TuYNppz6fwxgpIFb4+bVw86uzpxJMtoCLYY5m1P41TjpZv/nmnImYI1JW5Twz26KMJDwtnXv0Z74MgfWTeKFPftJxIw2jPgJDwfioyeCXw1OJDFJoBYsXgpxvM4kJnTaAhv86KkKv4wvkZJxpDEXoM62AP3UKJX6RVt53cdDFEhLS8
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 13:03:18.2305
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6573e4b9-36b1-457a-7cbf-08df59197516
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY8PEPF00000058.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4485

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

vfio-pci does not give the user CXL.cache or CXL.mem resources. Drop writes
to every DVSEC with the CXL vendor ID (0x1E98) in the DVSEC writefn.
Reads still return the device values.

Sashiko review and code analysis show that the placeholder
vfio_ecap_init() keeps for a hidden first extended capability can
get the DVSEC writefn. The placeholder is mapped with the low byte
of the hidden ID, and that byte can equal PCI_EXT_CAP_ID_DVSEC.
The writefn then reads the vendor ID from vconfig bytes that the
placeholder does not cover. (e.g. a hidden first capability with
the unknown ID 0x0123 was mapped as 0x23, and a write to 0x100 read
the DVSEC vendor ID from vconfig at 0x104)

Map the placeholder with PCI_EXT_CAP_ID_HIDDEN, a fake ID above
PCI_EXT_CAP_ID_MAX. vfio_pci_config_rw_single() gives such an ID
read-only access that returns the header from vconfig. Every hidden
first capability now takes that branch, whether its ID is known or
not, so drop "unknown" from its comment.

Fixes: 6467d0740a2b ("vfio/pci: Add DVSEC PCI Extended Config Capability to user visible list.")
Cc: Ankit Agrawal <ankita@nvidia.com>
Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/vfio/pci/vfio_pci_config.c | 34 +++++++++++++++++++++++++-----
 1 file changed, 29 insertions(+), 5 deletions(-)

diff --git a/drivers/vfio/pci/vfio_pci_config.c b/drivers/vfio/pci/vfio_pci_config.c
index 3cdcf3c9f516..2b405906cb3c 100644
--- a/drivers/vfio/pci/vfio_pci_config.c
+++ b/drivers/vfio/pci/vfio_pci_config.c
@@ -32,6 +32,9 @@
 /* Fake capability ID for standard config space */
 #define PCI_CAP_ID_BASIC	0
 
+/* Fake capability ID for the placeholder of a hidden first ecap */
+#define PCI_EXT_CAP_ID_HIDDEN	0xFD
+
 #define is_bar(offset)	\
 	((offset >= PCI_BASE_ADDRESS_0 && offset < PCI_BASE_ADDRESS_5 + 4) || \
 	 (offset >= PCI_ROM_ADDRESS && offset < PCI_ROM_ADDRESS + 4))
@@ -284,6 +287,26 @@ static int vfio_raw_config_write(struct vfio_pci_core_device *vdev, int pos,
 	return count;
 }
 
+static int vfio_dvsec_config_write(struct vfio_pci_core_device *vdev, int pos,
+				   int count, struct perm_bits *perm,
+				   int offset, __le32 val)
+{
+	int start = pos - offset;
+
+	/*
+	 * Writes to a CXL DVSEC can disable CXL.mem or CXL.cache, start a
+	 * CXL Reset or set CONFIG_LOCK (CXL r4.0 sec 8.1.3).  vfio-pci does
+	 * not track any of this, so drop all writes to DVSECs with the CXL
+	 * vendor ID.  vfio_ext_cap_len() includes the whole DVSEC header, so
+	 * the vendor ID is in vconfig.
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
@@ -1122,7 +1145,7 @@ int __init vfio_pci_init_perm_bits(void)
 	ret |= init_pci_ext_cap_err_perm(&ecap_perms[PCI_EXT_CAP_ID_ERR]);
 	ret |= init_pci_ext_cap_pwr_perm(&ecap_perms[PCI_EXT_CAP_ID_PWR]);
 	ecap_perms[PCI_EXT_CAP_ID_VNDR].writefn = vfio_raw_config_write;
-	ecap_perms[PCI_EXT_CAP_ID_DVSEC].writefn = vfio_raw_config_write;
+	ecap_perms[PCI_EXT_CAP_ID_DVSEC].writefn = vfio_dvsec_config_write;
 
 	if (ret)
 		vfio_pci_uninit_perm_bits();
@@ -1720,11 +1743,12 @@ static int vfio_ecap_init(struct vfio_pci_core_device *vdev)
 		/*
 		 * Even though ecap is 2 bytes, we're currently a long way
 		 * from exceeding 1 byte capabilities.  If we ever make it
-		 * up to 0xFE we'll need to up this to a two-byte, byte map.
+		 * up to 0xFD we'll need to up this to a two-byte, byte map.
 		 */
-		BUILD_BUG_ON(PCI_EXT_CAP_ID_MAX >= PCI_CAP_ID_INVALID_VIRT);
+		BUILD_BUG_ON(PCI_EXT_CAP_ID_MAX >= PCI_EXT_CAP_ID_HIDDEN);
 
-		vfio_fill_cap_map(vdev, epos, len, ecap);
+		vfio_fill_cap_map(vdev, epos, len,
+				  hidden ? PCI_EXT_CAP_ID_HIDDEN : ecap);
 		ret = vfio_fill_vconfig_bytes(vdev, epos, len);
 		if (ret)
 			return ret;
@@ -1964,7 +1988,7 @@ ssize_t vfio_pci_config_rw_single(struct vfio_pci_core_device *vdev,
 		if (*ppos >= PCI_CFG_SPACE_SIZE) {
 			/*
 			 * We can get a cap_id that exceeds PCI_EXT_CAP_ID_MAX
-			 * if we're hiding an unknown capability at the start
+			 * if we're hiding a capability at the start
 			 * of the extended capability list.  Use default, ro
 			 * access, which will virtualize the id and next values.
 			 */
-- 
2.53.0

