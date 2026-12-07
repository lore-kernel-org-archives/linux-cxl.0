Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796628949;
	b=mIu9as6IB1Uwhq7ASYX6yTo4a/7PB+6kxoNPbRZeq8AA8HZLh9ptKDz3XFa+c5qWowJ7
	 QmvfuKd84n8pExQI/ne7ar5u7apF3WufzAEsOSfoB1sSsBKfhJ2+4cZN2W+QtMpOkwceR
	 3PxHZkxY1fXArzDFSExwb6p9ViCIhJlAyP6mcLXR+nX0PItg7G/11tP2DjeRO+o55cmr9
	 BzJKCDKcuLmtRySv61xNpX3fS9mhwc/PkJuHc005JEeomIPT0/04a3xnsdsiodXEieT0e
	 efFJ5xtFgPUTOggQ1dcaHLUW8puHWDZCzVhKQ+/uwLtXSfyA8DSXMooDq47SucznQsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628949;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ICtzU/NhNUcPEOWD9c1cAiHYYO6hx7k/HpXcBgJvkvY=;
	b=NjmvKOiVHqiWWVq8eo5BNXbPAFm5I/k6PxCTnn41tkWN7sz9xNgzEf5WTzOzsiBGgjq5
	 Ea/tEs4ofqgmMJ7YA1YqxmcjmCfefudLmcpf1qFmbxE+AEl60Ad6mZFlOO+P1LZNIqq8u
	 1eHFjFaDPywJfv5Gy8ky8j7ZZ8BRFwbuXKul8LuG/0hwo//dFp/YYhW7pzV4AXc1oAJlS
	 n8we6LhE8wtekhB71ByVpoAnFApr+8W3Z+QVQRsKMdtvovEe0j6RCnoEFMWKUCN0kMpr7
	 R2nPWeemMN4imNVy+eZrTDnNiFomb/nMJ5IZezqrEM3aIEJgNBafE3vNRK5qgYzltcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rpk0IJrH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.31
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010031.outbound.protection.outlook.com [52.101.61.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55799606A324;
	Mon,  7 Dec 2026 07:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55799606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rpk0IJrH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RsxBGOlhhsH/dwd+a89wMS0OAc1vRAc40Yt3zP389Rx+GI1HbJ/SoQLDwHMsAL9XSGPjJDWjMj36ZixF+mrNKBnh6+yXDTm1YXqSTF9Bln1953NqCcbbCN+1T3RLLmqiVOn0tnlS0ZPLhP2qRNtFOoX8TVSAgFL8zUSR2hEV0tvsEstklKcSgW1VohqNXh/+cNvriqY7nLa2NrON3x+UA8C1clrw7TUnOiH1pXgs3Iha7pWMBgWFFy84fGuaF0pmJaIWhccsf7zjIjRuN190slm86LX/VDVlV73XoIkSEBossg9X4wQ49J7r7H2nVney0Kupm3l7O7pFOSS3IqIkyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ICtzU/NhNUcPEOWD9c1cAiHYYO6hx7k/HpXcBgJvkvY=;
 b=KVj8erT+CjmS5SJofrtYmmN5zUQipi4QNsdS+lni5eslnj8sPeTz92QGY9juNwyL9RI5C9wdBHS7teQbpohM0KfRCIMtqBpjbE68YYIVdb2ZkxLfupH7pe76OO7gM0qoVcIZMW6mJRFX4djoI1+VOaq1xq/HNQbHvrlQaiBpUMSVGIn+hh+l9rtuG4JBjFTibepfxPCwp27hfxarkbTGBQPfrwYPLvDqGEhabpcuYZ4hzO2URH+sF63PJZjdF0/36XlH2nio37Qr44ng9nKUK0rNQ/A4XW1jDqZUQgNwm1naCmrr3ZR5ALuENp9EIRkOy2fbJQdoJ+rec0apMM4sIw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ICtzU/NhNUcPEOWD9c1cAiHYYO6hx7k/HpXcBgJvkvY=;
 b=rpk0IJrH1N8+CpMtXYhVnTgJEGn0wjQTbzv0cu4RYULQfcMVj50H/1DhnHscMLGiDBXizUYLFayXNHHPMbLt5HWUxgKlC2eMTVizseO0ogm/pT+y3e4kAsjTgYjfG1PyGRl0TNL2aWGxMk4FYCcrTnmEI4QWPr5sC7J/XBEY1WfrhHt4YxsPMkd18O5GIVP+1fcvsOoGflITTL0Q+3MORbiPKXs9kqhfUT6bgIdKDXzewHTnbBK8qHfErEKpx8pqOfMFA4CSWWYFmP/WVc3uhPAz9n0vyMlsBUi631RXN3pVvgaxpAHPMj8+Rz63XMQohClwPQ9ar6cXuFpUrgzszg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by PH7PR12MB6441.namprd12.prod.outlook.com
 (2603:10b6:510:1fb::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 07:35:45 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 07:35:45 +0000
From: Richard Cheng <icheng@nvidia.com>
To: dave@stgolabs.net,
	jic23@kernel.org,
	dave.jiang@intel.com,
	alison.schofield@intel.com,
	vishal.l.verma@intel.com
Cc: iweiny@kernel.org,
	ming.li@zohomail.com,
	icheng@nvidia.com,
	linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kaihengf@nvidia.com,
	kobak@nvidia.com,
	newtonl@nvidia.com,
	kristinc@nvidia.com,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: [PATCH v11 2/4] cxl/region: Don't leak tolerated RAM -EFAULT from unmapped poison scan
Date: Mon,  7 Dec 2026 15:35:17 +0800
Message-ID: <20261207073519.66191-3-icheng@nvidia.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261207073519.66191-1-icheng@nvidia.com>
References: <20261207073519.66191-1-icheng@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR02CA0010.apcprd02.prod.outlook.com
 (2603:1096:4:295::19) To LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR12MB903269:EE_|PH7PR12MB6441:EE_
X-MS-Office365-Filtering-Correlation-Id: c0a83106-dd19-4e0a-b81e-08df5434b454
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|7416014|23010399003|376014|18002099003|22082099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	Ay5dAuWX1R++qPZf3seLd2MX9EOahyzBajD2y8s1B6ZJ15I7Oj+DLPQV/7VIrzGo7FQnIgU9EquHMJr4OLsQkOx6xJmTcvcUEPlAutxOrzwvkR2pSRLGloqme6s/mBysPhKehByW69os1WPmDjHGMB8GFAyLfoZIc8U39KV8KPlXGlA6jceHsNncuSId4CrPxA3Wm01ZOH9sDAb2lWHUhcvJ5ez2ELacFvD0hxP/yPt6iExQPLY2KltqUOL/RUBku/3Mvz4xTLsI0IP82vr9d8+i33yw2b2sRTGrGjbW737dE++23fHOB79qCMsT0i3nLk5qm6ajVKmG5NLlV+ded6NKeprCKDrqNn3el3Whk47je41s7qgc5MkFtUyjG8G1M54HQv/QmsX1jhNVP548QpZ2o+hXDSi6KLNk2FJJkOuVWhWxitr/sP47pWuLc+05QlEJptcIB1rHgpzdisX7HkBGrKs7+/FpHyyGEgUABesiDXhzvk93k7rFX/xUo2CKaSs4Vp+xeaqI6yKMuek7ps/9tJ+iqvhqfAGnmJmlU7qhkdQfLb+btmkDSm7BM7x7jgIgQb8TedqPVd5yb/Kkpn69h0MnaAL1boAhSGYT0Zj/qbTl/c1l8gw9gnG4IL95gZf6VNdIr2m0gbfdoBagkKkRuzagzsFDhUAl1YmOnKI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(7416014)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?FFFcB5aG4ystqWgs0MY+aTxYCLYBeWmgkLkQ4KgU1zDoL+dn8KU03U0mSCT3?=
 =?us-ascii?Q?f/1RPvPV+e8nluwrf6TWKx7jPIPAxIofCEdADc2Fxq4ZCwpzsnd/AldCj8eu?=
 =?us-ascii?Q?gQbMFB32TShrnzfy+AgFKChjsp+a/T0Ni59qPxL953QanqYBUEjvvOEv3Ftp?=
 =?us-ascii?Q?xUET5lkvB+EWRVS5EGBBL3bt9te1yvkidYv7nH63YWzggZK6AGCIJ27/CRBp?=
 =?us-ascii?Q?JD4wfJFscL4nuKhBMMly+KWINukQTVgACZbM1b98TJDK1yxXLIxmlEnQvcGd?=
 =?us-ascii?Q?h9wz6GbR+JGr15SGzyUB2M3SVvdWOvNaHXg+JgA2S9ENR/tBlAfYgSVSqG2v?=
 =?us-ascii?Q?R8c7+ynCCKJSONt7m9WWN8Fd/puP971fEdCldzB0BJFtPJyGgYqzAWIDI+rA?=
 =?us-ascii?Q?6485COORE5jhW8NNMiGfKH3H/dQmqB1KVTHxvboD49WbUWuuo1SItMSvh/d+?=
 =?us-ascii?Q?ySGLQ/iL7O2KZ/pRh+yI5bvGSNBYTBqjpQI1kr1dfIzSmyMcI5QQLtLj9wgC?=
 =?us-ascii?Q?nmoPdwRYbz2JP7i2DGjM5pQJ2DLaPXXZIv+iAD7Vf+LgzR0uG+HS77vv3O4o?=
 =?us-ascii?Q?yu9aMSNTy+FF8ZcqZNY2PPVm7yQ+Y49erBKzi4ApvGmXATjUZdNn1y/hczGF?=
 =?us-ascii?Q?a4JxKYfafAkpmiBochN+2USOBGQiRAAIv2QY3qf5dpbZldAUeKVlvTm8AokJ?=
 =?us-ascii?Q?E8OzACTVVIwVC9zAK92Sxm4dgwY6xcl2NGWMpjPCsEbRHqoiCt7xfEchK8zw?=
 =?us-ascii?Q?cyoMm82zIzrWRNmhHS+t8Nk3nvBZt4ifQbYha4aYDYaUaH3YzCD6W3YG2Z4Y?=
 =?us-ascii?Q?/Kd/iaWEZKlm4E2PTzC/vpm+mwXQwY5ymRQrEc9zxI0kyQbCy9hTkTaNTMsM?=
 =?us-ascii?Q?AatkizusWP4X4AwWchJ2fw+81lwv/VPGiQaAXBBf7ELRNYAv7Gklnpr9Bpck?=
 =?us-ascii?Q?AitmbgbROhd9L5gl7oOlW4ennClp3Zgpzy8rSEsob6Id53qspdkpxPcK/PV7?=
 =?us-ascii?Q?4eyCB8RwaNJt60fALK3vKMpkD464ChIZY+4oa4iOjqxk7NACMR2rkAsw/N+V?=
 =?us-ascii?Q?LiIkFyjNWlFqu8Whf5Wk8M3QAc80IcoJhKBM9ft8Ar095B/h3S+VQ4ZzrDUu?=
 =?us-ascii?Q?ZikXZL+Xy2KlVPQFwLqNlGRf8MkG6DzI+CTrSV45WLYXTurEyOb7+7W9ZVou?=
 =?us-ascii?Q?7aiR3Bwpoo2zJqi3QsEGwiRWgVNRG+UJwgfVPTPSnCSmU/rlEQPG8/li97sl?=
 =?us-ascii?Q?nXyRSR/RzaqDkZB7lxhy1/gBT+JSIY4DxQ84IEdWadmPqjgVFySJi6kW8y05?=
 =?us-ascii?Q?YJ0KNj/sZ8cWIIFQq0/rC1v8O4gkHHb4XoV6aC1hke2JxiFhZ85X47yieiNr?=
 =?us-ascii?Q?BdcQ10YEnkNu09VLLUOc7jg6iwulssOjpy1fNqS5JfulHyaac2K1hLyvyQkr?=
 =?us-ascii?Q?ac2oTgJbEWbj0FKF24FEHHVx7eA/o/3b9yCLKVz0YW7CS3AyZqy9wFBlrPMR?=
 =?us-ascii?Q?ZshXzqB7sfkVQOX7vu8ix8wxsZBdULvIqk2aZT5UVOQG5KnCVx3dBPs8z9GT?=
 =?us-ascii?Q?UQwct/xYpzmqRCxUMuiLICtQ9p08QhplBSBmS7HwZhkPMi2dJcthi62NS0bW?=
 =?us-ascii?Q?EMQHXaJmhIk+pETFcm5Jk9fJzPQ2rhcZosoxOh38jPZEROhucFYbincg3JWa?=
 =?us-ascii?Q?rV1aPByxOYFOkS/v5Lzexk5cVAMMEN3cPkZpRAo30G5F11eejfNQGA2G1u44?=
 =?us-ascii?Q?r1p/SidmMQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c0a83106-dd19-4e0a-b81e-08df5434b454
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 07:35:45.3195
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OMS+tmBkpocqEi4w+CAxhfKAnjOWVNcFI/BkEzK6H4WfrbvAlr3RHr/+S3M9nZ3uAgnbrQXuVI9QmDwpIlUFpg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6441

CXL 3.0 section 8.2.9.8.4.1 requires Get Poison List to return Invalid
Physical Address for a volatile range when the device does not support
volatile poison lists.

For example, consider a memdev with a single RAM partition and a
committed decoder covering only part of it:

  RAM partition: [ committed decoder ][ unmapped tail ]

On a device without volatile poison-list support, querying this tail
returns Invalid Physical Address, which cxl_internal_send_cmd() maps
to -EFAULT. The driver tolerates this response for RAM because volatile
poison-list support is optional.

When cxl_get_poison_unmapped() was converted to iterate over partitions,
the RAM-specific error handling became a continue without clearing rc.
If no subsequent query overwrites rc, the function returns the tolerated
-EFAULT and incorrectly reports the enumeration as failed.

Clear rc before continuing, restoring the previous handling of this
expected response for RAM partitions.

Fixes: be5cbd0840275 ("cxl: Kill enum cxl_decoder_mode")
Reviewed-by: Dave Jiang <dave.jiang@intel.com>
Reviewed-by: Alison Schofield <alison.schofield@intel.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Reviewed-by: Davidlohr Bueso <dave@stgolabs.net>
Signed-off-by: Richard Cheng <icheng@nvidia.com>
---
 drivers/cxl/core/region.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
index 03ccf66801b2..df663f925967 100644
--- a/drivers/cxl/core/region.c
+++ b/drivers/cxl/core/region.c
@@ -2960,8 +2960,10 @@ static int cxl_get_poison_unmapped(struct cxl_memdev *cxlmd,
 		if (!length)
 			continue;
 		rc = cxl_mem_get_poison(cxlmd, offset, length, NULL);
-		if (poison_efault_forgiven(rc, cxlds->part[i].mode))
+		if (poison_efault_forgiven(rc, cxlds->part[i].mode)) {
+			rc = 0;
 			continue;
+		}
 		if (rc)
 			break;
 	}
-- 
2.43.0

