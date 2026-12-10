Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796862708;
	b=QRa07fOu841x5etch7+QgVg+8QoxHiBczpdnwov2AHylwxEynADg0iglvMugYp2DUnnr
	 7uQy8QGezj3W8t2SFNHkMZMfAUn2aremftMGZBxPiQpuTxsO29js/w28EjZagSzkVjJQn
	 /45qgWmJJXZ+mXRzw3x2fC9Aky2cEY3x1tSa+UZdh8taktPF+qMOuQ7o9XZwk8bvQQSLb
	 ZXTdcKZUOFKMqKIYQ1o6I2Lss+HjmfdPicB09Rdq8bdCKyNvq9Zm+JjYBM0bORRNEEKPR
	 OkoD6qo7qhz5dUy6axmk06heD6g8+7GrUH9DFmx7WGu11eJuudYi3chd5PeGqhQzSkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862708;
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
	bh=7r5BkXYMLqCx4+fMjep8ZLdfn0A3GHd3NYeSCZXVyhQ=;
	b=VeqkQ2mCMUaIfEuwpgmWrMYPmwGwVb8WBdECNrRE4/XHeT+/Cm0umq70JNO5vo4fVpcA
	 pERaS4ZG2IEVEkY+TtYxWigmCertlglmD0tk3n1Op1FbzZRObkq5+zUAk0Ng9PjS984ZD
	 weRcG2CrPPYw4wsbMEiCwXApMpb8Iia4HUq/OT6/QKZVV6EVffs5EmIJmO28LaWKY7T2L
	 BXerHd3pYaLMu0uxms0Djt1GAXOnKKxAZpTOyvOTdf0oQyb7TBDKJKGMMPz9Zl1Vuyz7k
	 /X6AeiXFsLVqNs5VsvrNuedJ2Zyruecu0/uDdTYkDB+OEkHONufJyScgoGl4mqTFvvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RGpgmzWv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93FD5606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 10 Dec 2026 00:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93FD5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RGpgmzWv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796862708; x=1828398708;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=7r5BkXYMLqCx4+fMjep8ZLdfn0A3GHd3NYeSCZXVyhQ=;
  b=RGpgmzWvgc69WyKH/FLYGIT2g3UbigbEcGH9ZBF5xXBC0d36Pyr3PBgW
   K+RbFZg97vHx7v+g7O0BummH+4OhFGytlAqSfKLr3Gwr2aWfugqn6QXTr
   0+ynOYAw41yxFlOQzAbGRNMNr5r/dYF4jnl112ll0NP17fyLkro5N5f7c
   /gzM+bzWKmWw1hai5O/71hWOs0tuzY9fkc44w+8/FHw56K6iMl2aIp3/d
   ON4HHU6DA5Xz5JmX5CA3/aK7vRqHAlucBVUN6L22pegBj37gVu8Twel1Z
   qaIMj/DR+xKIgs7pghJ+ZpzUvvpExCS7DxUXjvpBsM3AODbHhPqGJ24hB
   Q==;
X-CSE-ConnectionGUID: EM61s4UfSEizkSCNrwNjAw==
X-CSE-MsgGUID: EO4CO4+MT9qH6f819+A2Xw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5895648"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5895648"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 16:31:48 -0800
X-CSE-ConnectionGUID: 8CnNW4edTvquaMaLj6ZXPw==
X-CSE-MsgGUID: tm1p+oz+QFG+7NcZ3citmA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15617372"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 16:31:47 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 16:31:46 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 16:31:46 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.27) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 16:31:22 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I9X8mkqlqWl6/8fdkWvnJcYISDeJ723bjVJ/mAImzvs2POIDXZEeM0ZM/v+oz/J3u4p9vzKjG6VLAE4RSXbPZNDckRj+2lj02bqOqN+n7TKf4wme8GBQj5/CV3GyFgaR00rcu/gakVaMtXs2oMVuiq2VuRAGmdXUePTqFAvetFpXcR6+ikG7qgxKw3BfvksTdK4siSifLHAwqez7D7squwqk8oesziBmMPmVwrc7PLTwO84qMmxG0w+r0roM8GVT9sEkYLXWDBnoHc4/8/CB6FX+CFJGBVevFr2h0xXN3Rl47lQtxH8KOzfX4wRv5M6Q2idz8oeRvfl89oYLz1THqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7r5BkXYMLqCx4+fMjep8ZLdfn0A3GHd3NYeSCZXVyhQ=;
 b=vrvQVX6zAKHCnqZa0dYUO9eAWj+AnlEKyO+yu0CSi84WlTSR27BMn+ySZmjW2AUGXs42mw4GZPnsNnzzHsMcPltZgdHhXZbumnWMiJfgxzvdHwDNhnRkFKfG3FnZIXwu8bWLZZPGGPjGFcM+mrI2ThfxYVFUtOGMiTuxT5K83TN7h3WaC8XMQ6b7TTrC7Qb1Nrkc5SNfCWNv601ufaFZTvrK9kydMqWWY837Bztc7XzxX1sICf0sBpsCB37W0soU/gunRHE5d/zpi15UoXfzfzyeSqqd7h/oW1U34V2zYiW8iksVsKIXJhsIdxB0tTBoTgBFeH3ndI2gruhI7kw8hw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by MW4PR11MB5871.namprd11.prod.outlook.com (2603:10b6:303:188::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 00:31:14 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3%7]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 00:31:14 +0000
