Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796690098;
	b=Bzcyl81noP/kPuA2WlkIhehpW4fI3IkresubiTO1QuoGKf5kVaeSvMh1Sk1cotkUJQgN
	 7tqbkJqQwpabCVhwSz0+RO/1F3tiKkTKOgQehFO/84FKpGGBizkmYRiei5toqaa2U2FyU
	 sza/j6fX8q0ZPjnwjMiPn5sMPNl2vLAXCgk24GOPqGRX4ecqNJD1pDextvkB+xNYbQ5o6
	 50SS0TWrFGnJVtet+oFHgo5owBHtZOKEb7RXjiuANS8zPx2TvMPD6C5GFWiu8jcxi11nC
	 iBNTuErxy1O+jDWyxMG9lWeA1YrB23iL03CgGRKAWukUnzuZ/nu6+84ImYbO8guM/Cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690098;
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
	bh=GxCn1oZsRuJg+9IlLAZMpcGUVfYYykG474aFCkQBnFI=;
	b=2wSe7UVxMTkGoNoiz8dTaOv1dRWVnVE+T4YpphfUj2bVoJ06AWNmHmG1l0zNxXVPHTQi
	 eOTozqYbj9OVSmEp8dulZG3CF4msmZs3/D8jTLHTRYtyyJ+vJ951vdiNkQfqilaZH/nnt
	 91HJ2UUmAeuAE6XDXCP2qKeVo0TUI2qMYnLzs8Zv7Vxo1TZF4km8+9BLPeKagJCvlZm37
	 zPbeHVExExCeraUcgk09jEtmxZTFMJOMD4fHZyKOubN8PyMztJqd3NT8XDVkkGfZRdYLu
	 jEYREFOsbEZdMowJSJ94bXTJ86ypKQVnvny5bhzg16kzFRQPjLdOkgPoIuet6aseKdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RhRD4S+o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC064606A69A
	for <linux-cxl@vger.kernel.org>; Tue,  8 Dec 2026 00:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC064606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RhRD4S+o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796690098; x=1828226098;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=soH3aARaYUzLtmjP0nRNuuVMQE9flXgTm1ETEz7/QDw=;
  b=RhRD4S+oFS/A3TGbfbI6vvJvJOM67XlzduKhhGB4dO/1SxSSNTcutixb
   KebpxiHCnz4NVKLksAyJB8grQ9izOz8jlNEc0407WsP+cZ4z3DbEtmAhN
   9K0DIQqTue0RBrnDr6/ZCeJGFSAICVHGx8yoXxtJR4M1t2b19XmR/7KvH
   UlZGe1QZYp1xPOu1WB/1/HAjC+9jt2pmZKmQHRNbVhxmoudr0mtafLnH+
   /y9xjIrTQVLGastxNxniCHF8hlmNeCOciseil/KBmwxEDd/TUkozh612A
   rtDJR89waA2KgPGKlVYTrDUf1GTgjFZN8aKc6PnUY6jkq1pzWNWE/Tl8O
   A==;
