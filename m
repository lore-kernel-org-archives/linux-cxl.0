Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796851108;
	b=OTfWzY8fIbTUzVDJUqxFv2cYOtOPwVqvWbnM9Q61P7/3H8hCLUQ0nJ8Xv3GK5zjaiLCo
	 zB5XUkVNdIE7IUG69TmmFB1Y04S2ST4jpIcHCHQ4nQQT5r7ygKGP/t+H+CUV5oUGU+dNd
	 WIqOo1hzcM6Rylmr8hZglGWEZzEBfG39WIgtAn7y76J0a4DyhfND9pWrXqWPisdW3W8RQ
	 mPNq7+/oEn9XRNKvTTWOaMINHGv8Kehm2A2Yepvxxrbz+9SSH1V/zcHZBgHAAjE7TG9eo
	 VN1/4NavJ+wxF1xNgCMLEMSMFCWAzBhqa2eG357wAV0iMSy9RqQhjSAeIQk2AQcxZJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851108;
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
	bh=Ztqn1KaSS6zzGfb7F8YLev4Nemg+CyqNf4h/al2FBx8=;
	b=h4L4nCQSR+qIY8DKsph3XEUAtnMCkAQwf2lRPBKzQU4DfUdY+xcWCQgmL+lPp/Fnwb53
	 wj6Zu+H46rphefirPZ718YiO3uYnc57sdjPrwIZPNvqW52RsY0f4AOPy+TTDT8GEAq/1l
	 4jnWPWRO1iR7a6xMK0aKjSbpwTtBlvkElUhGKZXe+a5zRSyXlZOVnKdhGNbZg/NZTAjcg
	 CtZOzShRHUZuN1LJGox1S+A8U8sWUV2P92mDJRKvzE2CbRLahAtDsymvjlYsrVPMUgdkc
	 LNcwrORAVkJnt1TBbLx7467nosjNG5XtjSkyEXj0NckO7nuSSMUlHwxi28IPsqmJLXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ffXoDwbW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.43
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012043.outbound.protection.outlook.com [40.93.195.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6379606A31D
	for <linux-cxl@vger.kernel.org>; Wed,  9 Dec 2026 21:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6379606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ffXoDwbW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v0M0Gw2ZQiTHD/RtLZgPDrkUt0iCO7ncvDWbmV+gJkEiPK4jAPl5WL9QRgS5pl84T4nS0cy1XIjBhNSkvy0EsfPB0tdbXY1GUPXukm2rGv0BqVZkQT/46A8EFfhB+RcMpYBaSQPJFgDEkEUtsKJsSTKaGKBV2issGulKqdZiaXNmlpxRZ/ZIfeL0bqjC9PiPtxBiY0+9+qwrYAG/2u4BjTObJYlbevBBzcza/zWvDSpa6PiBseH6WSpytpZzmaSGOp7ss+7QFHs9cqHmDdmpCYhC8zLy5VPxQ2NfQhMMqp/YVufs7vd1z+IEpKBedyKxNFTLcZztlJxkfpwxtt92kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ztqn1KaSS6zzGfb7F8YLev4Nemg+CyqNf4h/al2FBx8=;
 b=MqyF0bB1hZfrVUJbG7/2bg4YFFmC0VG3LvEBq6mxNjLWqq9cOh2J+IOi8UBdU7KdErNBLrsONOpjggbMZO3klmknlto9MChAEPtQ/XLdpRPJXrw6ByMdWWqBX9hkVf9vkTayGjpavG2HMMf0CWV31zP7gJzOBNIguIgmbTrnpesafVNsxq9ka3GeuLMX430YP/OcPvAahGihXgy5DMDsgzy3sE9Y1djoWWXJTmfJtAPCwLqDUiO3Bz336eMeRSQI4L8wIQl7y7GVwbrl1IJnybPD8w3Db4vymM+wzqUPnN/PNPDmwwZjOKck+qNxt2YDK9ZZ9L+BdlUNUgO4qGkS6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ztqn1KaSS6zzGfb7F8YLev4Nemg+CyqNf4h/al2FBx8=;
 b=ffXoDwbW+Q/qNBbbs4g8lyVEKCDA9P8JiEuE/hdMP5thd/GS5ETJx7MeXc3GhzpuIkCq7m9QCie3dZmZ7zWC8L64Mbp+TdC1maL8q+3W2Tkhu2/w3SWvoPTW3LZAYOErG/1sW1fn3wLQ7KZFNrhDk8ut960vnZGmuhufyom7/zYYdhZLESYp+0yag6Ge6AgiJq5Ok+UMb+9g+GQnCZDF+7lwjFCnl6A9A/wb27LhjrhX+kOppsy7GBN7BbVXB9RCAUfyAxmJDNXLxc6pWQ+wAqIULVq6/aeLIUWY7K95m+uD9WEhHiv4c+KR8lXKZg9HJupvGi6K+KchkpZYR+JbKQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SA0PR12MB4382.namprd12.prod.outlook.com (2603:10b6:806:9a::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 21:18:24 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 21:18:24 +0000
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
 linux-cxl@vger.kernel.org
Subject: Re: [PATCH 4/4] mm/memremap: call set_page_refcounted() after
 preparing the new page
Date: Wed, 09 Dec 2026 16:18:23 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <C68B00D1-768C-4601-8495-ED5D90A00878@nvidia.com>
In-Reply-To: <20261209-set_page_refcounted-v1-4-9608eebc4f7d@kernel.org>
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
 <20261209-set_page_refcounted-v1-4-9608eebc4f7d@kernel.org>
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SA0PR12MB4382:EE_
X-MS-Office365-Filtering-Correlation-Id: 9826ae27-0f79-498a-273b-08df5639f589
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|376014|366016|23010399003|22082099003|261021123027099003|18002099003|10067099003|261021121427099003|261102123227099003|4143699003|11063799006|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info:
	QDnUiBM15IaP7Jfj6oLbhGjNnCRJJHTl0qN3J2P50e/x1AawFgpdZxpVWYJILLqbldfkl7oEogOqNE0yne3sLDLtK71Tr2BUcjg5JFdi2X/wV6gUWn2sZ0IUSBw/hMrR4q5ofMLAxZhbAqyOlR6OjcdzT6c5bXgJzFyDilt2EJbB5CUqPjf6JaqXdmZosjq8BAz+oui7f3E/WZF1SYK9+68niTJbf4oKiArQ39HVvLUc+XJhcTL6l6UE4ZlsXoiVgp8Z0NUKEPDTOIWmQw3UlDPov4mRmT41CwZAZV9KloB6mB0zpy5NCXOXhuoObHHLyA3HWBcQijyfuZlnuQ/GRUt6R4DQsiN6Iz63JcAPPnCRvfGNr5WtG7S5qZipkuiPrhpTqo8j/KHMFbg9nYTEjKqWdvLm8iwLPxLxfqEnRX0vOMlPfLjo9RAv7B0fANRQYDLzsmB0LR5eMohw7/srrxmdlugaMj7PsfXeemH9V/QIjVng/HKNxkC8o0SNvBUqNc7ro/UJHRwSphSzz0oD3vSc+pclsxBWiqQfOvOPNi/i7nWdtyKGC5gtxLbKVPAlS2jEUroNvidMZ7Bh03u4xbol7lGuQh7q7oMIG9EUIq7aY6qvw0cMSedATPYJB+PxTXdIC+NNyJiHAh0+SsmiynC7RVXxBhuPlX3dv2jVtHs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(376014)(366016)(23010399003)(22082099003)(261021123027099003)(18002099003)(10067099003)(261021121427099003)(261102123227099003)(4143699003)(11063799006)(56012099006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?SDZwOKiYo5ZD/U2y5+SqlbVHaVdDKBENQM8JZViIZK16LxIN7rFyJy9Q73Eu?=
 =?us-ascii?Q?P3hdy0fqMxzaas7xIP9P33zAsazCPeQJXSi4yhPv7jlAbBWrMoTUD4Z+fIYy?=
 =?us-ascii?Q?YclksMOhUvKjVK3CmjvWXktoSbP9DlUYrmnnc8ADa2ESO7TWBZjv0iko0/uL?=
 =?us-ascii?Q?5gLDnQ+09X0u/uQUt2zWpFrmNLkj7+gXM1bhFvUMBdqAP8N2LhvYnu4LdcQW?=
 =?us-ascii?Q?o7mVr9jGDvXNKI9G1M725kQiKuMZkkU0iHZoMbRa5SWoDAp15Sa0JyR5K9DB?=
 =?us-ascii?Q?NIKGqvmOuzbRkBZnl3b2Qoy8ZES+WzeJNkTMpKdgnFYaFASoxOSRpblsQuKK?=
 =?us-ascii?Q?MdNM55+S2jRylCjTalDsgO6rAHCrSLtCDAeSac/8G2BV60cmLaE/azMY+yAG?=
 =?us-ascii?Q?wGUb/C9nn5tKAHjK58Q2ksbaXuoRVWvy9gZOZrK2Srzts7RaFPVvkqdR7WYi?=
 =?us-ascii?Q?xvNakiycR7HQmJHsZavx2M4G8MMQvEoyAAwvs7V31ZdjeL/nG0l7a+s0YQkn?=
 =?us-ascii?Q?SQOR8+Ka9LkLMTT0sFS46AeDfxnRdY29lKXj1wxILo7viJEYuVb3VB51U0kf?=
 =?us-ascii?Q?42VzSif69bACA6i1zT0u1bzOItR6hVqhcivREfhyT15U8CnhxVDDFuwXXCQi?=
 =?us-ascii?Q?CWk0hr6ajTK6uiOW/l6kFiFV7+bHEiHJhYl19zugJ1xB1WqG31XJzVgFZIW8?=
 =?us-ascii?Q?YsnrRUkh+a5Ntu3j5wUwgZWzFmHqD8Tg1ZJDhLdU22xcp1iRe3Dc75jxM9Vn?=
 =?us-ascii?Q?DsuROb79HKcAp/lta30AJpYl01DjDeojFnR50oPyS6+s3ux3o6KQqFoybqmg?=
 =?us-ascii?Q?yfqCIHegQ/dsut2Je1ZLEBLuQR9Gomi7qGq0j89gNUPHE9daxgmgVZTRiBST?=
 =?us-ascii?Q?jNxNlQ+v+jp4tOcUwVohfioSOa28MR6RGGL1cqCl/GzdT4Ppjuhn1rzbi45n?=
 =?us-ascii?Q?x/44M6zBJ0TX2KEQezlQS6eaGLZV/xhK+ErHKMn+TdDU6WV1aE6BPO6FQrT9?=
 =?us-ascii?Q?rtpSh38q7CHqs9228BjroiJM3zLBCd1uF4jSYVr1qbZVG/dli97gtYrnwmo0?=
 =?us-ascii?Q?6dkB9UMnNvm62pCbu2GbtbnY4cJJzbUdj4kcM1YcKsTl4tZ1lx7zXcfNnoBi?=
 =?us-ascii?Q?sdIlf4KPKUczNlFq3B/ABTCIJfxmm7u6cdlN+nyzvg38rxbyMfFj9Fgte226?=
 =?us-ascii?Q?8wZxS/lmio0Dt+Q5+c/WqTGrWHq9WHsZvw03HcPm/d7abNbqFQeGJ0rlVP7O?=
 =?us-ascii?Q?602XP1wxSiY7xF+QA3kscc4BZc31R79Xz8nv8LyChO+4V864iJ4xh2J5wArV?=
 =?us-ascii?Q?F82UwfaCPiZr24VI8arE+kq49qLczrPNngBG14720abVO4VpFvwnhy/K9VJa?=
 =?us-ascii?Q?oqv8YwV/eWPz/upqmDfzw5CBzb68Axf3Ab/aAZwyED19gcnzZgEl4Y/KUN/1?=
 =?us-ascii?Q?MLFGLZeKEyQGT+V1JAfNm8TQGQVVXtjjBeN0smNNqqVYG83v2kBcNhOE7J9S?=
 =?us-ascii?Q?fIeQNSCpkDikRVFhT7AYAQwDVr/owX4CkSq4yNDeephLRPf/ldsD3mhiTTG8?=
 =?us-ascii?Q?n7TIUJykWkv/ukrTSdXiUUkgqSMaHCkYoJqEmjMHADB2gbDMj82sLgxscysb?=
 =?us-ascii?Q?8CktEY+R8NMtE6sad1Jd+vX9fct2PZt3TN/KL1Ui6bm1L4PVcEYXmElVldN/?=
 =?us-ascii?Q?CveXhAjfBtjH3so2xTyQCDDPguMU2YSGPbvnoQ0eq3slZ07H?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9826ae27-0f79-498a-273b-08df5639f589
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:18:24.3070
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fWFg0N4EYHdNotk3f9GJUq6xhBNno6QS+ld+yXZADJnGBz675WZYb7rES0277HUs
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB4382

On 9 Dec 2026, at 15:20, David Hildenbrand (Arm) wrote:

> Let's just be consistent and prepare the pages before exposing them
> to speculative refcount users like GUP-fast. Nothing should be
> broken right now, so this is not a fix.
>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/memremap.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
LGTM.

Reviewed-by: Zi Yan <ziy@nvidia.com>

Best Regards,
Yan, Zi
