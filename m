Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796774790;
	b=QDpliCab6LHG1lMm+2ImGN5acgkziHCON7O05+ArcA7jRggMlHRLcfuQhOfdgx4azlkZ
	 Ib31fIFLk5YKIXBHzIwF1dEWxrO9EXhJMsAHaEURrJ8tjdI5oNhQgLW0hJBL3o+n/2Ywm
	 wGbpRHi4++BZ2R/tUg0pI+m636CMXgox6Jh5xCHoh2mkGUPruN8sF6MaVqYPfFlL/bGbG
	 7Vzdwuz67GrZ+Ebccgrr7w85uzVJxfZlmh06QdxY6Rtq5Qt+qChmpKPTQcz+p7/okKVTx
	 08pCkz8r4mmpfNAow5JjCMZvHbuN9N6L08ca9m/TInE1Kxi69ENislgjUVMee07stQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774790;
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
	bh=tk6Mc5bwJJyqDe1zBMk/mIyooXzpbUFvgfIfcW5of2Q=;
	b=ijt95v6UcDxFUujJtsEP2Mj+crur6OWjNFKtucmzhkjtxAI5HuD9m1traHheTRQT45kv
	 ReO8FWnZOQDDLKh4ZNQvfLSWTEG84KT5ZuIX7l1dfFmb2/fGNqLj2DgVSM0FtsMD/mU3x
	 5ixzsSrrMJk/VmD2NuGQscNNW2cTbVxcnj7C0/cqrujdRycFKtMv8J5WTrCMmEKmrlsiB
	 5G6zRJkGwnCpGSEUNIeGF3EXRW4ifCLEfnxdb8cyqR9M+NuJtJKdB3husaO+qslMJdm/+
	 I4a6SOMyq+9uflyV2dxwaz+M20sc2aMM16lQav/TNLw5lWckL/ODNlH06b8ic9gZ3Og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ipvRaMrM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA2E606A31D;
	Wed,  9 Dec 2026 00:06:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DA2E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ipvRaMrM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796774793; x=1828310793;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=tk6Mc5bwJJyqDe1zBMk/mIyooXzpbUFvgfIfcW5of2Q=;
  b=ipvRaMrM2ADN8IPYDL6YS979/kq4RSYIE4IuEP8nQcWjuFzvSd446ikA
   fN/KaFuXoHp3/jWa4WRsL8luEmx/ydCgWQTuaOQXrrdjcp3AmqdhSAQFD
   e5UWcjFfe50s0YoM3eZIOPxp6ZNBKlzaYZ3rQGJLeuEKKMCqPyTr5b143
   IEkJGjnOV8cTqJypmRi9r1uZuFcNOViYBg6RmUDQtKLrSe6snMA4pyzze
   wmI+lye9p2gi/6NJjlmvn2p6Qxu2rsJX1Lgp8lglxnZdfjJIDrNzs5v0l
   f23/A5B81G16TMEsmHFwWHxZ//hcnen7P1LN/x4FlAgc2mb9FnRpxSoBE
   A==;
X-CSE-ConnectionGUID: AOlsh0FmQ4aFz8cvM3SquQ==
X-CSE-MsgGUID: 7IknE8MeQTSRNH5qrdOPyA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5633840"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5633840"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 16:06:32 -0800
X-CSE-ConnectionGUID: arm7e+4ESdikZ5AHmcQANg==
X-CSE-MsgGUID: a3+ti3MuT+2rnDad8Ik8MA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="17090729"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 16:06:29 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 16:06:28 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 16:06:28 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.53) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 16:06:31 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Zh4lZCJbuVkz7/Ia8i2dorhSBvaySCbtvp7mv1LyKrzu+/mzTXHs4J0RH3k7uwyGkd1gGq8/3LomPWhNRCSR2pqH0wEhqC+SfK7jFNL5ex+FI8Avc8UVoNoxHq9LrUbr3XeZgSNt98EgHZZeEIzlD4NjUnaVkDzWDxKabJnlVHXcwXPrTutTTJVDIS3D7wzH8yuM5efKy0Lt8mhWyLPSAWo1DG9PFN+rHmSdiQ2QAE56eGpfAp37RFiVmpyoYLzi9Fy0CRUKlur9ApPHB8gs4z5M27D7RnrqI3pR84fzYoCTqmENfROHTruYmWdnuCMwl2jEQab8rpQFLwAvocbDBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tk6Mc5bwJJyqDe1zBMk/mIyooXzpbUFvgfIfcW5of2Q=;
 b=mappV1dJ12/wuO4oXA2MmpWqwjpHd+FUZAWmnyWt0jhjdqhfWh9FDfY+u7nI/flsV2EWp8Farf5GzoxgAz1z5ld6m009eGuzkXIT+MkW7bvJe4i+6P7ASz9C7YB4gMEHG8JV9109SiEG2NeTDmm7FpSOfxb2TrsZGiIPjhio1ZKxSaL9mJ2SfDzG/VpjXQI9oob1euib9rEuTzSEnXW99FRlrOJjEXaOYUC0BVYtpELuOIyRgBSDbCKxqv0O3pIGQk8KLz5sdeSmKI3Pnce58EM2CDmmEkKVqfOnSnnEXuxj7L99u+BOR6v7jXswuglkamZwIC/isDxllzn5fqf6GA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by DS6PR11MB934713.namprd11.prod.outlook.com (2603:10b6:8:4f7::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 00:06:24 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3%7]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 00:06:24 +0000
