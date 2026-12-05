Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796432572;
	b=kfaudg2nReFwJ2YzdSl5/fUxDInt/F3x+l8/YZkC1R4cM6QlFjxAcW/GApJct19RBkWD
	 AX++mcrsv9we8QbgTzT7JQJAPmMIE/XlpC58Ilq4PQGcGeH9CbcWRrrgCXIqHeKpI9dG/
	 DBcx13rSq2/lWiNVo+xkscqYZR1TUW5ZbbwoeCIXBpJsiCr+OVINd2ZWe7FJKEy7/nATo
	 XP5CLCcN8FD03yY6ZR0BdRetGdId9S/6eIg9iBi8hKagMW18FXCI5kpX8QPZoQkVPUvLd
	 H0fW7rfbhTlgQ0+Lfhtv1BxjOCEr+FQ07hUJDBqTCHKwaQ7fmQLm2C6+IPVcksJ0pGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796432572;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=OdM2uIq3cGuu+SfJ193UkW9illUHNlz/O8ZcJQKdm0A=;
	b=kpRRxFCsCRKBTARQ43xoFnUhQGr36uIUb+uXqm/1QexzqMYprX24pi4Si9LcVJgLHg47
	 mpjnHGm8n+hzAsoez3OzdQH3uv2O4AX+gKB/5eyI4nY1ncTuEAMlqSsogz5SitW3597Ko
	 jKMWZscx2xroh2pQ+1TVHc3FjfstcsZDEPacsKrdWYEvPDHIFVssYj9Yv/l0DQbLZdDAf
	 EqAMeDCscBCzwAUG3ILC1StesucBSQrGvqEVw4y0BBXs4qIh8VX7su0LNt0uuJkXPnI+P
	 5mUEYojlzyED0BEzKOZdJ2AAQLmjnx2URSKImEREsnPd3QM4Hv5sYRcI/TO5bQ/N6aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d18rAg8O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 582DD606A322
	for <linux-cxl@vger.kernel.org>; Sat,  5 Dec 2026 01:02:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 582DD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d18rAg8O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796432572; x=1827968572;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=OdM2uIq3cGuu+SfJ193UkW9illUHNlz/O8ZcJQKdm0A=;
  b=d18rAg8OCSWzagT/cLhNsd3Lcwxbgv8VWv/xxS9JRbCGlctQ5HxpMbvT
   HTUt7GQBg1f/ajepN13fvtq92oELFFYuikqMZYt5zdFUp0tItRK2hI3fk
   lGGSMzAvzFA8t1VX9owFB8h8KjOngtSkGrEeB6/zwi2doe5IkTDHs2dyp
   3cpCd3FYcaTHLQhtU38fkPI4qYvu+ip2Yju8obU0Z+jCmvULLGI/BehaH
   lR7kg94uNnvJ02+DsI9mMgsrmTOOLjZY8IN3ngFeRnxDZRKWEs/3gVcmc
   sPsr2XlzQGL8PwVItPRB1OeCrsisrg+C8OogMCDwy3jY8Xr2/yvrLWg7O
   w==;
