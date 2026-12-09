Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796775408;
	b=oe4e5XiBNIp9ap1QlpXbzoJLq4zPPetH3iDvgC59LtHQDvdqC+0qwlQm0Q26DO2z5dlG
	 WVthdWbSZYGpQUdzVRMOjGULbQVnNSWYSzL5yo9GXspVR2VC0lBGtlD05UGjeXEIPAXoA
	 Ec2hfNsWz6oRrZjeHVJJN/MXMNBTNuhYR3bRY96sdiwQr4CsmMKqLflJJSrhiSz6rOffL
	 5FqQuoMK9hW+0t6eOOzV7UnIZg1+sBDwgsX7L9zD/caBDYRhwUsqFo978eli5cA4JevBz
	 Oe6iLF4oP/RtfvE6P7PQqZ3vcJUsPaQ/tmPh7U/S1I3jDL8jh6939bw1jPmt1OmaA+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796775408;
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
	bh=ivAN9VDACCoXwhcVJINcdvH8lEGBMYLdV4NxihDcXCE=;
	b=CdDL7JKtfrKXb3AZSvVYtQmr3P4OawOkjXVmRosbhSs3mNM8qlJqRzGd4GOnm8bFGY/9
	 VIuhvTQReuU32QrB0iCPUMuPbWtvBCa6z1R+G1cDO6T/5sijKi8t/t+jq4UHZ6CH6qhhC
	 tOgDzrM0Ym8UXAJ8u33r/arTXFhSOlNEH2+aaIQAS1/Muo/+EibwXlvhQjH/Xu/QT0f3/
	 MR5TKqp+Dopd+2RjPBflVQWsCApLDQzAZfTh9WYYEUp7d/HxkqC9T5FdXxGLjKvvqvsjJ
	 rMaakAQPWfPBhFtiBWE68LgV47IKlGGFAlsGXtupf5k6TXp4tne5ZyeD/9C4O2baQ+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=meHuUXc9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4225606A31D;
	Wed,  9 Dec 2026 00:16:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4225606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=meHuUXc9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796775410; x=1828311410;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=ivAN9VDACCoXwhcVJINcdvH8lEGBMYLdV4NxihDcXCE=;
  b=meHuUXc9+KjwvZNZQAe+DSxy7EI4P5n5PVQFilbeF2wd+dpeNiAKruJj
   dOab5TUdeXq+q7L6hm7FmHklm4wjKSadh1tQjOj7Y9v5BQa3GMUl6VU8w
   gq3MQn2D/KeGdr7IDlNqOksqf6QeOXubYflX1q9L+KxQ1G4j4rvxM890r
   Jz/4Cb/nxAqqCILe2WSbj/BFiba7fJrXtMLj9LmQNra/tRoST/IbQR3Ry
   RAdgFObQmeMie3xS2eZ2YUSoTkoB1RJ9+2ebvKmTgzFITu86+CiR54NrY
   ScDmJfnvTpvNIbf/OHWatpkncQ9iAZL9pMfCQ3u1kujBMu4KWSs+Qriht
   A==;
X-CSE-ConnectionGUID: v3KjWG1JSAuZsZt1S/0BnA==
X-CSE-MsgGUID: 49XQ0D9PRTqKDXnZOS7gDg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5740936"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5740936"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 16:16:48 -0800
X-CSE-ConnectionGUID: 8O2ot9NAR7C3nxmeRPlVMA==
X-CSE-MsgGUID: ZO/nelBQS8icUZRWCDWB0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15132239"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 16:16:45 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 16:16:44 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 16:16:44 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.71) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 16:16:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EiT8OgA67+GOZCoqpMmjcF/7OKWyDK3NvaAw4sw7KQJtkGTEWwsM7v408OLaFOGotL4+svGqTna3k4Ob1Ol4A8T1zYF/LT1PuCohJ+VTCKW86BijbjRWoQplMWNg+D6pfl7rwHoLRioU4PuTR11d1cfF2AkRwh5opsWmdeZO8Z7Zmcix/Rtex43tFBImwtV/M/wycIngXQ/HDyghQUjN9R6wCBHRvzKah2hXhEmLIhXNNXoTxUIe2l158S6OeaxUvg1a82gC9yNa9oQJYXCumsZT38c+WcEUqbkGZwgt8ByQuqsvdEEuseSnoCBSvEx9+mZHkyu2YTv7ENYyZBJVGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ivAN9VDACCoXwhcVJINcdvH8lEGBMYLdV4NxihDcXCE=;
 b=Tns1JP2l+tAtr74crEXcaMWimuiej/XrB5gSkTfu4c17+nka/WqJkjPehSMRMQjxhJ9ivC8cMDgNac/nqf8t6wLvWdbMEtoBKFR/v1+6BXIHKPxODr10jibnvNQFzEQbJmg6ZkymQpRo55YNS2FZM4FejBy4M0rLaPkw2RiwDO1JlVO0s6Y6c5+elcrA+hGMWGFAPf1kem9Xt+SsgJaC9t9xBcEgCDtk/P3eJGCV4p1U9nh1x1gdVvBKlEEjTAOcDIq11hd7uri0kSg8neLcXDH3qYXY8cskqn47/bLAEjw7Hc+XWQIu5ChvtczoOANjMUxo/YNLZoQpM/BJ2u/Rbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by SA1PR11MB7697.namprd11.prod.outlook.com (2603:10b6:806:33a::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 00:16:35 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::f57:a372:5509:48c3%7]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 00:16:35 +0000