Date: Tue, 8 Dec 2026 16:06:19 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Unsung Lee <unsung0317@gmail.com>
CC: <linux-cxl@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Davidlohr
 Bueso" <dave@stgolabs.net>, Jonathan Cameron <jic23@kernel.org>, Dave Jiang
	<dave.jiang@intel.com>, Vishal Verma <vishal.l.verma@intel.com>, Dan Williams
	<djbw@kernel.org>, Ira Weiny <iweiny@kernel.org>, Li Ming
	<ming.li@zohomail.com>, Richard Cheng <icheng@nvidia.com>, Ben Cheatham
	<benjamin.cheatham@amd.com>
Subject: Re: [PATCH v2 2/2] cxl/acpi: Correct the add_cxl_resources()
 kernel-doc on a trimmed window
Message-ID: <axibe_A4JWvLF_TY@aschofie-mobl2.lan>
References: <20261204135754.639574-1-unsung0317@gmail.com>
 <20261204135754.639574-3-unsung0317@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204135754.639574-3-unsung0317@gmail.com>
X-ClientProxiedBy: MW4PR04CA0070.namprd04.prod.outlook.com
 (2603:10b6:303:6b::15) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|DS6PR11MB934713:EE_
X-MS-Office365-Filtering-Correlation-Id: cc36c345-8f97-4bea-7b15-08df558842f9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|7416014|23010399003|366016|18002099003|22082099003|10067099003|261102123227099003|56012099006|261026121527099003|261022113327099003|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: GhDn3fpyXxDHAxEoMdxUJ2SWbHMuAHdsT/gBLT9+XB+gIkCgfufeCU9yy0lOPCCHf2oBzpxojuwUjzYTc19KSJW/OiplSqcg+v1jzjaelwdQf7G3Z95ExzB3ozvKI7BRdROJpRcK0EXpkMXgPONFl1NFhrUX5Py/sICEP3uXHJ7Ix0fVUdvJAvq1hN5n9AOEuuHg9pbX6O/aLRrCWIGlG8m0vcNdFj1i8AuOxPRjmHMLs8IFhiJWSnFKIRHTGtsrDQ3AhCUt+avqNM/2LpryzLput7wrCU4MlDWWZhBrdnb7TaE/6L/xHcmQ6R3bphat7Cl5tGTSVo/bqn23GpD23Z7mOb48JJd4F1naqotX4X91YOPCyXPO2eOVhFT8qKmPkzCiesQHIqEVxEPuGR0cEYnagxGwKJ+t1HCs0yg5LtTRq5YxEmfHoUB6mnkB09f76RpkgQTzSVTFr5ugY62KbVdqlAg2+prqGBozzuhDSpcg/GLMjgUy1g8s3GNpvpu11vguL4hFDj2OVZBnCx11lMUU5JCb5/iQLfD8XWHmE1dUb8my0Z2PNYnj6/3pFHAbVHo/YzsEyEyGD/jWu9MyERptys8tgaFfHmbJccPeKf/Vrd7S245I0cIvP3M60QxuXG4cm3M1UY1tYSx6wZ2chPLPWu9RAfS3yonwmPjRhuE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261022113327099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?JMJ+UW3GgyI4J2IVhxHI4huNlY9uAMHLG27zRqNCh/JZfkqCa/j0sWdmXQCx?=
 =?us-ascii?Q?1KLLXshOeeqZ6sqgIly9RLTAwTkOdrnAGNBJj3vxtHIqHMmLvIFXU/wPOHoA?=
 =?us-ascii?Q?p3MnUi8K83hkWzeNqgyAwwDnh0Zj9OyIDhGBXgxK6Jr7AZ/mY6hfP0tm5ZFX?=
 =?us-ascii?Q?StyqO0SBEUc9J9BL/zV20reuZKOwBNoAiqknHFatDzNDfe3+1pdLWQX25w8U?=
 =?us-ascii?Q?ZufB+l8a94zFsfsy+9BYUlDmqV4LpV1r+G2ni/1xzXHwQGNOfRhnzlQcxCc0?=
 =?us-ascii?Q?YPrnS5u+cXVF2bbTh05fLBwSimT39jmpPFIgXOZGEXES0bEw3VBO1NgAEZnj?=
 =?us-ascii?Q?TyY+jzYQslAu1gKzxQzucD8zHhq5M3Ct5SKE022NRoR8yhEQSdLBKIhFuc0y?=
 =?us-ascii?Q?EeDZ6Oi/h5vRVj/MO52i3VtbirUqZLw7/eGHGiKG8RmX1wgh9SyEQvY8tSkK?=
 =?us-ascii?Q?0y6amQkEGChYGc1BWWFDLV1N1JW5M4uV7wXVxpInqoSeFcr2GLiimaFlS9Wo?=
 =?us-ascii?Q?9puVMrw1JKPh/asb0iNDvTk4x9TJAaJ8/zk8ncTNLiAkFmyefC20YBSmlWSg?=
 =?us-ascii?Q?Azi85oK8udAtBw7wkttCcWljFVF7Ne81BwO3iyvSY30/yBS0dbx9tterqC+R?=
 =?us-ascii?Q?MPASdpBXWIeBCzp22U2pK70WORQWfc+ccKQkZ9ICQt1O8hlLwdPTbsKYhg/n?=
 =?us-ascii?Q?+kTPRLHhlNPmsxPB7XkWh8N02/1xBiPxcnCdUCcX4hoy3dbw2d4T3o5hhTwW?=
 =?us-ascii?Q?2MQh9LdCMmI6sB5kk2Hvly3tGOx2GSsVUL7/fyldQkYIrZcDU2DM0LZyALrp?=
 =?us-ascii?Q?3zHkhbLnOemC6Li/bSvkqxnnQJO+3GXaChI3fKtLiXGbD7Z+UQZEY84HD0/6?=
 =?us-ascii?Q?EVatNJkPOSt9G8Aajb7Ek5VZyzVkgyioUkq6N/WO6EmLPL4rEOfJkmImR1A4?=
 =?us-ascii?Q?bSxYBMWW50TqoRndnQOajpCGInyRKBfKyrA58skE6CC2+x8G6cjKFAggUVts?=
 =?us-ascii?Q?9aS+oQRPTtmns7Ci4lqseVHT9lsubTLuduGbS7m4N2c4RX16uBzkqkMW3ujl?=
 =?us-ascii?Q?tyjZeK/juGijeEa+B1xg6EMzE6+JfSPX+UQfGBTOphma1Dtq3gSAMUz4NOdb?=
 =?us-ascii?Q?VHqPBJiDuag7b1eix0+ZnfErrKAlBnYllrctVCTclN70+4DbkNY+/bQts6gF?=
 =?us-ascii?Q?JJRZgUT0k/xGgiyd9mYg4El2gzk9aTCj3Zefym0Gzkq1G/lLvxxj3oTtIVK1?=
 =?us-ascii?Q?PrcwnLvoWq3fczJsZl8xEe1lu/kcptjmFZ/PCRpI47/8e8+glEUR1ef401Pk?=
 =?us-ascii?Q?Ofp0aLPF2/5vPoDdl6v4HUhhpQM53SEqhZptRnCsH99nTbzfrxj2rItU6r6N?=
 =?us-ascii?Q?B5Aessissq8vAL/77MUNnWnZbyfrvbmiYn/mHAnG4lCSbw0WA+L/jwQCuga9?=
 =?us-ascii?Q?lmHjLru4EqCNiS+dLaqHxv1G2SmMtSL3Dxmd00FMdyV/Vah640noI7DWrvhD?=
 =?us-ascii?Q?Q8jHWCXxo4SaLAffunyPmADjwBvkj2Db6jFEGEsPIK88giNzttdGtJK/5AWt?=
 =?us-ascii?Q?o1M65SIDCQ02Vrl4mbwb5VVzX7qLQQc2+xUfb7rFsS8Yn1Ypr1OxkH7RG8v8?=
 =?us-ascii?Q?G3TxXaHApACb2QRH7KgOEc5uZp9KXQ1LG0fwmkS11j7aoX7u6szF6xwtaPsv?=
 =?us-ascii?Q?XDhOGmWXiF/LYakLne90vxSmjIRfLYnFDeJS/bIWlsGehh65SnqjgifmgIJA?=
 =?us-ascii?Q?/N5bHWA5hFWVMinxmrlNTn6kKxOOjok=3D?=