Date: Wed, 9 Dec 2026 16:31:10 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Jonathan Cameron <jic23@kernel.org>
CC: Davidlohr Bueso <dave@stgolabs.net>, Dave Jiang <dave.jiang@intel.com>,
	Vishal Verma <vishal.l.verma@intel.com>, Ira Weiny <iweiny@kernel.org>, "Li
 Ming" <ming.li@zohomail.com>, Richard Cheng <icheng@nvidia.com>, Ben Cheatham
	<benjamin.cheatham@amd.com>, <linux-cxl@vger.kernel.org>, Sashiko
	<sashiko-bot@kernel.org>
Subject: Re: [PATCH] cxl/memdev: Avoid divide-by-zero in cxl_fw_write()
Message-ID: <axnyznO9UmHVelAW@aschofie-mobl2.lan>
References: <20261208232600.710265-1-alison.schofield@intel.com>
 <20261209232138.604cd29d@jic23-hlaptop>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209232138.604cd29d@jic23-hlaptop>
X-ClientProxiedBy: MW4PR03CA0004.namprd03.prod.outlook.com
 (2603:10b6:303:8f::9) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|MW4PR11MB5871:EE_
X-MS-Office365-Filtering-Correlation-Id: f2d84a30-bbd2-4a00-9c1d-08df5654e5d6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261021135927099003|261022075727099003|261022115727099003|261026121527099003|261026140227099003|4143699003|11063799006|56012099006|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: /0WoXMkr1wjWsjTGWhx0x40+NHg0oQASlFlZGlHbakFSk8a+/0FveOpb8fMlh7tz3FOdxkcKYrO7Q4X6r1osGZ4YYQy0TkEBOdSzL1eGuYqblbOKbOFgiZueItoJOkhsHalx/an80dW/JXPaIo7IR4FqeCUY6K3KkIlw3choWvOPRakP4Q6WnpAjvkhgY4oBtwoxEi0QCPZTRPWNVI2gVXWwJ/KVL7E/3K0PwK61xaOzJT2SKs4ER/FAMBoWj/yjByt7j2rZA5CTdN5n+GYU1vaH3FrG/+nPriOzUT2nywjF0Nr2duUVEiB2Vol/7Pd0TnhADtDzFZ8vJDZzQsgYQhh80LQvHswoRhqWoq+C2cpacXfZLbXkycS7DV/zOvmV13RQMQgPcLKUbZ6sGx7WyaxJBYptqSQe52ItqIBPBT+7/Oq+IrXHeQSFPEF3rDMtNsbVgBt/x7et2ybx2fV8ORf7VuvFjwdNY2qRqTPZ6Ys34LoG4xem/5iebZBuf6Q7LDTVLJOauPKCyGygPMCkohkg8M8VK3YTpm/YpHPb//x3K8nyHhw1kS/bWyYzy9RKt9cKk4M/zWLIg65EokgNgFtdfkId+XlYrkkVY0MRb34=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261021135927099003)(261022075727099003)(261022115727099003)(261026121527099003)(261026140227099003)(4143699003)(11063799006)(56012099006)(261028144727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?obTcE9qQOCNSaMs6G7uAsZ1rYGGvEZXEjZaGKwPj0b6wwK/cgHnQFHOEk4Mi?=
 =?us-ascii?Q?/JBVgHEvgNbu4PrzYeorH3k/ZR2JEutuQEAQp/JZw0fEbPsEDwcwtONuYDL/?=
 =?us-ascii?Q?C5QS2+iNIHu/57QIOGcWHdk26hFHDUJUptvItWpR8daJVeh8qeM4CaFN0Cf+?=
 =?us-ascii?Q?3KB7V8GdXvow5rhxU1YDD9+MHF8Yg8UyfZFl6WRnpF2qcBeSQ4ykhvQRE55r?=
 =?us-ascii?Q?9GhtflxeTceC0yOyEXzA3ZOIYm8gI5mj3XkmvsvjXqFwMSc7rYVf4GJex2AU?=
 =?us-ascii?Q?XIkpXRo2JKFXeYpFOLRDjA7lAuVQmUIJC29gLRcb87S8UId3PH9jgRKNT/mM?=
 =?us-ascii?Q?9sDrHACsQmH6B0Ubz8+HOtpUOXvUta/lHKdkoseeEVi9aHwIE/EaQfQeXtT0?=
 =?us-ascii?Q?Ij6ozVJXbmu4K9XUL3VK7awkKA5pX3Q9HmmECmiizAyvL35u/FkbrysUQDEl?=
 =?us-ascii?Q?xuU15dNHXo3nKESQS28RbxB6Kiz40s6r7Aed02m+SvDRNlW2xhuuwoSWUXO6?=
 =?us-ascii?Q?GDcPEkNrH81wib/YdhviWbTEwlIv9FFV3UZJxZH8WaIX2gcEsjcTNlc1+8hm?=
 =?us-ascii?Q?WgxOJBjXqaWybViTXaLbLrxxL5bHexxrNQIWP+sMbH7sFqmXdrIQJFaacsV8?=
 =?us-ascii?Q?860u6enH/5LBTPQR6S8hmQ9dfPU6meXKRRcILkSPPD4a9B8n8mKc8kLUDe7I?=
 =?us-ascii?Q?LO/gUjQYtrrolhP7f4ck8og180cVdYws15DTRwDVuzCAmUsXLUi3o7SpLQ+V?=
 =?us-ascii?Q?wyC4c2JqVHD3WQOLisJ6gYcj8N3TBu9SpgiJjc88EqpKc9uqsxh26rpBguD1?=
 =?us-ascii?Q?kgR7ECdlPAPXD+hT6Ooa6r1uqYRwbnKyHfe7sEt/6k/DbHGUC06uqLtEI+AK?=
 =?us-ascii?Q?gfFhWlrdj3ZgdQ6r4+2lbmBH13cQrvMWhwkLWxc+Nqso6xTlrQuWKPaUExu9?=
 =?us-ascii?Q?awLCCuYn2AD/a5vnYpdngUXp8M6nnEFS+l1aSTRH+eqnNv8Lt7b+zo0Qb6U0?=
 =?us-ascii?Q?SK/OEy4VYBvG+FPtVlr1a6JWn6ZvW8NYCfQm0vPw1dX20Csj969bijvnAkWb?=
 =?us-ascii?Q?W4bbrKgrejaemcOQNRJYAoIasy3XAP1DYv5N+D28QJFHPMk075dvbuZ+M0Ti?=
 =?us-ascii?Q?nWgWidMqwoAsRyIJGqKblkeG/3v/ZmY4ykt4sRqF3rYgLooevG2xU7dvlUsu?=
 =?us-ascii?Q?MBXgADUy2TrFhXcaopeoNJWgFVQMaQ09CjEwkBzPNPu8hM3NlOTP1xK1FmlS?=
 =?us-ascii?Q?bMvmGUoyYcr/U8zH27idwQl3ir7RYgmxlysLVtbw5+cQ7cW6/D6tpZceM9ZO?=
 =?us-ascii?Q?81KMpmXETV66BMeCbFFCpxJPogqFqgftgcI4r4xiFbh4nlYPowsWenZingjQ?=
 =?us-ascii?Q?65GbZWs2Hf/njpd7NGyQdPrC+377jwRn8WXTA0TkWaxldaGzFivEPyqT3vgj?=
 =?us-ascii?Q?HuQiff0WXeo7K8idTolM6LyLjkoZtnEdaxLbjiShZqqX4Epzwv1n3oidOhsq?=
 =?us-ascii?Q?Dd9kF2TfPPwBa+NQzKAdFCxzdWgoevZiV0t9FkhqEXBRgieUMtHdVjW0km76?=
 =?us-ascii?Q?j6lGQAR3RrTEoWs8zP/Y34WXxL8ii//e/Ju0bZU2/EWkHbaVJ7vzzpQ3X3r6?=
 =?us-ascii?Q?3W7qbbM4dUZA/0XyVCbpbGuNZAgHND+goYE+wCMH7t8KpHbOjctMiNe6i7DZ?=
 =?us-ascii?Q?HG+o4QwJXia6oKklWpYAxc19/b1CSfK+WmrIZ19tWyiOnChyniGFEvXasDFz?=
 =?us-ascii?Q?B5rq5S05sGLA1FYbAAKqwjhjKA79ihc=3D?=
