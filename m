Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796619280;
	b=CyHnNiTNnZ3d5SmIaxhFtuU69BNw4e6+z1FticlJtzHSds4PY8sw/8Drqn4n6gWsX1ww
	 WFMTTZH3Jdgws0aTu0azREjYt7zKwej5NNaHKMCQt99vMiTUk199yzWQsN8KEN7PrDbft
	 rmLctI8ldwEh6HMr2VifsmNc3z1FNw3XZlAvxgHbVIlmlLABVq/WAXd2R3ZvLpNFZFboW
	 yy3sMvsb3bOjav5ExvyGFZ08veaj7AfFhhqzaX7HAmulPnOs/BlWIcBkDMJiwGUxF1RwP
	 Z9O+UfCson13mCf9jPKxzCWJXYoapAPLyAJXekOqUZxuzJQALz0PZXOOz+ZiIhn5YQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619280;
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
	bh=u1CobL+rB2m8eBmsY4n1XCrVn0ZOu3IW9fXWnt2YB6M=;
	b=2MnjXSCLBuRv7RLXMtx4rZ6BmtiA9FiL/Xi6J2MZ3PQ1baCsQC9C3nvOXi61u6kfFCTB
	 MkW98RjVCFfQv0h2scAdmIqPZxG3U17txic1DeJklNtnj6BgaPYNWkAI1jMsVLvKv3EC2
	 InzLnNrTczYnfKc6AUtMtY3elMdMV7n6qvQO5PqgyzmPiM7rNscGqrEFjP2smYJArITsZ
	 gNrlmTp878IFv2u0jlbnqneZftRKoZKr9Qm7E92tPSFNeSBSGeYaiLNTOtdVfiXYfJjoS
	 hAJ/lMfibGYt7mHaXJXRKuw0I1VVzA7ZFGVkVZ9MJYBbM/bo9aCHpJfUGdqO/Aw92Og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=irpzVvjY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.67
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013067.outbound.protection.outlook.com [40.93.196.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7A04606A31D;
	Mon,  7 Dec 2026 04:54:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7A04606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=irpzVvjY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uQKgCRvVU/eZCvedr2dRXilStH+xG07cEYk5PDN/SrREflDaHGTcDwYoCCc4MBsdgEEUKu3MTTMHbuIlfI5mqSMwH9cSA1v3ZBT9mXLiKxiLaQoj0qdeqFua6HHAWEPlii/1Eg7yT/pPXm64H+kkXNQv0Uf20XUt8u2+0Z4Na4VidXwmNQiZ9iprHHFXX2fWoYqMbijEmHXc6kIroWGG2JNF4i+Iyr5jiTzqLf1QYHcYBVVt/POqNonmNOlBVnp+lOvonEvkQe7R6LNZhbRwscU+OTM027ZIVG9TI96mu180PO817zS3JHFsDDPl9eKYDvaZMlbAOaJYJMu1j3NDrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u1CobL+rB2m8eBmsY4n1XCrVn0ZOu3IW9fXWnt2YB6M=;
 b=oKjiTxxvyS6C47nuT7cncaScu26VkRoTyVw5nXjFhrdPmlq/jMLt5BG4deBGKEVlBRbzI2GE3QfWMAZQYJFfMm1LYXmkjLZnbkJ1B+mGNu5W/b6EBNw4cNj1qsPrYiGIivzGJpvhepsjT2x/GIt9iRRF+vVvBlnlV8gydfcHwzIBBPC7GhNcv8UwAtfHDwwvC62EF7zpvOo8T7bkLqiI8hQyr6rh1ZBrgY/qZLNPqwMy9nF36PlkoirO61n+/jfPkMHRhSRRAAxouHOd1tQmhNZLHVCuJDOWu7te3Ds/qtJ4qDAo6gCFwDamE2NuhS2xu+q0TvjKC9GACnSZnsCJGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u1CobL+rB2m8eBmsY4n1XCrVn0ZOu3IW9fXWnt2YB6M=;
 b=irpzVvjYKDynuOxy0FEz/Nuo/QtjyUxgKyYiT3J9Vd+K3nV6gz59yk6i2S/3FlJUzVBTdcIEglxgykhssRTEn9B3y4nQmsKt3TaL9yJGze/akYDatB4OpvGQqpyxM6gXk4nS6nt6RmbjiGTjaL4LUi+CdA/xDzYQ6iYMyZiixNzKgCMSP5nG89enUeq1aQGWMXqgpxBhlJA0IHBcHRVFBtH11aDIvT3BylWJT1i9MxtxwnzHRgcR4SkroQ2nGvYc2M1dBKA2IAkK8HWEA4Bc9tV3/H/7WY54YBuOLAtW1W8csoVSRCNZ1cGDg50vsb57VY0D4jTjYqgR8Mxs7STMOA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by CH3PR12MB363094.namprd12.prod.outlook.com
 (2603:10b6:610:360::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 04:54:35 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 04:54:35 +0000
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
Subject: [PATCH v10 1/4] cxl/region: Scan all partitions for unmapped poison
Date: Mon,  7 Dec 2026 12:54:17 +0800
Message-ID: <20261207045420.24585-2-icheng@nvidia.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261207045420.24585-1-icheng@nvidia.com>
References: <20261207045420.24585-1-icheng@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0020.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c7::7)
 To LV2PR12MB903269.namprd12.prod.outlook.com (2603:10b6:408:40f::22)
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
X-MS-TrafficTypeDiagnostic: LV2PR12MB903269:EE_|CH3PR12MB363094:EE_
X-MS-Office365-Filtering-Correlation-Id: 5bc95288-f030-4b06-46fb-08df541e30e7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|11063799006|261009223027099003|261021121427099003|261021123027099003|22082099003|18002099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	6ELBrPBt8Mmjw9/cnDoCwZGoTIrv1DTA5WTSOs587BoXUc3EucXfDczP/egswucWo2p4q5QmsmyFa+Y19mD7Q9sEvScHbylxsNfAtNHZnyzR+Rq6SiwH7jdTo91miUsNkqoIpWH2c64KKumQjNc5W5EgIdO4rUIIJzj2hIMFz9U8dSFyf7o0E3ClhnMgzBpIHYUa0wzoAqg0oApZAew2EKuMhymmZRU0dbYnTpM/meXgVp1XEyR7SPTo20d8I0guKIQZJOQSTelyBDP3rZHpW55/hMuJ4w6Gb1pnoxWjq8cMbycTaQ8ecL/iEhMKwWEbTFr7OgqnX8q0QrnczAyhd/73R/hobKEDENtE2ivtyJPvbI+1pWh5PnVo8khKGm/d/Lq/FP0y1ZwvppBH0j/MnURvH/KoDY6xkUq3ukJRyGYASZheYDTvsCQNMPdXd1f7cGNur/kyPLnzm/p1CU8UdGHiRaQCeOKYjDx2uRr5gKTgFPBAgtM2BXKaajzVIodVBqjkGWKLNhI696DutHT3KKyHOnDGAxEZeoGsaZv3WKQXiWYbSohRYO/cs/of8mdgZF8TCML67he14vYjo9U5khoG3p+DnuFEPyygbTkiGHpp5JLbYC0djlQqXkk0L79x2dtoS+MsOrBAGzUd1fdX/0/84w2ck4rxzc932KtZy8U=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(11063799006)(261009223027099003)(261021121427099003)(261021123027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?3skRRwoRoJ9MxyNJKH1Vz2QtOpRz0cKKPmD/9C/HyMBISxERwNpThsV2TLgj?=
 =?us-ascii?Q?9sCyhvFWxQ3JOugh58v08KzxQ1RlqeGXOh0JLXt1Ykz1QB0Jsg4vLr50YsQa?=
 =?us-ascii?Q?2+tq5RfgLsnjWD0ePWqvf2+LmboAN9UujpGrDsDwVLVg/Jd59SpJ1muSl/fV?=
 =?us-ascii?Q?wkG995SKRBXdk3Q4GgS185bFwPKGsCUmV2ZBLoNKL/CqmCVdErR/0j8tv2Ok?=
 =?us-ascii?Q?w+tFB8JpABTZ0r0TRrCB8sCBenzByHOE8KtPttNdTrG0Apd+haKJsynmJZxk?=
 =?us-ascii?Q?0btZPZgnTrbTL3FNFarEiHa81+RnXsnzO23fBMCqzdJ4bsu0aH0ElMIzqeSO?=
 =?us-ascii?Q?moAKY/5W4O3ypKvdGunewAMZ9OWC53LUnIAhVQCU+C4kRC5KXHdJhIOOXBGX?=
 =?us-ascii?Q?w45uVjIp6Qbr6aLwzdSyOi5U9ewQ7oahSbu9WItpeL8imTWeW79aZ9jZvzv9?=
 =?us-ascii?Q?4/vaACUvtU6HTRNnuQwZ/xGYx3ZqjgLSy0qWiMawSYw0xMB5zHuSghGMX2FE?=
 =?us-ascii?Q?3ygiwvemgXqhh+GipIUhTjlIsMxjBbWbZ8AepNqdQEVf7ptq7WjPX/07/6Mn?=
 =?us-ascii?Q?NfsOvQ2beSvFah/cdyOWKYmbWQu3S4LCYvE67FBpIDp7jPEoladXAGvNja5b?=
 =?us-ascii?Q?fbF0dnVLlCJ3m531WF+P9VtOEGFLZwJrX7Kv4s2JFUsphBJZcHftYvQZ6b+f?=
 =?us-ascii?Q?V1WK256j1bNdHjTQouKCFuLmR90eBnyQyeKtmfj91An9S4XoHu1tmMNTtH9h?=
 =?us-ascii?Q?LlLjV8Oglx11MV/P9DugTORBkev+vqgiapnjmM8jKp5SENsB5nqbox/PbJ8q?=
 =?us-ascii?Q?RQQtB2fL8qc/N5/jwZWV9B/LHXanU9MCDLt0MGEHpF0oXlh5T/7F5uJuF9zK?=
 =?us-ascii?Q?j6ojuAVn2kFYvU2h3P414gtc96wIMBTBOBNzDdEk37fAC6AEqJcL7dc0I3br?=
 =?us-ascii?Q?jlayROraX+fKTgitRJowyu6exUzNtSLVNXbNXu62CAchAYKdFDupUuLJDcp1?=
 =?us-ascii?Q?6LY08MIWdZ85DqJIwVeMykNVQ78bPO4+uNdxfIZeavSY4FABRXgf0SIZdmm4?=
 =?us-ascii?Q?pJiZTqlR5JESJMBcE4xATpbyv+DM+hxLM5X/sqHBe115sVPeXgsPwJlQVVDX?=
 =?us-ascii?Q?LtQYlB2AZGkfwE/ZpkcYdcrecwjjF+sO7g7+hrxZCzQlaIq+9OND5jqdovlD?=
 =?us-ascii?Q?x/QzSlXxIxtMSfUHyOqAjk5AuAgMSHzb9MMF8rFiUWwOsaFRQ0bxxxh+4/aY?=
 =?us-ascii?Q?JX58P75HEc3cIOW50FLRk0+W1nlTRXvav5TLTOSLciEWB5dmg7rN21BHRVgG?=
 =?us-ascii?Q?FfLv78qxtyK5yJgfW7L3WUS60SQfsduddXnfIES/LKeAPV/tg0R0GBh6yAFB?=
 =?us-ascii?Q?NuEB68r+YpQiqVr84a3Rd7KYyUWPyQ3aRBX9lwc7gpzUrgtgtKL6PsgvUI6u?=
 =?us-ascii?Q?jZ+Xqz/PTzbXIr1M7bH/cnwjIiM4Bv736gjid/F9EUoCpLmNxxapudC0NOBP?=
 =?us-ascii?Q?OaVYKCbf1+1VIPmLNG9aEgsGGMmQHKjDjpxMDtLwHLLxqYV0rxhCRU4NYOPx?=
 =?us-ascii?Q?rj6s5WgXIn8eSAvzs4SQ4/eTLPt+GdQacbzCsvbJJhgbbJxmUh2MjnyWrG5L?=
 =?us-ascii?Q?sMlW5ag6+LuUVZ8SLpICxgUVKnh0TLJt5AFOvaz2PYB2uYXXZ21pG9v0Nx1c?=
 =?us-ascii?Q?t1jcxLOkYjQHpuklKj9+GmYAUSIN0sRs4/6nTa5mAfJDJYzLtNs9ZyavbDPG?=
 =?us-ascii?Q?h+e9JXdAzg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5bc95288-f030-4b06-46fb-08df541e30e7
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 04:54:35.8894
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BIAH4TX1nqbYx0ZgMOBJ6hiCL3ioPR25kx3us9X9HNT29ZN+iOqtpFHEyxAq6JmUwh6cNz902jl8TtonG3nv/w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB363094

cxl_get_poison_unmapped() sweeps the unmapped tail of each partition
from ctx->part onward. A fully-mapped partition has no unmapped tail,
it's a normal per-partition state, but the loop treated it with break,
aborting the whole sweep and silently skipping unmapped poison in all
later partition. Use continue so a fully-mapped partition is skipped and
later partitions are still scanned.

Fixes: be5cbd0840275 ("cxl: Kill enum cxl_decoder_mode")
Reviewed-by: Dave Jiang <dave.jiang@intel.com>
Reviewed-by: Alison Schofield <alison.schofield@intel.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Tested-by: Alison Schofield <alison.schofield@intel.com>
Reviewed-by: Davidlohr Bueso <dave@stgolabs.net>
Signed-off-by: Richard Cheng <icheng@nvidia.com>
---
 drivers/cxl/core/region.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
index f8c88113de35..03ccf66801b2 100644
--- a/drivers/cxl/core/region.c
+++ b/drivers/cxl/core/region.c
@@ -2958,7 +2958,7 @@ static int cxl_get_poison_unmapped(struct cxl_memdev *cxlmd,
 			offset = res->start;
 		length = res->end - offset + 1;
 		if (!length)
-			break;
+			continue;
 		rc = cxl_mem_get_poison(cxlmd, offset, length, NULL);
 		if (poison_efault_forgiven(rc, cxlds->part[i].mode))
 			continue;
-- 
2.43.0