X-CSE-ConnectionGUID: sXIuACzmQcizwJlipD59HA==
X-CSE-MsgGUID: bCzEcJIcStud0aD3nJI8Aw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5440648"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5440648"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 17:02:51 -0800
X-CSE-ConnectionGUID: 8Mh+IOB0RGCeM32khk4nHg==
X-CSE-MsgGUID: WZPneXvGRe62S2FDwBZJEg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14251921"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 17:02:50 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 17:02:50 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 17:02:50 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.54) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 17:02:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mdgwtAD7934sW9ce+pCtkMu7EqUSPtJhkCS/tUFNSEJf+hd+M8QcgnRQqoaSPie4izm+PGkJSBNpKWKQD0mIlDZxzjf/UAR3OQz0ehG6n7cRJYeAmC6q9ZlKyZ3Q9dcbYry5tdeZWi9IVH/LfVlNKYY1ruKQgpeo0dAKwcjSm+9jI3j2IoMcWw0xn0Nf5/92h0BBIDxlL/1MvNueEdCDLr03NBiLPOxglEunXmbv3fmBDHlOE/W20V9hOLw6gO1TW83QeXDNjBK2yHCCx7S/AX2cy3x2QQ5/4kY6ZaJxRHg1kBbQB+4UGPNuXOvQmCvJaEIqMVUah8aW9lfjYLgHMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OdM2uIq3cGuu+SfJ193UkW9illUHNlz/O8ZcJQKdm0A=;
 b=BL1C5eYDXde4dlS+eJzRTp90h+K8E098Ks9iQSMxV9zuCoGCZ6tUksyrYraShUheNGhrv34yhh7CEWTmjsKKGvLrtk31zKOKp2S8iMesFT8hwTgpVutsfWNGvvQJG9HKORy9w5hgq09A3/ffMG6D3+AXA+sU5Tv3mFFJjpeBgTIKx3+I7uGEbGnEqgtfQgLVRA7sDSQSOqVnDt1Bgu5hIinLPPD7692tH2V4Cpd9OhCxiIDVQaJTJ9JkReREdhELVSp6ISJLRa8BYYVraxCBGwIKt8qmK8ywsJXQUiJdSqKHyUKuQXhptynVz7dOCweOOLe/JXsF9lGBNyA5Dpd36g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by SA0PR11MB4768.namprd11.prod.outlook.com (2603:10b6:806:71::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 01:02:47 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7%6]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 01:02:47 +0000
Date: Fri, 4 Dec 2026 17:02:38 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Davidlohr Bueso <dave@stgolabs.net>
CC: <dave.jiang@intel.com>, <jic23@kernel.org>, <ming.li@zohomail.com>,
	<icheng@nvidia.com>, <benjamin.cheatham@amd.com>, <unsung0317@gmail.com>,
	<linux-cxl@vger.kernel.org>
Subject: Re: [PATCH v2 03/10] cxl/mbox: Track background commands from CEL
Message-ID: <axNirsa5HHppNbm_@aschofie-mobl2.lan>
References: <20261202154404.4016305-1-dave@stgolabs.net>
 <20261202154404.4016305-4-dave@stgolabs.net>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261202154404.4016305-4-dave@stgolabs.net>
X-ClientProxiedBy: MW4PR03CA0125.namprd03.prod.outlook.com
 (2603:10b6:303:8c::10) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|SA0PR11MB4768:EE_