X-Exchange-RoutingPolicyChecked: LFmOMs62CPOs3hOfxaNbhB9jv1CTanemp47K3dGkfxdkXaVEpCBC+zM0RofVLI3BeAMnNcxcIlg/VHquiOle8LmFNM+aqAEXgnAJinMrjJUrd+AnA2XjlUYO+Yx+BvYhVtHvIfobo8lN/NDA/0UxNfHZElL4pm6PyW/ZYClSBOc2h3pW2zQFbULMmcloHXKk/HDyXOGNFZ2nS68R6co14LlwBIK8btyO0w3IQHZTckDvPG1FcQOxdqSJobvPn5kKwjGLphryX4sMkSLBKy++uJ2iXrQ8gkbnowGwGJuqnyM0PtgRnj2vSD/gTCSkfwd+HsW15PX20Na3AwDAjLTlKg==
X-MS-Exchange-CrossTenant-Network-Message-Id: cc36c345-8f97-4bea-7b15-08df558842f9
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 00:06:24.1763
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ldCBnY54eaDzg0FRpc+zyXqcrQzAwcW9YAIc0y+82eEiW6e9MLADinShLhNunAjo/0mbZz5psDNX6Ta+QRl6/NHN3832hV9Eod2++NJxrCg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB934713
X-OriginatorOrg: intel.com