X-Exchange-RoutingPolicyChecked: MoZkP16GkmSHBLR+29zaMMBFtM8GaSj5EFzUDtxVlaIuVEXzVyTL3f7seTDnGoJjXhpKFZ+r5ccprwF4UOx6BqesPT5EWF9k3v49buIOweXFvPe/TLaxVr23AYxaIZJCKsc5XidR1MQ/6k7kpN6loxntps8KvmGBm/EgW6izNbwJV/Cakot4+O8Qk3YWBZBTts2669NvjjPD/I5kh2nlJsT0KzwLolhhwgW+RSExFq5YHYrXSgiNKlWGJgQjQrmpLb4EXD1SjTnJD0Xk+XVM2QNILkudGvoq1QctwrNQda9lUJRfHhcbp+UCoJHzhRXWPZ6HSmSYtJzdHcPsgc26CQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: f2d84a30-bbd2-4a00-9c1d-08df5654e5d6
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 00:31:14.5476
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AELlUIOpxfoJwwcV7lHpWlqksgr9nO/Ubdc1BaDG2o7kVqpREI2/zP70c5ALS1MNtwGE9c+5Pivp/72VBYZmaND2BsWpYbMX/4nutl/R3nk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB5871
X-OriginatorOrg: intel.com

On Wed, Dec 09, 2026 at 11:21:38PM +0000, Jonathan Cameron wrote:
> On Tue,  8 Dec 2026 15:25:48 -0800
> Alison Schofield <alison.schofield@intel.com> wrote:
> 
> > Firmware upload uses the slot count from Get FW Info as the divisor when
> > selecting the next firmware slot. If the device reports zero slots,
> > cxl_fw_write() divides by zero in the upload worker, causing a kernel oops
> > or, if panic_on_oops is set, a panic.
> > 
> > Reject a zero slot count in cxl_mem_get_fw_info() so the upload fails
> > during preparation with "preparing:hw-error" before any firmware data is
> > sent.
> > 
> > Fixes: 9521875bbe00 ("cxl: add a firmware update mechanism using the sysfs firmware loader")
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Closes: https://sashiko.dev/#/bug/linux-12d8d0ce-1cfd-4890-a5da-6f902e768a83
> > Signed-off-by: Alison Schofield <alison.schofield@intel.com>
> 
> I don't mind defence against bad firmware but generally I'd consider that hardening
> not a fix.  The spec clearly states the minimum shall be 2.
> 
> So false positive report, though clearly no way sashiko could know that without
> access to the spec.

