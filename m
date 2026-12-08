Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796688342;
	b=1QELUV1RSYM/HNy8AVgjzz9dbes6fDVXFe6rdHZMYdCZ5oz7NiSqpZCEpjbfHSMjgBr1
	 3LvKxg7ecPv81UjpSZUCGVbYRmIiQgLnMQx/RsDx2riFxP+v06BziWlLZNyuUKWkpAv7X
	 oYukQQ0rdJoJ+9KbNx2UQYvjb6EvBW/FlGxYWqohgLnQMnGbp67vTUIqg1/kK631HRB5r
	 QD6wEpKbW1TfMgLZ25+3s4idBqo4VgsJhUKGqsNxgSqMXw18MBXasf9S/T8x7IvZXngSw
	 K4wa2hUFw2/MWVd+YKwUpQIBARqazAaf2bPQg5zLJR5SLmWMUJEnCpX71lUMIqACByA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688342;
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
	bh=l6CULBCJ/X8hFX6TOVJXg+nVM2MW7EB88WoDmRVS8No=;
	b=TKjvE0n5DTyKGiivm6gd56S54yGUg2n+NMUKg30+9c+WlaiwT5mbKbvww0U/QRt1Fb6Z
	 dVdPiTR08XvOzpMrk+WjzoKUtxA4ja4Mlf4JidvYbVv2MfFpvE4xKi37qyb+1PVDtI5qk
	 5mLj1GZ6LYe9Z3GWz9qcaXQWOihcXtdSInIoeyy7l51xlkDnlsALvJ6GKEZht0Zi89PUQ
	 9KxWACFHLzmCM957l/kQnS+4wXghMqCORUuNtB1ncksBQ1/rlrLwAPdsS3oQzMMwEB7tR
	 Bx+guez49NRSdnwFaC7Rru8pnWhIAD2BSg/Sk+ZMuXzsr7XzIA7tG3bxpqkxnFxV7XA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CWC4aElD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C7DF606A31D
	for <linux-cxl@vger.kernel.org>; Tue,  8 Dec 2026 00:05:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C7DF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CWC4aElD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796688343; x=1828224343;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=l6CULBCJ/X8hFX6TOVJXg+nVM2MW7EB88WoDmRVS8No=;
  b=CWC4aElDwdA5oVDeUcye8AMfMpMPCrJwHZWh56zmHV7zX8Dm6GONFNY/
   90h7ZzUnJ9M8/3AXSgRarZtiflXvuv5DRZXKcO3KBNWrXz/IEES09/hgh
   8gFAPocL6tK94ij5TlmQAcEUrjjJwNnLCTj1oa74g7oZ60yD/ajW/lMJ2
   1+92m9CDfWdM18NwzktJISzw6mBSZkqIRAGQpNMFC+FHHTNdCSnBR5TKA
   RSeQRaxL7pmTEwMhqbLm/OYajOwc3rDzLlYfh51XDQDirz4lNWSdfFP/i
   9yKMTOBOzGVumnffrQc3t8kTIh3wxavqedYGmg9w/vMRWU4tlEDuvd/Sp
   g==;
X-CSE-ConnectionGUID: kxta87P8R9q89mvZGQWEqw==
X-CSE-MsgGUID: +mamC9zJTce43wFdeY/Nww==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5518440"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5518440"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 16:05:42 -0800
X-CSE-ConnectionGUID: cmdET29HSEqs3VLQ3q4GNA==
X-CSE-MsgGUID: QspazDm8SdubGuYmz9/LEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14622071"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 16:05:42 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 16:05:41 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 16:05:41 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.27) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 16:05:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bsCK+2arVFD44/JnyvTGNQTWuIhv+gnt1Uimq/VcH7sYLALO/rffcLkRRSPn/+zdkW3vJaJJsPK8hcFE0B2n5Z9+rmFdjhqwT7hnjXxZyA8WSISet3Hsrc6fVY1c92+frdld0oLZ1TPtAzOpTfDVFWmHdwBCI5dUbAWbnaGw6zGjWOhxXapb7hnaTcKyZaZMVnmbwOHUVWp43tPHRk/DWakbemXGmh0UHxxp73fdDPxc8Y7vOk1JJLknIC29n7LF0qcEpQty6ryw33Fc5C5/KenlLFjSSMhmr9sMhjSRXaxi4xZzWcamcrpFIMm+ORb2waeqTzT1tVive9/ZLKVzSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l6CULBCJ/X8hFX6TOVJXg+nVM2MW7EB88WoDmRVS8No=;
 b=wVUeFGlsIaKcGD8mUT9PKYMA7LVjHCa3PDbiUsIk2TnymMZ9/KgTFXblbwUWhL3wfwBXiLzdDIb9o52HI2OQ9zVtJ0nyjx+lN2bg22iI1Zukpd1yMG7MUcY/VzfgeH9DrmTgdaQDQzgCjdrZ6B3Crfcygaw7bNu9PA/HgvERvPUA7w27DTJywryyEaGli0oOXOW8h5mWZBxtwRjpSsbYh3ehStkOp/r6aDpdpMN8rjtWRuL6a9SY1sI0+hO8OvGyLAr9JMU9P3V8ukB90cueh+Zhv2b8nQufvikoDxhJdjm06H5CWRBzBDuwK1nc974plOtWk2akuUuyfRy91ogYzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by DS7PR11MB7737.namprd11.prod.outlook.com (2603:10b6:8:e1::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 00:05:37 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7%6]) with mapi id 15.21.0688.011; Tue, 8 Dec 2026
 00:05:36 +0000
