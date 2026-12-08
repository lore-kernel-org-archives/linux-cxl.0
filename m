Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796690336;
	b=jIjmQohSZ8F7EzeZAxAd9QVZKyA/dWFhDa5aHdQHvNPfYLM690jb3xV8jwgp8qD5n718
	 6YyxAumrLSM/9BkOzU4cAdZGlb8X4a8kG0mg7/omvIZl7mCv563eQYgGK3NhqO68fiqqw
	 7q5AGCv1Z+dGXq5isMO3Cm6Qkls5iuiWQz7xQt2uYwThSfI0rzK54ZpytjzX9zE9c2moz
	 kEKBOc9PsizCjz7ry97/DN54kWlx8UeJG9lJtykqunkzd5Vz5F9Ku3BZtpGuZIpBwmBza
	 mw5NyWoaG5IfPvAoDwC72/2shaz+EVWM++JQkVZx2rgkGSqKEvcNSEiGc/xL223/TOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690336;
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
	bh=snRMiACL1oIAszQrzwQE0Ljb/tm0q/Lwc7vov3eTzC4=;
	b=JdL6OANGhnQtEkFUCV7eG8aMfRZrvOWORvWclWRwUPq3UM1+XjjnhaxLfl0yRnr/36k/
	 BOfUKTf80zHqO8VXqok0VGGGSfiH9HAg9+8RWYLUGvSDbPsGFsBjY2YHSBnM5ixdEemQc
	 T5H9KnXsYCfCU7bJM+3Kv5K53mTbBlcg2pKyq0bRefN0oJJIyCXXjRKpjdi8oDfX4Bd5c
	 zvztt+uAgaVqnK8dcpnkY5irNkQb3ZDf4WCUMDcy4TJc5Q9cpveMAujzr++y0JVVnfn3/
	 ENZFWllS0pbmLv28aUxZhTBOoeTAx6d4wYWLSQGv0+f1KRFznMhozPshFe6A7qVWPlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FQdks+W0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D88DA606A31D
	for <linux-cxl@vger.kernel.org>; Tue,  8 Dec 2026 00:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D88DA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FQdks+W0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796690336; x=1828226336;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=snRMiACL1oIAszQrzwQE0Ljb/tm0q/Lwc7vov3eTzC4=;
  b=FQdks+W0hJSR/IzCSAyjVuIpUrh2xqi67xtC7o/KWYeF/9fZpeVJihNQ
   W6fI29oNpto+gg0PTnWyWi9Y3NZPU+k2s/0DgvLZFdrLEYinbLcuU1yEe
   WtxGpubV83Y0RXKQmwhAqSUz5FA3l0rJzYMh78t2Xi2ArXUFpyLkr5RpS
   Hx34XP025Hpps/B9Uqb1xMgzmUiUHI4LlkH5o80xphIc4kr3+7sJuYjLn
   xtmGXvHYgB4UX8R6wSsKR6p2LBXaoz0713YSIWblfZGnX2GT8SbhOnyTD
   mnZICVtSE6fQvo7bSOXuUu7WNuASViFWhxsoG9bjgLwLmU3NM8DcvOFYd
   g==;