Hi Jonathan,

Thanks for the review.

I've asked Dave to drop the patch from cxl/next as I want to revise this.

With your nudging here, I looked at the spec and see this can be better.
Better to check num_slots < 2.  That'll avoid the div by zero, and also
avoid the invalid count of 1.  '1' doesn't oops, but it is wasteful
because we send the entire image only to find an invalid slot.

NAK, because this will get a new/broader Subject line.

-- Alison


> 
> Jonathan
> 
> 
> > ---
> >  drivers/cxl/core/memdev.c | 8 +++++++-
> >  1 file changed, 7 insertions(+), 1 deletion(-)
> > 
> > diff --git a/drivers/cxl/core/memdev.c b/drivers/cxl/core/memdev.c
> > index 787988e92965..b9947fcf3f45 100644
> > --- a/drivers/cxl/core/memdev.c
> > +++ b/drivers/cxl/core/memdev.c
> > @@ -901,7 +901,8 @@ static int cxl_memdev_release_file(struct inode *inode, struct file *file)
> >   *
> >   * Retrieve firmware info for the device specified.
> >   *
> > - * Return: 0 if no error: or the result of the mailbox command.
> > + * Return: 0 if no error: or the result of the mailbox command, or -ENXIO if
> > + * the device reports no FW slots.
> >   *
> >   * See CXL-3.0 8.2.9.3.1 Get FW Info
> >   */
> > @@ -922,6 +923,11 @@ static int cxl_mem_get_fw_info(struct cxl_memdev_state *mds)
> >  	if (rc < 0)
> >  		return rc;
> >  
> > +	if (!info.num_slots) {
> > +		dev_err(&mds->cxlds.cxlmd->dev, "device reports no FW slots\n");
> > +		return -ENXIO;
> > +	}
> > +
> >  	mds->fw.num_slots = info.num_slots;
> >  	mds->fw.cur_slot = FIELD_GET(CXL_FW_INFO_SLOT_INFO_CUR_MASK,
> >  				       info.slot_info);
> > 
> > base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> 
> 
