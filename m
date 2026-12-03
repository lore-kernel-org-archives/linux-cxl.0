Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796323026;
	b=QvZ+iYZw3/+5LYn1VAEZRiTTJLaiJ/XlFOPtZZ2WiSUIu//FnBFh1gKYff7bdLXdcU64
	 kPN+9MqJzHzQdCHJGljBfSPApeqxW0Br7RahDXiFfSh+NPCbetffPVNeAKob47U/9jUQn
	 UA2kp3l9StEd+CwelNwg1aPhc/eFjAu3K4bJ8o9Vt0ncHMK9/Io7dFmFrQqr+H0usTlHL
	 Da+23vp4U8uTK4O030ccpgB+DWMq1Nbsrqnime6GbdOj36I0Eqp8WTgkN6J3I0a55qrLT
	 oO3ZoiYqSjwHeFIT0QAj0KIDgLiNvRUHkMiS5yTVGFfHNWpe+bkdFhs/J2CEeP3Vrag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323026;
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
	bh=pVWrVFqIJAuoLZ1UwiN6c1/cg3P2wCN1FVQKAhm+wCM=;
	b=qTjeSbus6Me5DcJ9QY3VEcT1cPvvKYxFjMv60sb4K6yd33w/j65C3DNB/r91+85mSLrk
	 jqv1zibf7t3mrNf5KAra+W/PPjbCYBJeY6JxmZdkJJQLXZd5ZQppoZTXUiQbTO5eqpnZ5
	 xrQy/W3NZkArGSXrWfqZTWZTPCTZmEy+C9hwoeQh+ve9I7NdxvkoDRqp/2h7pHD05NMth
	 Ef2vS09SY9UzL4TrGI8ZoEvxT2DnUFKs8buzmfLq6EtrTKJkC39NsbJqSZQPDQ4GPpiGt
	 emniemU2EqPDnYtijTCFAn+g0Opu5Rgar/s9rGK4dt/MmJieij541Us997YSy0WRg1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M+WoKbLb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47AFD606A322;
	Thu,  3 Dec 2026 18:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47AFD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M+WoKbLb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796323026; x=1827859026;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=pVWrVFqIJAuoLZ1UwiN6c1/cg3P2wCN1FVQKAhm+wCM=;
  b=M+WoKbLbSjOJoRu/Z56BA2bZi5GdZFAQqsAyixxIy9YGaw8ZfyQ8gqwC
   45970FkFp7jjY8xQp/myS0guAPoxxk4CFlBJJ62Bm52aEdW313u0x2VP3
   jLrAwKIMrKqBL8LR0T7nXpJLF2iatxtyMEnm+Erhd/hdIbb2kKtmsWMu4
   eCzt/GCp08OB3bwEWjO3MGGFhZmW/Cg4i4VlKUNTWhK3X9e64ANBThLCa
   LNGu6L0Cux8x4YRvP01mYF0Ig7AqYvUfcaSy1lEdCYRMdaIXBgbnyvPyT
   OIyvfbHEqHeNVY8i6BL59fCZqFljrY9p5bfXcBcKj4QR5SN/bkxysYwI6
   w==;
X-CSE-ConnectionGUID: bQPG1udUQnyPKkLGH8Uhsw==
X-CSE-MsgGUID: 2hRzkvDPR1CqH+3IITvakQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5313016"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5313016"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 10:37:02 -0800
X-CSE-ConnectionGUID: aOZbfw4bSr2IM8JPYudpew==
X-CSE-MsgGUID: w5pIcuK2SkG77VGsw4L2RA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14006113"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 10:37:01 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 10:37:01 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 10:37:01 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.22) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 10:37:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tb638i5vmH2URgtUpXvMfDJflyNVvZCr/8W5/yKN1GM9D+v7Vz1o223zb0EgsusSuYEiboaRuD2XV0uA6GChkPqyEK7V5eEj5zmHIYcM9VIKNehyKo9QG/CEitsVUkt3surS55AAKVdNLC2gVQS+/1g9u1NXBSCumFrB1ZMx/khPa1mr5MzREbgtX1QUvkhVJB+cgy6MAFCRHnXABz8uBsFJWPdtaSLc7/rsSRK9xuUqC9r+YgTz4Vrwr6DyMs8eGUd2rC5f92RufD0FSfi4YacsozuSelnKDoCD9B7u1GN/rs/vr9t2Cyk4ZRfMNq8Q/odKilohuJuAIkxcjjCL9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pVWrVFqIJAuoLZ1UwiN6c1/cg3P2wCN1FVQKAhm+wCM=;
 b=fcP6TEtYnU8205FdbciTu/wweMYzIgoJElwxII6JNy4NZra9VbzKMdpFP41tiEvEidbiumF6CtIeCJCUbSelo5YYvfOnxryhL85kK7SUm6Mpz9mMovindHBogdhmYqfQYBcaDWAJmJGbaSWBMQDWbhnZqWEt2lGbpDEH879AmHyAWerSHbw1MRnv9gMrJIAz03kniZMQn9zDeY0NoZkeG7cctx7fuAPa5GuXfRMaTfEbxGdFD4HmWnlY8Xww/UXSmVA7F68c5uerbAtPL2FjH10WcQTGeVOaWcM5UEFnUJGEQLb4J9q4jfsqgqtA1KOdIw9431CRRGdiX/hRmXQ7+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by LVXPR11MB9732.namprd11.prod.outlook.com (2603:10b6:408:388::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 18:36:59 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7%6]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 18:36:58 +0000
