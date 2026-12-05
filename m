Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796430943;
	b=wVU53eIMFjFtEwmU/9mNkfAgUOk0WyY1cxNQyoUhKBm8P52anFtjLD/wlWWC8i5xXhnP
	 Yw39N+i25Djesai9R0f8zLE/1t0oV+lOjY1TCO0hB9b98+0S+giaW4kFOkLkFlNCyca3u
	 zXm+hUA44m6ZnTZ1OCSj0upN8/daqs8UfuMZzX7MEaUJemV0e2RA2j4TypzgB8w2g4n4L
	 G6Q0y+uL/AwZ6fp40Sb/EgEnCqicZzfMFlrPuNvYjuNUqrSju4Bq+JUn3Ckllf7iSxdmM
	 1qctVPh1K1LtUhBevdFDizhQoMJpXuRVp389W6BC9iWJ16HCq41euJCoSmjpbeyzlwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796430943;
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
	bh=qEtEuM3S2PPIAwhtT3HGeJMIZyVFBKKD8mUzM5fVdRc=;
	b=YF2gwTfO8pDZ8PPoqQyEcrxoOToWyweQrP0vnUgpujriIGmdBhuWgO6mnivsh4vtniwr
	 s5BRN30kjugCzNf5evnoHjf9X9WB7ikIJJoIH9skxLLF5HWBhFIbLsLsRIXt5gOsTE/4J
	 jQ5rPRX7g5UvVZpzdazGza+6P3IU743aXsp7l2Z0uoP+2mTWkVX8I0LluFl5gjpZF7TMy
	 0XtEazFr2EvCvCeMS0Aili14iVEEQw+6G3maa95oSGi0X33fzwp8hEdmLn4nK0mr7QJM2
	 HQr+7rEZWZzhug39a3tkI/dYdxAyJQNIcYzdeU3stBIf6y9A72w1yGDBKvpNnmKYHqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bQ21syFa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F0B606A322
	for <linux-cxl@vger.kernel.org>; Sat,  5 Dec 2026 00:35:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3F0B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bQ21syFa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796430943; x=1827966943;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=qEtEuM3S2PPIAwhtT3HGeJMIZyVFBKKD8mUzM5fVdRc=;
  b=bQ21syFaKxVe+962wPSRNq57k/PaZw7edqOv+W0mNRHC+9aIKOzm9fG4
   dTjFs2RJYSaoJdJM/ESVpGLNWsdovSzi5nlHRBxXHkUQd0nzMES7u4HJW
   AsWSOi9HtSeLTGfC4VMAbRyPTCX/nhFnbZO2oIUMNZcy91KyyPzoR2skg
   usAd1LA7LvFqUXfgcWm3Y5p2nKZ+/+hLCIOIYj0AawsXHJbC5B+hTFRbE
   LZnPNEv1idVKwMzOU5Cqmk795GD5PsgnJRZD3OJHlDF7bPaVHiLm3Gm4p
   ZDNJ0npuRWAevMoENQKNl8GZsOpcvBwlqAAVVJKHlyZEIaUVGImYv4rlA
   A==;
X-CSE-ConnectionGUID: L4WKMOYJRWyciIs/kc3gFA==
X-CSE-MsgGUID: Xf7keS+TQvC7DFCeDLhE8A==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5424147"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5424147"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 16:35:42 -0800
X-CSE-ConnectionGUID: xXs7ISunS1K5r9AnoYEslw==
X-CSE-MsgGUID: H4IgYOnGQZycI02tLxZJUw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14195891"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 16:35:43 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 16:35:42 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 16:35:42 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.18) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 16:35:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I0ylP0wK1AuTq0uNqU0EuBESVlvoBV05ykdg6z6b3fM9l5P60IJCymAaTlgZuBRQlql6fpro0HNTEe9CzI3Iheyzpgih3a4r1ArA+Y7tw7u+pgUlokO8gTZO7RwodJ+s8T45c7mmFlVfMdOBvw/TpBYDWDFpl+b1yaIv4V11gi4Hs+v0T9+C9NrJRkLex0O0M/B3zFBcBSPX0Tn198H1HapLgSpGFAMAIrS4ws0FNvfwRjloygH+MRZhdBrxizCPZyqyjWtUWp39/efkDy6cKG8wPlQY/9icKearaazym50ZNT7UJC/GlPOF1GxB9JSg2L9lQFsdD0H0Yr2OxOG/mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qEtEuM3S2PPIAwhtT3HGeJMIZyVFBKKD8mUzM5fVdRc=;
 b=QHGrOLTYIb3GcrVF23KuxA7OT9YnWeO8zK49MHlZje0RW3nQvpTZnfh9SkJ/UnVTC6VDu3jaMu1MnKxV1eCPsjJs48br3X96fmI1X/oHRZq/+CyZ21WsMW8kNOLDhIH2Z3kb9rYwgZ/TykTl/3dq7XEb5z/zXpD92pv9kXoV7Hcke5yZ7olsdPO/bUnajOJqZXvYRe+BW1qcYCm7AP9Y5F0P9O8Q8QMtOUDaVXAVX5boOfYtaH2nQqpZOD/BbpP9oqIG0Bh4bYyHVfCm3XxdH4ZjURCgXV23TpnZcYOcEPhB/HFxaCk7q38ddkdbt178421fFRIb0rEU3J/MZsvBSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by MW5PR11MB5812.namprd11.prod.outlook.com (2603:10b6:303:193::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Sat, 5 Dec
 2026 00:35:34 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7%6]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 00:35:34 +0000
