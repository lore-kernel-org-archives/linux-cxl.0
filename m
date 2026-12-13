Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797167001;
	b=yuIJkblyW4Gz/q4Rf2+bIAEeQeLRwKS62Doygg0tx9K62ZOS59xiGV8rLUL/rlXRm/Su
	 ai0BoKd40Q59mQrAP1VDdrIpjtbacjw6qioFfnVu6ZSMaxIMvlCNjScY0BLJazi+2E6m4
	 pj3uc0JfHbJUftb2nhOExCpRTagf7j9breuKNN52EWh2CU4GlojlCavl9Fv2ngQDGAo/m
	 dTc2MQz9NNnaCdNy+CHKzHKl55VChGJNev0y93pph19d1pt8N0HsQa1UpRHW4DjciEBH2
	 Xv+Occ3vjeQqnFTJmCjq548nX6J9TZ3F4uBM7As92l1cFipDG1aWhNWX1YoWKL4Dd6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797167001;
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
	bh=m5S3yFVVSV+C9PmUrnrdn6phdpdUTiRr9abUVJLQxJA=;
	b=WIbIgojc/Yq4+xLpbBvUYfkO1YuboodDCwRHDiBqG6Is7TAH9iNmSmRV3vm9da3Qu2qV
	 r5Dc0RUsul8Ej5zWz6/6N+UaADFz2DVrIQIPRY5uc1/oHch0KeJ1+cAQO8Zlx6WhLsSU4
	 QBpcvIRqds3djf8LSEztDkSF1HVZi+eAL5MtH2mK18/+e55+r5hV8Rc4+mz7kQ/XWDLZN
	 TdlaOIZnCGyiSx/cXuj06FI30sSNwpexPxgL240Lw8i6HVZXB40F6qst0wm9XRRnF0YxE
	 mw8HUrjBKHUFMb1Q/mRF7HejvjvieZDTvGyz36zEjv7hmkRfepvbIxuSMCS6yApoisw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QQWDk5l2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.33
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010033.outbound.protection.outlook.com [52.101.46.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94EF7606A32F;
	Sun, 13 Dec 2026 13:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94EF7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QQWDk5l2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RHrw8xfe7bj2OJ6lGTStclgPaEN5EWxDoB9efT8sn3XvYiVFVAjs26Lldr2qo/iruK07j/Pyql+mfjEwxIcgwxqEtc/u9j+HwyBULcDrNiqK5HQupXgIKMDAQ53nfL6XCZZOu31Q2Uawdf9n3821my+ctGIysfukRG2/GJQbU3COU/01F5ogHlHk5bPY7qH2ZVa4AKiq5dSx1x6YVp2K/tFsRetKSqhkAInJiPLDzdHrPYF9851oAwoL++MmWuDKIdtkRs82MPrMn475h0bpus7ShyRXT8qZF9DafFNoU/xtiHOl3KRPfy0Bdirm6+LMSGNsK5+sIroC+UTpReUmnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m5S3yFVVSV+C9PmUrnrdn6phdpdUTiRr9abUVJLQxJA=;
 b=uvKkAvm4ZpkLywbumaGhTZ0rrUxqZ3dEv+DpH8gm6C8TCCzKvxW1j142q6S+d+2eroF8m/PgmNYKgwtNpdksOg3rLfxsVnPfRbGqk6f5aGFcONDy1l+I96vqPEkYWIxQA8hXo6QMpsaCiaJckX1Y6Ok4MbcD6q22SLU/QZItArBhuE6rC3M073LL0TkWKJuhPepwmT83ZdggIi0EuLzgExenbOylK4KPqizu/5DoJi28+xuko0tALMD6Hn/I24Y2KolkGU8Q/neThX7ADN/E3rlv3k6NADA+mJhkuItG0qzFCk6RW5Fn9/YbS0JluHT30wWvtbNZBi/PDxF6iYp7AA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=shazbot.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m5S3yFVVSV+C9PmUrnrdn6phdpdUTiRr9abUVJLQxJA=;
 b=QQWDk5l2d5i3UIShFUp0ajyxevnIQ/QQET8amYwFavGBcV+g5BJ+fk6+dK8OF0x6pOmTd9d2Jlp3DcI+n/z4rrgYjsUssPzo/9DaZ92ebWX5ufSWcU6t+3cmyrCg0xtpFX625CDzz20imxTal0FS1uv2cEIxqm7/TS3VobSNEzCkuzsanvDczcaYFPTHWUxtk264H3cuex2RWdrCEzBGAX6Fm0uaAK7j9TUHqO/mLRlM8e6f76c+XUFN1hLciJ4MCpeglfRSBLu7yybaJ23ZJ/4/6yUXMledevZBTUMoz+McuIkSy6PryhKAytf4ugt+bXvEjFthlvYofWn0xmymsQ==
Received: from CH2PR18CA0027.namprd18.prod.outlook.com (2603:10b6:610:4f::37)
 by PH9PR12MB677494.namprd12.prod.outlook.com (2603:10b6:510:412::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 13:03:15 +0000
Received: from LV8PEPF00000060.namprd02.prod.outlook.com
 (2603:10b6:610:4f:cafe::89) by CH2PR18CA0027.outlook.office365.com
 (2603:10b6:610:4f::37) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 13:03:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 LV8PEPF00000060.mail.protection.outlook.com (10.167.245.139) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 13:03:15 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 05:03:00 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 05:02:57 -0800
From: <mhonap@nvidia.com>
To: <alex@shazbot.org>, <ankita@nvidia.com>, <icheng@nvidia.com>,
	<satyanarayana.k.v.p@intel.com>
CC: <kjaju@nvidia.com>, <mhonap@nvidia.com>, <kvm@vger.kernel.org>,
	<linux-cxl@vger.kernel.org>
Subject: [PATCH v3 1/2] vfio/pci: Find the start of abutting capabilities with the same ID
Date: Sun, 13 Dec 2026 18:32:34 +0530
Message-ID: <20261213130236.3683937-2-mhonap@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF00000060:EE_|PH9PR12MB677494:EE_
X-MS-Office365-Filtering-Correlation-Id: 11b1af1d-ba8e-4f3e-b688-08df5919733e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|36860700016|376014|82310400026|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261021121427099003|261026121527099003|261009223027099003|261022105027099003|6133799003|11063799006|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	3Yvqqbe3m4g4JzssrStAS5BpngQmxkuoxXkGVBf9Gk9JQ4ubgf/pjlOnZA5uyZhkoDOQ6DQshd+axmjxgo+c7W03/Hp3FFhD7gb1qB5GVMUPiajqQ218s432ybPnx/2j/RU2oZytkIoxj62ag/oGF6tZhOQyLXgjq/t4Pn4HliZGMZuoHwjgcnBm3NvetlhMGqM8a93fT8Jg7TdWMdDg2xs2M6G7xm9b0D+F/VnRx2mrXNBXoE45cx45Q0Dpp8QR8bCcqn3T/jGn8wBF31ll7GL0b6zHDqmDf26uvusssspwIfeZtQiHjyVd4kjLk8i2RLSa18jjekMOIsMbf5lYpOHdxSrOOs43nYooIapa0G1FvmZOIVm5lxN7bTqGS7F5Jh6C+DRtDKhOYUPqXn7D3H0yQIxu+GRNF0gpcCxRs2En1DYpbebSRNecmcDJkoXODZ6hbOf8VkAZh2zjmrZd7nhy3/E1TQczuoD/jTEaUboOcwTkr8yszmLYqeTaOBkSEBGLUNxZTg2eQB2UrkLVo3eZib4x5SG8XbF5EXwJ0iKiV4qHf8Uwth6JsiTvNFp640j+NJi3oPTpTWL79kqX+nxu81MorSIYyNesiIDDapfm0cgoZVXtwFdWI5tyrdxkm3jVBWoouQbVf4E9TNCB5X1b0fNQsfVG56yJCg2+NJ7VA+qnCy6bcs/FYJ/+tCU848yx5njzYZvP45rzxxHuhQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(36860700016)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261021121427099003)(261026121527099003)(261009223027099003)(261022105027099003)(6133799003)(11063799006)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	zgQ8hlZHxtE/bbr66wrc4MoStdABUY1sf31adYAbZMSu6yq/5bGh+9u6FD3+0ioLLZUlGZ35t7BbVvzdxri2uZyyxySqHSSaKk3JMIShF4s6+5cSqnaNxZCz0HN5gG4GJj3Wu8TLbLHfVVBFdMpzXwKAv1zn7R/0fhGP6fhcdd/MlXg/QRGObdAe0fqJ28hnT8wMLCvQt6AByEdWaUYkEm3J0BYqK9nHWrdwd01nqF/jxPxE3OW1Y0M8H5zlcnRtp+ynIQZ9Z0Zv40GRaQ0z4Hden3YYHWKL3t3ozgOxHRESUMeKKNNEc5DZMCbpLNcFs2C83pdDTvhZhAcZ+B57yErB11YaN7AQ0GQRT75jIG99VIayabgqd0rbAY4Rzjiig3dk3VeLoRA9B8kMX3qqaDyD+V6QAwGfFfATRYiHGVgnpQVqSoteL1ydSvMCYml1
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 13:03:15.0748
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 11b1af1d-ba8e-4f3e-b688-08df5919733e
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF00000060.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH9PR12MB677494

From: Manish Honap <mhonap@nvidia.com>

vfio_find_cap_start() walks back through pci_config_map to
determine the start of a capability. For two capabilities with the
same ID back to back such as two DVSECs or two Vendor-Specific
capabilities (PCI_CAP_ID_VNDR), it returns the start of the first one
for an offset in the second. The header of the second one is then at a
non-zero offset, and vfio_direct_config_read() returns its Next pointer
from the device instead of vconfig. The user then follows the physical
capability chain, which can include the capabilities vfio hides.

Mark each capability start in a bitmap while vfio_[cap|ecap]_init fill
the map. The start of an offset is then the last mark at or below it.
A Next pointer with bits 1:0 set can put two of these capabilities in
one dword, so vfio_pci_cap_remaining_dword() also ends an access at a
mark.

A capability that overlaps an earlier one clears the marks it covers.
The bytes of the earlier capability past the end of the later one
would then take the later start and index the permission table of
their own ID past its end. Map them as PCI_CAP_ID_INVALID_VIRT, so
that vfio serves them from vconfig.

vfio_direct_config_read returns the ID and next bytes for a capability
from vconfig. vconfig holds these bytes only where the map covers them.
Three capability lengths come from the device with no minimum. Map at
least:
- a word for the Vendor-Specific Capability,
- a dword for the Vendor-Specific Extended Capability,
- the header up to Header 2 for a DVSEC.

Sashiko review and code analysis show that with these minimums, a
capability at the end of config space can run past pci_config_map and
vconfig. Hide a capability that runs past config space.

Fixes: 89e1f7d4c66d ("vfio: Add PCI device driver")
Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/vfio/pci/vfio_pci_config.c | 78 +++++++++++++++++++++++-------
 include/linux/vfio_pci_core.h      |  1 +
 2 files changed, 61 insertions(+), 18 deletions(-)

diff --git a/drivers/vfio/pci/vfio_pci_config.c b/drivers/vfio/pci/vfio_pci_config.c
index 9914f3ac69ae..3cdcf3c9f516 100644
--- a/drivers/vfio/pci/vfio_pci_config.c
+++ b/drivers/vfio/pci/vfio_pci_config.c
@@ -20,6 +20,7 @@
  * must be negotiated with the underlying OS.
  */
 
+#include <linux/bitmap.h>
 #include <linux/fs.h>
 #include <linux/pci.h>
 #include <linux/uaccess.h>
@@ -1131,19 +1132,10 @@ int __init vfio_pci_init_perm_bits(void)
 
 static int vfio_find_cap_start(struct vfio_pci_core_device *vdev, int pos)
 {
-	u8 cap;
-	int base = (pos >= PCI_CFG_SPACE_SIZE) ? PCI_CFG_SPACE_SIZE :
-						 PCI_STD_HEADER_SIZEOF;
-	cap = vdev->pci_config_map[pos];
-
-	if (cap == PCI_CAP_ID_BASIC)
+	if (vdev->pci_config_map[pos] == PCI_CAP_ID_BASIC)
 		return 0;
 
-	/* XXX Can we have to abutting capabilities of the same type? */
-	while (pos - 1 >= base && vdev->pci_config_map[pos - 1] == cap)
-		pos--;
-
-	return pos;
+	return find_last_bit(vdev->pci_config_cap_starts, pos + 1);
 }
 
 static int vfio_msi_config_read(struct vfio_pci_core_device *vdev, int pos,
@@ -1353,7 +1345,7 @@ static int vfio_cap_len(struct vfio_pci_core_device *vdev, u8 cap, u8 pos)
 		if (ret)
 			return pcibios_err_to_errno(ret);
 
-		return byte;
+		return max_t(int, byte, PCI_CAP_FLAGS);
 	case PCI_CAP_ID_EXP:
 		if (pdev->cfg_size > PCI_CFG_SPACE_SIZE) {
 			/* Test for extended capabilities */
@@ -1410,7 +1402,7 @@ static int vfio_ext_cap_len(struct vfio_pci_core_device *vdev, u16 ecap, u16 epo
 		if (ret)
 			return pcibios_err_to_errno(ret);
 
-		return PCI_VNDR_HEADER_LEN(dword);
+		return max_t(int, PCI_VNDR_HEADER_LEN(dword), PCI_CAP_SIZEOF);
 	case PCI_EXT_CAP_ID_VC:
 	case PCI_EXT_CAP_ID_VC9:
 	case PCI_EXT_CAP_ID_MFVC:
@@ -1467,7 +1459,8 @@ static int vfio_ext_cap_len(struct vfio_pci_core_device *vdev, u16 ecap, u16 epo
 		ret = pci_read_config_dword(pdev, epos + PCI_DVSEC_HEADER1, &dword);
 		if (ret)
 			return pcibios_err_to_errno(ret);
-		return PCI_DVSEC_HEADER1_LEN(dword);
+		return max_t(int, PCI_DVSEC_HEADER1_LEN(dword),
+			     PCI_DVSEC_HEADER2 + 2);
 	default:
 		pci_warn(pdev, "%s: unknown length for PCI ecap %#x@%#x\n",
 			 __func__, ecap, epos);
@@ -1534,10 +1527,31 @@ static int vfio_fill_vconfig_bytes(struct vfio_pci_core_device *vdev,
 	return ret;
 }
 
+static void vfio_fill_cap_map(struct vfio_pci_core_device *vdev, int pos,
+			      int len, u8 id)
+{
+	u8 *map = vdev->pci_config_map;
+	u8 old = map[pos + len - 1];
+	int i;
+
+	bitmap_clear(vdev->pci_config_cap_starts, pos, len);
+	__set_bit(pos, vdev->pci_config_cap_starts);
+	memset(map + pos, id, len);
+
+	if (old == PCI_CAP_ID_BASIC || old >= PCI_CAP_ID_INVALID_VIRT)
+		return;
+
+	/* Serve the rest of a capability overlapped here from vconfig */
+	for (i = pos + len; i < vdev->pdev->cfg_size && map[i] == old &&
+	     !test_bit(i, vdev->pci_config_cap_starts); i++)
+		map[i] = PCI_CAP_ID_INVALID_VIRT;
+}
+
 static int vfio_cap_init(struct vfio_pci_core_device *vdev)
 {
 	struct pci_dev *pdev = vdev->pdev;
 	u8 *map = vdev->pci_config_map;
+	int end = min_t(int, pdev->cfg_size, PCI_CFG_SPACE_SIZE);
 	u16 status;
 	u8 pos, *prev, cap;
 	int loops, ret, caps = 0;
@@ -1586,6 +1600,12 @@ static int vfio_cap_init(struct vfio_pci_core_device *vdev)
 			}
 		}
 
+		if (pos + len > end) {
+			pci_warn(pdev, "%s: cap %#x@%#x runs past config space\n",
+				 __func__, cap, pos);
+			len = 0;
+		}
+
 		if (!len) {
 			pci_dbg(pdev, "%s: hiding cap %#x@%#x\n", __func__,
 				cap, pos);
@@ -1605,7 +1625,7 @@ static int vfio_cap_init(struct vfio_pci_core_device *vdev)
 
 		BUILD_BUG_ON(PCI_CAP_ID_MAX >= PCI_CAP_ID_INVALID_VIRT);
 
-		memset(map + pos, cap, len);
+		vfio_fill_cap_map(vdev, pos, len, cap);
 		ret = vfio_fill_vconfig_bytes(vdev, pos, len);
 		if (ret)
 			return ret;
@@ -1663,6 +1683,12 @@ static int vfio_ecap_init(struct vfio_pci_core_device *vdev)
 			}
 		}
 
+		if (epos + len > pdev->cfg_size) {
+			pci_warn(pdev, "%s: ecap %#x@%#x runs past config space\n",
+				 __func__, ecap, epos);
+			len = 0;
+		}
+
 		if (!len) {
 			pci_dbg(pdev, "%s: hiding ecap %#x@%#x\n",
 				__func__, ecap, epos);
@@ -1698,7 +1724,7 @@ static int vfio_ecap_init(struct vfio_pci_core_device *vdev)
 		 */
 		BUILD_BUG_ON(PCI_EXT_CAP_ID_MAX >= PCI_CAP_ID_INVALID_VIRT);
 
-		memset(map + epos, ecap, len);
+		vfio_fill_cap_map(vdev, epos, len, ecap);
 		ret = vfio_fill_vconfig_bytes(vdev, epos, len);
 		if (ret)
 			return ret;
@@ -1750,6 +1776,7 @@ static const struct pci_device_id known_bogus_vf_intx_pin[] = {
 int vfio_config_init(struct vfio_pci_core_device *vdev)
 {
 	struct pci_dev *pdev = vdev->pdev;
+	unsigned long *cap_starts;
 	u8 *map, *vconfig;
 	int ret;
 
@@ -1769,8 +1796,16 @@ int vfio_config_init(struct vfio_pci_core_device *vdev)
 		return -ENOMEM;
 	}
 
+	cap_starts = bitmap_zalloc(pdev->cfg_size, GFP_KERNEL_ACCOUNT);
+	if (!cap_starts) {
+		kfree(vconfig);
+		kfree(map);
+		return -ENOMEM;
+	}
+
 	vdev->pci_config_map = map;
 	vdev->vconfig = vconfig;
+	vdev->pci_config_cap_starts = cap_starts;
 
 	memset(map, PCI_CAP_ID_BASIC, PCI_STD_HEADER_SIZEOF);
 	memset(map + PCI_STD_HEADER_SIZEOF, PCI_CAP_ID_INVALID,
@@ -1849,6 +1884,8 @@ int vfio_config_init(struct vfio_pci_core_device *vdev)
 	vdev->pci_config_map = NULL;
 	kfree(vconfig);
 	vdev->vconfig = NULL;
+	bitmap_free(cap_starts);
+	vdev->pci_config_cap_starts = NULL;
 	return pcibios_err_to_errno(ret);
 }
 
@@ -1858,6 +1895,8 @@ void vfio_config_free(struct vfio_pci_core_device *vdev)
 	vdev->vconfig = NULL;
 	kfree(vdev->pci_config_map);
 	vdev->pci_config_map = NULL;
+	bitmap_free(vdev->pci_config_cap_starts);
+	vdev->pci_config_cap_starts = NULL;
 	if (vdev->msi_perm) {
 		free_perm_bits(vdev->msi_perm);
 		kfree(vdev->msi_perm);
@@ -1875,8 +1914,11 @@ static size_t vfio_pci_cap_remaining_dword(struct vfio_pci_core_device *vdev,
 	u8 cap = vdev->pci_config_map[pos];
 	size_t i;
 
-	for (i = 1; (pos + i) % 4 && vdev->pci_config_map[pos + i] == cap; i++)
-		/* nop */;
+	for (i = 1; (pos + i) % 4; i++) {
+		if (vdev->pci_config_map[pos + i] != cap ||
+		    test_bit(pos + i, vdev->pci_config_cap_starts))
+			break;
+	}
 
 	return i;
 }
diff --git a/include/linux/vfio_pci_core.h b/include/linux/vfio_pci_core.h
index 2f3fa2787737..3f7ab61050c6 100644
--- a/include/linux/vfio_pci_core.h
+++ b/include/linux/vfio_pci_core.h
@@ -107,6 +107,7 @@ struct vfio_pci_core_device {
 	bool			virq_disabled;
 	bool			bardirty;
 	u8			*pci_config_map;
+	unsigned long		*pci_config_cap_starts;
 	u8			*vconfig;
 	struct perm_bits	*msi_perm;
 	spinlock_t		irqlock;
-- 
2.53.0

