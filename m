Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796724032;
	b=To3aHPdrl123+VTZH2tnM986MO4tJz5Qm8+GXVvb25WUCUROLKFwfsQDm4hGJB5QBQoa
	 0IdSnvo7HccxfGFWPL+caQVqJ5lIEfsmaHGOZ7zMPX5belW00vazSArgZjGyvTVxh6Erp
	 1iobChbr8TyycH5Yj4/CjsNuCj0p74dXasFl2qwb08hnXhx/y12NIbA+PgrX+3FMazzKr
	 /C+DgcNlWYdGOIJPwrWZcS+YiCuELI1sSDuN0TRwJ9XQtlsVW+Ja5OqXmi6e0oEuEIW0i
	 Es2myJGGuPEX6TBaERSdyCE1g8NIEVICMuoqAhuvfZj633lx1//tjJZS1oMP2AFBzBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724032;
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
	bh=3atAcjFoFJRCQOrkwNKZCyDdNDmOWzn7k7jNs0DrvLw=;
	b=NdH/QHH546Hi9k05T+KWEll4x4NLp4hyBojRVpF8pQPESD0eH8Ku3/CyNlNjmj10b4+J
	 MKK3ibdd0sBYeLy0AF9ZsycZiID1C69VC0zvJrcK4QSsQ2rnVRhYu5H24mUgcTOeaEpoC
	 pDiTXHprUQ6W6GRN3o+vDZM/kHYCHVVLZGY5X7CpJcfR73nBMy7VwRDK76EzckYmlC1+k
	 FjbLq/GZckDUIpb2eup5Dsz7qdvh1pK4wPqJN7mXYVo/UhP9kDbDmgXojn05JPcIlorkP
	 4TRBg44BwyOuylqxbulnTln2kOssijKbogzcfmYZwKfJHJ2MXFajtT5y0d8tl8FT1fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ajvitJ6G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.7
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012007.outbound.protection.outlook.com [52.101.48.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF74606A31D
	for <linux-cxl@vger.kernel.org>; Tue,  8 Dec 2026 10:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDF74606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ajvitJ6G
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Kk+MIoOjyW3M7o/5f/CzIe0L4bxl4vr3pQKEX5SpIEDrGvk2XLKH+Y4g46SS0ZbFjHBnTGvV5X+5lD2xxqrByriIV3uWDhZXiWa6WfDxO8CzyKvMbfiZyrfkzsA7uPVjtEQ8e6+SU9m+EQ8aRcJCj4jvnJwugQfbQP2LjaQ0hx4BXm980aZioqPFpU9h/DENcTzR2KbnAHvWP9jU5o9E5PlqpKedbt6hd8Mf7l07PuyJRUl71oYqggHYTy88Ric6/mP0JXMJirMxok4NnnS1YV9QmZc46G8yNUb1uZuXk1PzCCvCB2kFldIh7LOJS7uaEAtdcrZuXglVs7yzNDaAvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3atAcjFoFJRCQOrkwNKZCyDdNDmOWzn7k7jNs0DrvLw=;
 b=Z1PK+woLeN9QiG3m2EyW8bs/Xk/GqKhkwE8/mvGJZdAQGkHjIVjCr6dkVTYbRy7rIme9W6WAnLWwrKcee89UHL86TFwGyKVshlSs6Bvr5VaLgB4tTVkPX9973t7JWCVgQiKNl9aTKx2x4xON7aVYbamZ4CdJxGhAIvXT8sTaWXQ4Zt3qoJMzHKiRyRYg9Ed+GdTUKOadJLvK543RO44jmXa5ujcdJtCvCG5slfu8FNWP9otrbDGGouP5GqCNVRxgOf/aOevbIKS8sY7jf/U5riedsapH+RLiVpJ8Bq07zVrPv0AUvHOm2E73fxhRzdtn+6dbfzul4jw9suQeNYSE9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3atAcjFoFJRCQOrkwNKZCyDdNDmOWzn7k7jNs0DrvLw=;
 b=ajvitJ6GYDS+t2jviyNr6MVJAxdUmvt+USUB2Q58qapF3mGXgtlP4a1SIA8JGYFrEk8cayYeDy556JwexkhMs6CwD9/OR2y1UMRjsIFuzENbUbWk9SltP+58o5j6dPDJTYr/T7XEIGWp2Z3xGKhkIXNbx5O2L9rFVybS7VOAgypI7vb2AF8T039ov5sLdQ2w1BwbDgrXD5hcRqwVAT7dtQgXCdOd18/1OxlbOJ0dfBoEqGqCAyAXTwJ0tYMoS7GDIlIrJ8FLvuQT5X/wnPumy4mx8K1YpM6yuSuS4S1bNkCHT0YWTVuWxveNZNejdr7Bk18Fer6XGuzrh1R89rLMRQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by CHAPR12MB999223.namprd12.prod.outlook.com
 (2603:10b6:610:301::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 10:00:28 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 10:00:28 +0000
Date: Tue, 8 Dec 2026 18:00:23 +0800
From: Richard Cheng <icheng@nvidia.com>
To: Davidlohr Bueso <dave@stgolabs.net>
Cc: dave.jiang@intel.com, jic23@kernel.org, alison.schofield@intel.com, 
	ming.li@zohomail.com, benjamin.cheatham@amd.com, unsung0317@gmail.com, 
	linux-cxl@vger.kernel.org
Subject: Re: [PATCH v2 08/10] cxl/mbox: Allow userspace background commands
Message-ID: <axfSu8qwNKrBfmpG@MWDK4CY14F>
References: <20261202154404.4016305-1-dave@stgolabs.net>
 <20261202154404.4016305-9-dave@stgolabs.net>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202154404.4016305-9-dave@stgolabs.net>
X-ClientProxiedBy: TP0P295CA0016.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:5::20) To LV2PR12MB903269.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV2PR12MB903269:EE_|CHAPR12MB999223:EE_
X-MS-Office365-Filtering-Correlation-Id: af6c553e-5254-4f0b-8d71-08df55121699
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|5023799004|4143699003|18002099003|22082099003|3023799007|10067099003|56012099006|261022105027099003|261026140227099003|261022075727099003|261028144727099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	namL5vYNcKxnghVpNWqm0MxuWphM44lpXxniXfWOTBXW6o58WmitNyFo2MdHxeYoNumxNOxztYQ28YCjpKs412fdmm38cNW1+LqNm0ro/U6a07hoQeRqiCVw+A98bRDaLV/udELsJJvDsfHeIGC8GQjhV0rvfygmxmCiWNtpTQ+MJ4NTRvcWCcAhdAzasxcF3LFAZ8c4/eFaTfXRGlRrm3x6OBqFykmjYiReQwn0inftLh6OtOrt2e9ba9mzCY1HGh5kOxbUbwjVbVqydmGrvix0q58gLtEw/TWoUDuaTVpsvnn2xqJUt1MBRJ+TibeCPueyDnKw9mWo/WH52F5iJVEfDwHPOX53wZK8H91Yq9Fr+FYTxmIAnqBtsJYyJigQnmZxlCt0vVlgEzsOfEvqEUdnxOJLGjDT0S+Jse8Ca/ZlPWctpMRQ/SujJfMP068inBcTHnWW29JkgRiAFQihcFaPuFppO0ApEssRpTgNbIyU7P4XEfZGgJDcI8z49kpAgYv+e3bjjHB3uwtW4u+qInOb4wfVLLH6w46I6yrQ/S27tgSNxh6HR1nms6syd95haDZAN9UWRQJn5zmSNKUaD+nnhPKkXSvJxgFXQgYkEEvJrxRUOawNu+B2rFP6BF2wvhhpTfbXOOxGMHNEO7pnlYe5S4Mz2y1KBHBOOHZG0KY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(5023799004)(4143699003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261022075727099003)(261028144727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Ng5I7GFzlwy0AJaVn2ol1IkfCeZgeEg0W+7Gi0bZiy6zJWN/p0ACxccb11X4?=
 =?us-ascii?Q?kBBK6MRgtU1ibYjOkhVN3sQP/0rVxlq8aGNrG01pI/e6Hj5anMRfCgANL/TB?=
 =?us-ascii?Q?RS7OQ8h2C1N2p+ERMyXzAM4u5Tzt/3ra9N+Wvd5LCAxLHt2/TrLXHY7XptQD?=
 =?us-ascii?Q?IMYiCwiPuuU28JM1NdW+JuKohrDF2UZiySSv4oZ3g+ZIe3xqy1iV83WUd6nU?=
 =?us-ascii?Q?CFj+5ijFkN/28zGwGTMv/rzqJTk3oJu7DyVDk3l+YEEt+Jnuk/0q8iuivmeG?=
 =?us-ascii?Q?JtsecWC6KhCvVHItUJcZvCQHEoeRKzbRBwtRKJftc9DMTGAG4tKM/PDASOJt?=
 =?us-ascii?Q?0ns2RmPAyzSEgLJZeHOPTC9zVnafgpk3vW5hrtld6LDKxeyBKEzdAfiS7jXW?=
 =?us-ascii?Q?pJj/ltc13lyADnsC1M7tc8l3Igv8ig8sZRP28Yuj0tbmUuTtiW1D8QNUc5xl?=
 =?us-ascii?Q?5p8q770G1dXfBY3moqUC7Cd8KFAsyRWGPAMzPHcGuwJniHrdas2iICVreE+R?=
 =?us-ascii?Q?/kH9BHXnKAJPlRg23b3GfsXcV4zsiTmfz+yHFzWVWelsXjAgdmj3znacV+kc?=
 =?us-ascii?Q?MEaYIto5ziV/ApSUKUZF7xt2uMYlvup8l5h3Mxb5qGNPf4Xqzvw9e3m1DkuL?=
 =?us-ascii?Q?Wgwg3WDd4Pts5QpWVVaqc3o/oqc5QnB/v5/wIglBs9RBbjeu43rctUzNo4vY?=
 =?us-ascii?Q?aq1ncIFoG7bthfVvkrRPg4rtjCSIRdAwfdUkjYZ23+vJYkc6UsLXJgMy6D69?=
 =?us-ascii?Q?eReTNKOdGtKzDfTKAcryDMzjyNOL0F8hLdvZHWeo7YraTWlZTRcufy8il4nL?=
 =?us-ascii?Q?GP8CBbYKO6Ea0Qvwe04/teyTNo+CA6XHo4/f10W43E/Nrt0EAk0rCwpCWzRt?=
 =?us-ascii?Q?J/z7AL86MihlhbJhx+nxvodSxs99rS4Tggjvi93Z0JandiR6/+L5+hTlcDj0?=
 =?us-ascii?Q?8uXpZ/7QzVYz3Nl1WzJd6LDkf3hfNKeMPHEHbr4OsZYW335pPhIMNNls/Oyb?=
 =?us-ascii?Q?HvqQrrRHohAqezR7K1dyc7pqcyi5uEaqcLzEfLEqmvImx/L4NW5fHyIERezs?=
 =?us-ascii?Q?U22e3tX5LEcy7MtyCmLcUDAeLL4HeQ8dvW06ecroMsoAohOJcff9YV+6VKuj?=
 =?us-ascii?Q?0OVIEcfwGS/gkv4FBvu9aUrMk7Y6EIxliHK4DrQRrtgfSdX4PfsxTl1vLNsj?=
 =?us-ascii?Q?wXYhclWey61P3AZ7ljSbjGvWtmwAnojReDEsaXgQ/YnNiqhvHZf1SUAwel5k?=
 =?us-ascii?Q?itfvdN5EZRcKx5UCyVHEKo7TFZno9h2rlQK68naNP6wChX2vdIG/J3dC53So?=
 =?us-ascii?Q?yywlYBvIKEP9Fclh1y7h3H9dno/bNJNWmG47crsS2Rgl+BI7MSynedkZcT8t?=
 =?us-ascii?Q?EMgTtoNwK9JWTmWvS7XnMPpQML7AUcckynv7d+St94WToncpxx3P+Kc+ZALB?=
 =?us-ascii?Q?fKjT/joDU6tYPuPCkjw6VBArnfE+4rewX9W0QkuUmZd3vLod7uCccNfaoirH?=
 =?us-ascii?Q?X18xHAddKIiwsTbzZ0ww4JMEaPY8ndeHPORl/wloyn4pvIxkjmAFhgPYcPx1?=
 =?us-ascii?Q?G5yKIt0BE9lj0XyPuVYC67I2lFtIRz8FDmj0+JtHbsgavlqhMGaW16yPjJiz?=
 =?us-ascii?Q?GcG1fR8ZU2QYwYqLtTNFLFER2JJuwCafj/QdhjST8lqBv6MuUuS1hvDX79np?=
 =?us-ascii?Q?m4263DUfKFLxo7SlRv5gFFRHhNkB7ZOb8QcDUQysEldi1HyFlayosxb8dseU?=
 =?us-ascii?Q?AN80O4kaBg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: af6c553e-5254-4f0b-8d71-08df55121699
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:00:28.8886
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Zbiyp8sdxN35uSGTZPD45SAx21Bz7dUVnoKAuN0Y1PIWNi4CADGLB6pWVXEJ06s1JahLBijJNNK4oMY9yGtVHg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHAPR12MB999223

On Wed, Dec 02, 2026 at 07:44:02AM +0800, Davidlohr Bueso wrote:
> CXL 3.1 introduced the ability to request that the current on-going
> background command be aborted. As such userspace may be allowed to
> monopolize the background operation capability if there are no
> other bg commands that want to run.
>

Hi Davidlohr,

Can we have the spec version and section so we won't loose the context
when spec is updated ?
 
> The policy here are as follows:
> 
> 1. Give bg-capable commands from the kernel higher priority than those
> from userspace (albeit currently no command). Therefore a userspace
> on-going command can be canceled so a kernel one may run instead.
> 
> 2. Userspace bg commands may cancel each other on demand. It is not
> up to the kernel to put any policies in place here.
> 
> 3. A kernel background command is never aborted. This includes one
> that timed out while being polled for synchronously and is still
> running: it is no longer tracked, and incoming bg-capable commands
> get -EBUSY until hardware is done with it.
> 
> The context of doing the cancellation request is the same as the new
> incoming command, and will always hold the mbox_mutex, guaranteeing
> that any successful cancel does not race with a third thread coming
> in and stealing the effort.
> 
> Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>
> ---
>  drivers/cxl/core/mbox.c |   9 ++-
>  drivers/cxl/cxlmem.h    |   4 ++
>  drivers/cxl/pci.c       | 126 +++++++++++++++++++++++++++++++++-------
>  include/cxl/mailbox.h   |   2 +
>  4 files changed, 117 insertions(+), 24 deletions(-)
> 
> diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
> index 32af282d0fb6..017e1b9319a3 100644
> --- a/drivers/cxl/core/mbox.c
> +++ b/drivers/cxl/core/mbox.c
> @@ -421,6 +421,7 @@ static int cxl_mbox_cmd_ctor(struct cxl_mbox_cmd *mbox_cmd,
>  	*mbox_cmd = (struct cxl_mbox_cmd) {
>  		.opcode = opcode,
>  		.size_in = in_size,
> +		.user = true,
>  	};
>  
>  	if (in_size) {
> @@ -824,8 +825,12 @@ static void cxl_walk_cel(struct cxl_memdev_state *mds, size_t size, u8 *cel)
>  		int enabled = 0;
>  
>  		if (cmd) {
> -			set_bit(cmd->info.id, cxl_mbox->enabled_cmds);
> -			enabled++;
> +			/* only enable uapi bgcmds that may be canceled */
> +			if (!(effect & CXL_CEL_BACKGROUND_OPERATION) ||
> +			    (effect & CXL_CEL_REQ_ABORT_BACKGROUND_SUPPORTED)) {
> +				set_bit(cmd->info.id, cxl_mbox->enabled_cmds);
> +				enabled++;
> +			}
>  		}
>  

We should cover RAW command as well ?
E.g. if CEL gives a Populate Log as bg-capable without abort support,
submitting it by command ID returns -ENOTTY.
On a RAW-enabled system, cxl_to_mem_cmd_raw() just accepts the same opcode
without consulting enabled_cmds

If we do not do so, when a FW transfer arrives, its abort request can be
rejected and userspace tool can keep using the slot.

Best regards,
Richard Cheng.

>  		enabled += check_features_opcodes(opcode, &ro_cmds,
> diff --git a/drivers/cxl/cxlmem.h b/drivers/cxl/cxlmem.h
> index 1638798bceac..70037e526e01 100644
> --- a/drivers/cxl/cxlmem.h
> +++ b/drivers/cxl/cxlmem.h
> @@ -427,12 +427,14 @@ struct cxl_security_state {
>   * @poll_dwork: polling background work item
>   * @poll_tmo_secs: polling timeout
>   * @opcode: async running background command
> + * @user: whether or not operation was initialized by userspace (uapi)
>   */
>  struct cxl_background_state {
>  	DECLARE_BITMAP(enabled_cmds, CXL_BG_ENABLED_MAX);
>  	struct delayed_work poll_dwork;
>  	int poll_tmo_secs;
>  	int opcode;
> +	bool user;
>  };
>  
>  #define CXL_MAX_DC_PARTITIONS 8
> @@ -508,6 +510,7 @@ to_cxl_memdev_state(struct cxl_dev_state *cxlds)
>  enum cxl_opcode {
>  	CXL_MBOX_OP_INVALID		= 0x0000,
>  	CXL_MBOX_OP_RAW			= CXL_MBOX_OP_INVALID,
> +	CXL_MBOX_OP_REQUEST_ABORT_BG_OP = 0x0005,
>  	CXL_MBOX_OP_GET_EVENT_RECORD	= 0x0100,
>  	CXL_MBOX_OP_CLEAR_EVENT_RECORD	= 0x0101,
>  	CXL_MBOX_OP_GET_EVT_INT_POLICY	= 0x0102,
> @@ -579,6 +582,7 @@ struct cxl_mbox_get_supported_logs {
>   * CXL 4.0 Section 8.2.10.5.2.1; Table 8-254
>   */
>  #define CXL_CEL_BACKGROUND_OPERATION BIT(6)
> +#define CXL_CEL_REQ_ABORT_BACKGROUND_SUPPORTED BIT(8)
>  
>  struct cxl_cel_entry {
>  	__le16 opcode;
> diff --git a/drivers/cxl/pci.c b/drivers/cxl/pci.c
> index ef4853296e86..1cacc9e90a31 100644
> --- a/drivers/cxl/pci.c
> +++ b/drivers/cxl/pci.c
> @@ -134,7 +134,7 @@ static irqreturn_t cxl_pci_mbox_irq(int irq, void *id)
>  
>  	reg = readq(cxlds->regs.mbox + CXLDEV_MBOX_BG_CMD_STATUS_OFFSET);
>  	opcode = FIELD_GET(CXLDEV_MBOX_BG_CMD_COMMAND_OPCODE_MASK, reg);
> -	if (opcode == CXL_MBOX_OP_SANITIZE) {
> +	if (opcode == CXL_MBOX_OP_SANITIZE || mds->bg.user) {
>  		mutex_lock(&cxl_mbox->mbox_mutex);
>  		if (mds->bg.opcode)
>  			mod_delayed_work(system_percpu_wq,
> @@ -149,7 +149,28 @@ static irqreturn_t cxl_pci_mbox_irq(int irq, void *id)
>  }
>  
>  /*
> - * Sanitization operation polling mode.
> + * Hardware is done with the async background operation, one way or
> + * another: let go of it.
> + */
> +static void cxl_mbox_bg_end(struct cxl_memdev_state *mds)
> +{
> +	struct cxl_dev_state *cxlds = &mds->cxlds;
> +
> +	lockdep_assert_held(&cxlds->cxl_mbox.mbox_mutex);
> +
> +	mds->bg.poll_tmo_secs = 0;
> +	if (mds->bg.opcode == CXL_MBOX_OP_SANITIZE &&
> +	    mds->security.sanitize_node)
> +		sysfs_notify_dirent(mds->security.sanitize_node);
> +
> +	dev_dbg(cxlds->dev, "Mailbox background operation (0x%04x) ended\n",
> +		mds->bg.opcode);
> +	mds->bg.opcode = 0;
> +	mds->bg.user = false;
> +}
> +
> +/*
> + * Async background operation polling mode.
>   */
>  static void cxl_mbox_bgpoll_work(struct work_struct *work)
>  {
> @@ -159,16 +180,10 @@ static void cxl_mbox_bgpoll_work(struct work_struct *work)
>  	struct cxl_mailbox *cxl_mbox = &cxlds->cxl_mbox;
>  
>  	mutex_lock(&cxl_mbox->mbox_mutex);
> -	if (cxl_mbox_background_done(cxlds)) {
> -		mds->bg.poll_tmo_secs = 0;
> -		if (mds->bg.opcode == CXL_MBOX_OP_SANITIZE &&
> -		    mds->security.sanitize_node)
> -			sysfs_notify_dirent(mds->security.sanitize_node);
> -
> -		dev_dbg(cxlds->dev,
> -			"Mailbox background operation (0x%04x) ended\n",
> -			mds->bg.opcode);
> -		mds->bg.opcode = 0;
> +	if (!mds->bg.opcode) {
> +		/* cxl_try_to_cancel_background() got here first */
> +	} else if (cxl_mbox_background_done(cxlds)) {
> +		cxl_mbox_bg_end(mds);
>  	} else {
>  		int timeout = min(15 * 60, mds->bg.poll_tmo_secs + 10);
>  
> @@ -261,13 +276,26 @@ static int __cxl_pci_mbox_send_cmd(struct cxl_mailbox *cxl_mbox,
>  	}
>  
>  	/*
> -	 * With sanitize polling, hardware might be done and the poller still
> -	 * not be in sync. Ensure no new command comes in until so. Keep the
> -	 * hardware semantics and only allow device health status.
> +	 * With async bg polling, hardware might be done and the poller still
> +	 * not be in sync. At the very least, prevent any incoming bg-capable
> +	 * commands during this window.
>  	 */
> -	if (mds->bg.opcode == CXL_MBOX_OP_SANITIZE) {
> +	switch (mds->bg.opcode) {
> +	case 0:
> +		/* no async background operation to stay in sync with */
> +		break;
> +	case CXL_MBOX_OP_SANITIZE:
> +		/*
> +		 * Ensure no new command comes in until so. Keep the
> +		 * hardware semantics and only allow device health status.
> +		 */
>  		if (mbox_cmd->opcode != CXL_MBOX_OP_GET_HEALTH_INFO)
>  			return -EBUSY;
> +		break;
> +	default:
> +		if (cxl_is_background_cmd(mds, mbox_cmd->opcode))
> +			return -EBUSY;
> +		break;
>  	}
>  
>  	cmd_reg = FIELD_PREP(CXLDEV_MBOX_CMD_COMMAND_OPCODE_MASK,
> @@ -309,11 +337,11 @@ static int __cxl_pci_mbox_send_cmd(struct cxl_mailbox *cxl_mbox,
>  			mbox_cmd->opcode);
>  
>  		/*
> -		 * Sanitization is a special case which monopolizes the device
> -		 * and cannot be timesliced. Handle asynchronously instead,
> -		 * and allow userspace to poll(2) for completion.
> +		 * Special cases which monopolize the device and cannot be
> +		 * timesliced. Handle asynchronously instead.
>  		 */
> -		if (mbox_cmd->opcode == CXL_MBOX_OP_SANITIZE) {
> +		if (mbox_cmd->opcode == CXL_MBOX_OP_SANITIZE ||
> +		    mbox_cmd->user) {
>  			int timeout;
>  
>  			if (mds->bg.opcode)
> @@ -323,6 +351,7 @@ static int __cxl_pci_mbox_send_cmd(struct cxl_mailbox *cxl_mbox,
>  			timeout = 1;
>  			mds->bg.poll_tmo_secs = timeout;
>  			mds->bg.opcode = mbox_cmd->opcode;
> +			mds->bg.user = mbox_cmd->user;
>  			schedule_delayed_work(&mds->bg.poll_dwork,
>  					      timeout * HZ);
>  		} else {
> @@ -361,6 +390,58 @@ static int __cxl_pci_mbox_send_cmd(struct cxl_mailbox *cxl_mbox,
>  	return 0;
>  }
>  
> +/*
> + * Attempt to cancel an on-going background command. Return true guarantees
> + * that no such operations are running and any leftover context is gone.
> + */
> +static bool cxl_try_to_cancel_background(struct cxl_mailbox *cxl_mbox)
> +{
> +	int rc;
> +	struct cxl_dev_state *cxlds = mbox_to_cxlds(cxl_mbox);
> +	struct cxl_memdev_state *mds = to_cxl_memdev_state(cxlds);
> +	struct device *dev = cxlds->dev;
> +	struct cxl_mbox_cmd cmd = {
> +		.opcode = CXL_MBOX_OP_REQUEST_ABORT_BG_OP,
> +	};
> +
> +	lockdep_assert_held(&cxl_mbox->mbox_mutex);
> +
> +	/* everything is finished, new bgcmd may proceed */
> +	if (cxl_mbox_background_done(cxlds))
> +		goto done;
> +	if (!mds->bg.user) {
> +		/*
> +		 * Policy is around userpace being abortable:
> +		 *   incoming user bgcmd -> abort on-going user bgcmd
> +		 *   incoming kernel bgcmd -> abort on-going user bgcmd
> +		 */
> +		return false;
> +	}
> +
> +	rc = __cxl_pci_mbox_send_cmd(cxl_mbox, &cmd);
> +	if (rc) {
> +		dev_dbg(dev, "Failed to send abort request : %d\n", rc);
> +		return false;
> +	}
> +
> +	if (!cxl_mbox_background_done(cxlds))
> +		return false;
> +
> +	dev_dbg(cxlds->dev, "Mailbox background operation aborted\n");
> +done:
> +	if (mds->bg.opcode) {
> +		/*
> +		 * Cleanup on behalf of the poller. It may well be blocked
> +		 * on the mbox_mutex right now and so cannot be waited for,
> +		 * it copes with finding nothing left to do.
> +		 */
> +		cancel_delayed_work(&mds->bg.poll_dwork);
> +		cxl_mbox_bg_end(mds);
> +	}
> +
> +	return true;
> +}
> +
>  static int cxl_pci_mbox_send(struct cxl_mailbox *cxl_mbox,
>  			     struct cxl_mbox_cmd *cmd)
>  {
> @@ -376,7 +457,8 @@ static int cxl_pci_mbox_send(struct cxl_mailbox *cxl_mbox,
>  		 * between while polling.
>  		 */
>  		if (cxl_is_background_cmd(mds, cmd->opcode) &&
> -		    atomic_read_acquire(&cxl_mbox->poll_bgop))
> +		    (atomic_read_acquire(&cxl_mbox->poll_bgop) ||
> +		     !cxl_try_to_cancel_background(cxl_mbox)))
>  			return -EBUSY;
>  
>  		rc = __cxl_pci_mbox_send_cmd(cxl_mbox, cmd);
> @@ -390,7 +472,7 @@ static int cxl_pci_mbox_send(struct cxl_mailbox *cxl_mbox,
>  	 * operations are timesliced in accordance with the nature of the
>  	 * command.
>  	 */
> -	if (cmd->opcode != CXL_MBOX_OP_SANITIZE) {
> +	if (cmd->opcode != CXL_MBOX_OP_SANITIZE && !cmd->user) {
>  		int i, timeout;
>  		u64 bg_status_reg;
>  
> diff --git a/include/cxl/mailbox.h b/include/cxl/mailbox.h
> index 691c2ae21ef5..6bc2465a6b76 100644
> --- a/include/cxl/mailbox.h
> +++ b/include/cxl/mailbox.h
> @@ -19,6 +19,7 @@
>   *            variable sized output commands, it tells the exact number of bytes
>   *            written.
>   * @min_out: (input) internal command output payload size validation
> + * @user: (input) Whether or not command was submitted from userspace (uapi).
>   * @poll_count: (input) Number of timeouts to attempt.
>   * @poll_interval_ms: (input) Time between mailbox background command polling
>   *                    interval timeouts.
> @@ -37,6 +38,7 @@ struct cxl_mbox_cmd {
>  	size_t size_in;
>  	size_t size_out;
>  	size_t min_out;
> +	bool user;
>  	int poll_count;
>  	int poll_interval_ms;
>  	u16 return_code;
> -- 
> 2.39.5
> 