X-MS-Office365-Filtering-Correlation-Id: 08dfcb9e-c94b-48b2-e7c9-08df526b7a1c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|11063799006|5023799004|4143699003|6133799003|261009223327099003|261009220027099003|261009223027099003|261009221227099003|261009221727099003|3023799007|22082099003|18002099003|10067099003|56012099006|261022075727099003|261028144727099003|261021121427099003|261102123227099003|261026121527099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: 5KUGxcHUyGe6uAV7yo7JRtQjLOAxTmWKUKh+4lRIFtxAhfgqygYChvee0tgGPpSFguvR2o0CcIorc0vJIrHdmrWry4rEYtBTI46yV35MOlcUwymDkNY3NpZ0gFRDiBH4k39u4LaGML613XzIz2f13DPLkYIEWd8DkrbdoCHm+m7kmzwnKnWHk03ZQR3VKQp/J/FtJJ/wo5KZc5pfGziA4hCprKqS827T0jcK5dHnbpTc3ee5fdXwQGI5ymi15uK91VfNMpfsUjH+cUqGSHWLMDBj+9khQYZ6eRPvibHBlvc2J8jZV88m/H1iMnTukYfKhWK4aq5E9nkHGoszDGXBIf3uVE8QefHOefTKqsHTknfmOnL9b1C6SUNBZNTUx1D22W2jlIiab2eEh1q+Lf6QdFJkHDfzhNIq2k34KiPxkN1qDjqVrJFcSoHwZHykCp97R66Fbdey5Xu2OczpxBsuyG2o/39l7z/yWhzIMwSTXU9IgdRe+Qle7yS4XuvUQC3i24oc/h04TSP/EVGGs4eY5O2lnFRHc7m2xjHRY1P/hkrd5+VdAyLGbt3Hq2lZ2u8GG2ejBPBl3EWFNoY6HrT+P/CRboanc6qOXNg8sYAcivhfrGurZYsBVKGzEaS3Ihg3Ov4eT8j0UjNBjo1tIUBXv/n3G6EP+++LYo1h/605gQQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(5023799004)(4143699003)(6133799003)(261009223327099003)(261009220027099003)(261009223027099003)(261009221227099003)(261009221727099003)(3023799007)(22082099003)(18002099003)(10067099003)(56012099006)(261022075727099003)(261028144727099003)(261021121427099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UmZHRnVCRFdCdkVDdFB5Sys4aDlrQ3FDZ1RSZVdIblBjTXRQY1Y0TnJNMTdo?=
 =?utf-8?B?VlRXSW9KbmVZenpNRE0xYitqLzVGQjR3QjlRRnEwdkluUFVQWnpCeWVZUFV2?=
 =?utf-8?B?NGRESzRvSVZjYzluTmlVd2MxUjZWaG9CL0JpTk0zYUQ5Y1ZabXNCenlVUHR5?=
 =?utf-8?B?MFZ2NHR3Tm1odmlPWXlNaGxaaXFTTkdHTnNDNW43Mms1SURxaTR4VEo4MkxW?=
 =?utf-8?B?Q2J4V2hEV2twQnU3MUcrRUxNYTE4RStLNVRlcFAyZE1rNEtjUEZVbllMdVhW?=
 =?utf-8?B?RmFoZkx1c0F1S1V5cGNUQXl1c1A2eEs4c0NLQmovNVdVVUJDaitZQldWWWtH?=
 =?utf-8?B?aDEyVjllWVRPNWNiU0ZwMkFZbzFCd0FkQlBGNlBRdXdRVEJZTWZtUm42czdu?=
 =?utf-8?B?LzFZQkFndUoyaTlJSjNCeGRJbWE3U0NxUmZJcHEvdVdSNWVoWm0yQzRLUmk4?=
 =?utf-8?B?RXRORWIxZ0VaOEVtQzhkQVpnYXRuVy9KYWI1NFN0YWZ2d1FPRDBBZ2RhOFdm?=
 =?utf-8?B?MGVsL2xWYUhzcGdLMytyYmJmWVh3U0txa2R4K29UU2Mydm9Seml2N1RHeUQ5?=
 =?utf-8?B?c1RrTXkwaUlweWxGbU0ycTFhZG5Dc0F3OHBOSlZoYitON2dYUG1GdUFEdlU4?=
 =?utf-8?B?M0JCK3hIMk9qQkt6UEtYSEVjZzdsQkpmZDB1bXFVS1RTbytma0gxYkZscmlD?=
 =?utf-8?B?T3M1VTVQUk9WNUNOS0ZUOXhTR2x4U3JwanZSVjdiSDkxaENLOHlLR01adjgv?=
 =?utf-8?B?ZnFxK0pXbk1lY2FhNS9RWjVkaGp2S3R5dTBwTzJsdkkweXRDczVZM3pTYXln?=
 =?utf-8?B?bWVwRzdyemxzajBXNTJEZXVndFc3WEZ6Yk1WRFJCZ0hCQ3Z0eVZDa0ZZdjBF?=
 =?utf-8?B?eWZDaXJ1azJLVitvSHpCYXVZSHFUZ251M0dkUElYcjZjK0FDQUVtYkE2SG9F?=
 =?utf-8?B?anhiVkNDcHpGd21mU0gvaVl3SzJMTzdkODJJUXgyTktBTnVzZmZETHZUOEJ2?=
 =?utf-8?B?OTBSdmo3Z2NRTDNUTWFud3p1NmlUSUJFTGNYbWlydHN4ZHRBV0tacjFxOCtG?=
 =?utf-8?B?N0dIbFloWXNiYXZGbDluQ0hzTnVpckZqSlNFakx3T2w3VDZKclJEMVR5dVB0?=
 =?utf-8?B?ODZWUm1IRXJYSkxiREk1c2lXb1grVE56ektNM0NhQVp4OEhYS0hsZ3pmREFh?=
 =?utf-8?B?Zitsc0Y1Z2VUR3VnL3BvMHUrTjlRMVlLcFdSZExrNU9IR3dYWmJ2aTJ3Sllx?=
 =?utf-8?B?MkZZNUU5NzR5N1JCeXRFQndvaWlnMG5xS0hkODcwTnFKN1p1L3YrWDByWWh1?=
 =?utf-8?B?bStKOS9rN0lFUnBpNE44Um9uUGgyaHFKS3MxN2htak96ZXB5ZzVhdS9XVk91?=
 =?utf-8?B?c3liSStoclVWMHRmQ0hjRTZjSVJielJ0VlFxWmFmVnByUUpjeEJsUjJ1aGRo?=
 =?utf-8?B?cmRGcFU1RFdsVDllcEJ0OXBuQ2RNR2hBSEdsY3pXU2hKMGZjelBKcGlpdXpM?=
 =?utf-8?B?K2xPdEFJWWV3MXF6dXhCaG96b3E5TVRkTkg0T2NmMUtoYTM3L3FjMThhK2Zi?=
 =?utf-8?B?OWx5dHpGZ0VmM1lqa1p3SW5lcVp2ZStreE01RzM4WFJsTllzVFRwVUdtdU1U?=
 =?utf-8?B?eWxkZVFrbnVqcEpwOUF6SUJFalM4dTZWWDN6SFg3MERReVpuUGhjaWZpYTQy?=
 =?utf-8?B?Z1R2VXA1YXJpU2dna2E5ZVRlU3ovOFRKd3UvVGlaSjFVL1JFRW42aTgyd3Zt?=
 =?utf-8?B?bGtmeEpPM2Y5TGJabUlRbDI4ZENOYnNmdjNjODZLbXpDSHRvRWYxSStYYzN1?=
 =?utf-8?B?NENPcy8xc1JoU1JuUzVJVzI5UkV3amdjOThpNkRmdktzL1grRUJwQVRVSXRE?=
 =?utf-8?B?V2thNXFXWjFuOWNWK240QngzdkJSVmhhZ3dJM1RqTDRJZ1o1Zk44eFhHSSs5?=
 =?utf-8?B?eU1IRVk3TUwwOGprOFIxSGowVlQxc0dBc0tubUE3cjAyS2ViWGJ6SDNGOFNT?=
 =?utf-8?B?cGJ0V1pkZk1TclhIdHZWQURJVGdpRHRkY1dBSGZNYmRaSjdwUlZITkVadW1C?=
 =?utf-8?B?N1k0c2QweXpWWlEyQjhPZ25DWEd6VWtUQ0VpTTFzaEhvVVBQRE1EeEYvWHgw?=
 =?utf-8?B?azlLZ25BQ1ZMRllUdlprNld5anRET1p1aVdodjg2VlpGRFdpV1J6NDN3TjVh?=
 =?utf-8?B?V0dodnJueUxCc0I0eVdCejBlL2Rpa010WlZQRzRjYjlLV3hxRzBSRjN3dThK?=
 =?utf-8?B?ejNxVXAreDVBVGJ3WW5GRlhTdi9MdVRVbG93WHpla3ZZYUhjR243bEREbDVl?=
 =?utf-8?B?R3lIejhxdFZsSWJkL1VjZVBibjg4SXFmWUhFZDBuNE1SeDBDbVkwSGxjckps?=
 =?utf-8?Q?czvcM+hNOGoLwEoc=3D?=
X-Exchange-RoutingPolicyChecked: JYt9PBMxF1voKoSIxe38ZyibH35Y884gFZZ0x0Mlzpg52dLQBl3wJz9W9XvkxuTDchAbfgW42Cw4I3tT0Gae/i1iQfHP/nvqSI5Cu3lVqViE7+4BeE6WByiLGGY+F90i4JJc3bWWsnhB5cFh3giLcbOu/Usb221gYREYw45bx7LDGhPDT2cyCL5CrybeVPWc5fdmq0M2jQj9Yvl9FMrHI8Ezq2Q8mHRIfhT8iUKpLSk4AHZ1Pa+X3OxbER06eDYDmQ2pQA4RA6bcNrwm547eX8b7kQfDLaCndf1E19cQHyQlhkeamPpPdzPvpE43IJG4aX8OnxUMrqz3svrqaRhbQw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 08dfcb9e-c94b-48b2-e7c9-08df526b7a1c
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 01:02:47.6513
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HxKAQ2fWv4VEFXqc9pnQH1CEBJVkkneGLVPi7WAKKYaHZseWunyQrBUMfN0h+GJaKoa2OL6Ulws4iKAIhDFDhpINTb9D+G4WpmeaydLwhUw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR11MB4768
X-OriginatorOrg: intel.com

On Wed, Dec 02, 2026 at 07:43:57AM -0800, Davidlohr Bueso wrote:
> Remember whether or not a command is background-capable, per the CEL.
> This will later be used to consult the bitmap to evaluate incoming
> mbox commands.
> 
> Further, "enable" any background commands that didn't fall in the
> uapi, poison or security categories, such as fw related. This prevents
> situations where the command is incorrectly listed as unsupported by
> the driver.

“enable” above could be confusing. I read it as adding commands like
Transfer FW to cxl_mbox->enabled_cmds. This records the background
capability advertised in the CEL and changes the debug message from
"unsupported by driver" to "enabled."


> 
> Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>
> ---
>  drivers/cxl/core/mbox.c | 31 +++++++++++++++++++++++++++++++
>  drivers/cxl/cxlmem.h    | 27 +++++++++++++++++++++++++++
>  2 files changed, 58 insertions(+)
> 
> diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
> index 39485b6bcb97..41d25880173c 100644
> --- a/drivers/cxl/core/mbox.c
> +++ b/drivers/cxl/core/mbox.c
> @@ -235,6 +235,31 @@ static void cxl_set_poison_cmd_enabled(struct cxl_poison_state *poison,
>  	}
>  }
>  
> +static bool cxl_set_bgcmd_enabled(struct cxl_background_state *bg, u16 opcode)
> +{
> +	switch (opcode) {
> +	case CXL_MBOX_OP_TRANSFER_FW:
> +		set_bit(CXL_BG_ENABLED_TRANSFER_FW, bg->enabled_cmds);
> +		break;
> +	case CXL_MBOX_OP_ACTIVATE_FW:
> +		set_bit(CXL_BG_ENABLED_ACTIVATE_FW, bg->enabled_cmds);
> +		break;
> +	case CXL_MBOX_OP_DO_MAINTENANCE:
> +		set_bit(CXL_BG_ENABLED_DO_MAINTENANCE, bg->enabled_cmds);
> +		break;
> +	case CXL_MBOX_OP_SCAN_MEDIA:
> +		set_bit(CXL_BG_ENABLED_SCAN_MEDIA, bg->enabled_cmds);
> +		break;
> +	case CXL_MBOX_OP_SANITIZE:
> +		set_bit(CXL_BG_ENABLED_SANITIZE, bg->enabled_cmds);
> +		break;
> +	default:
> +		return false;
> +	}

Maybe don't limit this to a fixed list of opcodes?
The CEL already tells which opcodes can run in the bg. If a vendor
opcode is advertised a bg-capable ann submitted thru RAW, it won't
be covered by the checks added in patches 5 & 8.

How about recording the capability for each opcode the CEL marks?
That avoids maintaining the same list here and in
cxl_is_background_cmd().

> +
> +	return true;
> +}
> +
>  static struct cxl_mem_command *cxl_mem_find_command(u16 opcode)
>  {
>  	struct cxl_mem_command *c;
> @@ -794,6 +819,7 @@ static void cxl_walk_cel(struct cxl_memdev_state *mds, size_t size, u8 *cel)
>  
>  	for (i = 0; i < cel_entries; i++) {
>  		u16 opcode = le16_to_cpu(cel_entry[i].opcode);
> +		u16 effect = le16_to_cpu(cel_entry[i].effect);
>  		struct cxl_mem_command *cmd = cxl_mem_find_command(opcode);
>  		int enabled = 0;
>  
> @@ -820,6 +846,11 @@ static void cxl_walk_cel(struct cxl_memdev_state *mds, size_t size, u8 *cel)
>  			enabled++;
>  		}
>  
> +		/* may already have been detected as enabled above */
> +		if (effect & CXL_CEL_BACKGROUND_OPERATION)
> +			if (cxl_set_bgcmd_enabled(&mds->bg, opcode))
> +				enabled++;
> +

If this helpers stays, these 2 tests could be one condition.


>  		dev_dbg(dev, "Opcode 0x%04x %s\n", opcode,
>  			enabled ? "enabled" : "unsupported by driver");
>  	}
> diff --git a/drivers/cxl/cxlmem.h b/drivers/cxl/cxlmem.h
> index 35268d1c387c..8b0df394d231 100644
> --- a/drivers/cxl/cxlmem.h
> +++ b/drivers/cxl/cxlmem.h
> @@ -293,6 +293,16 @@ enum security_cmd_enabled_bits {
>  	CXL_SEC_ENABLED_MAX
>  };
>  
> +/* Background-capable commands the device advertises in the CEL */
> +enum background_cmd_enabled_bits {
> +	CXL_BG_ENABLED_TRANSFER_FW,
> +	CXL_BG_ENABLED_ACTIVATE_FW,
> +	CXL_BG_ENABLED_DO_MAINTENANCE,
> +	CXL_BG_ENABLED_SCAN_MEDIA,
> +	CXL_BG_ENABLED_SANITIZE,
> +	CXL_BG_ENABLED_MAX
> +};
> +
>  /**
>   * struct cxl_poison_state - Driver poison state info
>   *
> @@ -410,6 +420,15 @@ struct cxl_security_state {
>  	struct kernfs_node *sanitize_node;
>  };
>  
> +/**
> + * struct cxl_background_state - Driver background operation state info
> + *
> + * @enabled_cmds: All background commands enabled in the CEL
> + */
> +struct cxl_background_state {
> +	DECLARE_BITMAP(enabled_cmds, CXL_BG_ENABLED_MAX);
> +};
> +
>  #define CXL_MAX_DC_PARTITIONS 8
>  
>  static inline resource_size_t cxl_part_size(struct cxl_dev_state *cxlds,
> @@ -448,6 +467,7 @@ static inline struct cxl_dev_state *mbox_to_cxlds(struct cxl_mailbox *cxl_mbox)
>   * @poison: poison driver state info
>   * @security: security driver state info
>   * @fw: firmware upload / activation state
> + * @bg: background operation state
>   *
>   * See CXL 3.0 8.2.9.8.2 Capacity Configuration and Label Storage for
>   * details on capacity parameters.
> @@ -468,6 +488,7 @@ struct cxl_memdev_state {
>  	struct cxl_poison_state poison;
>  	struct cxl_security_state security;
>  	struct cxl_fw_state fw;
> +	struct cxl_background_state bg;
>  };
>  
>  static inline struct cxl_memdev_state *
> @@ -547,6 +568,12 @@ struct cxl_mbox_get_supported_logs {
>  	} __packed entry[];
>  }  __packed;
>  
> +/*
> + * Command Effects Log (CEL)
> + * CXL 4.0 Section 8.2.10.5.2.1; Table 8-254
> + */
> +#define CXL_CEL_BACKGROUND_OPERATION BIT(6)
> +

Can we reuse CXL_CMD_BACKGROUND from include/uapi/cxl/features.h?

>  struct cxl_cel_entry {
>  	__le16 opcode;
>  	__le16 effect;
> -- 
> 2.39.5
> 
> 