X-CSE-ConnectionGUID: Mwe7N3cjQIKtoYyKeUkGQQ==
X-CSE-MsgGUID: +lNkhLzzRsiD7tDHMq94kQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="219053"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="219053"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 16:34:57 -0800
X-CSE-ConnectionGUID: HbhH2XwuQwufAp046PPEGg==
X-CSE-MsgGUID: oEwIHoxPRWG4cFGy4w68RQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14886909"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 16:34:56 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 16:34:55 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 16:34:55 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.14) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 16:34:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UHOapWiN7P9p2KL5icOoxfKJda048eaSokyCJzx8zDOaD6wihynY+mYVY+OGq9vAMMDZQ4AtfTubg5wVgmqoUflmBDnXdoiK/8149WTM52guW9IXiOZBbm+wiucGccw9HK7xF4z48n7xy7bqLYaYtNypr8uLm1vzs2a+/pcZQuanB3gJg3EHA/mMNrcFU2Y0QFnODe8U2K5Pm8M6z60Y/3tuOup8dO/SjkK7BsF7mbAPgaNhSeufc5iTPkO1FCOognc3sZZ9AeEM/Vp1vBX5wDC0ZmZTyzfgfNgWMEQRtO8UORFfB3Z3VVRyrx+YjziddgAB2xGPLsjD3GSJM1cQnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GxCn1oZsRuJg+9IlLAZMpcGUVfYYykG474aFCkQBnFI=;
 b=d0KfZJIitTTwp7CYTfdKREqoHfblWZSxXf1+i5O0HDBFEOQxATLJ7WQvqbTyPT7sTxpL3Tuwd1+Z9YK1spzfrOtqoQEkYLSFpCciORo97jshKyYUfdWO7sgWeNLeFhBsTaOtzvrXV+9wl2YjxQJFtvfVnh4n9PABQ7h0ybPAWHxrdi6T5aZS8aH8pa+7+N3uKZDelJhyGWEwIQ9kJyDsc0G4CcifX/Ub3r8rarOKru0QTxuI67Oa5FcaGj0XxnP0rgUUAwUMF5UV4VeWVDzNgYtupftr9764NPS/3+7Og3D1oXFL5vaEt1ICzzZddYVBJO0Z2iRpDtdPUK9zWRs/DQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by DM3PPF4C690C788.namprd11.prod.outlook.com (2603:10b6:f:fc00::f1f) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 00:34:51 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7%6]) with mapi id 15.21.0688.011; Tue, 8 Dec 2026
 00:34:51 +0000
Date: Mon, 7 Dec 2026 16:34:41 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Davidlohr Bueso <dave@stgolabs.net>
CC: <dave.jiang@intel.com>, <jic23@kernel.org>, <ming.li@zohomail.com>,
	<icheng@nvidia.com>, <benjamin.cheatham@amd.com>, <unsung0317@gmail.com>,
	<linux-cxl@vger.kernel.org>
Subject: Re: [PATCH v2 08/10] cxl/mbox: Allow userspace background commands
Message-ID: <axdQoU9exus8LRDg@aschofie-mobl2.lan>
References: <20261202154404.4016305-1-dave@stgolabs.net>
 <20261202154404.4016305-9-dave@stgolabs.net>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202154404.4016305-9-dave@stgolabs.net>
X-ClientProxiedBy: MW4PR04CA0128.namprd04.prod.outlook.com
 (2603:10b6:303:84::13) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|DM3PPF4C690C788:EE_
