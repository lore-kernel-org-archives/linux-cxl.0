Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796870785;
	b=Cuq4T97fFEVIwCp+JNYC8v1einUq+doG37npnsWdaouH9nDVsX2Yh1HO/Dx+bSifkKS5
	 Bztl/UG53lUNrJGS3BQFOCfMc/gJCfk6enSjoBOEDuYMQtahTk0isZ+Y3lDMsL3+j60LD
	 urnXc5rzujto6NR+HihncSoiAYkdJ7BzCGOz6u6atRCJ2sQrtHYfzvTbE39/qttbw1pEu
	 qLqfRRCjBsYoMeXF88qKdDr3prhMj9FqITRp1pMo3xxZ8HT91RrOZU5H9TPKvHhureZLM
	 lDPLrQ0pSe7Sy/nuISJl5poH7LKFVQwWGBDyp+n3Yg0fzQyWVmjgTHbFektWUmemqaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870785;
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
	bh=6TmLwsSLstHIu3whXCBhFaj3cZJe25++yqk0wMCgnIM=;
	b=WoexBZFFXvdJGtyfTUFFNCAa4ltr/M4Nf9UYGQgTiSF5LcRJ+PIJVS+dQUw9oiee9Ts2
	 JYhw2O8s00mYc2EK4yL1HVxlzYvyODOeYivQxhHVTDcVzL3NfDF/IsQZsRJDNZONfNlEt
	 RfXQ5XzleAMSiOikyiZzvS7N+LVWHBnOQDYtSuuw9gNYXfXPrWOJ41JJlhtzyMB8aIgWG
	 xthS7OcxNibV8zxKhyVRVYuJpKIi5WvnrEKVcDLLU7Vb6lsFk896zok347kxy7MwoE9Me
	 rqc5RiZBSZQn2Uc4zjdfwYVL7i7i9v4MThHuz1Vv12wTu3VD7G7Oa6aM7WebsReVixw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="HNm0jqp/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF1F1606A687;
	Thu, 10 Dec 2026 02:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF1F1606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HNm0jqp/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796870785; x=1828406785;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=6TmLwsSLstHIu3whXCBhFaj3cZJe25++yqk0wMCgnIM=;
  b=HNm0jqp/WGpbVRbe/KJ1jE/yKW5Bl916/K0P5d5sPZ8zUspTv35gsO8p
   /wmKoFW90d4Bp746UEYAeEfXjVN0nVRT3u9nmmiaW4TEq3wbEAahFgxIV
   kHqrxEjnCeocRZrGPPqmRaBWnwRuXXyUWQLDgz/PebsB62hZUd4JOU8UQ
   RpUhAjzeXiu1yaYTaqM5UANilDq7shD26jeglzA8kwKBjqHB3XXEkNK3l
   AOGOWYWe8HYDhzYOSCzLw84Cj6HCRpO0pkx1vlWnrpwRIP1T82hDgWifG
   sgv4iH4oiIxFa0GKaV917n3bmbClPpTuSxBf8TuZBchYFGT8ftvf6nrGq
   w==;
