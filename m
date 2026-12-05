Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796434246;
	b=e9/MGxoKVq4XsD1FMOnQlnTBrfjWZ9AVuFjj/YR/OMasL0CkNAPrJWHhgJDH+9yOROCt
	 6YKn1chgWc7a+O6Y0wlbHsxyzbTCDiobi5gwUpldpUZyMwuqPW9MRbBuKKGWD80KiKBc7
	 ytyLN+LRjrWOrD68SUqwgN1gfs+qINrbYCyTNNVTsntJBwvYvCj1gYZ6JInWmF4/6FrGj
	 hN++bFDyC0jZanVGO4n4Uc3RAvN1Y2ZI2F5gafhmW3vbpHcr5yafDgcoDlDnwUmJAEcTd
	 WW6HTmI9IuwWmDwxUkykzBSR58ATKrP/EXflQWtyGOg87hdCQso2JqCf66ZZtwLzxbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434246;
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
	bh=FDvA4pUaTD4UiZyeF2LU9MGYYqepf5yrBGDdf4ze8iI=;
	b=foqb34ZxmD9VfzSNWch7sSQTbbRCyVqgqIy2Pa6tnvl3oAejHjLwkd7IPdWj/g+3LFJJ
	 a9Z2SnrJF83EuiChSehTWKLdVx7N2BHNcppB4yEvs0a52IOW3DRmBByT4EKzHlivFRhsV
	 uwe7sXFvqXVEEoymjGmlaXia6dA5bdhYx4N+RncnzdYtkLOd8vm90LrBm8PAt54jumebd
	 VHOKAMSOr9B98Gnn2WdeUYFE4+1ZWkVkhB1mQBj2341YC1aQFhCrNCCS/Cr2XuUzYIDLf
	 jMcc9/Dr450Yp5sROWZrJv2qaZ8Mp+TR6ZOr0LkP4Z8kvh3cPPxFbyvTBjd2o1N799A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Dy3Zhgkf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC355606A32C
	for <linux-cxl@vger.kernel.org>; Sat,  5 Dec 2026 01:30:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC355606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Dy3Zhgkf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796434246; x=1827970246;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=FDvA4pUaTD4UiZyeF2LU9MGYYqepf5yrBGDdf4ze8iI=;
  b=Dy3Zhgkf43e75g3TVKtJ56drFnp2/U7vUufUvt1zZ7042g3tDTb0b/1a
   iVZCyP7XWgF7H81Yk2JiHkXEtjBGDjuMmGuRUkQPyX9Quh/dD36ZZKErk
   bERjpiIRn1srRRS2/iEhzVLjd/zm4GGGn+rog+sggdj/O92JfFSbPPTbq
   SH8EuSYAKOwn982ZFhxTPYKJ3fnEG8QSSDwk0Ca6YoqxSbU1hk27fmMpL
   y0j3vClld8WVvzv6BTdViKX+uS25gUNcdpkEcq83fj1TKxuI96sBnBjtj
   MlN8P3EblvpOWMh6W7ZImt1eZ9iZxkajtSwBCJs1lLWLCd7KbuWbIXq1B
   w==;
