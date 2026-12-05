Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796435421;
	b=ZddjVo2Qnc//OgfLFLlfeUlrKej43uNfmVyN4DDfvuj1bIZl8YACAcIZRyUq2jluSUNz
	 XSDBis9B4tlmkn7dUDryZ9p4j9zsj4tK0b5ULsR1b9nfKpQcXzd1Xly+aktLBVheqmmpu
	 UlBTlaEtlZn+5zveK4FduADcocsczNiLAnyC10K2NQNOZRFmxF4x0+M0xQ0vhqscr5qKV
	 YaOYd9YiLkva9xsZdrLB/R9ItbgX3AN8jrLvxSqgxhEdnRWg5mHFYu0zDMd9bkcFQvDhh
	 eGHzaOk0l3zhSHt6BFdlDiJJN3JzqVulkWeTxQ/BI6HXvfrxXJpUvLi841LPKMERVtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435421;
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
	bh=fpOVNGVve1S93jlultu4DUqoPKM46IL3AvegBPbI4C8=;
	b=KcvXyxlwKyv72SxjUnVs3YOWpA+qx5/wyBLcJdGA6VoLfDYwnLjwQvqePCN9BsZUNJLA
	 34cKZe9eOKl1YIvq9bsqg34ae+F5Vpgf9bqAgH3t4XOCAT8I+piVgrYGlVJIZ6xkfZz2R
	 Livwkb+OKSi52SErrMRWvkG0pgc+2SomUcm0BAhUkOx1fN3ZgypCPym+qPsBzubB/KerY
	 If5E7UN2MkV8DaXXSuAY1lsKWjiez0u1+3uteNpa07GaI+YGATw++qHfZvmUATtIgQmv+
	 2tHGQ7+uWTA3EnmtgbuYK+AvqHUeO+Qqp/UfVBgjHtzcboN9PF1hQblRGMfs5r2FqwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZvqneJae;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 555E5606A32C
	for <linux-cxl@vger.kernel.org>; Sat,  5 Dec 2026 01:50:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 555E5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZvqneJae
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796435421; x=1827971421;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=fpOVNGVve1S93jlultu4DUqoPKM46IL3AvegBPbI4C8=;
  b=ZvqneJaeUZVRz6BU1w6dBzz8leoyeXszhg2BEt54Ug1Gc5NHrPhC89Ot
   JYb/dGsDtD0jokEO3qB2y93QQskFQ9m7sr6si2WtHT/Z93ODry2ABE7tH
   YIYsmnSl3ialOKjswHhYTI+96o/vXMAZDoUWzM0EWuFejWAKBrnkd6EG4
   s0RQfAhTPMMUIAOzUvWiKOColqlwTWQn3I/iRIkf3vKBjP6xVyQdOZAnp
   lXeqbLfDAfb1aIVFELwRvujBKzSZEnvqE4h+6bzT9zRAPAF8Ddnyvox4s
   zRZI/S9yW6WftKqskHDolDtTM3pGy+NNX0WKHS55lCvNrQhbXKcujlTmo
   Q==;
