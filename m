Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796619296;
	b=rpQ9EQGU+e6MfA/SFjwm7BP5E0qw8M8L5kgSYJfQ/idyUW5ESderohLUEJylgU49SD9b
	 pV/sbSqWVU6vqpXbyRVo/YluZz/ME/6aB1huc3e3Yksklp44GetMfEWULXOWL5x1HCWO2
	 TNlHh1kGH5/5a02ubZ7CfclLBS/cTPzz9yB5CnpV6KVqS5zHg2ovDbczb/tuAs9SyMz+Q
	 DKeYSUjYcRjGya6Z30VWkLPytROMpeGWcxmusco7sOGoKgHngV2Q5bkoYRU/BCP20qEfd
	 CTnFecnuAtnkdwY2BJHqjln6XpWO1oV0WWYDRIYzhcZ4oeuVnbA+cxOQAsDhjgh98dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619296;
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
	bh=WHyM/humeazfSE8kKTTu7iRTEnPqCE+ThgxdIsDYLv8=;
	b=Dm3fY2w4TdWNQFPQdSU7vUlplBu8IDqvst7d0XbyijLxg/tzDvwUtrJRQ4Fhd+h194+L
	 AgJWriWNVcyYxpH9kDkreejCKhAfXsJZAG+5L0ISbooHHgcLxwkr0Nm23J1bDF85NIPER
	 +w7xSX/8CMSJNYV1JxY3UiW2M/8Q671vmSZzupaAiubA1CkFNPaua7V5Ry0fgYe3jBxSa
	 9MBtb90nLRTX0364OcQBmK7nvBHxxaQbKeaRXq2hrMtD6WalNaoQ3z1PMG28sc+a1fXOj
	 ltKXoeK9rFI9uGCBrgHZB49WrU0LtLpeD7Eb6t22Cu+VeOulpXgUT2DzL3f0GzHa9BQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sxqn2qVL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.27
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011027.outbound.protection.outlook.com [52.101.57.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A466606A321;
	Mon,  7 Dec 2026 04:54:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A466606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sxqn2qVL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g4JhJJKr/vzxWVkSiQBGUfpfMRcgcIKRCsDlFx1GxiL83yVE6Q81EJLDithFN593OMCFI+ZLFuJ+QQ92SAOgPeopi5034a7B7tDGncM2+noUcYVKvw/tueWBSjiFFLJiwtDVOVaCIVJli+L98468k/D7qHo+fQY6bKE/P1lFT2G2J+TnC13w4uRjVOdIERE20HzCBZfPKB3XQOTEeman+To0o61ovfxGpIq8MUZaRVc6evtdr0gegEaAxLkgAJcmwu+tzN6ILwi6nCRC4NKe+YeLgSxI167mBZAxxwQtlaOmzD8Eg30ZYokoknqSrr0R8vNq6P+PPGPOrkasF02DAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WHyM/humeazfSE8kKTTu7iRTEnPqCE+ThgxdIsDYLv8=;
 b=V/dD1/bM5AnhCphaXMkMbhIsU306RdXlwPQFxPJV/C/fsN6y2nFtDeUPKT9EaZfY8ypCCZ7sTefvLOP7zVxWHCl7fZX1Zcyzg1bStj1M2/DXVB2DQkwVLFfTdSv1pGnB+nmA944tq2FKPTMZb3SbjcnE5tz3NuH3qoHDn/DPXzNmIiItcyCH+yKahLsTFYdi/6LvP6eLHJPg5Kv97CebszAgOf0VrmWPZwASrqeMeObx5239Wa2A7gW31vTki34CeZo6w3MPpSo7qkKyF6ZbxRSuhyXmNraS3Ps7WRqiHpk5l/M8NBlrLPRzvbGL6Xr2K6I0s5wCIvtcJ1gsLP5UwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WHyM/humeazfSE8kKTTu7iRTEnPqCE+ThgxdIsDYLv8=;
 b=sxqn2qVLtVdtQQw8Kmz6QcObRil4yBdnAzD+45Q7d3eCr+cVHtxKQlKKkaIrGhyCYA8kDxR4pJ0qwO4HMByxZK8EgW19bdaXoUG8luALNId/UD0+dEIs13HhpqyhkLfA+UPSELXCXpO/6+8eQmv8N/hudo8p1qhuu7Ub+GWiPSrcTuiMV/8ZbECrgXqZdne6Lt3HrISJkgnOLFOEakAAswjdj+ZzM4g+7mu8g1bferRAaE6+proG4kxzirCjzuEQJRdZweVC0Xg/PsYrwiGyh1UE217ii+df01BsCZO4qlVtLq3FyawzSt1r25BTNvHp7PM7ths/Wqo7upZBq7QZ7Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by CH3PR12MB363094.namprd12.prod.outlook.com
 (2603:10b6:610:360::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 04:54:52 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 04:54:52 +0000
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
Subject: [PATCH v10 3/4] cxl/region: Start unmapped poison scan at the committed decoder boundary
Date: Mon,  7 Dec 2026 12:54:19 +0800
Message-ID: <20261207045420.24585-4-icheng@nvidia.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261207045420.24585-1-icheng@nvidia.com>
References: <20261207045420.24585-1-icheng@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR01CA0182.apcprd01.prod.exchangelabs.com
 (2603:1096:4:189::20) To LV2PR12MB903269.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV2PR12MB903269:EE_|CH3PR12MB363094:EE_
X-MS-Office365-Filtering-Correlation-Id: a0549c31-aa52-401a-38cb-08df541e3a9a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|5023799004|11063799006|261009223027099003|261021121427099003|261021123027099003|22082099003|18002099003|56012099006|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	VNoKLnPMX7FE9eTOXpLIsb8fz935xyz6cyKdbozh00p75lcJy7PrxhNKMWdXaOWC+IIsvuKg7w5o1Q5op3Q8XdQeNHylssyG1p3zKW1hPwqFlZ5yP3p67HSQF+OofvlN0e5L75Vj9ur8672wFR+7YUkOPnX/dhx6vO/K2mnkx5TmsaaDtUGmuvFDlW88p9VR8KCpas0OsJRCneC8WS39vXZ2HoAq9y6z5YUV/EuzvSvd8sj11QWbhgOsZ6ANt1jksAOKQkLoBOgpR1uA5qpeQxgiEIdeeQF3qVEHP9N7JqaPx+WyAMjvinFfUnFoh8hO1+OcJNYdjM+3FP9UBonYUR+tB4/pQG3bqNorPNUzsnMFT7Sj5gecxshiDqJo6tsSOYGFrlUyeZle7Yu5cVTm1PCFgemaWtRl8VonZwdqpo6L6Q5I3ldugd+I2OhsKI6hCRtZWJmvF9+R8mAZn7hsbxOOpYK81kYZqDPBMYGcQh9UcXONLGIwY/hQf0mYapwoTTdyFKylXwuebpTmZTcNrnnMxgKyhrrj1IpI4IFZl88iOceEGVHJ18ArnJo3WyUFzqf212AopPxkQje5XVyR0TpHROk0IaCvuRCrw7g5aeb8djHoi9AJwYGRESeI3M6nTPSwLNNLLKFwZDf8fRRoqTZOrnTpYGisAzzqfWcf4FA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(5023799004)(11063799006)(261009223027099003)(261021121427099003)(261021123027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1SCLwFKX7WNpINxEH1+9tMx0lU/ME09QZxlvqwu8akVD5oAPGejkWBBecXYV?=
 =?us-ascii?Q?x+WSOq8IQf6shu8akOVzcdYr83vFXz39crPrd4FIrJn53RQkQTYffBOoHeAl?=
 =?us-ascii?Q?rOoY/dr5f9Lu2QIrWWOuENdezgmVE0mwDZcVGcR1BHZGq4JQXAKj3VHPOMaJ?=
 =?us-ascii?Q?9T6sWmfAkKk8LRVZYcuhOL0g99TxFWk4J7Q/72emYcpSERqVLZFUzY5eNcBT?=
 =?us-ascii?Q?k/I0RIu8EXrObGQ3uXklMEC+Imf5qWLdMv4MxNZBJSXNbAe0wANZzDdtS2cs?=
 =?us-ascii?Q?+IhxzN6qGIkBbFn306HphTHYbGzL40rqQVUiGucdmtnrf+xqLRRo/Br7mQmO?=
 =?us-ascii?Q?+kyI85zPFti+dJbvqWgoHV3h8dCnNR8TrJ092DPOn0mwt+oZZqHMFlN4jIsg?=
 =?us-ascii?Q?MVEh9fj9QMRJoqhf+dsezcovtPvIkbq2PiGxZtHss/7dj75ccYcxdwlsONMl?=
 =?us-ascii?Q?gtv/NWt0EG8Vg2ynww9q6JyHhhqI90OH40ZexDbTf0gB1OEJQrPYBcWQTMNC?=
 =?us-ascii?Q?MkGqPOJO2xHjVTFFF6P2N1XKP/k384qEDhxrLsVZcoSLzze7XCMsFWzTWoEp?=
 =?us-ascii?Q?vV1W/DDcO2e62HaaaZgV5iwcNHQweeC45238sJrBPHKugxpGJ54f9s9lwm2z?=
 =?us-ascii?Q?oDsXDh6Dho7SgV87n1TSSYbHBdb8yvG1VtU/Kez39L73a5sVARzEn8udPg+i?=
 =?us-ascii?Q?lTRGxW3RcXP2VK6P1QCXjEU6KoyDdBCyCc69IqupNQ9egcagA1tBONQUBk/J?=
 =?us-ascii?Q?CX+B3wthF9IJIh1rhVqCviNoIA71QYd94DStpI5ESW4aUJT95a7WRrkwrhHE?=
 =?us-ascii?Q?KH9OMgdT2Vr3CjXEbhOkalNy5pFAGnIwbtJlccyOV90sBWmD3Uyn+1/wvydu?=
 =?us-ascii?Q?XTT+2N6cHhQPoUTOhmehcAwgJJ/ka5giPS1fuU/JDfBM6z+XdlRhCISTF88E?=
 =?us-ascii?Q?RhwHtRN4Vzn+roKPuV+0v3kvtz1WhFbc5b2DhFrAsmQq3c4w04LwsRoZNmIe?=
 =?us-ascii?Q?xagp5S77o2kjD16p75rgPD87Uft6wQn5+bSDWAkY+S1I1N3/2FJzo/LQH0gP?=
 =?us-ascii?Q?+YmX2u5R+i7PPc1xNu2t2Z02h+XMns8KlRX7zdZpy2GJK0uUOSGVJ1yfj4ef?=
 =?us-ascii?Q?RjAdbKPaHvhSe+dVFae6otRRFKRw1DYGqsWdfhw8niiKRHWXFLfu8TntuKVz?=
 =?us-ascii?Q?KQyAGY0w93cRnNHiKrJVtMjGeKyRk6vNR0rNwZ5NK4HnCipUeYHpde9xpXbN?=
 =?us-ascii?Q?hNc7B5SECZUGuEmFpP0FdWWyEWosTEqcrbFyf7dLKmKHVdshHtwnd8Lcdd/H?=
 =?us-ascii?Q?ihCDCO5RiEid7hWzR9NOJKKini4knrunh4L1pklTQZZLq+NntCnV+Kk2IKju?=
 =?us-ascii?Q?xsQiWpb+zy2lAK95NVytAZnrwUZ4mXCEIN50N4Y0w1Yihx6Qo1YL/6DzYtMl?=
 =?us-ascii?Q?geHPWN9p3Pc+0nx/MiiR31tyDUbtE43vIboDi9uVjFy0o4zxZ0EmNzXwr8+u?=
 =?us-ascii?Q?00jBxzc30bE0POKjhej/WeB/f/NfoOmjktvFWAGpiYmxzG/myOecD7vSFPsn?=
 =?us-ascii?Q?9FKcsvdCjHZPQhmQdg5DbUjLE87l9mFlNa5+2Y5v5dWGFxdJCM1x+yMWah4I?=
 =?us-ascii?Q?n13YW/lv55a+0j8fhiXaNenmFrJm7t2Ewgmp/yxYlvM/pgCQDeumsg8Xv0Fl?=
 =?us-ascii?Q?VUvvZsaaD1hRl8qdl5rtCB5ADcOdlMoy5ZiL/6BudSnCmojw5E/xj/uVDYeD?=
 =?us-ascii?Q?ZZ+FZ1damw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a0549c31-aa52-401a-38cb-08df541e3a9a
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 04:54:52.1585
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OaNkMkC03yXnrgJpyPfBI0xT9PuUIFTFg52CNIjkN3FuyKG2OLhtfvitDW2kvymrTlqVXSPzzlqxTAEd4C1SIA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB363094

poison_by_decoder() stops at the last committed decoder and records the
handoff in ctx->offset, but cxl_get_poison_unmapped() ignores it and
starts after the highest DPA allocation instead. Allocations exist for
uncommitted decoders too, so their DPA is skipped by both phases and
poison there is never reported. Resume the scan at ctx->offset, and scan
later partitions in full, restoring the pre-rewrite behavior.

Also reset ctx.offset when falling back to partition 0 in
cxl_get_poison_by_endpoint(). Resetting the partition and address
together makes the starting position for the full-partition scan
explicit.

Fixes: be5cbd084027 ("cxl: Kill enum cxl_decoder_mode")
Reviewed-by: Dave Jiang <dave.jiang@intel.com>
Reviewed-by: Alison Schofield <alison.schofield@intel.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Reviewed-by: Davidlohr Bueso <dave@stgolabs.net>
Signed-off-by: Richard Cheng <icheng@nvidia.com>
---
Changelog:

v8 -> v9:
- Rebase onto v7.3 of Linus tag
- Include the partition-0 fallback in cxl_get_poison_by_endpoint().
- Reset ctx.offset alongside ctx.part in that fallback, suggested by
  Alison Schofield
---
 drivers/cxl/core/region.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
index df663f925967..1899c866d92f 100644
--- a/drivers/cxl/core/region.c
+++ b/drivers/cxl/core/region.c
@@ -2937,7 +2937,6 @@ static int cxl_get_poison_unmapped(struct cxl_memdev *cxlmd,
 {
 	struct cxl_dev_state *cxlds = cxlmd->cxlds;
 	const struct resource *res;
-	struct resource *p, *last;
 	u64 offset, length;
 	int rc = 0;
 
@@ -2950,10 +2949,8 @@ static int cxl_get_poison_unmapped(struct cxl_memdev *cxlmd,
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
@@ -3040,8 +3037,10 @@ int cxl_get_poison_by_endpoint(struct cxl_port *port)
 		 * (every committed decoder is zero-size): scan all
 		 * partitions in full.
 		 */
-		if (ctx.part < 0)
+		if (ctx.part < 0) {
 			ctx.part = 0;
+			ctx.offset = 0;
+		}
 		rc = cxl_get_poison_unmapped(to_cxl_memdev(port->uport_dev),
 					     &ctx);
 	}
-- 
2.43.0

