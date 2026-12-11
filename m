Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796958390;
	b=5fnyFZ3XehUEV6ZVfaDwqqlbf9ZunMDNI3H+zzeclR5+tDr+3URh4a9AWP5fTQU8DSaH
	 C2CiDixR3f+rbwEWnMa3NRMoZG4tDmdsB6gN7MsFLtTjKQHbQqtoK7bJ147Dpdfoq9XOT
	 DntA0iZCT5QwaSXK6AG/rATtZkKVT5O663sjIOzhqwQoefpaCo7I41CV+Pt0ytAnKHrJ+
	 2a7pUbGjbJQ6xTJ+Z7JU64lZNleAAP4czjtJpuuOX1W2POaPkIn0ppMPJXSEPHX5L2P91
	 oaozJLuxMvF9uqd2i8R5Uj5DjLecprdZaKJ1aCLh93smqhmfaXwndNDUApLawjyNTOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958390;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=JgXaLznKfEcwSJXjMkCVNnsM5W2etrrD7HSCd763cgo=;
	b=Pv1rEny2a1Ut8yuaYe6e6FrNsKDagz4JLKmcw8iu8HKzCwBFluZUFcOjD0PsHe5xKbq5
	 hsYvmYVvs5jWozjqEf6U9Xxa+QHmGDTo/15gGnV5jOK6Nwlo2aRPbuBJAWdVQ7w4txZRA
	 kLzspaDPEPRJ12uN07Exi/iCUnDVFdKgXBBBNWXT73ZgcruBhYozC6YThohTyRMRIM/oK
	 TeW5T7p40+b9icNX5qtKrnvm8LZaLKvFlmS8EdbxkPPdFmaFYaezvew1ay/Rjcg++WC8m
	 8GUltxvTczRuWRt2UQyt1EaLvd5Ichs+5j7eeDCsk3O6gBJ5l8RcfnJr6JcV+D+gIkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Flq9fSy/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCCDF606A32D;
	Fri, 11 Dec 2026 03:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCCDF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Flq9fSy/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796958390; x=1828494390;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=JgXaLznKfEcwSJXjMkCVNnsM5W2etrrD7HSCd763cgo=;
  b=Flq9fSy/lmrJUawJ+5roWzwA56EMXViJGtjEhOIy7CYUln+gD6vueAJS
   sDzWs3qd5aCsgulgU59nG6qnQW6TUNiS8quqSy6Upl1GSAeVqXjf61Wre
   FUzh2okF8YESEqXS3CCDbXBN/VMMY6DQwB9fDyBT5P08lTXcpJ7JhM30O
   Es7yl5tJrjhqEulkMXyuRm/w58e8G2L7wgFSYSmKxnM9CH+gLfwtlbMit
   9GXCT2KYuXdcTMPsfbc6y6gm2pFm5MzWDaH67gWoF7UP9PKxktU1JyjhR
   3mtT5xpYphNzDzm6nTi965pcfPEJ2MxwtzMm19KjwvMSIbMn7cq7dGOO/
   A==;