X-CSE-ConnectionGUID: W+zekCcrRE2VEIffktC9RQ==
X-CSE-MsgGUID: 1njxy2rfSKqdxlWmdBoq0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5470531"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5470531"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 17:50:21 -0800
X-CSE-ConnectionGUID: X3sccdBCSPmKXkXPXRhxzQ==
X-CSE-MsgGUID: m2fz7BV0SFG5lYdvvkmpIw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14020928"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 17:50:21 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 17:50:20 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 17:50:20 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.19) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 17:50:20 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OCyhImnoXY5b4wkxoQ2HDp+XdGLkrRp/g/QwI7cCkzMhBoWhpcT6PCEUULocsM/RJsKPhvoGytHsXK99lIzXW8wFmGu1zmX41KI3uufHcSzh8EFTs488m37uRcBfZu/vSPWZhwC8koAGBPs6A8NZD6mghu1FPPWKVi6cPesi0Sh/v4pGTgPSdoPnM3IXyzPDn4Dpr3UwZMcMbCWHZyw1o2n2zH6fu/Dt/9AFilNgN6V8Msu/cF2jMjsqSbXb21TCIIlaiPi3Kf1F57ZrgUoEColqVFDxQJJluyiE1h73BfQIT4HzNkS4At5qorW/A8I0i0oyk6bLHZwZfMDnzgp/bQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fpOVNGVve1S93jlultu4DUqoPKM46IL3AvegBPbI4C8=;
 b=GV1jrP2B/5f/2HqxCIuoAvjEebgIYtDTmovVOMDf+HfjQHNZS1HxdLAaJEXqsBMHN8gjO1kZU7qEMuoHNh+kBw70k3MB7+kPQRi/j4o8PAx/16qvp2xzGo3g+GxDtGqXRMjmHKy9Oonfg3+PzZ3r4tIn8TXLCHmayIwCXvgStbyi9oboI7djNk25w1PffC5PhYZOggomSAOzwdhU22zp/+EXSxRgiHev/gvzwXZ5qA9oQ9c37wG8M4BfgsnV0zV1CSBTYD33GQ+6b/H+ZHbILkHEnw3/osE+S659VznenYI8XiytBeEFFxdJ++AJEjnKiy+P0SmNSv2vHdTpf52AKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by MW3PR11MB4522.namprd11.prod.outlook.com (2603:10b6:303:2d::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Sat, 5 Dec
 2026 01:50:17 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7%6]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 01:50:16 +0000
Date: Fri, 4 Dec 2026 17:50:06 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Davidlohr Bueso <dave@stgolabs.net>
CC: <dave.jiang@intel.com>, <jic23@kernel.org>, <ming.li@zohomail.com>,
	<icheng@nvidia.com>, <benjamin.cheatham@amd.com>, <unsung0317@gmail.com>,
	<linux-cxl@vger.kernel.org>
Subject: Re: [PATCH v2 05/10] cxl/pci: Lockless background synchronous polling
Message-ID: <axNtzvbsu1p7Z4x5@aschofie-mobl2.lan>
References: <20261202154404.4016305-1-dave@stgolabs.net>
 <20261202154404.4016305-6-dave@stgolabs.net>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202154404.4016305-6-dave@stgolabs.net>
X-ClientProxiedBy: MW4PR03CA0043.namprd03.prod.outlook.com
 (2603:10b6:303:8e::18) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|MW3PR11MB4522:EE_
