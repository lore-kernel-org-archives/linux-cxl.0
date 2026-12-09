Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796806987;
	b=VTbvoXY0Bwfn0CztHV5n3NxRU4jlCRO8nI/KjZF90Le6dnRqCSfjkmmZIlHr/UOccm5Z
	 A6lkkpPlfyj+stgNe5E+Ga1palf6L38rf9GmytHmUMe8rrZjS9cJFER3sA9+WtwMil3fY
	 rfMiXzCoSPMrvarZLlhYkbqLOgbdGTP1URCs3Wcz66NFYb5AmOnZCKyeU8/DkByD38qp3
	 1jVXSb7uwV41DBDbiWHVf+0W0AlKV9Dnh6F17dnKgtZRMYQ26g1dv9/xnDEtneo4ZHHrP
	 j+SOFo1Qbiqhuq1WytOh8PT8b55Mb4lCOVsjqV1Uq8TK8AWeEkJ2p7cfiGVV/d6xYTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806987;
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
	bh=qWr8vekusG9VgNHuzXRz85/ZNw5YkdQ5JNimyZuxkWo=;
	b=bMRv4a/4cgbYnzeodIe9WA23ZOvemNMDuYItYWwYPQabskWwT7X/U8BD68b6ZHE18XmL
	 eu35IsNvENiXJavl8rpE2MO0djg3IsJeTtI100chgGTnbFu94qoeombLOqYis6IzPco8a
	 IF1CPtcEeFqT2UNkk9yBgdZ5a60PvcYkMy7li8+vV7ukzCM5JfWqQCu6uGWGkXQPgz1pt
	 Qo0xILPBvNZbPjkp3RIUh3ybyk5TI4WdUfP0LpxKrYMvZF4VTrOdjfYqtvitIXcZLUsX4
	 E94GiYGgrL3uaBSaLaWt5xYGT7LLxtdrx0kueKLShFI9Js8JXrb5ycTM1mXZeZNudRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=M+HVTcqY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.31
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010031.outbound.protection.outlook.com [52.101.61.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22D27606A31D;
	Wed,  9 Dec 2026 09:03:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22D27606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=M+HVTcqY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kiImIMcplSG49rP8VBguxE1c5P115MxNWtCqX66FSuu1TnI+5tgLTde4rZsvYBrhFd7pa645ZFWmHIhRMn/zFj91TeboiyCXi17vSTQs66PoRLpzJKZxHnLbMMonaRwXEst+cR5rrVKf+3SS2v5mHSCt53kA95Rx7JmuDJfrCraU0NpbEpnkwdcIWubEp2/fsqqOfo6xeRoOKcBL8GbnlHRCTQJZwssMGJMXgtm3XZ7M+Y8shHLFXKOFtD6ZDqjl4+xFxQWqOvvwDwzVZS0MsGxE6+qfoMx0h0LX9Epk81F6GinJcdJyggiSpYavtP2/EWIbXh1BR/vJmxudwGzjnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qWr8vekusG9VgNHuzXRz85/ZNw5YkdQ5JNimyZuxkWo=;
 b=SOAn3+5nQQ/z7qnF4l22iA9uf94U3fsAoZ587rW4tKYMjVj8bH1e9GpMMZNEzhVjtg3u485N6hkgsssRcIHMViEvJNg3MgP0D3G+ZN7FzKTYioA8zPsCxJOaxW+mlREHOuZwgmfLgSTyzGmsUD2ktlNzm3hHnqNIYF1kVJyhxcL4Q580gOk7NDHPTKXg9mFaf/hACmgYzKCu4D0BalZQNvfsi7zpvFVIFXGSPdD754MeS2+vx0rosZqtqHxtf1Z4YXYEoO5j5neRDAQ0dkHXU0cQ7vIEkoes+59zCXnfT0ZZZ/CG4LWVXDc3nV2v5yRbMlPI7IxNx4xMg3Zxr4HQTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qWr8vekusG9VgNHuzXRz85/ZNw5YkdQ5JNimyZuxkWo=;
 b=M+HVTcqYxtfvHzgoXCdcALD5txhKf8+o4wqjO/kMxATkISMQ9S0mzRU2L3Ez/rva8H4O5mV5EVqpXASTaSMBULRtIiCgNpuPcsrBVhSxzdYtVPKWFnVKku/hJTTkWH+oxYj85Y3QU2YGzIttQz811Y8p8ueXaHe/e3+cro8ZOLnUUI3YozSm4dQsJ+wHBSKKUXhYljgNPJcybCBUItmyKU5GacD17aEL2MVDKIWUy7UR8zg3MY/I9ryzE4SGF97cjgsfwJ53GSpL47xXjR9GYUN09+djfogfneS76tHdu9Y3Hz5s8SjLpXTVV8PukDtqrb1cS+Tk37yqvHMnF8H3iQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by LY0PR12MB016253.namprd12.prod.outlook.com
 (2603:10b6:404:222::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 09:03:03 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 09:03:03 +0000
Date: Wed, 9 Dec 2026 17:02:57 +0800
From: Richard Cheng <icheng@nvidia.com>
To: mhonap@nvidia.com
Cc: alex@shazbot.org, ankita@nvidia.com, satyanarayana.k.v.p@intel.com, 
	kjaju@nvidia.com, kvm@vger.kernel.org, linux-cxl@vger.kernel.org
Subject: Re: [PATCH v2 1/2] vfio/pci: Find the start of abutting capabilities
 with the same ID
Message-ID: <axkOgs7zaCEq5rZ3@MWDK4CY14F>
References: <20261206123637.1726947-1-mhonap@nvidia.com>
 <20261206123637.1726947-2-mhonap@nvidia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206123637.1726947-2-mhonap@nvidia.com>
X-ClientProxiedBy: SI1PR02CA0058.apcprd02.prod.outlook.com
 (2603:1096:4:1f5::9) To LV2PR12MB903269.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV2PR12MB903269:EE_|LY0PR12MB016253:EE_
X-MS-Office365-Filtering-Correlation-Id: f4f7de57-efd3-4713-5c4d-08df55d33b50
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|261028144727099003|10067099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261021123027099003|261009223027099003|261021121427099003|5023799004|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	nEMtTylIpcb+FbWTUj+YmY3ROvUrwtC86kt4zg/jpzewrdkAAvLH1sfeE+MWgCmNSMahdZuARVQlyUu+ehX7q2mNCEgHqoc/34KeePhOEGXans0UOGrIfYKYu9Aplh3ihtsT6t+4KvGohoTnDe6mQjKCjFH0yUQha+YiZ7edQexjGDf7ykG86wiZnZ7yoIBBX9E9pbdVhIQPFzeFfUKFQXoN3MrU9SlRjK5531DjA0gANgLuWndqjuai7YlfCFH+Epyw+YLREsem6ncRF2ePDJLk9uVGUz0sCdq8FlutS85fNfy87FW+sLD0wcD3bHUNrv96OnEw0NiKh9vDxagwiu5RXGWuT5JiPD2+HOAFI9rgQQ/5+rmEV14okmyacIAGEoJKZyULT7O8QKw2AMAtbrOy9jBdsfRBM4O1lDP9iHGlapPjjbEYgdJ5glsZDKrry71nWVthJlmOD4QHUdaw6WrxNBKCvkoJUwhBCPlwI6fPlnV/urn6dpRXeBOcfOIAYaKqIAp/Bqpqs/hQuUhwYc1XS5/tA66lvvfPOmw3G+iPXvoBRpNsAX4vZ8U/0XTcl3MwvT+dojZNuhHjY6p1Z9R1IpLT5NAiKvSv365pMMI7EWyO6mS0DO2/9G1x4E9nywgRH1PubrrX73gctarbDbQfsBfbrYSR4HJEl9j2pN4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(261028144727099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261021123027099003)(261009223027099003)(261021121427099003)(5023799004)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?AeapjS3YqptiNCDpsKB9ZJbir3QDV3VhgqkKaZebznWGUPPBIIg62/a3AMM4?=
 =?us-ascii?Q?VfRQBX3gWNUaIQQzaznNK21gPpgwCJc2lsWO4AqxMuNSshZSneqCyUc/e4nV?=
 =?us-ascii?Q?RQPoye/M/FRMM+ewAiZYzExmLJ9SLAOLHhz2fbBgHjeAJ+mbrAMsH+kAKSab?=
 =?us-ascii?Q?pmxhzqYCYC1nahrsrGyy/efhu8XFJql199iLQzdkjDXtbO8hqVNZ+8QRNNTK?=
 =?us-ascii?Q?Cw9S78A7v2yj/LeLcRJ65tyw8jRM6v5YHWMTd0kKgpWh6c/jXOzKaSdMZLLX?=
 =?us-ascii?Q?yW49ILf74a2yZUkKQL/yGB9U1ZZArO8IgxFRFX7+0GISdAACGSn30GkAA9/i?=
 =?us-ascii?Q?FOTDJGEFE/+mQe5r9Su1Jvxq1WzBGX66nTO+8cuwi6s6z1ppmNOmflobnPeL?=
 =?us-ascii?Q?Qb8yGuPmsd9BUJv9sN5WHCsOb3GEdWaAub1+Xu5GlVfSIfYVWF06Pk0xu+Sd?=
 =?us-ascii?Q?uP1UgenCf05C/mF2JMVVJgI92InC491WshQIv77lZasIq7tpJ3/rcmsDLdHc?=
 =?us-ascii?Q?jM/rR+q5k3Y6jRPzLscJqw44BSCX295SkwlT520U2ab1uu7Gogu6xkbSAHMz?=
 =?us-ascii?Q?VwB/dtWhFtY7plGTvZ1TMfqmXN6T/juFh3H/Jeos0GNhXZQbKJeKFZkqbG86?=
 =?us-ascii?Q?splVSPKbcrr5Hb8LcAJE3eaeKPUPBrM96Ycf0p1ChYLTf0ZfrgAWbCGLvnDZ?=
 =?us-ascii?Q?itnPxAjaJcHMhsVr0tkg+EeAfS3zKJoqaJhxyXdaIeaMR9jzngIECiCKmlnK?=
 =?us-ascii?Q?57fj1c5PEOi7tSlA94XDfX0t9/ulbID+Zqsl/vtKY5Wd+tuh7U+FfiHN4Mof?=
 =?us-ascii?Q?WwT3Fk7E/qhIJnZ50TpIU1DOgKdMI3cqeFbO2fmqS/WsT5hOeWD87C+D+g4b?=
 =?us-ascii?Q?iZYLNJk9E6oXUB6KTD8XI08VX0KYNgWL2I+pUWz2uFvrsfvgAnhVal/N+lQ8?=
 =?us-ascii?Q?pBRqpyeEChejSwaBkEULZyH0v9Gb1UnRlYOnE7RM2aS6k4Ml5JkOCdKtr/oi?=
 =?us-ascii?Q?Ac1ix2ZAX41ArMuwAoLVMAUYjVc7Uy6Qqv9R4vYeiaHLCyEgLi8KVsYD9JdL?=
 =?us-ascii?Q?Utx/K8RBDz//vKlarwG1stFbZoFk1xVSxopwNDBpr4ksJb8o5v4+UdrywEGX?=
 =?us-ascii?Q?wjqc1JWa3bKhh6VujJ2YoE3gYbcFkH0knGfWICyBDIVpBLOTbpojZi0to2OR?=
 =?us-ascii?Q?XlRgb3iQrQTjTSC02rC6cCHV9Kd9Tiqv3qAMG76ZsJX/I5CmBZLT6rFvxR/H?=
 =?us-ascii?Q?FbhWQclNlWHo9zSImw4f5qNrUgDvRuEHY6vMVD0/pP4KxU29B71btAfvmLU0?=
 =?us-ascii?Q?lrojKW9+iZ3o5sIQZ/N6or34SRBXweNW3rCt4pt9kWkxL6482sWPceHxQAfc?=
 =?us-ascii?Q?SYPeHK+h91IkjBFwCesHru89PRRxq1E8iRsjifOhi7gP0rinNkQXTEb1J/D4?=
 =?us-ascii?Q?VGd7Q756n1L1fAaGvYAA9MyIPP4fyvcxq9sXbs+DlV0UDS1uozLTG/a21h70?=
 =?us-ascii?Q?2HG1ydOj7zGnGR5rfStC4y271szudfcmayxaTLLCt7I+VvO45aRiax5G77Ul?=
 =?us-ascii?Q?uGKi0v176iXuSe5k1AJTPkNZrRKlI856vfUDvhMfglUnBz52zUqsfcgvjY0T?=
 =?us-ascii?Q?t/rhNFKjENyYEfic5DCpPynBtTqXGbjL8mxo/HkeVJMlDtAkMlK7Y3mndkJO?=
 =?us-ascii?Q?CDvV8BVz1dM6oPTjp5LV5n8/meV37kgWw4Pq4c+Z0/koP/ne+eanfFjmsdEk?=
 =?us-ascii?Q?NhxV8uXxJg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f4f7de57-efd3-4713-5c4d-08df55d33b50
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 09:03:03.4524
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sjZZjOLRIL3QMsMRu3CCfHqwV79j4w6/LZgfBXkEXsWc4msAbHYrWMYXE+69Av1XZ72fp8+hfxaODsRfQCqMMA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB016253

On Sun, Dec 06, 2026 at 06:06:36PM +0800, mhonap@nvidia.com wrote:
> From: Manish Honap <mhonap@nvidia.com>
> 
> vfio_find_cap_start() walks back through pci_config_map while the bytes
> hold the same capability ID. For two capabilities with the same ID back
> to back, such as two DVSECs or two Vendor-Specific capabilities
> (PCI_CAP_ID_VNDR), it returns the start of the first one for an offset
> in the second. The header of the second one is then at a non-zero
> offset, and vfio_direct_config_read() returns its ID and Next pointer
> from the device instead of vconfig. The user leaves the virtualized
> capability chain there and follows the physical one, which includes the
> capabilities vfio hides.
> 
> Take the start from the capability chains in vconfig, which skip hidden
> capabilities as pci_config_map does. Map at least a full header for a
> capability that reports a shorter length, so that the chain in vconfig
> is complete.
> 
> Fixes: 89e1f7d4c66d ("vfio: Add PCI device driver")
> Signed-off-by: Manish Honap <mhonap@nvidia.com>
> ---
>  drivers/vfio/pci/vfio_pci_config.c | 48 +++++++++++++++++++++++-------
>  1 file changed, 37 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/vfio/pci/vfio_pci_config.c b/drivers/vfio/pci/vfio_pci_config.c
> index 9914f3ac69ae..7eb174b6d5fc 100644
> --- a/drivers/vfio/pci/vfio_pci_config.c
> +++ b/drivers/vfio/pci/vfio_pci_config.c
> @@ -1129,21 +1129,42 @@ int __init vfio_pci_init_perm_bits(void)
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
> +	int loops = (PCI_CFG_SPACE_SIZE - PCI_STD_HEADER_SIZEOF) / PCI_CAP_SIZEOF;

Hi Manish,

How about make this a macro ? e.g.

"""
#define VFIO_PCI_CAP_MAX_LOOPS \
        ((PCI_CFG_SPACE_SIZE - PCI_STD_HEADER_SIZEOF) / PCI_CAP_SIZEOF)
"""

The expression already appears in several places and since those constants
are spec-regulated, the max loops should be safe to be a macro.

At least for standard CAP's case, it's a constant 48.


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
> +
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
>  
> -	/* XXX Can we have to abutting capabilities of the same type? */
> -	while (pos - 1 >= base && vdev->pci_config_map[pos - 1] == cap)
> -		pos--;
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
> @@ -1594,6 +1615,9 @@ static int vfio_cap_init(struct vfio_pci_core_device *vdev)
>  			continue;
>  		}
>  
> +		/* vfio_find_cap_start() reads the header from vconfig */
> +		len = max(len, PCI_CAP_SIZEOF);
> +
>  		/* Sanity check, do we overlap other capabilities? */
>  		for (i = 0; i < len; i++) {
>  			if (likely(map[pos + i] == PCI_CAP_ID_INVALID))
> @@ -1683,6 +1707,8 @@ static int vfio_ecap_init(struct vfio_pci_core_device *vdev)
>  			hidden = true;
>  		}
>  
> +		len = max(len, PCI_CAP_SIZEOF);
> +
>  		for (i = 0; i < len; i++) {
>  			if (likely(map[epos + i] == PCI_CAP_ID_INVALID))
>  				continue;
> @@ -1931,7 +1957,7 @@ ssize_t vfio_pci_config_rw_single(struct vfio_pci_core_device *vdev,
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
> 

Best regards,
Richard Cheng.
