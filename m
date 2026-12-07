Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796628959;
	b=Shz5ns+PU9e7xZlDTZVULd1Z+7PnTR3FAqz0JFMZp4IrCgdDVNHxkqbucVK6P+hdVkvq
	 vPKmNzCZC0VffUs+qnYY5JAhenyfDmoXjwMslkKgR2O9lqsj7YvY78hAYl2nbJ9IYv2nK
	 DLxGfbxGdmcFhIA1EkkwyMVsVDG/C/EsVnuVRCXfq3jHAjA5vLIzNtqOqA0rNq8RLxL06
	 542uUsOHIh/rplziAkW/PF59JBmeoJzMSr1iz2ipG1v2/ur1S0VAXsOEdFB5lXIFp/fFf
	 OxXkfFCSLto4GsIx4Lo4BJTWWuh1M444FZDGfGPbNv9CBzmdv2uoCHTfT2ZA6/OQzMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628959;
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
	bh=zHktaL8FAOjH6h47PGyVczQBk29nsIlwh1irhbucuag=;
	b=ptNkgox9Gnic080sEoUe9TZFeSZ/fZmtIHk6NdRCcn2rC3tstGsZLjutRrmKQgxPfZFk
	 w3HvOpyjJPPRgF31TBIUedyvSAU9zUjFVYP7cm7PSOjl0KcS1CdAfgQuW7ESfUtPgxAwS
	 N5Fvz1i2jJinHy8Hz3HnCwfgTX/IDhtG3kE7l3PPTb/w6Ue/ciSyIKjJpM38pSrtB1WTy
	 GjFdioq2HJ9fn+6XPi/JUUP4QHYwYJV22EYAgOpeJmncCveguqbpUKUwNtoVrRh/Sz+Rs
	 lO8lci7f2qskyrUMnU+eC+od+xvW6KN3XXt0z7FKadpSNjFzaRAwuTYFIFdCdZZSbOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=idzS3ylL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.20
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010020.outbound.protection.outlook.com [52.101.61.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E67B5606A330;
	Mon,  7 Dec 2026 07:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E67B5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=idzS3ylL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tDC1o7b/EjvKDH71n45FVf1FzOxqGXHmPRZv9ifnrKDmObELWCeafxhEUkfkZLjKbWg8xVQGdlFYd1bHg10UMpBkNGIaXdQvnVEEQGaunkx62jmzPWSknuKPStAYeD1Uev/g2ij/18CcWZjQWEA4QEB9aa2ipK1+pg+WNRkpePFm0GPiM1uolPS+RQSHaBAK/zzQ7o/+Cf2iTAUd8Lz4+kcH4uM3Nl7bxAgJWgSeLMkFjkKpmvP/z0Xp6i4fmHvNCGH+RudM1V4w17LjkhXgENqOzLhwaF1dD3mletCnfTj0Opu9rLbqkAL0mcO1v5WVgUmiHCLUAUwsvVOGsHfbtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zHktaL8FAOjH6h47PGyVczQBk29nsIlwh1irhbucuag=;
 b=GGLV3WL1H+cuGAbsJ4tJK4GQK35k1rt9KPS8IoXXW1leJG03UiZ1o1i/ku5qbgGDtbZS1hV5wHeaadFljO3hXkaocAw/T5LIdATnT3jcGlU9hP4n2HU6zEBUD55G1LbsVY/g100ARwkjyZ1yeg16Ek4zxXAEtIySLsIX1VsKZVYau4ndk1Ig/IloOpkZf9plQyQalMwSaTo016wkW/rqxV93HNdn8zTp2pQRSqNe4a2bVNGHUmls9EwpgE70iVC+wxU0cS10Z8pN9digfWP5s/e60J7ImhTy2wu0z4SM4UxTe7c4BgPPSs97pOlbvrkhg2cXXHF2E19Kkm5X1QtDSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zHktaL8FAOjH6h47PGyVczQBk29nsIlwh1irhbucuag=;
 b=idzS3ylLRc6M62beAkqCxK+cgJCuhCBVvSqcwTQEW3p3jWpoqFDKl/QxkH5vne5KnPqrQsIsgs8JXNWNRK7pYQdIogHw6FTDhNXm/vryRCY51Wxm924oDe+KCAH+MjQuh0uWjSPxsKzdjrJevzxJ5EuUI5Ge6nISMWatzzErCELzI4u2456+OCeFwHK/nyQy0hvSS0e47855oOO5Ki2X1hdJVstmcJkW6/OV9H1zjPvRmiCrCIWCwqqCmQLKmQKK9HXZIMNb7h1fdI2NC2OCGbehFfUJb6ECA8r2wks8Bz8g7bw0IQ/tYjSBpZd7Gp+f3QPGCOyKIuIgoU1dqvnliA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by PH7PR12MB6441.namprd12.prod.outlook.com
 (2603:10b6:510:1fb::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 07:35:55 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 07:35:55 +0000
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
	kristinc@nvidia.com
Subject: [PATCH v11 3/4] cxl/region: Start unmapped poison scan at the committed decoder boundary
Date: Mon,  7 Dec 2026 15:35:18 +0800
Message-ID: <20261207073519.66191-4-icheng@nvidia.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261207073519.66191-1-icheng@nvidia.com>
References: <20261207073519.66191-1-icheng@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR04CA0005.apcprd04.prod.outlook.com
 (2603:1096:4:197::16) To LV2PR12MB903269.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: c8c7e490-bc37-4146-92df-08df5434ba11
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|10067099003|56012099006|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	vVMrDE/eA6b88Mp6f4cWVk1SUX1Y0xA5aNMREu1FXMIOHX2WXUYAiP3VPMPeoizCJL63x9FRNUOrzOgNC63XW7K2KHdUbZDDGv7Xx+ZRiuov925cRbmgoNQKbIBrH4TG25ueVx//R0KFQUXBU0LKLj7WXYtG98zqVymz3ksTmvuHoavs2UpawW9CzWZw1Ej/y+4UrajDfgDdqzgCgTxA8dReIPeIePf7mRjH/7mFMJLY62IC/KdcXzoDbvDaqp7EddLf7U89E1N30m80BvVsX5CQYppup6ZXuCkADIUkcNaN+5ncRIyzeteDfFMSg9enWdc0EdYHeytTQyS5FuoplVAWHZug0W6wSB/9VLGxRDioQmfLoCfABoIbf6ohkGQPFT7jfTNGU/7Pqmt0uifDjjQfDhZ65CShdu1Po8HZkVLjRevLROnolWa2IBSm2v4y8UTRWWx+NbnAoOWexN60RXT6Dq6PQtcEpkJ58mXZXAx1A5QlESlC8s6k07Z8GgQvnF8GFl58YCPswj9IBwSpA58T6MaHm6O18JmFs+4txp6apLCxSUJ+6xQhaX1BKItfLvD0u2jZzc30cuTpNYzmbX7Vfa8aDor4VpdExmGkVYEfRZ/UsLsGVbAF3yBUuSIMSJ69VpuYgx980q87w/owZLy7N03Z6LIdTFOp3oKwdb8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(5023799004)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?XwifWafnxtfy1cVwRjRo8w5e4R7FMrT0So9Z3GyxcH67A9/ragyY/3Ca+drX?=
 =?us-ascii?Q?kSRM7JF6Y62vqL2sBk6xEI4bcaU/+GIuG0EhKYVklxfty0df3GbsUx7m68uf?=
 =?us-ascii?Q?FOWKK7XCpzlifrZLsnJlJf88jtdkYwg8uknnJzgx3oymWoA0c0T/GfOLoUlO?=
 =?us-ascii?Q?PWO16RL2Y+7ZYTO+MkK3JK/yhBRbQdI3nDji/D9rCB6EslbJnFI5ICcMU6y/?=
 =?us-ascii?Q?hEsEpVQVMLJCsW+Njrok+s5SxVnIpDl2Q/LQcX1/TUTLs9eYbqgrW4r7WZ1p?=
 =?us-ascii?Q?thE/GikkFoVEcZcPccvg/B6yGnqtzb1ml53uaNscXDFYC17JTPqyYQpbdA6S?=
 =?us-ascii?Q?Ev33XKg/MwvMHePtF16HOWb23N0BKdoloka2Yv3tMYviIAZm2ZZffHJGJw2h?=
 =?us-ascii?Q?Vu7JYiOzGf1y6ZjyNdyr5R8PSzkRH5Zq6ZEWPifNUyHaVAYQTwWw6ufdGGlW?=
 =?us-ascii?Q?zFTY3b/WZHpaHmkUrXN57cEw9J8iDaVDDnAtBLDHoUM1u+gOrKprbrECYJ8o?=
 =?us-ascii?Q?a1H1/FnAKeX9yvhF8+HG2vFw4MRg5OtfsHODa6sN8rbiDFiqoiiddg3p7E/0?=
 =?us-ascii?Q?3ZeWAp1RE0qXAG2rXhZt04Qen30aGLWD8uuKNBz4ZLrgyjdhQXhhlKRog1wB?=
 =?us-ascii?Q?G15tXWZ1Suu0I4m8iRdyGyucbp2DNWGCV299QLaP7sERZ5a+xatB8aU+g9A2?=
 =?us-ascii?Q?M0BUhnqJQoQW872Nh/+3Q0ToVD9rk/v9sarGqJoThORNBaV9pLNa23Glx/Bg?=
 =?us-ascii?Q?9fDx6hNWMV5a+kHlrR62qY9Rnc+7FdbQmqAHw1PaF887CKB/Ad3CHinqx5Ah?=
 =?us-ascii?Q?sR1ON2WDsemDVbaermDB54UJs7Hhg0/10tT0XKcg1iiQ4Yz/kyBWuzG2dh5X?=
 =?us-ascii?Q?rO5Ut9jl3p2Oy12/SU+rhV2tIwMyg73qCK3MMU9ICas+pFtBNCis/L1cJLDQ?=
 =?us-ascii?Q?i1fHAQVV3wYu4mkWM3bH2U+eSgE5gWufsqHM47spsZG1hB+TXZpC4/OZSdrA?=
 =?us-ascii?Q?0ekzrzhpxzXZqTHthmuZoYBzFSmzCm/a9acj3nCqLLjKGYD9iuSjJWZDwbqV?=
 =?us-ascii?Q?QZACcEAOYphrH6uruklX6SpmRfem4pE+xRNu3GPg/O9oTjwDIJMf5rqDdQW/?=
 =?us-ascii?Q?mNCWPjYB6xQkuSzcD6uQt8d5YU7o9h9Ti5P9Kww6mkuDH3VU0BAx9dlczeXn?=
 =?us-ascii?Q?pq9TqRshLpBXSJd2a+/UKoAR2W1ojPBQ/+UaUAeC0K2Nl7kXyPg5NvH0OSYy?=
 =?us-ascii?Q?cm1RIgVduEEMkgz1T8PX1am4C+lHYLRcEq4cGsbsLa1iCbuHr3Goz6WPOQ3E?=
 =?us-ascii?Q?pL7CXbpFMYOwOsiJ543CMQfyW1vNRtSVVM2Mk9Gpo3OpFS0jGxmL3eWn1FDN?=
 =?us-ascii?Q?xWBZNLRbzMRgbiLeK3gaZw4wGhfgbmbFtiBTG5uAPM/bVa/HcR72GZ0oo+9N?=
 =?us-ascii?Q?mUFHnyM+GUr42fKjqq19elSN3XpFwInGDzCZRh3dnO7MW/57l6OhgZ+sz/L1?=
 =?us-ascii?Q?M3yGI+dnO+3+Ql+WmRnsdIJY6uJ0Eug7C9y7jEjTdkWErz6CV/LG6mpMBGkJ?=
 =?us-ascii?Q?OkrHTpXoM6UUkcNCv/WFGaimNyIDb9EOcXfkq9OZJApSYTmLFKC1CHDpZOh9?=
 =?us-ascii?Q?UHThwy5dzfb+3ZqEpH5Oqz3AwhTlwV9vPRY2sarlDyUTEMpIFRoY3/dG+kBd?=
 =?us-ascii?Q?95HZkttoxeBBkq0QzcwCIPaHmhugffz3SyRAUTvqv3FXDZtbjAvDbWwXAxX2?=
 =?us-ascii?Q?te3D/SoxbQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c8c7e490-bc37-4146-92df-08df5434ba11
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 07:35:54.9557
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cxdqEfI+ssAFu91X6DvomMi6Fzhox9aT+CLhVlta7/oTts06vAclO0SlJf0ieCPdHiIT0ekVIv5aLkr3q2ptjw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6441

Endpoint poison enumeration is split into a producer and a consumer of
the poison context. poison_by_decoder() is the producer: it queries
each committed decoder and records where it stopped in ctx->part and
ctx->offset. cxl_get_poison_unmapped() is the consumer: it continues
with the DPA that the producer has not walked.

cxl_get_poison_unmapped() ignores ctx->offset and starts after the
highest DPA allocation. Uncommitted decoders have allocations too, so
their DPA is skipped by both and poison there is never reported.
Resume the scan at ctx->offset, and scan later partitions in full.

That requires the context to describe DPA that was really queried.
Some decoders might not be contained by a partition. Such a decoder is
not queried, so it must not overwrite the context. Update the context
each time a decoder is queried, so ctx->part and ctx->offset describe
the end of the last queried decoder, and ctx->part == -1 means no
decoder was queried.

cxl_get_poison_by_endpoint() already resets a negative ctx->part before
calling the consumer, so drop the unreachable ctx->part < 0 check
there.

Fixes: be5cbd084027 ("cxl: Kill enum cxl_decoder_mode")
Signed-off-by: Richard Cheng <icheng@nvidia.com>
---
 drivers/cxl/core/region.c | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
index df663f925967..f4d63c3b1a34 100644
--- a/drivers/cxl/core/region.c
+++ b/drivers/cxl/core/region.c
@@ -2937,23 +2937,17 @@ static int cxl_get_poison_unmapped(struct cxl_memdev *cxlmd,
 {
 	struct cxl_dev_state *cxlds = cxlmd->cxlds;
 	const struct resource *res;
-	struct resource *p, *last;
 	u64 offset, length;
 	int rc = 0;
 
-	if (ctx->part < 0)
-		return 0;
-
 	/*
 	 * Collect poison for the remaining unmapped resources after
 	 * poison is collected by committed endpoints decoders.
 	 */
 	for (int i = ctx->part; i < cxlds->nr_partitions; i++) {
 		res = &cxlds->part[i].res;
-		for (p = res->child, last = NULL; p; p = p->sibling)
-			last = p;
-		if (last)
-			offset = last->end + 1;
+		if (i == ctx->part)
+			offset = ctx->offset;
 		else
 			offset = res->start;
 		length = res->end - offset + 1;
@@ -3011,15 +3005,15 @@ static int poison_by_decoder(struct device *dev, void *arg)
 		rc = cxl_mem_get_poison(cxlmd, offset, length, cxled->cxld.region);
 		if (rc && !poison_efault_forgiven(rc, mode))
 			return rc;
-	}
 
-	/* Iterate until commit_end is reached */
-	if (cxled->cxld.id == ctx->port->commit_end) {
 		ctx->offset = cxled->dpa_res->end + 1;
 		ctx->part = cxled->part;
-		return 1;
 	}
 
+	/* Iterate until commit_end is reached */
+	if (cxled->cxld.id == ctx->port->commit_end)
+		return 1;
+
 	return 0;
 }
 
-- 
2.43.0