X-MS-Office365-Filtering-Correlation-Id: b698f0f3-0271-4ba2-0091-08df52721bf8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|4143699003|11063799006|6133799003|3023799007|261009223027099003|22082099003|18002099003|10067099003|261028144727099003|261026140227099003|261102123227099003|261026121527099003|261021121427099003|261022075727099003|261021123027099003|261022105027099003|56012099006;
X-Microsoft-Antispam-Message-Info: l1fu5rpGuClWANRM8sf1KUhK7ajPCqt/JNK+nJhoXcNRgWk4s3CtYLr3wF0+/mQZZ+assIoFYCN19DDM1l0DFJaPl9v5QxCE01LKg7NJg0BBpp1H/PLBuscK00cUJ9LjZP7QxjUvAoEcQqfzLzi5t+WcnR7W1WTMl5mj7cKKke+zcptH9fJLjDWVblWqQQJ9vG5v6RRd9EENLq0seGufILBe/MMd5by3bDSGXzQglFG3ZDo6Q1NXng5DJ5ImX4dJFeMBDcqbn5RRgfkHcjzDutF9CS4ves7w/xrDlVV6l7Nt3UOe6PXhTFaKp1B7TFOMkqg5X33/op7RuirwtEt1dldI3vY31FzcXFi40edWSLUnz6sD1p2D4z+vJgTCF0r+NTkygQPA9VdIpjqDZ/DECOSW1ZGsLW8gVS4NxNA68cO+db7UDe/Ww057fr5JajEwlDCaGfe6zbPWG3W8PHmCB32zCIY2gadZ4U1EuUmuuaEQZOtLChCOCQNjy4Imt34DcaPycY4Cpri/rcuihkGdvf4pyMcgT97wkuJPhIN8ostXOeB2FboWg3xyj9NSXlCBOVGuKvkXqowwlz75HpFWreSeX3yThqpUrVQeiAXz2CJVQECDSUTrEFYCjo3X2SUEofnS3gzPwFfqP+zRJRrENUy/nK5yganjeh6hzxJwMKo=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(6133799003)(3023799007)(261009223027099003)(22082099003)(18002099003)(10067099003)(261028144727099003)(261026140227099003)(261102123227099003)(261026121527099003)(261021121427099003)(261022075727099003)(261021123027099003)(261022105027099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?tuSBpPifY2Cvp+hyUkphegROyOcDyki7USmXHOC1YpD0wWHpJb2pNuKFqAgB?=
 =?us-ascii?Q?E8a+8tXHNlwa1OwsBJLgUm+zw35I3qfs/cig6GVpNlt20+kZSAvMahr2UHkR?=
 =?us-ascii?Q?f1z1wvwqIVBi5xDb1Xz3hZtHzbu4cKv/ru9+0v272THYfI5UEQ/xeFwcjPaR?=
 =?us-ascii?Q?RKFQcezJyTabKBI4tekixzbbQtNTSw01742LjcZox7M+3DRVCWtuJ/seffwe?=
 =?us-ascii?Q?GnDzCzAnIyYbDvwv/KZcU8xHG4vnVB7HBMN9a+KFJx/pogv40gdspivZOBMx?=
 =?us-ascii?Q?luidmSBj+jMKKGkTLARpaq+VogOFP/GPeruL0JmFE7wvCE4zXlRsplsq/Fg0?=
 =?us-ascii?Q?Vwii+nYFhYg7uKfPhHhmsyM3O4NOHz868P7aCq9XHMNbAIBDka9vvdxhsFDy?=
 =?us-ascii?Q?vV2Ro0HViw7A6DJFmD19YOrbmHOmPQN02hyxvJJP4Uc4icYL/kX4AOgCQPDP?=
 =?us-ascii?Q?ITwjgl1POCqf67F2/34Y3U57nxxBtuJDJ39figASi8cUmUYvVvLp6kjCvkoZ?=
 =?us-ascii?Q?PbeMJ3+sPXGiYiFpWWxhBPur/xkTdo0EBRZjSWFhsLojFt6KVbNbPSJfUHUB?=
 =?us-ascii?Q?EG8sWDAOpeERRAddtzPKV64VOz+f63a2VYkZB4bOondWGD4kdOX2weWGnZhZ?=
 =?us-ascii?Q?+BiyeU4alzSSUq59inlQh4e2FmHFgnyVCLhzajcz2Z0+44vKZ0vuh5oRcB9h?=
 =?us-ascii?Q?68rL1khemfPtNDkf/+BiGNnF5FybIXRSlnsZY2fyQjNYPWLxt3xLuBA+G0mZ?=
 =?us-ascii?Q?kTMGcgQzhzVHNF+7JuUg4YZGqYjaCkNRtV9nQIXxhYpkUvLyYr3ojtUHnIUo?=
 =?us-ascii?Q?KlOMHukV2t9FtMRAiEzt3dTN0ZxyGzhZsOGs2WWblJXwGNOlo6Cx9U7Yq9Tw?=
 =?us-ascii?Q?8p1K5L+zgM2ngM6ubF8QD/O2FtPKPUYXtdHEx6TTS3YuuO60r0RjfZTBpeXj?=
 =?us-ascii?Q?nsWYpYs4sngaUZm+6i8jxB3AD4S11DLgBMDQBsHzKw2wnlHm+YCBMRsqozZZ?=
 =?us-ascii?Q?oqVYFfBQxtvxg9mE7DD3vSlY85swa55vzw9ly0pLrre+ShLmbNPQOKDJiaDP?=
 =?us-ascii?Q?oOoabDGitBuAKmsHD8aXnDvD9AaU4CjvYiIzHLiDbPeEB2oooZjT2vwq1FYi?=
 =?us-ascii?Q?+t/Txz+UW33CYrehOT0seyYD08elwUcH1y9eShmKdAIFkCQxL7QF60eDOp/t?=
 =?us-ascii?Q?wJZVrcww3PnfI1o0ga9bwxvdI2qHOHlhSP3aX/Ttq3tdzio6PVT1sbPLlzr2?=
 =?us-ascii?Q?rslM/QUAuxo1lVTtatW9LZVI125FZleJrxiwYB4C/LrvQCcYs7OBUgewQHL7?=
 =?us-ascii?Q?g8PR4XUWZbi0KlPqcin/zAlfoA7X4hpn3ZfVmjnBmHqDuhYQI/VprI9qEtKl?=
 =?us-ascii?Q?pIbTsqNoLXXvI/+ARFCxMsnIoCpigyWMKMKoibtfzTUfe8GeDwn4l8C6A41v?=
 =?us-ascii?Q?/tbG+8quuk1fA6apZT52dcjOWap6Y0pJdxPzMHu9K3A5IFGXHD179dF+oyuz?=
 =?us-ascii?Q?i4BPFuyWgZm8fc5oYfChRsHUMRmFRnxPf2YFTyesPEiVovpKQjt0f2nbx0ZR?=
 =?us-ascii?Q?PcyAo3PfVvhcIwnDuGegCmgbiUyfk/rccLGVEqeEShGSo3yeSqbjsMZtU5zr?=
 =?us-ascii?Q?52O4xUDgd78e4JIG8q4bw8bCbqDppsAFQq2qb5PNqKnYl7QNn3TGV40fxsIX?=
 =?us-ascii?Q?nd07JjUwxEiNho8fvkFIZ+ea6Z7FGv01qdVjrRF7Epo2Ffb7oEflrZh5TTPv?=
 =?us-ascii?Q?kbXKfjRTiwGVv1hscn++nPQeXUQyZ0g=3D?=
X-Exchange-RoutingPolicyChecked: mdzUCzxwmfZpmwOPdEjnfXFTQ1dCz/miDFVZN4SIOQBbEaUQKLSF21PUivGMehFb/Z/iGY+g1H1xvZik6AFIp5GqClL49pjPoQRNTtKRAfPo9ikFa7Rdn4Ydk6xaSbh7FdR9ELM4T8SP1kwMvZQyS7yvaIsSrFo1Tq8GnxjHWdZvDC0ZKqnM+FEq1MFUbI4UmPAlD+/7Qb7Etob7AUJIgN+/tdUbJz/quRsTU7SfjuSO/oiLjOjfcowNEK3aswGKkZyMNcmjZqQKTVNK+nqF+8XvrnJ8jggoENbHzQMzxlq5Us7z+VomAyp0xZj9Y8vWS7WklHfkIQU70GxLolCaOw==
X-MS-Exchange-CrossTenant-Network-Message-Id: b698f0f3-0271-4ba2-0091-08df52721bf8
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 01:50:16.1292
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LE9caT0pEsWqe5sGzNfOixL5KhD/CmYM/+1ZnpULWPB2VY9vABQvzWRZr95zC14Syy+ZfbAI7Elg0GGUS/uur7zhI4ZrlBTjb1wK+zGuhqc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR11MB4522
X-OriginatorOrg: intel.com

On Wed, Dec 02, 2026 at 07:43:59AM -0800, Davidlohr Bueso wrote:
> For timesliced background commands we rely on holding the mbox_mutex
> throughout the duration of the operation. This causes other incoming
> commands to queue up behind, and interleaving executions while the
> background command is timesliced by the user.
> 
> However, in order to support the mbox request cancel background
> operation command, the lock will need to be available to actually
> perform the request. Semantically this allows other commands to
> many times be at the mercy of hardware returning the respective error.
> Potentially users would be exposed to changes in the form of errors
> instead of commands taking longer to run - but this is not foreseen
> as a problem.


Can this include a concrete example of the behavior change? Would a
sanitize request during a background firmware transfer now return -EBUSY
where it used to wait for mbox_mutex?

> 
> In order to not loose sync with the hardware, introduce a mailbox

lose

> atomic that blocks any other incoming bg operations while the driver
> is still polling (synchronously) on the current one.
> 
> Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>
> ---
>  drivers/cxl/core/mbox.c |   1 +
>  drivers/cxl/pci.c       | 136 +++++++++++++++++++++++++---------------
>  include/cxl/mailbox.h   |   2 +
>  3 files changed, 90 insertions(+), 49 deletions(-)
> 
> diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
> index 41d25880173c..32af282d0fb6 100644
> --- a/drivers/cxl/core/mbox.c
> +++ b/drivers/cxl/core/mbox.c
> @@ -1792,6 +1792,7 @@ int cxl_mailbox_init(struct cxl_mailbox *cxl_mbox, struct device *host)
>  	cxl_mbox->host = host;
>  	mutex_init(&cxl_mbox->mbox_mutex);
>  	mutex_init(&cxl_mbox->feat_mutex);
> +	atomic_set(&cxl_mbox->poll_bgop, 0);
>  	rcuwait_init(&cxl_mbox->mbox_wait);
>  
>  	return 0;
> diff --git a/drivers/cxl/pci.c b/drivers/cxl/pci.c
> index 1bc28ad17200..8cb9c5e48489 100644
> --- a/drivers/cxl/pci.c
> +++ b/drivers/cxl/pci.c
> @@ -141,7 +141,7 @@ static irqreturn_t cxl_pci_mbox_irq(int irq, void *id)
>  					 &mds->bg.poll_dwork, 0);
>  		mutex_unlock(&cxl_mbox->mbox_mutex);
>  	} else {
> -		/* short-circuit the wait in __cxl_pci_mbox_send_cmd() */
> +		/* short-circuit the wait in cxl_pci_mbox_send() */
>  		rcuwait_wake_up(&cxl_mbox->mbox_wait);
>  	}
>  
> @@ -178,6 +178,25 @@ static void cxl_mbox_bgpoll_work(struct work_struct *work)
>  	mutex_unlock(&cxl_mbox->mbox_mutex);
>  }
>  
> +static inline bool cxl_is_background_cmd(struct cxl_memdev_state *mds,
> +					 u16 opcode)
> +{
> +	switch (opcode) {


Can this use the CEL capability directly, as raised in patch 3?
If the helper stays, does it need the explicit inline?


> +	case CXL_MBOX_OP_TRANSFER_FW:
> +		return test_bit(CXL_BG_ENABLED_TRANSFER_FW, mds->bg.enabled_cmds);
> +	case CXL_MBOX_OP_ACTIVATE_FW:
> +		return test_bit(CXL_BG_ENABLED_ACTIVATE_FW, mds->bg.enabled_cmds);
> +	case CXL_MBOX_OP_DO_MAINTENANCE:
> +		return test_bit(CXL_BG_ENABLED_DO_MAINTENANCE, mds->bg.enabled_cmds);
> +	case CXL_MBOX_OP_SCAN_MEDIA:
> +		return test_bit(CXL_BG_ENABLED_SCAN_MEDIA, mds->bg.enabled_cmds);
> +	case CXL_MBOX_OP_SANITIZE:
> +		return test_bit(CXL_BG_ENABLED_SANITIZE, mds->bg.enabled_cmds);
> +	default:
> +		return false;
> +	}
> +}
> +
>  /**
>   * __cxl_pci_mbox_send_cmd() - Execute a mailbox command
>   * @cxl_mbox: CXL mailbox context
> @@ -285,23 +304,7 @@ static int __cxl_pci_mbox_send_cmd(struct cxl_mailbox *cxl_mbox,
>  	mbox_cmd->return_code =
>  		FIELD_GET(CXLDEV_MBOX_STATUS_RET_CODE_MASK, status_reg);
>  
> -	/*
> -	 * Handle the background command in a synchronous manner.
> -	 *
> -	 * All other mailbox commands will serialize/queue on the mbox_mutex,
> -	 * which we currently hold. Furthermore this also guarantees that
> -	 * cxl_mbox_background_complete() checks are safe amongst each other,
> -	 * in that no new bg operation can occur in between.
> -	 *
> -	 * Background operations are timesliced in accordance with the nature
> -	 * of the command. In the event of timeout, the mailbox state is
> -	 * indeterminate until the next successful command submission and the
> -	 * driver can get back in sync with the hardware state.
> -	 */
>  	if (mbox_cmd->return_code == CXL_MBOX_CMD_RC_BACKGROUND) {
> -		u64 bg_status_reg;
> -		int i, timeout;
> -
>  		dev_dbg(dev, "Mailbox background operation (0x%04x) started\n",
>  			mbox_cmd->opcode);
>  
> @@ -311,6 +314,8 @@ static int __cxl_pci_mbox_send_cmd(struct cxl_mailbox *cxl_mbox,
>  		 * and allow userspace to poll(2) for completion.
>  		 */
>  		if (mbox_cmd->opcode == CXL_MBOX_OP_SANITIZE) {
> +			int timeout;
> +
>  			if (mds->bg.opcode)
>  				return -EBUSY;
>  
> @@ -320,41 +325,17 @@ static int __cxl_pci_mbox_send_cmd(struct cxl_mailbox *cxl_mbox,
>  			mds->bg.opcode = mbox_cmd->opcode;
>  			schedule_delayed_work(&mds->bg.poll_dwork,
>  					      timeout * HZ);
> -			goto success;
> -		}
> -
> -		timeout = mbox_cmd->poll_interval_ms;
> -		for (i = 0; i < mbox_cmd->poll_count; i++) {
> -			if (rcuwait_wait_event_timeout(&cxl_mbox->mbox_wait,
> -						       cxl_mbox_background_complete(cxlds),
> -						       TASK_UNINTERRUPTIBLE,
> -						       msecs_to_jiffies(timeout)) > 0)
> -				break;
> -		}
> -
> -		if (!cxl_mbox_background_complete(cxlds)) {
> -			dev_err(dev, "timeout waiting for background (%d ms)\n",
> -				timeout * mbox_cmd->poll_count);
> -			return -ETIMEDOUT;
> +		} else {
> +			/* pairs with release/acquire semantics */
> +			WARN_ON_ONCE(atomic_xchg(&cxl_mbox->poll_bgop,
> +						 mbox_cmd->opcode));

Can the first operation finish in hardware before its waiter
reads BG_CMD_STATUS? If so, what keeps an opcode outside the
list from starting another background operation in that window?

Which accesses are meant to pair here?

>  		}
> -
> -		bg_status_reg = readq(cxlds->regs.mbox +
> -				      CXLDEV_MBOX_BG_CMD_STATUS_OFFSET);
> -		mbox_cmd->return_code =
> -			FIELD_GET(CXLDEV_MBOX_BG_CMD_COMMAND_RC_MASK,
> -				  bg_status_reg);
> -		dev_dbg(dev,
> -			"Mailbox background operation (0x%04x) completed\n",
> -			mbox_cmd->opcode);
> -	}
> -
> -	if (mbox_cmd->return_code != CXL_MBOX_CMD_RC_SUCCESS) {
> +	} else if (mbox_cmd->return_code != CXL_MBOX_CMD_RC_SUCCESS) {
>  		dev_dbg(dev, "Mailbox operation had an error: %s\n",
>  			cxl_mbox_cmd_rc2str(mbox_cmd));
>  		return 0; /* completed but caller must check return_code */
>  	}
>  
> -success:
>  	/* #7 */
>  	cmd_reg = readq(cxlds->regs.mbox + CXLDEV_MBOX_CMD_OFFSET);
>  	out_len = FIELD_GET(CXLDEV_MBOX_CMD_PAYLOAD_LENGTH_MASK, cmd_reg);
> @@ -384,10 +365,67 @@ static int cxl_pci_mbox_send(struct cxl_mailbox *cxl_mbox,
>  			     struct cxl_mbox_cmd *cmd)
>  {
>  	int rc;
> +	struct cxl_dev_state *cxlds = mbox_to_cxlds(cxl_mbox);
> +	struct device *dev = cxlds->dev;
> +	struct cxl_memdev_state *mds = to_cxl_memdev_state(cxlds);

Reorder to be closer to reverse fir tree

>  
> -	mutex_lock(&cxl_mbox->mbox_mutex);
> -	rc = __cxl_pci_mbox_send_cmd(cxl_mbox, cmd);
> -	mutex_unlock(&cxl_mbox->mbox_mutex);
> +	scoped_guard(mutex, &cxl_mbox->mbox_mutex) {
> +		/*
> +		 * Ensure cxl_mbox_background_complete() checks are safe
> +		 * amongst each other: no new bg operation can occur in
> +		 * between while polling.
> +		 */
> +		if (cxl_is_background_cmd(mds, cmd->opcode) &&
> +		    atomic_read_acquire(&cxl_mbox->poll_bgop))
> +			return -EBUSY;
> +
> +		rc = __cxl_pci_mbox_send_cmd(cxl_mbox, cmd);
> +	}
> +
> +	if (cmd->return_code != CXL_MBOX_CMD_RC_BACKGROUND)
> +		return rc;


Can return_code still hold a previous result if the send fails
early? Should we check rc before deciding whether to poll?


> +
> +	/*
> +	 * Handle the background command in a synchronous manner. Background
> +	 * operations are timesliced in accordance with the nature of the
> +	 * command.
> +	 */
> +	if (cmd->opcode != CXL_MBOX_OP_SANITIZE) {
> +		int i, timeout;
> +		u64 bg_status_reg;
> +
> +		timeout = cmd->poll_interval_ms;
> +		for (i = 0; i < cmd->poll_count; i++) {
> +			if (rcuwait_wait_event_timeout(&cxl_mbox->mbox_wait,
> +				       cxl_mbox_background_complete(cxlds),
> +				       TASK_UNINTERRUPTIBLE,
> +				       msecs_to_jiffies(timeout)) > 0)
> +				break;
> +		}
> +
> +		/*
> +		 * In the event of timeout, the mailbox state is indeterminate
> +		 * until the next successful command submission and the driver
> +		 * can get back in sync with the hardware state.
> +		 */
> +		if (!cxl_mbox_background_complete(cxlds)) {
> +			dev_err(dev, "timeout waiting for background (%d ms)\n",
> +				timeout * cmd->poll_count);
> +			rc = -ETIMEDOUT;
> +			goto done;
> +		}
> +
> +		bg_status_reg = readq(cxlds->regs.mbox +
> +				      CXLDEV_MBOX_BG_CMD_STATUS_OFFSET);
> +		cmd->return_code = FIELD_GET(CXLDEV_MBOX_BG_CMD_COMMAND_RC_MASK,
> +					     bg_status_reg);
> +		dev_dbg(dev,
> +			"Mailbox background operation (0x%04x) completed\n",
> +			cmd->opcode);
> +done:
> +		/* ensure clearing poll_bgop is the last operation */
> +		atomic_set_release(&cxl_mbox->poll_bgop, 0);
> +	}
>  
>  	return rc;
>  }
> diff --git a/include/cxl/mailbox.h b/include/cxl/mailbox.h
> index d008b9db07aa..691c2ae21ef5 100644
> --- a/include/cxl/mailbox.h
> +++ b/include/cxl/mailbox.h
> @@ -52,6 +52,7 @@ struct cxl_mbox_cmd {
>   * @mbox_mutex: mutex protects device mailbox and firmware
>   * @feat_mutex: serializes multi-part Get/Set Feature transfers
>   * @mbox_wait: rcuwait for mailbox
> + * @poll_bgop: current background operation being polled on
>   * @mbox_send: @dev specific transport for transmitting mailbox commands
>   * @feat_cap: Features capability
>   */
> @@ -63,6 +64,7 @@ struct cxl_mailbox {
>  	struct mutex mbox_mutex; /* lock to protect mailbox context */
>  	struct mutex feat_mutex;
>  	struct rcuwait mbox_wait;
> +	atomic_t poll_bgop;

not seeing why we need to store poll_bgop.
It seems the readers only need to know whether polling is active.


>  	int (*mbox_send)(struct cxl_mailbox *cxl_mbox, struct cxl_mbox_cmd *cmd);
>  	enum cxl_features_capability feat_cap;
>  };
> -- 
> 2.39.5
> 
