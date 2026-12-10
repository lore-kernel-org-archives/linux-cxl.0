Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796943024;
	b=JpNy7AL31Q4ocWLhnfQBii/Ak6BxJvqxC9fCqUojvVUsiXA3xvRF2rv8yD5QWLDnZQc7
	 tyT3foYn3+pLbX84t3UePnjA1XGgQG7JmBdIV3u4B6q7buaBIgBe+jUayWlQV4VgDR0ke
	 TbJZfRZAoxnlcrwbEmBc/52ZEOAALRcEFPCYmDAqhQRbgeD8plZ5dJ/8HpRFSRikkSM0J
	 6yKxmGS3udSm1KkkoaiNbPKpWKpq5aq/GGhnuascNFKFQ5H9oZKV+v1bfkGMWO5dfUh6V
	 rNlSHqdE+5OLhDM3reHy+sztWjYHTZpCTJr+K4zTtFH3AeL/4QZInBd404HaUfqzDaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943024;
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
	bh=XAFuDXFYYqMXJ4PUFYRJLmwtiH9JF6+bfQ6aOKjKDyI=;
	b=kmPS0SSZCBCId1RcHGBBaze6tY6kEIAVoUzGiElvhkE5MIuW/lxCZ3XwFuC6C3rat/g9
	 2WAMPvWoYlFigG8Fg9/l8mJEoEpLZghAoEedFhPOQHlWRalr9hBEHuAyOA67sjQhuIkfk
	 JfEVK9Q1RXIizhQtEZQ1573QaP55ggsE6/8EHnyj+Zz0pjOCcoEFk/HAxLzhOuVABGImI
	 DzEDaLf2gRXhr0w2qo1DDzPaHoOWcQM3Ay/nlGbAEHy/1FgQRZiOGWagrskWfAdZibmlC
	 GDEJG/Sq+3W1CV60DFV2c0CjC0Tfuk7H22qIfS0LOyAiJL2bgWpcwgzia/BqrSH8dNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RW7SCHjJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 858C5606A31A
	for <linux-cxl@vger.kernel.org>; Thu, 10 Dec 2026 22:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 858C5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RW7SCHjJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796943023; x=1828479023;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=XAFuDXFYYqMXJ4PUFYRJLmwtiH9JF6+bfQ6aOKjKDyI=;
  b=RW7SCHjJGYHFKYw2xnugRLocKR2JHS2Ccs9x1axUFwP1OQWtj5DX72i4
   mAPs9QWtbfX5Avv54BbFUGuRV5qVVFWtbJ8ecPzke2XWQIOZyE1sfkkwc
   kC4OeWTI0WXVDvzlHD7uVQGlgIrgqxyblVBC/Q5LuH6G2tmXo27UbTvAG
   O8I4XvHYIiUQPqZtLudlcPi5XkO7101oLyBSIx+t1a861zjF43icEGFD4
   pKOTOzbYt6wuyqsYm7gaJ+QilWIi4USUAZ1bHeAFJJSNDrGYKdKFtygs5
   G63XGClz/PZOKdFZnAP/S2/8rNl5YuPP2rrRcbrXV8ENUEQFfeTMZ5uvD
   Q==;
