Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796269185;
	b=Ab1caG4dvgUmOnyzIhv8Gi+e2LIR4MloE4+cBZLszfNolIucOWH0ynmrvlxdTxh44hLj
	 SADEOhX74nHlikW2ufpcxg9kAGl3+0V1gCzUlKgquk2bTBXuNyubaMaiass0s9n4cpMMJ
	 c8tgjY/1C95l9Gy6rUej+7NEeXZl4RG173C1FcqgXUVP0VZ0yqW/R9CQiPPJ4d4IIQEvu
	 LtNsFYxTSEoZN6JI0lHyOvu1O/CTdixlXKwqCYKfkpgNS+Z3vpOVI64nSIRfURYDUsqUV
	 iuiT7sYM9sx3F3aNfhm2j54tiSF0IYIlgr8eHLB8rDOw1f9Pch2mJFvCK1LgdPwcfgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269185;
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
	bh=bLi/EegFEOZuDPy4wvmLaOZfMaybr4F49vYUemnRCLs=;
	b=aqw5qcMYXnx2oCdZx8bdEQ0DHIhKhBtr02T3YiMndPw7+MHwX6HDB5eTcQ2r0W/VbhXj
	 YNaiIJEGHOjx4f7lI1NapQnFP2jVKhHj1066O+W70InxG6trpiC/+zXY3g251Pzn2/nwa
	 rg92Asl0XfsmOUGQk2s02Op/u55TerNQ46lt0djhPEkJyqfBnbHpYpVSibS7Ox7jupPYL
	 uO/+XsajMY1pd4p7f+G9uWNc7EbrM+q6MfMAMXixWK1G00T5X6z4kcOrqsk6eQ3gvZL7D
	 JIzluT/5iw8V6Q9lIGWyT6XjBQdyqCfbrg00FZfOdUGvLxDZ6NlOCz0FZo3dJuR037Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SO6CiEKx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B211606A322;
	Thu,  3 Dec 2026 03:39:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B211606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SO6CiEKx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796269184; x=1827805184;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=bLi/EegFEOZuDPy4wvmLaOZfMaybr4F49vYUemnRCLs=;
  b=SO6CiEKxVuK8kdY7M1YDQpt297JpdrobTihh7374I8zFZSGwvzePgfgL
   ss0q7nXnwSmnG8BohMzsWsluCkQGswiz9I8YI4ErLn7W3z0klNjwdKZ5q
   Da+LQhiv9VnvrDOqW4EiguxoKKPgPyJnYvtAujotQJwd+F5CUHlBjN1tC
   Ay7XtC8RvDOD02HmYo4rZMyTFelVEUUWKKch+H5Hg0K8+wtYHfFP+YPBo
   kBfLmgd5jaH7pbqAONaF0mBAvT8NuMWU4U9dIyrVJt2lS2lW+2LXgM0Wa
   5MNnt0WCfYgLZp6FfAohIaymxiWBOoBTrqzUY/b6No9ldp2cM++IUufFH
   Q==;