Date: Tue, 8 Dec 2026 16:16:21 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: "Cheatham, Benjamin" <benjamin.cheatham@amd.com>
CC: Unsung Lee <unsung0317@gmail.com>, <linux-cxl@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Davidlohr Bueso <dave@stgolabs.net>,
	"Jonathan Cameron" <jic23@kernel.org>, Dave Jiang <dave.jiang@intel.com>,
	Vishal Verma <vishal.l.verma@intel.com>, Dan Williams <djbw@kernel.org>, Ira
 Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>, Richard Cheng
	<icheng@nvidia.com>
Subject: Re: [PATCH v2 1/2] cxl/region: Fail region creation for a root
 decoder without a CXL window
Message-ID: <axid1fBEmq_PlXGD@aschofie-mobl2.lan>
References: <20261204135754.639574-1-unsung0317@gmail.com>
 <20261204135754.639574-2-unsung0317@gmail.com>
 <1bcbf436-ba47-444c-998b-ba2ca11af7b1@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1bcbf436-ba47-444c-998b-ba2ca11af7b1@amd.com>
X-ClientProxiedBy: MW4PR03CA0163.namprd03.prod.outlook.com
 (2603:10b6:303:8d::18) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|SA1PR11MB7697:EE_
X-MS-Office365-Filtering-Correlation-Id: 6228c879-845e-4912-35ce-08df5589af29
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|56012099006|4143699003|11063799006|18002099003|22082099003|10067099003|261028144727099003|261026140227099003|261022075727099003|261026121527099003|261022105027099003|261021135927099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: 3Fnaht5dRZeMDHUq57XzWyH/ea6qkq3aErebDA6teje/RK9SkRsib1BRnivJVgXHKbJk2ky5neV0Ajv6FF/F0iPJ5OKDFy8AROYmmdaOjHTd8b53IuUKnTMVAliq/qPbipIQCpGmizfzWxqyPNoVD9VfIz/ZHXVdC0mvbrQKfqb1stmR2QXDeBeYjVgfoIpuxK46wme10isuunai3UbGi8frkEHqWTp2Ec910UM53q0fYA9Bmp5CRxKF59DQSCQR+CVluaRMsE94ApZIzrMpmulfXQtbXXcjZSnTmNSAQRGETIr1NztpPg24tpdWsdu3n8nmauqM5ITK6g3y6Uxs91azTf4qjqzdo9ZNhRAvRhPelW139fSNLAfb6jAedE+k3y1W1nIpoNTy6taORvfcqnUpanb/xtMQkVEl145AemV0IQ97zmcjdoWF1W0FlLNFF4+OGsrkkKsBXqFyflhmdV73DkwwMmKrIcQcrDyATmgfrh7YDHss7A7gobVHpWib3RCfeTdqlbGrqOZZMNAKLXgSQpB3OzHAbBAkHy8N3galazFsampzLfQNn58iUOtnYLv7FHxkaMsk49reOdYTr/Fvc9YrPTLCGpjYAnxq0sJHsRLCvw3ju1Apdlkbiwu4LptO3s2yXgL9ZMz7eEZzvgS5NotaB590Z9DoHralwSc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(10067099003)(261028144727099003)(261026140227099003)(261022075727099003)(261026121527099003)(261022105027099003)(261021135927099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?KZVyLESliKy25HrFkv75cRyIveob6N5Ker/3AFZh2oeId1qdiWESDnA9VKea?=
 =?us-ascii?Q?LcUuYYNQBHGRXSZr5jdYlzWYb+BIj5GtkATW9JUuy0IY7OWdAT9RPdYTEgwD?=
 =?us-ascii?Q?rVX8DVwr2QR7X0Zet2g0GEsk+LcCcMDjFAv0VZW+NjRJMNv2ZSEOzGSC2Au0?=
 =?us-ascii?Q?t8/PkfoLfMpCC64CXayer1k03gv2muhPOCjU6JPRqD0eCe58Oc+hLDNjXGoH?=
 =?us-ascii?Q?mcEh9it9Ft1Iqk0y/w8wVKGxAokFCNfli0cZEcMu5kEMfqLEqsV2F611diVP?=
 =?us-ascii?Q?pXCi4R7/TowVcBYsXEHm0mtCMXP2+y3z6XbAEez7SFa3Y3qELpp2/pAg0Srw?=
 =?us-ascii?Q?x5Lp3SgyR0UHOM03qqoD5RfTV97UNH/sYjFusOZkZqVHy/BikEIgaN4ARENv?=
 =?us-ascii?Q?cXegdyX7Hn2rnyUM1idx8kc5iTVSsxPF/38tOMKKPFvCGxueGBAyLyOid9f+?=
 =?us-ascii?Q?/RJO0oQ/j3DE5ol1KEypCIvlyURxrKPgfE215hS7E9/ORKJJnVS7iFWeYZ25?=
 =?us-ascii?Q?tCv2R7NUXmNm/1RWkP3OFjLN8oLLQeduI1my6hmyj9DcjIHBgfV19h7DW1z1?=
 =?us-ascii?Q?D6jxMWLz4hp605hJqw+UM+yhxwrAGjhaDo2NnxanZH5mUwCwnGKzkcKyOGLO?=
 =?us-ascii?Q?i7mWuhV4mQFuZHb0WcADOBNwStHO6kINxzfzkLOkL4pzR2rNYUQeeYOAmj/8?=
 =?us-ascii?Q?xnklizIiK+LhlxH0m2kqOlkF70GtwvNKWmYg4Q2vZnLMW7QoReczBFv0Zk8e?=
 =?us-ascii?Q?spyKkWQi7Mvf+pfGu2R3bfqGNbJMVw6bcBj1IO/SRL57kt/athgZpIni6X1i?=
 =?us-ascii?Q?oftps5gZkW1FMpn5aHXPmiPktgAN2MUslVhcw01kkSbCPqFKZcqQdZSfukQg?=
 =?us-ascii?Q?Vv2eRuAjiMkIjNDV1hfhVn0CaCw2ak022OY56y6CdNFiliSbR5M+M9e8d4r8?=
 =?us-ascii?Q?CBK6gURVHqZdyhxcGeCxuq2k4ycQ24eucLliemykgXUn62eaXwreH2xqLJKZ?=
 =?us-ascii?Q?tTB+UalevTILgAJV/5/k+BhMQPlPMjQWPFJ4xpa1wtGu56W+U+kupuN6Y5Yw?=
 =?us-ascii?Q?KVt/MwXqnZKTl4bpuBIQ46OCZIXTcLpnFxhY6Ffb4Af2E2apu9riBtCbm7Ja?=
 =?us-ascii?Q?c8m5n54ehDnNO3IU1ltHN5rCjKntAUh9Mzq82eFa7D7QoLrTeVwfypcZmT8a?=
 =?us-ascii?Q?bqNQxQkDJvD8ZC8io1KdPzYc6N4mMdA/8MfqJJEdlGymxpKgRm/pp1Mr0F4X?=
 =?us-ascii?Q?4KDCxsCFbK8BiPH8go06uSA2Ht3BmU9Glahec89IfQ/18h4KD2d5RHPODPmD?=
 =?us-ascii?Q?fi5rquKzRJ051GBVfOnHpd9ZeFNX/9tF0L4tgi4kwtl5tfdAdCeAcbn+atHz?=
 =?us-ascii?Q?b2x1CzTGd5hfcPDtRHb6yCTrKi4IEidklp4PKiwUvCXBA3FtIoormn6RoqeV?=
 =?us-ascii?Q?+kfF86WSbgOP1DuiIgwHqzFbQS4EWIhwZIzsLKsFo2qq8wQNT9Cin3JrzKbc?=
 =?us-ascii?Q?Mo/6qrXJj/nlwNj8ciUwt8HBE8li4g43rx00zbKUMVRuSD5Bs0L16Uw2LnT8?=
 =?us-ascii?Q?uc3zCTL6uDKFf3Mrezi9funEFk23b89ht2eF1pijR72J1M6BS59WstyCQ75h?=
 =?us-ascii?Q?VhynBOdRYlyGShJkCcCG/hzg0+6Bp6ATnZ/JKJ1BCQVjp6a54jqtb4TsR7cL?=
 =?us-ascii?Q?D4Ia1wif7qDYzDdWogmdnZKImuHvqlCx1e6zQfWEiszRcGLNyz322F6y7gz1?=
 =?us-ascii?Q?qz1+ZQPk3hp7mw99L1QNQhWiIRMWs9c=3D?=
X-Exchange-RoutingPolicyChecked: EJypZst1Vm1GnrV7+kI7IFMy1EBujIkHfPuSgdv5jUeQeyM5f6vm9y1q9zbIAON5ZdsKIstLAgiBKPq2I9G2F3N/K8abECokls+8epG+9BEi6F/4KW+YFZ319PFyn876/x5RaQWIv6cJEtEjDBqIAl5v9suFDvNNFwUk+CJbZyJ/dl2JomeXAjxbArcf4sK6S11NJN13api98ESIt1cBi0ME1if9pu7ODJ4YpO1oaBHEU24fdKTu4ugDWnl1OVU4hvA5Mbu2y2Jzga0tVBwFcGPLubEs5dDGHtMx7DqYPuPv1ct0BvAik5K2iThNm33xGPV9ftBhWiqCrhoqR6U2Ng==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6228c879-845e-4912-35ce-08df5589af29
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 00:16:34.9358
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RhEDZPgv+aG1TdkUq2f3PVkK89e5im11duSSxxeW/ouOIgiHJLrHn67Yf14tNvJ4LNI1PHql0ZYWTN0Ziok9xgyLM0P4vnMw3YdHvR4ipEU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB7697
X-OriginatorOrg: intel.com

On Tue, Dec 08, 2026 at 05:06:27PM -0600, Cheatham, Benjamin wrote:
> On 12/4/2026 7:57 AM, Unsung Lee wrote:
> > A resource overlap can leave a root decoder registered without a usable
> > CXL window. Setting a region's size under that decoder then dereferences
> > NULL with resource_lock held, which can stall other resource tree users.
> > 
> > Both the sysfs and the auto-assembly paths create regions through
> > __create_region(). Reject region creation there with -ENXIO, before
> > either path can use the missing resource, and log the unpaired root
> > decoder with its HPA range in pair_cxl_resource().
> > 
> > The oops was reproduced with cxl_test in a QEMU guest whose 64-bit PCI
> > MMIO window overlaps the cxl_test mock windows. The same state can
> > arise when a firmware System RAM range starts inside one CXL window and
> > extends into the next; that case and the auto-assembly path are from
> > code inspection.
> > 
> > Fixes: 23a22cd1c98b ("cxl/region: Allocate HPA capacity to regions")
> > Signed-off-by: Unsung Lee <unsung0317@gmail.com>
> > ---
> 
> [snip]
> 
> > 
> > diff --git a/drivers/cxl/acpi.c b/drivers/cxl/acpi.c
> > index 666452c04c..13609e2e98 100644
> > --- a/drivers/cxl/acpi.c
> > +++ b/drivers/cxl/acpi.c
> > @@ -898,6 +898,13 @@ static int pair_cxl_resource(struct device *dev, void *data)
> >  		}
> >  	}
> >  
> > +	if (!p) {
> > +		struct cxl_decoder *cxld = &to_cxl_root_decoder(dev)->cxlsd.cxld;
> > +
> > +		dev_dbg(dev, "no CXL window covers HPA range %#llx-%#llx\n",
> > +			cxld->hpa_range.start, cxld->hpa_range.end);
> > +	}
> > +
> >  	return 0;
> >  }
> >  
> > diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
> > index 7573cd115e..4a1386ffa4 100644
> > --- a/drivers/cxl/core/region.c
> > +++ b/drivers/cxl/core/region.c
> > @@ -3106,7 +3106,7 @@ static struct cxl_region *__create_region(struct cxl_root_decoder *cxlrd,
> >  {
> >  	int rc;
> >  
> > -	if (cxlrd->dead)
> > +	if (cxlrd->dead || !cxlrd->res)
> 
> I've run into this bug with some broken firmware on our machines that caused the CXL windows to overlap with region programmed by
> the firmware (decoder == AUTO). In my case, this wouldn't have prevented a panic. I saw the following call trace:
> 
>   ...
>      cxl_endpoint_port_probe()
> 	discover_region()
> 	   cxl_add_to_region()
> 	      match_region_by_range() <--- panics here when HPA is de-referenced
> 
> I think the check should be added to cxl_add_to_region() as well. I don't think cxl_add_to_region() is on the same call path as
> the sysfs attributes, so it'll need to be duplicated if it isn't.

Hi Ben,

I'm not seeing that path. What kernel was it on?
I am seeing both paths going through the new check...

create_region_store()  >  __create_region()
and
cxl_add_to_region() >  construct_region()  >  __create_region()

Probably need full oops and /proc/iomem from that machine.

This looked good to me, but I'll hold off on tagging til we understand
what you are seeing.


-- Alison


> 
> Thanks,
> Ben
> 
> >  		return ERR_PTR(-ENXIO);
> >  
> >  	switch (mode) {
> 
> 