X-MS-Office365-Filtering-Correlation-Id: ff9579f5-eed4-40c7-8206-08df54c31223
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|10067099003|56012099006|261022105027099003|261022075727099003|261009223027099003|261021123027099003|261102123227099003|261026121527099003|261028144727099003|261026140227099003|261021121427099003|18002099003|22082099003|4143699003|5023799004|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: KVmUhVJDmxKKO3oKTRHu6uOc96zhnFohqqCYd17haoOcH0B/gQwFuDDvXixPC+yRfSLFYtxj3qC/SnQMXgrxIIGrjilqPmh68MO4v1XkWOa/lPEg1AqcjiSql44QYLfoWvWMvPAGYtlwBd4FXWW8LMvr3KQ9jMzaJlmpyp0RCFTWTtvhAyLzdIlKpKqTrT/+yqw8fjZIWw9UbPUCoEqfXo+hDJuyD1qk54G18MtXk8RAPRyrxEMlMQHKAJZckYR4Xrg1yIqS2H/O5XoVoG70cQvF9kQcm2KkNk9QMUfH6S3/G/YX0WKUKDO61I/DUckhoEKa2KI9QVVwWqgiiUWTOiBaJQwg4wQTOao+SRx/2exBExWNfS4AF5I2zL3siLQNlsTV1Fn/33M5YW1E7WE+YtMEEF+5v6G1hD8czsFrflQG9whQBuJno/R/vm3Ys/+ZWjmsh/aFbn1uPD6ZwX5x+YDeHCmhc/XEAMSD3Z/yqcG2bzsM5Y72/kIT5t2Y/hKggInNZdtan/hGZsxWK5dP7TgEZam0rlbPsSJAVHPfDbzIbMnkYMKOKsfP52MG57p4vqNOnet2kshtsBc6VBQThm8TBNt6f49Ht11ReJi8RcSl5lDR0jlLrKuUYI4FC047QbG1poV7sxKlm5YUfqxCw3rdq5RRKcmOTpOT/Q3vGCU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261009223027099003)(261021123027099003)(261102123227099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021121427099003)(18002099003)(22082099003)(4143699003)(5023799004)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?n/guYtrdmmFCPpLSXTA33sjfPX+N7hF8ez/2InJ1DpiCnmYG2PRgzZZ3rDB0?=
 =?us-ascii?Q?DcmFUjXQt1xtrn37lrL+1GEvrOO/T941SwxPH8res3KN3la8CTusaXY3G9oO?=
 =?us-ascii?Q?Q44ATzkfGu0Eq+XyQaof2CRwiubwmtqduzPrlY1uNX+xywev+pUoD9Umsi1d?=
 =?us-ascii?Q?Ak9DLf5+2mXdriIqziKj/f8yAZW8nvmfC75YjRUMhWGalzasP42VMqDxbG6Y?=
 =?us-ascii?Q?1XyJl2xbLBAnQOLpkcENMTfslYtO44ZFobAZV/nkUksttjAAGaZ9W0UcNknQ?=
 =?us-ascii?Q?yuWDm1ZUWYlfKHZk623JavGx1yzxApqAPwnn9Gr+1ewKq1XXOcvXVv0Pnto4?=
 =?us-ascii?Q?4+vJm3skJY1mwwrV7x51Q+iFuMnWRJjwWl7i/qMH6lEYJRvV1W61gY49e6hy?=
 =?us-ascii?Q?foERSCSWeHBrB4ysW75i6LwumdUBeMqDjxKXop7zPafyCjiMe+1+DaCniW5t?=
 =?us-ascii?Q?XCo89M8PXT6dI90m4lUTcASNzaoa3FC1G/WmKhifLnk7UETpr5TCsHqAX605?=
 =?us-ascii?Q?N03+NbvxX8YgUcvh3onmcBTksFT1fN6BCzpbm1m7BCx+JTthXrzzTcbx5/K3?=
 =?us-ascii?Q?M5GTLUlKxA6Ddhf9qfK6tu51ks476uSA0Wc3g9xI1E9c8n0d9xrMxqE2aj19?=
 =?us-ascii?Q?OTAnWubjzOT9Ps8tefklNAwVcu69y+CY1Y39F1Du6fMiwKxcS2SRONOzXIeT?=
 =?us-ascii?Q?AlHvyGKkbUMqPA/jbT/0Sd3DDV0S5bchq1QZyA8zCEU1oK7sVmGIMxuHUeHu?=
 =?us-ascii?Q?G9KuUnE3khO0XUq08c8YnDpVcsoTxtTW6KbdRyC0DG3lHcABeoiop6Vt4YWk?=
 =?us-ascii?Q?sWM5txmql+9TXKIgJo0zrWO29p4A3fNBTRZcz3hxegkKWqFxJmrOdibQ7Cxx?=
 =?us-ascii?Q?VI/DWCmX7G10YBl1eDKL7BqNkAgNRgcbuW02zADgTEh+iDNoPQR5cywh6B/I?=
 =?us-ascii?Q?VExfgDon0oL/AVPuoQEfOzk0E3chR5xKqSlKJJCzPJJhK/SPzKk8DF3YW/sb?=
 =?us-ascii?Q?Ok/I+SYTRU4DZoT6D5OPQRjXuSvQNPs4lJXpNNpy1GmH+4q7PnniGcDU+Si6?=
 =?us-ascii?Q?wxrL4XBQ9PSytqPKvFIQUzz2SofUmgT9wPtbI4Mu2qj7Z5Ga0x+jfqXppTws?=
 =?us-ascii?Q?77bnNeGH4rYPEPJGpUAsAYkoQx/yJm2ECptHo/DYC0SUsl30wYVeVl5Mx2W7?=
 =?us-ascii?Q?vajyG+rzNFaUFH/6rauSj2BA4HCEZURJYMC/OxRDkYTV6lK8VuaKgPLK4vuy?=
 =?us-ascii?Q?Elvc/MYAOv+OxBnIN+u+e2NlBLNe1oYPh/3me+XNLPP1FcHZ0RLGz0gaxikz?=
 =?us-ascii?Q?37Ycua8DFP+JfPG0bLc43x1gQCYjsEjCZaTZ9DM+z/33SVPsF0PDmXMnAC+m?=
 =?us-ascii?Q?MKfMVvIDupT1kS5FCW5uP5zUEDnPyZ7GqeMnpZTkpbaYhFENjVOlUPkyyQ9v?=
 =?us-ascii?Q?98onLPLlK1Djm2NWRc/bDq3RpDFRYnU59gS98AfnnTezPbPAmqnKohNJ3p+7?=
 =?us-ascii?Q?JkzJD6U8fjGjWYRqsTAW+GYlHoDKczpucqfeFBSzpbQbUtqEWTNYwfdGjzqS?=
 =?us-ascii?Q?TULreegain3P5/cL3Z9Tgt72ppbZCJc1fw1xivN0Sv1rwkMy3RfSsv895qW4?=
 =?us-ascii?Q?wzwzDdHJbtAMpIf06V6dg5wb5zLHG1E3aUCx0uJqQdntj9Y/cc7Cty8bIhz3?=
 =?us-ascii?Q?6j5K6yq6+oWeF5LX7ZX15kDBbQrIDBCTSTDvlyBBd+l39QeAeY46YJgpqJZr?=
 =?us-ascii?Q?y1I8tfiCDyFP//DJOgqrGXvrF7c5hHo=3D?=