Date: Thu, 3 Dec 2026 10:36:54 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: <junho.cha@xcena.com>
CC: Dave Jiang <dave.jiang@intel.com>, <linux-cxl@vger.kernel.org>, Ira Weiny
	<iweiny@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>, "Jonathan
 Cameron" <jic23@kernel.org>, Davidlohr Bueso <dave@stgolabs.net>,
	<linux-kernel@vger.kernel.org>, Ben Cheatham <benjamin.cheatham@amd.com>, "Li
 Ming" <ming.li@zohomail.com>, Richard Cheng <icheng@nvidia.com>
Subject: Re: [PATCH v2] cxl/region: Reject freeing the HPA of a region with
 attached targets
Message-ID: <axG2xnMNpbuTiHKr@aschofie-mobl2.lan>
References: <20261203-junhomax-fix-cxl-region-free-hpa-targets-v2-1-a2d3f70ceed8@xcena.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-junhomax-fix-cxl-region-free-hpa-targets-v2-1-a2d3f70ceed8@xcena.com>
X-ClientProxiedBy: PH8P221CA0048.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:346::29) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|LVXPR11MB9732:EE_
X-MS-Office365-Filtering-Correlation-Id: 13d24119-9f85-4c94-2398-08df516c69fa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: cHRjyDJsYVIstM0Ggdb74RAQP6hn1DmKLhBYMfmoO2sGOGC4tmc3W+STVCa1Ci0KApxd866HsUcODYVGyHj+Cgll8xMRINqT1WNa90YnPFutZe/4FMKPjTa/kIbq+MhUtQNdrKXTkINsWd2EQy5VZ1lNBAbj2vUaitcmkmVH4cHHuuhfqy49CoDvmMeBG/OOvXrLYoydzZ00RFrarNItNgP+oBGoo6dqk7cRyFSxNnaTRdFF7BX4kxjgaiGb3EihsHnXF23wHkAFNDq4tKeNqP2jkDUqFge8IVFbdrYuIypYsng6xHxsqaeOJN4bg7h5bJDiPV4hlRb8nemKhYYGS3/hXggxQiO1cxcObpFbwBFqSIepbsxV+vQnopiVwfdlw9yHQGMNxra/W+sXRCU8OM7g5hpWRKP1jlaFFG6tBAWEDadeeYtnBsFWZe7iTaIvcMQblnrVUpayjH0AjlFZAosIYjeV69+t+Xxty4wUgrcAEnQCz4gX/zFqdCj5fgXZHcRE4c9y1tc7SCxZGG0Y1LyDcqtPcvWy+TqeHwKdUdQemHiNakiKxhw6n0wlTfgGMMp8pnsckJziaORfAFaaL3UgUfn7Q9o3/nZyY3IJRqw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?RyHS0FnO2wrxKiEldn72e0J7mrBwzEd4veN1eyeVX1HnkttA4tZbYUOviczx?=
 =?us-ascii?Q?Z6oKwB9RVC/x4+BPlVfWG7u5F+d3PMyeRBtshd6nQaZyNmdTTJiZdc3taU2T?=
 =?us-ascii?Q?yp9KGbbANTzRYyMXDG0BGvEAKfNnXfV6e668NuyF/dmMeaCBAAnjjVzPvF6y?=
 =?us-ascii?Q?YO8rU4xq3oGHHVy1PVfwqF+BsX/IOpGEjYO2SrKKpMdzs5GHy9G5IvUufUYa?=
 =?us-ascii?Q?roj19NGlyMR2xF1dlbdCIAxUFd44kejPAMkZKAc8uOiUI5mJtboVw62tQTIg?=
 =?us-ascii?Q?ukcz1PPYiOsVwDGBA/a499ZhBsK/0T5AD8m7YKQCcX7jG6BBPm5G2epueNQa?=
 =?us-ascii?Q?LADseGMjtuVK72RSJ2QrI/wdautiBNcB3Pyn3g4yQUXRzbvdsjbix0eyJdkP?=
 =?us-ascii?Q?IBUzvynjsAR8IDa1RtIZTBeZksgn4ns5DGRb7iJQup6tl/hOCUuMuX8dRJQz?=
 =?us-ascii?Q?lY4jPyP+cTWcj1jUtvG2PwW2xfeIhNhioWM3OrS/6Kmm2z4aZfPJWMG6Q0X2?=
 =?us-ascii?Q?yk31RWKA6ZCWYLQLSeChpjAnEsfEHFL7yQfd+fDxpu/vOXgcr0RNnsozUU1H?=
 =?us-ascii?Q?Fiz4+nmK5t21C3nWzhusGRcgz3VKksU2da/xN4fyhfnAbZinldN/eIY/ABEE?=
 =?us-ascii?Q?H5Y4DiTGrMCubvCc7mJk3Y4gm7xbGM+Dfkk30BXLbCrmxst1EHNVH7gDKBFn?=
 =?us-ascii?Q?zIeHUs6Oo2oj4H73wSCOWb0EorBUPQtPcgPZWWPnsTrbePUWGXO8yz3mr+Qf?=
 =?us-ascii?Q?UaC225jlZm/HlQtuYOvMOrU3xLVYx4WLdpYcx9sDzGGls59eEQNMeV4IfVqW?=
 =?us-ascii?Q?R3awGbxVJ3P2xfPCC2/+lKB5qkd1jRB5PkdzlqgF6QdLQyfzbTGRAYF8dUD4?=
 =?us-ascii?Q?wqkputavk9M1CurLz6kqSRzj8RkkKHi5q2IoImPvByZMbQ+BZUbB3bvxJ0ln?=
 =?us-ascii?Q?pYE6lB5dpDdnMYwhj9LcrFgqSVDOwbwYoqQ2jw/23Of3wkmmBpYi4VxFeEbs?=
 =?us-ascii?Q?Lkq8ymuzmvxuaFB6dz+TlU5g8PzGI60JFgTvMOlD43XibfTfDOrZugv+tKIR?=
 =?us-ascii?Q?zBtiCFFbsuWfognj06Pb/4VAvAiRsm0RTaotv2ci8S7NK1g0xg72vBwju2zp?=
 =?us-ascii?Q?GxYxnKCPnc8O2pFxuSA6Wj+ZlhH9/1ltnqVhlQf5RTaNjROn+hUHrJcyn7rs?=
 =?us-ascii?Q?da9kSgyyxqhrtXiVtvr17SEn1ce2d7HhVsiegt8n13KW4J1yjGBPqLRVuMBB?=
 =?us-ascii?Q?2Ao+CLqZx/Hc4B3ZQbIyK06v01yUm5wieB3GRQcJzI6XYPepeKq4BcgOVXEL?=
 =?us-ascii?Q?CgtPJ+ovUk4nbcx6HQbr51Xu4tCTb3KRwKPFfbnf9ZuSBfCggGs3foboRE77?=
 =?us-ascii?Q?S5p4PX4sRTgmcOs4lBDps9mExVZkaQNTa/vnafReo7Knl9T5mMtads0DKFrB?=
 =?us-ascii?Q?IGIO90att2eSh2b+wXN+VMHsTVvD9TovA22gG43X7dpEPjDhnIq03iTkb2kI?=
 =?us-ascii?Q?JWn+a+goQV8eCrYrFUSwsa6gqIAI214cndPE0F7okyr2WUreBMPmfZ1hihnq?=
 =?us-ascii?Q?Q8Tj7IV1qabfpRx1sphx/UyxLr8RyiLE/XHfJF2hx+/bWoafEtmBs8tAv3tX?=
 =?us-ascii?Q?/rm3cMv55NZq6REET6uykUCWl1D1/j0rAihx/Gzem/Dw3mrGIGSiG7e+kyiM?=
 =?us-ascii?Q?3PO5919A6syiBCHHjUbQlouitx6GpYV1IXkbjs7qPg5XXpIHDZy9j27SYMN9?=
 =?us-ascii?Q?jZoHZdaQu6G8tC9g2WRMAdCK18T4l6I=3D?=
