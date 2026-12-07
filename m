Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796628936;
	b=Y9p4/IZGeroEVTmQ8+ynpv7seVLVaf6Cwnoydk6PC05OMz9Wjlq8nq/UFvvqtnrllnDz
	 dCZpORcQPFoJ9FcPc89XxIj/Gbkml0jjvEGyBPaeGjtfXrvyBQtJih2okmFgwg9Ho32lQ
	 je75oRjx1hX4hetHLHN8byyVfAmQZvoOOnqVyvvMIUGlFZLn/B6DBUVjCR3qE6MB8msfu
	 KPdQ4UDk9eep6aXTm4pzCqpKU/yd8LecxfyW8r8U8kw9ANTFGYGZpUt9rL1z69v9P/nJz
	 2klD8M9NJo/GGuJxjjzokuRM8d+hTXLtfTzE+9Ys7Q9UDx2bbQsIoN9ikFD/R1SPviQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628936;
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
	bh=Mr0bmzlP+b+TZw4px8u97yNx3xMgw9Ur62Eti80GscU=;
	b=czbc3eyj4XSWEnMvDoDgD88w1MkfW+1G1EWJ5eSQ77zqcuimXnSvRR+W1BWeLPdRd5oV
	 7zW6laJVsvRC/p6LJ1p7JaJI67sCVI1aCjnu4n5fXSvZdEGln+dqvlooAAUAfqQGy3Dba
	 bF38jLPJqgTCFIGYPCQiDpl/EjbLgbAFrRh8XRbuFcgMbllBAzq2+MtYeelCXhKqn7WLQ
	 OOOF+lRcGmuI7CsKQ5HkMHbCZQCksJ3rCtrP71BssvYM96Ay2InO/BkqH8McV4QSC0xeZ
	 4ylnpJ0eNi3Mti5sJUSbj8CGqZ5SR6iPbgrA2VWtnFJjREpzmQVZA07o5BOEcPNzkDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gQF8x5EW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.25
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010025.outbound.protection.outlook.com [52.101.56.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B782A606A31F;
	Mon,  7 Dec 2026 07:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B782A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gQF8x5EW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AVCWy6eM0RsRx0tP8XF2Pd1BGzm9dfExSRssyez6kkUUJ9MGtKOnMQ6SIJJUWZ5H8vEJmMyVNuH+vnAbXsd+Ycb/Y+zU8j1Vd92vjEpDrFqeMXdf4m1x5C/X9CASApi/rQ6eg/2VYLxsJy32sv2SsxMZPA/7oXc0OnZZF6lygum8Y3pHww8+qm50dsVJ/b22C8Jje/gl5nezPgBILeoJBlXQZ9aza0PnwMR+RIJjIhFdVJFPyo+Y8/jYGqt+b1EiaukrtjJNjT8iArRu2pC2Hty0SDGC/rYFZKJqybzAoXK+4OyDnwnV7DwHg2kaPVYPgKge/c9aBqkwvRpiufyJhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Mr0bmzlP+b+TZw4px8u97yNx3xMgw9Ur62Eti80GscU=;
 b=XkrrYwaWtC4OOK0EqSVo0art873NNYTn1xnJwUmoRzph53iFSmZR5bkoTO0PiS85nvpqYI/0GQ12Na3YQwOnOrRKJ5o32+hpJ8HozbUSq+vCYbsYYotk0v8vWhW5eyNHtjN/lVe9H+eXmDudAQ3sTy0FpD0XOArcRQjw1l66oBiFnXpb+wkqtdgUTJIv9B5Vmh4DFN89pvX/RRZSFisBtjQiF8MMx9AYmJzhBynrwyWzvhl1F95YC3Zp7Uh3IUInqwmoEccogo0EKUr9E5XleUhJe/VcvvG2GBAgDe2On7Qq6HnXuZXiLfZ33Xu9yL5Y7BqusWQtD4Y+lWkpQLs3Ow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Mr0bmzlP+b+TZw4px8u97yNx3xMgw9Ur62Eti80GscU=;
 b=gQF8x5EWYmQ2NtqB8NANQou4vtR95/T2D0+/UfOttLXK69ZEJ2AAhaXFK0IiPiR0yVhyHK23PDW7dPgoPPQ9ZsNAxNK9BE8PvMqAPWu0jOa/y8f6J2lTPE0wXPNo5Q94jktu1EazNyAN+MgjoRWbPMAYamoerkOG2doGR6vvSmLg2UhlcMz7WLZSs3JJ7m3MpkaixXV/tnfjB+xEX2Cxv++pLmOaxJ5hQO8B9pSN8BpA1qidpQ7t3uky99lpGFMrTLIxuhovVYhGueoYun2ZjRGXy/Y4WLDUkH4rc1FLJK6cmogTK5R2Xt+HcBvvqeq/RASALJt54npUwooUEQor2w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by PH7PR12MB6441.namprd12.prod.outlook.com
 (2603:10b6:510:1fb::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 07:35:31 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 07:35:31 +0000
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
Subject: [PATCH v11 0/4] cxl: Repair poison enumeration regressions
Date: Mon,  7 Dec 2026 15:35:15 +0800
Message-ID: <20261207073519.66191-1-icheng@nvidia.com>
X-Mailer: git-send-email 2.50.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0041.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c6::10)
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
X-MS-Office365-Filtering-Correlation-Id: f67d9ba4-8a05-4528-56e0-08df5434ac39
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|18002099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	JmYfzaw3oavUh949So2WxvrMFiaAiafwizAoeGXoRlmB1tYFLHWwqpP2xrHiXTcjUihb2QyYrAIqiKl5jEiz3iUUYCh2XFrUG+FISGTcJyv0XNEy2dW+6HFveKKn36FMynxPmUxz1ZxuXZCsaaLiw8hsII3G/1O08Y2xUcDw1ac/8xFurjffMCHNHqTljK57vvrN8W5ujtOFSoKeP7w0U4VD/5uCzbh6eHPF5nWM8VmYN5kyYmlTTxNyqkOeUB3vXP5EJ8VnVyDGzJ738KjJcNXbz+th2tODe8WZAfJ0mPGbsPu1xtzVe0fHbFA7MgmhzdTDj0d9ttamqOqKr8BOe18PAuiIq63yppcVIectlXIfWPDXmlwKV5fGstk3yoyKlHaB3iz8H+PeR6rzbzXuRIE+qxqv0BTC8vkilLUj84yeHmLIkl/GqVSGOM2AbHTEEKjd2kLsUQunJ0ypn4h+xlmzeGEwfKn+jY55GwbbgSLh0kA8abA6RAq3vtQUtTD56ot2IvtOlHSoUCjK0XsSjYWLSuKXKi8NKLtFElIabkgN9lTNd7YJ0iYPqOdAcxXnRUR8b4vU4GR29Z3W3bM8zBzh5DQc6ILbMDIa+JuFKt7ARd3z/2ywEuTlwnnQgnePpW4MmjZRBOwLokZEJTY5l93L6ASOMRvoWyA252Bt/0o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?w2UmWGYLfgNmBg0CzcNVpV4s/9IGl5w8MoX1nK0kKXFtWcvn3LuLsJ6trAI5?=
 =?us-ascii?Q?8FewTlsfGy4jHf+51LKZkXR8fB7ZemqelqkngklH3o5Z9HSBbKONrXUjoQWk?=
 =?us-ascii?Q?RgKdmtKdDpIcbiH4mC8y+Q1W4xr7prz9rn41DnM99NpQiiRccrUOoei+GbuQ?=
 =?us-ascii?Q?IyZ3Wz6vCG6MnBMM4OeFlaQ71WmkJ1b1Yar2bsgWCMeKlqD3L4qVZVtDDudk?=
 =?us-ascii?Q?IdrH37rqtZoFPkQTXTNvqQx4ySAiJwlOybZozD/E8oAUwvQ2SDczJRvCVOSq?=
 =?us-ascii?Q?/xUxP4wp2I4CMzM3w8iHKcy8JN/hWbN9gfZ5BjbAWkH28hmEllAwhQUhYJyf?=
 =?us-ascii?Q?rF9QyStnV0OrmqsjNgbjuCNXIXQNfSkFM9OKItzbRaE0gLmPF4DTyPYcpsDp?=
 =?us-ascii?Q?YbNVjT9UR7EQLccUEpn6kdQPxfh7vk6KbG/+lAegvY7XRNQNCJJzwTcIvMSC?=
 =?us-ascii?Q?b6ujhKUeYshZszGWt+cGxLQGW4zlH/o5TMHT5WEbJOp3iSE9/13ozQJjr34T?=
 =?us-ascii?Q?GDcggTfmTS1IilLbPht0uTcbRy0O/IKDZ1tXUGwmgPHVwEEMpF+CrMTj7Q2G?=
 =?us-ascii?Q?IdJOSdQAO8isAbRo+kjSC+J6Uw85tEork1FmTkL5bp/J6HPCxGa/kQn1vtuy?=
 =?us-ascii?Q?Ni+zzbGLGEmB6RoW56WZginGEEpagkkWCtKKtNotSolTUA/XBhrY8hP4zlaD?=
 =?us-ascii?Q?rrGwMrtTfrR9Q1yuU11HmPpreOKP4TchwvjFFgWFcYxt2xyZnXUiOjXWn4Oe?=
 =?us-ascii?Q?2WUXDIWsKJUKPPhAYTHQgTDtFRZPmhiy8sIiRvuOy14REsCilDH9qCsYx2ar?=
 =?us-ascii?Q?mSb8xBF41SsO3oGGpDqMikWwmBdQkuxKzxwpmJ+W2B3IggBRY5+oXXRncCqn?=
 =?us-ascii?Q?7HMpelzNtajGRxIE7mhuZj3KA1ke1YGsKBSyBOZrPA7+8QBg6zKEau17aj4D?=
 =?us-ascii?Q?9Y7vMspGAoqCouF7alrNJYKpdRR3uT5DdZ+lLkg5XeyhPjTjl3A+RT2AWS8r?=
 =?us-ascii?Q?ZixOGvdwHFOvXYTOScXXW5eajOKDZr0I1+L29vTfYHhGHI94JVknts0cj+mJ?=
 =?us-ascii?Q?TQC6IuIsGAp4FDZfilttK7dyyT7kwwok2TRDPjH3COoR4inbOA5dnfApD8kv?=
 =?us-ascii?Q?zxFGIPklK5nTambxgtBpPehPUBuPOuihuB7HqRazUm26qtfFd/E9OSo3XmqF?=
 =?us-ascii?Q?yMUDLP69xvKdivmcUfal58dTdSi+xiYo92hYytpEMVW8u/XIEH13z1pduU3z?=
 =?us-ascii?Q?HQ/KrTfkNGOs509BMbtxRN1D5tyC86MhEa21WWOwMSsOrZ+NZV4ZxTk3Z/HS?=
 =?us-ascii?Q?Se9GkwCGMGX2VZfFo7nHyKFTO7UemsaeMX9iruVvNDStAK+lw5T9urBUe7CX?=
 =?us-ascii?Q?WOURPSzwMYdBNSX9/ouCdrDdGMhK3MoBOnFn89S/9cAXcPsNeWNuQLSSYGd7?=
 =?us-ascii?Q?VgRSLcy5+PSzF+k3NwIrF/hP1Dk3Ykd0PfhO1hfwyHmbOMQKOTeg9kR4MKWk?=
 =?us-ascii?Q?Zsq50HMY5VIfTclvu2jRKvK5g51nHOOqyoGbrJRBm5djC/RMJZLSCHUjtMws?=
 =?us-ascii?Q?slYZgQWm0A+0LH6eBR47YjMWBB80vccwWzdD5rYdTBskEyg7kJitl4bMu+Fa?=
 =?us-ascii?Q?MBphR0nIYem4t+dQilM9iTsCcQPklwBsZAWXUyEMU/Y3DLL0UB/o4BHnEkFP?=
 =?us-ascii?Q?m1IvjplRnrENdvRKnFxP797/7IE929VZ/hR/av7IcOZ5SDo2kS8+19UkaAxQ?=
 =?us-ascii?Q?HaoUZ1acOw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f67d9ba4-8a05-4528-56e0-08df5434ac39
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 07:35:31.7328
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qvKJvTIH9fMnShukJXzt3QQQyaxHTtXcEO5/sUT24FRnbrB4hb2zgQV3vD+6GEMYOLBz77sVCCXNNzTHCbSzxg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6441

This series repairs four poison enumeration regressions introduced by
commit be5cbd084027 ("cxl: Kill enum cxl_decoder_mode").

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
from their beginning. Record the handoff each time a decoder is
queried, so a decoder that is not contained by a partition, and is
therefore not queried, cannot overwrite it.

Patch 4: cxl_get_poison_by_memdev() can overwrite an earlier partition
query failure with a later success. Stop on the first error that is
not already tolerated as a RAM -EFAULT, preserving the failure. Move
poison_efault_forgiven() from region.c to core.h so the memdev path
can share it, as suggested by Davidlohr.

Changelog:
v10 -> v11:
- Patch 3: Update the poison context each time a decoder is queried
  instead of only at commit_end, which fixes the issue Sashiko reported
  against v9 patch 3 [2]. The ctx.offset reset added in v9 and the
  ctx->part < 0 check in cxl_get_poison_unmapped() are no longer needed
  and are removed.
- Patches 1, 2 and 4: No change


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
 drivers/cxl/core/region.c | 34 ++++++++++------------------------
 3 files changed, 22 insertions(+), 29 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.43.0