X-CSE-ConnectionGUID: dxqqiBMsTdOWzcRVTpGeTQ==
X-CSE-MsgGUID: CbCz+L74T2KeHKYG3brGeg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5469235"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5469235"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 17:30:45 -0800
X-CSE-ConnectionGUID: isttxwVWQeCFLTaWPvaxMg==
X-CSE-MsgGUID: JvvEL4QYSZSYnTarMDZ/Ww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14018178"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 17:30:44 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 17:30:43 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 17:30:43 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.40) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 17:30:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XRkLWINXuM2HqREAIqiAAJ5jjDreK5fxfBKbCE7Z0BL3t0wgHlTSgxW4RQZyNkeA6kn5QHO7BEPYonXnZ+sMItxv1qrR2qhwrXirfjE8Au5Li29FtQvkMpMftTxOZk3xeOfFOy67uz4a9ikeEzileVxBxXUKNJBvBtITo0PTXCTO2oYTusQuCZklR0QPm5j+Jg5OUCbWwG2epZkwSgnzf6i8Niro/XZiclPmQm5jwAYPHduxUJOsQPeTXu1BmqJO2nD5606QfGCk3NUykFiJFR/3AERsVBGITKAAMs5+5+xDUK7ibZXZpJLu19KZ9Ru5hdJEQVCLjSkT18cIX8wOPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FDvA4pUaTD4UiZyeF2LU9MGYYqepf5yrBGDdf4ze8iI=;
 b=oGigJpZ+dRJK2uuDGFXPC4ucXU5fSFaJAgTmDtERnTLEP7xANKlq6zZrfN4OLQFWoVLBAKDjXTnBg/2YoidebtD6er6xCDLlgIY9NXTJ222t15RmqWkKEjBZjhwBCkXj8DKZUGqWbyMm9ovu3tZ+TsYy7cKpV1VC0HZtQlL7CmChLupzsHbAc9GZTvDTZL8FjeXLhEsxDEIAxmuKSok5Q2t3oGv228495y1836Ztjuc2FJ2Lcu5txLURrU5NppRohfJbDOxQbzLUOi7l4ESqltlLquAypz12bhWDpDEwrlN4evyf/WTfZ+qjvtluAWzXTiDSp899FVMFiAgi4A/N+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by DSVPR11MB9958.namprd11.prod.outlook.com (2603:10b6:8:3bc::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 01:30:41 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7%6]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 01:30:41 +0000
Date: Fri, 4 Dec 2026 17:30:30 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Davidlohr Bueso <dave@stgolabs.net>
CC: <dave.jiang@intel.com>, <jic23@kernel.org>, <ming.li@zohomail.com>,
	<icheng@nvidia.com>, <benjamin.cheatham@amd.com>, <unsung0317@gmail.com>,
	<linux-cxl@vger.kernel.org>
Subject: Re: [PATCH v2 04/10] cxl/mbox: Decouple async background handling
 from security
Message-ID: <axNpNi2Gtur0Hthn@aschofie-mobl2.lan>
References: <20261202154404.4016305-1-dave@stgolabs.net>
 <20261202154404.4016305-5-dave@stgolabs.net>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202154404.4016305-5-dave@stgolabs.net>
X-ClientProxiedBy: MW4PR03CA0020.namprd03.prod.outlook.com
 (2603:10b6:303:8f::25) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|DSVPR11MB9958:EE_
