Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798567997;
	b=ZZD1/bRW4SBiieYxVJ0jN/rmH+AQGuHdHiMWyZmjEpQGlyEdyYtHPchyGn6Iu37+1C6b
	 h5rnk+iWCSLYJoXKhjEWOPSxJp3AsH6s8ukDI7BYxUAF/Ec3PIVie4zZgY8vp8r6veGoV
	 8x9uub4moCtlj5QqngyPXQnrDVxSMVYnAlO6UeBc53JnqhghaFnM5sBp36kst58jFOBhT
	 jNARP3v5H43aWkqyOg9AZrIU/USUnj1lkO7QW2nFhaGKa8tfi5DdcgPPTMRLKSpXPPTti
	 Oy0shOsknTPWWnl3z7IbZDs2kbQ5djhEjrEFIQ3HG/7o9xzXauHdr8sIfyaDzIqBNlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567997;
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
	bh=YooPiO0Td/iURxoAkTKjcIKm+wjrDeYoQUjHt1Z+tGw=;
	b=jyid+FT2TavsV65uyTqKl4+vrOfm8WcaEJxXi31RkPMCjYexkrlRXpvtNueKVGbGUL4R
	 68bonRs8upOkSpm3FWIZL+Bvw4ZPzgAuaR+adJQaK8m3SsPP3FhDOX+1PGdgRMDlJnzGf
	 8o1aJTHr5WyNXoLXd61D2bqOeNuvQVZUoBcxDqaJrkAz/SRjpcTMcwmV84y2bUGljQT0a
	 ttR9Gmwl5gxomjNUJj+J0W3mFcY6h6lzLuweXlp5RMPGneKWR6YcWYTnXAQeCB5fVJJfk
	 tkU2bnO4TexfAaCXapHuVjInABT3+GeO1f49gW2VIFFWtGEgoM75hEsgsGEb3YcrQ7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XsFAX9KL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.38
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010038.outbound.protection.outlook.com [52.101.85.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D027606A31F
	for <linux-cxl@vger.kernel.org>; Tue, 29 Dec 2026 18:13:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D027606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XsFAX9KL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JbcA+FBHzw8KKWAlRaFdSA8xJK5zLA0/9r30UtAraYzFsbp4d856dsXZJPAgBrxkHGYxZ7brmxqGDf7gM4nu4BnREYn+FQTfpFWhh0G/qRcEC4fzlOrV/TqhaFtdf4ZvgbmyAxhSPhA3KZ6aYwk8mkLXRUWJ4GrzV7DR/dloewYzmHZdWvVXkRd+U/poQGpcxXWLoCgMe7zHrrGExUshmFDpXqqBOh7KIqW8FVQNj1CFJzxtuoAXiz/UuUNW5noYyIaJjsFdFOr00AzqU4/eSfYRqAJQ901pLzMyYf3yEujqdw5Mfn0H3nDk69XkGK1y9zDrHryn4kLU6oj9maoIkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YooPiO0Td/iURxoAkTKjcIKm+wjrDeYoQUjHt1Z+tGw=;
 b=w60k5gQo3h9oc4z2w8gXk694l22BtWfVo2UwHIGhs7Pfv0k2M37iJmYJOto3SzYosuchCxo346UGUzOv6aw4pFTtzwnCaHQpdCe8yUlq54ADpsVunipdiefK/dmfSoJBg9S7hYgmFmGtiUJqj5y/lA8H8GY8ywRe2gd1spnzJSXX0MfUPN4HEoEofCZd1l69HoRgPaKLta9vkFjS0KfnSbAkFCPa9BlzO69uRUB3Ww6xXmsPCclwnnlWjjBbuck34GLQ+tYvX5ZqylJNs58SJ8ar6RzmWxVoZEnrvqGZgYeqkOUVtz//e31yFK9pmGtDmuaGnqIwsMd+okQACuo1fA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=valinux.co.jp smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YooPiO0Td/iURxoAkTKjcIKm+wjrDeYoQUjHt1Z+tGw=;
 b=XsFAX9KLfJHo6u/nYjXVoMhdg4l1DkIARBMe+9dYMGJIfnMheFYEjulQmUQwDVHDi9UqrrXkn5In2LYt9IaIiyoSIlok2ngo1y+csQG3s0hk7XKeUTUgo+/BPi2VZIMp2lSKhxwFnvt3n1n70yJBazSZRQ0m7aRXg6ux/Ppwt4XtWGBvbNfYcS8L0SpKTsKHGkzyWH5ZfTlCUfI+dbDMLh0Ukv4COemI8NogTn2+FOmOTdlRO8VQICazgVg7LJ7lGHJ/v0C2TlCeiLW/n8rR6wMW1F+mMn2Wnu4LFokkSvQ/nPOE/aJZT8VkWanXBuuOqgLXdWGRJxh5Wm+TusJ5dQ==
Received: from BY5PR16CA0015.namprd16.prod.outlook.com (2603:10b6:a03:1a0::21)
 by LV8PR12MB9182.namprd12.prod.outlook.com (2603:10b6:408:192::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Tue, 29 Dec
 2026 18:13:11 +0000
Received: from SJ1PEPF000037AF.namprd03.prod.outlook.com
 (2603:10b6:a03:1a0:cafe::40) by BY5PR16CA0015.outlook.office365.com
 (2603:10b6:a03:1a0::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend Transport; Tue, 29
 Dec 2026 18:13:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 SJ1PEPF000037AF.mail.protection.outlook.com (10.167.244.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 18:13:10 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 10:12:56 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 10:12:50 -0800
From: <mhonap@nvidia.com>
To: <ankita@nvidia.com>, <alex@shazbot.org>, <dave@stgolabs.net>,
	<jic23@kernel.org>, <dave.jiang@intel.com>, <alison.schofield@intel.com>,
	<vishal.l.verma@intel.com>
CC: <kjaju@nvidia.com>, <iweiny@kernel.org>, <ming.li@zohomail.com>,
	<icheng@nvidia.com>, <benjamin.cheatham@amd.com>, <alucerop@amd.com>,
	<gourry@gourry.net>, <linux-cxl@vger.kernel.org>, <terry.bowman@amd.com>,
	<kanie@linux.alibaba.com>, <den@valinux.co.jp>, <junjie.cao@intel.com>,
	Manish Honap <mhonap@nvidia.com>
Subject: [PATCH 2/5] cxl/test: Let the mock accelerator go on without its memdev
Date: Tue, 29 Dec 2026 23:42:14 +0530
Message-ID: <20261229181217.1604355-3-mhonap@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037AF:EE_|LV8PR12MB9182:EE_
X-MS-Office365-Filtering-Correlation-Id: 33751b9a-c9e3-4427-1926-08df65d765bc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|7416014|82310400026|261223233116899003|18002099003|22082099003|10067099003|261022075727099003|261022105027099003|261009223027099003|261021121427099003|261102123227099003|261026140227099003|261028144727099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	V0q15KjII18137Rc2E4Y7XqdoJsQVcKn+8cPeh90w9euQjKK+WKBbufOV4FIUyFZf3J9yIHGMckntlfgxVeiGYvyh6h+/hYtZhFN4Zky9E7FXMwnKGL9OdwdZJr+2+FL7h6RxdDpaGzpPv7tvTHTA7MQMG07JhiGbzUiqBPLacrR20Pq/TLz4gQ8BN8Uir13eul/d+blt2YNsGMsHYy9RX4puUauPdEJOznr8viEkpoF+7Nnl6OBYiAN19WQjHDDVwPpqvO7XJS1fB1w7XD3FfSQfugWizazi4mDC4kq9ijYXDtxkgyAKTo+3sZ0aJ05y/p5y5tAFYClvy/TkYp3J/qPwvbjHlRRg5wlbZNz1RsyvqlY9TXOCSMeHLPmiCdS1zmIiYIBRQm7veMCSRjXC73W1byc+PpPgUSm8SmszZEq+pE61L5WeU4lluHV/2xDFkAsQJlV6dx6rh8bAXpQsjAK6MWcTluoymyrz/DVdayRuhC+aGWY3EPZOakp9CqFjWALeFH5dnmYzQwt8PP0ldpsXi9HFgKEykMJoefU2/3nCQxIEzaT/5zKZY80hPqkfoQJZ3wj+omSejU/adST/AAkBNep16o7gzmz8jBVxFxsozC6JkVQ/r0iQWELnKyjBBZY5CoprLxejNZFCGhTZ8hXLHqq+DKN7TYu6XDAlNQw9aEJCGPLNbI8M22XLd+8mu052RWuFLnOwXZFc36cyg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(7416014)(82310400026)(261223233116899003)(18002099003)(22082099003)(10067099003)(261022075727099003)(261022105027099003)(261009223027099003)(261021121427099003)(261102123227099003)(261026140227099003)(261028144727099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	VRiysAnYeokDIWVW/Nj+0wxsB4PTiw06hxbcS0Q2LTNu4qQBXwIWoV/u0ujieby+rUzHGvmEr6q1ipqPNc0Um4H0AnhqBmWi6BrORtjFQZvylHQxNTkoCNkXVxQGunMRcDi6Q+qBYATEsDVXPhrhBjZovE2YWRb4audxSWK6CSgCCroijDUrcDlvPbQxfusBW6iqW6dYTvl9w1SyzQj3le8irNzyrtFBv1kNSAFt4t1tB5G0wBiSQCntCYIy+OBKvMxVMtbl4XxO/HN4/uRpHXfdJOC3NBQB/hR8n3k80oHFMfdW55oGW535wtStbABSoCONzJFPMNDAOToWQ6OJJ65H2IeuqUkkV0Mx67RQ1a4x3xAL4Yizxpjny09l7KiknOJ3y6oN4XxkbV9Px59tjwpbvC2rN2vLezfLZdobUByTFr0+t8kDcOEQJm2rDbPQ
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 18:13:10.8263
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 33751b9a-c9e3-4427-1926-08df65d765bc
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037AF.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9182

From: Manish Honap <mhonap@nvidia.com>

A driver can stay bound after it removes the memdev that it created, for
example because it also works without CXL. detach_memdev() used to
unbind such a driver. cxl_test needs a test for this case.

Add the drop_memdev parameter to the mock accelerator. When it is set,
probe removes the memdev again and returns success.

To run the test, load cxl_mock_accel with drop_memdev=1, then cxl_test
with type2_test=1, and write 1 to /sys/bus/cxl/flush. The platform
device cxl_type2_accel.0 keeps its driver. Before the fix in
detach_memdev(), it lost the driver.

Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 tools/testing/cxl/test/accel.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/tools/testing/cxl/test/accel.c b/tools/testing/cxl/test/accel.c
index 8e6f4687ca02..3a67f1bc1d4d 100644
--- a/tools/testing/cxl/test/accel.c
+++ b/tools/testing/cxl/test/accel.c
@@ -8,6 +8,10 @@
 #include <cxl/mailbox.h>
 #include <cxlmem.h>
 
+static bool drop_memdev;
+module_param(drop_memdev, bool, 0644);
+MODULE_PARM_DESC(drop_memdev, "Remove the memdev in probe and stay bound");
+
 struct mock_cxl_accel {
 	struct cxl_dev_state cxlds;
 	struct cxl_memdev *cxlmd;
@@ -20,8 +24,15 @@ static int cxl_mock_accel_probe(struct platform_device *pdev)
 	struct cxl_dev_state *cxlds;
 	struct cxl_memdev *cxlmd;
 	struct range mock_range;
+	void *grp = NULL;
 	int rc;
 
+	if (drop_memdev) {
+		grp = devres_open_group(dev, NULL, GFP_KERNEL);
+		if (!grp)
+			return -ENOMEM;
+	}
+
 	cxl_accel = devm_cxl_dev_state_create(&pdev->dev, CXL_DEVTYPE_DEVMEM,
 					      pdev->id + 1, 0,
 					      struct mock_cxl_accel, cxlds,
@@ -42,6 +53,9 @@ static int cxl_mock_accel_probe(struct platform_device *pdev)
 
 	dev_dbg(dev, "Probed mock accelerator with range %pra\n", &mock_range);
 
+	if (grp)
+		devres_release_group(dev, grp);
+
 	return 0;
 }
 
-- 
2.53.0

