Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796935292;
	b=12ks1PqzqA2qRyge9q98MSGFs5R87iSn0Lfrg+hkUfPiAwDRVb6Kq694I/vODHiZH+nT
	 Pib/4pn2pGKMO8O6yeAV5vxA9S7/hyfKE7tDI//UXmD2H3hIt1eKQbp9CEiXrJQSIS9Ff
	 ma+hQpucrP0QNbTsQkxcwPYeQBto/IVf71F9glW1Rh4Yc1D45xJ+uJZJJBi95kKOJ4Ta3
	 FF4PPAv5u62pBAMW6F/VrgRHsOG56lX/PaLkRNkdYzRKIwPRwxNWLd+arIZejPkNdaDX9
	 R9pJtD+Fk4J4tz+kJ7B88acswtEikeFBbG0d0dOLSZ4l3W3Kk3x3rszyq1QgWyZeEOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935292;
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
	bh=4ti2QFj9PPDs8h9mAr0sceY0CyoGgkaQ14ZTfcw9Kak=;
	b=WCpKR4ALaJE+aeKE/0e10pP63oR9P8iY0in2wt7F6bna2ZyNNRR2utIMEXSw7k33Ww2J
	 QUZnvlxTIfz19VrzYWsY+lh9AKk24XJta7QajS6JV3I9Trv8GBpQUlj36r87sQ+UzT3E5
	 0/dxqrgakjKp+odkI6T9J+dc7naxouDR022degf7DwKuvXYkwA1ef1FVlAsk7MqrJL5X6
	 68cefhs1CvmXq/j6Q4kh4FgsVV03CFyfCQVVPCFuRRR4opGU6WFrPM8QwUvl0Rb49eTqt
	 /GioUa77CUcg5+LP1m5ccvm/FhcOYysIv4BRZ+1sGl3pfiDcnQjTUtBK+PqbqC7/+Qw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mArQ+zHj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.18
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010018.outbound.protection.outlook.com [52.101.61.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99889606A336;
	Thu, 10 Dec 2026 20:41:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99889606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mArQ+zHj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yGnpW2/Ye/ZaTgn8hAD5KvDLhtL6ynUqvmi3eK1K9PxyP9n3d1ieqJ8M5d53Hqz/Vq7RFydwgVN5lFyywT1dH/oVltMlqRdwYU1yXjZ+/2WALsxeauQgLTdkTlqvbS+WfHJ0sN4U9sl88anFbPaYtCrJz9CtXjx/ebp0dvZza3VglvtJatUpqk9O8kAvjOTYeHinzJhICr4Fl7+CieSpJ7R8mCGinztMBxs8wq5By9gj49w8zgy77qvKcaW4J3ufZeY932LxNmi9aGrUWOzg+Kr4dDKjz2prbzqxDe7Pg8pN+PMSgLNhmL1jvLJsHh2nStSFlJi8SVxT23mWUYBmZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4ti2QFj9PPDs8h9mAr0sceY0CyoGgkaQ14ZTfcw9Kak=;
 b=mlfkj+kbFEn+fVz1E0KDur/upR6SAx6AGs3atgE/S4fIemnGH/treDLGYYTzZ9FnuJ2LrA3nDl3rRRnxNtc0D6GqDRL09thUj5WO6QG+RMpOe5d87dtkTp9TWJsZd5eP4WC9HHc7szd3/ftAEmIjUJP/DBTEQiPqbLTU3y2tCUd96TaIrzGlCmiahjfAMYp0K+1556Vm20gmaivbQMTO2Q+d3Qx/LG6thS386agGPxJsli/gyAMOgC8i+yJ2zvv4bwGVwnjceSFy0MPLE5nuYcZT5ceTOFyXTSqIV5cpQTPu8pBTvmPpULXaw0nTxXKZbJx84wYqMM3rl8QBVIt6DA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=intel.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4ti2QFj9PPDs8h9mAr0sceY0CyoGgkaQ14ZTfcw9Kak=;
 b=mArQ+zHjWOkXSLFN4tgguKa48GVqT4AEOlzj+qgADF5u7e/6k4lDksBOHnS9SKsIaWVSIMagxAAZR+/7zGfXRP02Ns23H3IIph0RyBX1UVjr5ZByF5brVmBLF/1h33iXdZILe8AzPzHlfSx0QB5eTuBDQ7cf+Oxqxmpvb4zoa8E=
Received: from IA1P220CA0001.NAMP220.PROD.OUTLOOK.COM (2603:10b6:208:461::15)
 by DS0PR12MB8415.namprd12.prod.outlook.com (2603:10b6:8:fc::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 20:41:25 +0000
Received: from IA0PEPF00000039.namprd03.prod.outlook.com
 (2603:10b6:208:461:cafe::75) by IA1P220CA0001.outlook.office365.com
 (2603:10b6:208:461::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 20:41:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 IA0PEPF00000039.mail.protection.outlook.com (10.167.249.70) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 20:41:24 +0000
Received: from [10.236.184.29] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 14:41:23 -0600
Message-ID: <75af4dcb-389e-4cee-a17a-6da2ada976a0@amd.com>
Date: Thu, 10 Dec 2026 14:41:22 -0600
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
 <684b4d21-f354-41af-af7e-8b7cfc718fe9@amd.com>
 <axoSaxK3Dpq6QcTU@aschofie-mobl2.lan>
Content-Language: en-US
From: "Cheatham, Benjamin" <benjamin.cheatham@amd.com>
In-Reply-To: <axoSaxK3Dpq6QcTU@aschofie-mobl2.lan>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb08.amd.com
 (10.181.42.217)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF00000039:EE_|DS0PR12MB8415:EE_
X-MS-Office365-Filtering-Correlation-Id: 4e96231f-da6d-4fc3-2cfa-08df56fdf515
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|23010399003|82310400026|36860700016|1800799024|376014|10067099003|261028144727099003|261026121527099003|261021121427099003|56012099006|261022105027099003|261022075727099003|261009223027099003|261021135927099003|261102123227099003|261026140227099003|22082099003|18002099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	5E6mAKFMhJL81FOZhGqKBrxq+jMaLV38zGoNf/mPbsb5PEl4osTrcfSfcBjf3JiYY7mRCMePFOJnAcOj7Z7lUFjWjHAXv6/lTW6b/2rNFYgZvsYG6XHe935GkEeDPT2L0MOyJ4Y39Iaxr8E4nG4zcOmqYdaqnRSJgxqwx00C9hMpKe6jl5r5YgKtw018xAoZUHhO8vMIGf8yRpwdn47fNmR3xuFnMqPZpxKm8Q5Qy1rmYRu40S9VZAnV73orS1WS/Pr329fcmABFGWMkKDO/8lFoe9DfhETz/Frn5f/i3TEExUf+2fzAYZ0nrLLKksND/Spp38mI3pLnkGuMud4LKhE4iDQ4upeVCWqgNORKBz3wbGtjF7thhEuuBarrRbToLYMpSno4RiEswOEEAdYorUTqfF98TJsLCB5qcwegoQmzHA7eiPlKWjnQ0lD3X24VnL7WxAx44iRhv9MnwnhAQ44gYuHdtNgYRj2m/MeUZ7KPDma0OFjc4H1lsoz4lmXLDVks3qdsw5YagMOQe4JPJV222FwCUCmStdYs8LSyLxBHG9rkn8sr1Vc+xFwCX74ANxto0k6bXpRUnv64T03IhJQJhx8oECZWpuj6BRearTTghSoJtJ1XqC8LAr/XeldDWFZLFzqFWOsgs3DqRDZFNhbd2NgG7oy3pRZM+1JDH6QxkXGsdFDV2gbv9NSsPHkEh9g+PfgyLagErQoGXgMvfA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(10067099003)(261028144727099003)(261026121527099003)(261021121427099003)(56012099006)(261022105027099003)(261022075727099003)(261009223027099003)(261021135927099003)(261102123227099003)(261026140227099003)(22082099003)(18002099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	a4OI6SCHsIwccHuzZzZV3xFZBvfbwE52mhkx/M1Bg1WMEe6hiQwnTqS72jctC/EzH8cdoZfybVoFpd5m3hPGVsfU37MFxcwt3og+ZLOEFK+9bG5UUnndMvDKwCDaemd+A/Zghegdmly3xr5D0A/dm60tHIRbWQjmrrMawroCNuvno4XSxvgX3fES/MI/Dh4r3mwLTGBqBgFJpBB/34HMibiKitDHf0MPSvLTPmnCHeFLyW01EueRR4W8HTdP+r8lvz2Lwgnu6UPOODXdbwuYGy5Ctmhu7vvYyy0kf3xhOJduYpCSvGBd48IvCdS/kYtUnWC77OXvpHjwYNuy30aTstrEMKBp0O6f7wKpbODgpoy8Kda/lmnhs/P8yQY+u4vv27xvlQi6ClUKSqJJ6ZQu4wmSJoDBbuvJE580M7l+hPonz4hLL2qCMh5NIE8CoFis
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 20:41:24.7970
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4e96231f-da6d-4fc3-2cfa-08df56fdf515
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	IA0PEPF00000039.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8415

On 12/9/2026 8:46 PM, Alison Schofield wrote:
> On Wed, Dec 09, 2026 at 01:44:46PM -0600, Cheatham, Benjamin wrote:
>>>> I've run into this bug with some broken firmware on our machines that caused the CXL windows to overlap with region programmed by
>>>> the firmware (decoder == AUTO). In my case, this wouldn't have prevented a panic. I saw the following call trace:
>>>>
>>>>   ...
>>>>      cxl_endpoint_port_probe()
>>>> 	discover_region()
>>>> 	   cxl_add_to_region()
>>>> 	      match_region_by_range() <--- panics here when HPA is de-referenced
>>>>
>>>> I think the check should be added to cxl_add_to_region() as well. I don't think cxl_add_to_region() is on the same call path as
>>>> the sysfs attributes, so it'll need to be duplicated if it isn't.
>>>
>>> Hi Ben,
>>>
>>> I'm not seeing that path. What kernel was it on?
>>
>> It was internal kernel based on v7.2, but I checked the latest rc tag to make sure it was still there.
>>
>>> I am seeing both paths going through the new check...
>>>
>>> create_region_store()  >  __create_region()
>>> and
>>> cxl_add_to_region() >  construct_region()  >  __create_region()''
>>
>> The call trace was right before that construct_region() call, this is what I have:
>>
>> drivers/cxl/core/region.c:3843:
>>
>> int cxl_add_to_region(struct cxl_endpoint_decoder *cxled)
>> {
>>
>> 	...
>>
>> 	/*
>> 	 * Ensure that, if multiple threads race to construct_region()
>> 	 * for the HPA range, one does the construction and the others
>> 	 * add to that.
>> 	 */
>> 	guard(mutex)(&cxlrd->regions_lock);
>> 	struct cxl_region *cxlr __free(put_cxl_region) =
>> 		cxl_find_region_by_range(cxlrd, &ctx.hpa_range); <------ This call causes a crash
>> 	if (!cxlr)
>> 		cxlr = construct_region(cxlrd, &ctx);
>>
>>
>> 	...
>>
>> Looks like I skipped some functions in that trace above, so the actual path would be:
>> 	cxl_endpoint_port_probe()
>> 	  discover_region()
>> 	    cxl_add_to_region()
>> 	      cxl_find_region_by_range()
>> 	        match_region_by_range()
>> 		  spa_maps_hpa() // derefs @range (HPA resource) which is NULL
>>>
>>> Probably need full oops and /proc/iomem from that machine.
>>>
>>
>> I don't have it on hand and it was a machine from a separate team, but I may be able to find logs
>> if needed.
> 
> Thanks, Ben. If you can find the original oops, could you share the RIP line and
> call trace? I’d like to see if the oops was in insert_resource() or __insert_resource().
> 

I found a portion from a comment in the ticket and it was in __insert_resource(). There's maybe 50 logs
attached to that ticket so finding the original one might be a waste of time because...

> In the lookup path, spa_maps_hpa() gets &ctx.hpa_range and checks p->res for
> NULL before dereferencing it. If the lookup finds no region, construct_region()
> can reach insert_resource(cxlrd->res, res) with a NULL cxlrd->res. The construction
> helpers can be inlined into cxl_add_to_region(), which would explain why construct_region()
> might be missing from the trace.
> 

... I missed that spa_maps_hpa() doesn't deref the hpa_range if there's no region yet. I'm willing to
bet some of the full path was inlined and I didn't realize it so that's what was probably throwing
me off.
> I checked v7.4-rc6 and cxl/next. The only consumers of cxlrd->res are alloc_hpa(),
> __construct_region(), and cxl_extended_linear_cache_resize(). All three require a region
> created through __create_region(), so the v2 check there covers both sysfs creation and
> auto-assembly.
> 

Ok, so the fix should be fine as-is. I'm fine with that, sorry for creating some extra work there :/.

@Unsung feel free to add:

Reviewed-by: Ben Cheatham <benjamin.cheatham@amd.com>

to the next revision of this patch.

Thanks,
Ben
