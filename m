Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796619272;
	b=egnLbeSme0Jtz0jrpch6QR4ycUE6c92URIJ9/5XJgvaonxla6lE19nVb55Ov9oWq4K0a
	 PTHbhgpKDka29Fd+3NNdYASg3SvzC9r1Pd79Ta8ITkcZ9cO7fuY272W2gfg/DfMo5fD7B
	 zjPLc8jpZp80cREpyjb01oUx/LxxFhvyCQQIKTVIgLYKqlWsyBWqQd5pMpIXJ/pTBNaeD
	 BFK+EOQZJmAXOCYEKtGHDjzQEY3wKrueAtgydphSj7cIic1dA5sqUgQEf/i9gZccbgd+S
	 MXwhwcpdGoZLc19kXh2GpqPQZPlZ4fl+KzOkrXRTvKvj8FA9YS01C8qfRms4UivEevA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619272;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=QkUrfvBx//uOw6YvQfjojH47fZkLY2hQ3Gq0hyx8bo4=;
	b=fFji3wHqxaRyP9Qh7gXnMgrZKlyhW3yPD1dQLJ1YnOy0t0mcFGIUtTsI5zi5/2NOSPJc
	 u1vOW96VHR3qAW2sG3PjPhhiNi/hz4lRyLPs4tOQfz6QqjtqxLv+zSQlJhZVyL6Tl9HUr
	 8ugu9UVHvS6mGwbQh/7QM2X30dkuVX3wZIMzBnLQlzn0zCm2DzNT5g6ps7jzH6bmFfGwz
	 4w3ET5iOzIeq3oiOzcuGvZEz4t/e+0k3U66T8gQ673rAhRmG6w9TjbXSx0dK3AoUpGwm3
	 cF9AFlH9yGlRhC3d4vQ3bwLhDpaGJgkH6RSauSwcxljLKa61lVW1tEvjw7A36la4xKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MvkpClfz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.22
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012022.outbound.protection.outlook.com [52.101.53.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E42A606A330;
	Mon,  7 Dec 2026 04:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E42A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MvkpClfz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fUY07aXcJ9G1xCjRVFw9pLRL8cG/Pm6tRRWdVirBWRjn8LXIKX4jkHWEfayoP70vemLRBH/9ClW3OUU5RFSJCeOfru5VSqbOyAHcBWYrz0oEatH41lGbRY8TVhU8bTpddwDrpYuh8luXBzEHlsZ8Fjm/x6YtQn8Hxmnm2eETorP5O5ihBJ8+rQGrc/HTG5O/rMVFfKjXFuHjWiyqAIj8Z5UHfsBHVkW+tRBSioxsT/MI/uuUzObRaQjFhgb0G8uDYKDbLimkR+yKTczaycGnSd0iYf+c1TDFRRPVSIjf8nPGm7x9EatUUOUuirwoigvIDGXtDxs2a2OA1ANP8DiZxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QkUrfvBx//uOw6YvQfjojH47fZkLY2hQ3Gq0hyx8bo4=;
 b=cJ4AgXuq8jbIyjsUcoYGcefsquuLY+jJrdYg/ppoX11FCZLLMnegb8LfCYN7a/S06SX7R0F267+isbDVwvSmq4M21PkYfpW6hrliDos6pon5crhqPNsWkd5Nwy0EICWt8ErEbGkeOzwUjF9wInhTAC1vAYucJLB0SudEGLCRhAAw0Krkjd5AhMC7nTSGnb4HZEi7JbKN2vg6NKJRcyXg8RcxkJyI889Liopgw7IeLBaFNGhPxwhhBz3IMbKSTQfszYp6QL5wPwuoRkVAq6hsn+yhjDFbGgQDfafgePKnBmdFzsHTPoLS7z8w+2o5pFi9Gvh5uu87qXMGYQJmUpKOMw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QkUrfvBx//uOw6YvQfjojH47fZkLY2hQ3Gq0hyx8bo4=;
 b=MvkpClfzZInS3BQbKFtva6e+pfe4yPKA9GPsTqDO1+VC/w8nfvXTUhWXSYG5ySaP3XdQGdfO3JVkGYcmQ1KCcmEzGkJ8QWiNzZZQfzPg7nA3Bj0zG1ZhTgmz35+6rpF+WvpOewj2RHt8xSz9MtbTFP6JjHJBbtFppTniBjULu+jCnKQvhEJC0NdEcP+XSQqpuJi7WpIPa2/NufeA/z0Lou4FWVldOJhzLSHaPWRZwNKGFTjbLVFXO5ssQ6aGg6u5aftoNxcb78jzE7EuK4yg9w+itzDEVqI4eYxXOts5+wbJJuDZFBjbRohTQNpkjhgkqVVM1YnWB5peH0PV9y/bxg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by CH3PR12MB363094.namprd12.prod.outlook.com
 (2603:10b6:610:360::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 04:54:27 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 04:54:27 +0000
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
Subject: [PATCH v10 0/4] cxl: Repair poison enumeration regressions
Date: Mon,  7 Dec 2026 12:54:16 +0800
Message-ID: <20261207045420.24585-1-icheng@nvidia.com>
X-Mailer: git-send-email 2.50.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR06CA0236.apcprd06.prod.outlook.com
 (2603:1096:4:c8::18) To LV2PR12MB903269.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 03568bc0-8a68-400a-8b1b-08df541e2bc2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|6133799003|261009223027099003|261021121427099003|261021123027099003|18002099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	fQZeHTVRxxu99w+BerV5DYb1IUHWP/1riJK7cWZ53Y0iALFV0gwYRWobcoWh/PHEJGWMGyekKz8J//WsiFNJQkHdJ7r+nhZ6L5MXPZMrzDupITyNU4w2vsxCzPKwb46+U6lccFADkwjxR46gU8Y/NuTLfbolmIrtN7NdmZ1frWKwliNqsbHECn6U6YH3XP4fTfN+iyDh00DxK3Yg/psDKSJlWA0Kur5PoENEWG2L2Lwc0g02ABpvqMHSDzkXGt3SY0ZlES2YVEFJprRknFmrTTCxFWb3Jme6rs2VW8cPQBlbaxOB1rjEzsIi5N2FNFCPzeJ8Y2h16XOFy2peWOKaa8ful/gv4OoBl6WBPVPn0jnJY0naipPQQ0p6az1r8nxfVOa9GzgGR+aRVXGWHd7hJxAWXj70LEsSlf693AuX5pae46td+wG4EiFZwsVluBZEiQ+YMuuRc47tvCIYjtcs44gwqypnq6FYHpy8UQo91Beu4O/pQZ92OuHp3M+Idjzcu4M4fD7IndtIE/vb0hUn21CVIQtu/YEkuTjbAwF1VpVU1g9qzahOhS+iTXJlD8+yvhpX9Eut9V258C/FWNy1O2ohFVmrihAAr5kKikIye7J8+OXTZ5HG6kCvFScNDu33rjAxa6Rjt66PoE7v1Ejk6ZUiZbnKqIksLoSu5SXyQ08=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(6133799003)(261009223027099003)(261021121427099003)(261021123027099003)(18002099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?2dUn5fyJvlx1NQioShxzKFiNoLTTqku7yrRUU+YH31gQBJdxLCqTdicxxS1B?=
 =?us-ascii?Q?BlTnwaSJ1SbzTITdP3Pgj5nFa7QF7WHlAPO2TYGyVRQZYYp0w8wiFRqEHqYg?=
 =?us-ascii?Q?+Qkx3Jsqw8IQtJqOQgqRa4b8BgK2/h/lMd9/R9PQ2ug17J5RzNG1wTKuBOQc?=
 =?us-ascii?Q?ppr8PNvumJNt+clD1fgNcBvEt3GrwL4ekm9ErCUGDYFmikbaZMtHv1GfFI57?=
 =?us-ascii?Q?M2fPA9p6SnyNVfOKfNGVCSligj/K/l24KWu7k+xVZ+QDmWBh/Ov2YIXdt3pn?=
 =?us-ascii?Q?1CxU58qeWL8c62mzsqPT6GWX/Gyw1j4oJTARqAGr0l6VwoAOni4SKW1Ob4G8?=
 =?us-ascii?Q?Hk57JZvy5F/sd5519mmMzD8k3tFmJrdSQL4HBZCgLXdnbpSBk9+l0Gfs0+KB?=
 =?us-ascii?Q?a/ZqwGr7Zab3VNHZzzW5+3aMEf4M6G0HFjt5ptWFeeg1U+cSqGwfQlKs23aY?=
 =?us-ascii?Q?88y4EWo/Cx6juu3MhyaVGOUJxQWEhsft0z/dezY76yrOQdXkfVzOE0b0KerB?=
 =?us-ascii?Q?iIxlqmVKdI7iNq9e9vNWpTx036OrYnlljRQq8TkDWGpY+eUq+UdSwRY/46t/?=
 =?us-ascii?Q?DEfudW1zrPKjEZQtzs37dGnJZQe1BwQEb5spy93KvN6ploLxRuONZr/wuHAf?=
 =?us-ascii?Q?3ydA7KMYPfBdOx7vbk22CsoQqc1Gq+a4eZCGTpoScKGJSaRgMMPY06aHOjuf?=
 =?us-ascii?Q?MW7wMqbBMPV/03ypG8kDlX2UmkaNTKCWFLKoLtztKeKYUT6Q6HWhFit5cTLT?=
 =?us-ascii?Q?EypCDYxcw3KtEXdCWtuoqI3kOjBsyPdF5+zgLQSiB9k2SfGJUlZldKfy+sks?=
 =?us-ascii?Q?uLfaI6svkP6DiaTG4ggRSrOcLzhjNVXkJ47kQejZwfYrnjBV/nmWZ4BaIn5n?=
 =?us-ascii?Q?sWb7PjVCCkIn/5tQ998I5cNm2Mx+Eoig5tl+AR+qsnVA1p/FBSgGxk6KyOVf?=
 =?us-ascii?Q?WjPKI7lDKkpmo5Tpekq7vUeEZS6DVDXjny7PM9lw3CNWhhfV8fmtBT48+ftF?=
 =?us-ascii?Q?Oqpatjjmdx3lF2Vc0LhDmlWS94nxWU0kpeiJ0ZH42IrNzdHVmd1zmEXJB7N5?=
 =?us-ascii?Q?WrMAZNjOFjH+6qjpochrOmA7ltIKq0BrUy+42SO+spyvBTD08oLUlbtAxNij?=
 =?us-ascii?Q?yLETMUzgoPOqTSE6m/B8i8k5ofz2R1ihPGUaFSYBUbAHypU8EEsaP7xo4i9d?=
 =?us-ascii?Q?K787JSfMRC2FU9nWBCYJ4CLQ92fmMLLYi+zLr0mlQZtrVakGPyUYr26wvZB+?=
 =?us-ascii?Q?xoAiTHyhMksCASS2F112D3voWoRAzYLbQGwBkwEcEq/eo8nGvxNywD1TAVgl?=
 =?us-ascii?Q?nydSxNmBmCbFL2iQWYshiH1K197WoHDInP6pG8fm2fjbEHJLIgfkUx1xWmrb?=
 =?us-ascii?Q?rPZwU+MEMeG60WJkQVK54yl4dkv/Xohy5t/Un2zUeAEDlUwmowUEUeZz9p+K?=
 =?us-ascii?Q?7G6Z1teYeOY5kEJkWV/7h+h5fEnGMwOP0fVW6MJHdxcu6z826NWGd6YsoehA?=
 =?us-ascii?Q?NGRug43YAY6l8QSJEOzpO6WrJKbclYP3ihVh1pJwSUqfsF5dgdPjPQ8dBYuq?=
 =?us-ascii?Q?yH49RNuTbBV6ZvJoBuitCWppWiW/GfGy31hHiu6vXMnOkUZAIL1MPXVPwEQt?=
 =?us-ascii?Q?OzNJoOMvQrcFfoUKJKNrNjUZhVP+GQj4RRLwvMDRpc4Iv5DOKeqX7PLPTzB8?=
 =?us-ascii?Q?JXPj/lh0Tk6ty544gZ/+5EDlcN3eEhcqUHRXDmOMN/EOOOtualpXuJTDr+dc?=
 =?us-ascii?Q?wW/nTaTDjA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 03568bc0-8a68-400a-8b1b-08df541e2bc2
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 04:54:27.2799
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hA4qXRyw5edZitkU1BxZUl62+5JosMGwreTPnWd0EBD8I0tJErxwJ7WCi7ewsJrgQyI2keWa0R/yPfh4K5N6HA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB363094

This series repairs four poison enumeration regressions introduced by
commit be5cbd084027 ("cxl: Kill enum cxl_decoder_mode"). This revision
rebases the four patches from v9 [1] onto Linus's v7.4-rc6 tag.
There is no intended functional change from v9.


Patch 1: cxl_get_poison_unmapped() ends the partition walk when it
encounters a fully mapped partition. Continue to the next partition
instead, so unmapped poison in later partitions is still collected.

Patch 2: the unmapped scan tolerates -EFAULT for RAM partitions but
leaves the error in rc. If no later query overwrites rc, enumeration
incorrectly reports failure. Clear rc before continuing past the
tolerated error.

Patch 3: use the ctx->offset handoff from the committed-decoder walk
as the starting point for the unmapped scan. Starting after the highest
DPA allocation leaves ranges allocated to uncommitted decoders
unqueried. Resume at the committed boundary and scan later partitions
from their beginning. Also reset the offset when falling back to
scanning all partitions, as suggested by Alison.

Patch 4: cxl_get_poison_by_memdev() can overwrite an earlier partition
query failure with a later success. Stop on the first error that is
not already tolerated as a RAM -EFAULT, preserving the failure. Move
poison_efault_forgiven() from region.c to core.h so the memdev path
can share it, as suggested by Davidlohr.

Sashiko reported an issue against v9 patch 3 [2].
The rework needs to fix the issue between two phase scan, so it
will be addressed in a follow-up patch or series.

Changelog:
v9 -> v10:
- Rebase onto Linus's v7.4-rc6 tag
- Patch 1: No change
- Patch 2: Use the poison_efault_forgiven() helper, which is present
  in region.c on this base, instead of the open-coded check
- Patch 3: The ctx.part < 0 fallback is already present on this base,
  so only add the ctx.offset reset to it
- Patch 4: Move poison_efault_forgiven() from region.c to core.h
  instead of introducing it. poison_by_decoder() already uses the
  helper on this base and is no longer touched

[1]:
https://lore.kernel.org/linux-cxl/20261020051403.14186-1-icheng@nvidia.com/
[2]:
https://sashiko.dev/#/patchset/20261020051403.14186-1-icheng@nvidia.com?part=3


Best regards,
Richard Cheng.

Richard Cheng (4):
  cxl/region: Scan all partitions for unmapped poison
  cxl/region: Don't leak tolerated RAM -EFAULT from unmapped poison scan
  cxl/region: Start unmapped poison scan at the committed decoder
    boundary
  cxl/memdev: Don't overwrite the error from an earlier partition poison
    query

 drivers/cxl/core/core.h   |  9 +++++++++
 drivers/cxl/core/memdev.c |  8 +++-----
 drivers/cxl/core/region.c | 27 +++++++++------------------
 3 files changed, 21 insertions(+), 23 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.43.0