X-Exchange-RoutingPolicyChecked: FUFxhN+f+nHcUbS35HQ+8HhrMB84Bg/Zc26oqe10P8CYxDTwcTx/nFmolARcIGynkf7tHdThZY9SWfcwfZvGbyu5TdCJxKNITEgjqzdzRfqD3Osx3qFWOoTKtL5yfcSPQCLbzHEo3sOIG7tx7r0IAcWjU6HFw1UV5YaEoGMo5ViywjDDpIn9jjGoNwOQhZI6sUxqcVSZhvms0h5YsbpmB2EfCArh4Eghagq8wF/QQeenfP30NJGWYCxElDjSVbPSK8aRzMod+tF59Kv+esoXy4Z3OmqrwX73Ys0fQQqDge53I+jtjtmHANP2oXmOj9lwW+xofIc2Ane95guvIj1qQw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 13d24119-9f85-4c94-2398-08df516c69fa
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 18:36:58.8599
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qtU0d3QWuOVRkv5cynS2PiwQV8BDVwBHMUEbRNcbpo07EyB6/kbtJ6ZISFjE0d8SULku0G3Yrt6XsgDKa37gogHH6B9/34jTOSpxPcj3dMU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVXPR11MB9732
X-OriginatorOrg: intel.com

On Thu, Dec 03, 2026 at 05:31:09PM +0900, Junho Cha via B4 Relay wrote:
> From: Junho Cha <junho.cha@xcena.com>
> 
> free_hpa() only refuses once the region is CXL_CONFIG_ACTIVE. With
> some targets attached, root can write 0 to size, which returns the
> region to CXL_CONFIG_IDLE and lets interleave_ways,
> interleave_granularity and size change while the attached endpoint
> decoders keep their old settings.
> 
> The region can then be committed with endpoint decoders that do not
> match it. If interleave_ways shrinks so that an attached target's
> position is out of range, attaching targets until nr_targets reaches
> the new interleave_ways can lead to a NULL dereference in
> cxl_region_setup_targets(). Deleting the region and later unbinding
> that target's memdev can lead to a use-after-free in
> __cxl_decoder_detach(). All three were reproduced with cxl_test.
> 
> Refuse to free the HPA while any target is attached, and drop the
> CXL_CONFIG_ACTIVE check, since a region reaches that state only once
> all of its targets are attached. libcxl never writes 0 to size, so
> cxl-cli is not affected.