X-CSE-ConnectionGUID: MFutSlV9TXGESIPWJL1fRg==
X-CSE-MsgGUID: PlmsDOTiS9+Ek33KmTL2Zw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5955258"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5955258"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:06:21 -0800
X-CSE-ConnectionGUID: Rin64IfLQ1KvdPnJUqaE0w==
X-CSE-MsgGUID: woELXlzAQUePx7lXCBzyQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16303057"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:06:21 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 19:06:19 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 19:06:19 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.40) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 19:06:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YfjG6soiVR8JaHfM7FplryWArt9CzCcfrqBU4ZqE94qp63aMoY1bghqLQOvfpydMotsT6K+rDFs2sEcAOVDOIHDCnNOdv7RE6SFsOB6LktOJdK9NvuBAAJzZYrXPIhijhzg8aeEKIRNsvo7rcPjt/udAWoKljxy2lmPbFD41Kqx2raqMOlUT23Bb0o9tZJANaWnbsYcti0yG/cOPI1FFYD03+RDSGPkHyQM3dwgW1M6H8lil4bTXpYfoOin98HLSFM9VpQv6M1t8+syhAcxuYc4jJ8Guk8pPCh1MPxJbyJzbCV3RFTatBqEBMrMJvrWcIK3igACrFgUx3vy1yV8yCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JgXaLznKfEcwSJXjMkCVNnsM5W2etrrD7HSCd763cgo=;
 b=Q09GOin5/1YMSElx7eUenozSNx74GedFUcip0V+IS1RoF7W+qOfVzyGgz2SnCOHR0yeq6jhvqtRjODOtLKWnwaTDO6Uzg540HVO3ZvNqK5IqBtn2Ql7XkGv+f5RtZ/tU3lf9savWrM/dvSRbiTjW8f6AbGvffL/C22zwgkIsTPVRz4NcN1hwGTHSoC1pLrk1ugFRyfIyWZElFDQrjUWPThDxJUaAg3dyq9Xp5q0E4yi84GBHuECyUyUx1uPQ/RuaFmqSsEi/0DjxxTzK7fzq4O+VzoDdRN9cZOwbzFgXYkX4wOOxniBh/aKNMOTRg2vQlC7eszSJzdEvaWKreLyZ8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by PH0PR11MB7616.namprd11.prod.outlook.com (2603:10b6:510:26d::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 03:06:15 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3%7]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 03:06:15 +0000
Date: Thu, 10 Dec 2026 19:06:11 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Vishal Verma <vishal.l.verma@intel.com>
CC: <nvdimm@lists.linux.dev>, <linux-cxl@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Dave Jiang <dave.jiang@intel.com>, "Vishal
 Verma" <vishal@kernel.org>
