Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798568005;
	b=VllHXxlOqAF+rAshl+/1wIgdv6DTiQkkwOvLeLPNQPRysUxgLrkUOg4Mn2pCIpNWODih
	 cXFKkYy7ZVmy+BvTlMpiofpuyZ45jREWZcWeuxVd9o+ui9qv9id2snQaSBgbAzyh94JdM
	 sHwQriQW7obJ9YPOGW7Dvza5naUvU3+TxyK6r7d0CoJ7aSWlehiMhfcLd98fdMAd4HY9R
	 iANY2PwvHNrURxrx9FgHInMVbquWI0kWaeMNaN+JJ7ce4dKkX3P+wH1xn96Kh9u9ENHQI
	 JQ8hHNOLfDZ24NCcMdrCQsOy3jXNOoc26YRbvn/CppkLERnVgNp4Wicc+43PsrbDVCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798568005;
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
	bh=DcTkrZf8Plo/Bkdv6DGBKBzth77stGQ93e9gw8KtT6s=;
	b=TB2x+h43rcXL8ltE9oKILJ30HAp2itp+swOEI7nv57Ni1/p2zFpHRBT5ZND2LhbhnGoC
	 fTqR+Y9DGk1q1pdUudpu/mtg9HV9/jBW6R3pzfj+/wiX7ZhWezL+/47oBmjwa1hO+WEGd
	 MJiglZuN8Mc7eV3NY0dRftylcTHcJq/Csi7y9FbX2pWlZgTI9SHtr2viKGlryk1M14VXl
	 d3qcMqO6MSBrzVQ6To0n8z3TpYa8Yswcb+mN34cKZ37w628R+27PyrlQnWfEx4GXmHBnu
	 hGF55z7mYQMtxDUrAO7KZhc4IGVzstxJwxLYq5786Gl9Q4aNz7ZYMjTxWyIR/FUhTPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cnlKGbwK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.52
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013052.outbound.protection.outlook.com [40.93.196.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1CE7606A31F
	for <linux-cxl@vger.kernel.org>; Tue, 29 Dec 2026 18:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1CE7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cnlKGbwK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xN5CyCF5YeJN76e5YrRxRci66h4Jgycw67e7JMWX0JIrIuhYKvHe4H5Q6/F8v4N1FF0STdAAr7KlBrdbj/qb1iG4LHEzUY5+AGUQSZYGP3sa4MrNW8NwN+q7OWzq52kEEKi59UapAEZ7Q+B64sWYqa0e3nRuOrtpcDrRXAUCBC0FH/qZvxKHwUADU+EGBqansQIzH9gKz1vht6WD3DyG2HmVobtT1KZ+yx3yjibX2ieTVBCwU+2ATk72pwWY16QBw37l5xciwM8UtqVghxY55qkmMq12SZ0uFXi0NSzRk/Q5ESGDJdmbkNJoWu4AiLPkcDFhX+r5u59XMdBH9JJeEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DcTkrZf8Plo/Bkdv6DGBKBzth77stGQ93e9gw8KtT6s=;
 b=wxvK8/VzV62S7HH5vGZMCkZjQgkb8kW/mUznmBdG3UldvwKuNXbvMMc3mF6STk2+U9QUX8sLw6FzylnPVHdqMFl2nZRwYhLWheyIDtdi2EYZJNvsFJjem+PUxDiPZ34nP6236+pbC8gVqel6qFOZ/ZiknezCUb6JI7/XsEP9apfwm8LXLch/6BzCR48yriwXC+BkeaEG5Z+xRHikfzpWrAgvOYqyz0kiOVtu+TuG9zJEf6EhIDIQf+RvDPAuKCvB+zJm2qqpVAe/SWfAqTpbDymX5/pFBJZ9ykMneygfy53+diEd+lIv6KFZKy4jddCVgMyJICAE4mjmjYiqNyFb4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=valinux.co.jp smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DcTkrZf8Plo/Bkdv6DGBKBzth77stGQ93e9gw8KtT6s=;
 b=cnlKGbwKiV3HwG/ZXxV5wl3b2UM0AMMdw+UOe8OsiW80Cmw4VBN+ooeL5J3oTCYjZzLSh0Ype4qIudygJuiPmZbBWtHS6wqRTzG5cbQkzJSuW8Dhwu5CREygBhkxdVU9lhc0rtgeJdSesZ++HhBvGemtZ0CszgKjzyYM865LXof2RO1ruIUAOymo1VqRYWJ4W8yD8Chh0p4A2A1AXSOWcWwym5WlPbqPeIPQkDS4bXrV7UxkoNRa4nIz3UQaOYBK2mZV3Jtd1mgu+S1Ttsv2kdAFnyN6xeYRiQn9uM3SMXFF2URY/QcZG/fk9fcUqzFJiimfsNBSC9HyR/PLPoWP7w==
Received: from MW4PR04CA0366.namprd04.prod.outlook.com (2603:10b6:303:81::11)
 by LV2PR12MB5800.namprd12.prod.outlook.com (2603:10b6:408:178::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 18:13:20 +0000
Received: from SJ1PEPF000037AA.namprd03.prod.outlook.com
 (2603:10b6:303:81:cafe::9e) by MW4PR04CA0366.outlook.office365.com
 (2603:10b6:303:81::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend Transport; Tue, 29
 Dec 2026 18:13:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 SJ1PEPF000037AA.mail.protection.outlook.com (10.167.244.184) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 18:13:19 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 10:13:03 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 10:12:56 -0800
From: <mhonap@nvidia.com>
To: <ankita@nvidia.com>, <alex@shazbot.org>, <dave@stgolabs.net>,
	<jic23@kernel.org>, <dave.jiang@intel.com>, <alison.schofield@intel.com>,
	<vishal.l.verma@intel.com>
CC: <kjaju@nvidia.com>, <iweiny@kernel.org>, <ming.li@zohomail.com>,
	<icheng@nvidia.com>, <benjamin.cheatham@amd.com>, <alucerop@amd.com>,
	<gourry@gourry.net>, <linux-cxl@vger.kernel.org>, <terry.bowman@amd.com>,
	<kanie@linux.alibaba.com>, <den@valinux.co.jp>, <junjie.cao@intel.com>,
	Manish Honap <mhonap@nvidia.com>
Subject: [PATCH 3/5] cxl: Wait for active memory without the memdev registers
Date: Tue, 29 Dec 2026 23:42:15 +0530
Message-ID: <20261229181217.1604355-4-mhonap@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037AA:EE_|LV2PR12MB5800:EE_
X-MS-Office365-Filtering-Correlation-Id: 969d97ee-1eb5-47a5-982f-08df65d76b24
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|7416014|82310400026|376014|23010399003|261223233116899003|22082099003|18002099003|261026121527099003|10067099003|261028144727099003|261022105027099003|261009223027099003|261021123027099003|261102123227099003|261021121427099003|261102130727099003|261026140227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	CK+6V5Pyxqx/dd21hK7OgJKJtz/kCNTleeM0hhd1+e96yIOjF1m/51wdbP6uEzufWTjiwSQJuS2F0FQfcpX2EJzQNZaXWvVGLxDvNyQ1FGfNDy49IwZ5rw0CXbAuKmk7HTADDH1JYuTn5XcJDEW5Xwl5OlBySdv0XUXQ2xFQkUtYbnNrEo+f7dAaKWdwdI52oFL6yntGspycAo+h/dt8HZxF/expKS9kM9mhY7NV6XCZEvgKGX93fsp/pARmGlsVynLcM0UUwXHcRhDXHm/e/CBFsUh+p9fRVvChqvQY3zjREa5AqFjyXUSGUHRZE0tDUx5t72l+brm4qMV4YrtIgfTl3rr5rOEcpT69k2xbMmdmDRKr3EJfawyhCNtdQeet4NSOct+AgI3Wpppo0arsN5hBcKw+JV77CXxsEREYyVv/Cu8oFRmy4gmD7whPYNpcs8DQt5YFAx7xBWLw+723+R2XUKucTrLOSsxp9a1Mgea4xP9R5Uz2hxydqJjvdPggw9NnUpe1jQDiIPl0/jKRxS/kRHIQoGA+wwWZ54wT8HjB+rBrGt6GpYhwDsaHEYwX0iW8XIQULUBcxHswDVeMvStDfapcIEr6CHQBYlM90Uzc/i2/+rBf/c50Y8so+++TDpI++lu7TLf1aHPYPHxiynZ7euiuLQP9Yv9DJ6o49EMvyIcty1NOAleVdDbttZzySP+q9lTKu/VQHd/lfgNMVg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(7416014)(82310400026)(376014)(23010399003)(261223233116899003)(22082099003)(18002099003)(261026121527099003)(10067099003)(261028144727099003)(261022105027099003)(261009223027099003)(261021123027099003)(261102123227099003)(261021121427099003)(261102130727099003)(261026140227099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	dZRdoIr7kheA+68Jm02MAez5bVxKIKCTQEYPayu07+fPJu9nuh4uOB63jZ75Sj6ZErKhwltPvUAoe1esHtvLFbR12G2ZIz0YeDd1dIXrDkjKBvRf2NIspKD/z+/8CCtvdjT2OcCN2SUy0Ui+uLpoRXaV69ZoQ8Gkv/3SEP26C8wYPIICR/OPjvFUH9HuTjIlFlpa5tAt0PEHksMwXs9yUVJf3tmoY7uRRn8lGvXbRVYvX5Pxrbq7xihMaTADbGlAposMage8NAdci7YVpj2vdvwVIGYtEIkjOc1TFwf8ctQI3lXan9rFtf1KbVp6Wjzu9UawZdhZo3JgzM6N/zwoG789I+wouiEYzPMai5AtECuQiHZe0x4dFDv00pKohPsdbG2sLLXwNYNLJU1Af8CP+tbLik4q4XN1rjiF8XcyESpx3EfTuA/xCnNGXQnhACOJ
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 18:13:19.9492
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 969d97ee-1eb5-47a5-982f-08df65d76b24
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037AA.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5800

From: Manish Honap <mhonap@nvidia.com>

cxl_await_media_ready() waits until the device reports its memory active
(Memory_Active, CXL r4.0 sec 8.1.3.8.2). It then reads the Memory Device
Status register. On a device without the memdev registers, regs.memdev
is NULL and this read faults.

Move the wait for Memory_Active to cxl_await_range_active(), and export
it for vfio-cxl. vfio-cxl supports devices without the memdev registers.
It waits before it creates the memdev, and each time before it opens the
device memory to the user. cxl_await_media_ready() calls the new
function.

When the device stops responding, a config read returns all ones, and
Memory_Active looks set. cxl_await_media_ready() then fails on the
status register, which the new function does not read. Return -ENODEV
when the read of Memory_Active returns all ones. For cxl_pci only the
logged error code changes.

Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/cxl/core/pci.c | 35 ++++++++++++++++++++++++++++++-----
 include/cxl/cxl.h      |  1 +
 2 files changed, 31 insertions(+), 5 deletions(-)

diff --git a/drivers/cxl/core/pci.c b/drivers/cxl/core/pci.c
index 125abb36df7f..86696dd61d48 100644
--- a/drivers/cxl/core/pci.c
+++ b/drivers/cxl/core/pci.c
@@ -126,6 +126,9 @@ static int cxl_dvsec_mem_range_active(struct cxl_dev_state *cxlds, int id)
 		if (rc)
 			return pcibios_err_to_errno(rc);
 
+		if (PCI_POSSIBLE_ERROR(temp))
+			return -ENODEV;
+
 		active = FIELD_GET(PCI_DVSEC_CXL_MEM_ACTIVE, temp);
 		if (active)
 			break;
@@ -142,16 +145,21 @@ static int cxl_dvsec_mem_range_active(struct cxl_dev_state *cxlds, int id)
 	return 0;
 }
 
-/*
- * Wait up to @media_ready_timeout for the device to report memory
- * active.
+/**
+ * cxl_await_range_active() - wait for the device memory to be active
+ * @cxlds: CXL device state of a PCI device
+ *
+ * Wait for Memory_Info_Valid and Memory_Active of every range in the CXL
+ * Device DVSEC (CXL r4.0 sec 8.1.3.8.2).
+ *
+ * Return: 0 when the memory is active, -ETIMEDOUT on a timeout, -ENODEV when
+ * the device does not respond, or the error of a config read.
  */
-int cxl_await_media_ready(struct cxl_dev_state *cxlds)
+int cxl_await_range_active(struct cxl_dev_state *cxlds)
 {
 	struct pci_dev *pdev = to_pci_dev(cxlds->dev);
 	int d = cxlds->cxl_dvsec;
 	int rc, i, hdm_count;
-	u64 md_status;
 	u16 cap;
 
 	rc = pci_read_config_word(pdev,
@@ -172,6 +180,23 @@ int cxl_await_media_ready(struct cxl_dev_state *cxlds)
 			return rc;
 	}
 
+	return 0;
+}
+EXPORT_SYMBOL_NS_GPL(cxl_await_range_active, "CXL");
+
+/*
+ * Wait up to @media_ready_timeout for the device to report memory
+ * active.
+ */
+int cxl_await_media_ready(struct cxl_dev_state *cxlds)
+{
+	u64 md_status;
+	int rc;
+
+	rc = cxl_await_range_active(cxlds);
+	if (rc)
+		return rc;
+
 	md_status = readq(cxlds->regs.memdev + CXLMDEV_STATUS_OFFSET);
 	if (!CXLMDEV_READY(md_status))
 		return -EIO;
diff --git a/include/cxl/cxl.h b/include/cxl/cxl.h
index 1c04a7823f64..8163002f9b16 100644
--- a/include/cxl/cxl.h
+++ b/include/cxl/cxl.h
@@ -255,4 +255,5 @@ struct cxl_memdev *devm_cxl_probe_mem(struct cxl_dev_state *cxlds,
 				      struct range *range);
 
 int cxl_set_capacity(struct cxl_dev_state *cxlds, u64 capacity);
+int cxl_await_range_active(struct cxl_dev_state *cxlds);
 #endif /* __CXL_CXL_H__ */
-- 
2.53.0