On Fri, Dec 04, 2026 at 10:57:54PM +0900, Unsung Lee wrote:
> The kernel-doc says that when a System RAM range spans two CXL windows,
> the tail of the second window is left for dynamic region provisioning.
> pair_cxl_resource() only pairs a root decoder with a window that covers
> its whole HPA range, so the root decoder of a trimmed window has never
> had a resource, and no region can be created in that tail.
> 
> Describe what happens instead; region creation under such a decoder
> now fails with -ENXIO. No functional change.

Please fold this into patch 1, so that the comment and the -ENXIO change
land together.

more below to update in v3...

> 
> Signed-off-by: Unsung Lee <unsung0317@gmail.com>
> ---
>  drivers/cxl/acpi.c | 11 +++++++----
>  1 file changed, 7 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/cxl/acpi.c b/drivers/cxl/acpi.c
> index 13609e2e98..bd04780a15 100644
> --- a/drivers/cxl/acpi.c
> +++ b/drivers/cxl/acpi.c
> @@ -832,11 +832,14 @@ static void remove_cxl_resources(void *data)
>   *	|-- "CXL Window 0" --||----- "CXL Window 1" -----|
>   *	|--------------- "System RAM" -------------|
>   *


This drawing has never matched the text.

Here, System RAM starts at the base of CXL Window 0. In that layout
__insert_resource() nests "CXL Window 0" under "System RAM", and
"CXL Window 1" is the window that expands, downward over "System RAM".
There is no truncated and both root decoders are paired.

Window 0 expands and truncates Window 1 only when System RAM starts
*inside* Window 0. Your patch 1 commit message describes it that way.

With the drawing and the first sentence changed to show that layout, and
the rest of your v2 text kept, the comment should look like this:

/**
 * add_cxl_resources() - reflect CXL fixed memory windows in iomem_resource
 * @cxl_res: A standalone resource tree where each CXL window is a sibling
 *
 * Walk each CXL window in @cxl_res and add it to iomem_resource potentially
 * expanding its boundaries to ensure that any conflicting resources become
 * children. If a window is expanded it may then conflict with a another window
 * entry and require the window to be truncated or trimmed. Consider this
 * situation::
 *
 *	|-- "CXL Window 0" --||----- "CXL Window 1" -----|
 *	      |----------- "System RAM" -----------|
 *
 * ...where platform firmware has established a System RAM resource that
 * starts inside window 0 and extends into window 1. In this case "CXL Window 0"
 * will span the entirety of the "System RAM" span, and "CXL Window 1" is
 * truncated to the remaining tail past the end of that "System RAM" resource.
 * The truncated window no longer covers the HPA range of its root decoder, so
 * pair_cxl_resource() leaves that decoder without a resource and no region can
 * be created under it. The same happens to the root decoder of a window that is
 * removed because an expanded window contains it.
 */



> - * ...where platform firmware has established as System RAM resource across 2
> - * windows, but has left some portion of window 1 for dynamic CXL region
> - * provisioning. In this case "Window 0" will span the entirety of the "System
> + * ...where platform firmware has established a System RAM resource across 2
> + * windows. In this case "CXL Window 0" will span the entirety of the "System
>   * RAM" span, and "CXL Window 1" is truncated to the remaining tail past the end
> - * of that "System RAM" resource.
> + * of that "System RAM" resource. The truncated window no longer covers the HPA
> + * range of its root decoder, so pair_cxl_resource() leaves that decoder
> + * without a resource and no region can be created under it. The same happens
> + * to the root decoder of a window that is removed because an expanded window
> + * contains it.
>   */
>  static int add_cxl_resources(struct resource *cxl_res)
>  {
> -- 
> 2.34.1
> 
