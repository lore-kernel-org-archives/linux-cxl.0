Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796202718;
	b=gjvTpxGjErWzmg7gXOd96SJYPzUQDG6EHiI+1KnkWMA80+J/cUv96TYI25ykwTrYVP+7
	 5c0mO1T2pCC3/GF8lcR1P2reogG+DrEO1sEtIHV+hluVr6l+1XjaSurkq/8XfMPTbIa/t
	 iQTEkX1kxyhR0XW4HbjKfiqx/n60KYm7u9Lm6F/dD+evZeOSJBQcYxkwWHk6/gVKWn53V
	 0Q7dUG42lUl6KjJGyrtIGIKSfuhveV3e3SHEnlE7sBTqBraH3PP2Lfs4eaQnPLVrwRmix
	 eSYsDf/2UhYxgowSq30VeOgkUoG2r3BUXvhrodhGHd4OVhA0lM2OvGra0jtcvvapEiA==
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
	bh=dBGEp51jvpskgwwj5OBAxuN4rzgTMJuc4Wmlz+XmRkI=;
	b=YxR8blfpANYrkXwaRIGB4pfPd2Qxm9+i1qkujszHhhsF4zjavScGPP4DrpHWIpmQeaeG
	 sOxH/3aX7HQXg0l9ew1QinJLChKEBu1H/rap7zUglwE3edZwjrsgg+5sz8VMWpPDfu2Vb
	 HYyf2Exi9Y5M7WYPVXtHU/xsW+jpXLelnWA8w05BUe2y7Tfcjri3sS4FM3MONtJpe+pIu
	 +ebcEpHVTjBAl1esko/4dLH0yWTlhFtwLPXnjlqBB53NlH5amIj1PtzuSZsusRsP0LcA6
	 h3wUlr06V6Si9mU0/WjGdMZRFmGtpywtmYQ1GIRTfU/74jPXMN+8nB41+Kr7zBeccAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="LA4m/nI4";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.61
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012061.outbound.protection.outlook.com [40.107.200.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F6BE606A31A;
	Wed,  2 Dec 2026 09:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F6BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LA4m/nI4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TIqyck89p/A8FaRbDA3626AugcMKbbDfB5YaCxYytzv0hAjqDYHi+EDCi/n5pRpAdTtrjZRvUcWa7mFxbIcok96pbA+VycQ9NJHOwfKK7GOZirF6bImCxvDlPJuMr+OvIk7tvOIFnqzRwnAfAkLvXgwAyjnqiif6jFQ/3NdSgO/8bW5hC3LB1i6VPwTWpsTnGrPFc6IKB5rjN4PJAOhPY1H6WFd+7P//MDzBAPimg66fq2onqppgPmWI/wOYLEGjgokyONo2T+nD8CJo1aF2/pzdujYxP9QLaBu9Py8fUqtHcojwLaEZwM8yACz2VbzJdGF91O0sGiQz+KCuM95zBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dBGEp51jvpskgwwj5OBAxuN4rzgTMJuc4Wmlz+XmRkI=;
 b=JYCA4+8xjqVKJDfoYAPJAgDd9C23lM9zNPHz5pmeaJHeb3nsEjqBeD5K9ykhBHCKqTL2IssmCuEUeYGfqGOpdnNONSWvVtbVjHB8wFrVzzgubFE8N0mKs5iRH1qRgFmW18rDOIulrK70MUMbsVNNkMCjKJr+jpNj6icEjHko9zTchQVNi5O75aNheFZRYsEiF+WToDwcB6vxLXWB19DituDXHa2j9281DwYLCcxaPqBvCPpz2eZnVMY0BjuylVPXeVgzDNwxxvrlYh9VWhnfw2x3a4k2mTm5JzW2HlPrVN15TqpKBGldAX4ly2uhXVDcrJ2vEyO/ubuXSLT2EzSajw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=shazbot.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dBGEp51jvpskgwwj5OBAxuN4rzgTMJuc4Wmlz+XmRkI=;
 b=LA4m/nI4ztobQapKcDTXUuzRXwgUrosWu58FL+vtpk3fkSdN4z9KPqAPZSML3rY/lV4D/0QbL6jAVGyeGd/SD8jWQGHFOF6PrMm6bIarODGYrLpYPhPU+FXPZNAgZejQY30awl5CSryZTppZLxvpKNYTdy7lQJwjDFJugFDVF4mtOmc8J0BvQXts5aaLJBBOx+bFWY2IQJXRGzu89CWDUJ5FVAX0RlJP/gmj4VakVV694XLW/wIsnjl5+1VjIQs6IUCXOi/w2dvjf54oXgwKg3eM8YY705YudhRPd3XhcWBLBdJy3xrhvaLInXWi0ZonwB7MzETt+kw1ukpq42It5Q==
Received: from CH2PR14CA0056.namprd14.prod.outlook.com (2603:10b6:610:56::36)
 by SJ1PR12MB6147.namprd12.prod.outlook.com (2603:10b6:a03:45a::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 09:11:53 +0000
Received: from BN5PEPF0004698B.namprd02.prod.outlook.com
 (2603:10b6:610:56:cafe::a0) by CH2PR14CA0056.outlook.office365.com
 (2603:10b6:610:56::36) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Wed, 2
 Dec 2026 09:11:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN5PEPF0004698B.mail.protection.outlook.com (10.167.245.40) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 09:11:52 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 01:11:34 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 01:11:31 -0800
From: <mhonap@nvidia.com>
To: <alex@shazbot.org>, <ankita@nvidia.com>, <satyanarayana.k.v.p@intel.com>
CC: <kjaju@nvidia.com>, <mhonap@nvidia.com>, <kvm@vger.kernel.org>,
	<linux-cxl@vger.kernel.org>
Subject: [PATCH 2/2] vfio/pci: Make the CXL DVSEC read-only
Date: Wed, 2 Dec 2026 14:41:05 +0530
Message-ID: <20261202091105.1674275-3-mhonap@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN5PEPF0004698B:EE_|SJ1PR12MB6147:EE_
X-MS-Office365-Filtering-Correlation-Id: cc6cc83f-1e3a-4dff-6bc2-08df50544df4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|23010399003|82310400026|1800799024|56012099006|5023799004|11063799006|10067099003|261026121527099003|261022075727099003|261009223027099003|261021121427099003|261102123227099003|6133799003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	FGTfWGEwADK9NPbUpAHGawg8GS9R/9i52Un1Arv5DGqjlHdmnF2P5mSf8M/VSIA+QBtHzAtoCG0sNwtP/DMT2hxQbY3+U+M7I6Ius8SPKFZnyPWxMF0iGrLTB9067gyX4at5bTJkKuC5UHbbkVVapYMeaozpYYFW6irdyJofL9+HN72Vd+kCvxUOSkXhx25KJ9Qqm1UXwkP63lVEn8L2W1GEfsjNrO0UznyR517JToxKQK+tDH5wL+B1kSSgU1tHiHRtraKaPCa/sYqwg15L4MNswo/CPGHjE0E7kKjzqxVUFt5J6TEkbY2X4gsD2yOgbAU9t2bRkbIJstz2hEv+8x6zDksZm1zjymvx5VkqPKU2c2Ui2x/oaLUOGxkRPDWF35gIiNgv8iH5zBOsJg5wDSkBz8LiOaOZGPdqglC8uL04rXESAJ81lq0FvF4+H6IB6E/B9PZmxjdgZbFuaiM4CxcXAGnOVm0x2rlPweFi5NqEIC5oWQ077nmgsT8nv0mS5cIpCvS1MGJ33+SoFm0uxxVg4hKv0VAvIBiKoN5kUUG13lqYY73i+TnS7okawqb4T6FAdeqbOG6mdN9CbOhdhqVJZW0mOc8iNz4NvTScvX9KJ7Yqmagt+XyoqZnDRtpfJQ4CiosxShnZ9XLliScpYmVTaz4qkH7oLUhXVznaVBJVeo/rLTwOdeMhfQDxxQYSp6Aqp6RBVw5XYxwh0PNapg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(36860700016)(23010399003)(82310400026)(1800799024)(56012099006)(5023799004)(11063799006)(10067099003)(261026121527099003)(261022075727099003)(261009223027099003)(261021121427099003)(261102123227099003)(6133799003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	dJoYW/aSbneUEusYKMEtG0LwbNtIGwSezMHiqE8fNaiv70GnRvWi3Ixz3spX2l30UgtT42Lj0cs4PrHmQAU1Z/24VdDwoHghTwG6z3dS0LpZKzD8uwotdjUFSjKkB0/cChB0QSa6CNuahNNHGgrgv+l1XBjHXmjKQSTewCx6q33Nxw0Hi21oCv79H3UvaZlQIlT/4Omx97X0W1V8kBvGm8+q1Bd92JSLU8V5CJkesmjb5q+bES5ynSu4pxrS8Mbp63G++4+K7EcJoG80gv2fn/FxSsD+XzunWj5a6MCM6M/5PpN7N3yqIvOfx3q18j5gD6qHJ5ME02Jp5enpoik9s9eukVjOlbBbEAwxpPzr4PI4/mWz/U1bLgIoYl2E7xsK2NCvUKR32AHgmcY8ize6kwARO2GExVIFLGo/mXdePujhA2Ldgjk4DUBIs2Xgnvid
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:11:52.3519
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cc6cc83f-1e3a-4dff-6bc2-08df50544df4
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN5PEPF0004698B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6147

From: Manish Honap <mhonap@nvidia.com>

Since commit 6467d0740a2b ("vfio/pci: Add DVSEC PCI Extended Config
Capability to user visible list."), vfio-pci passes user writes to
every DVSEC through to the device. Before that commit DVSECs were
hidden.

For a function that is CXL.cache and CXL.mem capable, the user can then:
- clear Cache_Enable or Mem_Enable in DVSEC Control,
- set Initiate CXL Reset or Initiate Cache Writeback and Invalidation
  in DVSEC Control2, which the host does not see or handle,
- write the DVSEC Range registers,
- set Config Lock, after which the host cannot change the locked
  registers.

This change keeps the CXL Device DVSEC visible and makes it read-only:
reads return the device values and writes are dropped. The capability is
matched by its start, so a CXL DVSEC that directly follows another DVSEC
relies on the earlier patch to correctly calculate start of abutting
capabilities.

Fixes: 6467d0740a2b ("vfio/pci: Add DVSEC PCI Extended Config Capability to user visible list.")
Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/vfio/pci/vfio_pci_config.c | 23 +++++++++++++++++++++++
 include/linux/vfio_pci_core.h      |  1 +
 2 files changed, 24 insertions(+)

diff --git a/drivers/vfio/pci/vfio_pci_config.c b/drivers/vfio/pci/vfio_pci_config.c
index dd0b899fbdfd..2bc0c7cbc4b7 100644
--- a/drivers/vfio/pci/vfio_pci_config.c
+++ b/drivers/vfio/pci/vfio_pci_config.c
@@ -1746,6 +1746,23 @@ static int vfio_ecap_init(struct vfio_pci_core_device *vdev)
 	return 0;
 }
 
+static u16 vfio_pci_cxl_dvsec(struct pci_dev *pdev)
+{
+	u16 dvsec, cap;
+
+	dvsec = pci_find_dvsec_capability(pdev, PCI_VENDOR_ID_CXL,
+					  PCI_DVSEC_CXL_DEVICE);
+	if (!dvsec ||
+	    pci_read_config_word(pdev, dvsec + PCI_DVSEC_CXL_CAP, &cap))
+		return 0;
+
+	if (!(cap & PCI_DVSEC_CXL_CACHE_CAPABLE) ||
+	    !(cap & PCI_DVSEC_CXL_MEM_CAPABLE))
+		return 0;
+
+	return dvsec;
+}
+
 /*
  * Nag about hardware bugs, hopefully to have vendors fix them, but at least
  * to collect a list of dependencies for the VF INTx pin quirk below.
@@ -1863,6 +1880,8 @@ int vfio_config_init(struct vfio_pci_core_device *vdev)
 	if (ret)
 		goto out;
 
+	vdev->cxl_dvsec = vfio_pci_cxl_dvsec(vdev->pdev);
+
 	return 0;
 
 out:
@@ -1953,6 +1972,10 @@ ssize_t vfio_pci_config_rw_single(struct vfio_pci_core_device *vdev,
 				perm = &ecap_perms[cap_id];
 
 			cap_start = vfio_find_cap_start(vdev, *ppos);
+
+			if (cap_id == PCI_EXT_CAP_ID_DVSEC &&
+			    cap_start == vdev->cxl_dvsec)
+				perm = &direct_ro_perms;
 		} else {
 			WARN_ON(cap_id > PCI_CAP_ID_MAX);
 
diff --git a/include/linux/vfio_pci_core.h b/include/linux/vfio_pci_core.h
index 2f3fa2787737..dc25f737fe93 100644
--- a/include/linux/vfio_pci_core.h
+++ b/include/linux/vfio_pci_core.h
@@ -109,6 +109,7 @@ struct vfio_pci_core_device {
 	u8			*pci_config_map;
 	u8			*vconfig;
 	struct perm_bits	*msi_perm;
+	u16			cxl_dvsec;
 	spinlock_t		irqlock;
 	struct mutex		igate;
 	struct xarray		ctx;
-- 
2.53.0

