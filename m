Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796717295;
	b=ePJp0BNFJPdmcZ9HegV8RKfrRR7aWyXCWFXnIbpPMCJkxkAvZy2wTx1eXEGmpOaUXqM7
	 7vyR9jiVrAG/2xtKfcbT6eq4Ze9014ZjuTXhi3UoL72ZDK5fUtusxI9SHqwEcU85/W5mP
	 rwlNpr3t97z5coOGA05v5o0ZGuALXwBZkq6IPEidJeI5rD/u2a1Yvy3r9F6hYoauX1sPV
	 CHXC0nAAjaYfwRen3L0Zl1kn3gN31CquceIzwoqly4jgGGo9kvmUzljn1vy08tJSOYyZj
	 9NhRQNj3LMuUZw8PTY2pCgC1cCJSBax7KRIDHL2N99MZyWMijqmE/2UwKQTNMZfhaDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717295;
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
	bh=BXu8vurPkH0MXQQE6bJGNgxZcdrDkwknazEXj3tKTYI=;
	b=xeiQoQsa94nSc7kPx+ni609Jh7gPUGF1pBwu8xr59SwUTbJW2p1MxkSgv0M6/7D1a0H1
	 Gtqovk+Uks/T9vl9zQsz/rT/xnDxcfY9YAx6xHoNLTEYQ0TEIPvljbhcgKKbNyAvgsWBC
	 01NnWmsuA8m4e85v3SyiRiRjaxghiwBy0BtDEEzbJ7kexPCquONoosG7xelJbDug8gey3
	 xwjEDgDNsUex5IowtV8RWXnl/BjFd95qVZFop7xyeeyJFFZoao9jzPWVk1yFeJ+hzIIFP
	 bEvtj6Bjk1C/Mge3bRn354gxZRX8AhlflP5po3t5x0jBs03q6jGaj0Bt9J33fvHiAOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="Z+uu/e5X";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.20
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010020.outbound.protection.outlook.com [52.101.193.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E3E606A31D
	for <linux-cxl@vger.kernel.org>; Tue,  8 Dec 2026 08:08:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41E3E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Z+uu/e5X
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OlEEfCyV63rrvrmdvz6D+/hOIjVLR/5kWSA026xm9aFP5KlTwXshYYgUBu6DkHg+u/o2YJItsfuZquX2CQxjj1dViq9XTdCA45Y5KxBTmKpTyRRcTNKHUOHndknO22NcwMAsU7h+MNdPubLjj3cwY5C1dPyacxfAUrSFsDWEDupTU3tOvSpguB9sw0Wrqqz2Lsjs6l/pseujsyWwLkqq40CnbXgScILZV2HgqbC1g9htL0XJLbWaCh7lpHEOIZZT08wiCoxR7RYjCbTB+nXFsPACyLM6usK7MYx0vYyo3PgqYPGbqqScamyzddDHd1++RitC4CnOSkpAZ/wVHcYfgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BXu8vurPkH0MXQQE6bJGNgxZcdrDkwknazEXj3tKTYI=;
 b=DqUHxcnrtTQf+WqRyL0x5HtJgt+RAfdE25+yEFfUGT/ac1+naxVKkkKdR/xMoNWCxE2f2w39S627cELaV6Fx7C5dImhonKvGYiHCaCjloOC4xJQ2ZqXLlLhRQq41DmuPnSY5zN7GMrNSJc3Kpp6XcGnlCeSDLnyXOlsWLjsbyjgiqO7DCgJfDrNDwMQDCc2BV6qFBIXh0/WBao9sfm5oFzTCB7B7HXXxjP+nsvDGfhUvgLPBxi6Dp4NMheIfUrLy4DCdKPexI/K1lR4JA0D3+Jz5sXoKJLj0lSlegnVy23IM5FTf0m90Mk7BrH0S0S3NhttL6gF/NnP4hpjqL5p2qQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BXu8vurPkH0MXQQE6bJGNgxZcdrDkwknazEXj3tKTYI=;
 b=Z+uu/e5X4bmmqduGrfBj8VqM4gFywX1QxPP+PiCNVeLA5AGgg/XN3D2D8BDJWXM+by/mH/OAGzIxx2/DgmUVdJBXe8iDBXyBJETJAyzH9TXKfc3JapA/FN+wJHDfUaa2hWnNo1+M7cjuosv0bs6hOZOWxY0KcgogHp5nMp3Ptuv07VlLA47e4jG4BfC7jZ61phPDmjGGt9EemBtGjFjkFCoHZlnuvJlOVbjdNeccDSCN7Y/pIBBp9HdDuDViNRgKpVyIS1gUnqm5WBkFeWQ9h2kKl4IrMz0uevfM63yDA6EGdWo75N0g0gE+tSeGauHuau/A1OoY7kjmNLdsbmwFWw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by CH0PR12MB8461.namprd12.prod.outlook.com
 (2603:10b6:610:183::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 08:08:08 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 08:08:08 +0000
Date: Tue, 8 Dec 2026 16:08:03 +0800
From: Richard Cheng <icheng@nvidia.com>
To: Alison Schofield <alison.schofield@intel.com>
Cc: Davidlohr Bueso <dave@stgolabs.net>, 
	Jonathan Cameron <jic23@kernel.org>, Dave Jiang <dave.jiang@intel.com>, 
	Vishal Verma <vishal.l.verma@intel.com>, Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>, 
	Ben Cheatham <benjamin.cheatham@amd.com>, linux-cxl@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH] cxl/hdm: Reject decoder mode changes while DPA is
 allocated
Message-ID: <axe6rp00rw-xSDeG@MWDK4CY14F>
References: <20261207221547.669415-1-alison.schofield@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207221547.669415-1-alison.schofield@intel.com>
X-ClientProxiedBy: TP0P295CA0040.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:4::13) To LV2PR12MB903269.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV2PR12MB903269:EE_|CH0PR12MB8461:EE_
X-MS-Office365-Filtering-Correlation-Id: a298239c-af40-4e5d-7331-08df55026518
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|10067099003|56012099006|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261026140227099003|261028144727099003|261026121527099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	WJ2NlncF2UtWm++PWQtwknnyJj6Jp+UqOgLZA+8RxZs32szxYZLv3+Dcq52Wj9I0FYzuuF9KK1/rFKW+wzD85p83VoT49TFtcPaFIg1oaeiCiHwYF4cO+lJJfugdZ8k/1mQ3VAawoSnXwp+YPdZ3sD+oJRage82N7ANcJ4QE7DYl42f1zqnietcmzvDnHpj1b4MOVma4vrH8AONg+qn0SyfVpx4pm6EYSyrJISj8haSl71NQNrAKIxZW+SHE4FE4KnGfbnvgW97ZjKOA8N8ya2SGpU5zfcO/ABHZpCexl5UhNzg+sqUDhKK47Y3za3nNEh0C6P/0xImebSDJU+NLyMeUNgsF4iOk06+esD72jNGrx9n+cVTWGZULxtPEpG67YHybkhZy/p7F1u8DhnOH1VkvtZEQ6jhyfK8UwDrBfsvCZtXC94uGWq5JWzWEmEM1qsVt/Ltp4Mvh5HXQHwYbfPUWp74Nttg7YjAxJKp4WF3tfeydr9YNP29304LWmRqosSgxjUpSdpHkzoCuh21hTiSJtH0BMbiuZKV/DCXYJbVcqcZKt4LgKMzCY1N9BdmIkFbEdLKi7z6wHo40d+GUTikZjmyLeeOA4f08vZ0kIsBPg6LQziCiCm7G7RbilFmYMSLNOQvPHW3Hu/YdsXPmALqPYe2lKOAv8oHaS0vwoCk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(10067099003)(56012099006)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026140227099003)(261028144727099003)(261026121527099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?HRrlF93zng8icLnROoqiOOqy7gsfRwRhDiCsqcJ94iSKitj9m0ogV+rfC99N?=
 =?us-ascii?Q?QcJDv3c7+NUYt3oU79YoRmXh8oMPQ16Vvq5oBcMuRkq7/sLOJlYF2LRGC9fd?=
 =?us-ascii?Q?PXdl/KEWcQlGMkOpd0hoAcqINM73C7ikxLnXYqJjfb3Uj1CTVojkotONu5xf?=
 =?us-ascii?Q?p5Xs6cya+Vime3DbYC0jhzYCliD+j7PN5FZA+BoUbMPmObMWQi3mhBmR1gHD?=
 =?us-ascii?Q?u7vWLjSqd0qlatJggqwD6vPZv8PdrVJZsXUTRlMVrpp3aSPnNaJ27TCFYDwT?=
 =?us-ascii?Q?yNjs+HFc8oYylRyoZeReN952aSXGc8baimlQfuEUYQSoA8r6WW4aOEN8HWvJ?=
 =?us-ascii?Q?CkXrm4vk4NU+CLTj7Z2H4xOSnGFpCKER/G9HrREb44IyehG0dNj5JQl2aIVW?=
 =?us-ascii?Q?tbFYTeVwsb1dfXD+4wyTpZ9n4hg1opC+pPN14cRosfF0S8kLoHx2uxD8Jj1v?=
 =?us-ascii?Q?BDwKtQPx4xfryT897uEBcJ1P1iZ6Hi90byIUpquCLYLJ0fOHYiWL/YIwpwUG?=
 =?us-ascii?Q?lG/i1Re0jx4Z9/zIDMaSQiMBS2XS9Q3x7ils1Rboxtx575jSCkxkNerquTjB?=
 =?us-ascii?Q?Oq7DbN+qtGd4u8SNzoPsCg5csLcblghBVHYAWKS4DkvkBZEEhBIe5ezE5e2M?=
 =?us-ascii?Q?DYIIoKkEJ+SSRnhLJA9yaC29N9IioDpVRpUioVdOvk7WCqAMZTX2GCdV3+OC?=
 =?us-ascii?Q?Hgzd0cfbmEOgYC3YeuAsSllCaTxVFB8584CI3bVEAXw9dksm5fYl2SXVUdFf?=
 =?us-ascii?Q?Km1WSnrtyoZxWlPTQazWJXr5E+nbtpvhh3gAu7aI/O9i2LllXOnnPy1myyI3?=
 =?us-ascii?Q?itR+wt0IXzUzPtFHOeYTUIwndrMUuoQ3KKuB9FvyV8sFY0P1amQXcQAyncqp?=
 =?us-ascii?Q?eGoiD80SIBZhaW7Y9jV6BhjjM1aKXRMUJbcA6Xc5u84NVl9zPGkNdzAleoMt?=
 =?us-ascii?Q?9Ul0KRcpBoxiF1zo4tQLlJYFPFXRdt/FPMWiQRWpH7N/sc11Fr7I949EnIo3?=
 =?us-ascii?Q?JpNzxa7u+88213tBcd9VVLaOgD9I1ardohJK9L8abCx/Z5r/ZEeJOTK6T11R?=
 =?us-ascii?Q?2snfdas3C6fSXxN0rI/ehDbpby1HjkRkyevly1umhD2ZPe0939TS1T09lqzm?=
 =?us-ascii?Q?5dyj/yjK66VjUw27FYs6DfSacQdYPM/nbVWZ13EHK58S70fU+HZCxh2f0UMA?=
 =?us-ascii?Q?QQHxb6ynisvNlTpUaRB4NsF1uekD7fXFdpm3gfuBpMXl3VUfedQCosYC7hZZ?=
 =?us-ascii?Q?1mBXhOQFI/Wdrgl+D2Jz3kRjlMAk3RP5M3nLAfA8H31PR9Mlm6gtCIOdCTk+?=
 =?us-ascii?Q?fvgmMmVXKBuHgq9OIuIo2iz3o3WCmmN/5jnKhj+un8ek2VMl37HsEomoVV0s?=
 =?us-ascii?Q?5Lczh4vZQp2LWhzeKRRJ4S0WIBKtZUwF3lIXm/muJUmIdiCRotWuSXky8EbA?=
 =?us-ascii?Q?jdSBliaUL1F7IhZ9o+wefcF5xW3aaNC/3rozfWOPy4vUw5+9Td59acvw4oFH?=
 =?us-ascii?Q?YHYv9P1cOb9TKFUGqveeGPVEGcy9XHZi69O9rhAskjRjoA3t/0e9NqJSsxcb?=
 =?us-ascii?Q?94Fipt7ZfTf/vH1AxMjCJpfCJCKMGAMkOYE7MR1/LEVg4YYdEK/RAG/MpGwC?=
 =?us-ascii?Q?gSVSWdCa05AvsksoWzRpzs6S5Y0Y1nCv6+i6oAFa2z5K80Xzs10ofUV6/BTR?=
 =?us-ascii?Q?BHlbalcZwuSY7WqwRjt9TGSReWu+wzfKqFoUxWjylgO7QihjFVcoUwP3vYwl?=
 =?us-ascii?Q?gShyMTePNQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a298239c-af40-4e5d-7331-08df55026518
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 08:08:08.6826
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HoHjipczuvlliD6kth44HO1AVkRgPo57i+UwyiqJKjv59FQrRbe2V2bParbT1L+q8QsxGC46TZ4A+Ztm3pfW8Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR12MB8461

On Mon, Dec 07, 2026 at 02:15:45PM +0800, Alison Schofield wrote:
> Changing the mode of an uncommitted endpoint decoder leaves any DPA
> reservation in the original partition. This can leave a pmem region backed
> by volatile capacity, so data written to it can be lost on power loss.
> 
> Return -EBUSY when a mode write would change the partition while DPA is
> reserved. To change modes, first release the reservation by writing 0 to
> dpa_size. Clarify this in the ABI documentation.
> 
> Fixes: cf880423b6a0 ("cxl/hdm: Add support for allocating DPA to an endpoint decoder")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/linux-cxl/sashiko-outbox-253530@kernel.org/
> Signed-off-by: Alison Schofield <alison.schofield@intel.com>

Reviewed-by: Richard Cheng <icheng@nvidia.com>

> ---
>  Documentation/ABI/testing/sysfs-bus-cxl | 8 +++++---
>  drivers/cxl/core/hdm.c                  | 3 +++
>  2 files changed, 8 insertions(+), 3 deletions(-)
> 
> diff --git a/Documentation/ABI/testing/sysfs-bus-cxl b/Documentation/ABI/testing/sysfs-bus-cxl
> index 7352dbd70bc7..f0520075d6e7 100644
> --- a/Documentation/ABI/testing/sysfs-bus-cxl
> +++ b/Documentation/ABI/testing/sysfs-bus-cxl
> @@ -352,9 +352,11 @@ Description:
>  		not actively decoding, or no DPA allocation policy has been
>  		set.
>  
> -		'mode' can be written, when the decoder is in the 'disabled'
> -		state, with either 'ram' or 'pmem' to set the boundaries for the
> -		next allocation.
> +		When the decoder is disabled, write 'ram' or 'pmem' to 'mode'
> +		to select the partition for the next DPA allocation. Changing
> +		the mode while DPA is allocated fails with -EBUSY. To change
> +		the mode, first release the allocation by writing 0 to
> +		'dpa_size'.
>  
>  
>  What:		/sys/bus/cxl/devices/decoderX.Y/dpa_resource
> diff --git a/drivers/cxl/core/hdm.c b/drivers/cxl/core/hdm.c
> index 6329eb3b9214..ba3cf2170ff8 100644
> --- a/drivers/cxl/core/hdm.c
> +++ b/drivers/cxl/core/hdm.c
> @@ -645,6 +645,9 @@ int cxl_dpa_set_part(struct cxl_endpoint_decoder *cxled,
>  		return -ENXIO;
>  	}
>  
> +	if (cxled->dpa_res && part != cxled->part)
> +		return -EBUSY;
> +
>  	cxled->part = part;
>  	return 0;
>  }
> 
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> -- 
> 2.37.3
> 
> 
