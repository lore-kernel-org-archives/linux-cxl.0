Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798642865;
	b=wVUJjcAY1R94dhZTrlNEYbI48bRPZ5U+Vx64Iy1aNgYKwsYgrO4hCYHkCJtRsuu61CST
	 OjnAeGF95UN+kzLeGZK3ept4eXsh0UtNnXgyEIESN++H5mzz6xIpq/GAOqdCpnTuEEZ7T
	 yTC/7C38LNcYRTPvYxONGUGQYHgnaLJQUIDugwrSYnUXQmCMbpDzvcoTZf6nD4mLGJFNG
	 nXmAxc7g3aQxAz/LBLbDjrHFrwVODOQD+rV+rqN/h6S/WE6gLd9Z91yA2M8ww97xXI9rL
	 AqJOtNBR474kgjTnKm3kWo8nerJVyrMjWBx+JA/zMxcd+nAW7bF6iPF9LfaGXwQDn4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642865;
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
	bh=80YMtB2SuUl1wkRtpVvod17au4z4RjhpO/jqpQVC/ug=;
	b=Z8x5ljS0+PqTzlc4B6SF7MNQvd1iqFfQNiqGzsjQ+eu6e1lXh/V3Q5gm5zo48uDNyFnZ
	 wh+f+CfCGrPHDyx2a6CIl+xLywK6fPNYS2pz5AkWNQuC4tvP6d2zjILmRbo7rGaEKBjBh
	 vyQtKigetnbTmJPqE5BQY+cBDB2vwCnBQvEZpjFa1HO0vpeyLNJPikzrKhjmBl3XZ4XUn
	 WRwffGMQuP4P5anKqC5B2ik9LH3rdvU+XHnnyx1YhNcEz9qQ1ydvI1gmR2GKv54pKBFi8
	 dSkFjCvoxQGocxFOCG4ZcDZUR5UYIJCUHak6gOIFDnRC5QuzGTeOD52l1+3VSqrX6EQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jOo1Mfdf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.9
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012009.outbound.protection.outlook.com [52.101.48.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB73606A685
	for <linux-cxl@vger.kernel.org>; Wed, 30 Dec 2026 15:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FB73606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jOo1Mfdf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y+Im7DM+xGcS3ia0u/AHzBlTfBbM3B2jCPuM6w87XSwZSh6IAPYXMguVrVsLp/41t6BnQI9qDnMn36TGH2hwu/O1gvL5DwQ+o5iSVOkWMpfd3QZVPaZNzWhxl5m9tu4R0HKOs7my6vnRGUNS/zgGqSn7yfYz7K0ndlrGNCW8wdjWDLu9iLPArBv2qhFxssiQJTT/ulj2v10YoRk8+q+v3F+x2J+Bi2buTnVl6omiTnRKmcWZ96fKZf3AkhQA7nm8esVYRYo0sMxRr5lPq03Y9qOfknAZAopFNn3BWWsSEVRB4HN2Y6VIjE8rLcKsTWEwKoOGpWtDv6+TTO2NRPMSRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=80YMtB2SuUl1wkRtpVvod17au4z4RjhpO/jqpQVC/ug=;
 b=rihziWzMlG20KyAgYJnLG3O/aYBWyrUd6dTuMHYKfegp2K7ZkCt5NWdzK3GUKhvswPgOoz1se8EdZnelyAjJqSIhVLgq0jI37VJK0WIy7WR/tL5aE19KBNeAixmw39FFY8Lr01x3Eb0sIN4sbBJx+I94UZ3QUzbmKTf1Lq5cuXrVtMWJ11vlalitfWI3x65faqumO9B5QNFF3Wrf1Jd80sd7UsqFauWn+gpPhWfj4eNmBPPTLuwE3K5TKZi5dKUJnmnF5N+JbGZONKR3QSMVQyBXinTuKxzpu/57HJVd31F7b88jGc8TkRTJzrwLk2BPfE9PL8VUnaCuslWmmRFMQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=80YMtB2SuUl1wkRtpVvod17au4z4RjhpO/jqpQVC/ug=;
 b=jOo1Mfdf2nCTkz+xQnF+M1ZamT44kLVWJhE5DcjI8ogq+OWKpNkWW3hdqyBcOPU3amDo/lD5WDAW0rC7EgBWE8VXP0OHhrNXGlio/ZO9fxiqa2P+Cq8NxljMdO4h4IptAjOaAPVOZ2Wx7AIy8uu+lXzBwPawn9k5ln7YstRhTwchIQ11JVUctr4KYOTWCdkwBxggP/vjPs84SNpMcP6MXT7XAs12WUi/dkGKCRDivFcJHsOZJnBRRckNdgpXtw97P/Chpr1zoaZWm4RsaTnG+zD0fV85RZZttVDkeiPKRs0psjTBYqw9gJTetXWfY2G2AljZSZiqhFWH3511HLsH1g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by MN0PR12MB6152.namprd12.prod.outlook.com
 (2603:10b6:208:3c4::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 15:00:57 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%5]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 15:00:57 +0000
Date: Wed, 30 Dec 2026 23:00:49 +0800
From: Richard Cheng <icheng@nvidia.com>
To: mhonap@nvidia.com
Cc: ankita@nvidia.com, alex@shazbot.org, dave@stgolabs.net, 
	jic23@kernel.org, dave.jiang@intel.com, alison.schofield@intel.com, 
	vishal.l.verma@intel.com, kjaju@nvidia.com, iweiny@kernel.org, ming.li@zohomail.com, 
	benjamin.cheatham@amd.com, alucerop@amd.com, gourry@gourry.net, linux-cxl@vger.kernel.org, 
	terry.bowman@amd.com, kanie@linux.alibaba.com, den@valinux.co.jp, junjie.cao@intel.com
Subject: Re: [PATCH 1/5] cxl/memdev: Unbind the parent only while the memdev
 is registered
Message-ID: <azUZhzojXuBxO2Rk@MWDK4CY14F>
References: <20261229181217.1604355-1-mhonap@nvidia.com>
 <20261229181217.1604355-2-mhonap@nvidia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229181217.1604355-2-mhonap@nvidia.com>
X-ClientProxiedBy: SIAPR03CA0007.apcprd03.prod.outlook.com
 (2603:1096:4:289::30) To LV2PR12MB903269.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV2PR12MB903269:EE_|MN0PR12MB6152:EE_
X-MS-Office365-Filtering-Correlation-Id: a0384137-c020-4526-ef86-08df6685b55c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|1800799024|23010399003|366016|7416014|376014|18002099003|22082099003|10067099003|261021121427099003|261009223027099003|261102123227099003|261021123027099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|261022075727099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	9+LfHv5MRh1smfB5MKqViOkcFc+FDfi7byzghq+xihC+1f62v4A26nviBLww104fnb3nyXU3/PwnUGc5m/0rdhSkiD4tZwp46UGFGqJ7z9Yd5H0z37Chhm3B1uAHs7Cnd4bb/MAr836xb9EhkB/C3ZPgZ876FzEqAeekeM5o/Rg9Y+lm+1cQs6l29D1OFkmczG7+zdLv3vdfar7lHoe7vh7B6LLBO83+pYh5fwyHr2nE+sFy8jhOlUY05KzE/s2ODPiJEZZM3WmaCj9vGdI1b8T+GNvPj4s8CrNbphUfJlVamXqXzx5itQNuIVIJdoEyDzirKk3RGyBE0dluUflgfkwxLaIcWINccssBbtSQ6yj2FlovPdDv+eNO5gI1Yq0a5YvO3ROt5MYqAotSVFMXxw6NwOp1grDwHj9kH+xJrOP7Y4WTJpL6btlVnLBl/hYxSlcIbBkSaxV732rxm2psg6j6hgyN134t0VCTtJh0whUthGRv0ncQjLw49dpBCS868/iVbFDdkWGsFAX3bvtyPKgRBkDypVof8TEnuXuvo9gh8sTZdrnQyYJlqmOx078s5u6OwOfrNh8Gptzb9b7i0ssoGJyoCrqmcXZvkibH4nWLrevh/iG7uBbiby96jGTMvritkkaZqnCIsiTDADAvVrOX4js5O6ScPV9QQkIwdRg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(23010399003)(366016)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261021123027099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022075727099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?JA1PUc0CoWHl77DM5+9L/1Wro5f7bOQFOZhz0cF1Cy8tZ9N2tNTDs1ESXuCv?=
 =?us-ascii?Q?77+WxAciC8IvdVtjGPHRfSyfT7rjmYMNE3FCJklyIJ2M8S/9CL7N2vrstzHf?=
 =?us-ascii?Q?qaJUcmJEQn2eLnz22HeubW6DcYd/ayRk/MTGmuc+Y7pW+KRWP34NhyGjLwr1?=
 =?us-ascii?Q?uaYmlEAoPtGTwrYVwusafFvzz/NtiJY95bg9LyqcCM/XwMXNvp7vz+THrjWg?=
 =?us-ascii?Q?xiMUoW1GQ9aPusbBpw0Ud7TSX/t6mOmN9PbE4q90PuC7b9Vvzaxj8tt8uaMX?=
 =?us-ascii?Q?99rCupvlYs/DqUrqn9iHgJ3lNkz8flWCwIjuiI9t52vudkQU9F1S0g8oWkLC?=
 =?us-ascii?Q?JjqGMtlNSxi8+sfPr5a2UHfLPnPmWJ8caN7oBLwJbIUv73f7I8wF0LfZVqBz?=
 =?us-ascii?Q?gwOpvf2XnJ3NF6iVKCK9hWy/HhqqjB4IpYDZnPLFbDSlf2Ne/p6AqGSdmfST?=
 =?us-ascii?Q?HQQ2vuNDbRr7Roqeqqwyb99oovz+OzwWvAICCwBWaiMfUS4qO3g8yeu1l1TD?=
 =?us-ascii?Q?3ti6s22rd5oGCy8y5QB/fB5AU0KCfGb8zkoyWOYvwDVUGFBshHGiUUxYK1pX?=
 =?us-ascii?Q?35S74S8MeBQJGgVOMehUnFTpnD9jDngK42DJUtWydJaJXiUCNMUeVrb6/dxr?=
 =?us-ascii?Q?UMqxGFgxog8rIMbK177z6O90BJSQAlEygzK6001Q34eIb6eI0mMdpMwYT2GZ?=
 =?us-ascii?Q?J5vHn4C4Z2ls+oifGYK4yCL8BXjN5k/s47ZBd+iSI+bKE9PneHDqCH+1TmNP?=
 =?us-ascii?Q?WXlMaRxZimqu/HIKSSI65g4qPSdmcuRUTKjfADj1ch7EacLzvdbPTN/1htuh?=
 =?us-ascii?Q?2dKUmX/YpYYw8Zsi8ueRwZ2s/F007fKuINFZviQg5Yu8cVeP5fFRnxT5Z9Pi?=
 =?us-ascii?Q?JAYkVw1j9qIdPgStdn3jA+w5TDX+qhkbdtYI3Xpe0KHGhF5cTqhEOW7esoYL?=
 =?us-ascii?Q?PkGTC/a3ZRRH+23PbiqqTW8sK8IXvpVs1WLqTs/H/DpTltyyNZVkKHY15HmU?=
 =?us-ascii?Q?J1u/73JknTDrLHguDJypNgs4zgeTJREhtNjl49qFXL5oe8uJiUhczKsbjYor?=
 =?us-ascii?Q?D8GLh/KHv5E7TN20taBQ8fVCYG5io/O7TQulzIeTdEOePZ+cFAYOf6IML4tq?=
 =?us-ascii?Q?fHvVwTuK01A7jD6MVB1lscdzZ7RnPluRPRoRfUPwvOGCBi4QP8KA9N+3iFpP?=
 =?us-ascii?Q?ch/XYGFqjUP6JwuRi10kzN8bGmNlsvKhyiPmyy7YsbzB1GSIoWoIWwdjZeL5?=
 =?us-ascii?Q?tFxgcixlO2xwmrg41UObVWIYjFod6fj/ARON77WsC+rpZF950jJcW+K9ux8D?=
 =?us-ascii?Q?+VhSIgoLbwu+ZfbBSBSOYomJ3m1gaz00EvzD33U8O8G/P0t5ECdkYkNWy7Ei?=
 =?us-ascii?Q?2ET5i3WmCQSwOZY6/EfL+8I9jbg73omDnqQFj09pZ3BAtgmGhiqQ9vTeo/6Z?=
 =?us-ascii?Q?URg0xyvP/rp9zZFSPiKA41uqjp4RKuEsCaM54MO0lySKS45OEUTJRIHM3xKU?=
 =?us-ascii?Q?AViyUc/pxz3GfFVYTM0yk2DJAJ6Hd0Z7IdH9NIZhk0mnJY0uW8RRBtmZdvkB?=
 =?us-ascii?Q?AAk6ASzCzsB7ErkF9bTCqHOLHAowrr1K+X6JSFY/QCpF7coKGhOhPxIpkJGh?=
 =?us-ascii?Q?kp6nLP9YXFT51jlcj9g/Wg17vishzfRwZxRNjaLf9LIETQW+nEQCAxq9olbF?=
 =?us-ascii?Q?I0/4JaeejKnvCToR2ROcT1KbZFidyrggVycojGB3wANofBrxFNC3ofnw+/UV?=
 =?us-ascii?Q?1nKlX9n7pg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a0384137-c020-4526-ef86-08df6685b55c
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 15:00:57.2962
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pRcF44X+QHv3NXYBgxMoiiJqbhuIaiXGvJeDEVJ0+5uMHeSbShv4qvcE+WT+HxXD2K5tab2R6Rlen5JXIGMcQA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6152

On Tue, Dec 29, 2026 at 11:42:13PM +0800, mhonap@nvidia.com wrote:
> From: Manish Honap <mhonap@nvidia.com>
> 
> detach_memdev() unbinds the parent driver of a memdev with ->attach when
> the endpoint port of the memdev goes away. It runs from a workqueue and
> waits for the device lock of the parent, which the driver core holds
> during a bind or an unbind. The creator can remove the memdev in that
> time.
> 
> Commit 29317f8dc6ed ("cxl/mem: Introduce cxl_memdev_attach for
> CXL-dependent operation") lets a driver fall back to PCIe-only operation
> when CXL setup fails. vfio-pci will be such a driver. The work then
> unbinds it right after its bind. After an unbind, the work can unbind
> the next driver of the device.
> 
> Check under the device lock of the parent that the memdev is still
> registered, and unbind the parent driver only then.
> 
> A small window remains when the memdev is still registered: the parent
> can get another driver before device_release_driver() takes the lock
> again.
> 
> Fixes: 29317f8dc6ed ("cxl/mem: Introduce cxl_memdev_attach for CXL-dependent operation")
> Signed-off-by: Manish Honap <mhonap@nvidia.com>
> ---
>  drivers/cxl/core/memdev.c | 14 ++++++++++----
>  1 file changed, 10 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/cxl/core/memdev.c b/drivers/cxl/core/memdev.c
> index 787988e92965..2f77e6016b91 100644
> --- a/drivers/cxl/core/memdev.c
> +++ b/drivers/cxl/core/memdev.c
> @@ -757,6 +757,12 @@ static void cxl_memdev_unregister(void *_cxlmd)
>  	put_device(dev);
>  }
>  
> +static bool cxl_memdev_registered(struct cxl_memdev *cxlmd)
> +{
> +	guard(device)(cxlmd->dev.parent);
> +	return cxlmd->cxlds;
> +}
> +
>  static void detach_memdev(struct work_struct *work)
>  {
>  	struct cxl_memdev *cxlmd;
> @@ -766,12 +772,12 @@ static void detach_memdev(struct work_struct *work)
>  	/*
>  	 * When the creator of @cxlmd sets ->attach it indicates CXL operation
>  	 * is required. In that case, @cxlmd detach escalates to parent device
> -	 * detach.
> +	 * detach, unless the creator already removed @cxlmd.
>  	 */
> -	if (cxlmd->attach)
> -		device_release_driver(cxlmd->dev.parent);
> -	else
> +	if (!cxlmd->attach)
>  		device_release_driver(&cxlmd->dev);
> +	else if (cxl_memdev_registered(cxlmd))
> +		device_release_driver(cxlmd->dev.parent);
>  	put_device(&cxlmd->dev);
>  }
>  
> -- 
> 2.53.0
>

Hi Manish,

Your fixes has some implication, here an unregistered memdev means the
parent device no longer has CXL dependency, and it relies the parent device
lock to serialize against memdev unreigstration.

E.g. can future caller of devm_cxl_probe_mem() release CXL resources before
it stop using CXL memory ? plus devres_release_group() doesn't acquire
the parent device lock, how can we make sure it detach memdev with parent
device lock holding ?

Best regards,
Richard Cheng.