X-CSE-ConnectionGUID: xdCnUVIrT9+B2526YWKA0A==
X-CSE-MsgGUID: wV5ss4WsQqemMx0Enu/BQg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5807734"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5807734"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 14:50:23 -0800
X-CSE-ConnectionGUID: 4Gzm5MceQZefIByhCBiwjg==
X-CSE-MsgGUID: OiEKtNb2Qka7+5zK5jDlNw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15715555"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 14:50:23 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 14:50:22 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 14:50:22 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.17) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 14:50:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fcWajH8v6XNj1lHD1hjnNswj6DzSfZAdrHi0zKWfTbBhxeTo9SOp5ndQTL46KAdJ0JMIpvM2ZM5ndmEQsWsKqHycVTAMn+vTNDKLGS+hElEQpbI/g8OydNK2LUSSC82ylzud+ycebowCpqSbofgVM0XpWNIwnri6h1wmIokROtACWZURqJeVxLZqLPKkO8jYjtq+BhYhczqshav8g3lGsrv82+wcsUQX3lqKseIDWhB8eUEzVkyvP+KMEcprYt3HKq/eB+DOn20ZT07LWQzbHH1TKR3KYAy/OG8IFWo3OF6nTAojhFC3b3hgTebLJdoi6aviIbS7cSKkQFkjcSNlaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XAFuDXFYYqMXJ4PUFYRJLmwtiH9JF6+bfQ6aOKjKDyI=;
 b=qirPhDVnPlnF/9KhyPjZQqOZKSG5W5EHU9OZUjKLvyDDD+gjRepCZHf+XGCbwpgONWFPGM3OA63I/EvLSArISTc626V69D6YELbTiCko5qlLwOh547h+7XH9tjVaCehJz961hbE6+CynZS75hVxecHHEI66BESUeXy1AS4uYK4w8phBmmnRf9pp0OOYlvYpRUUOA8npkdhae6j3EB7Fp2FbuU6LQtIHVyASkwB4oKS7NAuRgzJSKoc1egXXgyHnd8+stQr4GjdTitcckA1771/zgRgcvh2f6jPs4YNpFckhv8vjduLQsWNmh3ahHvcyfq9g/kIPnU/ZQSUP0RX1PTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by MW4PR11MB5822.namprd11.prod.outlook.com (2603:10b6:303:185::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 22:50:13 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3%7]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 22:50:13 +0000
Date: Thu, 10 Dec 2026 14:50:08 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Unsung Lee <unsung0317@gmail.com>
CC: <linux-cxl@vger.kernel.org>, <dave@stgolabs.net>, <jic23@kernel.org>,
	<dave.jiang@intel.com>, <vishal.l.verma@intel.com>, <djbw@kernel.org>,
	<iweiny@kernel.org>, <ming.li@zohomail.com>, <icheng@nvidia.com>
