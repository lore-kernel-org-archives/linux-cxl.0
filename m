Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797929361;
	b=OIoD2vm1IvTCUvu1RPjLO8N0GIztoIiAUpCLpL1cDotPyc015EcagAMFnKoQ3pIaFX88
	 eNb8MBgT/wjjuMqQ3xxTZ6m3Zj6oXOcvmrdEScjbvtcjnVFRog/VikTEyjqGaXaewY2Wc
	 Nx/3Lr+aNgJjdjBRV/yIbEoXHlZes7I/KlZt8s7mqG1Sr8W2AWpdVMSCWVy82eKxjVRQ8
	 VwNWvE4MR3dCgQMIXRzFYbVbhOUdxyTfa8MsV34CkJ+nASi61RRjkady7h4TqI5wq0yXq
	 pUf26aSot5u9yWU4fNim5mpnBnaLsBLcBwlATWrmKSO3jRrZmyujDbg/6mKHlGFog+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929361;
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
	bh=VcybayetiF9zCsHb/JBjlndIxdTlL59jQK7GpLNGZo8=;
	b=ZoVTwEzzLcZUcv8nffdGLgQAwCb2yK6Z6BSRCD/bSquqQ/kR7L+TlbcCiif+FLiCFNRE
	 m2f4q3VEgwrSTYI9X8I643T1n0ufL7on1qlfW7eim81AN0W5yNwyiwdfPNjOTWf5IOcJw
	 nv/UqHY5prVdgm/zWsFsnE8ERsruwTfJ6mlzrwYZKXN5zVOuHOTFHIuYqt8sGXTRfbp1D
	 Am7BG7iZXFVkvCrUFOEQPUCACve4DvrsmOfnUqVdFq++6E936warILUiXWEqRSBV8NG8f
	 ruIIcAKPFi1bxk/jA1GwCx1XpSm2yURYlUYmxQu09z32BTjdaRWpnnQp6sXjdMxvK6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LKvSC1oP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.67
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012067.outbound.protection.outlook.com [52.101.43.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5357D606A333
	for <linux-cxl@vger.kernel.org>; Tue, 22 Dec 2026 08:49:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5357D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LKvSC1oP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZbDZEG9TxbdrdnnELggP7Uv6CxyGa6AS7UtJk/p2D2x7iqR/FA5AQB/9S0QjxNTWBUlFZoCaaYfxNfnVRDN96QdIO+YxJyfhGrzuyISTBfGMqI1pNh2UgMt3ld7Xv33cPy2tFaxcwLeerRE0LYohcKkSwayCnQS3VeZlJM+bIhJw+EpNyDqOviCViJphmxLXITPx+jJsRyW7ktH3OSa3HuKBW6bSBfg1bW7DbqeoBMAfcvslkX1HciFUKKL/Xl0twmRu/g7DpRPGa0XBFdkSkj80P4OLyFAkWVBZ4+XN45EaHAv4XYNF/iuNadgVhdtO+J07Qtx+pwUlhNlKBBj/Hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VcybayetiF9zCsHb/JBjlndIxdTlL59jQK7GpLNGZo8=;
 b=ZZqFsC5Y3uG+pXFLcTGFuSdkZyDEzd3e7WwGkFcVOSZ/htEgXRhrI0ttfqsKFt1c/22xUmvyQhufAo43jfRGD/zn7CvgNAD+4zUTAQBoyS8Zk34ODUFYLP2h+z4S8zAyEtXPgYaZ9DDw25+dC+sQpF7nOjn2eBp00A2ckCrsrHpC1JWGfOyO0EgqADKZLgQUeok4y3IRFjnhm/WDqPVuf5C7t47IknDQfw1ZpjnEK3/+z7gefcX1CTIsP0xu475e4krNdCajR8+LvBfs0iRIQ/r36O+0IJPEYzcdYRiTRAyP7HA/lbzlIvUVunbvu1/BDE5+uGxy3ise8EmyDNlLxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VcybayetiF9zCsHb/JBjlndIxdTlL59jQK7GpLNGZo8=;
 b=LKvSC1oPf/Ptb7hwT8cVCDoA4o08Q9iM6y4X2ReGfl5MBl+EvxV+FvJz0IU3aAcgrqaGd5AEqr2EZZfrhwOw0d964NCSrvi9ml30el8+fRlse5i32clVmOK0SzsNy0djIx3stqSzoa5EPJsQ1C7bi/uEP2bT++qgbqXa5qHMUpW/aplDFh9oLW9lH702RaW7Cltq4qjr1NAImZ1rt/LxyEuUvG9Jd6AOlpBKO4Km70S5jrT4dUr1Grg+qHu6TM3/hgmKK/Yry3Z+iKZiUOyqhvkpcs4jAiEZuz/3Kafebnl7S9zx/Euhn1rK3ITkaHPx/ziuVRlsJa9DoTx0W65msA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9358.namprd12.prod.outlook.com (2603:10b6:408:201::12)
 by SJ0PR12MB6990.namprd12.prod.outlook.com (2603:10b6:a03:449::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Tue, 22 Dec
 2026 08:49:18 +0000
Received: from LV8PR12MB9358.namprd12.prod.outlook.com
 ([fe80::64c:99ae:83fe:13bc]) by LV8PR12MB9358.namprd12.prod.outlook.com
 ([fe80::64c:99ae:83fe:13bc%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 08:49:18 +0000
From: Kevin Huang <kevinhuan@nvidia.com>
To: qemu-devel@nongnu.org
Cc: jic23@kernel.org,
	junjie.cao@linux.dev,
	anisa.su@samsung.com,
	linux-cxl@vger.kernel.org,
	farosas@suse.de,
	lvivier@redhat.com,
	pbonzini@redhat.com
Subject: [PATCH 0/4] hw/cxl: Ignore writes to read-only mailbox registers
Date: Tue, 22 Dec 2026 16:48:49 +0800
Message-ID: <20261222084853.99230-1-kevinhuan@nvidia.com>
X-Mailer: git-send-email 2.50.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR01CA0005.apcprd01.prod.exchangelabs.com
 (2603:1096:4:296::13) To LV8PR12MB9358.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 55fcaf42-cd33-4933-69f3-08df600876af
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|18002099003|10067099003|261026140227099003|261102123227099003|261021121427099003|261022105027099003|261009223027099003|261021123027099003|261028144727099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	WSSjbMIl/QwqsjjHhs+t6QLlXEpEARtk360jlo1YKgVPEjubmpnVjzd1XdlTSqSz0Yfc+hk4IVUrjcbgnpk3GOsjaLd8lb2YcHmExtharWP2rpQAI6REckqm+MLVC5m1a1F9xJXyXtcZig87OaOpNI9wGRDkmNS1yjUz634pD6Fue8bM9bJoQYayhq4WkryRwBvEhhN1F92R3CAS1rnuKzLYAvDDR0v5ia2IF1k2ty3JhYlOiBE8hVjtEFu9TqKcBvXGwnrMPKkcFIWtBNuT774/hHLuw116hvqnCTwQLsTfJHITQAsh6NkutCoz9WqvuchU/T4mLHjkC1JyEhV8tlqSAUseeoxHThlxEOLa19GtKZa/ClNlp3hRR3mIr3JCTfWToA1HiNZO2nQxirysEwKinR2VUcxrNa5zn3WIvV1YagM3fxELDhtqjTN5HQbtinmH7OUxOkZ0wcZQmZaLiKgvDjxcBD6VlhQopEPCS22QCrxUR+NKi9FfemSKaehH8Kjix2GfsregITVakGVfR326ieKMPdUDTbO2YFb0K7msSJu3gbbF5L3uSZF+VS6bBfnFf2y95Hn4ZSe8wnBC2GLhGOiyUgmuy495aM2xG5+/MgYrPI0gxFrbRLENNjyCb/rGHNb8SNmxybT4o6xFUw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9358.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(18002099003)(10067099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022105027099003)(261009223027099003)(261021123027099003)(261028144727099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1DnCBYA1pt5JPttLBMlUZYPlTGeMcqgbnj6Pr+FOSh8nKlV6U5mXcJVB8L+Z?=
 =?us-ascii?Q?vZ2mfpBX4gybiJ2gG7Z7/psVumKMtZSUXaiNQZLjryDGc/KI8/aZxP5PRJTE?=
 =?us-ascii?Q?gZ7WQaQocIixNAvea2p1b7N8amt0LuMOKnBPJ8jG4oLYL3F1DesNlOf/OZSL?=
 =?us-ascii?Q?nmXFklkbEAnURBRPSllHEWaId5QSoJmDSn0+qb6PGx/lqLzmn7KA/qJllhWw?=
 =?us-ascii?Q?sUIfmueUA7wjXCrVNHyVvsOar9nh5rgiRKSiB9kMJ1ZYdkITJjWRlKdTrkd4?=
 =?us-ascii?Q?uVfl4MZunQPnfbiXquCsYYtwAqYeKggERT14NT+EpgVh71xfYXXn9OjvgLBk?=
 =?us-ascii?Q?hkgSXZAJWvcAJWmuNlltRaDNoGkz8bBQDYihHdhB53O0yXVbzBT/HKC2uxqg?=
 =?us-ascii?Q?o+q0hY+YfAr2Rmq/kabAh+8ueR1wrRGnmwMH4oTmZWXrm12UNf/Zl97ByPPM?=
 =?us-ascii?Q?lCck2Enw5Gfv92CyoxWh5hIwUsISHNzZthoUROE1BoI/2HWynyTvf2CEOdGO?=
 =?us-ascii?Q?yHoy1u9QVishIMoVdyHzFVkvxJAEV3W0fAQXBKqhsGjLZd/ih0U/ptRgmmHr?=
 =?us-ascii?Q?7iwEyEYTK/GZ40xASDmlciR+/6C7T+CdlmNkfsZdB5iv74GdTUgrDhRLDyJG?=
 =?us-ascii?Q?c11lklEXv/6agWqCJt1NxAnnfF74ep5mlmD4u8KJY5PSykKsNjZzy9mzy7jG?=
 =?us-ascii?Q?sbrlUJnxxv6zoACDHHfgLGqltC0j+JYy8AKNeLImnp9/IP+XgARzL8kaATpO?=
 =?us-ascii?Q?LNfQaS2ulAwF9Rom8OVlDc8Fy0XZ4JAkkg69kYLIQ6PX7YiGVZMaQiZjE4/S?=
 =?us-ascii?Q?JFoE9cF2iXoSOo6420E4WBIs1ONiA3zXvAjswmQSEZvjGXrQlqS+Xew7Mxgr?=
 =?us-ascii?Q?OZ8geXYhCSkQq1VNQg7d2adSwqRpBtPIejum4H9Dp7vzY9o4VQvioLW/2scm?=
 =?us-ascii?Q?Tv/M6lqlld73j78viCTN0/E2OE+T0ctQaWQEhkluxjXNNVmFRHNBDd4KVMyY?=
 =?us-ascii?Q?2V60VnQnr4zKRYVt7w7NyjRg3bxWPU5jQPBP+1Lo+JmB4Foqgkc+9plAifXW?=
 =?us-ascii?Q?LiqhsiOmWoV5Wqq9EFX2j87TQy11OpGSoXNUC30h7/HfpYG8d+GObvo/sUsO?=
 =?us-ascii?Q?eSaMglVKLQ6g9KyBILkBME2FQtWeJp0iBeNyPtlx3GAW0Zsbb5yBaDOmDoNB?=
 =?us-ascii?Q?VLMJxPPJWIyGh7knXSguDLixlt7VT9ns6059cGQtsvyQDk6gKBXm2kh8JiPt?=
 =?us-ascii?Q?1NxdiNftgZCYRxz67NRHJO2LNpRkflgcF1lXldsh1PqmxDF0yJTJ1Lcfy+JZ?=
 =?us-ascii?Q?F+E5o8GpJm9wo8G3uz3V2/nKB+LgM2v/dduaFGzqU96kFzWdnpReY0U1yQs6?=
 =?us-ascii?Q?dTfCobqwBzXLFd4fQoBiCfU/0c1m8DhnVvfY9xk9tB1MkXuBBLnbOY/5CmV+?=
 =?us-ascii?Q?MSHF+bu9XopEVxiKXx68rs0qvDUrYYZ9vt9wTuYfau+IlXwj5gELxOKu15TN?=
 =?us-ascii?Q?n8lRTavhJdDqO/WCrkgBEr5e6F0XWd7VBrLUNPHXWf0QhJuKjdYNQB+6W5FE?=
 =?us-ascii?Q?zGUPGuFxXARJ7llFHSqdJQm+rpdTlkdL/8J+qe557+8prR1hPhv/VPAWR00Q?=
 =?us-ascii?Q?5SE8NJ8Dtjh3HAUfPmVj4IU52WqMbZe5RI9vfUNsIXMv5LzIlr+RJfJp848x?=
 =?us-ascii?Q?cjNFUbPpneG7aF1N1WocfQbRhG1P8KMJ16bqed6DtpYg8QjtcGDRwxszy0wn?=
 =?us-ascii?Q?kSrAVsgjcA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 55fcaf42-cd33-4933-69f3-08df600876af
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9358.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 08:49:18.0733
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5VIX++aZcFg9YOMidiZbdr86CMxlKGJUm8tf4kvUYpxCUCboazDJDxHUgt61LIYnR0wZEMd18B2hdMjv58Q96g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6990

In the emulated CXL Type-3 mailbox, guest writes can change the
read-only Mailbox Capabilities and Background Command Status registers.
Byte and word writes to the read-only mailbox registers can also abort
QEMU.

Patches 1 and 2 ignore the DWORD write to Mailbox Capabilities and the
QWORD write to Background Command Status. Patch 3 ignores byte and word
writes to Capabilities and both Status registers. Patch 4 adds qtests
for these cases.

Patch 4 adapts the q35 mailbox fixture from the DWORD-write series [1].
Both series can be applied independently. Once either series lands,
the other can share the mailbox fixture already in the tree.

All eight new cases fail on stock QEMU 7126e448b1f4 and pass with the
series on q35 with an emulated Type-3 device. The full CXL qtest suite
passes all 29 cases on macOS arm64. Direct MMIO checks also verified
normal mailbox accesses on Type-3 and Switch Mailbox CCI.

[1] https://lore.kernel.org/r/20261210120940.89231-3-kevinhuan@nvidia.com

Kevin Huang (4):
  hw/cxl: Ignore DWORD writes to Mailbox Capabilities
  hw/cxl: Ignore QWORD writes to Background Command Status
  hw/cxl: Ignore byte and word writes to read-only mailbox registers
  tests/qtest/cxl: Cover writes to read-only mailbox registers

 hw/cxl/cxl-device-utils.c |  11 +++-
 tests/qtest/cxl-test.c    | 116 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 124 insertions(+), 3 deletions(-)


base-commit: 7126e448b1f46beb74021aae970cb4244a546b65