X-CSE-ConnectionGUID: m5dyBQsyQ0qISukXzlSvJA==
X-CSE-MsgGUID: cmKbDZuuSQ+o0PTQ3TbYhA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5317150"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5317150"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 19:39:43 -0800
X-CSE-ConnectionGUID: KTe5Y07hSVCwrZ9inAdw6g==
X-CSE-MsgGUID: +FSft7dwTuiYSuv95COjvw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="15679283"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 19:39:42 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 19:39:42 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 19:39:42 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.34) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 19:39:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WL9/si8juyihOYUKIlAIT6hjBS8+l5KcWfByeVYdIbS8BQy8ik+RspN9skez18+wWW0RjUn+FJmm2c2OH+BBgowv6sJwpea0ug36q+4i/ZLL9nFh8Wv4V64N6IQK8oxe5LnyLVnqwb+9Xya0K/UOS4ROk8b5iQmxrHHCVT4kQS/f4ASr3YydFJU2EPudWt1Td9fQa6NXwGkgkN3rfid147BR4YCxqK/Syr6NoJbFExesmPqNd6bP3wMAuNx1h4RvUr7NQDSZPr9apLiOcwu2hB7Xt6L578eDNKyHMJ2cy808ws/iKTg09cQG9qZgr8ZwqokS+xKCLMshMH14foUAcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bLi/EegFEOZuDPy4wvmLaOZfMaybr4F49vYUemnRCLs=;
 b=ZlPJu5GTZvMvO4uYt5H9ZLh+ZLSFTc35Rj0f6YyMAL6+SKpPHSf1UQ3UlD6kOfin7Rhci8zvuBeOmFRx9o1T9uVK8xwoKxfli5VjA0vvpuOquBkh1JsP4xhyiBMjbftKUUgMSDZK67fQQAd8wHfF/O7xbnfrtkj1fgw76sU6cPlQXJbU+ckh3kb6a8+cTjQGhqwvbtPYzTEr/ln0kfqTSGaB5Ttw8JBOivN0UQMKD/NZN+/k5b+2kw4zqvhOVRt/BOAJhm9QbAG1DH//RTgLMDH26Ummpd2a9SeSmfxDzbVW1jzgumyLcX1pK4YiUay0MLgfdNKrYiU2LafNSlKxkw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA4PR11MB8891.namprd11.prod.outlook.com (2603:10b6:208:56d::20)
 by IA4PR11MB9417.namprd11.prod.outlook.com (2603:10b6:208:569::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 03:39:39 +0000
Received: from IA4PR11MB8891.namprd11.prod.outlook.com
 ([fe80::1128:c90e:54:e8f1]) by IA4PR11MB8891.namprd11.prod.outlook.com
 ([fe80::1128:c90e:54:e8f1%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 03:39:38 +0000
Date: Wed, 2 Dec 2026 19:39:24 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: <junho.cha@xcena.com>
CC: <linux-cxl@vger.kernel.org>, Dave Jiang <dave.jiang@intel.com>, Li Ming
	<ming.li@zohomail.com>, Vishal Verma <vishal.l.verma@intel.com>, "Richard
 Cheng" <icheng@nvidia.com>, Jonathan Cameron <jic23@kernel.org>, "Davidlohr
 Bueso" <dave@stgolabs.net>, Ben Cheatham <benjamin.cheatham@amd.com>, "Ira
 Weiny" <iweiny@kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] cxl/region: Reject freeing the HPA of a region with
 attached targets
Message-ID: <axDkbO2ixy_-VUbK@aschofie-mobl2.lan>
References: <20261124-junhomax-fix-cxl-region-free-hpa-targets-v1-1-9229ae407595@xcena.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124-junhomax-fix-cxl-region-free-hpa-targets-v1-1-9229ae407595@xcena.com>
X-ClientProxiedBy: MW4PR04CA0355.namprd04.prod.outlook.com
 (2603:10b6:303:8a::30) To IA4PR11MB8891.namprd11.prod.outlook.com
 (2603:10b6:208:56d::20)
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
X-MS-TrafficTypeDiagnostic: IA4PR11MB8891:EE_|IA4PR11MB9417:EE_
X-MS-Office365-Filtering-Correlation-Id: 109d660b-0e5e-4876-1a3e-08df50ef0e70
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|11063799006|6133799003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003|261021123027099003|261026121527099003|261022075727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: f+HA7HbQQCpdc35jg102bKLZn6XbxSxCnpt78u+jM9o7Mz4lIGZvDAfNv1ArRicsVLZWotV8lruBB2RopFAvdGjKRZVdjWEb2BnQyxogyFzSQiSgxDNkM98j0DxWSFW0ngUMZgkY/Up05yPHWUfd+qShSwmUlgqmx2hQhJLTg2adqlqb6iw+kXxZAGRsASMqBgN4End39PRwOLd+s0pdyKN3xHiPghosNMScnMy5KURbygMwkJO/uSzpC86dsqph8uuHkhdubwol9BNSvlH0i/0tQsd401zZDo5VuP3nVDwX1uD5oJn1hm0hq4DBrwDcu5TBXq5K4nKRT5UJUpAeYtSgrCEGjZGHDmVaXgwDvm9xvu0BZymnR2+mlEO39A2lHtmMXCPdaBXe7Yvqac8SQUnJ7TDMrZfkpwlqRkPm+ji75uwXvpy77oxhlr2xotJTql0WR3UAa2WTn0yhqAB2JeWFnz+jVnRJP7/Gl4g3XIjzBKFnRGedWQxd22Qi4/1eRpdA2BnrYdp6EjrGl/eHLQnFJq/qEyfBAyfM/CLnKwzaCUpyl04U/gbwiNaX1KNYNcbuyjRZ+e7XuRfTmVf8yDsaB6KHcl7m+Q+TqAAofFRUPC/gcL1noYrb2r/jTTY22aZw6D7fArHbZaqwCg7tcvS3phXyHnz4eX8QBCpaC8Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR11MB8891.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(11063799006)(6133799003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261026121527099003)(261022075727099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?bkwWW/efZTaowFf4J0xvY+02IKHRMaujQQiwMg55Rd+gX3ZSASjkzIl479+P?=
 =?us-ascii?Q?pyZjYS0IoFx25E0S1r7bmleRP3Pbe2i6ea25L5/lMhGTlI6LQXTpzmGoqnoN?=
 =?us-ascii?Q?O6EQgBXaUsX7Vb4NL/FQALuRy2x3suvLFefW9BBB7geNaYKOD335S7IBnRml?=
 =?us-ascii?Q?m+5qXNXf0opufq37+VzHqkwM1NuAP3OW9sQXCKVVDOEM+23R3pPi4xqgaYAu?=
 =?us-ascii?Q?WIBN/jf0qHPcofYivWwSh44XsP+t42SFz6T3xWVwNhmaqZuJc+e+YUgN0ZX1?=
 =?us-ascii?Q?BE4fTRiC3pzYLAEkaSF3IivvhtwgsM8e7Vv2PF3cXNqaRSqKTQ4sgmdnwGxW?=
 =?us-ascii?Q?FlpUzxvaP7lrZGe4zJ2veXpbB/dGygsOQrD1/qqdPKoCo37E0Weg2vgMybNm?=
 =?us-ascii?Q?XodLU/436UecwEabUPusxXDL0NDzz9Qdty5zZFMua333L0SIjjTHwvirKU6n?=
 =?us-ascii?Q?c+vIjC+OARYIjdj9NgtS+Vrx9Kpy+nwEioTzt3lA52tNn0D3C0ACtjHg7mFI?=
 =?us-ascii?Q?DqRLRyyVl6c0onWxi6YFeGoszX8gHHS8pc/Tj3P50WKnMmiRCQZyVUFeCBL8?=
 =?us-ascii?Q?zTr7AEag6ay+GhrEqxeCCwRb/ZbFV+HsKrxlLNeEvCL+s7tA9iv9aDPF5OCN?=
 =?us-ascii?Q?DSU/3MdNsLAMZxGUmWwqJ3CRm5HdCo3MQ6ZospXn0XT1/ElYUj1mWVev/9Ln?=
 =?us-ascii?Q?wZdLwkrX6uwjhIpug5eTdwQ2aj3plj63FuboJFnTpawUuRGPG788Echmr4UM?=
 =?us-ascii?Q?vBgjhMl9KDF/4g9iyeDc3awacGl5Y4wgkJNCSQBEyHywhuWfb/DYeETMyxFW?=
 =?us-ascii?Q?h8huOo6QzO3DA82dRXu9cJQajsfIVLuQkaOitw0src9FebnZJCNJ4FJojPZs?=
 =?us-ascii?Q?q1jYCtswOEx4zhGRMDj6lwxYvrHkDG7H4rr7GQHl5rQ9CrOwHaPXOeJ6j66H?=
 =?us-ascii?Q?yfNb5+NtYTvIYEmAqI2r/kjQqTKs8MojSnq/19zt/str3C44KiPWavNd8DUA?=
 =?us-ascii?Q?ABLmEpzHjvKZYq7rXq+TuAh/YIyXixsBz0XLOuBFPEhDhnjeqwCmRscqb4HJ?=
 =?us-ascii?Q?R5tpm8nk5FXLAbZDjZSQON4kpMf3AaxayTVkr6Ec14kA88IPyrY/muGChTeN?=
 =?us-ascii?Q?Qq6rWqkUT1H0ydgiAYbtC08gAj1af909AFTm6mG7uHWe4X2U93Oyrhs/X5N5?=
 =?us-ascii?Q?ldYNmmgUk2+diNBkatgte2PkqFFQOnSeybjCHouVnm3j5P6fA5Lz/28Q0iTU?=
 =?us-ascii?Q?jSu/WOAfrS/AAVBfTWzJ3mNiHfGphs5VBlmn3JzJGsCGVTDweq23PdkIaDPK?=
 =?us-ascii?Q?pFoJ2v5nFeUX/5JBMicp10FisRfinrN1yhAAZwdrQOD7i23h0JREWU8/hllY?=
 =?us-ascii?Q?h9adbLeVIrXl01jVy31mUNghufcWgtKjw/Qfi25oDVAbCQPKmGpmOxy3VJJf?=
 =?us-ascii?Q?lGZot28LturitvfS5WjywV1WI1O6Duv1ctwdlKyM1HCWi5LxUVQvHqrc/ITb?=
 =?us-ascii?Q?xDkSH3Pb1TIop5RHVwOGpkOGw3s8LJOWO7FmNh3ObWjHtJRYRcLFG5BT85Tz?=
 =?us-ascii?Q?JkCGqMZKYw/sCfRpjEHPKMvmYeYfBN9qPTG3vFzKXWJSHxcnp3jZqScO/mlw?=
 =?us-ascii?Q?5q9G2doVHwKU7pNMsfHGFhBq+XhZTBIXH+thDBDkqdQVZ7q28edPTs7Tp+4a?=
 =?us-ascii?Q?QM7VM68h5k/pS3zVWGag4tcDie3SevR5ihM/R3Gk/8xRqy3w2Xe0a8M5GmCB?=
 =?us-ascii?Q?XNtSBxVguo+l5Yy6WN3D+15/b2gMiMg=3D?=
X-Exchange-RoutingPolicyChecked: oh3ySd+xwXLycekuOI/g97zolGmLzwST7JNPTtu3Lfdf8uwlVnJwko5abXICnp+YwUAOTKG1A5YJOu/Mq/WbEaLBRcwDdeZykkg/GKixZ+EhwI7SUyZPwct/Yc+57dx48nP1b2sMJhu6X85aip+DnqXgEGkMaLU0jIKz6ZDxvFTF4PwaeY2Cskk1IZdMJ4EwIRYZNwy0x+mofNFvalpwYSS31efw2ldyI+4jfn16CE7/Okycl5LCz5ECKvYFBs4cPGvBAxgosUXn//q1lVDnFDBrAXhKiH6+9QtkxMdhke929waQ1lSbnPTAHYD2GBtYABuQ8yUjkpKZ/Lc/vA3edg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 109d660b-0e5e-4876-1a3e-08df50ef0e70
X-MS-Exchange-CrossTenant-AuthSource: IA4PR11MB8891.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 03:39:38.3553
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: z5OruZA6YzfJKEgQaRtNRKyQ1h37kO0lcAU8GKt3ubNRLMlbxzvqrTq/VQM15MlDf0CwBqXoQZ5WXx7ZgTCoPfxiug1qMBb92CZQhYEgYHA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9417
X-OriginatorOrg: intel.com

On Tue, Nov 24, 2026 at 06:15:47PM +0900, Junho Cha via B4 Relay wrote:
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
> Refuse to free the HPA while any target is attached. libcxl never
> writes 0 to size, so cxl-cli is not affected.


Hi Junho,

Thanks for the patch! Great minds think alike ... that would be you
and DaveJ. DaveJ passed me patches in this space to look over and post
but I am still fussing with them. One of those patches addresses this
case, but I see no reason to hold your patch back. Let's get this one
in shape, and applied and I will continue to work DaveJ's set on top
of it.

FYI DaveJ's set addresses a more broader case of the kernel handing 
out HPA that decoders still decode.

I have one change request for you below...


> 
> Fixes: 384e624bb211 ("cxl/region: Attach endpoint decoders")
> Cc: stable@vger.kernel.org
> Signed-off-by: Junho Cha <junho.cha@xcena.com>
> ---
> Tested with cxl_test before and after the change on cxl/next, v6.12 and
> v6.16. The patch applies unchanged to v6.1, v6.6, v6.12 and v6.18.
> Writing 0 to size after detaching all targets still works. Before
> commit b3a88225519c ("cxl/region: Consolidate cxl_decoder_kill_region()
> and cxl_region_detach()"), the use-after-free case only triggers a
> warning.
> ---
>  drivers/cxl/core/region.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
> index 237172b33f55..53965f1e4719 100644
> --- a/drivers/cxl/core/region.c
> +++ b/drivers/cxl/core/region.c
> @@ -772,6 +772,10 @@ static int free_hpa(struct cxl_region *cxlr)
>  	if (!p->res)
>  		return 0;
>  
> +	/* Attached targets hold the current geometry, detach them first */
> +	if (p->nr_targets)
> +		return -EBUSY;
> +
>  	if (p->state >= CXL_CONFIG_ACTIVE)
>  		return -EBUSY;

I suggest removing the CXL_CONFIG_ACTIVE test.

After your new test that state check is dead code, not defensive code.
It's going to make every reader stop and think about whether it can
still fire. It cannot. Every path that puts a region at ACTIVE or
above has all its targets attached.

Please v2 with that and I will tag this one.

-- Alison
>  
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
