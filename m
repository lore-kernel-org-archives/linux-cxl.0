Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796807827;
	b=hsjbfNgYsSf3MFLWCzrpV1CjSL9m1zyAe5Anbt0gJHYVipwnd1xZXT+wuNnyTZaXREWl
	 rUAK4yt8hKbgw0wjul3cQICfEK4zHpcZdUunA1XdNPc4OtStp1ZXB67J2KOXXfeRRodLZ
	 yR+9AHqa/7LrZRQjLl8o45dZ6WlOaDj4UMOVhFeBxMhtFTWwP1fVMZt8G+Nac7Sm5Gzzx
	 1cOR6waDu8WihcD4X5DOgGBexuBL5GczpbSO9g+ZGqCW/nXu1PDnISU2a3qs4QnNrn/QM
	 WY12DnoaJQ4vmmfMpJLyLrg2CkN613EoNNEq1C85l2A1F2JjAx6iUdsFVdNabR2tpYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807827;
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
	bh=ZzUET8qgEZBxhkg3dRtOZwfSoCASMkbu44KF32+6GU0=;
	b=LFdH0y0U0+w1onPFWhW8wNBny5MTzb5bw+dBnP+tZCmJFkqNeWR4Rdel11ypWvsfOx/Y
	 eZ/++k3S7o63J4bRyfiESMmRQ+tjUoVM5vUzqkkvK09fj3d9bXACMd0PhU34bZOcSK9O2
	 0O9+WzdtrfdlifzEFyw1ylfTZLaBgxwzKOS9oyA4TXRBCx3bUEdBAvpHlXs78EmMWyxcN
	 /znIFBvKBFp/wd/mGklJaighr9Bb6XYlUI2ofzwcX7WtqAAhbEwOFP34KufeDGxuPnKzW
	 RfoAMeZcClUPDLIquDjGVoIoS34u7K4hwjEhT+JLgHLSPDUmMnHQBcaXXPfCrZutPkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=c2dAupPp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.37
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012037.outbound.protection.outlook.com [52.101.48.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4FC606A31D;
	Wed,  9 Dec 2026 09:17:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F4FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=c2dAupPp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uA6LW5fS2DTiNN7++EblvkhuDf6/5m7eEAn/xEeXfG+pSR4Bxdj7vto8ch9ufTz2EiU9r9Yw33lGbyfcLA62GuUXMzbzXZ+/K0IYbwPYDVoiCrndRe1OuDbRQ+2lQl7au0JxCZDNq0BvPfHaMWe60JH6N0JYMF0lHUHFWodU8CwjNh+QWwklFeRFwUCl2RK45AV/1HNmtrJ0gLXUVfY75QCdpBhyRJn96HQ+pMWeLyIhXNK/0VhXtV3SO0Ok6RTh83j8ojY5OudaFNlNjfNGV7vzzZTZ2Am6Ov6z6KFmErM7MTTeXmhJpGHIon1m+fpJ3w7lkD++UYivu5jfW/IFgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZzUET8qgEZBxhkg3dRtOZwfSoCASMkbu44KF32+6GU0=;
 b=QwR75009G+XZIgwxTEz7uhyBI49D6EiEqkXLu5d2cEARAZZctEnYALVQP9AvGlt2UibaEf4aU4ir3mWivpWTJaBOL2lGeZbUn2ichjqQQoJgTW027F0WHgxGUW34YOg2fW0rUOR90ttn88llZ8NhVb7Fmv/BVd9Vpe0ctf3+ZxBJQHZg7ebk0Sh3gl2mRNJsBi+CVgaDCeTC0f2K+9iN7rDODZS1hdYEGvz0ewtkfidpTfDN+cOeEep2OmqgiU+ZRQ2v2FIFTNdO0HPRb/1jpJskflD7SbnzMQn9tZdgEA9mtugjGugGCjkhMPHSZBoTG+38nhTGjA5NMqjJ5H1YdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZzUET8qgEZBxhkg3dRtOZwfSoCASMkbu44KF32+6GU0=;
 b=c2dAupPpdGKdnOwmgIKZGQZ9MR93ynk/z3QVC1pV9VsFxAmHlZTGqztcYBTD0oGOJ+vzmE8Qr1weQSpdtx7W+Jn+AOQQZcYJsDY0ziRzS+u2+uZf+BkRX4ECNNcMQl3WPNXI8oLPoy62XaJUyIuMHjUZoQj0RDreW+F2hkQeVI+T+cgTLK3zsBXjidO2zWjl0UxhOMNhMhn37qQ6DI8lAiEctrGyc+XyZZrw8oy4z9nh6hl0zAGXnxsclmZACKI+8qC1XSUF7gPma0GLg2EjCg8Lm/5SirRUtn40HUa5enQDw0LLHgLixzKw4yVZSvAta5pDaEuFQdezlrGDfCAGvQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by CY3PR12MB9630.namprd12.prod.outlook.com
 (2603:10b6:930:101::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Wed, 9 Dec
 2026 09:17:03 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 09:17:03 +0000
Date: Wed, 9 Dec 2026 17:16:57 +0800
From: Richard Cheng <icheng@nvidia.com>
To: mhonap@nvidia.com
Cc: alex@shazbot.org, ankita@nvidia.com, satyanarayana.k.v.p@intel.com, 
	kjaju@nvidia.com, kvm@vger.kernel.org, linux-cxl@vger.kernel.org
Subject: Re: [PATCH v2 2/2] vfio/pci: Make the CXL DVSECs read-only
Message-ID: <axka5ROm-WPxLe2x@MWDK4CY14F>
References: <20261206123637.1726947-1-mhonap@nvidia.com>
 <20261206123637.1726947-3-mhonap@nvidia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206123637.1726947-3-mhonap@nvidia.com>
X-ClientProxiedBy: TP0P295CA0017.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:5::11) To LV2PR12MB903269.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV2PR12MB903269:EE_|CY3PR12MB9630:EE_
X-MS-Office365-Filtering-Correlation-Id: 93b2de97-9d99-4e80-423d-08df55d52fd0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|4143699003|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261021121427099003|261102123227099003|261021123027099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	fARexH0fPhYO8gDnjXsYpbcMV2uSksuBhKxFR97WY5oS4thDUY4hM3QFq/gLdrTqzHbPVRkQpNLsPSmhvG3AaXcbxzx/cUyGNrG8ITrwf5nRiW9mZEYona6DTBt6BJ+Ks36LslBEWIYRETXXRQdjuTFjy4Ojxqn8z9SMjsiFf1/v9Kk10KRPrRR2CzUbXpOXbQqLOjQpBlGHbxj8ACy1wwhYvKlbVXOIAiiA2dnYUL4Nxyt5pNgw1+S9dHQf3k+E9Q1MFBZY8MjkofaJVxSE1gLukpLNFT+VMFxDVpvz8yE7KDoeT9HG/9fwgilXmbaLyDWE284u0zJlP/Dxub11srm80U8i/0mgv+J3acBusnAW/O95K31WeK32WlWD87va41/6cJ6OEZSPMCVl5Wxc9DCWOGC2sFS0x/IJdf527P0eeCbZ1JC3ENO/iHf6VIPZEHG/suDaqUnUn/bCSoPtNtYhfOuWoeKwDS6UiuXPbtsHSL3utvd02K+HFFhkJakULF2//MLbxJah1IlregRoUHVzPPDRXamZqvmfUptwcj4i40zH65aT4iopIbLiW+Cp/IVtqQthrnIx7vAdQY5W7H0Lli6CZyUHkfo2iZcAb7Kxe8ABmArG8feECisEhKcJW8xaeZk3XmOpk0zrrTpxuKoIL7eYQi+CElfx8jRBwmU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261021123027099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fQ+PNGUC1zrehLAYEiOvPd5iII28brTys6aVRsSiPdU0t2qZxmhNy6kGFDDj?=
 =?us-ascii?Q?29lRLSRWk1BK0dKFpMLF3HA07uoMTKQMkYF5+ha7fQ8pWiplzPr3mkP7fgN1?=
 =?us-ascii?Q?oGkXe/hwWTZNdV//Chnr45OWiy3NDUnnj0JSlhWMwLTIkKtHVnvm3GDmdShe?=
 =?us-ascii?Q?MZjQnlLiD3NbyaoN3bDYarP6qw2wNeznSpM99QhW2CqbrKZdoPIdUDsahRp+?=
 =?us-ascii?Q?jKQ96nFwG9ktMs9Rc1SHor17BJGXiLFyRKFEWPNfosWDSZmGE4xA34DH+cVs?=
 =?us-ascii?Q?DBnkD9QkmMJaStkC6aqww6LzyQExSlGZhrTK1WkJ7ghb6q27OOlYzGH+/Tmu?=
 =?us-ascii?Q?Mdbastj2iOFxjBDL+4hAzmPlm3dvWictP3ZoFSQI9Zf1OYI6enoLCKTNyFmF?=
 =?us-ascii?Q?JHpD4p7L8WiMYlEggPgYprL3DA0daOTmfpa6V2mHnbrQoL66JO2U6HRo+sOc?=
 =?us-ascii?Q?Msa79PZ9B6+CUDyF46s1mXHWbk7+BU6MAwloTi952i5yIroXDME2vL2cOMG3?=
 =?us-ascii?Q?BFPPSoqI5mWdiWCXcjLe9owNjrwCj8O1vgIY2hlw8IiYvN97euN0tCwlFRg2?=
 =?us-ascii?Q?YjvqDMm2voIHiDBmimwNkhrjR/XtaOkj3FKy+R6BR1iASObHpQjjffKgtd/u?=
 =?us-ascii?Q?3nnNXyTLXMHsrzusFiJKMXtSormD8HzEzhRlndtxJIraJ3FMh0xzYdjH24IQ?=
 =?us-ascii?Q?Tol5FJc/p4wZ9+C8U15XP5+YwqD8pMquJ8JTUswT1QljZAhDCEwPQu/nhAla?=
 =?us-ascii?Q?ZO4ycINrG5CyAO7oyQeL29iL2k3lb0Gc7hVGGgBawq9bKpsNoBjWDXuN4FFh?=
 =?us-ascii?Q?LCKrrvRFZ2YOInNhVdWliSfAFDfaaRx2jTVkasWeRKzqEBZKk93vzK+FkPul?=
 =?us-ascii?Q?GFUjpUlIKC/QAb5fzbE+BkBFft21mJiXEG6t6DwwF2rRBi5Soe7MLka25V4E?=
 =?us-ascii?Q?0p2nfy2l2NTLymHzX29eg/biMp4faLIeJM+g1Mk2IfI3I4tJSxRjoDbZieZB?=
 =?us-ascii?Q?GDQBIqq5/MNMb5nEa5ZnCO3p07b61dl+KCX7Y4z1bENuTmNbk2NLT65+K7AK?=
 =?us-ascii?Q?0JT4nSerFwk9jAD/gbb5RO/7m/CKVIPpqnIkWazQm1vPxNBEz0yQE8QRAmMZ?=
 =?us-ascii?Q?pz/gCW9+8FY9oN4SKhdilebYtbV31z136ssOQVKH3oxb6ARUQ2cDeyKmAxmq?=
 =?us-ascii?Q?AqzAF9rCdoxgB+mq1mc+1k3EZWutScDE7sBbTdQwA7fwp4IBozlI8Vtb4QEk?=
 =?us-ascii?Q?Sxuxy0y7Ds7cxqvc7rdNmSIrT2uRE6LvweXArWQBSTg2RZnTZ52M1yMbTjmw?=
 =?us-ascii?Q?ompWAJuwlmRXs3Q/s3xzp00GPttxcwQdGejTnhtFl6EKr4SjCqKwV3KybYMZ?=
 =?us-ascii?Q?OaX0HEolVXKYrE0nN6RyoYjn6Y7aYTDE2UybZFSxhb+pc/HM1NU7uZ4T7J9I?=
 =?us-ascii?Q?gacT08J6bA6VAH8YDPkBgks9CtjwhCF17Pxc6+WfWzXRVnF1uJkrA6gztw3T?=
 =?us-ascii?Q?HPn47fKxcufbX36JSInWjrnniOH09XbDqcnkHwGEm3GeP+5bqvvFsqa0o+eA?=
 =?us-ascii?Q?IQc3afY2OEQBSdKYw6jI89MaWYYapRqsshRU6m98+iwgURsemuvjb5M/kUOR?=
 =?us-ascii?Q?zS8np1AdCJbQFntn+dvmEtjviLpT4JRM207CrKfxMbixeidgYAtyM89zP4E/?=
 =?us-ascii?Q?sroYKWpRvj5jBdyIHLwc/1k7MBjDmMJMNlod9igx58HFxXJe5tSKcgczrgYx?=
 =?us-ascii?Q?av+8Uark9Q=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 93b2de97-9d99-4e80-423d-08df55d52fd0
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 09:17:03.0885
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kSbBICi7gCWU7FhO/BY6O5bDpL23KrTcrJQMt1uxk0GF3MKgeLsWmaDqtNAcFxAv+UiZaCgG51uC1F+NX07nCA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY3PR12MB9630

On Sun, Dec 06, 2026 at 06:06:37PM +0800, mhonap@nvidia.com wrote:
> From: Manish Honap <mhonap@nvidia.com>
> 
> Since commit 6467d0740a2b ("vfio/pci: Add DVSEC PCI Extended Config
> Capability to user visible list."), user writes to every DVSEC reach
> the device. Every CXL device has the PCIe DVSEC for CXL Devices (CXL
> r4.0 Table 8-2), whether it supports CXL.cache, CXL.mem or both.
> 
> In it the user can:
> - clear Cache_Enable or Mem_Enable (sec 8.1.3.2),
> - start a CXL Reset
> - cache write back and invalidation the host does not know about
>   (sec 8.1.3.4)
> - set CONFIG_LOCK, which only a Conventional Reset clears (sec 8.1.3.6)
> - optional Test Capability DVSEC has writable fields too (sec 14.16.1)
> 
> vfio-pci gives the user no CXL.cache or CXL.mem resources. Drop writes
> to every DVSEC with the CXL vendor ID in the DVSEC writefn. Map at
> least up to the vendor ID of a DVSEC that reports a shorter length, so
> that the vendor ID is in vconfig. Reads still return the device values.
> 
> Fixes: 6467d0740a2b ("vfio/pci: Add DVSEC PCI Extended Config Capability to user visible list.")
> Cc: Ankit Agrawal <ankita@nvidia.com>
> Signed-off-by: Manish Honap <mhonap@nvidia.com>
> ---
>  drivers/vfio/pci/vfio_pci_config.c | 24 +++++++++++++++++++++++-
>  1 file changed, 23 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/vfio/pci/vfio_pci_config.c b/drivers/vfio/pci/vfio_pci_config.c
> index 7eb174b6d5fc..44494b33ebab 100644
> --- a/drivers/vfio/pci/vfio_pci_config.c
> +++ b/drivers/vfio/pci/vfio_pci_config.c
> @@ -283,6 +283,24 @@ static int vfio_raw_config_write(struct vfio_pci_core_device *vdev, int pos,
>  	return count;
>  }
>  
> +static int vfio_dvsec_config_write(struct vfio_pci_core_device *vdev, int pos,
> +				   int count, struct perm_bits *perm,
> +				   int offset, __le32 val)
> +{
> +	int start = pos - offset;
> +
> +	/*
> +	 * Writes to CXL DVSECs can disable CXL.mem or CXL.cache, start a CXL
> +	 * Reset or set CONFIG_LOCK (CXL r4.0 sec 8.1.3); vfio-pci does not
> +	 * track this.
> +	 */
> +	if (le16_to_cpu(*(__le16 *)&vdev->vconfig[start + PCI_DVSEC_HEADER1]) ==
> +	    PCI_VENDOR_ID_CXL)
> +		return count;
> +
> +	return vfio_raw_config_write(vdev, pos, count, perm, offset, val);
> +}
> +
>  static int vfio_raw_config_read(struct vfio_pci_core_device *vdev, int pos,
>  				int count, struct perm_bits *perm,
>  				int offset, __le32 *val)
> @@ -1121,7 +1139,7 @@ int __init vfio_pci_init_perm_bits(void)
>  	ret |= init_pci_ext_cap_err_perm(&ecap_perms[PCI_EXT_CAP_ID_ERR]);
>  	ret |= init_pci_ext_cap_pwr_perm(&ecap_perms[PCI_EXT_CAP_ID_PWR]);
>  	ecap_perms[PCI_EXT_CAP_ID_VNDR].writefn = vfio_raw_config_write;
> -	ecap_perms[PCI_EXT_CAP_ID_DVSEC].writefn = vfio_raw_config_write;
> +	ecap_perms[PCI_EXT_CAP_ID_DVSEC].writefn = vfio_dvsec_config_write;
>  
>  	if (ret)
>  		vfio_pci_uninit_perm_bits();
> @@ -1709,6 +1727,10 @@ static int vfio_ecap_init(struct vfio_pci_core_device *vdev)
>  
>  		len = max(len, PCI_CAP_SIZEOF);
>  
> +		/* vfio_dvsec_config_write() reads the vendor ID from vconfig */
> +		if ((u8)ecap == PCI_EXT_CAP_ID_DVSEC)
> +			len = max(len, PCI_DVSEC_HEADER1 + 2);
> +
>  		for (i = 0; i < len; i++) {
>  			if (likely(map[epos + i] == PCI_CAP_ID_INVALID))
>  				continue;
> -- 
> 2.53.0
> 
>

No objection to this, just wonder if silently drop is what we expect ?
If the write operation is explicitly raise shouldn't it get warning message ?

Best regards,
Richard Cheng.
 
