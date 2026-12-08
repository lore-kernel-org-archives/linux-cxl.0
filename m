Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796726215;
	b=YLXO07bL0AVHt/L7CORQIiZhWXLp4OSKrpoeAYFoSeLHkX3WfIR06RkpEuK0/NDxQA9N
	 BReVA4LSpKHkNi/ZxtBz0FH0HPzmi8EsnPfTteYqOyfCb2hjfHXXEX1AM9Rx05pG5BYxI
	 JmYmfUXFseJ74Z0ufdX74IxUOhVctY+XZhJ0O/D78fiF1FkYhtDXr8eRaf9rGaCCYeu8F
	 OC4A8ScOgCp7/RejPWxEjsDqwAlaQZw2eyBP6zqRSK8nxfZPr+Pl0/mgFVO0LLx6ywdKe
	 iSFCebw+I+A/MEFZyVfZrZ5YNbB57tZVHYOpgPcglQXpjRFg+x+kxj3PX+OCXh7p2eA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726215;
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
	bh=LiNCZa4f1GVARyJBdYy7VGwJgDu83AIb9y4WRL2XrnM=;
	b=c3s/N5B1Ou5rC+kVJ3j1Mhaf/t0Pbam0gShDqv3YCsY0ahuAhSUDZfgn/wyzLKgvmJhO
	 28LOCm8dcS/qGJR79Aj3P3VK+BZU8ZYLv/3Z1z0hMshrwt6BzfdVBmPepQ4pcIxP2Gkbw
	 LRrcAsIdkbnrv0K3rlzHS2tGQUlSsniClZiadQpjYw04B5dzYUtKumRKH9qP0YmA6i2T5
	 pClvkKb7ktRFu1WW4MNPJHeVO4WWQSYP1F69s2jD1FUd5dPgxxXQtXCeDtUWyg+9Ritf+
	 N4qhRlNW6zLEw6/G2XRsGZauOl5KUBAZc49KCPBTp1OrSBX22Gjv8hR7EXxoIgbCePA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PwE1MjAF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.37
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010037.outbound.protection.outlook.com [52.101.61.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD0F7606A31D
	for <linux-cxl@vger.kernel.org>; Tue,  8 Dec 2026 10:36:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD0F7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PwE1MjAF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bcSVh4/lgxZGreNfPaOy2RHAg2c/+mZoTutYL+IJEg9/DCWEDIuSRb88LINX5JXYUnDrFrm7uf9Da5KgzeYNQXtTbbXEP9OGFDA7G3aPZq7DCsYRzFVrn7b0VIiQYcWJvrH/n5up0r0Ig0kRVvuqGR5taEMWCogZxx6Iq4AJ0ze1HZuwZqeGQJoYusfnIBlDJp7UkHUvx0TTletY1JS1QvW+fqJT1qQaLe86X0OH1CGHoKJa81BDV9JNhb6v7vTxyrJ+gNYp039mhXsqbpS4yPanKxnuwv87UDoUAtYtYcM+iI3QzHuXpStHIBlFqyUFPm8Hb7971YgTwUDw2u5RpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LiNCZa4f1GVARyJBdYy7VGwJgDu83AIb9y4WRL2XrnM=;
 b=hfQHwfq1cJkTcfCFJ8DHlviw/ItXP940JCdWohsfHCIFpbIMyWEQyEHH/WxsympNTZS8FTJ/gXea3jg2gUVippnvCJ+RvR9IwTdZu/kR9b6+9D6TeOu4qfc26xOtgb3ylsdGc3fjS0UKGmvMFbG2C6lir/RNWnpk1CvpHTskkyJRQfqcK50DGRJ0S/NfUbfa2ea+bl7paPm5q2PwAtdpiDdxBJ5xY1L6B4MTkPRyADK2/yqMVbvCMiwlRyGe6lnmmZlvpNxJBFxBuFBRFZd9QEFVJf/sIgmy9AK24aTwSIfQ81XhaKIVJ01yWW+c1a+cokOgPZg5q4FoLzt3BA9IzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LiNCZa4f1GVARyJBdYy7VGwJgDu83AIb9y4WRL2XrnM=;
 b=PwE1MjAFt2zmnutwBIg9EH8z5qPMv97xf1XEGw+YVogGO2A6eV6Nr7imL5YuP5wlyW83g4+Ql0WOkyHdO8s92e9ib1klYBKVsxqTwvKARD64bCoTyJ07uvAuzdGYK5cQuJh7C9LuOjOo3Fc/wnRYNOPoC9azMZC7e/fWiCOz77xgE8M+0DCYZFRQrWUT46JVTRQNdtyd0ME9u1ptVtmpXioYFare+Fz+O5d0xpxdZtRRXR++Dp95L3z7NM7VJSnPHWxw+dCkVWj35s9L9nMXjSZfZ9EYkmANCOinhH5/OSEdZ0A9raSJHeNHm/SQgkObYtjgbJLYeHjTGTGM7Rb0Tg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by SA0PR12MB4367.namprd12.prod.outlook.com
 (2603:10b6:806:94::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 10:36:51 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 10:36:51 +0000
Date: Tue, 8 Dec 2026 18:36:44 +0800
From: Richard Cheng <icheng@nvidia.com>
To: Davidlohr Bueso <dave@stgolabs.net>
Cc: dave.jiang@intel.com, jic23@kernel.org, alison.schofield@intel.com, 
	ming.li@zohomail.com, benjamin.cheatham@amd.com, unsung0317@gmail.com, 
	linux-cxl@vger.kernel.org
Subject: Re: [PATCH v2 01/10] cxl/pci: Reschedule the poller with the capped
 timeout
Message-ID: <axfci0-u8juczaTb@MWDK4CY14F>
References: <20261202154404.4016305-1-dave@stgolabs.net>
 <20261202154404.4016305-2-dave@stgolabs.net>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202154404.4016305-2-dave@stgolabs.net>
X-ClientProxiedBy: SI2PR04CA0011.apcprd04.prod.outlook.com
 (2603:1096:4:197::10) To LV2PR12MB903269.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV2PR12MB903269:EE_|SA0PR12MB4367:EE_
X-MS-Office365-Filtering-Correlation-Id: c0b30bda-d74c-41d3-6f0b-08df55172b50
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|10067099003|56012099006|261021123027099003|261021121427099003|261022075727099003|261102123227099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	n1h8j4IywdiyfXtoUaeGF4R6K1yjk0AN+WOfZKf4Tly9Jt1mCNrpraTi0IzXdqUFSjI4MmuTeFN7UF4o7Pi/v6bnQCCMzpw6xMmhsybFPJY/jI7AztnaDkiOMda7OSK2y5lhfv/JvV+YZbXpfpby1JfZ7kboQrC0esf0+JBUnTKVPMm09nuVVxllLvfz5Dfg+A+f+p1xScUw37WJBOSfbRcbBf7wdMSWRehSU20Eg25+8IALD+LxMdl9XT9yBQjrtde8t9PUgLxJ1xWhVluaUK2c2rKE4Y32sAXQ/ABdgc6596gHzGRiDsQQic+CJXLk3ZWClS98ZSOP8L+MqGVY05VdP20ei5k+3fvCbFV6INjBBYlc+hiQgFjJECZMZHAnP4nuOS3/yz/0Z2Ng03hVt/zP3qeSazDd5ORzaluIizl4ivWFUgrt+QsmxYIrDi6ZzB6p7XzecB6OWIEW5nEoRZlhusazt/BUUgdTyUq2xxrovBunWgueSzfjlZ2bJy2XfKxMuPkIJPMA61BYGUKXtYHQe/HndCoURqbntEmY/go2bk44Y2Xn6IKTy64Qu+gdpBsMJHgpHgsWMLzvCuQtCKLSgxHuJ7vLbUzweyuktt0iAVJ2LKmxxOaWg4qpOCC7xxeWi1dBn9F/UfTt/BlW0gW0rETU/1L7X331dMHTp30=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261022075727099003)(261102123227099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?GCx03KQR5W8t39FxOzd58ZniaI5dAmuY7WqSq/TWBePa5zep9FRphvwo2JBA?=
 =?us-ascii?Q?uwNm6X3niSiRzgec2+mHDKsYbep5Zc82Rnv6lSt7eB/YTvSDpmwG7jbrZM0i?=
 =?us-ascii?Q?l5JlXsvBVOFYVfPN5HhU1TekepsG46noztR/xQgfVHyNrO20HI1cg4QNvMbz?=
 =?us-ascii?Q?DbS5DgCYKjq/3owI9lcRzBBsiX1UrNCsMwq8uNGex4sShdMSsToJMpP5i0mp?=
 =?us-ascii?Q?dJKLLjzGwwdndsCco0RUWtJolIuvvOvQM2tz8PN9Q07ng/grAFZp3pgo2U+L?=
 =?us-ascii?Q?pU0G/1U7uMBmwJXDPKj6mcDqf5EzgfFtyeDxxb1/GTdw+kZi6EoV5fvh1C6v?=
 =?us-ascii?Q?HFZHULmNTR7Cs//qRwtMuyoeDH+8iWwiZ8X0GxO+Hu0TwQBxNBzkNcShzRdV?=
 =?us-ascii?Q?sIFyMqJGtiaXNiFNtC5rqH4og+yiQrEYa3e77cebMVP6fC4l8MJUYguyouQ5?=
 =?us-ascii?Q?p4Je6Qaiw2tf1xkF6vBZpB1q4cFJsUAe5zIiEjdaaNV4dpbFDGAQwmgJ/NkQ?=
 =?us-ascii?Q?yxNYjhW4onp099s/E8RAxWqA5BcqSPjj3L5+wJv/wvdXr0Kb97TkrBUrBypT?=
 =?us-ascii?Q?8iu5pCnh5MZHKalcSyGthNxcUhuNyAUaZeZBS01bFGDqpAPA2JNTto5fvqQW?=
 =?us-ascii?Q?5yBQspfXuBd8ptxeuRcZtcA5ngNboevPBhxS0abJ/Q4Kxard81i4thQPbBS2?=
 =?us-ascii?Q?tCRa2Fyo+LvIgVexA5H9ATUZyOEKMpZDEdeucgeqo+FNicx87XITXWAxvYcB?=
 =?us-ascii?Q?f3VhGj5lBXCcsGuPJcQm4qgerhe/tDeK4bsHJOk5SPxuOnOz3nHFaj+YnZJG?=
 =?us-ascii?Q?qxul9F7MVwybOqa7VP2/3Gb60QbWGnQhsGORo3pnJHCC7mfwKUoiF7/secsz?=
 =?us-ascii?Q?KOhvVxRgwpUi1djWPee8lmpo9U/KL8ye+gZrEWz8KNTnOb99RMidqVqF5PI4?=
 =?us-ascii?Q?qdi27oxnMB7xU3kBOU3xU5SID7dJsf12V802kgaWWsAXmmbNlEoqmVeVFf6N?=
 =?us-ascii?Q?Knqc++BcLA4THY4PxXt7NdRKx/iZ8Jv2DCcTBUNUQh3R8zX9qtjtUk2somyn?=
 =?us-ascii?Q?lDIwTOM6moYpOJ5k8xYm8zns1fGut0oAtVWawOwKcqUMtVt5QpPKGDs5jS4u?=
 =?us-ascii?Q?S2L1HsmBbyCaI8IH+PSYgxxWEEKqDJ9RTaNrU5dAZ8XmxpReEI2wHbWEX480?=
 =?us-ascii?Q?SacytUKX7RoIOrnuHRTeFNqhBJrAvFW5suyP3tuaY2oxV3yGzdhXSOckVTvw?=
 =?us-ascii?Q?VMKc2fu/bRSySAvqpXMXA392nGuBKjS+M2NYQrfVs0CzjTc5lgnElf6qkn2R?=
 =?us-ascii?Q?PBlg+CcbwCQZ8vMdp0JVoNl2mZW3EJcCkm0UHTsGA/2sQ5dpBLcVFbQ7EOBi?=
 =?us-ascii?Q?RLuEhXw/5gc6eHF1Lfn8dqgpqUkyCaTE22l4FlQx+9bgxseirVSYPg7pcuQj?=
 =?us-ascii?Q?LhVNNSYtEe2yyQ+XuHW/SWJ6/kntH6df0XotPTnWmOWtEssJcxDz2qRBMDwM?=
 =?us-ascii?Q?9zEWNqCz/sIHIOGpF62IcnaMIj7K9P6mqQCaEdBbEUdhz1B6iso/ylNbbopx?=
 =?us-ascii?Q?O1ief+1uu6PsRBzGFnlL0x6UeVS+UaFZe0kfkv0E04LWUs/cAtczX0d+qoGf?=
 =?us-ascii?Q?xrZqujRTZvIuqH7SkYXhy9K+NZZQIjn6kR2OLoENyQSVKT6uyj+vCnZdIYz2?=
 =?us-ascii?Q?cdXkwvGbnY6bgBvuudJ1CSi6L3WEdkaemMgXyOR1HFoEtezXc5gPYrLaxMNI?=
 =?us-ascii?Q?rz1j/aAN0w=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c0b30bda-d74c-41d3-6f0b-08df55172b50
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:36:51.1890
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: h7mMTs0NoPWbqMY3Qg2PCkhAWSQd6dP3ZOX8IcSO/MMAANVcRWZjUWkoaCm1U4P+GtdxfGWjOfqXXTbU4Y0pFw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB4367

On Wed, Dec 02, 2026 at 07:43:55AM +0800, Davidlohr Bueso wrote:
> cxl_mbox_sanitize_work() backs off by 10 seconds every time it finds
> the sanitize still running, up to 15 minutes. The cap is only applied
> to the stored poll_tmo_secs however, while the work is rescheduled with
> the uncapped value. Once the limit is reached the poller runs every 910
> seconds instead.
> 
> Compute the capped value first, and use it for both.
>

Good catch.

Reviewed-by: Richard Cheng <icheng@nvidia.com>
 
> Fixes: 0c36b6ad436a ("cxl/mbox: Add sanitization handling machinery")
> Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>
> ---
>  drivers/cxl/pci.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/cxl/pci.c b/drivers/cxl/pci.c
> index 8ce58917c32d..96c1e3381961 100644
> --- a/drivers/cxl/pci.c
> +++ b/drivers/cxl/pci.c
> @@ -166,9 +166,9 @@ static void cxl_mbox_sanitize_work(struct work_struct *work)
>  
>  		dev_dbg(cxlds->dev, "Sanitization operation ended\n");
>  	} else {
> -		int timeout = mds->security.poll_tmo_secs + 10;
> +		int timeout = min(15 * 60, mds->security.poll_tmo_secs + 10);
>  
> -		mds->security.poll_tmo_secs = min(15 * 60, timeout);
> +		mds->security.poll_tmo_secs = timeout;
>  		schedule_delayed_work(&mds->security.poll_dwork, timeout * HZ);
>  	}
>  	mutex_unlock(&cxl_mbox->mbox_mutex);
> -- 
> 2.39.5
> 
> 