Date: Fri, 4 Dec 2026 16:35:30 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Davidlohr Bueso <dave@stgolabs.net>
CC: <dave.jiang@intel.com>, <jic23@kernel.org>, <ming.li@zohomail.com>,
	<icheng@nvidia.com>, <benjamin.cheatham@amd.com>, <unsung0317@gmail.com>,
	<linux-cxl@vger.kernel.org>
Subject: Re: [PATCH v2 02/10] cxl/pci: Preserve Mailbox Control bits when
 ringing the doorbell
Message-ID: <axNcUhoqZd4zivui@aschofie-mobl2.lan>
References: <20261202154404.4016305-1-dave@stgolabs.net>
 <20261202154404.4016305-3-dave@stgolabs.net>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202154404.4016305-3-dave@stgolabs.net>
X-ClientProxiedBy: MW4P220CA0026.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:303:115::31) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 86dd398e-276e-4a45-0240-08df5267ac82
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|11063799006|4143699003|5023799004|22082099003|18002099003|56012099006|261026140227099003|10067099003|261028144727099003|261026121527099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: W2yD2lIbEojdq5GWCOEBLLOyCyqtpTWxwdmnQHrTzdQeBSTB8SIigUDOkGBQ7T+dCW3XbMC506jlNyuHzzaeyWcmxiSTyvj8fE4LTtlwvh8Swwmguiw/ZAejsRaknwqyE8JaCdlrNDWldbLOxzrL95I3uEj4E8M/nKGwQgWAkf+vqjpGVBxBRrbI5HUf8cgZ3uqnTiRVC02lpwcxPCTLT51I6mdSW9Vkxv7xX80uwZDH0AfANPwye1QWBBfZhW60lt0KyAD6LeovC6A/+3n3qsF69PtZSBFvtm8lM8DfT0E8RBJg5StAsw1GP2DvnZdlk2Qjui6RYYnqtQ0cqOno8qHbYJ/c/RJSuv+01XvoXXlyFvnJkBLmG91iR3UELFWmNC4bAbirXb73YoZ33N2aRSx8+oO8N7yfVM1ubhq0tJ2hIapSd9hStoGfpfEM1PNHBr+2PgWOaEnmqpLaDqTQ5+Gbe2K2curlLGrwOgFELfY45eoc72ukRrVKtGq53NnI/VP8sGUS/q9nL/oAE74EIRQXydsd83xwgR4jHsQ6miUUrRVjyqPLgzc1ACPu/VyH2tiuCHCAFIkdkhHaeSXPmcykL8XsLshM7LWY2ei2bknW+CPkanY3fvCK2cAS01172pPYiQvYD9YmgDvx3hhMvJ7bfEudFfxMKSdaZzZJrzI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(11063799006)(4143699003)(5023799004)(22082099003)(18002099003)(56012099006)(261026140227099003)(10067099003)(261028144727099003)(261026121527099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?vc4ky5bbfXug3PmnY1y8Pa+pDr0sdE/NXuOHSqa+7IFZIxNc/NHwVbHIgg0G?=
 =?us-ascii?Q?SDZa6XHD5yQkUxMwA3pwuJC8ixhCXX02WITN1bGHVNJcB808g2ODbY8LlU+L?=
 =?us-ascii?Q?t+Tn4lt1p3Ct+wAqx3IRpBp/E5YsUbDPTBJGZU9CKs3fqvmxF6WbS35zK2fR?=
 =?us-ascii?Q?DoKfTxTymguvXKPKWySKUC/XF4UP9c3DOPw8ocqGnhillAvf3PMw1DZMxe8i?=
 =?us-ascii?Q?PaCpAaDxkPCKjIQph1fPvKw/vVAeq6eCBDbzu0VH/M9FBGGUTXHCaWuenJhj?=
 =?us-ascii?Q?7yC0cBPicAb2ZamTDRS3aOX2sQtvPCeWwv3qHl0T90URUsZPtUA3npFL2cXF?=
 =?us-ascii?Q?L7kSRE5ES/Ffjkrikmqw29eVPQt403FFvWeox8pVoqE5CauWdFeScLgFVtU1?=
 =?us-ascii?Q?TgX1S/bTR/lrzS2UuuLYezCjoYTY852IwYE/rx01GLs8rzaWaPocIvXY54te?=
 =?us-ascii?Q?HS0yCM5MAO6VbTh/h3PXYkWf5JJJhm3iNgCOEEMlAlBP4SVOPu/OLUyu4bkd?=
 =?us-ascii?Q?xofGhlN5dyKbBFbaqfLjTI4dJJum7a9VBrlUEQfl8cLYp8fkKZSsS6JIbPSP?=
 =?us-ascii?Q?wYy91d/2xJECbfqMg5xy0zsyjYaZCi3Ni/RhMjI0Y3g0TiC3H0WnYUSGldf5?=
 =?us-ascii?Q?nx/9QQ3Vu71g/6PoeUkEUtoVkefbPgP4TqzrIj62I/l771yWBTSaHXLmzv64?=
 =?us-ascii?Q?1e8De1Q7tYUbKmb59y8m+UkZCp78GJK1iFKNIcq9+UnrKHI2z1Fb6cIVFHxR?=
 =?us-ascii?Q?esIUN7m7i1aSkE5mUnTBWOZ9XkCmFaM4v5iVt8O8sBPzkW6EHpf9NSZPrEpH?=
 =?us-ascii?Q?O6JbRzwveVttJcOJrggpX+0xYM6LW6fdl+n03WpbO7dt9AjV13ADZgawFB9X?=
 =?us-ascii?Q?Z+jmvNLTJqrK92yMq/6eiir6napWaSEmwjY1YNro5pcsRfnCjkyM+mmsX+tX?=
 =?us-ascii?Q?OiMxWl/UdzuSnyc9389VPGVeIpA5R1lZkfXFl5JuVtF30dWIKrrEDVJdkKNV?=
 =?us-ascii?Q?U3qdX0KDTjW82zq1XEzAAMZIfktH+sklECi3HUAlUCjt2qHWjUntplnZ4hnz?=
 =?us-ascii?Q?yljum5Udk0HO8JP3ILCe943dSJuRxgYyI1N9DywOVa8mUvIqyLOHRnpNM0wC?=
 =?us-ascii?Q?6YzsZNZ2LGBkhPKb453GudMNIZPpk9Ji00yUjIJiXytFoNhSnQOXjXSUbXs4?=
 =?us-ascii?Q?I6/nyZPcH9F9iJK9/8Aix2g9lZNYA1ZQsUu4lw73prVafFvU8WtI+3K74vNS?=
 =?us-ascii?Q?sH9We5mO8iuD3zXML77HR8cp1GZP3sK4lgaYeJQfEjK7mFkpFWISt9a3bzZI?=
 =?us-ascii?Q?ShR8D92uKN/rGBDJuZGmqvIebnO55A8enJizy+EoGRBGZUs6knU8rgugKDyJ?=
 =?us-ascii?Q?gZCvl+aeYUFjH7R5Dw3PHmFRMI+aYyYHCK1BiI5d3xzW5fyz9GUrS5R8vA5R?=
 =?us-ascii?Q?fp+IhxMF+8wpL4Brhh9LuxRWhXlJGQvPLWjzN2vvfjv9H2ZUnfVDXK/Y9UWw?=
 =?us-ascii?Q?GwtqtAVg6gIgkft0cLxGfVdOwnLF49S9h5gfQWgn/8dMKpWcUIOb/ZJEtqiX?=
 =?us-ascii?Q?Um5RTClsFoWExUKG5w4Ri/uqH96Rcc2BvT0Po5UDjdf13EQY3xEkNrcK16gc?=
 =?us-ascii?Q?kATNFOJQA/Habt+nzm/wxdLLW2YKwOpFFyeMCNL3WJ5lSP6wENIOvIRJoleQ?=
 =?us-ascii?Q?AKeOrsyiX3zlJV2TXXmGUqdsGw5aEsu0z9NPS9K+0FljjfVQfjovryRGH2S3?=
 =?us-ascii?Q?An8HLmfG2AykXm7vXFwKUc1BH+WAUMg=3D?=
X-Exchange-RoutingPolicyChecked: KBZQz+zYzux6q6l1hsROXMtJ8nPVdPLYIuilMUI/NoqyKiAEqCKi63842uZKhXjdPAoH4BxpGHfOmNdCaFG8R+sCbSGsy13MuXkTGgzBhLVTRDzIARzzJhq2tufhdL4gJapGh6FTnQIcIulemLDsoVo/SxIaSZljyPzfMQoQU5ek9YaUpGazLnFh6gYvMhKvUvWSdG4w83t2b4+zGz55bm3HxCBioFiA7vmxmxd9xvJjyLIN8hFJEn8EFJfYxxSlBjcGQa6+v0G0eDUl0rivlfxr8bOjUF5aOA9399+MKCgDVYfr8foVi/ne1F+CtvKD9TiLkpgtdsg8AqyozMJV9A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 86dd398e-276e-4a45-0240-08df5267ac82
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 00:35:34.0976
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GNNNKDTeBJyQ9LLv0A8oeuCpsVPnjrq9pI9vIjVoGYZOBpT3GFhXSYaIAE/k5OaYHiS0Bji2osgwZS/zOhcrGIRMZl52cdbPl/1wk81Vr8E=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR11MB5812
X-OriginatorOrg: intel.com

On Wed, Dec 02, 2026 at 07:43:56AM -0800, Davidlohr Bueso wrote:
> cxl_pci_setup_mailbox() sets Background Command Complete Interrupt
> (bit 2) in the Mailbox Control register once, at probe. The doorbell
> is bit 0 of that same register, and __cxl_pci_mbox_send_cmd() rings it
> by writing CXLDEV_MBOX_CTRL_DOORBELL alone, zeroing everything else.
> The interrupt enable is RW, and only RO while the doorbell is set, so
> the first command sent after probe clears it again.
> 
> The driver then asks for no interrupt on background completion.
> Nothing breaks outright, as completion is still found by polling: the
> synchronous wait checks every poll_interval_ms, and the sanitize poller
> backs off up to 15 minutes between checks.
> 
> Ring the doorbell with a read-modify-write, as the enable itself is
> already set. This also stops writing zeroes to the remaining bits of
> the register, which are not the driver's to change.
> 
> Fixes: ccadf1310fb0 ("cxl/mbox: Add background cmd handling machinery")
> Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>
> ---
>  drivers/cxl/pci.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/cxl/pci.c b/drivers/cxl/pci.c
> index 96c1e3381961..fd3db405a6d5 100644
> --- a/drivers/cxl/pci.c
> +++ b/drivers/cxl/pci.c
> @@ -205,6 +205,7 @@ static int __cxl_pci_mbox_send_cmd(struct cxl_mailbox *cxl_mbox,
>  	struct device *dev = cxlds->dev;
>  	u64 cmd_reg, status_reg;
>  	size_t out_len;
> +	u32 ctrl;
>  	int rc;
>  
>  	lockdep_assert_held(&cxl_mbox->mbox_mutex);
> @@ -262,7 +263,8 @@ static int __cxl_pci_mbox_send_cmd(struct cxl_mailbox *cxl_mbox,
>  
>  	/* #4 */
>  	dev_dbg(dev, "Sending command: 0x%04x\n", mbox_cmd->opcode);
> -	writel(CXLDEV_MBOX_CTRL_DOORBELL,
> +	ctrl = readl(cxlds->regs.mbox + CXLDEV_MBOX_CTRL_OFFSET);
> +	writel(ctrl | CXLDEV_MBOX_CTRL_DOORBELL,
>  	       cxlds->regs.mbox + CXLDEV_MBOX_CTRL_OFFSET);

What about the bits the first cmd use to clear?

>  
>  	/* #5 */
> -- 
> 2.39.5
> 
