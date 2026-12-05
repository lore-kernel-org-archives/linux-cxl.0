Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796430885;
	b=FmTIHqqnZB2cJNqBpY0SWtGOPx4T4ivQWuZASdz5cpKhHIIsA2Cm62u7EmtruIOA/Q1U
	 0CTkyqZFukyYj1gIcGm/41+PPyIwP3cLEII6pKqohBHobf6Uz8ajgZsIHYB6tvqqZkQnx
	 NPRLNNyXmNREJfCORf7F2R3fuIpq8VCowljVlMcJgpLbs8wThQTGqKhKEHN+ut2Y6FeX8
	 H4w3GOuork99gdxwPirU3jn+zVJWTAvgkbYKyJQpikjN3TyNTR5gcNTyC3PmPgIn3BXcg
	 OE3xNREMTMNydWAQhBWonqpa61dlPdhe7NCTPZgLmZ0RZslCMCYz2E+fM0Dq4fW9Utg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796430885;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=xh0vnpULVXlM2X4DlIc1M2x17DvEPl64czZC9XMuLfw=;
	b=YEJnEH7HByAqq3CZcddUoJlspcs1Ps8iuXtfa5Nhy7bHznL2EZShLUV2uFKy90EqHqYq
	 sL5W4utOWfcqEsyEAFeAnkiQwEIQCWHRj+6bk3DQB0sszPrb5tKL07kS7vCeradgVlnsw
	 gyD3Md6QQyKu3S1pf33/mz/N3H9AMPI7X1DA1dt3YIKa09Xtxig/CN1ho7EAOVSXN0/lz
	 KT04m+nim4rrg+XzxFvuIBy5PsFgsXlJ/nPaQ0+D3e2+MUsLwaCbvsAbMS/VgdIV1iEeD
	 K7J3wOK8ZZ0G7S7mQLMuQx0go2a2AOkHDL6plaNp/lNAWtUNJJkp3dAzU7DCk68dkIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WxpKFn8E;
	arc=fail smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B681606A322
	for <linux-cxl@vger.kernel.org>; Sat,  5 Dec 2026 00:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B681606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WxpKFn8E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796430885; x=1827966885;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=xh0vnpULVXlM2X4DlIc1M2x17DvEPl64czZC9XMuLfw=;
  b=WxpKFn8EfSQZIbijahfHrPBHeS5HUn0VfSzSunEDtqFqFRWO2SXcSX1C
   deFwwP1uOpW1Dz55yIxppD8QJrumIlMM6mhutozpYsrBqxJ+YQH9A0L5t
   ECLyO5cfAqNbAqUpmXQTZfdeXb2fYUTR96qvrDTfoc8na86zFWfafoBKq
   lrBhb9G2t2OgU4H13VnESL6lFuO7VRBSYE1bz5AiF8goWHrsjnYHGW+Tk
   AwOmDHZ+wWFW2/DIpiaNHuxoXcRdI0MijAl0J7Vt1gHGh3bx2M/htQtGG
   BPkIWeRRIrCTDMqrMH9SYmqS/1ssLJc4REKr3RXTCkO7JXqZhVfOtliao
   g==;
