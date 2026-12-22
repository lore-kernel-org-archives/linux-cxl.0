Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797929388;
	b=vFCw+S4RCDo7+ySzflrqDCJaq7OcOpBV2FuEvmJE7SZLZLKHG2LLU6rz5kMpdw9SSeeI
	 8b6xqNZgyBeuJbqTBLqbIlr/oM7zM7Vk2M9oNMeoLyZmZ0Xl3MiCi61meVAOJtPZaluYg
	 357W1M+XVx+cgD1+10OUG8QRdM18IJkYFL+sCqGgcAZ1pKm4vsjGX3DbzxZGeEiNIg93i
	 jUiGoLESTFPHRLtqq72lpPhCiGZkIh1ROskC9arikj+do8X1k5SQxc92uBxCXkq4kRa0u
	 wv4J3v5PUwhtywRGIzhuH5nC3tQDHhg40OUHPslX/9kOWYZZexTm9y8meX3QAKGOwPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929388;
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
	bh=4QHfW2iLGMBT/f6yFapnbIBIEddA+OXAs9Zr3JwJOVQ=;
	b=WAHhMZYw7pL8lQJBikeiCrt9KLbFBLZrniXEwK2iOZNoVNmCXec4TnLgmXh1IWx7hjq5
	 Zkv90ZlhCq7VNHTUyKgcZFtWm1yGQO82a67LZoIz1h+o6ynyNZxcaKZYGfyt8FWzotALS
	 5aI0b/x3YmcO3ubdh4efjNsFyRkjBKBhTo+ANGr/qffiO61RuSUi7M20kEe849ikbhfh8
	 r2w2rmsW+Ultpoy1t6trzcDnGABakRshjzT10WfIYpUbN9Jh5iGWCDXhekQVez7kogrrA
	 0ZXyWNZgldNlsXvkmmLe8CGqQZc0uEjZYqjs1UTycxdsXnTmJAzvpxTXQtVE0Icz26A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Z8uunWjj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.58
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012058.outbound.protection.outlook.com [52.101.43.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE4DD606A31A
	for <linux-cxl@vger.kernel.org>; Tue, 22 Dec 2026 08:49:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE4DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Z8uunWjj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r+Z/Sw4z8XPuQIk1ZvK11XUF1hvsITvwbL6WAQjboDeaK/9pm66IeB6WMMXG6ZGPYvfqnm7cqfs481iprmqHo9U8AOVathA6L0bBOM2e8ZsT0OyMv78Ovclo0bC4fo0un1DvsR2Vy4C3zF8+xnomWXQs9f1VyHXZjuFoB8dNdd3KtKS0gzQWkv0qjp8obB1RpcudYPbH++Jr7EgK6OhdvBB+pkIuo8AnJXTULtVBoVjgC2NMMG0dnxZ0+hXav/iwJ70on87haXad9jQ5jIiSr+lTlCDTmbjBygI38pvsRvKexHIIu8j/hYFJVToipJORnyy9+U7BKML7yq9C4xiZpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4QHfW2iLGMBT/f6yFapnbIBIEddA+OXAs9Zr3JwJOVQ=;
 b=h1ztdUNFoTxbfEoggKeyWRM7tzBNK2z8nA6wLcBTsK3//Rar+tBDaTKB9ucTD98QSmDSpkarHU8wSmVk6orTG1QgMgwOUgAghTu7kU/lfUbvpBPbFDkQOcp/UE0IjuUYjIBNfJoF4zdVVDhPqkInuW0Twn5rneTtPpIYIOY9CQ3rxNfH2ek5etyP2W4N2GOOO41usLSejUN4BS4s1IrWRgI7Ett9+PL3QBr1xqZecCjeu0hdWFKqMtZKEUVkhi4ukYsfld7w7/jyCZlbgo+BhAvzE0aDEgYhdm2g1yPLy4dJyEa8pR2SdVuS2rIumbMsBE8SECl5tKFoTaxowVzsDg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4QHfW2iLGMBT/f6yFapnbIBIEddA+OXAs9Zr3JwJOVQ=;
 b=Z8uunWjjAId5D5F+mkTQ0wQ+xpZNHsCsvMVel6B6WVr2g1XOkX/lZUszbxk8VHSg8tkRbeFePCLvHXanClyEAOQYX+t7PFTJVWqwMc4Chvp94SOCaUEVYSlOkE/DsIQac8kSwY4RtWSA8UMQy4F4VpJGLv1XmsnYS+8Sv5o9BTyvaSeCgAEARmydAb7Ucw+XgXbCoD1WDhuie7ZgRS/mHBs3qyybdHrl5u5KnmcEO8uQFylYduGEG5wrwY7Sn3ZGAL/VUeDMnz3jaGM22pfaM86wqi+XjFZK2tBloTHTtwAp4fKkqNsqcVGTG5HZ4OQutSgOYydVh4MAbUwpNFTgjw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9358.namprd12.prod.outlook.com (2603:10b6:408:201::12)
 by SJ0PR12MB6990.namprd12.prod.outlook.com (2603:10b6:a03:449::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Tue, 22 Dec
 2026 08:49:45 +0000
Received: from LV8PR12MB9358.namprd12.prod.outlook.com
 ([fe80::64c:99ae:83fe:13bc]) by LV8PR12MB9358.namprd12.prod.outlook.com
 ([fe80::64c:99ae:83fe:13bc%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 08:49:45 +0000
From: Kevin Huang <kevinhuan@nvidia.com>
To: qemu-devel@nongnu.org
Cc: jic23@kernel.org,
	junjie.cao@linux.dev,
	anisa.su@samsung.com,
	linux-cxl@vger.kernel.org,
	farosas@suse.de,
	lvivier@redhat.com,
	pbonzini@redhat.com
Subject: [PATCH 3/4] hw/cxl: Ignore byte and word writes to read-only mailbox registers
Date: Tue, 22 Dec 2026 16:48:52 +0800
Message-ID: <20261222084853.99230-4-kevinhuan@nvidia.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222084853.99230-1-kevinhuan@nvidia.com>
References: <20261222084853.99230-1-kevinhuan@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR06CA0001.apcprd06.prod.outlook.com
 (2603:1096:4:186::21) To LV8PR12MB9358.namprd12.prod.outlook.com
 (2603:10b6:408:201::12)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9358:EE_|SJ0PR12MB6990:EE_
X-MS-Office365-Filtering-Correlation-Id: 4d9c2f87-5cd0-4fbd-6857-08df600886f7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|18002099003|22082099003|10067099003|261026140227099003|261102123227099003|261021121427099003|261022105027099003|261009223027099003|261028144727099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	DG0nXvy9mtxJwPXxWqQcatxj7g8A/NKOW/eRj7tLmXUnKc/CO8DAyDNPMvYsJY658dGYp9nHkWXolZyoLGRhUH8+Va+Th/dXpSEzCqt2bhn0xiMhVuMyX1tKdKl/yOEM4Z+JaTJiE3fJTJERahxj4PxBAqGS2NEwgEzdl//skosPw0KPd4oAHHtA789fyhqDBuTUw8crsTxNlg58OxQrbX1+gBn8Ls01x+xzGu30flLzPj8CmTfA0a9q5QcpKBFxqzrn+m6vU7+Cdq6U7TlDx4qteI5YJBLMT6X9EeJNE67/D2ItvTN94wtiK59KoHjF3Bb7VPNp/c3kGJBd/WXwtVFolYZj35AbSUG/ZAI4b/tSVBLa08iaFubPrC5kfhkNoT6K+gRWY1Lb3FTqkwhpQ4mA1leJ99SOQrKlzu0+FxCyZPABuGmudM6QCypTKOq6InFF/VxMjNnMTYpgcP37V6MFMnUZIVpKpBtVBM+Z5sZ/InjJQ3M1Oay9X/nnsEM4MKFoCxfpulMAGWvGNHK27Q7Nk31c0OizJDSaSarLOVgLPtfA+FUDwhPSz2EjrzeAzmMFHOKyHE+juyzw1+Qb1cvrpj6n3/PpaWgvo2nj2qzDNLaOXWw4vCNIL0wAf8eCVT/ouDY/sZJA90tY+aFoYw1cnQNCaf/+F22sw95EKZ4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9358.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(18002099003)(22082099003)(10067099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022105027099003)(261009223027099003)(261028144727099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?d2XEsuj26PlTD1D6OzXA3MNIp3Jvqk8xWWox/dTpKVLk16DABY7Qk2sygk0f?=
 =?us-ascii?Q?6sjhE5lHfZiLNQ6yQZeeTXIjwNA0Amv4HH/Tn/A2ZLj0X/ugIC8OoWJZQT/D?=
 =?us-ascii?Q?E1aoWDhn+CSJh+ZNC9/kG9NJ/lgSi575dXPQU5P5GLYt+PQo4Rxj2uEn2yMi?=
 =?us-ascii?Q?lkJtTcRR0JuBb/zE5y2nqxw8agU7m6nBasUNXan41OSCs+aacI4VH4rMyZM/?=
 =?us-ascii?Q?TO21T+ZOV2ifGCQducMvbNeMptCqv2XLr+dqWkMD+q4m13RT1eOeKUDVfqei?=
 =?us-ascii?Q?sq7CuKgFaZRjhfiYxN6YTRmxMSaSpqExFmfUM3YxtgxGFFXZydBF8R8CxCOy?=
 =?us-ascii?Q?52pYBOA7bfD5gc4wrrEWgX/bWwnOKdX5zhyUgwUc2m+stuMKsl4geYz5emh6?=
 =?us-ascii?Q?bZS/kTPRlLeGhOwQ3W+cOPEE0hDV8Rio/PbAmRm4c1ukhFRJHlic/3TR1pGt?=
 =?us-ascii?Q?9UtPkJcZuBDywzh9g31mp3wHkpG0jqTxqw7hcZIQ9daGORi/bKJwS75hv2pI?=
 =?us-ascii?Q?hWgWdXX16cayVhSWQxrAAJ+QjmhRnDdYoYgQQ4NB9Zv4P/h+5r04Im1dnuWn?=
 =?us-ascii?Q?2/qY8ef3+aKeSonpMWbfEjcZDECWCqw0AOecRFMHF78ptn1sSR8tp6VORgsq?=
 =?us-ascii?Q?LfomhtItj+6+nA3ge8eTfzNIemKAsmtziy0h2mhpRlTeBF88nLPo1up0oBkh?=
 =?us-ascii?Q?10wPuX0UMVGqLCZOi0/49G92TziP99zuukkahCeoyPXOBLv468AM4CCgReXx?=
 =?us-ascii?Q?xLTOFEZ+bNfJMdW+L0Oo0715fLCUekjzxG7NAq5kcUrHCRCIdzGdnaeETNzA?=
 =?us-ascii?Q?EghSFmUOrcWmQLuWrT2N5IiG+tTRAPVNtWN6YUgjgKf66ptNHPZ7QvWo7gmH?=
 =?us-ascii?Q?XTNfu5VisfiMwLtOEfX/ykoUYVYyDe9D3VxOTaCC2AVXJyJoai+XvKiCc2yU?=
 =?us-ascii?Q?Zl1GMKwXrQXBr+uZ69P4exAy+EJcrtrkvtn4RDKmepFcbzDtiY2JLqdZ5SvE?=
 =?us-ascii?Q?J81YDkutCm+srpGS71mjOSbxSnoEfE67G1pFZVVpUPnZ3ExwdyQp/5ZjYI8D?=
 =?us-ascii?Q?K0lciU+GwK3WRJEa1QSJGC71e+3SB/BbVFncQK0j5kphpWCP3hHAwH18T84i?=
 =?us-ascii?Q?g9VqR/asM6XRnHuWajvjvrzlxH/U74H8PxBUtgxi/gnQ/wIZ8eg8rC29QGuP?=
 =?us-ascii?Q?hvZJoFuKUgB7HM4ucKJfKF9BTXWWcJzPFliHrlevxbZm7FhrSttWBffo5R2j?=
 =?us-ascii?Q?0pQ8gJjaB3/z58FVRh4GhLUPsyO6nZuuEIteenOUfJAfJtRqOcq0rlgo16+5?=
 =?us-ascii?Q?xMyq1IUJpAt/IY5J5fPvDKsc8rg2ZrFiOntlH2QGDGl8TQk2ODk3+SPAcIX9?=
 =?us-ascii?Q?yA1ksacm7tLO9SsmS94kukWy4t2B1sCMVbFlyORrc2v3MvJImGB+hPtmlwk2?=
 =?us-ascii?Q?ClKo/o9h/Q6x0NgusmZb2SKdh30Kj2TCYjG3clFSHdv3Sf2lhKjaQOcvLCZo?=
 =?us-ascii?Q?eyvmFZeKHN4p2emjK9KDdOSGPIxHoFxQryKIlfQHgE9HTGpJFJE0k0IoRNrg?=
 =?us-ascii?Q?FJbe8fkBOpNYrUxwiSvTjJCYhO3kReojSMetWZ64M5POuraskvR8dQ83wX7M?=
 =?us-ascii?Q?aZAbe82RjwnSDyLzqbCPrnvkFoCf4vhIPG4TZILmSczoxxjVYgD7CBlz6nAo?=
 =?us-ascii?Q?HBc9PQr+BwJXHJJPrsgLDec3TOQqweAkCaogrWXBmKkE/cW2gyiBCDbiXh0k?=
 =?us-ascii?Q?Gcql84Xutw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4d9c2f87-5cd0-4fbd-6857-08df600886f7
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9358.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 08:49:45.1401
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ytuo4/24dDFualsLyYlRjumclo6Q+CNMwNWvCF/fW4YQllS2EWdNCkg57PgvOf7Slo3qcUBtHWPt5Elo/y2hsg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6990

CXL 3.1 section 8.2 allows naturally aligned byte and word accesses
to mailbox registers. mailbox_reg_write() dispatches only DWORD and
QWORD register writes, so byte and word writes to read-only mailbox
registers reach g_assert_not_reached() and abort QEMU.

After handling payload accesses, ignore byte and word writes to
Mailbox Capabilities, Mailbox Status, and Background Command Status
before dispatching by width.

Fixes: 464e14ac438e ("hw/cxl/device: Implement basic mailbox (8.2.8.4)")
Signed-off-by: Kevin Huang <kevinhuan@nvidia.com>
---
 hw/cxl/cxl-device-utils.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/hw/cxl/cxl-device-utils.c b/hw/cxl/cxl-device-utils.c
index d0fc71c..6fc616a 100644
--- a/hw/cxl/cxl-device-utils.c
+++ b/hw/cxl/cxl-device-utils.c
@@ -171,6 +171,12 @@ static void mailbox_reg_write(void *opaque, hwaddr offset, uint64_t value,
         return;
     }
 
+    /* Ignore byte and word writes to Capabilities and both Status registers. */
+    if (size < 4 && (offset < A_CXL_DEV_MAILBOX_CTRL ||
+                     offset >= A_CXL_DEV_MAILBOX_STS)) {
+        return;
+    }
+
     switch (size) {
     case 4:
         mailbox_mem_writel(cxl_dstate->mbox_reg_state32, offset, value);