X-MS-Office365-Filtering-Correlation-Id: 85de1624-3465-402c-ef23-08df526f5f87
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|11063799006|4143699003|6133799003|261009223327099003|261009223027099003|261009221227099003|261009220027099003|261009221727099003|3023799007|22082099003|18002099003|10067099003|56012099006|261022105027099003|261021123027099003|261102123227099003|261022075727099003|261026140227099003|261021121427099003|261028144727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: 7zc12TRXPQC6tr9zORAIXS48r2yO9ksVctUHaRpQSQpe6cFuP1yWPMgQffev7MYfNo1AfBI3UXuGQF/aeK5ZKFGIyQSAygrQoefwX9DXpEy4wsWz/VLKSzmpFRfd29tLyuv6UD0v7I8ynaMi1P+ZagP8//nIBXN9QrvL5oEsmQIY5X0FNZ0HN3Y3Wp4LocP0OznL26tR+tayjIHVi9VfcsVubsPEpdaHx29Lx+sPP3LOpFFcChmujXJVcSoGLO9KPNjPl9HaZA/xMmotltymCQ77LiQOaTzH9vhYFOvgoDw7mDVbEcmVjcQJcUd3khrIKS8QgHdy1CxCWBC1d6+l20ciSbmBgq7Lku3FwNWetMUHGVreBiKsOCfnzYpgeGQwYv8OOeM8iayfnGU0Lr3NbsVWkBWIT5XHQKVUnwEyIZIqr6x+MvO6uQBhMDpnkgZ8VfYnWtk/DnTaV8XDzv1S8/TPSFZgL5O3jF08GYb4xbhH21yLWQ4qnRsNRspecupeE6Rmxe1Tcmu+vde7hqFS7UTtl/bab8FwzSU7b71i2aut556jRu9fX9CsBi4nNmO5wBmYEqAArpGb1IVXz9jh95UjZ4UKxaLUjCizO7kPQhhUoqKSxeCNOlL7eUZz8kZ4wO4bpSYiYRkOR3F08RLhEipv2+u4sBLaVIrHfgu4rsY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(11063799006)(4143699003)(6133799003)(261009223327099003)(261009223027099003)(261009221227099003)(261009220027099003)(261009221727099003)(3023799007)(22082099003)(18002099003)(10067099003)(56012099006)(261022105027099003)(261021123027099003)(261102123227099003)(261022075727099003)(261026140227099003)(261021121427099003)(261028144727099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0fzBw4YLvdwCTac9ZRXPuQ4bbZr4PX9AXokD36Z691PdeqqT7y+yyahWrFHA?=
 =?us-ascii?Q?Sybw70M+OJ7ceJWAjmRH8/joJuDA+TBIqolhEWR+5q/Y+bGX7jVm9c/imcRN?=
 =?us-ascii?Q?jB5N+e+T+9yXDOr075cef3sBnmlU/V4crkXKKHe1bUpg41FmLchPDLKZhuw2?=
 =?us-ascii?Q?IAHhujP+pvkMqdmmVOGNJPr0bx+JrWkqhLgKF0fs5pJU+2pFje+SR5ds2fDB?=
 =?us-ascii?Q?jhhmFcw7kqzD5cvRRVf2wR+MgHruXAANBUgmNhlIalzz0tcw79lZIbDaUwUD?=
 =?us-ascii?Q?LQt/P95PyIQyyrYAFGMsCizZuWMq6XHs9yc2UmwW2vWrY0NKCkWMsp9tYiui?=
 =?us-ascii?Q?nkErYeo1zuOPILhAVRQoM0lvOIetBL4RZODsve6JCPGqTI2lF3MJbiN6woW5?=
 =?us-ascii?Q?xcnCqXO8OtPq99zaP0wIBW4ei50bO8ZO3e8np08e6PkIXiwiOO+qsga2izDQ?=
 =?us-ascii?Q?gX+7U3A3FY3pvdBqUninSXC4IqEuTeC3HFXGgXwBRwTZj8PrUhhCtLTellqj?=
 =?us-ascii?Q?q7ZX7+rSGtOz3pHNqkJK22mI+e4UmfHj6Z+l8LJFBJXHy+Eau2mMGUf4okWu?=
 =?us-ascii?Q?xmZGi7zXYxZ0dfVRwrLQ8Glu/nDGj+QHdja6M83WeA+ZymbHk7rDMyefHyex?=
 =?us-ascii?Q?aDEFCYaiq6WTAHtgKuqduIPPDeZyz8tAy+sULhhnRk6wuf06EGjbPxIhTEnH?=
 =?us-ascii?Q?YPy6A9rBpxXcPHaWLudIRHPDd01q0aVq6n2NgLlBvKpKGaEj6YKhKHMkHp4u?=
 =?us-ascii?Q?Uw4TbCcn/rWH27sLT/bjw3DoafUzP0e8F7Z8RpFclU8WmMLp2w2alnLq9UvH?=
 =?us-ascii?Q?jQt1MAvNn6veXoHzSkepyU9N4idXaZV6VKHqvv2X5PyCegCgsmauRrc85kRI?=
 =?us-ascii?Q?txFWr9O/NP1WPQZHo1R1sQyO1yKKzTtWdvXaO+boD6ga0iWwtscXOZxMadqo?=
 =?us-ascii?Q?CddpvOAxwVwWvRNXqSgd10ca6L+qxTkTdYWatWictBodrh+2zBz5S2w9izx9?=
 =?us-ascii?Q?vaC/OqGZBxkXYI7OqkrjxCXOT9HoYhlvi3E4WdFhBvFd9JniZMbTmA15jRjP?=
 =?us-ascii?Q?C65n95UNHQuT0zzBJsYIpmikoujwb3O8I8FyRCsBWNB0BaIBrVkM+J+J5Yed?=
 =?us-ascii?Q?ZjlFvpjeXfTZMDobM/+I+8GtFz3EYxdC0FfiqlhanARL6tNnmNG2p10rKkAn?=
 =?us-ascii?Q?WUqemj3ABbtJXNFf8UlLmJzdj8NShqXTHALeBlkNARmmovWAJGTistZZOU+L?=
 =?us-ascii?Q?p8CplHnlqRI//SCGzQmKbbxfR3eFxlylZYTRAAQnG+c/NwH0kU+2NnhYZhLi?=
 =?us-ascii?Q?jGJeHnu74COZj+QBqXpQxpjbOaETZ4pJZUzgqKTwinhA4ZzX0hKvWI7LOq3v?=
 =?us-ascii?Q?BosO/NPlYaUgvpMhpExsUnQ0zOG63yvolF1P945STs+OTkc4aIrGZq6vJZbN?=
 =?us-ascii?Q?PxWtQgrovO7h307DGYVT9sKpVJKavka3LOqvQlO12EtYgKDsox4cteh9LUqS?=
 =?us-ascii?Q?oasrYJ9WHMwXNajI07nlTYcqeI+2LhQdgni1RfsXot5BdThj4RymS86klx/m?=
 =?us-ascii?Q?X+ZHvHegYVmQd7/Z2Z+rVZsIAqjEHXXbflTuMGbhqly2IUCHzgHFdFEDNalx?=
 =?us-ascii?Q?p2ExEWv6DWLi8QzVLYU3ATPhV38d9+dGD/xKEdSFWOToaCA23Ip8BfiYLjn5?=
 =?us-ascii?Q?qK55M7zA+yD74JighMAHnfGFOBvc4uwg8mI09maTn3OPMfHVxvstpJXDVMSI?=
 =?us-ascii?Q?BFAV4zoQ5wkRFc7Ta/3/q682KfU43uU=3D?=
