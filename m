Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796771201;
	b=L0upV/h91ehflnn9ROJixRqWPmff50C2hK47yqiyxFtIHEUWDIe3HwU/jefOP2qawHrt
	 nrBnBGNKwCsX4EuO1T9bGrXAdQm6bZmxQbhYd1GKGq68LS0iNyjsnbh8uw+L870YS/oBd
	 HRUz+JYkiRoKeJcO9cmMkeVJOnFL4WbD0ez6ySyDXwhu/84iQ+qX+tRysrgKNmyG7s/cM
	 h3VgRatKFZQyJL8Tf1zXzmyJ9L7gDOaQjHIPn2Oow3mmBrPlm4nEUOoStUvHuxo/3UXWm
	 L0CkMnpxvxgatLFH/EaKKNYBYbHvgT1XX+7gAmPNzPZAFDJE9ZqSrwcVZvGe9eZSOsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771201;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=MYfQ+MppgQd4xwIF47ANTtZPkoZm4WdTY9QIvg6qMl8=;
	b=5XPcMrXLHeH0ORpZlrZ87nW6zH0heEhbcLbRIDDLkfn3pY6h5KQcwzIzs9nh4uFBBoNT
	 nrtPtPhx0Sebl/zVQr3rv/Bauoi7Zn5+F15ZfyMkNwUXkQvwQz2UKz53ZUpUaVh81YYRu
	 vaZmbCDh0oEWorG8PgRA/u+SGSxZHCtfIBkTG4Zcmynx4ve0BA/81lQ9ONfFr5Cqg3bKm
	 zUYcyGc8ampmhahpPBCRN4j9F3pkreP2zQifJ5vDHL8xJLhar0f9TpEalBzOCoRcTsOF2
	 yk4OmttOPbda7U2FgBK4gzehjg/YUk0nBFV0hUgXK9BU7u0y8Fp+20nrRycFWLIO5vg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="zC0uOYN/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.13
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010013.outbound.protection.outlook.com [52.101.61.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A6A606A32D;
	Tue,  8 Dec 2026 23:06:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1A6A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zC0uOYN/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cENc72aLe5TCSL7Xz8kJtvmlrFSmmH08R/CW3hFFPVDXQN86zgXaXkkEuKk4CHevF31sRNCzvKTTcvPAc4heVP6WCK7kJSGjf31sekxxXbpIISNQm4eSBEBb+R3j7/489yXmu0QPGg4OywtWjOweq0XCZco/OiWyLUEbNqhjCoMVyTMccIGw35KFvAYTF22Q7dIqt22TU6Bom3pvhGaPcFew97GXCJq7LgXGFeRM7pCjV8guBM84mOhH1AbYW9rY00SjKy4Y5l/+pvIh2NoWpK4FBAwfkNvNekBoaJbWP6YLa0PPbFZigRgIY0MU4+uLD0+1jwOU5D4u3euZleYsyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MYfQ+MppgQd4xwIF47ANTtZPkoZm4WdTY9QIvg6qMl8=;
 b=DR9I+wvwChJX7r9vsThv1lQSHsP0eLHWTJGj8Zrqbh2Nnw2rnb924cA/Hu5BZGyxylRBMv8YdOA5yz5cItev717Tmfh31E0l1IpAoYMW95/mkboQz9UbO6xALeXwl+AGYpoVqZMwrJoPwMOHipAk3aY3wAMstOfLSWUMWgculFIhN1JuvxnPxQpn6V9Ixq9g0HkZTQnTvvkOxNouSWNTFUGsWBh/AAjElBeNvjtrolfNMT6ORJSt8wGKeUjxwjtyrhi7WOyLrO1sBNXaUFsqyJkBEsJwKQcDqTktLovz1/fB/0/wa2jV3DX8fCuTgjYU6AUq2GWd1usxaDSywfhwMw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MYfQ+MppgQd4xwIF47ANTtZPkoZm4WdTY9QIvg6qMl8=;
 b=zC0uOYN/EzDV6XOEWqDI0+1YNS+/NUiM+Q+m8xhLWVrIzbC5orhv/3QW/Tjck3JpnwduVEt6MGTx4CJUiXdZYl40FJfxg7lhONqpoUSarrqFecOMScsqeookBLzt/H42YapFABFbS23dbdCQriq16T5lB5FSMQ7hcq/JV++Smjk=
Received: from PH8P221CA0006.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:2d8::23)
 by BL1PR12MB5922.namprd12.prod.outlook.com (2603:10b6:208:399::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 23:06:30 +0000
Received: from SJ1PEPF000037B5.namprd05.prod.outlook.com
 (2603:10b6:510:2d8:cafe::71) by PH8P221CA0006.outlook.office365.com
 (2603:10b6:510:2d8::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 23:06:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ1PEPF000037B5.mail.protection.outlook.com (10.167.244.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 23:06:29 +0000
Received: from [10.236.184.29] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 17:06:28 -0600
Message-ID: <1bcbf436-ba47-444c-998b-ba2ca11af7b1@amd.com>
Date: Tue, 8 Dec 2026 17:06:27 -0600
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] cxl/region: Fail region creation for a root
 decoder without a CXL window
To: Unsung Lee <unsung0317@gmail.com>, <linux-cxl@vger.kernel.org>
CC: <linux-kernel@vger.kernel.org>, Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Cameron <jic23@kernel.org>, Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>, Vishal Verma
	<vishal.l.verma@intel.com>, Dan Williams <djbw@kernel.org>, Ira Weiny
	<iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>, Richard Cheng
	<icheng@nvidia.com>
References: <20261204135754.639574-1-unsung0317@gmail.com>
 <20261204135754.639574-2-unsung0317@gmail.com>
Content-Language: en-US
From: "Cheatham, Benjamin" <benjamin.cheatham@amd.com>
In-Reply-To: <20261204135754.639574-2-unsung0317@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B5:EE_|BL1PR12MB5922:EE_
X-MS-Office365-Filtering-Correlation-Id: f3b29337-2152-49b4-3769-08df557fe4e1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|23010399003|376014|36860700016|82310400026|261022105027099003|10067099003|56012099006|261028144727099003|261009223027099003|261021135927099003|261022075727099003|261026140227099003|261026121527099003|22082099003|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	q0lE5t7PG3f231lQAD+igXXvjq5EzgDCDA+VeMiX5m8Fd0x7vpjGNzn4Wad8PahhEcdcRIYp8FV7oV4UY/+5SyU5dBKUa1NRknqx3MklIy1rXrsvLjalph7TFp7F022yOU0Sq/d4BiMuKEH0uLvu+Sl1zFmkGR7SY23VTGUU0EoJ7h9wjp/ixo/O1+u8dCJecCCbmUfI2MOWoGSjVmOy01zjMMsc7QITOhmsCATSbT0e/yMf3Q7ybPX68Jos9T1Tn35v6cqR8z+4YhAkJhdk+BiyykT1xoA8aZXqc9Opllu5bpzog+V8+Dn4nxUuD+ic8AUa/ZiFXnbfE+ivQbyUGGE2yfXTK0siTQKohrj7/oe64W+U3Xp2cvQNDv8uaSfwhvKEtifA59go+grjyiRuwCEtilg+ogumSPZzsiTPnehL1KSoSJ0BY6B+jwkZs1lTgpYNh71HTznX8Rx42OUoC14d8M/DHY02WJddZ3jxR+6Gi7ER6mLq/f06xNlZ8yQW5OrLJ45KznOZu07UKBPCVY99guusy4f1AfZ/H63TN+D0bL+ryPIhVDl94O3KeqqHnblr+tjEhrcjQzjXTSXO+K8rDf/SdI/3K6ws3ObRqBdG0tkmPwSY/83KUqPxok/uEO0rcE+ys9Du/5QKjAIGdoL3mpHBmUbYXfjuLlp/xXZMPiZjTdFmabz3AP5Gq6+K+PUHiBUDmYlYDy2taQqQXw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(23010399003)(376014)(36860700016)(82310400026)(261022105027099003)(10067099003)(56012099006)(261028144727099003)(261009223027099003)(261021135927099003)(261022075727099003)(261026140227099003)(261026121527099003)(22082099003)(18002099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	jQ5zoH5VBOXiR8Zwf4yP37Bdt9SBY1Q7zSm01q4d4TT/haJc8BP3ldPcCPn1/pzY6vczgNYB+WMwOUcURRh0TngaIbAC5jVOa4A4NOwD8d7lpar42KtCalxjbCR4z49dc+ruOgKDt5cxT1Qxp5R7INZZOxmnJZqbNesXPoYL5o/4p/MuU7uRjOapJDu/wJcMxwC9OAAKEPUooB5NKFdQ0NWZ+ogOZuQkLAT6oLTsYl4RDvicAfBRXNGLxgmgeqQs/a8h5GzI6Sy282ZxcnWr+G8MpGVWUlUI8KzgUqSTqFmAUWE1ZsFZAZsXQEB1ygL1k0SSwGhsi5DtO1pdETSSWpYCcBf/lggfKFdpc6NsRUbf0ATQUooXZTnNQ1j9Y8+TUpsE/81U8GCMYLd0JX41l0tSw5skJ4+y7pwr4CaKEEw+TiLsLtY7Vq2yP5BqRYuq
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 23:06:29.7983
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f3b29337-2152-49b4-3769-08df557fe4e1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037B5.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5922

On 12/4/2026 7:57 AM, Unsung Lee wrote:
> A resource overlap can leave a root decoder registered without a usable
> CXL window. Setting a region's size under that decoder then dereferences
> NULL with resource_lock held, which can stall other resource tree users.
> 
> Both the sysfs and the auto-assembly paths create regions through
> __create_region(). Reject region creation there with -ENXIO, before
> either path can use the missing resource, and log the unpaired root
> decoder with its HPA range in pair_cxl_resource().
> 
> The oops was reproduced with cxl_test in a QEMU guest whose 64-bit PCI
> MMIO window overlaps the cxl_test mock windows. The same state can
> arise when a firmware System RAM range starts inside one CXL window and
> extends into the next; that case and the auto-assembly path are from
> code inspection.
> 
> Fixes: 23a22cd1c98b ("cxl/region: Allocate HPA capacity to regions")
> Signed-off-by: Unsung Lee <unsung0317@gmail.com>
> ---

[snip]

> 
> diff --git a/drivers/cxl/acpi.c b/drivers/cxl/acpi.c
> index 666452c04c..13609e2e98 100644
> --- a/drivers/cxl/acpi.c
> +++ b/drivers/cxl/acpi.c
> @@ -898,6 +898,13 @@ static int pair_cxl_resource(struct device *dev, void *data)
>  		}
>  	}
>  
> +	if (!p) {
> +		struct cxl_decoder *cxld = &to_cxl_root_decoder(dev)->cxlsd.cxld;
> +
> +		dev_dbg(dev, "no CXL window covers HPA range %#llx-%#llx\n",
> +			cxld->hpa_range.start, cxld->hpa_range.end);
> +	}
> +
>  	return 0;
>  }
>  
> diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
> index 7573cd115e..4a1386ffa4 100644
> --- a/drivers/cxl/core/region.c
> +++ b/drivers/cxl/core/region.c
> @@ -3106,7 +3106,7 @@ static struct cxl_region *__create_region(struct cxl_root_decoder *cxlrd,
>  {
>  	int rc;
>  
> -	if (cxlrd->dead)
> +	if (cxlrd->dead || !cxlrd->res)

I've run into this bug with some broken firmware on our machines that caused the CXL windows to overlap with region programmed by
the firmware (decoder == AUTO). In my case, this wouldn't have prevented a panic. I saw the following call trace:

  ...
     cxl_endpoint_port_probe()
	discover_region()
	   cxl_add_to_region()
	      match_region_by_range() <--- panics here when HPA is de-referenced

I think the check should be added to cxl_add_to_region() as well. I don't think cxl_add_to_region() is on the same call path as
the sysfs attributes, so it'll need to be duplicated if it isn't.

Thanks,
Ben

>  		return ERR_PTR(-ENXIO);
>  
>  	switch (mode) {