X-CSE-ConnectionGUID: 7EqvwarVRNSUCppRvh5NpQ==
X-CSE-MsgGUID: NnpJvMBKScOqxzDzDGOENw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5778316"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5778316"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 18:46:22 -0800
X-CSE-ConnectionGUID: 9jm5eKggR2yNt95Fe2OMhw==
X-CSE-MsgGUID: 5jlg2qjoSN+nSoWbWpuAcw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="17416873"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 18:46:20 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 18:46:20 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 18:46:20 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.64) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 18:46:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CUSgcGGcUeJNAwfAm2hycpEBBufUT/Wiqx93vroXF2AVt/cQGMhmz/4jb0+kV7VIsqL+Dxj/6bL9XbkcMa6cC6IT35kFNGD0wQg2KbLcCDe9XcUYNBSPRmRBFEv8Oo8WbH2y9/qk9bFZmYw5/Eub03SoLzS0ogWSWBd7TkqUwi7neYzPxpJ88IDNrzoFYCuHoZs5dI4dEgc71CQNkqWM9Qundh+GqIvzTp+FoxrgFK5oM4mBvgugWZWnUvTjFQogSku/8lMA+yOUtrSUVbl1mCkXuerCQCKlQ05zlnQEdbBd5RjxTwxk7vVtGL5v0Esz86W+9pKFgqw/kToLcNtk5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6TmLwsSLstHIu3whXCBhFaj3cZJe25++yqk0wMCgnIM=;
 b=c+xICi/vENfhc/DcmMyzQPXgHxuHi0xjRJYTvKWvYVS8G4LNAA4YYKo0skAxfvbfxzQPMgmRUk7FxzFbeNs2/+b5/qp0F4A2IrQIb/nKPXHarDCEkzzht/aQlDZ5Jd7JgVuVlUoi98HWNI4sCIt0nka+XZF/kOBSrSNMDmwP1nKQrDi5EU+HuEmshdf9xDgQ/nkOKlHcgZc+Wq5Av5MV/kCLvzOseVkOP/oPzhecRofozWW7XizsdfUaSWmzW68RAJt3tB4fiY25yUQxwEw5h4g1CnRW6C3mJ1XzTugH0uvbCnIGxr89/K7H43H/6k/TgLe9pRmQBtVM75mcEaRySw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by PH8PR11MB6804.namprd11.prod.outlook.com (2603:10b6:510:1bc::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 10 Dec
 2026 02:46:08 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3%7]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 02:46:07 +0000
Date: Wed, 9 Dec 2026 18:46:03 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: "Cheatham, Benjamin" <benjamin.cheatham@amd.com>
CC: Unsung Lee <unsung0317@gmail.com>, <linux-cxl@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Davidlohr Bueso <dave@stgolabs.net>,
	"Jonathan Cameron" <jic23@kernel.org>, Dave Jiang <dave.jiang@intel.com>,
	Vishal Verma <vishal.l.verma@intel.com>, Dan Williams <djbw@kernel.org>, Ira
 Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>, Richard Cheng
	<icheng@nvidia.com>
Subject: Re: [PATCH v2 1/2] cxl/region: Fail region creation for a root
 decoder without a CXL window
Message-ID: <axoSaxK3Dpq6QcTU@aschofie-mobl2.lan>
References: <20261204135754.639574-1-unsung0317@gmail.com>
 <20261204135754.639574-2-unsung0317@gmail.com>
 <1bcbf436-ba47-444c-998b-ba2ca11af7b1@amd.com>
 <axid1fBEmq_PlXGD@aschofie-mobl2.lan>
 <684b4d21-f354-41af-af7e-8b7cfc718fe9@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <684b4d21-f354-41af-af7e-8b7cfc718fe9@amd.com>
X-ClientProxiedBy: MW3PR06CA0029.namprd06.prod.outlook.com
 (2603:10b6:303:2a::34) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|PH8PR11MB6804:EE_