Subject: Re: [PATCH v2] cxl/memdev: Report a firmware upload timeout as such
Message-ID: <axssoC3KyCxpzkVs@aschofie-mobl2.lan>
References: <20261208081927.11259-1-unsung0317@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208081927.11259-1-unsung0317@gmail.com>
X-ClientProxiedBy: MW4P222CA0018.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:303:114::23) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|MW4PR11MB5822:EE_
X-MS-Office365-Filtering-Correlation-Id: 0228f551-af64-492a-a808-08df570ff2fd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|18002099003|22082099003|261028144727099003|10067099003|56012099006|261026121527099003|261021121427099003|261026140227099003|261022105027099003|261021123027099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: Y68EOHP05rHE5hBE1r7pwpBefc5jS7khO71u0kkcTabapYkYcMFb0FEOpujrc50tKZ1x9Z5EnmfaDA+yj2z0cZfVss7RkwUXK3uf83fa/B7Sb5mR2iTIV5dv63v66GBsDeLufm00w0KZEFHRwBi8Eyu8qabzbeJJ4/1KVMZaPYqBX1HYYLKWIcjYe+lPAEDMJNiRNesE3Ti5kZL9/uFpOi7a38DnKSNwhrDFEoCRPrneolUqn21IjNQJmhhmtPlSvCKZEhtXxhDKYonFoJKk7jeWO/fB0XwEvKBu29EEWeAYrkVuuG8YwPpecu9CHTRI8qt6MYGNr+/lSrHSBWl/7RC7a2tVP9drlJt19WISL35a30smBwYNT9hzenAoT4/BWHo/8Jx3gaCpj+S0WxWJKwmxFgh4dQKBuNH2EiNNanDyoY+E/wqsU6smelh0af8uJg60jesh47ixf4cCMuRnytH2Zntfo15uo3FswLuey2SouVQ4BZaaB3uXhMBBROBk6mkmxNlcmH0fn3kF1qGon39/lJD6HZG3O8ZGLtMNT8MBfuLDphMT5sNZWIjskVsVh7d20+PCbcKOHuBs7aAXaW7YAZDFOIxt72Ozo3uWg13lluXukfSYf7qLnOgCgwPN
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(261028144727099003)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261026140227099003)(261022105027099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Tu84k3bjueBmoFw1MOKoJAbB/jDZc6q2qFLxg7jHuN9bBZvBplMjp8wu0r2h?=
 =?us-ascii?Q?txVo6KAc8UZilEso/eWm6f9ZgEVj+jkYmryXbj9W/2MVCENVgfTQ10gj/NYA?=
 =?us-ascii?Q?jEdkFZEiTVkA7YuJxgpQaVookHIT2zYgamwYiEJ6XZ9VYnl8ZKURur+gJnlC?=
 =?us-ascii?Q?do7DsKBNyN0GYDYeMmNdbLWvULmTejbXnY2XLXJwEX2ndr2Ty4NxIkIfTLQx?=
 =?us-ascii?Q?egJkQ7Ry0elQ39pm1i4AvclfttAQgjsPN/keeDlOoGKVXyfwkqMRUbSfJFgC?=
 =?us-ascii?Q?TXQVz+I2fLgx4Qx8GnqmtRzVKdsel9QJpOCsjdHexWuX8BekkMwHjSNJiTMc?=
 =?us-ascii?Q?jnrzHm9zFkophu3MVammy1VIQ/Ndg/FgqLG3rSckycvdOfdosbP+MsDu133r?=
 =?us-ascii?Q?Rb/C4b3nHr5B+bF1eM45nGcLXsNa0sZmiqOT456dqyS1iZFfkOZlRTjJe0h1?=
 =?us-ascii?Q?u9S+MYhzg3tfZK7waV+BdhwJR4ljXU022QnJflBjiIwHEhTGdBX0b8RL+Oha?=
 =?us-ascii?Q?lMZSBCJrg7Eba7+UMBsWnF34wUdE6VmCJq0Lm1QpJJcDafaqiXj0xQiiu4lR?=
 =?us-ascii?Q?uNpzN7bRPPLCjujNBllUat7luZavWF+ObdYEzglhD22tjSEKtwqHfigtKt0x?=
 =?us-ascii?Q?yHgjan/0y5KqTxzSBCvOgP1vZWTHZhDiI6JJ6qcpwM5tHyYCnQg7MLyXNVuK?=
 =?us-ascii?Q?5Uv7LTwyUFxmu0lG/UEZ75H66SGh97Do8qX5crlYSncpC3lnqFhIaXbuMOno?=
 =?us-ascii?Q?ohDz332FYk7AvOsxBi87NpsGuzmljJebvLMCJReAwoW1IIMnX7rTLv+apOik?=
 =?us-ascii?Q?0gxe2O5U9DTaowsBvCS/ICGITdBDtYKThDWTOSxSB3sd6G6IswB4c6eKWvtU?=
 =?us-ascii?Q?/2d2/C0i9iF1dMdcbMQyCyL+SwTseRF4dM/9icr8S5Y8d6YApFytxwdzbHwR?=
 =?us-ascii?Q?8hmidaLuKMr30I2/p0ZRYL0+hbNmVbEsntXbxqUCRvDbc7Zlvi4d6VtuuRum?=
 =?us-ascii?Q?0oouzVYzy4wbGHviW/7+xAYDGAuy5nBzKHF/QFKl23hJEat6kc72UL7xrctd?=
 =?us-ascii?Q?fEC+cvqmivutR/2ppWuZpPMYKX2IxCp5O6ZDuBTEBqa/0/XzgZ4rSc7FWYLW?=
 =?us-ascii?Q?jWhgS+F1zKuCwiK8ZN2GaWIRdpzCY8IKrGYd6WaI7EvD2nMSKORNy58ri+Rn?=
 =?us-ascii?Q?dGM+5RZ+QmpbmIQkHog0o98Ta/INYRoOCmzrUuMfzh8uxH7QQb8eHXAobIjU?=
 =?us-ascii?Q?NOlZbaOGx/blKOpOPi4DPkQ9IfpDlmYcLOa/7KCbSxdmwLXI8eJj1MHscCso?=
 =?us-ascii?Q?BXM3ST9VvgW6avq5ajve8Tw8zNaNk3b1FaR2EB7VLjExQjbikHoPZJ/u50gh?=
 =?us-ascii?Q?7/RQq5mRVPNe85Yg+/uD2yhmCKvY7lHNKZ7DswTIJXJKik6nFfFJZd4wSUOG?=
 =?us-ascii?Q?fE9YtV9I5onKSgj+uiJfT54CWAJustLJ3ylpym0IjsrFMp/mSma3FoGGR3jP?=
 =?us-ascii?Q?e9ADwUUIwjeGAlBNoSjmBFxjtD3fE98DLW7AxRtZ3JniOrKeKQk4/p169u5s?=
 =?us-ascii?Q?JmIV1dTGh7xRvYahEfToJBay8LuaBOWZ9Gx5hrT/4Rbxh9+Q7bEh/y+Rn2vt?=
 =?us-ascii?Q?HmbZdXaCclHNqAhmTG0N+LZBsLe1AjKgNEi+jlZOOiS7aM7ujb8NM1cHNAS4?=
 =?us-ascii?Q?pmpLTf7KHKIpQhWM+xElZ4A4tPqL+IaYoIYrIakiD4btQvLjuh+VEQyD5dA8?=
 =?us-ascii?Q?v68ee7OYk2/mW/uVVJgKURmd1ix5mdE=3D?=
X-Exchange-RoutingPolicyChecked: j1h68BYFP4l7+FSd8oDuq1LfdP+6TVisIXd21694U5pDQ80b5iGWz1LOzh9yTLRtShDWFKDBHvMXXMDhEspqEoK01DvMj0WA0V/EnBM3YMlLV3452JHmrD0MAmM3uMm1lDP6Y4yuWhPFPml/yKWnnpFw95LxOKZaTjp+7w0GWJrzQ8JST99Z0WUGgPhlxWVPejoV7nVyHYEPzAh3N2JnOFRH/O0oOxSb/y54YsCNXaCmMlkKosaqD4v110kXz+FO1m1y8II/H58NvhGrsiNXBPv/2Nax1boxFrrRasQ7zyfQb286LefYaP7hd8VYbPuuQX/Tp9YBhwopadb8U4/Hrg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0228f551-af64-492a-a808-08df570ff2fd
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 22:50:12.8831
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bPFd36l6/AeCVX+heM62WxQL80X+KH4Sx0PkLs2XFdqlgV1THW6fGV5k3xLP33c44d15pFNvVAEir4gDsFAuGdslQugrTFpMotK/TiT0WnI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB5822
X-OriginatorOrg: intel.com

On Tue, Dec 08, 2026 at 05:19:27PM +0900, Unsung Lee wrote:
> When Transfer FW times out, the device may still complete it, yet the
> upload reports read-write-error. Report timeout instead.
> 
> Reviewed-by: Davidlohr Bueso <dave@stgolabs.net>
> Signed-off-by: Unsung Lee <unsung0317@gmail.com>
> ---
> v2:
> - Dropped patch 1, per Davidlohr.
> - Removed Activate FW from the changelog, which now mentions Transfer
>   FW only. The code is unchanged: the Activate FW error path keeps the
>   same -ETIMEDOUT mapping. Happy to drop that hunk if you prefer.
> 
> v1: https://lore.kernel.org/linux-cxl/20261204125028.540278-1-unsung0317@gmail.com/
> 
>  drivers/cxl/core/memdev.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/cxl/core/memdev.c b/drivers/cxl/core/memdev.c
> index 787988e92965..24b8fb6276b1 100644
> --- a/drivers/cxl/core/memdev.c
> +++ b/drivers/cxl/core/memdev.c
> @@ -1121,7 +1121,8 @@ static enum fw_upload_err cxl_fw_write(struct fw_upload *fwl, const u8 *data,
>  
>  	rc = cxl_internal_send_cmd(cxl_mbox, &mbox_cmd);
>  	if (rc < 0) {
> -		rc = FW_UPLOAD_ERR_RW_ERROR;
> +		rc = rc == -ETIMEDOUT ? FW_UPLOAD_ERR_TIMEOUT :
> +					FW_UPLOAD_ERR_RW_ERROR;

Please update the kernel doc of cxl_internal_send_cmd().
It needs -ETIMEDOUT added to the return value list.

With that, you can add:

Reviewed-by: Alison Schofield <alison.schofield@intel.com>



>  		goto out_free;
>  	}
>  
> @@ -1135,7 +1136,8 @@ static enum fw_upload_err cxl_fw_write(struct fw_upload *fwl, const u8 *data,
>  		if (rc < 0) {
>  			dev_err(&cxlmd->dev, "Error activating firmware: %d\n",
>  				rc);
> -			rc = FW_UPLOAD_ERR_HW_ERROR;
> +			rc = rc == -ETIMEDOUT ? FW_UPLOAD_ERR_TIMEOUT :
> +						FW_UPLOAD_ERR_HW_ERROR;
>  			goto out_free;
>  		}
>  	}
> 
> base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
> -- 
> 2.34.1
> 
> 