X-Exchange-RoutingPolicyChecked: L/xKVtWoQb6+60fmvOgvBCW2iMcj5RBEzqnvKuPLHfOg1cLFeoJDGX2Y3HnuCFvRvww3D6PzTuJf5hYHY2/rEHpQmLdRbQleVlRC5omKmFZL6KKgvBqqux4PTjFXONCr+IwHsxLEMob/lnow+z++zQMCNpimyl7cmkLgua+gWxe+mzWwkGlwqHdecMGV3LMPKY0nTsfcU2nf9teT6Z+kaEVbmpG5aRNWGnqBO3o4fpU5InHT+AAQjthh5bIvV+F7wP69JbNrk9jo8XRpY1REGu2bDw9c1Y2dhAvbZTpR1g5haYQaA1EN0A173P5mqOQe11ziTfbXQOyVLSxD5enXXw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 85de1624-3465-402c-ef23-08df526f5f87
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 01:30:41.0517
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fy30+euYmpnVtsqz35sHpPYICYXcfWTrFi0qHKDy6u4YHiiprkghzESLcqk14Da1Ts6mW7Sdyozzfm8TJdr/qlBsxvJ+EltrBHmrCDdS/SU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR11MB9958
X-OriginatorOrg: intel.com

On Wed, Dec 02, 2026 at 07:43:58AM -0800, Davidlohr Bueso wrote:
> The asynchronous handling of a background command, the state that
> says one is running and the work that polls for its completion,
> lives in the security state and is hardwired to Sanitize. Move it
> to the background state and track the running operation by its
> opcode, such that other commands can make use of it.
> 
> Now that the interrupt handler kicks the poller based on the tracked
> operation instead of the sanitize sysfs node, the sanitize notifier
> teardown no longer keeps the poller from being rescheduled. Cancel
> it with a devm action of its own that runs after the interrupt is
> gone.
> 
> Sanitize remains the only command handled asynchronously.
> 
> Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>
> ---
>  drivers/cxl/core/hdm.c       |  2 +-
>  drivers/cxl/core/memdev.c    |  7 ++--
>  drivers/cxl/cxlmem.h         | 12 +++----
>  drivers/cxl/pci.c            | 64 +++++++++++++++++++++++-------------
>  tools/testing/cxl/test/mem.c | 10 +++---
>  5 files changed, 57 insertions(+), 38 deletions(-)
> 
> diff --git a/drivers/cxl/core/hdm.c b/drivers/cxl/core/hdm.c
> index 6329eb3b9214..04576c08f22f 100644
> --- a/drivers/cxl/core/hdm.c
> +++ b/drivers/cxl/core/hdm.c
> @@ -879,7 +879,7 @@ static int cxl_decoder_commit(struct cxl_decoder *cxld)
>  		struct cxl_memdev_state *mds =
>  			to_cxl_memdev_state(cxlmd->cxlds);
>  
> -		if (mds && mds->security.sanitize_active) {
> +		if (mds && mds->bg.opcode == CXL_MBOX_OP_SANITIZE) {
>  			dev_dbg(&cxlmd->dev,
>  				"attempted to commit %s during sanitize\n",
>  				dev_name(&cxld->dev));
> diff --git a/drivers/cxl/core/memdev.c b/drivers/cxl/core/memdev.c
> index 787988e92965..002f56322b47 100644
> --- a/drivers/cxl/core/memdev.c
> +++ b/drivers/cxl/core/memdev.c
> @@ -133,7 +133,7 @@ static ssize_t security_state_show(struct device *dev,
>  
>  	/* sync with latest submission state */
>  	mutex_lock(&cxl_mbox->mbox_mutex);
> -	if (mds->security.sanitize_active)
> +	if (mds->bg.opcode == CXL_MBOX_OP_SANITIZE)
>  		rc = sysfs_emit(buf, "sanitize\n");
>  	mutex_unlock(&cxl_mbox->mbox_mutex);
>  	if (rc)
> @@ -1301,15 +1301,14 @@ static void sanitize_teardown_notifier(void *data)
>  	struct kernfs_node *state;
>  
>  	/*
> -	 * Prevent new irq triggered invocations of the workqueue and
> -	 * flush inflight invocations.
> +	 * Stop the poller from notifying and flush inflight invocations.
>  	 */
>  	mutex_lock(&cxl_mbox->mbox_mutex);
>  	state = mds->security.sanitize_node;
>  	mds->security.sanitize_node = NULL;
>  	mutex_unlock(&cxl_mbox->mbox_mutex);
>  
> -	cancel_delayed_work_sync(&mds->security.poll_dwork);
> +	cancel_delayed_work_sync(&mds->bg.poll_dwork);


Is this cancel only here for cxl-test? Can the mock cancel its own
work at teardown, so this only func only removes the notifier?



>  	sysfs_put(state);
>  }
>  
> diff --git a/drivers/cxl/cxlmem.h b/drivers/cxl/cxlmem.h
> index 8b0df394d231..e1d028d9af1b 100644
> --- a/drivers/cxl/cxlmem.h
> +++ b/drivers/cxl/cxlmem.h
> @@ -406,17 +406,11 @@ struct cxl_fw_state {
>   *
>   * @state: state of last security operation
>   * @enabled_cmds: All security commands enabled in the CEL
> - * @poll_tmo_secs: polling timeout
> - * @sanitize_active: sanitize completion pending
> - * @poll_dwork: polling work item
>   * @sanitize_node: sanitation sysfs file to notify
>   */
>  struct cxl_security_state {
>  	unsigned long state;
>  	DECLARE_BITMAP(enabled_cmds, CXL_SEC_ENABLED_MAX);
> -	int poll_tmo_secs;
> -	bool sanitize_active;
> -	struct delayed_work poll_dwork;
>  	struct kernfs_node *sanitize_node;
>  };
>  
> @@ -424,9 +418,15 @@ struct cxl_security_state {
>   * struct cxl_background_state - Driver background operation state info
>   *
>   * @enabled_cmds: All background commands enabled in the CEL
> + * @poll_dwork: polling background work item
> + * @poll_tmo_secs: polling timeout
> + * @opcode: async running background command
>   */
>  struct cxl_background_state {
>  	DECLARE_BITMAP(enabled_cmds, CXL_BG_ENABLED_MAX);
> +	struct delayed_work poll_dwork;
> +	int poll_tmo_secs;
> +	int opcode;

u16 like the mailbox opcode.
Perhaps kdoc can note that zero means no tracked operation.


>  };
>  
>  #define CXL_MAX_DC_PARTITIONS 8
> diff --git a/drivers/cxl/pci.c b/drivers/cxl/pci.c
> index fd3db405a6d5..1bc28ad17200 100644
> --- a/drivers/cxl/pci.c
> +++ b/drivers/cxl/pci.c
> @@ -136,8 +136,9 @@ static irqreturn_t cxl_pci_mbox_irq(int irq, void *id)
>  	opcode = FIELD_GET(CXLDEV_MBOX_BG_CMD_COMMAND_OPCODE_MASK, reg);
>  	if (opcode == CXL_MBOX_OP_SANITIZE) {
>  		mutex_lock(&cxl_mbox->mbox_mutex);
> -		if (mds->security.sanitize_node)
> -			mod_delayed_work(system_percpu_wq, &mds->security.poll_dwork, 0);
> +		if (mds->bg.opcode)
> +			mod_delayed_work(system_percpu_wq,
> +					 &mds->bg.poll_dwork, 0);
>  		mutex_unlock(&cxl_mbox->mbox_mutex);
>  	} else {
>  		/* short-circuit the wait in __cxl_pci_mbox_send_cmd() */
> @@ -150,26 +151,29 @@ static irqreturn_t cxl_pci_mbox_irq(int irq, void *id)
>  /*
>   * Sanitization operation polling mode.
>   */
> -static void cxl_mbox_sanitize_work(struct work_struct *work)
> +static void cxl_mbox_bgpoll_work(struct work_struct *work)

update preceding comment w the rename


snip

> diff --git a/tools/testing/cxl/test/mem.c b/tools/testing/cxl/test/mem.c
> index c740372bdaaa..6d01fe9c9453 100644
> --- a/tools/testing/cxl/test/mem.c
> +++ b/tools/testing/cxl/test/mem.c
> @@ -665,13 +665,13 @@ static int mock_partition_info(struct cxl_mbox_cmd *cmd)
>  void cxl_mockmem_sanitize_work(struct work_struct *work)
>  {
>  	struct cxl_memdev_state *mds =
> -		container_of(work, typeof(*mds), security.poll_dwork.work);
> +		container_of(work, typeof(*mds), bg.poll_dwork.work);
>  	struct cxl_mailbox *cxl_mbox = &mds->cxlds.cxl_mbox;
>  
>  	mutex_lock(&cxl_mbox->mbox_mutex);
>  	if (mds->security.sanitize_node)
>  		sysfs_notify_dirent(mds->security.sanitize_node);
> -	mds->security.sanitize_active = false;
> +	mds->bg.opcode = 0;
>  	mutex_unlock(&cxl_mbox->mbox_mutex);
>  
>  	dev_dbg(mds->cxlds.dev, "sanitize complete\n");
> @@ -700,9 +700,9 @@ static int mock_sanitize(struct cxl_mockmem_data *mdata,
>  	}
>  
>  	mutex_lock(&cxl_mbox->mbox_mutex);
> -	if (schedule_delayed_work(&mds->security.poll_dwork,
> +	if (schedule_delayed_work(&mds->bg.poll_dwork,
>  				  msecs_to_jiffies(mdata->sanitize_timeout))) {
> -		mds->security.sanitize_active = true;
> +		mds->bg.opcode = CXL_MBOX_OP_SANITIZE;
>  		dev_dbg(mds->cxlds.dev, "sanitize issued\n");
>  	} else
>  		rc = -EBUSY;

braces on all arms of this statement now


> @@ -1766,7 +1766,7 @@ static int cxl_mock_mem_probe(struct platform_device *pdev)
>  	cxl_mbox->mbox_send = cxl_mock_mbox_send;
>  	cxl_mbox->payload_size = SZ_4K;
>  	mds->event.buf = (struct cxl_get_event_payload *) mdata->event_buf;
> -	INIT_DELAYED_WORK(&mds->security.poll_dwork, cxl_mockmem_sanitize_work);
> +	INIT_DELAYED_WORK(&mds->bg.poll_dwork, cxl_mockmem_sanitize_work);
>  
>  	if (is_rcd(pdev))
>  		cxlds->rcd = true;
> -- 
> 2.39.5
> 