X-Exchange-RoutingPolicyChecked: Hxy4TDC7fD/EGjBePCPGBM8gGfH9IJZJZulqNX4DFbWiJ5XXCCt2y0uBa+/GMsdVVjJo5IyM8Ga+lqJVjgHTizHhVGKUNOFjwSILw+qdP8odXaDFLvjZRP+XRAgQ4vkCfX/rEUd1WGLkshdn1hTz6DpxI7zG/jQ9BoUPd6ZEDp/denlglgnarRTkRxreCLR1Je9AQm1X2k6bh+curK2Zi/KpxUK/ozTzr6MZcg2Q8loJt2oVAHZFgeWxJ0N5aM26K8hlBdywFbK2DkGEgwBAvvSyBwfR6STcPESSWxAMi14CAR2/Pz+u81iAU9uhTLNPwU8VTVbILV3ufh7viIXpqQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: ff9579f5-eed4-40c7-8206-08df54c31223
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 00:34:51.2209
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SxdL5N7fJlxXk4bMjKaUBQprwiJgHVg1aM3KDBlrAxhQhYZE19d6ebk15swfc6FUgySTjmQp4mo5xnf7iUoO4R9vJQuvG1ITYKMAK6H1fe4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF4C690C788
X-OriginatorOrg: intel.com

On Wed, Dec 02, 2026 at 07:44:02AM -0800, Davidlohr Bueso wrote:
> CXL 3.1 introduced the ability to request that the current on-going
> background command be aborted. As such userspace may be allowed to
> monopolize the background operation capability if there are no
> other bg commands that want to run.
> 

Could the changelog and the UAPI description of retval spell out what the
caller gets? The ioctl can return 0 with Background Command Started in retval.
How does the caller distinguish completion, failure, and cancellation after that?

Does the cancel-on-conflict entry in the CXL maturity map get an update
w this patch?


> The policy here are as follows:

policies

> 
> 1. Give bg-capable commands from the kernel higher priority than those
> from userspace (albeit currently no command). Therefore a userspace
> on-going command can be canceled so a kernel one may run instead.

What does "albeit currently no command" refer to?
Do Transfer FW, Sanitize, and Do Maintenance all reach the cancellation check
when the CEL marks them as background-capable? Could this also say what
happens when the device declines the abort request?


> 
> 2. Userspace bg commands may cancel each other on demand. It is not
> up to the kernel to put any policies in place here.

Is RAW Sanitize an exception here? With raw_allow_all it can be tracked as
a userspace op, but the sanitize check in __cxl_pci_mbox_send_cmd() would
reject the abort request.


