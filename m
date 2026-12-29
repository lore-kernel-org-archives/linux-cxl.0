Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798567995;
	b=hmJviTgBNM+Tbv3UBy7RDD2OZ+lyDsdhQ4q4Xz1EswXA82ny1SgtKhS8R1a81/6DtHRV
	 vWddCiYm6Y+Tw5m+vlJVOpVIV+j3zMpcWCoyyRs+4gTEd0z1WJNn9HfYJJ45k6qKhYpTw
	 HFwkVS+0UoBprW56TlOwBqUnNKQf1uDxT/O6hHRogV7ZnVmzXHWGjo2ZfOtWv/IZNKJg3
	 HpmDnagdUnU1u2rHf0MVJ9+2wKvRcdOf4ucgcdfHiHTZ/VzWu6HsL9gizEqEptl608L7W
	 shHa/zCQTQ3wOBjVBnoXsF4YTRUokEG7on0HiG7xFWV7bYQBPQ9W9GvQUki4zYJDjBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567995;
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
	bh=6PRyzKYRChLybxx/slZDzqOMN+wNtUhSsLJDy+dRQkY=;
	b=rVxVPjqTm90LCzBr9XOjtOmfyB5XtqZ5ZM/JN/qGoEJo/lJ0QxnK3K7N3B9+NsERSHSQ
	 VwAtGh/sYXj/2FI2o2AkSyUo+BA6V0Ft8rEFniV73MQyKIspV+uWgpirqukngdSg9jV6T
	 EW5rcoUUx7WqOOv8F9H4e1AGOHQT56m2zkl8z7vMXtS6OH5Xlmew6lmcd0TajiKMrdw6k
	 2A8DHffbtx3k9SEBM+NLt4PbvZwZJt6f8cV00ds3ajqmYZZssvQdbgiiVLupBK0dtJFk+
	 zmRrudm4Xc7+ngnQhOS33bY/j2mdXSHOvjYHS0exZZQq6zn+6aXVPg32WF9mqwrR0aQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hF5cCVRh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.54
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010054.outbound.protection.outlook.com [52.101.46.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D858606A31F
	for <linux-cxl@vger.kernel.org>; Tue, 29 Dec 2026 18:13:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D858606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hF5cCVRh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dyq9mAXHew4h19rhq7OWMdF9p9sklF7ae17ThUOJ+W/oQIE1txpZnd+M+/okWa6zGxqgYaiNp2Fhgjr70mFxpptl6+NAmMZ6i1CLPUkEYVYtFAGEl+TEvSqQFYyJcMQHZMq3syfdcVvtx94QhzLgKoupuzwyy2nlcgY5cav2Rm8iFw8bFfiGq8TZbVOQ5lrolMUwR+df6eADai+Z1cVu9zYg0TLW/fGL+o73Ll6wgUHaWwlI84/RyGNUX4SqDu6NnAwHxG4dJMQPFKNlSI5RZ0EPfPHNGaUZYIKDo5gPeucERxyidZ7Yi7KoSw3ngnqrORhydXHdxYbh747u9wVW+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6PRyzKYRChLybxx/slZDzqOMN+wNtUhSsLJDy+dRQkY=;
 b=Ws1kxBOYUXn8okzMmNU3bCqH0z++r9gP5EP1YBhQOynEvwOYIuOWjcHGQoHVoPxW9kenyi9lfRFwi2s2hwlYaLbU1DsUz+E9ts2ZaPZVgbPHjUdXshMsnddeQWYtndukXfbYNHpGbRaGpIysLFDCRGNukhHsCgD0uCe1DIX/MTA/uV+G0E4TIpqU/Mez99bCRC/8vCjZIvDMwh+cEfs0u+/C3COts1xLAXRbuXRR7t4MhTwr8rgqftzNCvoXw0r5u6Xfax4Q0G9kaUUm7vpnIqTKb0f5XSdCkjtlvO+aOM54QWEctrkLyo/c3oNAlJKQr8I3EMSkSlb23pOr/F0mVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=valinux.co.jp smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6PRyzKYRChLybxx/slZDzqOMN+wNtUhSsLJDy+dRQkY=;
 b=hF5cCVRhhqbqV8blbLtnxKgvE2YPowfg2AmNulHkUbi++op9rUy9D/Qc6HBb2A0pAVwcxG1Gn+R3569lzdhhy7LDdMg8cLC5zxc5OKpbrOuTOXII3DRw5jt1nv+cHk9yIsR8SkVENZLbTQfn82LCUwVS0PRXYu0NMMYfY726ncOH02NG+kdyvRT/1knMbFUxUsgE+Y5dP2RTmFuPRUH3qsYUC+TdjrzvVVfQjJVtUHoEElIZxyR9HkYp9PNQ82y5/nKDZbAWnBZv2VYLpfTRvSys6vBhTirtAh0/ghojnS448NaUwQmopVbWV8ZuuSvt25ZYgHoC8NzIXJVx2gygQw==
Received: from SJ0P220CA0009.NAMP220.PROD.OUTLOOK.COM (2603:10b6:a03:41b::25)
 by DM6PR12MB4483.namprd12.prod.outlook.com (2603:10b6:5:2a2::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 18:13:07 +0000
Received: from CO1PEPF00018867.namprd03.prod.outlook.com
 (2603:10b6:a03:41b:cafe::71) by SJ0P220CA0009.outlook.office365.com
 (2603:10b6:a03:41b::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 29 Dec 2026 18:13:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CO1PEPF00018867.mail.protection.outlook.com (10.167.249.151) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 18:13:06 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 10:12:49 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 10:12:43 -0800
From: <mhonap@nvidia.com>
To: <ankita@nvidia.com>, <alex@shazbot.org>, <dave@stgolabs.net>,
	<jic23@kernel.org>, <dave.jiang@intel.com>, <alison.schofield@intel.com>,
	<vishal.l.verma@intel.com>
CC: <kjaju@nvidia.com>, <iweiny@kernel.org>, <ming.li@zohomail.com>,
	<icheng@nvidia.com>, <benjamin.cheatham@amd.com>, <alucerop@amd.com>,
	<gourry@gourry.net>, <linux-cxl@vger.kernel.org>, <terry.bowman@amd.com>,
	<kanie@linux.alibaba.com>, <den@valinux.co.jp>, <junjie.cao@intel.com>,
	Manish Honap <mhonap@nvidia.com>
Subject: [PATCH 1/5] cxl/memdev: Unbind the parent only while the memdev is registered
Date: Tue, 29 Dec 2026 23:42:13 +0530
Message-ID: <20261229181217.1604355-2-mhonap@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229181217.1604355-1-mhonap@nvidia.com>
References: <20261229181217.1604355-1-mhonap@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CO1PEPF00018867:EE_|DM6PR12MB4483:EE_
X-MS-Office365-Filtering-Correlation-Id: 2fdfb6ab-73f0-4ff8-dcf7-08df65d76366
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|376014|7416014|82310400026|36860700016|23010399003|1800799024|11063799006|56012099006|261009223027099003|22082099003|18002099003|261022105027099003|261022075727099003|261102123227099003|261028144727099003|261021123027099003|261026140227099003|261026121527099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	WembvNF7wFMwf7yqBFLjpRGgEJL/n55hCWvyt7clw7t7gO+mBMMHN3VyLlpbT9hG9QCBs58CycDoveZud+0ch2+tYtqqGPoK1EkhgXRqtva6h4c5AXhE/NRCpXUWOBAlaZyHYW415JixIyHCExHN6JimfjzxnWWcTqM148AF8O/f4jiBRaU8IMr80xVOElLiObOp9CeFRUjeoQc+iJoa9QB9ilEjA4ML74ugrafHtrrBkDsdb9YRBrDkZiPPXIeRtkHlwHhSo6xgxDF+9kzTzUEWX9HVws4iSYYF+vxAkYns0ngCBfynmutxktmVGZZevsWIm0djEpq4AkjFlDjjXnScqEYuaN4t/4sn0BrZ2IOT8HcVidnNxv5E5e5QNIs44ifK7N34v9Ep8JQyiVj1Ut+FzstpmMXZrhZFLjI12bL7sE48FLJHKNi89l6ACj79hPJpT64SjdWAAZL7wmUq5cdDS8zJYFKB4L2FxmyELvPT/kEHwN/qov1Eys6tcwEWKYcXQ2mrM90FHdrWRto7rtqm1PKKMHKrK2lrqKGs7EtY9jOLXUBwit3rmVmmtws864zqp3DSXo9F0rwyhmxmW4uLb6Es9CJvBzcEC4gN2DY99pbV7itiQDEXxvqK4C1fJa7N1AJoUWGVKl2v3tzeBio6ffZ4P2QnfdO80O+2ic7xKv/m4YooZfs2LSraGbrYf0YmxqHMf1WS0OYk32kV6Q==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(7416014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(261022075727099003)(261102123227099003)(261028144727099003)(261021123027099003)(261026140227099003)(261026121527099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	CuAUB6NMCWNo4xgsRKcjreUqxOIwOhd3jUS6Y0UE4YUfDnn6TXo9NxWOWI+Aj7cZinuUnH073Un2P9H7dP07Tv7MihNZiN+mDCsFGi4oIzC79ySgEsEBvctvRtXi7HajEcRnutyZJZof1t7sF4Sy0ytT3jPRm4ieIqzg0Q6pXfe4u5abGDrCda9iei0njImbm12ugNsNMs4cTrZKL/TNS7s+NFSxWu4DpqGM1/45/nHoY7vKM1pY90yZFJewG2rzRXfhyGJmR8eRHljc89iZUvotwvpdROazrKr8zyH2i2EKfpFJpqiB5BKQ/pF2gaTIehN9HrBlT+DHJduqwhxZMQbJhQbCeyzcl5d/y+ObulFZNdTmBze7DLpM+6ZcS21KCP7bTn7itOGTttmltM8xcbxv3H0ZINBI0WMf1wbGK7YDNpGcsm9sfRo+s2O9OZwg
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 18:13:06.8926
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2fdfb6ab-73f0-4ff8-dcf7-08df65d76366
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF00018867.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4483

From: Manish Honap <mhonap@nvidia.com>

detach_memdev() unbinds the parent driver of a memdev with ->attach when
the endpoint port of the memdev goes away. It runs from a workqueue and
waits for the device lock of the parent, which the driver core holds
during a bind or an unbind. The creator can remove the memdev in that
time.

Commit 29317f8dc6ed ("cxl/mem: Introduce cxl_memdev_attach for
CXL-dependent operation") lets a driver fall back to PCIe-only operation
when CXL setup fails. vfio-pci will be such a driver. The work then
unbinds it right after its bind. After an unbind, the work can unbind
the next driver of the device.

Check under the device lock of the parent that the memdev is still
registered, and unbind the parent driver only then.

A small window remains when the memdev is still registered: the parent
can get another driver before device_release_driver() takes the lock
again.

Fixes: 29317f8dc6ed ("cxl/mem: Introduce cxl_memdev_attach for CXL-dependent operation")
Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/cxl/core/memdev.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/cxl/core/memdev.c b/drivers/cxl/core/memdev.c
index 787988e92965..2f77e6016b91 100644
--- a/drivers/cxl/core/memdev.c
+++ b/drivers/cxl/core/memdev.c
@@ -757,6 +757,12 @@ static void cxl_memdev_unregister(void *_cxlmd)
 	put_device(dev);
 }
 
+static bool cxl_memdev_registered(struct cxl_memdev *cxlmd)
+{
+	guard(device)(cxlmd->dev.parent);
+	return cxlmd->cxlds;
+}
+
 static void detach_memdev(struct work_struct *work)
 {
 	struct cxl_memdev *cxlmd;
@@ -766,12 +772,12 @@ static void detach_memdev(struct work_struct *work)
 	/*
 	 * When the creator of @cxlmd sets ->attach it indicates CXL operation
 	 * is required. In that case, @cxlmd detach escalates to parent device
-	 * detach.
+	 * detach, unless the creator already removed @cxlmd.
 	 */
-	if (cxlmd->attach)
-		device_release_driver(cxlmd->dev.parent);
-	else
+	if (!cxlmd->attach)
 		device_release_driver(&cxlmd->dev);
+	else if (cxl_memdev_registered(cxlmd))
+		device_release_driver(cxlmd->dev.parent);
 	put_device(&cxlmd->dev);
 }
 
-- 
2.53.0

