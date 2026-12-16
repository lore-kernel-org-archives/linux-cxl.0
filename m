Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797432892;
	b=3w4s9roQmh0WEovTEN9C+kz2p3vLeLni9e5PCaeJmnQML4vS0N8RJxqKtYIypnCCoaVB
	 9be1vJ8dqCPybFx+AAis5IFuQlHTT2y31yD2nO0m708Q3Vc/W7wB2PjDsfbcU0ZYVXnQV
	 px4ClLnWmpi+G7E7GaB6gyDo8Pa5Lvjls/UsodV6pVcVMbR1EvAIgHGymXO6iBJ1XdYbm
	 d447QtMBwCTgPlhM4RelGyg9QZJQgeTEcEMzClDlBLwLlLtY0o4oLqeAXl3tYMudWZBWU
	 b5X/gKdGZWqW7Y+jAwsvVsCetRps1g/f2e/lvlYFN+x16hzB9+8qLDIRiwcDPfz7cyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432892;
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
	bh=r3lYoHL9t1xoPXo4dx4S7lTtwc153DqyIESZ2BaxVSk=;
	b=huHVQhm0D7g1ihkKUpYzZdODpuxM1SPWGlpOUDAuRfkFh+0m+ksH7bjCWJ7JND/fpKxP
	 fwUlDu6Xd3k0ucK9EJfcs3TLjNBMmf1ljEsk8dd67XR0o3GIKuNOx1TLRrsaVVqCJ62g7
	 n8Ew5A+jjeOZvIn0Dmm/k77Pq9mEqyIp88T+dQ/3alVsLj2cgdzHqoVb+ieqAYjGlG1QZ
	 1kisBBTfan0sPilPNEUOtELt/Pxgwon8Ol2s+/tCCeE/ufEsGUP0Snvq0B2XzpWrMI/D9
	 lwCExQj/mWOv9brmv6jdAV7R82wW7UaKT/kSKobdXgbm4HgqDQ6DurbJx9rA9/7qc/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bFJ3umBV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.41
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011041.outbound.protection.outlook.com [40.107.208.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CAF6606A31D;
	Wed, 16 Dec 2026 14:54:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CAF6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bFJ3umBV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lZFK/V4u70HTMR8x9kL03s/ni580QpdFgfIgzm5So54ipPnZOhxZOBJkRx9NKGfJDyRFzYu9IeBumVGiPsgqJ6g83WZ6y9xVvuUjClf+15SMvaBJY74QgMZZJTdL3lp6Mp7nkei4Gztmk3ZKwOWaF4lksOpVu5bdtk1PYhvaG0yD7SwP4nWOAMxlHWPCnQ6ezsnBCAWMluoW/8DKLBh5r2q0pNglUaNIct3AqLxacDhx3LTy6sedIUxLWsQ5DChV9g7OdduJlQtQxvuNK02PHSjqDSjKSG/gV76K/lINeJYUoHw6JH6obktzt6hRm8VWx+cBC6DkKSn+zquGJoPbxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r3lYoHL9t1xoPXo4dx4S7lTtwc153DqyIESZ2BaxVSk=;
 b=tQbGdaHg/c3+UJnG+fIAOp7DVff1SGJpq81uzdwHO/QsicqJvgkhUHDRazwnpHRjfPy+Bt1aHHsMdRFy8FolVWpqc/eI2xdeImLZguHLfdaOAvMF5x8JinL3+dulhMelCt42Bv90CwjLgESLr0bDnWumsNgYpik7lPZcwOBED/+wUaCkUl2TPQay32Z0Huhff0Y6djVKcy7DG6N0QvQwuULdsHgFnvyT+NUlF6xbhYyNEu8F8D/fuxQ9HZGmI+VbKGMaayUwURB0SkIzPXq5mxM7wkxOLixvBMF8OFsgeokTLzSA1f8M/0mk6hr6uT25oU6vExS2jeJn/Ughg3CR9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r3lYoHL9t1xoPXo4dx4S7lTtwc153DqyIESZ2BaxVSk=;
 b=bFJ3umBVRMHvRU75mRmqDVapFYYHOwA4DqC5ybAOKd+DjBGIgEnnSc/OLuYx8InIpRXYYVnrEZXPep/A5hkej8qVEfP+1xctoCGOxdOM+EnXhY5yBBBnxAmBHH05G43sWy9cBG2JYkdlM+5o0LEQNHhN81VczdBKCEImA1guXTisOLwbcjkTyxT1XK3aXB3Rj4u55gyB3Q3sCZrpMTC1lNCex+TedX7fMEbSk1ZtllyZRW09JJTFZqbn2zrFV06QPCWryVQOwatMAk49+UnpQ8YHvqkNV/UgwvWI70qEaPB05Tg+spN9iSK2HAM5NH+al8GSWnuwDy/V3JpSRTt0hw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by MN2PR12MB4190.namprd12.prod.outlook.com
 (2603:10b6:208:1dd::24) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 14:54:47 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 14:54:47 +0000
Date: Wed, 16 Dec 2026 22:54:38 +0800
From: Richard Cheng <icheng@nvidia.com>
To: mhonap@nvidia.com
Cc: alex@shazbot.org, ankita@nvidia.com, satyanarayana.k.v.p@intel.com, 
	kjaju@nvidia.com, kvm@vger.kernel.org, linux-cxl@vger.kernel.org
Subject: Re: [PATCH v4 3/4] vfio/pci: Fix the start of abutting capabilities
 with the same ID
Message-ID: <ayKlTjgj3p4E2ZMf@MWDK4CY14F>
References: <20261216031739.2510285-1-mhonap@nvidia.com>
 <20261216031739.2510285-4-mhonap@nvidia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216031739.2510285-4-mhonap@nvidia.com>
X-ClientProxiedBy: SG2PR02CA0133.apcprd02.prod.outlook.com
 (2603:1096:4:188::18) To LV2PR12MB903269.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV2PR12MB903269:EE_|MN2PR12MB4190:EE_
X-MS-Office365-Filtering-Correlation-Id: 6d99d921-3947-4e65-8ba4-08df5b8486ec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|11063799006|56012099006|5023799004|4143699003|261009223027099003|6133799003|22082099003|18002099003|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261026121527099003|261026140227099003|261022075727099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ljxdxEthJVr5GnzaEg0K1dzuO4V0X2gcCwDV/JeSYnCX3VmttxhU86NbQdN0HRLHuyHc9F01Wlk/hZ89RLXgBM9JXEvcWmoF9OaWPmUQ5DuIPqeXbHXschA7Ph8MIocLUxu1TlKeFDNd0V5M1cAjy3EjGD3Ea9ONMaIPbC9p+6q++c0PuZcVoqrpuKCMUN395Zznw4dakwu6gvT+tEUQ/basAHDPPItmPST0QupJPKyNqSGaq1VQ+xkCT3K0XnVHswJUZ1RxpzKcyeKL54zw0zcNFzFjgh0c/SZlSYOfSKhYpTEWDb8XOTs8xzSweuXdi+Rm56NZzx1tGQkX+X8rWRjKqfpGoc6PPGkQ5cDUR7JhYi+6L/qzeFWo8NH5ramLlgBpUYvgf8CLtCQHlzHkt8rqcnrJKCfAcZa2ZZEev4GFsExxcpcBSju8tg8Y6eovXHruFyQ/sD5x4Z992z92iKQaxiwWPzgvKRwcJmisHl2WVXslbEb4xrSjG3yMNOnCPKh47Wy9d7cHMjH5r1rfkmBDZ3VvFOFqVVSgFeXLA+aD0YiY/z3k80qQoOZIlu0WmHTpN284RTNmcQTi/nbq3ejItPZ2b2TMCUjkkZ30EhRY1XJFWxrixct7EQKv0Kh8HRSb0iBP8ABVh0yUlyY8vIHZQYiFm1oKriE8d/IVNng=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(11063799006)(56012099006)(5023799004)(4143699003)(261009223027099003)(6133799003)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?oZyuikRalRcWXf7YXeQlYGEBvBFdA9uhjUTmjwcRlPdji4vwF+H6pnnvpzf9?=
 =?us-ascii?Q?Mhdv1nd40XOzIIAT2F5SbKsol/5GWi8O7gHk8KCvCXaaisRItchUh3twEoS/?=
 =?us-ascii?Q?at8FLESsUAy5RorCLoJfVGRY3JqBJpgT7UBx4mytERsVoqN/E9POlntLmkKh?=
 =?us-ascii?Q?5BHrfh65aEVOWkV5fB78R2RmmB6tw5hTWau3Z4msNXsgTFuZK2eC3WIamPSO?=
 =?us-ascii?Q?0R/9aOFqYUtPZu1DqMGd95Dp03VkZcsNfa5Ea8p5EHGWBW+c0fxONA+N9DzW?=
 =?us-ascii?Q?ERY6tX9ScjoBNn+YiLr2IFUfzwricsTSKBVTVZK3Rnbeu6n4nHHxmCw6/o/O?=
 =?us-ascii?Q?V9eK73djx2Kw0KpRAwsJwyb/exBbm4liBIgCeYI/bqcpsBPuiwH3pOrPdGW8?=
 =?us-ascii?Q?jkaDMAYfQ9+BfWy9RzSdBz1eOyWCduLAREyTWgtagaFIgkB6f9hNMNUwLZ3J?=
 =?us-ascii?Q?FdAUB4r6b+7UPZ/4iNu4L6L9ePoX/pTtXk98WT3WAjJh9+4Ip4YWVW0VNRTC?=
 =?us-ascii?Q?+sZ7jlyTfdTbNJITsk8E6+wNVjA+Dg0ePy57se+VUVjZwfhyo/hVCNmopddX?=
 =?us-ascii?Q?cnCJ04aBbBzeG5A5Il9CTiuY2NLdXLIkJY+MFnxiHVYSfvELuUizch11yBpE?=
 =?us-ascii?Q?pb8CRkN341wZyfzTZE2QdGmHzcsIf9NW3XvC9cxNu1bNOAVobKh7p2jU9Qtl?=
 =?us-ascii?Q?tYWmjpbtXvCr7Hu05V8o0e3dvoNa51lnEIWKgOCpbkldRUI2Ark6H1Vg93lE?=
 =?us-ascii?Q?oc1yLJODxUQahWz/+2Jb1nJy78cR1L6exMmqe7pPhTF21YQ2MiV/bsmGDaMx?=
 =?us-ascii?Q?BDprAIoXtbW8MgVWWqtt+7we1f0CiF1XXSvX5kDXN9vjGVfKmK8Sv1oDq01k?=
 =?us-ascii?Q?/e2dX7PJroPjFsMWZ47jZQkhLdtZVDSxcJKYcTd8oA8AyvAJQXv8OE0JrM5E?=
 =?us-ascii?Q?FpBECRey1MeXC76TMVQWeKMABHs19UTG8Rb6dcWxMQ7XTgo/w65mkjId09UZ?=
 =?us-ascii?Q?RA2GhxWvf3ESObYHXzlANKFuKZZfglpkp6ZB3b268oCyeVxCIuET89QRZzkA?=
 =?us-ascii?Q?RYYKEJ3lslWSMmiNCOVTqYwr+h6beG7rBf2AQPkk1F//WZShdDd7UXvv4L/l?=
 =?us-ascii?Q?fo3oiosLCXej0alyvcSfqVQGQHxEUXzRu/qo7JE8xRcX/KtQq+VWElcsV1SX?=
 =?us-ascii?Q?RUKnbpX9WSIZGFPmHaHG4PVPn7VSqv3+NGxzWi6y/zOBbC/A7ipfMJJHZgAT?=
 =?us-ascii?Q?zeNibrSHNiY7SXU03tuItYNOa4fcQ4EQ38T1yPIwdwjVBNwJiK5mTEql12Xn?=
 =?us-ascii?Q?K5HmF9uOAcUiMP1VGpFTVxJKFthh8KgxAIUnO1x3BLveG4z5YkgTDiSRCaDY?=
 =?us-ascii?Q?n2b+0T/AmJtYsJUmULH0DG0+yxd3N0FF73SGRpxMemAH65kG8HUHFRuXipSx?=
 =?us-ascii?Q?IHHGRqw1tlHKVdK4xBT8YNnLLsSzpQkjoxTensG0xRPHi+Ab5UKsQilyvrEz?=
 =?us-ascii?Q?pG8K07Zz915/KTcdwytAFMPH/TDBSoqzz519+ILIDrW11LRK+0CB3pmArsd5?=
 =?us-ascii?Q?sH531jGDuSoL+dqKn2Om6XZgR2GFZNpnXO9zxWM1BMJqIrt8frtR9NCn4ggs?=
 =?us-ascii?Q?Bwa2RTIyF6+I3ytCQwSE1PJyR47v1APYocRaDEinuTCFuPxul/C3rKrbJgvq?=
 =?us-ascii?Q?TxnWrtQJFpZwMBM/ioWdkn0ZSScvnXhLtOZYWmRmTvfjc2fKzDIUKyZ74I1+?=
 =?us-ascii?Q?d4umxPtbWg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6d99d921-3947-4e65-8ba4-08df5b8486ec
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:54:47.0308
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: d2wkreDtRdN+uwA8qDjaxXFJrdF3LH+/C4HdIA+CscNK1bz0iofw3jJXkrcxdfADFQPXaC7TyzhwUXRQprObmw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4190

On Wed, Dec 16, 2026 at 08:47:37AM +0800, mhonap@nvidia.com wrote:
> From: Manish Honap <mhonap@nvidia.com>
> 
> vfio_find_cap_start() walks back through pci_config_map while the bytes
> hold the same capability ID. For two capabilities with the same ID back
> to back, such as two DVSECs or two Vendor-Specific capabilities
> (PCI_CAP_ID_VNDR), it returns the start of the first one for an offset
> in the second. The header of the second one is then at a non-zero
> offset, and vfio_direct_config_read() returns its ID and Next pointer
> from the device instead of vconfig. The user leaves the virtualized
> capability chain there and follows the physical one, which can include
> the capabilities vfio hides.
> 
> Take the start from the capability chains in vconfig, which skip hidden
> capabilities.
>

Hi Manish,

I quickly browse through the series, major concern here is that you use
vconfig to determine the capability start, and patch 4 use it to decide
whether a DVSEC write should be discarded or not.

How can you guarantee the virtual capability chain can't be modified by
userspace ? e.g. an unknown extended capability whose low ID byte aliases
PCI_CAP_ID_INVALID_VIRT would appear to allow writes to the virtualized
Next pointer.

I think we should address this before introducing the dependency on the
virtual capability chain.

Best regards,
Richard Cheng.


 
> Fixes: 89e1f7d4c66d ("vfio: Add PCI device driver")
> Signed-off-by: Manish Honap <mhonap@nvidia.com>
> ---
>  drivers/vfio/pci/vfio_pci_config.c | 48 ++++++++++++++++++++++--------
>  1 file changed, 36 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/vfio/pci/vfio_pci_config.c b/drivers/vfio/pci/vfio_pci_config.c
> index 1127e246b786..ab0b7c82eef7 100644
> --- a/drivers/vfio/pci/vfio_pci_config.c
> +++ b/drivers/vfio/pci/vfio_pci_config.c
> @@ -31,6 +31,9 @@
>  /* Fake capability ID for standard config space */
>  #define PCI_CAP_ID_BASIC	0
>  
> +#define VFIO_PCI_CAP_MAX_LOOPS	\
> +	((PCI_CFG_SPACE_SIZE - PCI_STD_HEADER_SIZEOF) / PCI_CAP_SIZEOF)
> +
>  #define is_bar(offset)	\
>  	((offset >= PCI_BASE_ADDRESS_0 && offset < PCI_BASE_ADDRESS_5 + 4) || \
>  	 (offset >= PCI_ROM_ADDRESS && offset < PCI_ROM_ADDRESS + 4))
> @@ -1129,21 +1132,42 @@ int __init vfio_pci_init_perm_bits(void)
>  	return ret;
>  }
>  
> +/* Abutting capabilities with the same ID cannot be told apart in the map */
>  static int vfio_find_cap_start(struct vfio_pci_core_device *vdev, int pos)
>  {
> -	u8 cap;
> -	int base = (pos >= PCI_CFG_SPACE_SIZE) ? PCI_CFG_SPACE_SIZE :
> -						 PCI_STD_HEADER_SIZEOF;
> -	cap = vdev->pci_config_map[pos];
> +	int loops = VFIO_PCI_CAP_MAX_LOOPS;
> +	u8 *map = vdev->pci_config_map;
> +	u8 cpos = vdev->vconfig[PCI_CAPABILITY_LIST];
> +	int start = 0;
>  
> -	if (cap == PCI_CAP_ID_BASIC)
> -		return 0;
> +	WARN_ON_ONCE(map[pos] >= PCI_CAP_ID_INVALID_VIRT);
> +
> +	while (cpos && loops--) {
> +		if (cpos <= pos && cpos > start && map[cpos] == map[pos])
> +			start = cpos;
> +		cpos = vdev->vconfig[cpos + PCI_CAP_LIST_NEXT];
> +	}
> +
> +	return start;
> +}
>  
> -	/* XXX Can we have to abutting capabilities of the same type? */
> -	while (pos - 1 >= base && vdev->pci_config_map[pos - 1] == cap)
> -		pos--;
> +static int vfio_find_ecap_start(struct vfio_pci_core_device *vdev, int pos)
> +{
> +	int loops = (vdev->pdev->cfg_size - PCI_CFG_SPACE_SIZE) / PCI_CAP_SIZEOF;
> +	int epos = PCI_CFG_SPACE_SIZE, start = 0;
> +	u8 *map = vdev->pci_config_map;
> +
> +	WARN_ON_ONCE(map[pos] >= PCI_CAP_ID_INVALID_VIRT);
> +
> +	while (loops-- && epos >= PCI_CFG_SPACE_SIZE) {
> +		u32 header = le32_to_cpu(*(__le32 *)&vdev->vconfig[epos]);
> +
> +		if (epos <= pos && epos > start && map[epos] == map[pos])
> +			start = epos;
> +		epos = PCI_EXT_CAP_NEXT(header);
> +	}
>  
> -	return pos;
> +	return start;
>  }
>  
>  static int vfio_msi_config_read(struct vfio_pci_core_device *vdev, int pos,
> @@ -1563,7 +1587,7 @@ static int vfio_cap_init(struct vfio_pci_core_device *vdev)
>  	prev = &vdev->vconfig[PCI_CAPABILITY_LIST];
>  
>  	/* We can bound our loop, capabilities are dword aligned */
> -	loops = (PCI_CFG_SPACE_SIZE - PCI_STD_HEADER_SIZEOF) / PCI_CAP_SIZEOF;
> +	loops = VFIO_PCI_CAP_MAX_LOOPS;
>  	while (pos && loops--) {
>  		u8 next;
>  		int i, len = 0;
> @@ -1942,7 +1966,7 @@ ssize_t vfio_pci_config_rw_single(struct vfio_pci_core_device *vdev,
>  			else
>  				perm = &ecap_perms[cap_id];
>  
> -			cap_start = vfio_find_cap_start(vdev, *ppos);
> +			cap_start = vfio_find_ecap_start(vdev, *ppos);
>  		} else {
>  			WARN_ON(cap_id > PCI_CAP_ID_MAX);
>  
> -- 
> 2.53.0
> 