Reviewed-by: Alison Schofield <alison.schofield@intel.com>


> 
> Fixes: 384e624bb211 ("cxl/region: Attach endpoint decoders")
> Cc: stable@vger.kernel.org
> Signed-off-by: Junho Cha <junho.cha@xcena.com>
> ---
> Tested with cxl_test on cxl/next. Writing 0 to size after detaching all
> targets still works. Before commit b3a88225519c ("cxl/region: Consolidate
> cxl_decoder_kill_region() and cxl_region_detach()"), the use-after-free
> case only triggers a warning.
> ---
> Changes in v2:
> - Drop the CXL_CONFIG_ACTIVE check, which the new check makes dead code
>   (Alison).
> - Link to v1: https://patch.msgid.link/20261124-junhomax-fix-cxl-region-free-hpa-targets-v1-1-9229ae407595@xcena.com
> ---
>  drivers/cxl/core/region.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
> index 237172b33f55..8b5a69490c7a 100644
> --- a/drivers/cxl/core/region.c
> +++ b/drivers/cxl/core/region.c
> @@ -772,7 +772,8 @@ static int free_hpa(struct cxl_region *cxlr)
>  	if (!p->res)
>  		return 0;
>  
> -	if (p->state >= CXL_CONFIG_ACTIVE)
> +	/* Attached targets hold the current geometry, detach them first */
> +	if (p->nr_targets)
>  		return -EBUSY;
>  
>  	cxlr->hpa_range = DEFINE_RANGE(0, -1);
> 
> ---
> base-commit: 32af7819352bae9c690ebe277a44eceb501d5c68
> change-id: 20261124-junhomax-fix-cxl-region-free-hpa-targets-0838a7a4e93d
> 
> Best regards,
> --  
> Junho Cha <junho.cha@xcena.com>
> 
> 
> 