X-CSE-ConnectionGUID: 2/PJAh/KSXysOWABHd12Ag==
X-CSE-MsgGUID: U2azlAIiSzOW3QJLWQoHmQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5307656"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5307656"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 16:34:44 -0800
X-CSE-ConnectionGUID: 0pHRxwb6TouvqM/0yaJTYA==
X-CSE-MsgGUID: 6uBaRUdkSEm9mAHFndKbtw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14463756"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 16:34:45 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 16:34:43 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 16:34:43 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.6) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 16:34:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Wn3OhIZ3RlTmMkEZhmYThx6EYiqst2AMDkzXzIrF3xuqcdUW5AFcF8+5ly/62E/qySEvTRcS+/H0giCOm9N59m7jFkTC/LPuNOrZ8HWZ/OYNfbgJYhd6ik4pL3ERGf2HYZRywBo38IwVrYBqd5sIPQMtVlgnoAXMREdKMaPEKSilwDwhjsryzyCkeMpbiCAWvv3vsr2NZ4vORUa9aW+QfBFqDkumBtnMMnlYRXTY9bT4mGW/ZkRNzuSfAxz3/kkiTnsxMd8PMHSBic9vOPfpzF2542Y8cfraF17RH32VnOSmQYFXIMo5KhpMPGzNzuBw+9vJAkzxxUQSbq0RwTSQaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YKC2SBat56/HaOuz+Oro3BSChJ3Y7rEmcyc/e+hJf9U=;
 b=DftpeBxvt/BpkMJGjvWkOR01FigWUkFVXOPAywuDOIpb+7zRE3r9pIGmbts0lXfUOnsi08Ly4aI32k6nX/RY2EhzLQOQ7+3dkbBkjy0YnrkuVPHopiuHiGr+CZ2CTDmLLot0ZR0jtjMPlgxxRmOdgE0a6OnXj6xX7IQjQ5ZX9pZ/ZiQTybVQtKWAav9O19QRXwiz0vZaHumPDOnvvHn8ot7T8TRbN6jtx8mXEvF5OH5TTIAR/ejuQmz4auCWSurspu2FwMg18hSbWTDEqMqw1/Evuf8tteF9C7VYVEHO9ltGgvZrdLzONG3WQEf7pOmcTaE6eN5zGpz+W/Y1oIoydw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by MW5PR11MB5812.namprd11.prod.outlook.com (2603:10b6:303:193::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Sat, 5 Dec
 2026 00:34:41 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7%6]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 00:34:40 +0000
Date: Fri, 4 Dec 2026 16:34:36 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Davidlohr Bueso <dave@stgolabs.net>
CC: <dave.jiang@intel.com>, <jic23@kernel.org>, <ming.li@zohomail.com>,
	<icheng@nvidia.com>, <benjamin.cheatham@amd.com>, <unsung0317@gmail.com>,
	<linux-cxl@vger.kernel.org>
Subject: Re: [PATCH v2 01/10] cxl/pci: Reschedule the poller with the capped
 timeout
Message-ID: <axNcHP-WpYE1d7HE@aschofie-mobl2.lan>
References: <20261202154404.4016305-1-dave@stgolabs.net>
 <20261202154404.4016305-2-dave@stgolabs.net>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261202154404.4016305-2-dave@stgolabs.net>
X-ClientProxiedBy: MW4PR04CA0335.namprd04.prod.outlook.com
 (2603:10b6:303:8a::10) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|MW5PR11MB5812:EE_