Subject: Re: [PATCH 0/2] Update Vishal Verma's maintainer entries and email
Message-ID: <axtoo_qFDkrt2qrI@aschofie-mobl2.lan>
References: <20261208-b4-vishal_maint_update-v1-0-0ec55310424b@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-b4-vishal_maint_update-v1-0-0ec55310424b@intel.com>
X-ClientProxiedBy: MW4PR03CA0190.namprd03.prod.outlook.com
 (2603:10b6:303:b8::15) To DS4PPF0BAC23327.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::9)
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|PH0PR11MB7616:EE_
X-MS-Office365-Filtering-Correlation-Id: 2081662d-94b2-4d3c-5a80-08df5733b81e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|11063799006|56012099006|18002099003|22082099003|261021121427099003|261021123027099003|261028144727099003|10067099003|261009223027099003|261026140227099003|261022105027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: P6Cny3t7BLCqXCJZgRIPLz6swVJLU4KRTZ7rTAagtqE1Kq8CKi31Zmon77zf04NOnTp5jJ49cuZbPqa1lG7PraocfnfbyudI7QdXW08RUI86NbMiLT/qTUoB6/N+ORoLDwyJLyBn8lDkBET4WtExoNluIKCrBXZQjWbOY89LrU7UuzP9e8qMDF5SXU3w7BSLNsUwG23kBNJfTbWUnHupP2vqdo3OZ+MonYRXL0dWsYnx0M4U/43RSYOaApfJntF9OrulT2BZW+foUhrHZjyP9i5xWFqBnyT/qMhk3pM4JMikyU+uOIKA0KAW/Uom6/kRmOBtT2+o/ar8VqtqlAtuBxnPf2Ew7MSMrm4BvwR3uG4QkEnFfapkJazlWrvWO5VQoZC16HcEGdVjZFmjoJ5endMN/dzF4cLac/OkRC5X4vUQKJ7eMCfPhKdEvYuNwcDW0HzOH076EhwbWKiBl2l+Y4hTzwEhzeYOtaWe0qLEoOrc+jV0hNEZoHQig5YgJuQw1INa+9flD/im/JppQCBaxuXlhzecb7q+HMRvZXYIrfDmFDUUVtHpm76IZC+yZ3i5kfE+QdNFK/pgUpbqc6ODtFGENpEP70zhQL3ipH61AyuYKQcgMUroomydeM0Tbdlc
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(11063799006)(56012099006)(18002099003)(22082099003)(261021121427099003)(261021123027099003)(261028144727099003)(10067099003)(261009223027099003)(261026140227099003)(261022105027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?dGvN4aJJ71oRwV9Srq8v+YrWjrk17on4vqjck55Bfapi24LriUjXgfzun2gQ?=
 =?us-ascii?Q?asYJ/o5Y4z7PlHgtTm3KRw6ShxMTW9PFFMt/KgYj4vhRMCHFHDohxSl8p/ZE?=
 =?us-ascii?Q?uopPytaSQw4drnajNbINb7OfFySczEyJFU011N5wwEaL2o+eiz4gYpWQ4LJ2?=
 =?us-ascii?Q?1qUaydlVJSCEpYIBhZ/C9QRM+BvgxO6CLbbdhsgg0hsqeObgQOMpSKA5PT9S?=
 =?us-ascii?Q?YIKa4bWDRQTA7yXzld/ue5+Iu7IgSG0IKcih50jOigyG3yDVbXakjA0tC4Fm?=
 =?us-ascii?Q?Q2B/261CsktmHSJLB2wri67zx2MGuA+9LYhyGPbrj9MK6MkOOiGQOU6ppPD3?=
 =?us-ascii?Q?+pDRNUpIKamvVp4NjixZeluCHMGM6P4AiMVeofxhrxhPKBMmDagIqim+Gg9y?=
 =?us-ascii?Q?3JDWuXAbDC7JwU4Y+qQlXyZ5P1lBQ1wUznOtjYLr9N3Xxrr8pzVu4G7h0aaP?=
 =?us-ascii?Q?e5oUXdzjZoVELTkgaCHePpGrEb8rpoV/1w3GzcNBirDmZWCgJhioo0OIiAMT?=
 =?us-ascii?Q?EFB0D3mjFgI7+nlHKRR988XjGTbZOctbtN5JrST7IHXpfCrSre4ZiJpfkkN3?=
 =?us-ascii?Q?IyctQkBP0oHiqkS/Wjp9vGKeiWcXKCarbUp0jB4W23cHtzIgN/S3mYx6Y9Cg?=
 =?us-ascii?Q?LXjZAbCpVwIytu07g9Swvhy9wdBUXhHyC6K+hJs8GDwWJmi3g1WEvOa+QXIw?=
 =?us-ascii?Q?gg0YnQEgTA/d1blaBn4ghvSEL1/Gtl3wwvt8cPgqdA8rrxKnctG81uwyVIZ5?=
 =?us-ascii?Q?uYsm7uLGwnuLs7GtiXx0ZJKLLYsLcKkT9EG7kTI1b3Za0MIvtAoDSmPbP9/j?=
 =?us-ascii?Q?87fpuZ9SuHFi19SpQdU84lqyvLajXIvxa4uJ8Rphrsqecrs0VB8knxv+YTml?=
 =?us-ascii?Q?LuaDrRtdHypm1/Jqo3fFpqZ+dqqGDtd6/aKeebZVgc11FB3UmJHWSFLRRZzv?=
 =?us-ascii?Q?BhgocqclR/VA2uJ5KToJwNhnIpG6wOp8oYTGp9TM1CnZgz1AKSKDyv6PipUC?=
 =?us-ascii?Q?wOpIxAOSRMX9zT4qLW+byD/s44LA4bSVsXCglaE5XFCceFpORs3CqQbHbtYZ?=
 =?us-ascii?Q?O5GYca1RDzJP0Vd1HN51ISbwfUyJLlmRd/lufyCFVnOruMveTnXyKY9FaLCh?=
 =?us-ascii?Q?rT3t90/AgB7rtPZzwQyievANRf1B9vcuBn6AD5CNUewhd2d5nXqR441S03Pg?=
 =?us-ascii?Q?GaaI1pCxx0NTSkiitIQKdw15bkAnfQq5Jg1qyHOauQplufl1pBRkoLp1XZMx?=
 =?us-ascii?Q?IVwHRpIzlzikePsq8iN8ilblqtPZStEynPH2B4B4Pcedd36RzfLcAl0hcGds?=
 =?us-ascii?Q?vaRUz/g+sNH9rEar7Y4i12WFe0GYl+ph+TfghqFI2HqadHVe/Pzm9dbo4DeY?=
 =?us-ascii?Q?rDRia+izZTBk6iuMNbIKHkNV6e7I3ktnAAGZQD/3zH0lb4B3BWVwwP4fTeRr?=
 =?us-ascii?Q?vmj2igHMeqKF8gLc25G4xWtSxOGJ91r4uWJK1s/GqQGe1X40QyPZePN6Vazt?=
 =?us-ascii?Q?2PfMmChI9Lr6/cDOW1RSLta2r8OdJl2vfZ6gDCDmQvcmnT5uyoRpm5Jj09OX?=
 =?us-ascii?Q?VBGk61k+YIMv/pHf97CZBCvW8zgLNPWpPlH0H1SP0oKr/FeRpttledz1GgS5?=
 =?us-ascii?Q?VdJyYnRj5MjlVcjQU10RztHZ0kGmdPaBne71NIItj1YBsAvUG8puGNgxHFZC?=
 =?us-ascii?Q?xCY+Un38EzQFngjwpUK/WcxfsrjHnKnpCExRMNk401K4P1EookWcnTjQUt1p?=
 =?us-ascii?Q?fEXtQ8JflD5rFz+E0S+4WiVXVgRbmfg=3D?=
X-Exchange-RoutingPolicyChecked: j2KmlDo4XcGYzy4RMgN9Vk2CTJck7JXrlbo++vH3f23lpb7oAn/Q+2vioDvvmBgPhUG4PFhNix5FOlI5+B40bL8faNgZHx0P2q6x+VkKr2MNLOOsOoN/Og4cp+5XEK1TU0JNWT5HtXy1IH4QCN5aN9TJ2lyFz90fVj/wrb1GPor3pN8oGExvqCd2qafjTqy7h6h1oHKIf720nt7gaulConWliFrFB0qtnjqVwan5/OcOA2RbLfC1AXnDpbcOCKdeNLfOlIHnDNUaDYN/fAreMdhWIPeDhU2/oUmqm8cfqiRyCuV2X/W/SBriPazvedJwJTP5L6AYGWeqHyjJWrRsUQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2081662d-94b2-4d3c-5a80-08df5733b81e
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 03:06:15.5620
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NEBnVAPkV8GlDl7Ni75oVOs865VveNMelosPv2JQV3f3jsZZ3grMNNiQXcImS9q0eDs0q2NAjG0HzRZ99rg8SUD4d1ftL3IcWUa5uhFei/o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB7616
X-OriginatorOrg: intel.com

On Tue, Dec 08, 2026 at 02:28:28PM -0700, Vishal Verma wrote:
> My Intel email will stop working soon.
> 
> Update .mailmap to point at my kernel.org address. Move myself from M:
> to R: roles for NVDIMM, DAX, and CXL.
> 
> I expect this can go in via the NVDIMM tree with acks from CXL.

Applied to libnvdimm-for-next:
https://git.kernel.org/nvdimm/nvdimm/c/864407c94f1a
https://git.kernel.org/nvdimm/nvdimm/c/2af19cbcdb3e

Fist my bump, Vishal
-- Alison


> 
> Signed-off-by: Vishal Verma <vishal.l.verma@intel.com>
> ---
> Vishal Verma (2):
>       mailmap: Update Vishal Verma's email address
>       MAINTAINERS: Move Vishal Verma to reviewer for CXL, DAX and LIBNVDIMM
> 
>  .mailmap    |  2 ++
>  MAINTAINERS | 10 +++++-----
>  2 files changed, 7 insertions(+), 5 deletions(-)
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261208-b4-vishal_maint_update-c08da63badbf
> 
> Best regards,
> --  
> Vishal Verma <vishal.l.verma@intel.com>
> 
> 