> 
> 3. A kernel background command is never aborted.

Can userspace send Request Abort Background Operation directly thru RAW?
Where would that submission check who owns the operation currently running?


> This includes one
> that timed out while being polled for synchronously and is still
> running: it is no longer tracked, and incoming bg-capable commands
> get -EBUSY until hardware is done with it.
> 
> The context of doing the cancellation request is the same as the new
> incoming command, and will always hold the mbox_mutex, guaranteeing
> that any successful cancel does not race with a third thread coming
> in and stealing the effort.
> 
> Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>
> ---
>  drivers/cxl/core/mbox.c |   9 ++-
>  drivers/cxl/cxlmem.h    |   4 ++
>  drivers/cxl/pci.c       | 126 +++++++++++++++++++++++++++++++++-------
>  include/cxl/mailbox.h   |   2 +
>  4 files changed, 117 insertions(+), 24 deletions(-)
> 
> diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
> index 32af282d0fb6..017e1b9319a3 100644
> --- a/drivers/cxl/core/mbox.c
> +++ b/drivers/cxl/core/mbox.c
> @@ -421,6 +421,7 @@ static int cxl_mbox_cmd_ctor(struct cxl_mbox_cmd *mbox_cmd,
>  	*mbox_cmd = (struct cxl_mbox_cmd) {
>  		.opcode = opcode,
>  		.size_in = in_size,
> +		.user = true,

Is this for memdev ioctl only?
The fwctl set feature path says there is no userspace bg cmd support. Is
fwctl still meant to reject it?


>  	};
>  
>  	if (in_size) {
> @@ -824,8 +825,12 @@ static void cxl_walk_cel(struct cxl_memdev_state *mds, size_t size, u8 *cel)
>  		int enabled = 0;
>  
>  		if (cmd) {
> -			set_bit(cmd->info.id, cxl_mbox->enabled_cmds);
> -			enabled++;
> +			/* only enable uapi bgcmds that may be canceled */
> +			if (!(effect & CXL_CEL_BACKGROUND_OPERATION) ||
> +			    (effect & CXL_CEL_REQ_ABORT_BACKGROUND_SUPPORTED)) {

Could the changelog explain that a command advertised as bg-capable is
available by command ID only if the CEL also says it supports abort?
Otherwise, submitting it by command ID returns -ENOTTY.

Does the same rule need to apply to RAW?



> +				set_bit(cmd->info.id, cxl_mbox->enabled_cmds);
> +				enabled++;
> +			}
>  		}
>  
>  		enabled += check_features_opcodes(opcode, &ro_cmds,
> diff --git a/drivers/cxl/cxlmem.h b/drivers/cxl/cxlmem.h
> index 1638798bceac..70037e526e01 100644
> --- a/drivers/cxl/cxlmem.h
> +++ b/drivers/cxl/cxlmem.h
> @@ -427,12 +427,14 @@ struct cxl_security_state {
>   * @poll_dwork: polling background work item
>   * @poll_tmo_secs: polling timeout
>   * @opcode: async running background command
> + * @user: whether or not operation was initialized by userspace (uapi)

I think you mean initiated above.


>   */
>  struct cxl_background_state {
>  	DECLARE_BITMAP(enabled_cmds, CXL_BG_ENABLED_MAX);
>  	struct delayed_work poll_dwork;
>  	int poll_tmo_secs;
>  	int opcode;
> +	bool user;
>  };
>  
>  #define CXL_MAX_DC_PARTITIONS 8
> @@ -508,6 +510,7 @@ to_cxl_memdev_state(struct cxl_dev_state *cxlds)
>  enum cxl_opcode {
>  	CXL_MBOX_OP_INVALID		= 0x0000,
>  	CXL_MBOX_OP_RAW			= CXL_MBOX_OP_INVALID,
> +	CXL_MBOX_OP_REQUEST_ABORT_BG_OP = 0x0005,
>  	CXL_MBOX_OP_GET_EVENT_RECORD	= 0x0100,
>  	CXL_MBOX_OP_CLEAR_EVENT_RECORD	= 0x0101,
>  	CXL_MBOX_OP_GET_EVT_INT_POLICY	= 0x0102,
> @@ -579,6 +582,7 @@ struct cxl_mbox_get_supported_logs {
>   * CXL 4.0 Section 8.2.10.5.2.1; Table 8-254
>   */
>  #define CXL_CEL_BACKGROUND_OPERATION BIT(6)
> +#define CXL_CEL_REQ_ABORT_BACKGROUND_SUPPORTED BIT(8)


Could you check CXL_CMD_BGCMD_ABORT_SUPPORTED in include/uapi/cxl/features.h?
It uses bit 7, which Table 8-254 assigns to Secondary Mailbox Supported.
Should that definition be corrected separately so we can share the abort-support bit?



>  
>  struct cxl_cel_entry {
>  	__le16 opcode;
> diff --git a/drivers/cxl/pci.c b/drivers/cxl/pci.c
> index ef4853296e86..1cacc9e90a31 100644
> --- a/drivers/cxl/pci.c
> +++ b/drivers/cxl/pci.c
> @@ -134,7 +134,7 @@ static irqreturn_t cxl_pci_mbox_irq(int irq, void *id)
>  
>  	reg = readq(cxlds->regs.mbox + CXLDEV_MBOX_BG_CMD_STATUS_OFFSET);
>  	opcode = FIELD_GET(CXLDEV_MBOX_BG_CMD_COMMAND_OPCODE_MASK, reg);
> -	if (opcode == CXL_MBOX_OP_SANITIZE) {
> +	if (opcode == CXL_MBOX_OP_SANITIZE || mds->bg.user) {


Should we make the async decision under mbox mutex?
Can the IRG arrvie before submission set bg.user, or read it while the
poller is clearing it?


>  		mutex_lock(&cxl_mbox->mbox_mutex);
>  		if (mds->bg.opcode)
>  			mod_delayed_work(system_percpu_wq,
> @@ -149,7 +149,28 @@ static irqreturn_t cxl_pci_mbox_irq(int irq, void *id)
>  }
>  
>  /*
> - * Sanitization operation polling mode.
> + * Hardware is done with the async background operation, one way or
> + * another: let go of it.
> + */
> +static void cxl_mbox_bg_end(struct cxl_memdev_state *mds)
> +{
> +	struct cxl_dev_state *cxlds = &mds->cxlds;
> +
> +	lockdep_assert_held(&cxlds->cxl_mbox.mbox_mutex);
> +
> +	mds->bg.poll_tmo_secs = 0;
> +	if (mds->bg.opcode == CXL_MBOX_OP_SANITIZE &&
> +	    mds->security.sanitize_node)
> +		sysfs_notify_dirent(mds->security.sanitize_node);
> +
> +	dev_dbg(cxlds->dev, "Mailbox background operation (0x%04x) ended\n",
> +		mds->bg.opcode);
> +	mds->bg.opcode = 0;
> +	mds->bg.user = false;
> +}
> +
> +/*
> + * Async background operation polling mode.
>   */
>  static void cxl_mbox_bgpoll_work(struct work_struct *work)
>  {
> @@ -159,16 +180,10 @@ static void cxl_mbox_bgpoll_work(struct work_struct *work)
>  	struct cxl_mailbox *cxl_mbox = &cxlds->cxl_mbox;
>  
>  	mutex_lock(&cxl_mbox->mbox_mutex);
> -	if (cxl_mbox_background_done(cxlds)) {
> -		mds->bg.poll_tmo_secs = 0;
> -		if (mds->bg.opcode == CXL_MBOX_OP_SANITIZE &&
> -		    mds->security.sanitize_node)
> -			sysfs_notify_dirent(mds->security.sanitize_node);
> -
> -		dev_dbg(cxlds->dev,
> -			"Mailbox background operation (0x%04x) ended\n",
> -			mds->bg.opcode);
> -		mds->bg.opcode = 0;
> +	if (!mds->bg.opcode) {
> +		/* cxl_try_to_cancel_background() got here first */
> +	} else if (cxl_mbox_background_done(cxlds)) {


Could a new operation already be tracked by the time the old poller
acquires mbox_mutex?


> +		cxl_mbox_bg_end(mds);
>  	} else {
>  		int timeout = min(15 * 60, mds->bg.poll_tmo_secs + 10);
>  
> @@ -261,13 +276,26 @@ static int __cxl_pci_mbox_send_cmd(struct cxl_mailbox *cxl_mbox,
>  	}
>  
>  	/*
> -	 * With sanitize polling, hardware might be done and the poller still
> -	 * not be in sync. Ensure no new command comes in until so. Keep the
> -	 * hardware semantics and only allow device health status.
> +	 * With async bg polling, hardware might be done and the poller still
> +	 * not be in sync. At the very least, prevent any incoming bg-capable
> +	 * commands during this window.
>  	 */
> -	if (mds->bg.opcode == CXL_MBOX_OP_SANITIZE) {
> +	switch (mds->bg.opcode) {
> +	case 0:
> +		/* no async background operation to stay in sync with */
> +		break;
> +	case CXL_MBOX_OP_SANITIZE:
> +		/*
> +		 * Ensure no new command comes in until so. Keep the
> +		 * hardware semantics and only allow device health status.
> +		 */

Maybe - "Ensure no new command comes in until the poller has seen sanitize
complete.  Keep ...."


>  		if (mbox_cmd->opcode != CXL_MBOX_OP_GET_HEALTH_INFO)
>  			return -EBUSY;
> +		break;
> +	default:
> +		if (cxl_is_background_cmd(mds, mbox_cmd->opcode))
> +			return -EBUSY;
> +		break;

When can this return -EBUSY? Doesn't cxl_pci_mbox_send() already run the
cancellation check for every opcode this test recognizes?


>  	}
>  
>  	cmd_reg = FIELD_PREP(CXLDEV_MBOX_CMD_COMMAND_OPCODE_MASK,
> @@ -309,11 +337,11 @@ static int __cxl_pci_mbox_send_cmd(struct cxl_mailbox *cxl_mbox,
>  			mbox_cmd->opcode);
>  
>  		/*
> -		 * Sanitization is a special case which monopolizes the device
> -		 * and cannot be timesliced. Handle asynchronously instead,
> -		 * and allow userspace to poll(2) for completion.
> +		 * Special cases which monopolize the device and cannot be
> +		 * timesliced. Handle asynchronously instead.
>  		 */
> -		if (mbox_cmd->opcode == CXL_MBOX_OP_SANITIZE) {
> +		if (mbox_cmd->opcode == CXL_MBOX_OP_SANITIZE ||
> +		    mbox_cmd->user) {

Could the comment give the two reasons for using the async path?
For userspace commands, isn't the reason to return after submission?

Following up on patch 3, what happens if an opcode outside the fixed list
returns BACKGROUND after the previous operation has finished in hardware,
but before the poller clears bg.opcode? Can we resolve the tracked state
before submitting the new command?


>  			int timeout;
>  
>  			if (mds->bg.opcode)
> @@ -323,6 +351,7 @@ static int __cxl_pci_mbox_send_cmd(struct cxl_mailbox *cxl_mbox,
>  			timeout = 1;
>  			mds->bg.poll_tmo_secs = timeout;
>  			mds->bg.opcode = mbox_cmd->opcode;
> +			mds->bg.user = mbox_cmd->user;
>  			schedule_delayed_work(&mds->bg.poll_dwork,
>  					      timeout * HZ);
>  		} else {
> @@ -361,6 +390,58 @@ static int __cxl_pci_mbox_send_cmd(struct cxl_mailbox *cxl_mbox,
>  	return 0;
>  }
>  
> +/*
> + * Attempt to cancel an on-going background command. Return true guarantees
> + * that no such operations are running and any leftover context is gone.
> + */
> +static bool cxl_try_to_cancel_background(struct cxl_mailbox *cxl_mbox)
> +{
> +	int rc;
> +	struct cxl_dev_state *cxlds = mbox_to_cxlds(cxl_mbox);
> +	struct cxl_memdev_state *mds = to_cxl_memdev_state(cxlds);
> +	struct device *dev = cxlds->dev;
> +	struct cxl_mbox_cmd cmd = {
> +		.opcode = CXL_MBOX_OP_REQUEST_ABORT_BG_OP,
> +	};
> +
> +	lockdep_assert_held(&cxl_mbox->mbox_mutex);
> +
> +	/* everything is finished, new bgcmd may proceed */
> +	if (cxl_mbox_background_done(cxlds))
> +		goto done;
> +	if (!mds->bg.user) {
> +		/*
> +		 * Policy is around userpace being abortable:

userspace


> +		 *   incoming user bgcmd -> abort on-going user bgcmd
> +		 *   incoming kernel bgcmd -> abort on-going user bgcmd
> +		 */
> +		return false;
> +	}
> +
> +	rc = __cxl_pci_mbox_send_cmd(cxl_mbox, &cmd);
> +	if (rc) {
> +		dev_dbg(dev, "Failed to send abort request : %d\n", rc);
> +		return false;

Should the diagnostic also check cmd.return_code? If the device rejects the
abort but the operation finishes on its own, the slot is free for the next
command. Would we still log "aborted" in that case?

Please drop the space before the colon.

> +	}
> +
> +	if (!cxl_mbox_background_done(cxlds))
> +		return false;
> +
> +	dev_dbg(cxlds->dev, "Mailbox background operation aborted\n");

s/cxlds->dev/dev

> +done:
> +	if (mds->bg.opcode) {
> +		/*
> +		 * Cleanup on behalf of the poller. It may well be blocked
> +		 * on the mbox_mutex right now and so cannot be waited for,
> +		 * it copes with finding nothing left to do.
> +		 */
> +		cancel_delayed_work(&mds->bg.poll_dwork);
> +		cxl_mbox_bg_end(mds);
> +	}
> +
> +	return true;
> +}
> +
>  static int cxl_pci_mbox_send(struct cxl_mailbox *cxl_mbox,
>  			     struct cxl_mbox_cmd *cmd)
>  {
> @@ -376,7 +457,8 @@ static int cxl_pci_mbox_send(struct cxl_mailbox *cxl_mbox,
>  		 * between while polling.
>  		 */
>  		if (cxl_is_background_cmd(mds, cmd->opcode) &&
> -		    atomic_read_acquire(&cxl_mbox->poll_bgop))
> +		    (atomic_read_acquire(&cxl_mbox->poll_bgop) ||
> +		     !cxl_try_to_cancel_background(cxl_mbox)))

Is it intentional to request an abort based on the opcode alone?
Can some also run in foreground?


>  			return -EBUSY;
>  
>  		rc = __cxl_pci_mbox_send_cmd(cxl_mbox, cmd);
> @@ -390,7 +472,7 @@ static int cxl_pci_mbox_send(struct cxl_mailbox *cxl_mbox,
>  	 * operations are timesliced in accordance with the nature of the
>  	 * command.
>  	 */
> -	if (cmd->opcode != CXL_MBOX_OP_SANITIZE) {
> +	if (cmd->opcode != CXL_MBOX_OP_SANITIZE && !cmd->user) {
>  		int i, timeout;
>  		u64 bg_status_reg;
>  
> diff --git a/include/cxl/mailbox.h b/include/cxl/mailbox.h
> index 691c2ae21ef5..6bc2465a6b76 100644
> --- a/include/cxl/mailbox.h
> +++ b/include/cxl/mailbox.h
> @@ -19,6 +19,7 @@
>   *            variable sized output commands, it tells the exact number of bytes
>   *            written.
>   * @min_out: (input) internal command output payload size validation
> + * @user: (input) Whether or not command was submitted from userspace (uapi).
>   * @poll_count: (input) Number of timeouts to attempt.
>   * @poll_interval_ms: (input) Time between mailbox background command polling
>   *                    interval timeouts.
> @@ -37,6 +38,7 @@ struct cxl_mbox_cmd {
>  	size_t size_in;
>  	size_t size_out;
>  	size_t min_out;
> +	bool user;
>  	int poll_count;
>  	int poll_interval_ms;
>  	u16 return_code;
> -- 
> 2.39.5
> 