X-MS-Office365-Filtering-Correlation-Id: 881462b1-9816-4225-19f1-08df52678c96
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|11063799006|4143699003|22082099003|18002099003|56012099006|10067099003|261026121527099003|261102123227099003|261021123027099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: NkAe2fGq5M4/+QmFFMkuqBAn3k7R1zwN+JcXfa5cFKGQsHdf7MnimRdjdJHtdNaYvDv90iTfW7iFRFTD2Ar+8nGMEP6KRJYcXaHrJLxFZCqPXzeoWsZtP3D8cgd+zbhtJRCXfUJUIV1fbhbGa0wRXL74uOfI9bejF0jULcRf/6bBXtHZksKVYpQIJFUzUxsJo46KQswGpnSgkxavnj4adZgVoWDb1QqRNGlVrDf14LCGNqK7N+qMEJjht0DxFb4JmnKuElyNg/PMIIH34duPgu0JL7YP3pbWt8q1KL77dcTOBAGaR0LyEZquig/JHeXcOaWNGVVGR4+3yha5jTL60J5zGQ2ReTzy5ukSkXtwbAECJHrCDTXS4ab+eHNI5dCKN17jv5Ke+A5OXawUTYtT/MOgvIWLy8Ewzjfy6pRFQU1FKAvMLWzHOAOdGc9O2p4ZU3RtNx97MPQn3OzDsdKZkKgBOXcOCH7iXK1WeFFTuBUOjX9HjvNMY0FRQTam24sVGJZ62u1CE28ao9ar1NXZI4b0ZnlFdsaFiZI083RfyTAZfBy4jQG8AcCR1IbnvW4Jl7Aqd2haB46aN/Srmq7jXkITy6GXRfxLuwwnTRYcdNxFrwB0s8S/CNk7kFRn0K9ewKeo7jvKKiqJJs2wH0Cun7ydjlGa3sIGGxJt4YOjpV8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(11063799006)(4143699003)(22082099003)(18002099003)(56012099006)(10067099003)(261026121527099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?wXOLxZBGMoI7nQghiwyEFrX5JQgTkXS93Wd2d0hsFSO2tTzdVaiAaIWK05?=
 =?iso-8859-1?Q?W++QnNChpzynfGsMag7owhjDyhuFasUlgf06ODqbr/HmWcyW0VjY6Pv5NJ?=
 =?iso-8859-1?Q?KvvDeQNlCp2jgW2DkdP+7iS2XCRQlAmo8iUxwnhDU0pRRWPfZTcXi5wDVj?=
 =?iso-8859-1?Q?avHOKIXNMXRUTyZ163TEojj2fJFlGI4GYf9RZt74SEubVE6fypyy+ESbjq?=
 =?iso-8859-1?Q?FQs4taCDYLEEvMPDXy7ZOdmfg8pabQXg5y9DwoqBP42zgyCBWIhsJyjmR2?=
 =?iso-8859-1?Q?mxOPTdQhvCLWWSdCuzku9rCILuJZxw1xKM2C2Jclmf3lQduideDGT9Jz1j?=
 =?iso-8859-1?Q?s4Pgxyh55hhxbIg7eriHThq0jGidRXrDuQXMQr2jVTlsvX4PxBsTuSbRPF?=
 =?iso-8859-1?Q?wBUy2NAzLaBFgJ2ZCobChtSfEs1BJijKojcQLeWqZjFCDgB1+8ohBL2bpR?=
 =?iso-8859-1?Q?yLFk7W7cl6vYoWvzSLj9Am2BykO7i8sYMZUdVJmz495kkhlIZLBjFpDPbx?=
 =?iso-8859-1?Q?4qFHs9EmMlpH6jc4hn609k4oo3aJ+eO/wxQx5MTQwQ/tuTChHRgH0Xb1Ys?=
 =?iso-8859-1?Q?S6f2yGkMbiEoG6qznm4qNq6A1dLhUvKDwjM6xDXU0sPG53GhfasKq9kcZD?=
 =?iso-8859-1?Q?TDe/6Ilyv9lwCQGmG55kw5umPHbO6W5yGWxUYU+v5+XetAK3iP1ZQWXqUm?=
 =?iso-8859-1?Q?a9Hjgr/wiTrmppxuokHPqLNYPdhobG73R6L12007N2RZ22JCXQh2gXVZin?=
 =?iso-8859-1?Q?HdmEX6B/jnVtrNWnhfpE+Plkqo6WSbZY2GisPMA32R2/uY7VvMX03opmjz?=
 =?iso-8859-1?Q?msJLZ8HEGQJEchE1Ec1zGdsjX2v4T/U3ruNFtt/u1WabpaLuAKbPmIGI0D?=
 =?iso-8859-1?Q?3B5MaCdqHRiBybSwE9xJkh8nShSDRUgdFigkNupxTLh6wQRyZQ4Z/Tzfpk?=
 =?iso-8859-1?Q?uXvkJF14L6Gxtj7Xq9uuswd1VP9M/X8moYDqXkicq4bzRVoSfyVoHfq6Iq?=
 =?iso-8859-1?Q?pRNGTpST7xyrgCrjg28tbwNUnPtNwYuD3KPr5Ebxbyahh3K8lw8Kwkx8x7?=
 =?iso-8859-1?Q?k8y1F/3OT4We6kLOsIZ51aN82Xi9fHtN0yhy/SULrDfCtC5DmMoM6k26+V?=
 =?iso-8859-1?Q?m5j601BTHbz0h2XqpJWjiOxS8bxUhwY5tkJCQ1Oyd/30caFo8gt35/Tvtv?=
 =?iso-8859-1?Q?0DARRvez+GKzcWEERKvjWSYGQOEojLtGheBgnLzOX8VZ68zdT5CuJ5BlTY?=
 =?iso-8859-1?Q?GBQRwy9KQwm4k2S1LctWXTi8VnG2dAldEP/dS6UTQMvTLTykUzs/SwPcGa?=
 =?iso-8859-1?Q?TGlEc5oHBrNZWjWuJgyn5s5TMyI69QYglqewLGX3eJHKcpDNwcDLwbKcaJ?=
 =?iso-8859-1?Q?kBVA0X8Ao9//ivt26stinT5F85xePYPIYUdQX1UL8jyvAQkHfOEEyt1dx8?=
 =?iso-8859-1?Q?2HhtCbI6dQ4L255crUwMgPTpuk8gz9t5Afax/rPTu1CJ7WEp+88QUHLLa5?=
 =?iso-8859-1?Q?wLPWiWoGB58h6mGjM6bOgPakSu+1Ga/7HMLEcGiuCRUyL0MreGd+F3Hpvg?=
 =?iso-8859-1?Q?bDcMbDO4kMWTCG7kS9qCCbX/qm45qFmrq38b/PmkF2uJTVnyyvYAFJQK7d?=
 =?iso-8859-1?Q?3HS88gzRhIG0eyqih+8r1wunYYakoDKgkoEqTrATMzNy/pSy52i81ripai?=
 =?iso-8859-1?Q?Fk9xbivqGGdeCFqt9tdGj0YyR0tCmYHaE/mzcd8ytTCkBTAQ9DQMOEGLGY?=
 =?iso-8859-1?Q?wiFFasZdBLkYrPEQwWUG6x/h75IOjXQgFdoJ4QWA1zJ8EfFyH7uJufp5Oh?=
 =?iso-8859-1?Q?S2cNvoRgoyOms/0leuQ497pKbO8aJKQ=3D?=
X-Exchange-RoutingPolicyChecked: f8GSAZ0+ghBF9ZdzZ9Mn0Y+mrm/B8AYPTNNA1z3zn7kwGkl90z66dR0BaV9Dj65h/9k5X2tSIvAhMkTFqrgRTx3qEaz/iLvvkji1ZpkuU3qooNB+rMQU68qPWmGXcMD1C41Q7Aqk7xsqBDg5P1ZhXoBtz2fVu7l+1RzzYuKxDYlk7Ri+dG835IwvPuCMboQbZ6+xl/lGo51GwLWY+sK+oKsUGyRuvQtL6W2WEdNWaoPHoT4A/g8BgCE8Whfw7GVFmIpvQhGfHmR1JMGXua3zAUacOM3Nq6HFT1BKQ/hDWvL0TsFjJNYss9/rJ8DdmDaKPY9/co5hH/Azt+GGea+NTg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 881462b1-9816-4225-19f1-08df52678c96
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 00:34:40.9003
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Kyj15i5KfhdbYNEcstTbBKMjm6xptITZhuxyEvS/vfXw8FVVoTHoVzKVwsO/8BX56gOZEiBBOh7Nidcy4k+yeyszMHYSECQnaML7zyg+U9k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR11MB5812
X-OriginatorOrg: intel.com

On Wed, Dec 02, 2026 at 07:43:55AM -0800, Davidlohr Bueso wrote:
> cxl_mbox_sanitize_work() backs off by 10 seconds every time it finds
> the sanitize still running, up to 15 minutes. The cap is only applied
> to the stored poll_tmo_secs however, while the work is rescheduled with
> the uncapped value. Once the limit is reached the poller runs every 910
> seconds instead.
> 
> Compute the capped value first, and use it for both.

I had to do a little math to see that the impact:

1 + 11 + 21 + ... + 891 seconds
= 90 × (1 + 891) / 2
= 40,140 seconds
= 11 hours, 9 minutes

15mins = 900 secs, so 910 secs is 10 extra secs between polls once the
the command has been running more than 11 hours. Impact now understood.
I wouldn't have minded that being crisper, but it's ok.


Reviewed-by: Alison Schofield <alison.schofield@intel.com>


> 
> Fixes: 0c36b6ad436a ("cxl/mbox: Add sanitization handling machinery")
> Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>
> ---
>  drivers/cxl/pci.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/cxl/pci.c b/drivers/cxl/pci.c
> index 8ce58917c32d..96c1e3381961 100644
> --- a/drivers/cxl/pci.c
> +++ b/drivers/cxl/pci.c
> @@ -166,9 +166,9 @@ static void cxl_mbox_sanitize_work(struct work_struct *work)
>  
>  		dev_dbg(cxlds->dev, "Sanitization operation ended\n");
>  	} else {
> -		int timeout = mds->security.poll_tmo_secs + 10;
> +		int timeout = min(15 * 60, mds->security.poll_tmo_secs + 10);
>  
> -		mds->security.poll_tmo_secs = min(15 * 60, timeout);
> +		mds->security.poll_tmo_secs = timeout;
>  		schedule_delayed_work(&mds->security.poll_dwork, timeout * HZ);
>  	}
>  	mutex_unlock(&cxl_mbox->mbox_mutex);
> -- 
> 2.39.5
> 
