Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796251650;
	b=T+piDd4/s9g06pkHZceXU7ex2FGw/SXNsY30gCNjs2Qj+oEQy/GVc+g5IzVrU11R9HJV
	 cAb2Qyyw6FRJAsqL1wq6pBWvPL33dDvWIvvIM1UOzOiVRPqvwp6NcuziBUHIrvD/f2zwc
	 CtaYz0Nb+gH3JjPViWrjEIMXvmwahrl1DM2apDPhBKqt4O7eNv4xUajDe+OZx4FUWyXPh
	 OTsQjqOPaLlvNWF/AR3Tg18DMjGIS2XgGEqbNWPIHApZNi1Sq20njJgv/5oZC02Oy6Hk5
	 4Js1EHHO9/nidGU3evto53sXRU9cz94vdODU0XUrBKZ8PGSapSQ9QQqxsMMvPuuQMtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251650;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=R7ZV+1YBpzMHm238b0xFAJYgBhQirtM2fcCHc7657hA=;
	b=DitEqq/h4N12Pf5Pi0h4NSAXnpw84qqxViZUt7Y37f0/tM3DKu+jycS4XRcDk4DiSo7L
	 5RjqpYgdt4GqCAukp5xx7HxQNXxjAMLKV/FiOgyrna5H7Hd99VVDXR06gV9ZEE/szrK1l
	 AZEYts7wCGHfotdWHjQaLLwdM3j691q1X1lxhzIp8WFzXKpsjFj+yhah+EHRGE35lluYc
	 Z17c/8hM4ioojXuuvXzcCvbDKFRa7vLUbgg1bzbi3hiI39frBBVoud7j0o+ld6FE9P19m
	 G32YpVN0/bnVJk0AgFT5PLmjdpxiPYuVoj2Z4EG4VYmdj62atmljGoVYR4K8itUrGTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="ZLATZV/o";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.48
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010048.outbound.protection.outlook.com [52.101.85.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF10606A32C;
	Wed,  2 Dec 2026 22:47:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFF10606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZLATZV/o
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vtnXEkf2d93KFsgzziI6JaTdrlCllSE4PoS8+EDUveIBnDmG/SMHZTU1ca6srtI0gay/DVL6vsJj39HGFuSuRpwHqo/G16MpO9PgruJ2siQUIGKZlm+AJQlojEYNv5HlHt4vP2wWkPM0K/knuOdlBEQrSZB8ogAb4fl6gMBF6wSsLAuTh4xQ8PTpapM99rtf25gQnlbxuI7MJICezlD80HkOdDdafNa2RwuKRqgoY7tQARN2omQRbBIR4oDBnTLHGnMF2+Ttd1LkddJkcnQVeG4y8yQW8FkCH9nlHy6Y4dDyxWazGA9NYiR8hc0yaCh5UrbjK8mf4sdZFNfO2z337Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R7ZV+1YBpzMHm238b0xFAJYgBhQirtM2fcCHc7657hA=;
 b=iqg22MIbdabsxE5vkx0kZR7u5uZh5S155ObIGyMcV8cSNl7tYrDYdU80xd3AUIrxBO6EyTaNWXPQkTQGCWOgWBcnfnWut5vFKgWEDsJDaaSpMngVmsawbC+Kj3sBw9+v3/56j0nyIkJR5tYcque8eHiX1UwLoGoKhXrGqoFXxgTONWCLooNev3aVSZJoBtDwH+uKTc2CVR78qHwwQuxTMP9gCBRyCgATMwnn7Ub1Hs94cOvl3+k5qpelXwU2RJqHdH3jV6y/6RfDlZC3my4dagG6zvqAcdwpYmbVhlaqkaIz2Rqc1sZF5r9tTUjgqIyaAEInP6tDuAvb9I5I4buILQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R7ZV+1YBpzMHm238b0xFAJYgBhQirtM2fcCHc7657hA=;
 b=ZLATZV/oVKItZL/W0O0btX7rRtT/+CdcuoOWeU7MvEdH3ccbP7HwiEJUpmvivLKZYeQ9uBqG9gAMSYWaefbZ6VxDA2ww84mr4Xz3+S5jILPLDfaRj2Ohbe1Ipg7ACxBmPr4LYgFmPlUEm+4/wAiYBsGuPceJcl7DVTYUHnjUiBse50XhRmBYZHsUTunwwgVbhCXD2P40erZuu1retaEaQEMXxQdoEBwtDazqszxyWT9MdggIkLQzysIoV7W2wGTbOX634YJhLtkQ8VSEiPrNy6XaJi4oNvVMMJYz6omBrjxZN6bok2FQwKlztl5RCdqN05NFQfPMuviLFKRCiuiM0g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by DM6PR12MB4076.namprd12.prod.outlook.com
 (2603:10b6:5:213::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 22:47:15 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 22:47:13 +0000
Date: Thu, 3 Dec 2026 09:47:09 +1100
From: Alistair Popple <apopple@nvidia.com>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, 
	Hugh Dickins <hughd@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
	Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>, 
	Manfred Spraul <manfred@colorfullife.com>, Davidlohr Bueso <dave@stgolabs.net>, 
	Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
	Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
	David Stevens <stevensd@chromium.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
	Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
	James Bottomley <James.Bottomley@hansenpartnership.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
	Alex Sierra <alex.sierra@amd.com>, Balbir Singh <balbirs@nvidia.com>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>, 
	stable@vger.kernel.org
Subject: Re: [PATCH 31/32] mm/migrate_device: don't collect KSM folios
Message-ID: <axCdU7KHh05VNBnw@nvdebian.thelocal>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-31-f66094116801@kernel.org>
 <179624853710.2841792.14507225594659927444.b4-reply@b4>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179624853710.2841792.14507225594659927444.b4-reply@b4>
X-ClientProxiedBy: SY6PR01CA0020.ausprd01.prod.outlook.com
 (2603:10c6:10:eb::7) To SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14)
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
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|DM6PR12MB4076:EE_
X-MS-Office365-Filtering-Correlation-Id: 63739b79-e47f-4b29-5f54-08df50c63521
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|7416014|376014|366016|6133799003|4143699003|22082099003|18002099003|56012099006|10067099003|11063799006|261026121527099003|261028144727099003|261026140227099003|261021121427099003|261009223027099003|261022105027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	XBqsNYg1nvqqfEsLTVNQoVx4H2o3nEw2j4Xuy2W+2qTRGUoCST1FjO+McWl8yG9izFKEXrWuLFCusBFYmyfg8m99OgNTrG6uK+XdwNM+nFqChcLE+nopaNiPtmDwHxTer9MHWpfyDeLTP28C7FHP1VNjYtHnOarI7tJz4uv99+Kex6jBGYleAzxkKPWXUwG5BceggiUHdmRE3OJidnX0Ha4UaefpEUBdp9bYw59gcKS/R7gwPpzXkFedaOCJ3si8bKrBur+/cpla8uursLtgivXMc4ZXexMB8IsJE7jwAcVDNRMhRNIocfbhmpE4CyqjBdIDmtJZzZe9n1p/Jc1Eosh2xOuBPyqFEpGlbeF+0/C1iE4LcKo4D/MsMnu0tnS926pUB6+Prg+W5zlvk7yMnCRDkuvjBIM61IVtPk4QEoaQSSwpnQ/r1brj8BOE+l9BYD7idtYUFFPWdkFO9Zxnke5jq/e8/FqdoWyh1zbDaNH2GYGXP5HAMdqfTFGhJUXqMTkF0vhBUTo2YZolXaT0Q+zFnehXflsnnE6bhw7y7XKOHe4v7jGNjKDhGghoItNGQEgtPSWKqus6GnviPF7PSd4so3iOOYZV12OiM5wzK0QpHsg47Nsr6FV1GQ5TMP2GYWJYPQSDjCzz24vgueyhe8OdlI/Oy7nCL23KG2lw4pA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(7416014)(376014)(366016)(6133799003)(4143699003)(22082099003)(18002099003)(56012099006)(10067099003)(11063799006)(261026121527099003)(261028144727099003)(261026140227099003)(261021121427099003)(261009223027099003)(261022105027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?26ABXZsvJQNt4S8q4R5kWANmIYhzA54ULtbwx4ZeOP1WZp1op6BSYjNaWkgI?=
 =?us-ascii?Q?IckeHW3iF9wzEWw7SR95JQB3uwOTD99ZP1HZMGn7B6hRzf5y2ELm3q2nlYgM?=
 =?us-ascii?Q?OeHdlNDYAB5Y0wCcmuWJUJKEn+7yYrtkiV2TKS8o6hluzbWDjrAzZdY/1+kQ?=
 =?us-ascii?Q?PUnK/bmLpHmCvGXBKtwaYWLoyJFIhywnTPr7LwL5uYEm1ed6C9puMTAKyL08?=
 =?us-ascii?Q?xf0z2dxT2j//rfEyZ4e+yd8wsLKfZ0yce4FTbXuVaWLbdC3wbr3zm/olxNIy?=
 =?us-ascii?Q?wSC5IxXU4+NsY8xwlgYrkx4c4hdQHelTUC4C0qIJGthNlgeSQdabyAxqO1Zm?=
 =?us-ascii?Q?1JrUCKwvJI6mQ+RACWqX84T/LpUpOnOy6HLCbjhqrSiKPb8Ds8qGq3SnXap7?=
 =?us-ascii?Q?DmoUhy5fxA0qht7AB+n3x1znN6ErN5ukVjW2NtaXPbZ6/LTEIY50Kq3zETG6?=
 =?us-ascii?Q?oY17V1TK4wmJpSxzentBc8BWs+QH9a8jNaE1HTiLotFYpmt72hTwmh9yulIb?=
 =?us-ascii?Q?PxEmpJ/862MwzeCxgbz7tZ2Ta9L8pPUtD+Y6H6KT9i2/WJlUj9uvZFhV1K8t?=
 =?us-ascii?Q?1SJBIiM0odUwYGPWXJwLzouF8POFEwYwr+N3aKVuApH2S/lZHaaWSmD+O+NJ?=
 =?us-ascii?Q?ALk9pagK71Wca7yj/TwQ1wj8Hsbv2jITQkLpNUZESHd0hFHg5ctM5hNEKTm4?=
 =?us-ascii?Q?F3Wc0HVUvddB/qfqg0WmCWTIgxG1MzJJg/b/+8QkodUHsHv72mRI9USCTI3/?=
 =?us-ascii?Q?JrOBnohqhM4Se0rq5k95dfL5u4rh9LlT8zLz/573dNdQPaT15A8rRJ1Khpjl?=
 =?us-ascii?Q?ElV/d7IQ9gshB5f5Lf+A2nF6tRMMdoT8XcFVbbdnSTISvHhYyNLxIR6C2VzM?=
 =?us-ascii?Q?oL+WPKxb3exXlCaBum8HQOMu9xKukOTpk/AjxD32IdLu40nSzIQwXwH72pB2?=
 =?us-ascii?Q?GBvPfyWnGOXzT1Ppbpk++g5aJvoZCUG41xYIYPxZKejHvfLoPzHSgTu56A4X?=
 =?us-ascii?Q?eeDOQPO9WooTyzCW7cPXr8XMUQvvKUgYvDhPqflSYpNtT1ymfwpCAwWFIhfq?=
 =?us-ascii?Q?Aaq1wFCssjI6mHpeYQC1NUHFxhoFtQE9C5lZpW1PEmufGX6ROgWsiIs5s+sG?=
 =?us-ascii?Q?4XWB3ROfVZbgIcq6V4eETi+SxXXMdUQI5LMZVF2OF/pYadPSQWVZzUXDA9Mz?=
 =?us-ascii?Q?2L3rxSOWGI2V0AMor/iRk1mf7lFwSsXNocR28+PgYw+Sn9LLkN0p9JVJuzTt?=
 =?us-ascii?Q?NBgEqsPPQHZDcKjiTeSA0m5EsQ/0TEydyzSY/GzIv/dXpKv84xPGicy7Yj3D?=
 =?us-ascii?Q?7KK4XNpg3li9BqpRSYIbHB6jQ1TJJmzyeSu4dzchVpB602sZJWcA1oNth3FV?=
 =?us-ascii?Q?I2a15ETqH8OUMCZlCs+e8ZEB2wi7/k4Dkmh1oIOsW8oeNTXbGIGftNIZXsVS?=
 =?us-ascii?Q?FKYllZF10LhJdxF898NqzUBpOQa3G0yM4oo8KpPB9F9roGxI/X+PJp4gOFcG?=
 =?us-ascii?Q?UOiRSsWsBmlJsZtPT7W3Uzh7pQZXlaRlZXoeSKi1QXyHvu8faYY0wupGpqAg?=
 =?us-ascii?Q?/5oMNZZaXJZM7Pbc2FwSHWos3cywoIUcs1/pZKmGn2rJDniMRbfBqoJPH4s7?=
 =?us-ascii?Q?arti+L+CzMChAq4iOcn8TqDI40CGLFVG+US93FDfwWfIn50IDD0xpQ2x8NzF?=
 =?us-ascii?Q?PZKnqoUF9Q9yLCmD7T6GLTc4X6Phnku6bsLCg2EE4MInv/k6GqVsPf88lHGL?=
 =?us-ascii?Q?DiOQ7sk9pw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 63739b79-e47f-4b29-5f54-08df50c63521
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 22:47:13.7401
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oM8ZfyJNDMtdOJGP8+6qJunOUMHEw1O2N6gKyT2rr9PsM4FfjPmpCvAL3I4vzSJQi5SXZIOK5x/INwd8dEH/kQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4076

On 2026-12-03 at 08:55 +1100, "Gregory Price (Meta)" <gourry@gourry.net> wrote...
> On 2026-11-29 11:07 +0100, David Hildenbrand (Arm) wrote:
> > From: Chris Mason <mason@kernel.org>
> > 
> > KSM can add page table mappings to a KSM folio without holding the folio
> > lock, and only makes them visible to rmap walks afterwards, when adding
> > the rmap_item to the stable node in stable_tree_append().
> > 
> > migrate_vma_collect_pmd() finds such a fresh mapping through its page
> > table walk, locks the folio and replaces the PTE by a migration entry.
> > 
> > But when restoring the migration entries, remove_migration_ptes() relies
> > on an rmap walk, and rmap_walk_ksm() might not yet find that PTE:
> > 
> >     ksmd                            migrate_vma_setup()
> >     ====                            ===================
> >     try_to_merge_with_ksm_page()
> >       replace_page()
> >         PTE maps kfolio
> >                                     migrate_vma_collect_pmd()
> >                                       folio_trylock(kfolio)
> >                                       PTE = migration entry
> >                                     migrate_device_unmap()
> >                                       remove_migration_ptes()
> >                                         rmap_walk_ksm() misses it
> >                                       folio_unlock(kfolio)
> >     folio_lock(kfolio)
> >     stable_tree_append()
> > 
> > Consequently, we can leave a stale migration entry behind. If migration
> > succeeded, the migration entry will refer to the freed source folio, and
> > waiting on that migration entry will trigger a use-after-free.
> > 
> > Let's fix it by not collecting KSM folios in migrate_vma_collect_pmd().
> > 
> > This has medium urgency, as it can result in a use-after-free, but might
> > be hard to trigger in practice.

I think in practice it would be quite difficult to trigger. Waiting on a
migration entry only requires a struct folio, so it doesn't matter that the
source folio is in the free state. It would require the memory to be hot
unplugged while the stale migration entry was present to free the struct folio
itself to get a UAF.

Not impossible of course, and the fix seems correct regardless - migration is
always allowed to fail. So:

Reviewed-by: Alistair Popple <apopple@nvidia.com>

 - Alistair 
