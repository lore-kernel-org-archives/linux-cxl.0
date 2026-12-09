Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796845495;
	b=EmmitOswNhJmoKPdcRgCkGrstnUka3McRLEk4UZHLmaqTrwTThk9zjZBKijKn0t+SfUY
	 EZZNsZ6CrGViRh3jnwSjdrDlVO2zUQ04ngcoqAZ7sd25ZYvsct750ydwc4+Tdw31+aSqm
	 jI81x7txMxVSz5bL7e5adCrzprV2qmQW0vpwMabb5IdlyhO+f/AuL42LGUZQNNRfiwKY/
	 R4UJF8GX0xiWqHBMIRzkxRvxc37gIou7Zd8vTm1DSvVm+gR0geClIxj7wU8qRbMlInrdO
	 rHzhnN/VJQ6gIJ8x+fZyYBshAaIHnBpK2JgrYe2lc3mAWGZGkflyyd8HJ+1XM+OURfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845495;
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
	bh=Wue0zH+sfvSca8WnK5cv8t3i36fBE7vqWnQLlxAnDlQ=;
	b=hWjCyPq+D5SdS/jUnQltuT4ng84jrPcTYhosdcV4E0oZEt/ETSV1gcgJPaPiDUQqbouE
	 q5W+abnjhM2sGWMelOKMKnHXsWUFTHcKkg2oW58VkVWJrUdvPufAamKxHp5nuM/aMd9cm
	 /W09BIoII0gBLLAmluNEvvbgAPku18SvhJyFof4PEZnrlKB4/pVBYJh2LIxmY7hb9vuWN
	 J3b8QQEJUEO2RiSK8ymCXXUfgJ6Y3QQ+VyOKaj/un0LTedN1dFDidxyc6C2egO13Ekw9z
	 JT3q6IIs7Bgh2TnELUEJcWCC5VuF/xOF0tmFvutQSQjb5k4zyJFreO6GTC63LxbMfzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nQUYWd73;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.33
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011033.outbound.protection.outlook.com [52.101.52.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8FB6606A31D;
	Wed,  9 Dec 2026 19:44:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8FB6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nQUYWd73
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t/xSi+2D8e0Nbng+VMDm8XSrebZFFDlQAm9akYP7yHQ0SPQ4jKoTBdcAJ1VH2sYxXS/1sjlo4SPQrj+W0Q9bue154RlygQ/+Qdzfq3BBYDDmUtrsUNWWQ3iu+4i52QVRJ6oezCs1HKWxYRoYa88f8wqnb28OTeLLEwkIuypmQceSPDxqcFsJK0gIhryGozM0dkGcXaKSDrG5DycARmN0BciXWEs8LmKZ+Y/EW/wmlt65d2YKeUarm5tSNG+kuIFSl6EkWK1G27iSQt6PPM/hKSuzEw5XdQLBVDXb9tsjJUdPl4GbN8UOCz01Y4gJEJHxKnSMctT2IpuLIU5ONtvrSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Wue0zH+sfvSca8WnK5cv8t3i36fBE7vqWnQLlxAnDlQ=;
 b=ixY1tTfrm+TkeHS92AR545oWfmubcddyoAns4Rv0iz7b+8YTCLliD8Nrq7otWiZHcG6S7Om3gRHeej8lpuib7TPSGiMOfjkXy178yu0sX3RyvrKY/lPn8QpRHQQhIKI9uz1sd7gcUWSp3Kc9zMYKghXXRNGWjp9EpGGMG2zEakzmOR6fPeX+DZ4bzqengQkXcTM0CaiQMOe5TwEgMPBmSBL6vpov0NIKyVTG+hErvK8WkHyLFVq872vf6xPpONJlajaIZ9HI7ml5ESHl0bEjOxwfQLXe/QMfxWoSGXJimUqy9CFI2/PQXe8isM/ORw2/sAV+BxM2q1UVSPwGXdMz3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=intel.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Wue0zH+sfvSca8WnK5cv8t3i36fBE7vqWnQLlxAnDlQ=;
 b=nQUYWd73PgmV//sWL9/hlMaLhQX+rAno8O2+lRg/C/ZEFc/SMZwrZhuuCRahO75ciocKsFcCzAfH8ETqc53pBDqbnaW5eqNTzJxMD7W6Dvl3m462UB2C4+TCJdDkXBxPUafGqC75m1ICo+7h1ghE93U5ZMYz2gsLRNQMJBowzAw=
Received: from PH0PR07CA0036.namprd07.prod.outlook.com (2603:10b6:510:e::11)
 by CY8PR12MB7660.namprd12.prod.outlook.com (2603:10b6:930:84::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 19:44:49 +0000
Received: from SJ1PEPF000026C5.namprd04.prod.outlook.com
 (2603:10b6:510:e:cafe::a0) by PH0PR07CA0036.outlook.office365.com
 (2603:10b6:510:e::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 19:44:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ1PEPF000026C5.mail.protection.outlook.com (10.167.244.102) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:44:48 +0000
Received: from [10.236.184.29] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:44:47 -0600
Message-ID: <684b4d21-f354-41af-af7e-8b7cfc718fe9@amd.com>
Date: Wed, 9 Dec 2026 13:44:46 -0600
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
To: Alison Schofield <alison.schofield@intel.com>
CC: Unsung Lee <unsung0317@gmail.com>, <linux-cxl@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Davidlohr Bueso <dave@stgolabs.net>, Jonathan
 Cameron <jic23@kernel.org>, Dave Jiang <dave.jiang@intel.com>, Vishal Verma
	<vishal.l.verma@intel.com>, Dan Williams <djbw@kernel.org>, Ira Weiny
	<iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>, Richard Cheng
	<icheng@nvidia.com>
References: <20261204135754.639574-1-unsung0317@gmail.com>
 <20261204135754.639574-2-unsung0317@gmail.com>
 <1bcbf436-ba47-444c-998b-ba2ca11af7b1@amd.com>
 <axid1fBEmq_PlXGD@aschofie-mobl2.lan>
Content-Language: en-US
From: "Cheatham, Benjamin" <benjamin.cheatham@amd.com>
In-Reply-To: <axid1fBEmq_PlXGD@aschofie-mobl2.lan>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C5:EE_|CY8PR12MB7660:EE_
X-MS-Office365-Filtering-Correlation-Id: aafc54a3-d43e-4e16-1275-08df562ce29c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|23010399003|376014|7416014|18002099003|22082099003|261102123227099003|56012099006|261021135927099003|261021121427099003|261022075727099003|261026121527099003|10067099003|261009223027099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	a/lnhOvPabMhm+EPpqs4PuoYnEq2TgowFXOWF+MfFTLlVJ2OviCiLOCY/oBGDm85WQc0VZX9KfP64shVxrKM+gknmwQQ3b9io/yQ07GOj0gvIb8FJ0f1TS54L8kINZCONDYegTi6kY8i+4iCLF5NPabqgWEBGKjSA/K/HoR0TRclufXe6s9iqudesCYZL1yvGBBxpmze7Daiklm0nMyq2CMQ3cG6NH2KRLKHdOYZ7RaY8aik5Az31sbVaD6hygtMeW5rcgCL7aqLwqMdApYllpMTG2KBHbYPS6U55hZE5rWhRDYHlL4eIP0NBczZgDYGcjEA+awORDMq5Ub0pYtBr6BoZprSulZ1hIrRnvR0wikH7WmTr7x454eGtMeu6CrVMNo+dgWiQbXp0pmhJiog2X9jww4x+gytuVN6ecWgmHfFPyyEZVNXdx3+e9AMVNd6ONE9XRzf7snuHppxFn3gv9CVomh4flimm7T/np+KPLWLh2Sd59oyydcxwvuaYi11nUs1nEbIOlqiT1GwX1CZVk5CHZmS/mljwpyfz826aFTU9Kx7/MHWphJqGrvh85K5WIlLpQOCD2N0TDAeqofgC+8c8xPhT7/eIZ47EItVlTFCGGV8Xh3yDc7A9cyFDzHxRt/yt+ef15ElZDpVYWP3IUSnVAZ5ltVXfW4P6yGN7qeBn5egDVOOhCBfyIFaNhE29AZ9ObfmeYAvb4/51Ug44g==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(376014)(7416014)(18002099003)(22082099003)(261102123227099003)(56012099006)(261021135927099003)(261021121427099003)(261022075727099003)(261026121527099003)(10067099003)(261009223027099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	/5Q4S1hwCqdGzU+QDWzUuRQ7vurMxLw79ls/o1qwHK0YjzMK/R37iLl8RA7wJxGDV2ki6oiQz/xIlWjgAQ46wjGL84vPyoWl9ISBAoNPSPG4PimMT7XhdK6rChGXTgdK4vJ1f/w9xdWntsH+7TgchN08rEvfEYSGsbhSE4UufF+P/2sCybG5qjwrT9bf7w3LIjuO+mAHJpvkqyMRBnJcoyN6ZUbDCaaRBsRSt7mMnDtLiULiQD6DQNc99k+IwtEsMSsYyuBRAAnljB4qxwkXNr7llmJeIx6OXw+y4lK3+DXWYSsM3ElRuwbyCbZQ931ZVddByyQ2nGk9dP/gc3uaoYs+mg9qgbIRpy2xhl74rhCtNRDT5GMe6VBI6ifekrJ2u82e+dkIbWfVTsbwXmbt1Jp7aeUWsQ9HWw0iNDBwyI53f9Fb8DII0Xw/+YfcVegS
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:44:48.8368
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: aafc54a3-d43e-4e16-1275-08df562ce29c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000026C5.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7660

>> I've run into this bug with some broken firmware on our machines that caused the CXL windows to overlap with region programmed by
>> the firmware (decoder == AUTO). In my case, this wouldn't have prevented a panic. I saw the following call trace:
>>
>>   ...
>>      cxl_endpoint_port_probe()
>> 	discover_region()
>> 	   cxl_add_to_region()
>> 	      match_region_by_range() <--- panics here when HPA is de-referenced
>>
>> I think the check should be added to cxl_add_to_region() as well. I don't think cxl_add_to_region() is on the same call path as
>> the sysfs attributes, so it'll need to be duplicated if it isn't.
> 
> Hi Ben,
> 
> I'm not seeing that path. What kernel was it on?

It was internal kernel based on v7.2, but I checked the latest rc tag to make sure it was still there.

> I am seeing both paths going through the new check...
> 
> create_region_store()  >  __create_region()
> and
> cxl_add_to_region() >  construct_region()  >  __create_region()''

The call trace was right before that construct_region() call, this is what I have:

drivers/cxl/core/region.c:3843:

int cxl_add_to_region(struct cxl_endpoint_decoder *cxled)
{

	...

	/*
	 * Ensure that, if multiple threads race to construct_region()
	 * for the HPA range, one does the construction and the others
	 * add to that.
	 */
	guard(mutex)(&cxlrd->regions_lock);
	struct cxl_region *cxlr __free(put_cxl_region) =
		cxl_find_region_by_range(cxlrd, &ctx.hpa_range); <------ This call causes a crash
	if (!cxlr)
		cxlr = construct_region(cxlrd, &ctx);


	...

Looks like I skipped some functions in that trace above, so the actual path would be:
	cxl_endpoint_port_probe()
	  discover_region()
	    cxl_add_to_region()
	      cxl_find_region_by_range()
	        match_region_by_range()
		  spa_maps_hpa() // derefs @range (HPA resource) which is NULL
> 
> Probably need full oops and /proc/iomem from that machine.
> 

I don't have it on hand and it was a machine from a separate team, but I may be able to find logs
if needed.

Thanks,
Ben

> This looked good to me, but I'll hold off on tagging til we understand
> what you are seeing.
> 
> 
> -- Alison
> 
> 
>>
>> Thanks,
>> Ben
>>
>>>  		return ERR_PTR(-ENXIO);
>>>  
>>>  	switch (mode) {
>>
>>