X-CSE-ConnectionGUID: 2Lof9yeiQSiYJAKSgPCUWA==
X-CSE-MsgGUID: jwSQWUMKR0qODkG5IM3k2A==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5535089"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5535089"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 16:38:56 -0800
X-CSE-ConnectionGUID: zaMoJlIDSDyu06WPl/tj0A==
X-CSE-MsgGUID: KwmWBjB5SbGFKzu434m1ag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14714368"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 16:38:55 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 16:38:54 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 16:38:54 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.20) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 16:38:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a9mRXBXUT9j9Wkx4g2ZUd3Z5XrPk9S7sSnvbKPs76wjqI0uKbiQ+AqswrUS/9BIVUts+wHUwpxzq7xSg1hAM50zvvKhvPnu6Aiht5jfVGfg6RN4g7C7JAEbqURXp+E85ef8xCNcupfUb/IRmWYqUWrrlMTPsd/woBLF+ESwO2YIPf9oz52I43TLnQr6zQWwZuCAcY4eVKNHZYAmh6B9UEnNIfFcxLMaT92w9J9PaQF0OMJr5SHbj2bu8qOvyE3aYdEZgMQIW1duZo2Ia4Pl0PHp66y41q6i+R/zYsRVLysCkn7LCzCpPLTdjN4XAuQW98lZ+ig39TZyspZoC96jd0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=snRMiACL1oIAszQrzwQE0Ljb/tm0q/Lwc7vov3eTzC4=;
 b=YbivpE6ZAXmQEsUS9NdCa/p+Gy7lu9BifgV7YZ8M5LGYwa6h8UNx+5WWOtZRZ+6Z/IhmB0YrxVcsO5/wnEibqjALiPmjfRGn61nxcgeRkodaK68tDyPre8DLxw+8la7kZFqXAXkWC9dyNmt22+0Wi0OxJ0IF+/S4eHNNT1Vzoe9qDxX82Sx+s67HthlzN4jndUieMRiuDGqA13IwNJlVNJxzpzrUpFIVAEf9XR4TAvxCAlU19OhhGEfeS2Fw3JpnpB1XgRJSsI+YCO74ziecW2FJu4EcihmcoYnll/el8srdayOrzRwumERK9XkZWsKBccIdzFdc4pw3IwDRj2/e4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by LV3PR11MB8556.namprd11.prod.outlook.com (2603:10b6:408:1b4::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 8 Dec
 2026 00:38:47 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7%6]) with mapi id 15.21.0688.011; Tue, 8 Dec 2026
 00:38:47 +0000
Date: Mon, 7 Dec 2026 16:38:43 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Davidlohr Bueso <dave@stgolabs.net>
CC: <dave.jiang@intel.com>, <jic23@kernel.org>, <ming.li@zohomail.com>,
	<icheng@nvidia.com>, <benjamin.cheatham@amd.com>, <unsung0317@gmail.com>,
	<linux-cxl@vger.kernel.org>
Subject: Re: [PATCH v2 09/10] cxl/mbox: Shout upon async bgcmd race
Message-ID: <axdRk_5hylFeX5SN@aschofie-mobl2.lan>
References: <20261202154404.4016305-1-dave@stgolabs.net>
 <20261202154404.4016305-10-dave@stgolabs.net>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202154404.4016305-10-dave@stgolabs.net>
X-ClientProxiedBy: MW3PR06CA0011.namprd06.prod.outlook.com
 (2603:10b6:303:2a::16) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|LV3PR11MB8556:EE_