X-MS-Office365-Filtering-Correlation-Id: 24249038-9e38-42e1-09be-08df5667bd84
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|366016|7416014|1800799024|11063799006|4143699003|6133799003|22082099003|18002099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261021135927099003|261021121427099003|261022075727099003|261022105027099003|10067099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: H553ZvUsBW0VcR0/5QUkQ6IdYO66f84HX3jwqWTkvUX0XXLeYDjTFiFhUch9Jwkq+bk0mL+SxRkj+WoioBif36x0H1oMC3XKayIn/kJzqHuSeEM5P18QKryYQ0o34IoAbGmFV2Okm9ar/puqQsSjAsX6Pz/rCdQKEIZGgYj/ePg0Jz7il/d05IYKSWdF2tZFx/hEVMuKBOIU8thAiXuEsmMn+sO3vuf1UyObSyjq5XiFKB8a2UbL45YFF5qER80uuMIke8GFsyVv9unT6fF6cHy+nCFLCTc6aQDAa+SaqOngdNkuqZDFm5POk+4gFDvQBaMKBWvh+eUci3ZfEkgA15GeKOQQ6ZDGaaxsKEKUSEexUNoDiaauaqlRx5KrDEqZ6IfQYK3HqmBqw4UCiiLbqRzd71KCJ8tmhQJf0oWiu8AOLalva6Fy7q+vkDJ2dE+OMY2um0B0Rerm8bMQVxxnj2nu7go8x6oQYYcQGFZh0Z2myHR1oSipbPKFh2fqfniaUNHHDTpYKUlu8JvN1WToMi3pbI/PfLpFc5g4aByjrL7s0lVcWcPztdugRejLwgWbz/Iw4aNzYWb4d4QD3BRImgu5PP/9PAJOp1j7Jcv459gDSlpQ0T4kHm0DZNX4wXykLHkCSejkavriDb5hxJVLqKWkBWx7sugNWuOdsWThQkA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(7416014)(1800799024)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261021135927099003)(261021121427099003)(261022075727099003)(261022105027099003)(10067099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bDdybXR4UVRBTnkyWGNlYlhjbGU0ZjBINVlod2NqVkpsK3BKL3R0SDRGRUp2?=
 =?utf-8?B?ZVhBUzY0anhBMGk0MjlQNFlLdCswWk1lU25TRnIrWitIVEtMRHVOaWFGc216?=
 =?utf-8?B?NEoxZFlpcUE3V2ptOXpjUlNBOUlUUHFraURUUHVzc3BzNUVJRkdpMVdMWTRR?=
 =?utf-8?B?cjlWNDlaSmphNUJWajgzbnhZTi9yRU9TV0ZjNUdCSnVLMk9oS2pkTnR0OVlz?=
 =?utf-8?B?alZVU0gzRHM1UVU3ckVpaXFjYzdYWGFnMmFhb0FvdFJRbDVrcFZraTB5TU1T?=
 =?utf-8?B?cmU4MWd2ZHFqMGpGZnBUT2FyMDdvYUNqQW0zQ01JOE1wcHRDSWZ1WHZZcUNI?=
 =?utf-8?B?cTQ4OWNHa1AvbG9sTVlhckJZQWlZT2cvN3RqSHlEZEYzbEJPQVpFditTa25T?=
 =?utf-8?B?YWRLQkpneGJoeVRnV0d0REs4WmJXd1dGZVFYK0F6STdUemF1SFB4WlJIcTY4?=
 =?utf-8?B?dkpzdk5ieDZSYWtneEcvanA0MHZ0a2xpRU5xT3lVQTN4ZkJNN0NlNWNtekh1?=
 =?utf-8?B?QWo1OFUwNDdiUW1NNGxnTVpveEczTi8vQWxRcW5heThSWitUSUlJeG1QaHFQ?=
 =?utf-8?B?aTN6S0JOak1WS1E5YzhxM1FYbElYTmsyTVhpM1BlMnlYZUNOMk5ZYklOTExp?=
 =?utf-8?B?TXhsbEZ1QVRkNGRDTm8wUmJLbmpYVmNNdTZDOHFDeWw1WVZpOEpETmgyVHhL?=
 =?utf-8?B?VTQ5cVlEa3RxRGtGWFBEeStKSFdCRVp4N0tYeEVHMDN3MFJXSHVqOHFVUTh4?=
 =?utf-8?B?SUU5TW1rcXJ6RU9tWXNxNDF1Sk5nbjhrN2VXOHVKNDhNSWJBbVJmanVkZzlz?=
 =?utf-8?B?bi9sdXdOUU02a0w5L1pWVG82bU85RitndzRuL3IyL0lrTElIRkppOEp0dUpw?=
 =?utf-8?B?Y0F3UElWRmMwbG0zNC9MbzVGYjFsSXdRZnNVY3F5Z01DeDh6cWVpbUQ1bFNs?=
 =?utf-8?B?LzdaM2JGUlFGZzZjd1d4L1djbnVpYmVTTHY2MU91RU9ldEpwTGFueWpDUHV5?=
 =?utf-8?B?aFNiamU0QXNiR1YwRzI5eDBmZTlmNnVsSEZKRW55d3ZGV3dSQ3pwTmV6OG8v?=
 =?utf-8?B?RXFvdHBNM3d1QSt6L05kc3UycU82aHM5SjV6bWFmUHRkOWFUK20zbHZRUGJx?=
 =?utf-8?B?L2RIdU90L1pGZVpma2g2THFDWk5makNtQytIWG9oU3MrK0h4MUxYU3l0RWpj?=
 =?utf-8?B?blQrMWdoK1duZmd2YzFjRHFwWEgraWlweHZOdmlMdXRERnhLYXIwVHdlZXpU?=
 =?utf-8?B?ODFoSzBRVDV0OEFZTDdDaWFZRm5NZmdRSElsN1VzUnl0em1ueFZQdnczMWty?=
 =?utf-8?B?OWxyVyt2OXRlZUlyT2VEYVVkL0JkWi9LVko4SlowTEt6NTdiVjM3bnBqQ0hk?=
 =?utf-8?B?OFVlTnRFdjJocjR1WUZ3S2NMN09XeGZTajZ1WlBHd0JMd1pNajlqcEJ0YTV2?=
 =?utf-8?B?WjZRV0xpcjBGUnFQcFNkWlFXWTF5emsrM0dBd3hWaERSVHROT0lMZUF5VjB3?=
 =?utf-8?B?Y3BZSVFWU0k1OUpEUlQxZjZpV2F5bnI4Z2ZLYXhCL3k0TzB1MnlqS3FwNjRU?=
 =?utf-8?B?VnV0bVkzcnR4eVdYVktHczRsbzRKem9wbkM4TkxJY2Q1bXVnQzNOWHIxdGlV?=
 =?utf-8?B?V0R3MXpiTGwwOWRHbFdwN1ZvYzhIOEpBbjFYakt1K3pXamlHbkRsOTdlcVpp?=
 =?utf-8?B?dm5pMTBUWG9ObG1GV1VuMGViMU1BM3VLRWZ0ZFMzNU9qblNPd20xK3E1R05Z?=
 =?utf-8?B?WkJCZmIzYml6Y2FWVXBKOVowUjdPbWFzMHpBM0VMMmMrVTZkbFVQQ1ZUaVpQ?=
 =?utf-8?B?ZWNvTGdPMFVvVUo4TXFpc2tXbHZROVVTMUcwZndmU2lTdlBGNnIxcU40RThT?=
 =?utf-8?B?WnQvYUdxRUw0UVhUVjFpY0xHczJPd05yWU0wcVNCanJ6a08rdVkxbGxxZWgw?=
 =?utf-8?B?RW1TVjQ3MTZjR2diVksxUU8wRzJ4UjhpN3V1VHo4S3pNS2prVDErVUppNldx?=
 =?utf-8?B?U3BpcXpvWE5OTGlqRWNvcExLQXJNMXF3dTdlOTVQalVXLzNDRzcrZ3JqUW0z?=
 =?utf-8?B?TjNzcW04TDE0TmpkNU1qOTNoRlN2cHBnMEk2V0xsSmREUmxzVzVqdExhODZU?=
 =?utf-8?B?QkdXZFhjNm5DUG9GOGt5dnZNNlFyeDgwLzlNNEZvblVJamwvWi9wTDU1SHlU?=
 =?utf-8?B?WE1XMzBqVEIydC90SzdFd2ZqRDU2RnhOSGNRRWg0RWxsc0VPVlp1VjE2YWZQ?=
 =?utf-8?B?N2ZxQmROeGZzZTJHUGdHelBNY0NTbkVtTXVUcE96WTVFZ2tpdE1DT0pYOGU1?=
 =?utf-8?B?cEZjZzY1MGtNUmtTSGowSVczQldETGluR21YVy9vTFREbTd1T0pYRlFrVWh1?=
 =?utf-8?Q?dBO+7eop3WIaNwio=3D?=
X-Exchange-RoutingPolicyChecked: InFIkgxr70ZOboDzT6zGWo5k2B6wQfjbby7XnhdlJd9yEuhokw5QzCHUkTxg8TNbjMRA+d6iofLLbbeOGGfWfjXpxdpWrO0YSPkHKerFHDAJXruS1s2cgVx0qVehHWA8AAuD64wFuPqORBbZwiT9LhPLHJDJF34RBLJkxFskX2UgTXAH0AkmId5z39STshgvl+YPt/R6Ni8PG7qhrggAwvmt2OkScXWZAYXfdHQ9mYqu0xrC+LfqnFcvN8ggiLZ29r/y5vZ9LI0l/2AnAtwuT4+dJ1704UuVWaSQ1tDi74mGO5sQp0Z6cWzWRyadmc/8mBO2CCyWYZlcVgmeNY1mSQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 24249038-9e38-42e1-09be-08df5667bd84
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 02:46:07.3522
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xFZYBeIxNEwjWF0DoUiXxF+swFcGacsEQpdVH0C9JC+eet3Y1B1UXevqwl24YuLTwrMDQ0FUilI8PMUydTnO91rlA0vsagYZRjKmNzFXcnA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB6804
X-OriginatorOrg: intel.com

On Wed, Dec 09, 2026 at 01:44:46PM -0600, Cheatham, Benjamin wrote:
> >> I've run into this bug with some broken firmware on our machines that caused the CXL windows to overlap with region programmed by
> >> the firmware (decoder == AUTO). In my case, this wouldn't have prevented a panic. I saw the following call trace:
> >>
> >>   ...
> >>      cxl_endpoint_port_probe()
> >> 	discover_region()
> >> 	   cxl_add_to_region()
> >> 	      match_region_by_range() <--- panics here when HPA is de-referenced
> >>
> >> I think the check should be added to cxl_add_to_region() as well. I don't think cxl_add_to_region() is on the same call path as
> >> the sysfs attributes, so it'll need to be duplicated if it isn't.
> > 
> > Hi Ben,
> > 
> > I'm not seeing that path. What kernel was it on?
> 
> It was internal kernel based on v7.2, but I checked the latest rc tag to make sure it was still there.
> 
> > I am seeing both paths going through the new check...
> > 
> > create_region_store()  >  __create_region()
> > and
> > cxl_add_to_region() >  construct_region()  >  __create_region()''
> 
> The call trace was right before that construct_region() call, this is what I have:
> 
> drivers/cxl/core/region.c:3843:
> 
> int cxl_add_to_region(struct cxl_endpoint_decoder *cxled)
> {
> 
> 	...
> 
> 	/*
> 	 * Ensure that, if multiple threads race to construct_region()
> 	 * for the HPA range, one does the construction and the others
> 	 * add to that.
> 	 */
> 	guard(mutex)(&cxlrd->regions_lock);
> 	struct cxl_region *cxlr __free(put_cxl_region) =
> 		cxl_find_region_by_range(cxlrd, &ctx.hpa_range); <------ This call causes a crash
> 	if (!cxlr)
> 		cxlr = construct_region(cxlrd, &ctx);
> 
> 
> 	...
> 
> Looks like I skipped some functions in that trace above, so the actual path would be:
> 	cxl_endpoint_port_probe()
> 	  discover_region()
> 	    cxl_add_to_region()
> 	      cxl_find_region_by_range()
> 	        match_region_by_range()
> 		  spa_maps_hpa() // derefs @range (HPA resource) which is NULL
> > 
> > Probably need full oops and /proc/iomem from that machine.
> > 
> 
> I don't have it on hand and it was a machine from a separate team, but I may be able to find logs
> if needed.

Thanks, Ben. If you can find the original oops, could you share the RIP line and
call trace? I’d like to see if the oops was in insert_resource() or __insert_resource().

In the lookup path, spa_maps_hpa() gets &ctx.hpa_range and checks p->res for
NULL before dereferencing it. If the lookup finds no region, construct_region()
can reach insert_resource(cxlrd->res, res) with a NULL cxlrd->res. The construction
helpers can be inlined into cxl_add_to_region(), which would explain why construct_region()
might be missing from the trace.

I checked v7.4-rc6 and cxl/next. The only consumers of cxlrd->res are alloc_hpa(),
__construct_region(), and cxl_extended_linear_cache_resize(). All three require a region
created through __create_region(), so the v2 check there covers both sysfs creation and
auto-assembly.

-- Alison

> 
> Thanks,
> Ben
> 
> > This looked good to me, but I'll hold off on tagging til we understand
> > what you are seeing.
> > 
> > 
> > -- Alison
> > 
> > 
> >>
> >> Thanks,
> >> Ben
> >>
> >>>  		return ERR_PTR(-ENXIO);
> >>>  
> >>>  	switch (mode) {
> >>
> >>
> 
