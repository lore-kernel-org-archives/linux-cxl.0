Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796799721;
	b=hYH/QdN5pnZ3ph2CnJWoh1557I+sBJZy5fYWP61eQpaFVj0uS3U+t4v+Yr2Fy4sMQomQ
	 NJrGpZxQ71wbNDLF8ytlXBxq4k8C6Ai+gpsxeIKOlDLI1B3Kd5b250V5mr9dgHGYRvqwE
	 FPZ6MJN8I3zWCsX6wWaDtqPBmaXplxIMclEPJ9rNUBjBomVB1kjx8k9gDpbmaadGXFhWs
	 evJ4m0s5hXXJ0KdQPLYSWTu7qrk1BUpHjwlABu49nb07q1Dy+Vpvq6K6aDBZDlf1el5d5
	 xS01+bPvXe2UCLHxymFBJQXq/HCXhXbik2NMDWxYTuGu8g0VdzKbOrZCO6vaPihJN/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799721;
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
	bh=JX8ySVxfshSzVWnuDoXULgjpyGS748NaYzTr4XRrGAg=;
	b=WeiWj0VwmCStuh7nbY5nSnbghr9IfuEmHUgZQh02QIYxBScjzncRwGdBjzfP5xa0rAtk
	 4ea0msCw6hRmF7lKSMgzmxzWu9njm+StXUMIAw3U6CNvtvdPF2HUkg0noaZ5UAYdGT+oB
	 0d8gphOWU6Pxb8Sq/cqBvDGtti9PD7HS5U3Tddu5IVrTZ98dv/EWCkoY5TWWKauGKmagD
	 gCY2oMMzA5wXcnfYxFgLSOUHLvou1OXLKKX8rG74yIImiGzI9aJB1tbdWLxN1ti8dB3jt
	 ggoWzqJG3VP4Pskx5JpBGUfifrF7VoY+W8Zewhby7znn6IrJ9UHSWKd9yo3jqzquIyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MLQtm0iy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.3
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012003.outbound.protection.outlook.com [52.101.43.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 458C6606A33F
	for <linux-cxl@vger.kernel.org>; Wed,  9 Dec 2026 07:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 458C6606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MLQtm0iy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mpvhCnqQk63lOKrtXKssdQ5G/oSEquuXBa86vDimnOMA/TxYIzLKcdBUr3YXWiZXVlZ2h30aciWUfgVyXXjAlm8TSOhqGJ40wJesRcCaye4SQnDptghqgyDogfPLpf8eVH81KuQEifBI+wtrZVTa2Xlvis/ao3SyZ+sTxU1sdu6u2Pa4MpoCeg+3jkTElf3KO/Bup1XY5tktXGn4gozP6mFniKpcMm+9KJnAVuozVQnPh++nlpYcOa127xO0i/I5oIGtp74MOrtcUtn5Jq8NnWmspr2bGOKzhP0jGkjwvQJU+vkG67N2pir2bDuhE+Id7CtWzsfGm6QjIeYuqcsi9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JX8ySVxfshSzVWnuDoXULgjpyGS748NaYzTr4XRrGAg=;
 b=VlJf0JhL+OKxVjlBLxw+H9J4JMubR7E6cZoUXJRcCZ/CL4IXc+M7K3CxZSESKg77lmwBVSN4903SXZH76nKoS0z2mwGWcBSw0dvI9Og9IR6W6KbyNwypc1aMHBIZ0SgwkD0pV8dGcr3O+K29HZbzGHEaVoYd2k03vuoM0Bx38JBK2meTAbcxjxC+Nh7Xv8Ppu09jymYn0bpJJecXO5ZHu8IaIFA7UWPJ1x1uwPbksQwkPdSrBR1bJ3lbkHDd6h59HveqQbXiQl7Swjz2C8SXdDizsa9S38xEOhJHbc/N3FmhB7LRa4m58F11X8OvHbEvFOuMwKuFYvifoiFo63zqdg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JX8ySVxfshSzVWnuDoXULgjpyGS748NaYzTr4XRrGAg=;
 b=MLQtm0iy8hop1BoxC3DahakbDvmbG6dZY7TF+Z43oyTeRfJ3D53Sv0jDVvyGPpTGDupUBW6Fc/6zFqvD366AAN50dY8ezcOuCyrxpFvM/i05Lo55UtE8K89fvuIzfLMLT0Vb+Tj8NfXdp5k+E9PMQpCU7hbClj1Luoj66xUfRiDOMGGnp1i3/ePLvbkdy67rKGrzI4SAfEBUH9K1KDUpQ7BHgWsC4ycKWdbfCCP57xEIzSc45BUI/6Qxh2p+8TyeIbME2grLuteVHT/G0NCbCBU4e1ogagoEMdOTxIPUJTvB3xYrXn51o4O5A2pNoJXxCs4PfnBhpcHm/bqb5/yZcg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9358.namprd12.prod.outlook.com (2603:10b6:408:201::12)
 by CH1PPF931B95D07.namprd12.prod.outlook.com (2603:10b6:61f:fc00::619) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Wed, 9 Dec
 2026 07:01:57 +0000
Received: from LV8PR12MB9358.namprd12.prod.outlook.com
 ([fe80::64c:99ae:83fe:13bc]) by LV8PR12MB9358.namprd12.prod.outlook.com
 ([fe80::64c:99ae:83fe:13bc%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 07:01:57 +0000
From: Kevin Huang <kevinhuan@nvidia.com>
To: qemu-devel@nongnu.org
Cc: jic23@kernel.org,
	junjie.cao@linux.dev,
	anisa.su@samsung.com,
	linux-cxl@vger.kernel.org,
	mochs@nvidia.com
Subject: [PATCH] hw/cxl: Preserve Set Feature state on rejected fragments
Date: Wed,  9 Dec 2026 14:54:58 +0800
Message-ID: <20261209065458.26340-1-kevinhuan@nvidia.com>
X-Mailer: git-send-email 2.50.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR02CA0143.apcprd02.prod.outlook.com (2603:1096:4:c9::8)
 To LV8PR12MB9358.namprd12.prod.outlook.com (2603:10b6:408:201::12)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9358:EE_|CH1PPF931B95D07:EE_
X-MS-Office365-Filtering-Correlation-Id: cc338254-a8bb-42de-32d9-08df55c2504b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|261102123227099003|56012099006|10067099003|261021121427099003|261022105027099003|261021123027099003|261026140227099003|261028144727099003|261009223027099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	YjaAncMR5etMFG+GQouYpgGbIQ2WpvK2g5xRgdno74PgW5DoooYD+NOCJFVBpbNMcZSEXivw4bOZKEp/o9A4FMGsWIxfG9tgCob77/MjM186jXihSSQv4HbWXVJPyTATLPbgZVjryGtGS/YnLKVvAp8BDeVF08bu+AXBmOfWFtB8cJ3IRoBZey1z/WKntb6uhg6AJA12XfZBXg5F2kgLi97KIjmZA06i0Ib2en5BhCzwOn/FY0EjnwvwIJHIme8xtC16Ek/n7sI6DCznJr1n7YNezwlfFYjoyzpeV0T5TcuV4Tw/CzK2EQ6R4hEk5S0pLVhaSfzFR6X9JzRvc31WFA8ErIGzomclsA1aFk3l21k5nMPlDDXNI4X8s0rRDFqt52XeF3i3Z4qnaWhCPppqa8beL1nfy5+GhwYWl2/9O0EYv/PzdiAoO9lB/E05kIQ1xCHK6W5DQlOxgBcUKFRskLGeOrS34ucr5h/5zF60DRpz/1gC2slVm7ZhVL05OR+5eDn7CHj0wdYsf2JGGZRzEC9vOJgCRyMQg4owX3Bk2TmdN7aF1bkXnUz/aSBphvS9t9pM2BX7ohbk+Z6VNPAXuArPpnIM7j+Mvr1CeVw9LeoFZVF5jnyiogj43zR/rqHVYv9mFiD/iKpgb+UwIXcycxCW2IiUddbvnMyLt+/eYbU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9358.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(261102123227099003)(56012099006)(10067099003)(261021121427099003)(261022105027099003)(261021123027099003)(261026140227099003)(261028144727099003)(261009223027099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?uX1Md3pKAz7y7ZwwI6S88QKNaWKw/9A7iQYGgebcbauaAUtgmgRrmm5EiLWA?=
 =?us-ascii?Q?hP45IQLbHPG+XMumdZywnnjAyrQExlmjYvESyi4uOF8+2QsDkGpZ8162N77S?=
 =?us-ascii?Q?2x5CUHwR8GD6CXjKfbfEdlFp5/h/DZ08w4UW7AagVtGG0Q5IfCnj9f2WmexV?=
 =?us-ascii?Q?vR1hiMAkH2Yf+YKTx4+N1FCfYtLlry477ikRMlSSt6I/tQHQWrnaSqTp3Rpq?=
 =?us-ascii?Q?kGlMppy8S7icsmDlUsc9OLxzfRi+QD6tI97/XpQgdRQusggsoU8Ss9v6xY/9?=
 =?us-ascii?Q?z/aH7Ew6C7xefkrfDYMlNV2p53VVHCRn88NWnLZQ1jHv4BgvFtGapyOwX5eO?=
 =?us-ascii?Q?5yWs9XjnbFe8ME1xqjD59J7w3MJNfv9dQkEcO7WI3Lf5w0eCtiydG1fxtqMH?=
 =?us-ascii?Q?wpBGhhMX6r404nXSE8MKXkV6pogV16w/39Cct1bg8GaZgGPbaHE8dkisLNuW?=
 =?us-ascii?Q?OdvFA9To2Va1PZSD8+dK1Z6w40bCk2KDIwG18RqZP+YYo5UlrV5GIBiIfFQC?=
 =?us-ascii?Q?pxhAYhWd/QO6S/+wwH4BuOodgpBdZ9aU039jVmjCAvtNzZCb72HHpZyXU/fZ?=
 =?us-ascii?Q?Mr0uuevYnRldUAL6cO3LJm63vWMlPLH6mc0kVTn5Xa8Q7cbuSi5wxG0ueSTa?=
 =?us-ascii?Q?SBsvn6Cj7AWqOduFtyS2nVHHaqiUZREUJmliUt+ZTLM1ax+LJ5yq5YgehL8b?=
 =?us-ascii?Q?n8rcy6iN6lnfqWK4pQmGrAqKmdCdIPZ6Pi1IQNu5eSP9ns6qNztb7ZwslLwZ?=
 =?us-ascii?Q?HYbRLeqn0d9QLC/DP7uRWJfV/IBImNUINdY2ywKfrW+6MGAO2YZHOjtP6pxi?=
 =?us-ascii?Q?49w7zuWquIE1F/4Lzsho3OcgJLRAVKR6z7Ynz/+th92HYkuTh/RG8hUq2K8m?=
 =?us-ascii?Q?RnWERlagrDmMnRsmBpRWySGBVzsDVxbL66acwzGA+nUavIHiXAqjNnhs2Dvq?=
 =?us-ascii?Q?ANWYpoUWgrp4bFR3lV/l1o2wzJQFFlczk6ouak+4EElscyvGddkuQMu2gSnS?=
 =?us-ascii?Q?USZtPHtWUT7leN1AuTFncqZlCqInZcFoDUYXfV/KcWbKPlxt/owLVnEYLeA8?=
 =?us-ascii?Q?cSv4uFzUi7OucgkDEBfSDAcXWXAe4eqSxwzNi4DsLW+O5ZMGcAS8NQgNJ+zR?=
 =?us-ascii?Q?1mMcavyyARn7AiLa1n7mJT5TVbYiGyHY3pEgQlkgebeaHsoIaiqJEINx/diy?=
 =?us-ascii?Q?+Af9dn3+/zkkUYIhV9fVOoBthgG2BB8AQhDb0dMAW4HKCBGBf5OyMOWkdimi?=
 =?us-ascii?Q?W4Z5M08vsHzirfrx4PkBHVNdT69yL6/U12nhVdudJWD9LQwpbAuX9L7n1po0?=
 =?us-ascii?Q?OomSM+4FSMQYOw+PyLFfvb2ZXQuhuD4uyDqsdjbSDNtOgkro+hMn9kNTdrv2?=
 =?us-ascii?Q?L+/OC3mk1HY4JDs0LPtIsJ3zbXgaOIeQvfSAJEHCkTCguy/kMzJOqc4+881+?=
 =?us-ascii?Q?aC5k7zCY2RTKnWDvb/GEToWtMv1F5tyCSRyZ5JDJrwCp+Tx/ih4ALeikEyS+?=
 =?us-ascii?Q?AVcxfYzA+++meuzN8rhKbPV4TZS0+IpkWIOhSjL8uR5FpYJiepyY0l0S/qm/?=
 =?us-ascii?Q?Xp0ufpTsBznKFmFmvlBzSQQFTHE9PcOmTxrNoQle1ZTtKvMMQpg8yhwCNnx/?=
 =?us-ascii?Q?mLwLrvQt8ebtmkksKkque49pErHpQTn8YdtMM+emAM41eteQsULA/vdGBNjU?=
 =?us-ascii?Q?U9sgt/LXVgNQGqTSLkI1yGNHdwcTnuQVGizLR/1j7T9yyUIq3qCevcBeVOEh?=
 =?us-ascii?Q?Rn5wT2ucbA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cc338254-a8bb-42de-32d9-08df55c2504b
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9358.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:01:57.3287
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: op5j8Jfxc70uqYPhOeVPmX5bXUlTZ7szJ+PqcObU0ieOzGOVAH61rxm4z5TVDQcI251PvK+ECK9i+zdQH8zfFw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPF931B95D07

A Set Feature INITIATE records the transfer UUID before validating the
fragment. If validation then fails, the UUID remains recorded. The device
can then return Feature Transfer in Progress for a later valid Set Feature
request targeting a different UUID.

Stage updates to CXLSetFeatureInfo in a local copy and write it back only
on success. This leaves the previous transfer metadata unchanged on
rejection and preserves the existing transfer checks and cleanup.

Fixes: d88f66741410 ("hw/cxl/cxl-mailbox-utils: Add device patrol scrub control feature")
Suggested-by: Matthew R. Ochs <mochs@nvidia.com>
AI-used-for: code
Signed-off-by: Kevin Huang <kevinhuan@nvidia.com>
---
 hw/cxl/cxl-mailbox-utils.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
index cbd6ebf..c18f4e4 100644
--- a/hw/cxl/cxl-mailbox-utils.c
+++ b/hw/cxl/cxl-mailbox-utils.c
@@ -1711,7 +1711,8 @@ static CXLRetCode cmd_features_set_feature(const struct cxl_cmd *cmd,
                                            CXLCCI *cci)
 {
     CXLSetFeatureInHeader *hdr = (void *)payload_in;
-    CXLSetFeatureInfo *set_feat_info;
+    CXLSetFeatureInfo next;
+    CXLSetFeatureInfo *set_feat_info = &next;
     uint16_t bytes_to_copy = 0;
     uint8_t data_transfer_flag;
     CXLType3Dev *ct3d;
@@ -1725,7 +1726,8 @@ static CXLRetCode cmd_features_set_feature(const struct cxl_cmd *cmd,
         return CXL_MBOX_UNSUPPORTED;
     }
     ct3d = CXL_TYPE3(cci->d);
-    set_feat_info = &ct3d->set_feat_info;
+    /* Stage set_feat_info updates in next until the command succeeds. */
+    next = ct3d->set_feat_info;
 
     if (!qemu_uuid_is_null(&set_feat_info->uuid) &&
         !qemu_uuid_is_equal(&hdr->uuid, &set_feat_info->uuid)) {
@@ -1970,6 +1972,8 @@ static CXLRetCode cmd_features_set_feature(const struct cxl_cmd *cmd,
         set_feat_info->data_size = 0;
     }
 
+    /* Route all successful returns through this writeback. */
+    ct3d->set_feat_info = next;
     return CXL_MBOX_SUCCESS;
 }
 