X-MS-Office365-Filtering-Correlation-Id: e39768ce-ff0d-4d82-8649-08df54c39ee3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|11063799006|4143699003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026121527099003|261022105027099003|261026140227099003|261028144727099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: qh3GVLF2HI/5H17rD4BKUgGMUKEf2V1vcwyoSALpAHWhXAQg80h1cGpI2HHJU6xy5sn+vRRBkCQaVKWYP1tDqwgQbsepltDDyLEo21giIa9skiZ14fm20px66ThTMHULZClAT5sSwWU8V1TJM062fZDDklb7cpROlQzPv0HsiLRHwccQhmnHsS3WaXAYM+9zfwHV6MfIVtXgk4tnnpCvb3NpiclXRSmIkOvqthscz4suZRIZ+Eh2cgp3IWvRILKDsxI7QkD0JntheK9XCBx25r8ioRazh3FKkabvu9UTktMEDHKzWvec9P7lNbhGgCGUcNJqG2xIfsa92cXORLMAfFAlgnblF1YDNWiW7HHcxAqt+gXafbEwawGyF69wQrCMdhOFYsnP9An/tnNUaVAj9lwsxy6Ri1P1Eg/J1gPHfXRuq2++DnNiuG59abQwZ8aXlU3PFrPB7tISjPdnT1mFY1j5T81hnQB41KIqIJuQSOPY0ZpoDWme1XnqOcd8Scy4ezYSJwSiVhFeCIr9kZmjde8N4TT4gOjQh6azKC62LotvQ3yM/lsvu3oLaoQlorHGIhyjfFMij6/kIBvyYzqFi8q0C+aQW7mFOmP69+6ysCAZ5kK1W/TAD7m1ZL/3VbtM7PrpcydtscRYE2v9H5WrM+0IMSLOvCWMmS21+Nv59yk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261022105027099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?RQypAFirDQRmIm//urp59/7Vq+mSE8gjxeA2o49aBBD21rqgk0+Ve3vmm9Zl?=
 =?us-ascii?Q?bps0Un6AQ5KiuVw+KPlSpE+Xn7hAA7qRflTaWYBx/9Db3S96a4a421DCDGKK?=
 =?us-ascii?Q?NMZzG493kGsT3eMNva0us21jfF/oR+SpTWXhZ64aXkpzyOnEiODD5jUKcOzF?=
 =?us-ascii?Q?UHUKinRw428GIVjm6VbkuBf12YgPUqfOKGH3K/Ed4N/Tu0i1rfg/k4qBAnUb?=
 =?us-ascii?Q?XVU1OmoLeWLT9WlnO9WnIUuSvETaEqDr3YWiBm55GJ/3rjUv8aAvjDJTR9Ve?=
 =?us-ascii?Q?L116ra1XD9zgRrUU8AuYkEDbPV9zU5oZOXkmVA2049xxqyVWozJDnxGhLEZb?=
 =?us-ascii?Q?/6cUxVIDUT/CSKMwP5qpBiua0NXxOdW8ij1LTK8fsH0uNkwX1VU5iBXpCKmk?=
 =?us-ascii?Q?Vm/9ZdG2qTS5B3Le9l8PwQFpDFfygW0MIYW0jNNLn9deY/iwaI4i5IC4/rjc?=
 =?us-ascii?Q?pJU2LpYq3TKSZgURZAZmTT/p4iWHBBmTNOAMOjlwRnI4KJgFrNr8W19rGtIV?=
 =?us-ascii?Q?EQGf+DshKTyKQHttDKK99QRWSMaMMIjWXGISIghx5nMAm7jaaBy3I0+WCCAD?=
 =?us-ascii?Q?Fw6meRL93yctpIA4T61hKpMG3KpeYIYt9KcnGILTZZKBzbN6u/Y/5tB3xvfx?=
 =?us-ascii?Q?fewW/+Aoo27clfuMbCudzDwwx7CcHYRpXRLPV2R2QP3ROZ1ns7uJbIaqKt1W?=
 =?us-ascii?Q?7MUa8zm6gxmsYJ5iJ0g8pbSW9WUNphaj8Tg9l9BbdBOgbdgnQ+svvjRMG3mW?=
 =?us-ascii?Q?OxgehJMrfArWXRfbD9Y3hGJmvRUqe01d/RgPCv2eHOFr2cV+9wHlcMAJfZ/c?=
 =?us-ascii?Q?fKh3yTxg1+kVl/WvbvpBReKSosKiLUzzrV0XUbnQKY0jtLBNE1qX5EZxaytY?=
 =?us-ascii?Q?fpd8eIYZkax42auTktwHcZm6pyolgqgmWYAiTpamAYWqMph9bpmxaH35Abps?=
 =?us-ascii?Q?HVxxs9QFmgFuoAkCi14P5Aa0JLGoHGX8HZEoqj4JI0v5fwUIzU0iDA4WqeMm?=
 =?us-ascii?Q?/Q36ImVrtPLLMpUR9cZOG8gxev6m6G7eGvFe9ekb0oZw+HTQcnwy2yhz5OOt?=
 =?us-ascii?Q?gSwp+6U6pRvWC8j2zD9ecH2xxEDEyNMyNGvm54u+HP6gRNHckdXZ35SFyDG9?=
 =?us-ascii?Q?AYGQmMXjL7fUGZHdIwDWIUr8RFRdmZevAdwQIrHLuCXgiLQrX+Q+EvNmDY+l?=
 =?us-ascii?Q?7GLNnOPATy++SYy+sLuI2Blh1yx9OD+vtAHxiNerxXdEWu5oqACM/gzC4nep?=
 =?us-ascii?Q?Ucuv+IzRKeJ8sFrO0CRwYz5Q3/kFZ2lq5TC4bsIiVmgGGv5V8YPq7k+OyU5f?=
 =?us-ascii?Q?K352PN+T9A6BvKWq4AD4BqEmJK9DtyU1/TJSEeVuKS0LbNaC4TpFIDuQrz6R?=
 =?us-ascii?Q?ao8fC/Qf0dZLq3HuXYHqHOoqkcicbs7BmISqdqAqbQbh13qt0dWF2UIVkNGN?=
 =?us-ascii?Q?PP4djl8+45Qae5SJwoXkllRib9zXDxKHNmKi2YcnzIhj5jVjYaU8L7XlfmPB?=
 =?us-ascii?Q?RtYk2AlUpnI40qUU6JG3ABEHO+v2FEFSPbXiCuROYLabKLNV5qIDBuRdxVDi?=
 =?us-ascii?Q?JExywgTs8gsoW6OuhmQXK5p6BIlxZ72Vpbl/1lN+/QJ4oCBLgTE+NxhaThJ1?=
 =?us-ascii?Q?aKNxdRL3ngJnuyCeYnlPlMlU8N5c8DML9GHmI/QjbLniI4iNintc/F/Mu46R?=
 =?us-ascii?Q?nOi9Sgyn+wYvVjgw3p1U81dkDI03aKTxg6mfgf7D0FDtEgSs+zej095dKK59?=
 =?us-ascii?Q?meYOHOC0dlb95rFPs3Dj8URLQ7ctlQ4=3D?=
