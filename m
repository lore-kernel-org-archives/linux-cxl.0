Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796851059;
	b=ikfnyiK80duT7WX7w9OjftL5RocttSPN+cOlTnnN3/r8f4aKOFYhTpslnGjJ5/jBXHb4
	 lBqJysNMV3eU9EUiPoocTRGmFuR60Y9ijpPkQ6nuxbKSsJeC3Iv62YHGnm8Frkk552ew9
	 GzqhKMWGBASzECip37XFwAtP0VlejMgN4XrAErVhbHvT9YxfusnihcG8cPG5rAXijX2kf
	 L0zEWEW4w5XIiFQa10H76QywWrHypknxqIALLD4+CZuGB65KuwncQAwTwKvqTT/71hjQn
	 Oog/w8NjIjY3UYGN4fsp/Xd3CUv62oYLAt22XlaOEBmSIm1rngc0t3e593fjtvz8JTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851059;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:X-Mailer:Message-ID:In-Reply-To:References:Content-Type:
	 X-MS-Reactions:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=Ucwga7iCLX8ukMgGYKZ8H/kiKS3SFUxSgdTBdARuMuk=;
	b=k3AAvCbINu5IJL7vQn0JKvQTdumLwVenRKHNSlJ1rKGGAHvX57porEGGjiUkd+OaYVP+
	 /7QomaLn72m/y2rxSEoG+65hMITml1AXz6XwIeGAnaOTyeplZtTKzeRpuqvogUJR/IXtO
	 6NO0Rn+Hx47y0jS3Dw2DxypSodLI97ka8ZV1Lfylrcco+GmW+mf2Erd0szD6XxlaDHxh2
	 qDZInYK0THJ2FnTqQ4/QkTnMGSp6HkidZyDOsULmQT706Kll63kiM3KQ8Eu08d4iB536s
	 sVh/8GyWCw5PfbZO+yd0scoh4PSy62l4k3RTBXCXicJB3MzF6n4mxZk+ta396EsFt7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AF0VUnFk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.44
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012044.outbound.protection.outlook.com [40.93.195.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C003606A31A;
	Wed,  9 Dec 2026 21:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C003606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AF0VUnFk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oMqnVJ5pKK/T25Ua19CCuwx49msbyLEhRMJtmQSjBAS0LOvWVJQTpcPOYvdeIhzph4W95gyCKKPDNTLhUgVU3tDvmdQSJGxTM9fnIY6gU2zWfyKiMM35yjfX55gIhia6LBEDipPQKnG4RQNrTr6ggaG7n4xA+EDtT24694JF/RD5UcccC3jBUuMc2MdgRKZMqBeScURDlJsTcbKmvyo/ubJsuy/zXSRA6MWoRkyhu7skv8g7Aicj84xAM5AQn3D5OljgSOnjZvDXFyI2Om8okr8SB9hAwdSDJQxl35IM/PedLhiUFvfj+xUhju+v403DuFLJg8JVy9CVOz5kSxfytQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ucwga7iCLX8ukMgGYKZ8H/kiKS3SFUxSgdTBdARuMuk=;
 b=p+2so0B5Hr8LDshmopkiV1tC2+P1AAXof3braTrt8k8o0YK5dxA08yUEggD2yLb1yjd1LgDnv/OjgT+m4Wr/9G7D3g4BQddw2xsld8GI3ilDobPHSy3Jt2UxgdxMoAhRFmIBmytfbalKW9C9MilIyRI1fKLDBcLPP8Ao2H+RkuU/WMVUDjajkIs1c63vn5wQ2cOJYwO4B4INsUb1I63qbiftZAUmmb+YUoFfNJgfEZUP4sju5ShoszG1i5+RK7L6/Fu+6GX9q6YChij2VXyrsj60QsYPg5K8da1RdPkJuI3GuEi82ptGVUHSqFB+C5f7+VHSivF+6Xxou4i/ndJhhg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ucwga7iCLX8ukMgGYKZ8H/kiKS3SFUxSgdTBdARuMuk=;
 b=AF0VUnFkYNfOqBIaYmi4Np7OqBBDBZqQblMc1upI33vDnTqTmGuJiVC2EEX12zCM3zpyMz2/lsHlaK6L+KI0UBPU3ID9OP0tYUhIMGBza/Nui1g5B3NhayD+mlxC8HOiQfhoiq9ms4D2qjsRNr5RnfSrMWfbMiT+cu50li+bZuIjebki1N+HLhIEzJfKFheSFMxgWbi7x14F/XZDBMihowrpZ1eh/Yym6/vj0ds+C/e8eHXG4qb02VANpRiUb6QWZRuh4IjUG8lZpH1tjR1N67UDyXv5ewKC+dlwfBRzA7bF0Qx/Lbcd/rV0ux6FwUODukzkGVH62cHbewiIQEHV3A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DS7PR12MB6214.namprd12.prod.outlook.com (2603:10b6:8:96::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 21:17:32 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 21:17:32 +0000
From: Zi Yan <ziy@nvidia.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Andrew Morton <akpm@linux-foundation.org>, Jan Kara <jack@suse.cz>,
 Kiryl Shutsemau <kas@kernel.org>, John Hubbard <jhubbard@nvidia.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org,
 linux-cxl@vger.kernel.org, Chris Mason <mason@kernel.org>,
 stable@vger.kernel.org
Subject: Re: [PATCH 2/4] mm/compaction: call set_page_refcounted() after
 preparing the new page
Date: Wed, 09 Dec 2026 16:17:30 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <5597DA2E-7C10-419B-BA31-9AD000CB2743@nvidia.com>
In-Reply-To: <20261209-set_page_refcounted-v1-2-9608eebc4f7d@kernel.org>
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
 <20261209-set_page_refcounted-v1-2-9608eebc4f7d@kernel.org>
Content-Type: text/plain
X-MS-Reactions: disallow
X-ClientProxiedBy: BN9PR03CA0102.namprd03.prod.outlook.com
 (2603:10b6:408:fd::17) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DS7PR12MB6214:EE_
X-MS-Office365-Filtering-Correlation-Id: 7a92b102-e37e-44f2-bc4a-08df5639d699
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|56012099006|261021123027099003|261021121427099003|261026121527099003|10067099003|261102123227099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	crXTX7bnb2MYLvHQTX6YHTnQd2REUGHLabDUzq5ngzG5XOm6hFDIYPpnCMS6NBZgro1CCcc1DRMjTXGkChbJuHmc3UNSzR+X7y5LvQ2yDfxfDrtxDuM+mQfAxNmW+YTupRXy5kA7/UhlnTGUyQ3SieCgwilUe6X+mzBl5wbnnyg7i1ASV/0wCclUETVCIszMf7+LE/roFcRldTgMaQam/GQkkFBnDu6/O6ccP5KEcV1dwoytM/8WspLmIEiI4DUmllC8Cyanp3I/Kh1bmcs99CaMKGIrxBlhu1NHYxUTw0+7j0dDNTdpSKMsK2IDT1sHkmwIvdH/yRAtcYH/qg9Y5GHziHlf6ski8bUjD7YmrCjsJze7fIhI5OXs5JF59DxqKBi1/GcDWMoljUdukcVfzZcxrZt9hhO335QhBH41Ll1cRCK3gucO4VJxddWZ0p1cLBysws5XWktjlCPdSMWAxHYkcKK+OHpENbGG8/yisQVKRbN9vg9SvhIcunFiywCSOVihTBUlBOPo2x9YELfiNJ/qbeFdNvZUHMZ3PabWryO320g6NxtwdbivYb3CuX0mWa530lJZzabre0pB8SIQjDKtQzOlrJ0nOwpiEGFWUWZQXnhU2KQ0hAcufos/KOAl6uyIWrixFjAWH5kJusKe/lAfs0eKRaS8J/RmRcKjv3s=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(56012099006)(261021123027099003)(261021121427099003)(261026121527099003)(10067099003)(261102123227099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?aHzuhKUormAutD6rk656ROc2ScWzT+4IROaA3un8H2lMsVgNRZsUhlAlg1Bs?=
 =?us-ascii?Q?dldYhbt4s8nAIJ58kC0qYWz90fXYNKlNLBW3EXLXSe8Nbz3E7JV1+R+PZzTZ?=
 =?us-ascii?Q?yvqSx00h8nZEawAC5tqWjsnvTCWO/e2nbBepsUfx2HNrPrEKvZE1BQtrm2F6?=
 =?us-ascii?Q?qI+r3CiRXU16172P7VR2I/xqKg7T4jQsZXoftktRf5dqtA4A4R7D0hD0mBq+?=
 =?us-ascii?Q?mOyHwQbIs460GdFzl2dg99jsxMWjlnnizVZkOqF+6IPIGiT4Roos1GPA4HkF?=
 =?us-ascii?Q?NKnuz7CH27mbciJCNgYKhouS1TXx4VnhVr7k8ZBzugsI4qs7IgKQnNTweYOd?=
 =?us-ascii?Q?gB0NdjckXAXoKGf0aXTEVs4eIXpSjzq8/4X61J24oAKWEqclbooug9SyJUVN?=
 =?us-ascii?Q?sPlvZxq2mifK7DUqK5zeLTX7KA7TO8E+ISNNWDxJcn3TP09IWT3IRUUnLJ8b?=
 =?us-ascii?Q?200tQeWIPKv2yAUAzCNVMRc8BfueldbSxpo2j1EvjjlLsfqbp5CBwTuRph9q?=
 =?us-ascii?Q?6zDhEuz2HMzPwcbzunYOILYgSkuIAcxOLAKm/cOH/R1lb2w8pKEQs+fKRA+T?=
 =?us-ascii?Q?qLnF84Na6wIbf3CpE0aDd1Npe93QU6ojFg3BTittzJvs6Uzz+5cCHW+5e7B8?=
 =?us-ascii?Q?nlsAnsSsYh8Gq2kJxq7WV3tsfScwlU0YymrIib8TG49EFBxfPZb+ry3H1zJP?=
 =?us-ascii?Q?jUQpJcZ9skzrRJhm8f0bi1y2rmYeK3Dof6Zkp3UI96hx32c9Ckvn7w3R0OJI?=
 =?us-ascii?Q?t5czWAKFn2cHREzlO5XXHvgJBX8tOfM0d4049Rl9t/NR0upPXdmL1pdvh0RU?=
 =?us-ascii?Q?PPyrSS1JbK2fVSwSae2kNVpihasY8lkIk3YOp85avhLYYoitCEpcTjrUAsrO?=
 =?us-ascii?Q?Z2kfOOhTM7za1ZQ3oyurf+BgSowNcB+BENGoKojGJeNGUm0xPudvpGQVLD6o?=
 =?us-ascii?Q?WYjExhJhUMudF+qRi2mgJgQFQopnkP8bbBIqHZ3aub1Cf1pdIFcDnA+g+vVl?=
 =?us-ascii?Q?1LILAVprvI9M7Bmu2DyY30KfQWYLuPq0opiSkvSQJ8b4P1kq4ntIMSASDfpi?=
 =?us-ascii?Q?Zczlc6U2FcP84wYv5299cFNJOGhEQbXs+/GzRkhjwSc8/ZDTvcTNAPb5CVkH?=
 =?us-ascii?Q?A/EnhZPIYc+916ef4Vm0fyu6diUf/0B2LVDEfRS79yFRB3aMu0qM2XF/XVym?=
 =?us-ascii?Q?7PWkq/Rqe3kIx030LUIo4f1rUcAaRnvJs+uSCBMIWEFc79wQafCP4nVSrdKo?=
 =?us-ascii?Q?A6Pfz5uWvvsYPwBiBCWl9MBjj/SviteOehPhL3gLKrVo31IddcCGozi4HwAp?=
 =?us-ascii?Q?95gj3pwlLE3g/MYNY4eAJ4yQuGD0LMBIXgpizdAbpMpzICs7is7uTd+ZWwzn?=
 =?us-ascii?Q?cZ5TDENszeXV+79jENdJ6mJEWTuJoWOCue0X2grG0CUXslHnpLAyHqJDqa69?=
 =?us-ascii?Q?6ABdq/oGM9UOspaQM1JNdH316inz74jZLfQDeqZtx32r0YVN+Zx6wvVnTlKw?=
 =?us-ascii?Q?2EqtWA0Ny40pc2Tms1XlYToRMWR2i0Ui14PjLlhaMhHFny82scRRZ1TpupNU?=
 =?us-ascii?Q?OA3urxw1O+mkkskWlH05UAWhAMVKBn6hEeFTDhEyhJ2nL40ts38fAMHzogjI?=
 =?us-ascii?Q?S8YqVSfkxSKI2bfKyj4KJ8TZaCWZ/Qinh4klv7qTNnpcet/bkyHtS0jwbX9F?=
 =?us-ascii?Q?zTztiDr8o8K3TgGrN7jxSt/uOPSlyw5QuN3Qom7xsZa2hMO1?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a92b102-e37e-44f2-bc4a-08df5639d699
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:17:32.4063
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pgANePhGCg/ALo9jALmbG4aLzIAZK9yfTLQo9bAeP+GYeeNd687JDzlNZMUt4nYv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6214

On 9 Dec 2026, at 15:20, David Hildenbrand (Arm) wrote:

> From: Chris Mason <mason@kernel.org>
>
> Speculative references, such as GUP-fast through a stale PTE, must not
> succeed on a page that is not fully prepared yet. For this reason,
> we changed the buddy to set the refcount to 1 (unfreeze) after
> prep_compound_page().
>
> compaction_alloc_noprof() still sets the refcount before
> prep_compound_page(). Consequently, GUP-fast can pin a large folio while
> compaction is still preparing it, which can corrupt the _pincount and
> leak folio references.
>
> Let's fix it by similarly unfreezing the folio through
> set_page_refcounted() after prep_compound_page().
>
> This has low urgency, as the race window is tiny. Still CC stable, as it
> is rather unpleasant if hit.
>
> Fixes: 733aea0b3a7b ("mm/compaction: add support for >0 order folio memory compaction.")
> Cc: stable@vger.kernel.org # v6.14+
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/compaction.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
Makes sense.

Reviewed-by: Zi Yan <ziy@nvidia.com>


Best Regards,
Yan, Zi
