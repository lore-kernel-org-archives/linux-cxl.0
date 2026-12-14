Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797251695;
	b=ZvTnG6T1vlAEeREMO30H6KOu2iLovvsX86Y1C/Qpvwe8PANGrVR8u4pZtcnEX+2wAd5v
	 IKY7UX9qfDqfYruSdgGRExtzJXd1FMIb62BMN9LfZ/k91oitSf4QIeoAAkPoHNojLsx67
	 B4ldRafrF/2sa5KHh5+6U31Vwfj/Qt2b5hRpMnUVZkRIHDoOELh/Gf+15yv4AwDTNDqZt
	 xHTSDrImN5q8BmTBnmrARvrFIfQEu7GFa+NEM8bLS8zeCCi4V+letkknBf06/xtB0ob1I
	 xIPPHGOOcUuIwRVmGU6vEiwMKDLyznBiR1zQeDP6Js9gd4FvR4kmv5aa5CqtvEWHtPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251695;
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
	bh=E7kkv2qFx/wOCXDfj9SlW+SJmjRaymE9ZFS9QNCi7Dw=;
	b=xtpA64Xszj4rc0Op+CD1dfxmX2VgPetqR6jXbjB3sU5R4qL8eEzg5tR10aZ5XFiZNFFi
	 LAF46y4v3uJuUX2UuEGfk/6fajNbc8WMoBjTSZYwB1sH3EHA6GEYElTxfj9T4vNlcqyGb
	 dxHvrNf/2IdPYAxNvVccfcIYL7e8p3D+BcLkRqj+J5YAwSaSA9Th504nlZ5OrVCDRlT6C
	 CMNtdirPSYez9jRHUYH400VltaIPWm1a2gvxIup/4H1flYXGdKuWx/bw4lspv54yBiT7Q
	 UjC+7FbaUlqHFO5ZWJEji3OhI3deoO/ppeZToxFVRs1PSaEER9l55d2jovCtQRWz6eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CGp+0Tfn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.10
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012010.outbound.protection.outlook.com [40.93.195.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E56C606A31D
	for <linux-cxl@vger.kernel.org>; Mon, 14 Dec 2026 12:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E56C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CGp+0Tfn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QuCTZi5gHKI1GnLf9TfqPObAs4vXmdQ9OqQSjtEevg2vFPpx0LfJVohyWGT4fOZaW+6WVtkSLlMFh85SyDOOR6ARdGZR/vSone3NevIHjml/c7O+SBUxlCxmqfoFsQHM0gf0mtTzrSxbFPxieq01cWDsbQzjgIuDovMWX4rTLM+rv6cwCJiaVOn1h1XnxRjD688DlgXTN2vQp5qAA77L5FFuTIVMl+6IwOSpOIkNTeZGV0ctNSiMEYQAbY5GQPYDRzLsRGzORZzTU+2VlaxkxC/+mUP2lAEZwPKc7vncELJIQFiC74kfL3I9GtfIVTmqVw7E/ZbOTlUeq62Ygb2TOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E7kkv2qFx/wOCXDfj9SlW+SJmjRaymE9ZFS9QNCi7Dw=;
 b=O2sSzyYSlMIUze4iqUCw1lS3Okzp8LXQTofefVP9Q5bxzGn4QSA050A233DmzlvIWM7WAjhRwuc+jIizG+QYizqvocnEfFuOlY//rhUNtk2Q0jhutOzZSCUwZLHXBPecLAoxfSoP0bNBion4+GniMqCoj+p+MSHB6PwrCDTIO4x7FtsnDJP+OngQQQXu6Z+PNhdOcMI6CEHwFMWayKmPqeCLhhvwAYrv/dlsunV4KgNuSnxn6KI08yVgzLFSB82sCQ+igo40+cSTBCH887YYBSXE/lWCLHwJisqqA/tPgbZ7JUXMyAidM2ACsro4B5bBUjSGg9uPaFq3tOIpoojw6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E7kkv2qFx/wOCXDfj9SlW+SJmjRaymE9ZFS9QNCi7Dw=;
 b=CGp+0TfnVJmizdMQjykEbTAyTcUVEe/+mGxQKbxZN5qqTuV2JGle/Rvxrrofxc5KK94dw+1PN/xRuaHcCyTXhoQIZhEtOkNs5sNPm05jH+mPHmODCac6SF+NMepBILg1arGmasl+Opahbz43Ub6mvKy9/r1pLRdhrDFLyHjJx+CLjFgkOxqTr47t+0XVk0AHxxxyucuBdUhQL4uwGEo/raXbjxai9kk/B4boDQBFOombYKTomJLYBtGczTrbpaqN0sbw9WhExP5iCl2Cfeq1HClPd2djc4R/jkETpPg/7wsIDOSKXDLO5HqOx64e0AyxM0IiQAeCBR4Za4FtugCVvA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by SN7PR12MB7953.namprd12.prod.outlook.com
 (2603:10b6:806:345::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Mon, 14 Dec
 2026 12:34:50 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 12:34:50 +0000
Date: Mon, 14 Dec 2026 20:34:44 +0800
From: Richard Cheng <icheng@nvidia.com>
To: Alison Schofield <alison.schofield@intel.com>
Cc: Davidlohr Bueso <dave@stgolabs.net>, 
	Jonathan Cameron <jic23@kernel.org>, Dave Jiang <dave.jiang@intel.com>, 
	Vishal Verma <vishal.l.verma@intel.com>, Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>, 
	Ben Cheatham <benjamin.cheatham@amd.com>, linux-cxl@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH] cxl/memdev: Reject firmware slot counts below the spec
 minimum
Message-ID: <ax_iJSUuFsCiKep_@MWDK4CY14F>
References: <20261210022135.742357-1-alison.schofield@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210022135.742357-1-alison.schofield@intel.com>
X-ClientProxiedBy: SI3PR01CA0008.apcprd01.prod.exchangelabs.com
 (2603:1096:4:296::7) To LV2PR12MB903269.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 58a32cbc-241b-425f-f9d3-08df59dea582
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|11063799006|261026140227099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261022075727099003|261022115727099003|18002099003|22082099003|56012099006|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ZqhEThQzOmtcvT7gnBASg4VeBMXNzzHTiHJ5kAC7qi+8ubiBLHc2P1E+Ml+bBcUwvQEfcS9hXUmgFpp94nr3ofcakGeF+xtkI0kQVJAr3K5F0fh5S6KQTdqEfngxnfvzx9Mtruw6sFgjn56irkYCA8kEe9PgQaWumJpnBkgFSuNlil0gakLyy0uJbiiwm6G0/GbPt5njxLSLgFTrX0YjUsOTchwE/ByZ3XNy1xpUgrdt84YvM0Ce2lc5RjMqw41w10jcYYgHqmAnKsM1Vv+iE/zcATtWocXnCulW+gWdfESKvZ9/Y6ZVa/AROYg6Nv9IVu89T85ZaoDStnQ49aEbFAKLMIvQqO03MVTq6Og9oUlJleaytQW+kg/RSD45b7ydzN+QJq6aJrrg4vnDnTXl3P8EsK2VxZLQBUsQ5264oTxORAewPtHg6k5I5PPat8vxULPCH0J4oyWulCi32D8clz612R7Qv21JP5pYNcoV15fwhLLhD7Z67l1/vDYkcDJKRlC5fHZ24XZQC+oVSIi72NMV7x/ALotBNzd5RuHzIvxeWkH5j8585SQma5KN5H85CWoVnWUHsXr5iYIr9OhPWk2G4pseDW5jkZpcJtx6N3pNPEYN+lWd7toS22mCODHDiXQZOoDerFSC9y24RSNXAVDKvG9SDG7jntE0+XbiXsI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(11063799006)(261026140227099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022075727099003)(261022115727099003)(18002099003)(22082099003)(56012099006)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?NDcDhJFjLaDCP6EV3D+CWbl3z2Nrffa4JA3Mznk6o5fRTxm5dGESO2b97LRe?=
 =?us-ascii?Q?xlmWvma66jcJi6Aop3tkO/XnQCXRMLiBHZbsI5gUZAKhCrrAmOzD348OWOX7?=
 =?us-ascii?Q?WAYPMWifMz5Bu4Xnq5buOUNpcZdhq3uAymmpcLtpYbKlR9AKz+XfpwRMsJUd?=
 =?us-ascii?Q?h8zkdBNW7gM6z4SIfvMbQSZ4haG1erF0uWuk2W80O1ZrsSB+q7ajdLnXBEgS?=
 =?us-ascii?Q?2Ecj7uMB9e4/HxI1c4yho+1eiEQ26oG2qRPf3B1kc0WcvamExKPyLkfhQ0te?=
 =?us-ascii?Q?Cc0zX33NYblxCLZ+RDpNgEoRo3foHiA3eeP6tqmUBy8qoJnwSf52jJmI1e3r?=
 =?us-ascii?Q?s4qb1Yxmb2lnSUw7ockEprhOFplAPqXvNxvoQqGvlBiuq5wI8sfntn2QuowB?=
 =?us-ascii?Q?Qzwy9YfCgmp7IYhBUko38PBmz9eKx7guAmIL9lAkOMEtPq2gSJZY7IjvP49g?=
 =?us-ascii?Q?eOp6tMHuhWweWMqNfSYk+qaJi5NoFNiIeR6jyBFKTmRMCkHk/xmptsc+KD8w?=
 =?us-ascii?Q?AMgPL+fHp1QTzc6UhmuY04TMv4VoIe0ZO7CBmM0sM6NNsAPRqXpZW2WWCG3X?=
 =?us-ascii?Q?M+jw8GAvKZ6E+uUc0rGsdoTHk3gFTyLjpGaHXd+XjNp+k+pAdWZgqDaFKU/G?=
 =?us-ascii?Q?VOsaHML3Z6WPs3727WgE5XFUbA1JRf0WUf6a0aKZ2kTGw4PiGlhmYYu0E40W?=
 =?us-ascii?Q?Bs1QKbAaHy33B3Vxt1o1mhsbJ9l9OQ2ifa6/hCARj4xY4I3dBaBMZlSgafQu?=
 =?us-ascii?Q?111a8Jq65NJxdO9qOSH/1/BOF/PItyEkAjBuKb4qHZybN5EYOIimz9eahEW7?=
 =?us-ascii?Q?ABBzHMktEdJbKfB7MihB7tQlYvSDWgGlK9f/bhgb/978WlxOFU6fxx3G3I4D?=
 =?us-ascii?Q?V1N2xwBnfaRhkRUen32MmwQKf77Xo/CEPck8kSwNGlR3tP6cfgRRFmNDkfxM?=
 =?us-ascii?Q?Iy1sUupUdPJEscbosn6Vb0BbNuq182pZR2bCqXSkwM5svHkgsU3est64g5jA?=
 =?us-ascii?Q?NpWmgn9UTUTmMjHsiiRxZ77QBSIMfB4UHzBvtBUBYSiEb+xUh1jQqcbjF5Ug?=
 =?us-ascii?Q?cLKzR/OjWDm63C0AO4qktgSCnpr+g7UdxDJ5TjLeYSklrehECn4fA81j29I9?=
 =?us-ascii?Q?YmU5M81SdzwjGGiw8hKZo3J/KjxAcVrXcYR1QYLpHYWo8B7W6ephKH9b1DQS?=
 =?us-ascii?Q?E09ovefkjNuhaEeY3sk5m5VUv4DhEzS8uHncpgTy9DLWMM9u/2MqNkn+hDt5?=
 =?us-ascii?Q?PQNvt4+ElbaBO6iMw1LYYYTmjZE+EOLy3mbvb12m+nH/Kui137gdcBKfIZJ7?=
 =?us-ascii?Q?k9fQpqruh9ra8tJJqf2sVG4ANmR7OIGQA1bG3K084sWWTQQxMy106ysAZxd4?=
 =?us-ascii?Q?Sqj6870cbTTzOiou1L+GklqvmtP0qYdMeeykGGW3U9JR6aYi+QkbM3+nYGrQ?=
 =?us-ascii?Q?gobjYIpemRyz63nyltRX57Z+gu7n3bDCgWI5UDROpPpZTws9SAH9UYNPd7An?=
 =?us-ascii?Q?PLxg+Vm0LET7Sen8qkIkCPVBoDapOupUJzTXSL5lj4c/E3hReKVo6PpY/3vn?=
 =?us-ascii?Q?hQHX3LeWj23mP1wI535lZRf9k4Fciao+6kLsWhVREnN+xm8NYbVuddfeVgYp?=
 =?us-ascii?Q?jymZx+S8dS7ovjBR8RYwYhf8HTig0izWNMt34V6XoVNQC4YrZGVd16sjA/GE?=
 =?us-ascii?Q?vW9qWPUnbTAFO7Lzn0dDdkqM4OtoGudSBWFZZ9koY6rvQAtyQuYevW6ig45O?=
 =?us-ascii?Q?uLjiuv9phg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 58a32cbc-241b-425f-f9d3-08df59dea582
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:34:50.5628
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: o95mIvuTlBe3F2lz2tIiGhoy58uNsZN9aFUc/O7/EZTbATZvZJeCB8DUiFx7O7+r4eWVMoY+HB86xIkRok5vIA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7953

On Wed, Dec 09, 2026 at 06:21:33PM +0800, Alison Schofield wrote:
> The CXL 4.0 specification (section 8.2.10.3) requires at least two firmware
> slots. A slot count of zero causes a divide-by-zero in cxl_fw_write(). A
> slot count of one causes the driver to send the entire image before the
> device rejects the transfer because the target slot is active.
> 
> Reject slot counts below two so that the upload fails during preparation,
> before sending any firmware data.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-12d8d0ce-1cfd-4890-a5da-6f902e768a83
> Signed-off-by: Alison Schofield <alison.schofield@intel.com>

Reviewed-by: Richard Cheng <icheng@nvidia.com>

Just a small nit below.

> ---
> 
> Previous related patch:
> https://lore.kernel.org/linux-cxl/20261208232600.710265-1-alison.schofield@intel.com/
> 
> Based on cxl/next as this is aiming for 7.6 merge.
> 
> 
>  drivers/cxl/core/memdev.c | 11 ++++++++++-
>  1 file changed, 10 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/cxl/core/memdev.c b/drivers/cxl/core/memdev.c
> index 787988e92965..2b4cb53dcd05 100644
> --- a/drivers/cxl/core/memdev.c
> +++ b/drivers/cxl/core/memdev.c
> @@ -901,7 +901,8 @@ static int cxl_memdev_release_file(struct inode *inode, struct file *file)
>   *
>   * Retrieve firmware info for the device specified.
>   *
> - * Return: 0 if no error: or the result of the mailbox command.
> + * Return: 0 on success, -ENXIO if the device reports fewer than two FW slots,
> + * or a negative error code from the mailbox command.
>   *
>   * See CXL-3.0 8.2.9.3.1 Get FW Info
>   */
> @@ -922,6 +923,14 @@ static int cxl_mem_get_fw_info(struct cxl_memdev_state *mds)
>  	if (rc < 0)
>  		return rc;
>  
> +	/* The spec requires an active slot plus one to stage an update */

Can we have the spec section here explicitly ?

Best regards,
Richard Cheng.

> +	if (info.num_slots < 2) {
> +		dev_err(&mds->cxlds.cxlmd->dev,
> +			"device reports %u FW slots, minimum is 2\n",
> +			info.num_slots);
> +		return -ENXIO;
> +	}
> +
>  	mds->fw.num_slots = info.num_slots;
>  	mds->fw.cur_slot = FIELD_GET(CXL_FW_INFO_SLOT_INFO_CUR_MASK,
>  				       info.slot_info);
> 
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> -- 
> 2.37.3
> 