X-Exchange-RoutingPolicyChecked: CSesGeImjSHOAqaSSbeGMRacOC6Fyj8xIIKVLNNTlO0iW/SAGek0wDqP4LxHAVmwVcVVAesaWpwb3SioxNcAkOdLh7B8JdUR31MyPok89eqf2N8LN6X0En7i0kUEE8DsCBGmRz8Dt8/r/o4Vw6lKHZTOfkjLiH858O9kPb62IFfS/GtaAXyfwdWZ/z8li/ok7pXc/p+n4RrvrswcdvTdCnyq5IykgXLtONzT7JqnMGNvM1K/7TCcHhDuFah3pfFGanci0497C3Xe+MMQKJux9Kqmdqm7E+2SpilPEkTosFeXPbKOW1iWYe8JIB1mSs1PFxjL9rcg2u86mL7qrlSusg==
X-MS-Exchange-CrossTenant-Network-Message-Id: e39768ce-ff0d-4d82-8649-08df54c39ee3
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 00:38:47.2428
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dHiSmWu7qBu7q1umcwkF2KVvgu9DJ4WusNbLexBS16Wuug21B6hz/BbglStGMfic+oomo23BGNyUCAQH3UoY98U8cWwQkqyY8AxbEAkRrXY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR11MB8556
X-OriginatorOrg: intel.com

On Wed, Dec 02, 2026 at 07:44:03AM -0800, Davidlohr Bueso wrote:
> By the time a command answers Background Command Started, any
> operation the driver was tracking has been ended, either by the
> poller or by cxl_try_to_cancel_background() on behalf of the new
> command. Finding one still tracked means the driver's view of the
> background operation no longer matches what hardware is running.
> 
> This is not expected to happen. Make the condition a warning
> instead of quietly returning an error, as it is the kind of thing
> that is harder to debug further down the line.
> 
> Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>
> ---
>  drivers/cxl/pci.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/cxl/pci.c b/drivers/cxl/pci.c
> index 1cacc9e90a31..a036f327ec7d 100644
> --- a/drivers/cxl/pci.c
> +++ b/drivers/cxl/pci.c
> @@ -344,7 +344,7 @@ static int __cxl_pci_mbox_send_cmd(struct cxl_mailbox *cxl_mbox,
>  		    mbox_cmd->user) {
>  			int timeout;
>  
> -			if (mds->bg.opcode)
> +			if (WARN_ON_ONCE(mds->bg.opcode))
>  				return -EBUSY;

Following up on patch 8...
Can a RAW opcode outside the list still get here after the previous
operation has finished in hardware but before the poller clears bg.opcode?

If so, should this be a WARN? The device has already returned Background
Command Started for the new operation. Who tracks it after we return -EBUSY?

If the WARN stays once that case is addressed, could this use dev_WARN_ONCE()
to identify the device? Same for the warning added in patch 5.


>  
>  			/* give first timeout a second */
> -- 
> 2.39.5
> 