Date: Mon, 7 Dec 2026 16:05:33 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Davidlohr Bueso <dave@stgolabs.net>
CC: <dave.jiang@intel.com>, <jic23@kernel.org>, <ming.li@zohomail.com>,
	<icheng@nvidia.com>, <benjamin.cheatham@amd.com>, <unsung0317@gmail.com>,
	<linux-cxl@vger.kernel.org>
Subject: Re: [PATCH v2 07/10] cxl/mbox: Add missing mailbox return codes
Message-ID: <axdJzeN4aohiaVfn@aschofie-mobl2.lan>
References: <20261202154404.4016305-1-dave@stgolabs.net>
 <20261202154404.4016305-8-dave@stgolabs.net>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202154404.4016305-8-dave@stgolabs.net>
X-ClientProxiedBy: MW4PR04CA0185.namprd04.prod.outlook.com
 (2603:10b6:303:86::10) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|DS7PR11MB7737:EE_
X-MS-Office365-Filtering-Correlation-Id: 26f129c2-3ae5-458e-96dc-08df54befc86
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|56012099006|261022113327099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|10067099003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: VzFjAr7mwP0MzBxoGMkhqEbxMJFFwk0/ihuwJD+vZf+pzcvrsS0bFFnE+zSRK90MpgQUiyKfCtjkITDcuOuXDmH/drnol0+Dm1+p1oucx3tGfehNhpm9u89q043kYjNpakaLrYwKk3iHVDV/A2lX7dfqFNHyx2FgmdByf+YRuNHxTjmIvM0ydQNwgFdLfLkToQ+2Ta9mK/ohQ2Qb/v7B+U0nhHFgE+G0kaOLV9m3yGLbSBB/trIi8QWaboaxGFpHBarIltgUE2U/5r96QqWZpOXASKwtm6K76qWWTF16aw/Pg3OdMKrhpKKHpqT6nLdTXiQ5ZmKsqZYoxVz0bZtL4khRmluD9hPRGyMhsMfWHPjFQtB2nJMeG9OE1PbftKxPDZEoiHsdkva5KjQ5Da4cGd4xAmMWC29N9TQ+JtO2yGRSSxMXdFarAE6pypiy6Xv5GmdR0qmO6hLVj84bxD4NZC+/jR0JA2VmMXu5Ri6/aDs9T0eNzMWNX5GFqihGx+Ul6OXtUa0EzcJjdzbNdfANIjbtFiv2XWejsOn6tYo9qdZ9XaYcwt1fiUxinhzGHn2Ub6PPAjjHUax0tPC6bIz7/EVEbfvFa2YG4eFvD70ZfUgB4BqI/4ySOi3LFZQR4F69Youwqkbn9pHtN1ndPZ8wsygbu9Pcqjom/bTjtuts9IM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(56012099006)(261022113327099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?dYCG8qmpP6Bcaj5Xwn328r9abxr+D2fyrHe6guLsUaXHJJi8Dl4ScE3Jpd3M?=
 =?us-ascii?Q?07C8yIE+l1yW5Izg2I4TjPTIMmpoif2ed4TLlIxpCN26JSdHA7jc1fdnnhSk?=
 =?us-ascii?Q?dEzLsEslY4BIq6/EzIwUHn09cY5FqaLNp65FyE2vjcecT76ypgvYD0rK9AmD?=
 =?us-ascii?Q?Xn5t+hm4qTUvoN2bzXCT8YvNHEPrkiDygW4jg5mDnUS9xbPZwYtHnHA/XwAK?=
 =?us-ascii?Q?/RrcztyKH+228etwDLTVABb1uG3ZgQph45szb8PEegpGHZIyCVIQ9gc8+xTp?=
 =?us-ascii?Q?2OuWZ/GOXokqYsNn511Jy3e3qciHFh8bQ0PQDeIKJ8XJWQjxEfSix9SUeLbZ?=
 =?us-ascii?Q?lvCQM8dNYXj7yc6v4pKxgWoUJHZjmZu9cNqHf9GVPIiGnFh7x1gWJzzAfs+J?=
 =?us-ascii?Q?e0gHYhy3SgkY0Mmsy7J8NdDbHEF5SXi6UQpzViJ+W6T4exW1crzV0GCmaAie?=
 =?us-ascii?Q?BMvjqJQAxDnvpQuf0LRaMat56TspI+l4oDa9PJGRET2658cxZ8KhoWRmpCiw?=
 =?us-ascii?Q?KddhxDMhOF9O/1hulovBNj11IB6N66j1NwNdvWKOh+K0EGPBDmVBg8W3bJfE?=
 =?us-ascii?Q?dXDTuqpV0Eptc+3jUeNpNB+QYZpun7CBzTOyajt8pqfyu+DPwNQZe8VEFXyD?=
 =?us-ascii?Q?kLpq+LE3qiN9RvYqcztyLhgEFRtq9p6PFUbH8neOaYr5gYAs/WENMu1Pi8bj?=
 =?us-ascii?Q?UZmxlhrBRwPEI/rnkAb5ST9WyX9dlxStOBjUdbduLF6ASLZeJxtwbXBFkXF4?=
 =?us-ascii?Q?+d9Cnx3ijD0SXwMPGzCqE6J/L2FoVR9k4Jszr7UYFubdoEijE7gQvwRoLayb?=
 =?us-ascii?Q?nYMNl7dGXx7omBiizjiL2rohX5b6yVgzq5yS/IqL4LQrpceqj8WptyI/tENT?=
 =?us-ascii?Q?xLTcFdv2IfCbGEBUBLXkNpbtKiCakZuGZrRyL9/9OxT6xA1C4nAQ/G4t4vUo?=
 =?us-ascii?Q?bJLJ9nLq51FdwH6PI4rxRc0RW3KH3OYRCabYHmUZxwIznIPTc93ZFiBM0I9a?=
 =?us-ascii?Q?E3xxl2qJbd3XQkXQXr9xYa2IbELHNT+Y0WIWZkyNoSEoqPqCr4+Ubv/weGFJ?=
 =?us-ascii?Q?A71oqpzV1XlcBLZV9+OILx+G9Tb3TjCvdrV8Ux05ihFla3L56OAiD91qpfmb?=
 =?us-ascii?Q?mW2xAOzJCzjQPZJWixjov0i8GBpXodzG18barwNUJ0V9/hrEGrpzbJK8K7yr?=
 =?us-ascii?Q?7JDXTKL+Y92F7dpWFM4yFvfZSdv6d21H3U94eeFgku13fuwkBBAtf27kg0nt?=
 =?us-ascii?Q?pySowPN+Bcc7BwrBAaRxxAXYSGVGZMuZtyAUv+Gev70IZabb+HpLxR3d1JgA?=
 =?us-ascii?Q?ko62fBnm8klrDDtd6kqGb+rpsRbkEh5mPm4t2+WJzon2yxP2yXCXNlr4iid3?=
 =?us-ascii?Q?2LzTXqtNrVCB3q/c8ZgIg2rB4/8IVAU13+azcRKK4Go6AT7SGpKsy0OYhaxZ?=
 =?us-ascii?Q?tWWhnxXaxdZb7AkXm4OwALGZ1EnVIk2p9nxiZ5ZvscoNbS0ACueq5PXbeRko?=
 =?us-ascii?Q?bZuOWB8Fn//KOltqodeWsqpZW4f9WE7o4dmg875C6JwSDTenODfNJuJ1wT6B?=
 =?us-ascii?Q?RFOez6vyDFUCK6iiuHoAz+nKfctwV3ewJ289x4NLcxCkDMsUxbLK9vQf43Vz?=
 =?us-ascii?Q?LM/UUq49NmG31dUryeEJ37/t2iU4OlIVl0I3SOgNjf5kGvBiQ04SS0EOlNJ4?=
 =?us-ascii?Q?izj8pz455zji7G6LGTr6g8eGuCj/yJaCX86K7xZ9uYuu+2pWI0QHa+Fbutnj?=
 =?us-ascii?Q?v9GeGRvhd2vA2LkVowBUzC03GMjoG40=3D?=
X-Exchange-RoutingPolicyChecked: MgrnpN0KRhQ9cUlURNzVJY9o2dWr0A2Bo8Q1DLGpwFEZ4nAyo5r25vx8xanFi5iIlR/C5GTKJJiRvMzyVmv2zzZ79bVY2ZiSw6k5QO4M/oakK4ZN/Ugn9EBAAdtRbSIqQUDiUsJyGzVi8WrSmMkN9Jr46k9qNY0hCGt2Kxq48MQ/izY8Ybhqbxphtv6Owil3W9lnwoi6ejd5K0XcfsqZv6Jj7N6wklGcYg/jL0333GpHYbYXS0mGlfelqHpxZCStkOU+YG+E1fydhIlQHcUjZdxBi49FBGgsX26jd0n3/c+PbZos/m9GNfndfyTwoBkWjRJeCRRehz5eIrrkclFR8g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 26f129c2-3ae5-458e-96dc-08df54befc86
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 00:05:36.8894
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XUdbQn3Ei6kPJr2YqFr0QuevWXrOBAgoPHgRFN4efogApHoijAnr3k6I7M1RbZSn21pOnJRqzRn12XfNnX3vT4cRULxLYG+y7UnQDsb+myQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB7737
X-OriginatorOrg: intel.com

On Wed, Dec 02, 2026 at 07:44:01AM -0800, Davidlohr Bueso wrote:
> The mailbox return code table ends at Invalid Extent List, yet the
> spec has since defined two more: Transfer Out of Order and Request
> Abort Not Supported by Background Operation. The table is looked up
> with whatever the device returns, unchecked, so either of them reads
> beyond it.

This looks like a standalone fix, like patches 1 and 2 - in case a split
up is needed.

> 
> The second one is about to become an expected answer, as the driver
> will send Request Abort Background Operation without knowing whether
> the running operation supports it. Add both codes, and treat any other
> unknown one as a generic failure.

Which path in patch 8 can send an abort for an operation that doesn't
advertise abort support? The typed ioctl checks the CEL bit. Is this
referring to RAW commands?


> 
> Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>
> ---
>  drivers/cxl/cxlmem.h | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/cxl/cxlmem.h b/drivers/cxl/cxlmem.h
> index e1d028d9af1b..1638798bceac 100644
> --- a/drivers/cxl/cxlmem.h
> +++ b/drivers/cxl/cxlmem.h
> @@ -157,7 +157,7 @@ static inline struct cxl_ep *cxl_ep_load(struct cxl_port *port,
>  }
>  
>  /*
> - * Per CXL 3.0 Section 8.2.8.4.5.1
> + * Per CXL 4.0 Section 8.2.9.4.5.1
>   */
>  #define CMD_CMD_RC_TABLE							\
>  	C(SUCCESS, 0, NULL),							\
> @@ -191,6 +191,8 @@ static inline struct cxl_ep *cxl_ep_load(struct cxl_port *port,
>  	C(FEATURETRANSFEROOO, -ENXIO, "feature transfer out of order"),		\
>  	C(RESOURCEEXHAUSTED, -ENXIO, "resources are exhausted"),		\
>  	C(EXTLIST, -ENXIO, "invalid Extent List"),				\
> +	C(TRANSFEROOO, -ENXIO, "transfer out of order"),			\
> +	C(ABORTNOTSUP, -ENXIO, "background cmd does not support abort"),	\
>  
>  #undef C
>  #define C(a, b, c) CXL_MBOX_CMD_RC_##a
> @@ -208,11 +210,15 @@ struct cxl_mbox_cmd_rc cxl_mbox_cmd_rctable[] ={ CMD_CMD_RC_TABLE };
>  
>  static inline const char *cxl_mbox_cmd_rc2str(struct cxl_mbox_cmd *mbox_cmd)
>  {
> +	if (mbox_cmd->return_code >= ARRAY_SIZE(cxl_mbox_cmd_rctable))
> +		return "unknown return code";

Does/can the dev_dbg() in __cxl_pci_mbox_send_cmd() print the numeric
return code too? That would show what the device actually returned
when we hit this fallback.


>  	return cxl_mbox_cmd_rctable[mbox_cmd->return_code].desc;
>  }
>  
>  static inline int cxl_mbox_cmd_rc2errno(struct cxl_mbox_cmd *mbox_cmd)
>  {
> +	if (mbox_cmd->return_code >= ARRAY_SIZE(cxl_mbox_cmd_rctable))
> +		return -ENXIO;
>  	return cxl_mbox_cmd_rctable[mbox_cmd->return_code].err;
>  }
>  
> -- 
> 2.39.5
> 
