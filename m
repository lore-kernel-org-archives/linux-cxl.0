Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797251793;
	b=4SU3rLfZB4W2LZObftLaf93JFCw/mpggRlNhhu76QSK2TYuJxbx67M+km9ebZU2i811L
	 0MbEGQINv4+ONKtVv9PwnYr/kFx2SiWSdy18TaQ+NsdxR8k1oqzkif2Wb9QxTl7WqeWLN
	 qZ7xPf1m/l8s3OgaoSKQgo1xry4m+4hntCyFt8Xc3MJTPK1Nacx67DBDgbH6r6/gAj1hq
	 qi57v26vH7vKM6Gv9/G6r1WHbkWfVFcD5NmTuIw0F24/N0aXfvV1RKt/9v1LWTt8lTz40
	 +d5eMS+vZGzDyIWvjLBpFAKmncd9EmbWicA4fhYRTpJzp0+L+M3AsgNP09urKmjtsfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251793;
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
	bh=tgFk4Oa2hkEzXqYwsopzNm0L8WlT2TqTDZr0VDj2AMw=;
	b=LoaSvb53XRjZog/al2OfZRRClyOXO+TmJv3+5yJWHCf5rWqD392b/ldy1lQr+ZzTMqyB
	 JUViPh7PX3WJtWBusNfSWNqiB6RvctzsdMsOPwiLxPg01X1hsG9UsMMV1R4QhGTRFVTbc
	 4b7kp3+MuFnvivKR3DM3VjfSloIubYB23KGrYuVPtPAix4B2qqF62asQAIl0e29yfO+gl
	 tcJ5L34rCeMVUMZGGgJKXIL6jou5BqGe33wuN81wDH8etdx2JhotoJrnWQ4djvCVqUCI1
	 0FOAh9O3cETH5SPXU9V1FdsDuGV1MoH0s0RGBuYy9jewTNU/noUeH+lcTgKgUA1Rsvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=INWhBdub;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.69
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012069.outbound.protection.outlook.com [52.101.53.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03522606A31D
	for <linux-cxl@vger.kernel.org>; Mon, 14 Dec 2026 12:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03522606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=INWhBdub
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n/IgOehuzjHRah+riHTlXCtcW8Y5cuLJdCPKUAKgrqrLGXLazHZ+KMJ/kIgLl9uEhz0BfO1k2ZGLYkhNyNqhCrKKTeaCYyOGy+DdMiJ0Sn7asNPjmySxPDjmm863RwMqcWNaBhWSwV5g+CR3X5cEuBzbIUUm8MxvkErXJmiKiJolRnKNPyF4U5pdnI0F+a7ztZ6fLqddpxr7hm1UIsriJZ8cTb70xbrQ6hIiuByzJjNXNigwv7hzyImtHrMn8nOZaOTQGUS91+F5pI81Fr52XOLX7XqRHgU5HpMzg8sINorcazksegMq9IDwlSIqM29ftQywUlj1PsaN/bwIeWUwNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tgFk4Oa2hkEzXqYwsopzNm0L8WlT2TqTDZr0VDj2AMw=;
 b=orFUDMLn5dRsmLB0ZcaYONakhwPbQ/xG3FKHsww99iyyIrCbnSQ6mixZxwz0KO7etn2hlfYHniUq3yP3IPAoyBQ0ERpSesg66uHeW7/A+ASWSOwn8PGTyjbgZi8Wf6QvHvAyEtRB8BYECwtkCvwVo11bOnTXH3Dl5mydg5R7gt7AhajTM6MlsLYOXdHorFRBJAtwXB4eWkrZEWkTZWyTk6Z8aUeaLBTgX1KmpQPzofKg98Y6oUpQMZHmZP1aPJACiDJPMh/cNuv/QHHBA990SjojpDiuj+8O6/5nqb/90jRGo4MGj7f7tByyvQ/lw58Rew+Tjtq/8dOeIA1UZsw/bA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tgFk4Oa2hkEzXqYwsopzNm0L8WlT2TqTDZr0VDj2AMw=;
 b=INWhBdub8qx6V0QqFWly+bq66XoyGLKnEhtiKk0RpmJRMvJHXljDwHHeAhShvSyp3QTdywirjzLREQf1txYe/KTV1wv9pz6No/cRJbWnw2+HJqGFpzOVLiah1CCxCVWKop4dfSB8ScBbMMwmPvMFAPfMynpDVjVt5nzSLUFlvMOZ20LempCyyWXY8WmUoRmZSM5V/KTc+wEbBUJDzmnCj6sUvtyxtFhFT5YAgOm7DnIwd7vjMaGIrOdz4eTFS1qhYUJkp5xAiU9hP9ZaHJR0i7G+i9YrJi6S3zGRDlM+2wpEIW1KLbG2WEzbmvmlqztPkAbL+A/SwVaBogG4msKh1Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by SN7PR12MB7953.namprd12.prod.outlook.com
 (2603:10b6:806:345::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Mon, 14 Dec
 2026 12:36:29 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 12:36:29 +0000
Date: Mon, 14 Dec 2026 20:36:22 +0800
From: Richard Cheng <icheng@nvidia.com>
To: Unsung Lee <unsung0317@gmail.com>
Cc: linux-cxl@vger.kernel.org, dave@stgolabs.net, jic23@kernel.org, 
	dave.jiang@intel.com, alison.schofield@intel.com, vishal.l.verma@intel.com, 
	djbw@kernel.org, iweiny@kernel.org, ming.li@zohomail.com
Subject: Re: [PATCH v3] cxl/memdev: Report a firmware upload timeout as such
Message-ID: <ax_ipuKyEuL9NUNe@MWDK4CY14F>
References: <20261210123920.55430-1-unsung0317@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210123920.55430-1-unsung0317@gmail.com>
X-ClientProxiedBy: SI2PR04CA0015.apcprd04.prod.outlook.com
 (2603:1096:4:197::21) To LV2PR12MB903269.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV2PR12MB903269:EE_|SN7PR12MB7953:EE_
X-MS-Office365-Filtering-Correlation-Id: 648dc76b-fe17-4b20-6d54-08df59dee015
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261021121427099003|261021123027099003|261026140227099003|261022105027099003|261026121527099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	LgG0QgXJPE47lcXzNbzYktkQtw/zA6LqRR12W7Cu7zsaqfljHuQkPCkfBu28daX6HGpplpIcoL9LcZfBv2FBqa8Bn0h3/Am0zCIWdDm5aQ7PSNUDqIfV8YIfSarg+oi0HfRrhuW3v+z9IaShgNAzDI4KI0sToMHdcSniKmT05j/6MtyRx6uHwXNMZZbSyXZJUhbItBMVQyiZvwt6nWXF4axt/pEwmZGeAq7lJiEvtLj/btvdPTgg1YFMybXiOmOTfZyiuFP8RfOmy58KPQdqfdWYrFl/B+7QPwdKB8Ej7FA1TOelw8s6Jg6RMcNHHq2/VwzUulxxbL7tyYqZDHjNW750nuBy1ZXtMctJlNi3x66EvjRHd3TGPQzWAHMSPEZdYkrtTCRRppn9aOPJYgIrs8ni5JGaGUp9uRL2cRYrOwfW9/VaycWtlZBfDANDnqj9jrNGXbcmPxDG07OjGn9SUrDLbcZOjmHG+7vDCUO6N7WxRmcxFSCn6qHHP3aRWknL+pD0i4F+nhb//pbZjIgmbH2n+X79OnA1ZRNKrBXVLRHlUsOLwIdmoD4mhoK4H40rVf7+fmFk0rgkZnt0U4XqMTYRwqag8k2RYHaLDFGKEvCRiT8sylkFyg0xhyXUg8pvmns/1SwaFbAVEGDkxOmlrcFUIeKWN6VcUa/vTFKyHDk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261026140227099003)(261022105027099003)(261026121527099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?k1W8KAMMwP5JtsYYR1WMzXod/akb5056nx4T7bz2YX/UPSuEDbfCcaobFKwR?=
 =?us-ascii?Q?eknWrXPUPdne9DaYaXJCl21hDP5mSFkQqzNJnHkvpls2HV/1IcFM/ZQ4P3Yj?=
 =?us-ascii?Q?2WWV9J5BOnniKb+bU4uCL12GkCVB5mpm2l+qQiPlTXxMoRqrgveoLDrCA3d5?=
 =?us-ascii?Q?+9u1gnNlSxkhcScWbBI2IDebnH37spnqMJF7AdaE9sxKVZGgHEubjE7Fh/Yj?=
 =?us-ascii?Q?Frzrbg7ya0xNW/XuAvn5aPwJRx4/aJBcKgjsIOdKcsBNLD6zN/BWwJ3wJARW?=
 =?us-ascii?Q?oIzRi9J622Fqb43Uiz6HzJlMFwfAITIE2ErP1KxIASOsMu3ZjQ7AwthGfzEV?=
 =?us-ascii?Q?70cMy6S6a2Fds0gtKmdr/8p/4N524fhkdRnHmjG5Ntm8bZptC6oiErrddM2J?=
 =?us-ascii?Q?n8Wqdz8msFU2ufVLiW3F0K+Ke8WQLmNdjIyq/73614kwkrAPzJProYnz30Cn?=
 =?us-ascii?Q?jYwqUlFIC3ZLWfG+Xfl5bvJ2EkaIJDBg7e74z9a6O9pyx6SUoUkf83cZNAM8?=
 =?us-ascii?Q?Vo+VpwNOhDA236j8NsMfX/ehQx5ZYfsQU0VOaF/mEGgLFsgSz4E0oaKvtBjl?=
 =?us-ascii?Q?SpWbsGk2IYEijHqaWwSZ3lPEk1bbCnfzfOvsh5WFPhq0gf+iBOs7XE22l+JU?=
 =?us-ascii?Q?Idomu86p4ygocGMtPwRzp/xELqv7CB7/6EheQ+IKoUiiriV0LnQe6pRaPIGM?=
 =?us-ascii?Q?E7Ylj05Z1mWkTMGsUOX6rRgziBXlitAIDuQ1wAogw2X+yyuqSHf7KaiUt/ng?=
 =?us-ascii?Q?kGWikfybD9TuLjUqAL4aIj7rRL6JQGQphxI186KTdYopkGH0aESjORIiAii9?=
 =?us-ascii?Q?rlgZmLGLUzxRew/Al5Ai0yTZfonXu1tguZAJgE2Y1loxrLXGKC6aoCHS6zR/?=
 =?us-ascii?Q?AyhZwUkzu2MmU8mWHZDXsjQKS1QgSm2c4igs61ZTRkGDkziuCTIB4AaiO/0N?=
 =?us-ascii?Q?GIJyFVr68LdprQ2RVUN08mDlQUHF5pt/g7WUkEaS2ILLTkM1jEC3v2M+WrBA?=
 =?us-ascii?Q?V2gYkFD+n/NGsyq57I9XENTegwYczcUF65ZkHBon3D1/6ddkI5fOHOJ3CFch?=
 =?us-ascii?Q?dYmvRyhNXLdtlBd4c0MkENPGUvLYqWnixeV1Cje//5Qhy9mssJ8V5zn10Ysm?=
 =?us-ascii?Q?0u12jT/9ElkxlUqbc2uzM5ZhDIMTMQq4c08p7sZyzrnwzKMRN4gXd1GpIcqE?=
 =?us-ascii?Q?DhlzF+gLTsMfhpSRdSN1gQdy4AWLy1fj625DZSAehier8WjxAJFeB2INmOsU?=
 =?us-ascii?Q?oKiksXCw1NVDcoEYz+AMj2h2v7VYcR98jbPj21piUf+zm9XmO3CQ4Ubbz49U?=
 =?us-ascii?Q?TyITC3/dbliY0ZbVqStxkCCngB6jfrgwaKITlPGCDS0cOJS5coqHbSddrQyv?=
 =?us-ascii?Q?BqvIhLSOXghQKW1KGHagVyqbC1qik28dKh7n4bH1YN6EqyvJoTXYTbLZh127?=
 =?us-ascii?Q?o6hwBUStxDWxN7uz25jDSzfCQWD3ul9IdMR64WSfogNiln5ByeOzF4kkH3A/?=
 =?us-ascii?Q?7M6ULR+kXmd+J4SpX6eOUIVwq+Fp5DpX8OTyyOaG0Gdzx5qo4cmmNF7OKwGb?=
 =?us-ascii?Q?xRnJmeN5vpbPL7nK6vA0yX6grRZCLsQThW15WE/Pg/1hmNYbGrov2Ck/mkWa?=
 =?us-ascii?Q?bcfM5va5BIYHOWKr4MRpewvp8TFHc2lGzMmtQ9mxLKY3qYPSpzz2tx3ten8G?=
 =?us-ascii?Q?Yj4JEjH0oTXpNJPlH/06yGsBrO50UOLlIIOFrGuDUfVW1jH0xBHoJJD4Z+ot?=
 =?us-ascii?Q?A8gXMnEo1A=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 648dc76b-fe17-4b20-6d54-08df59dee015
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:36:28.9838
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bCWAwpO59SOtb8nmUK7ATG+uqIAq304xym+rrUg1nSyz0aJdwxhtBTkU6g4JEzVBMoi/ZgQC8kJvWqVj2rFRRw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7953

On Thu, Dec 10, 2026 at 09:39:20PM +0800, Unsung Lee wrote:
> When Transfer FW times out, the device may still complete it, yet the
> upload reports read-write-error. Report timeout instead.
> 
> Reviewed-by: Davidlohr Bueso <dave@stgolabs.net>
> Signed-off-by: Unsung Lee <unsung0317@gmail.com>

Reviewed-by: Richard Cheng <icheng@nvidia.com>

> ---
> v3:
> - Dropped the Activate FW hunk, per Davidlohr and Jonathan. The patch
>   now changes Transfer FW only. I kept Davidlohr's Reviewed-by since the
>   change only got smaller; please say if you would rather I drop it.
> - Rebased on v7.4-rc6.
> 
> v2: https://lore.kernel.org/linux-cxl/20261208081927.11259-1-unsung0317@gmail.com/
> - Dropped patch 1, per Davidlohr.
> - Removed Activate FW from the changelog.
> 
> v1: https://lore.kernel.org/linux-cxl/20261204125028.540278-1-unsung0317@gmail.com/
> 
>  drivers/cxl/core/memdev.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/cxl/core/memdev.c b/drivers/cxl/core/memdev.c
> index 787988e92965..1ef07546f59d 100644
> --- a/drivers/cxl/core/memdev.c
> +++ b/drivers/cxl/core/memdev.c
> @@ -1121,7 +1121,8 @@ static enum fw_upload_err cxl_fw_write(struct fw_upload *fwl, const u8 *data,
>  
>  	rc = cxl_internal_send_cmd(cxl_mbox, &mbox_cmd);
>  	if (rc < 0) {
> -		rc = FW_UPLOAD_ERR_RW_ERROR;
> +		rc = rc == -ETIMEDOUT ? FW_UPLOAD_ERR_TIMEOUT :
> +					FW_UPLOAD_ERR_RW_ERROR;
>  		goto out_free;
>  	}
>  
> 
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> -- 
> 2.34.1
> 
