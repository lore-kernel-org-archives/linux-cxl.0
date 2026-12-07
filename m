Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796628946;
	b=K1fTNwPPqYvf3jjJrzh/tmDwJ1cMXCbv7wLawm9cmGBqwkXXjYDA6t30M3DZRGzQtXR1
	 GBGpqDB6UPasvnQ2k78GsVWqWzgtKjo8N/8d/0hu/WQBvDohcJG80wzc9fr85MfHwU+Ro
	 HWEvcLXYZirkB6awRQMGNuxYwWhN3ATBU3Z958//9+7xKtSgA+HhkBiILoikl/hvpRzVD
	 9HFj/dpYCwoKnAzz/+mX9oXkEfBPpXToeopiX0oUvlkflaRGmpPFuDcfVg6zkF+mWgOaL
	 BynXXCzVuF1mU54cwDdR/K94PuwKn7VEb1T/g+8Ref0PKW0844Ugl8BgbOuBttX9R4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628946;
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
	b=zVvEHjJKp+6QUTY2WdKzW7iKCpFFCsNPtS0k7GY+zLFP5sbB4riEJUw1gwp3HwS8shOv
	 6rCnoJKordz86V/X2Xe8A6nnK6aLL6l4YRRqMhsnf3vb1RinMzXAiWafIGAvmGlgDyp+K
	 iDKqmq+XJct5CFLXmfOKKtShQjfm/0camdqnSjPaWqoRTVrbj+SV3D0AiAajhrcr/ZVYc
	 AF1P6l8lme+zVpu/MVpKpBrIn/TzmrcnGpt1ZKH53IcC6DGH2w16dRw3mL9oChy7sfywr
	 2u1ISUQH9eT7VicDVTURjjp61C0m/dtoJ7U+2w/ZQ9xGCBn4YdChllwvya/bPmX5anQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oQssSJVD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.10
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011010.outbound.protection.outlook.com [52.101.57.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 761E6606A326;
	Mon,  7 Dec 2026 07:35:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 761E6606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oQssSJVD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ljUdlC4uUrZH0LzyEq6bRv86NNwIZOYbom/0f2VoKpb0qJkMp40V7pzf8RfWryQwiSLAvTjpHdRBS/kzdhZSSX/RITAZvqWP/3OoE6xOmVZ827dRzPUWpauuhNw9/9ChsQ1ChwTR7rohysMjwt11XD2HstYYlhJMErpbfa1feyMPap0mhwbNpzk6Y0JmSY7FYv9KMYjxpVcP4BKI7LQ3DmLDzc8w1wF8C1si8n4Gt6EKiEEipMxdmjXT/NSFrRPZKq4HUear2jXfmxCY3QqSu8zDR6nZIgQT7AKH0TJzP4lcaB6FMK/Y8JomYzm9w247YKTXGeen7jtjZJuaVRWqtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u1CobL+rB2m8eBmsY4n1XCrVn0ZOu3IW9fXWnt2YB6M=;
 b=C5kmKphZ/a/frOMcupK0pItGH5tzrhRFxR+frGlBOErkgNYiiZ6GsyOd8hUkteFwbIx1LQHTMawbP6rRiS7eslModE8nMGMhFETJHXdfwT+wHnSAFY5QmzoyTgENQBtzHhzJEOt59wjRlldRcb7NawYbWmBd9yMeqNEAGQ+0TfUutHactZo6ecuL97g6uq+MW80x1TsClsJUVGgPCZoAz7RDINzWgTGWJTsHii8LO5yAdtrMG4EAkdAy8yrH6KLElTZL2iGqNUBA7gMVz6nmioBXAmfTnYMNluwqAVyDg/bCgocRl2unWaKpyR21W3veea4znn+1mGvNbB+H0bU3rQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u1CobL+rB2m8eBmsY4n1XCrVn0ZOu3IW9fXWnt2YB6M=;
 b=oQssSJVDBqeU4lCV6Opybupur1LZm7ZG1J0piDkedWigb1k40ll4xJ7zJCRfOAqqVDmH7icQ12lcQbWlMNC04V0PFRYy0IpzkVrL6LGWTSmegPiRoJxeZ4gSfra0Hbht5QkI8sNnGv1wvnUk2RkEw9HY+YvAwpB+rc2uoZKVxqf5DTtVCDlloApzuMJmb1bht66SoIv69doJFW68ReVrXUFCl6GUJ7nXZAD/lnjHL6fKJHeCYCtUL6zI9HNv1srV3e6qvvdWGf2mzd7Hpd8f+cPZraLaVCoGiG4FEG+Su/e0/CeF89P96sZdnXJGWK43o6u5alYrBoQTULpxiFDs/w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by PH7PR12MB6441.namprd12.prod.outlook.com
 (2603:10b6:510:1fb::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 07:35:39 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 07:35:38 +0000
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
Subject: [PATCH v11 1/4] cxl/region: Scan all partitions for unmapped poison
Date: Mon,  7 Dec 2026 15:35:16 +0800
Message-ID: <20261207073519.66191-2-icheng@nvidia.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261207073519.66191-1-icheng@nvidia.com>
References: <20261207073519.66191-1-icheng@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0048.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c6::17)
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
X-MS-TrafficTypeDiagnostic: LV2PR12MB903269:EE_|PH7PR12MB6441:EE_
X-MS-Office365-Filtering-Correlation-Id: 214679f8-0441-4393-1e61-08df5434b034
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|7416014|23010399003|376014|18002099003|22082099003|10067099003|56012099006|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	u0kbbqCqlKohM8TCEO9uCvmZK5Ln/A7ZrnER8QXuPAUhmD1SIxx3pqp9N/HZPpCwPrQiGRFWNe+5+05+vHxmZvoAkPa2GNcSXNhdHEE9Ltw5Xb3WZgnNMpF/rOSrv013LglWmi2wQP17uP11QHHo0O89ZNmsugFVeELc92XX6QBI3crQPVZ95yfsHpjQWiGYM2Jdgxe2yXekVW5y0w8HACLhnepIH+/vJVTmA8/xmrB3Vhza2uZpFhFB0tD2ck6lZqk09sWqFTMU9NmLWJLG4M3q8+VlHuPcxYkxwlfdBYWIA1lCxeZpux7FVJLzqGGf9wXn9L/GZrGqv0Tlesy8aLqMad3rXvyCdPNQ8SpdDBCWhj4efINCthwdINpKh9LbtF0T9IzEj5GTVR7BZaRoNC02fbXwcVmrBN2COD07h8WvliTwWwWcFiasmYS9NJOjkFfWdmt7FzKumuRV/EOzlzXlt6yy6Wj+2/41Q3jdKItMScKTUYdhLYNOcFumZ8LkxG1plHvsoTNpY9oBfC64UPJsiWZ3247m0/lDLyfG3BJGuuiDzPtD2ZW3HsLxpxwXkcYeEvEgEqrsepr+WjKePLQZKe0XWg9yrqyb/yoxJ2qp53LHHhZOXcBLl7Pu6Agum0TjMVlIx+/i12ZUQDpTVo/m9RFn+NCt0si/ufetHA8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(7416014)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?nLrQSP0yjjaodL2ICDgBLA/v/cKO1OR5rdslql8VD12QnrIpAYbzz9SFNiGq?=
 =?us-ascii?Q?eQvwl65jciArEmIsrgAosNTqf7/qv8h0h1+cmKgmARYIqvr+YyxdVzXk8z+J?=
 =?us-ascii?Q?uIwW2262MDHNzHWq30IvZfF4oJIScD5BV4nEfk9Q8fdPm90/EjkI0KDiEwv6?=
 =?us-ascii?Q?Dhuom2zYdyd6TKummMdvoBnHuwrBHrSPjfNjMHtinZ6po8WputGgUyloGaDF?=
 =?us-ascii?Q?gynxQwEy84Kg/RA0OrXCq06P1NnBuFn/XWd5NPR+flVG8fn3LzGHwUiWO2Oh?=
 =?us-ascii?Q?p8exMRNqUUC2YzFIiqmQUxgkNPQF23FDLhFGtocx4P4laf5ybpdXI/M7mKoS?=
 =?us-ascii?Q?gqJtWp/mgwgE0sHgawBlTZPOEBry7fDP8rOPgvp0VLY6ntNkvhXTgJVp6fOW?=
 =?us-ascii?Q?mqW3cobTI4pGV1HqTs+hvyxglDlHuOBkR+TSZp5ybtg0Oxns2PTqUoWtS4/+?=
 =?us-ascii?Q?XxrsWBQ5gLV0OOTAk0Ocr4iTSKy+/piIb4So8fRMwQBD+/uIuMKvpUe+q+Zf?=
 =?us-ascii?Q?F+5Pa+QTm7QkLEqHsBtfCbeuQA3t3Qzb0ag5zL7woA0Toi/2nu7vbgxUJzOB?=
 =?us-ascii?Q?27riswImnwWYfnz0L5gac/t5xPDUdyxMb2WJTeetL6ffgE9g++F+y2jV/z+f?=
 =?us-ascii?Q?+bqi+MLKjfT1fQvbd+/Px2f3+VZNYzaIXfT4j23x/rOFDXLaUp8JCmKc2kU9?=
 =?us-ascii?Q?1cZnlnckxfJi8HqM0Q5xyEXZo4dnt8cYC+oyzHyBfdjrT3sqV661wJmiS9MG?=
 =?us-ascii?Q?b5egTJD2dP7/gg6p2lx45FwGr67e2aS0iuh07Gfym4fwa6aiHAk1rrSRV0k3?=
 =?us-ascii?Q?0PfNP6fYcylDw3MH294gwulA1SK7Ea10Cyc8l2ig9pnhhoNG/aFg4bFT3jB6?=
 =?us-ascii?Q?IjQ8upVjAjyZoUqm3t2m7+NpbTHfhpOk3x1T8yxC4gqR0Z7YP094DleUQXCA?=
 =?us-ascii?Q?RNKvavS2VBHLWGF1Wt1yiie9BbxPaIgqG456hvsX3R/NkoNo1wVrggZxGQUi?=
 =?us-ascii?Q?BllcFsvPbzIwTu+nN/MOCVDDnPd+eWjGbgtFaAvBXl/atNfGdWIO6jfUF01A?=
 =?us-ascii?Q?epZYHPBSxpfFAsIZrmYod0V/FLk/6LTkQQguGCo+40NrGFmWfaesjiUebjlJ?=
 =?us-ascii?Q?kLPCKd7LGdHkKcqVThhdHXK2RgSodPD4jpa95UiPPtO+JJ7k1mZ46axK44AR?=
 =?us-ascii?Q?wB0Hs6/ZKz785u6wz+x1s9l4bOxOJiv3BdFQMtqiv6h4csrffbBhQ88wWEVp?=
 =?us-ascii?Q?JeXg/tup86wOxfmPWPzFq85RL8sArlwAnRoJopeNwUmmAI19ceYWh6QSFf4N?=
 =?us-ascii?Q?bnPOm/rhgozJSQu5/7vBpkZTZx5QXuv8XnwX5tQwAHWSUVSAriUwL+pWUk7b?=
 =?us-ascii?Q?7d+iTZ9RDB/jLH/YA0yfeagK7tQseMwPPE9ki+96y7KQf1Ufzx29EwWnXvkH?=
 =?us-ascii?Q?B9B/b2QDJmrx7QQC/lbAKHF/qSqbT6QuRzc441lxCRmpv1ANrTWL8NVregI/?=
 =?us-ascii?Q?4WjRqumpVb0NABLSBUyB9Q8sUJfapjlyhqThR9XiqHw/B0qgbBMFRa2D11lo?=
 =?us-ascii?Q?Yp+3+4TErZoVQ+X8I5sI5AIqQv9dHJByFu/MmVq5E00Eyk98vSwsEG00Rh6J?=
 =?us-ascii?Q?Kkeh+34T6OvnyFETLpHPY9Gmad2nlfZx4iSZSJoz4G/NPXhyI9+GFZgOQwIu?=
 =?us-ascii?Q?B3pCGKp6WViw9fPhjMTCQVyrA4C6RXXwFpe228ppoUBl0VsE/bEJ2s+ZZW1F?=
 =?us-ascii?Q?itamF9FLDQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 214679f8-0441-4393-1e61-08df5434b034
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 07:35:38.3897
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: X2oXk4hFebc3mtDA+i1ZWH37WhmBe0L7fd5nJbELNIquGcM4pcrXhQrsthH5Gv+uH5jHZWAYjHrs9n7rNDUl9w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6441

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

