Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796688283;
	b=OX6ieEbD7quvSMkJEkL32kWb1vCsZXcLb+noQjS7Rzr+77QqnzGtS5Z0YF51nt0/3SEm
	 46X1vS0DScThOiRDgS04ZI0FDj3D7GExUl879zZKgegFbAhx23qhsGD3l4xRGnS8GHTZc
	 KzKxqhn/h8BpaOJAuRXatTqXtExwY/vQCy0KmkYlaCe8wTZWL/l+ZcULyPCPQQ7ruYJjE
	 wcp0J/tZz4JrVc1ziIkHFqAirvA0jcWarKLo2oyRcltcgVx7OYXqevDpGdXZoF9sJ4VFX
	 I+g7TEBrLnVtlXK7cCW5LkmTxmD7gCApjxQtVHFoR8JG5ns2B8CFUIvayGA0KkDFq9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688283;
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
	bh=SbV7JN3QDDwleHu/meXllu4AAzcTYG0p/4a8XrfEoZE=;
	b=a3dqp5G94sqjW1hFP1ag1FLektHZRr801V/ci7oh7hD+6M1KBeXxAYe9tKkb/Pyiu9dj
	 PQ6kNw0YC3PTOo7OTbOw30yNesDV7UggdGh1Ve/2kVNsZED1kjqoaoiWVAl+sQsaD1wfC
	 lR+x8IhxDHsEWUtzu6b0z7/AT9H0dlXMeI2jTnIdle8exMK+wiWOwpeSc/nV8g5ETBgA4
	 5H46VkA/975HAznfCpxemp7XMhYJLiiNaxue3fLaCRMilm86x6ROwy0eHKNrGUUDHmolb
	 NDQ6KPl6WeKag7oH0CPjdE5Zw8Bfpsr0tp6KR5pUAoLFk8ulsuJinrMb61x3jUEnPsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="g/yAVGcz";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81218606A31D
	for <linux-cxl@vger.kernel.org>; Tue,  8 Dec 2026 00:04:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81218606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g/yAVGcz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796688282; x=1828224282;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=SbV7JN3QDDwleHu/meXllu4AAzcTYG0p/4a8XrfEoZE=;
  b=g/yAVGczDa1sp/6j39xH2YLuuapWxXKzDt7fo2rv84fxw/Ab32bb7yC7
   SyVoTSaUJBaAf9GgzC7wYI3LRWyveKa8bO0c5N0hrOKgvXCTWmQo1uqGZ
   BibRnBSEVkcWVj1HKnTt9FACvkJdKKMKny2IgIBGva57xZIl554bpLrey
   TRu4BbXZca1H6hzHDDtUI+dVeTfJo5OlhmYVltkorjl8xH+puCqwQbrZY
   HfoPUIheTMCE0oECGQhNfgOwSsyxtuglntHTq5+K7F9AVTnvsCIwK0lVY
   WpFgoxfs30MUOhD8klAPotLeRuYCopM2s18OjTourbse7BpN92e7NNFig
   Q==;
X-CSE-ConnectionGUID: ZZvNqSiETdqhbb+b/mXFmw==
X-CSE-MsgGUID: 8geTtF6mTaO41ddOo50MPw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5475952"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5475952"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 15:59:49 -0800
X-CSE-ConnectionGUID: EyZAdajcQNmvPYAHLi8hig==
X-CSE-MsgGUID: zNaKoV/1RVKhqCwbhf/yAw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14706525"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 15:59:45 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 15:59:43 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 15:59:43 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.65) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 15:59:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v3Un+6NbXBM/FKrxSfBDONrrjLDaSAQsP4Xf5eQmAUiHbB1vd2dcDhk6APHm6q8HUK0jzAPygKh5a00EvS1aJG+2Kwj13eS+aTFjWHOCJteiIoCSTtQ/1PbvVRcnI3yAzNv3PYHG95MXHYits8M4wDsRr8gi4bOwfhE8p/iIvPCbM6HllGY7rkQxgUCH5LlPQfAT3Xm+09EuwRwx6oHgyr+a6JjKJndntEFiUValv34Rm2DM7oBeHA4aglqs7+4C0Gcuqh8wX9NM5QjioCz4F9cxFuKtMK+xNi4AIJIHsp1+ZdVke5mNVCuauN5ai/2z0sHQNw4RJb5hvZHzvu693g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SbV7JN3QDDwleHu/meXllu4AAzcTYG0p/4a8XrfEoZE=;
 b=hG2iKhvjuMjM+S88n+xFfQbbxtsRzhOVhXGCS2yX/lGxYpnHyrGDJJgYbpUHaiKyGBGe4dm/eSaphOGnLc2Hisw6gnWvuOIPGZjvQLpAOTtBrad8ZNLEtADigBOEoLzR8VLWAOtP/ns0fphoNLx4Y9/JE9Klt9QgXhBrc5NPgAD7vHRYchf42qVHlVhvVu1VaGwZqsujB5t1QNrL4Hdf0IPSJ9s+awMSnRzy9rF1cAdaUuY9z9BA+yhq3kyu9sTWR3CWp0oUVip+BUKgsre1udyIIwXXNdzlJIIMlYum9rpZh/voZBxEVfSVusz+DNh97PG2N6S4+kzIz6rJirTJsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by DS7PR11MB7737.namprd11.prod.outlook.com (2603:10b6:8:e1::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 23:59:35 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7%6]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 23:59:35 +0000
Date: Mon, 7 Dec 2026 15:59:25 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Davidlohr Bueso <dave@stgolabs.net>
CC: <dave.jiang@intel.com>, <jic23@kernel.org>, <ming.li@zohomail.com>,
	<icheng@nvidia.com>, <benjamin.cheatham@amd.com>, <unsung0317@gmail.com>,
	<linux-cxl@vger.kernel.org>
Subject: Re: [PATCH v2 06/10] cxl/mbox: Stronger
 cxl_mbox_background_complete() semantics
Message-ID: <axdIXcFX1ypV4sB0@aschofie-mobl2.lan>
References: <20261202154404.4016305-1-dave@stgolabs.net>
 <20261202154404.4016305-7-dave@stgolabs.net>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202154404.4016305-7-dave@stgolabs.net>
X-ClientProxiedBy: MW4PR04CA0111.namprd04.prod.outlook.com
 (2603:10b6:303:83::26) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 0e6e8e4e-1685-4651-2fba-08df54be251e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|56012099006|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|10067099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: V+krEpD8aKwe5libayHUUi808XBOEM5tPr9zksI7TgBuMZrHsGlJkRyhIRg16Qc7LA9C84L5MSglKbB5g5iMuQoAiJrJUbAdoEXxx2lcyMbF2EmI5VwBZGWqtmgyvUaNljxYP91BhkjZ6lZlDaIE1dswHH7Y61WwWQcwEAJonx6LmLfhOhLGb5BT67Z2H2XhZX8XfoqJkUWntQV/Z2PiXtJ57rX5uqS4/KQc8xMexTTjb63/blp1guSdMSidC+/5wZEHWRfYy3WO0zCfPJ6LsCX/SCTTmtCclioYyfwkCPKuqte4Fip5n+0yXWzhisrezXt+ubGl8LklxhWfTUBRNRs5Aip8RDaN01u3+e2oO+iWoKx1BJEshE7w0IouWGeut0DuyP7LWMU9joApyYvU8sYvbbatF+/j20RPU7DnLsSy2hstVJrQTcNl69lSHMUWRNr8ZahpH1XhLAdmaugc4A3WsKGZEzlbk+nnyLzTksi7O2JvPe6jR0+i1ea89P0gGe49ckJOHqQvoLcVMBiCAcZ85EG1Kk+FYEaPslA5ymVcmzKcgEVCKoU3Nhh781JKhgmuqP0NDbcagEbZLJqfbVtAv/Z5c0WfM7IJC3x6aHXVvxIgv8HOHgWEz1Pr8S9i0RISttew70nfo9OXticQ9FIZ1/HinoMHaZWkTUZi+tM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(56012099006)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?KzIZ71JzkL28zVMAXPxo/kXBXtXEQYz+gxfBg4hw645QXsNtkUXj0mscgSRS?=
 =?us-ascii?Q?9OZZ6CcX6tV96jnkN/dAuAVFB+k1aY40sOxdnCPq8OtCc1c4HiV+1LY/9zfn?=
 =?us-ascii?Q?9qx+QJFaROBcX1xMnDjx1uzdG2CnXe8O4x7MTHr0sKR1eW5MbCg4TuPRbkpJ?=
 =?us-ascii?Q?SBNiv8vmmdKEtv0N/Xy7QjuGHianAv2VfFiAv6S2Q16sdrAMKR+RPCwdckEB?=
 =?us-ascii?Q?Ok7UfjUR5DNZbdIRTaw5Mm3OQEoVugx8Vrpg+0TwxMtdKo4jrZTE8bAQzn0c?=
 =?us-ascii?Q?PDXBvKDbvI09cYU9QBtUqKtP45Enolcd6IGS7OzJ9c/kAbdXBMQs+81Z3+iD?=
 =?us-ascii?Q?o1f0MU3aI9Xk+JPWwWXKiCNhQmavswsRYH7RTZhiexqi04fiMKkQFL0ppWlW?=
 =?us-ascii?Q?4F7El7PxYbPTZI6rBoFm+UEcIpfzJRCpmmz9rxnAdIyFdjTsXQPl5re/P2tV?=
 =?us-ascii?Q?gQaEm4cpJW+pA0ZFtjbG/sHWrjV/PTw2FPf3XpOPuHmfO/P1IWzH6h2M/7FN?=
 =?us-ascii?Q?b4rhCehaQ+htYnbajMRiSJboiUx8UsVlVWG+wnxuWei5PFaQhdjLjy8ZrLMc?=
 =?us-ascii?Q?kQnxeNvGiTCe+gGYUlojwH3rnHL17RrgnxC0zn/yjpRQd8tW8fpoe/QFdihi?=
 =?us-ascii?Q?mt8jB+32GLEscdmSUI6gMr4DD41LCo7zgwD3730UKjrbWfGJbDaYU6FUgasj?=
 =?us-ascii?Q?xDeU3OFg+zPDZ9NyuvksK4sRDOZoGL5w/SZqivHFo4PI8jrTbQ7PU0qB2z3J?=
 =?us-ascii?Q?pPhKsGRUZbPHsP7GNoLm2W/e4X9B0ngskd+FpS45nyOsFPYRzo2y7WwyB7Tp?=
 =?us-ascii?Q?VuJ+2rNTMWdbAs4Xpa60aFT49P8nTm9DPCPQo/TSlLf/Tn6RhfGqOltLXMCk?=
 =?us-ascii?Q?03fxsrWYQf3+yukcIpVb+guUj8XeXDKaWOjqKF7dm4cc3tEMan+RhfMene94?=
 =?us-ascii?Q?Vu37HmHu60ZwvdXeiFihfCTC4of7PrPEWTBGGTVrGUdW1+gwc7ucQ+GTTtUQ?=
 =?us-ascii?Q?0tc8Tn0c2mJIB3kTRiHwCXRe1yImYutGfavfl++01ePkciYd/4zel/8mhTIo?=
 =?us-ascii?Q?hE4AmV0PAmZbBmc4kNsK2qq8Nzh8vfChoXRQG1DqQCPNUmDI/xmNx35l0Tq6?=
 =?us-ascii?Q?SFWwpshqUpukjNZa6oMtpV6zD5BqrNcUllgwXjlAhTsVAirlUe+010q2W116?=
 =?us-ascii?Q?MOtJ3DU7u6l6vv2Lt9Vg2lIWVvb5CDhgGzSkBwyyQjFt/41sM8s9qVClmdW9?=
 =?us-ascii?Q?/3wun8rQwwQkH54S+SPqN2KtfQi+21Tf3Mg1duisP5bUqjTT5nsPh8kKIE39?=
 =?us-ascii?Q?ZT9CiQaviAM8aykzofTopMGTVneRGzABgwy3zLs56viHsqStWtumfMZ1roKz?=
 =?us-ascii?Q?PkrisMizYth5MSfeCbwVn6JaQ/fFyWvjGOoNfnjLQv7E6mJ2clGG9esfkE8Z?=
 =?us-ascii?Q?KWTXn+xGFHtEYH4TBq7wEyWYPaIuKFtbX8XcQ1QKocht2rT3aLVWKeihYBJe?=
 =?us-ascii?Q?ye+Y8c3XfviXF/Pe3mG62ecjIKBKq16ULx/13ITWsHUJTkzZ9YIobORd68+4?=
 =?us-ascii?Q?IPaAWfcXoP2Iy2U1eZMNpELUtqcExh9SqZqkpMEfjEK1KwmAVou4eonfnmCg?=
 =?us-ascii?Q?PmdVGZerA8A68GZmNRdnLvXIHpl3x9dj08b1oclpcDNeyXlKayuyMoH65qoy?=
 =?us-ascii?Q?NwCNoRA7INyvN2KTXDM1shFentZyaSqzZFO8jED2l24CXepeHuTpGZm/4cn0?=
 =?us-ascii?Q?rFY4nIvtgm4nLo0LTLAyaTfsjAP9akE=3D?=
X-Exchange-RoutingPolicyChecked: a3uCdYkS+yslPGTFeJiTAU646d3BJn+ousWngbS6eG4qi9m8+JtpOu4vGUkOzhBdeO9XIdePU7Y/jjGovzZTRouibEZfpJIM7CwXJohMvvEpiudc358D+HM5yCTiQxYxu1cNxwZCecVPghuz826rn0fziGuynQOqp9+5Ej8Ck0srrQ8P7IeqGWagcjrGsvB9AvAp6nIxWn6+TDAXfIfwPdMQXxBOr30W6sG1KzM0+zx79exYfBDgkM40JSRiF8jlpSJtzq5of7KlIcasSBX4bDSDTr1rMt55XiMGMHh3A8kWJhiE7uWE9sZfVQZQtBrw+Jasb41CEnSgNzpQlxeQvQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0e6e8e4e-1685-4651-2fba-08df54be251e
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 23:59:35.5546
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 17JzArvucqyJoZLff+vgVoIBZwcz3q5lDT96saYlCp0eQXpnTfcC6oTH+A7s5lj/zbFtm3Js2Rjzo66HsQN5glscn9BZW5PiKfsIWixNn8w=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB7737
X-OriginatorOrg: intel.com

On Wed, Dec 02, 2026 at 07:44:00AM -0800, Davidlohr Bueso wrote:
> Account for all situations where hw has no on-going background
> command. Current semantics do no change with this patch, but will
> serve for later supporting cancel requests. As such rename the
> helper accordingly.

Could you spell out which cases this is meant to cover? Is the
case we need for cancellation that the Background Operation bit
can clear while Percentage Complete is still below 100?

s/do no change/do not change/


> 
> Reviewed-by: Jonathan Cameron <jic23@kernel.org>
> Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>
> ---
>  drivers/cxl/pci.c | 16 ++++++++--------
>  1 file changed, 8 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/cxl/pci.c b/drivers/cxl/pci.c
> index 8cb9c5e48489..ef4853296e86 100644
> --- a/drivers/cxl/pci.c
> +++ b/drivers/cxl/pci.c
> @@ -112,12 +112,12 @@ static int cxl_request_irq(struct cxl_dev_state *cxlds, int irq,
>  					 dev_id);
>  }
>  
> -static bool cxl_mbox_background_complete(struct cxl_dev_state *cxlds)
> +static bool cxl_mbox_background_done(struct cxl_dev_state *cxlds)

Perhaps cxl_mbox_background_idle() instead of _done.
Done sounds like we're checking for completion of a particular command.


>  {
>  	u64 reg;
>  
> -	reg = readq(cxlds->regs.mbox + CXLDEV_MBOX_BG_CMD_STATUS_OFFSET);
> -	return FIELD_GET(CXLDEV_MBOX_BG_CMD_COMMAND_PCT_MASK, reg) == 100;
> +	reg = readq(cxlds->regs.mbox + CXLDEV_MBOX_STATUS_OFFSET);
> +	return FIELD_GET(CXLDEV_MBOX_STATUS_BG_CMD, reg) == 0;
>  }
>  
>  static irqreturn_t cxl_pci_mbox_irq(int irq, void *id)
> @@ -129,7 +129,7 @@ static irqreturn_t cxl_pci_mbox_irq(int irq, void *id)
>  	struct cxl_mailbox *cxl_mbox = &cxlds->cxl_mbox;
>  	struct cxl_memdev_state *mds = to_cxl_memdev_state(cxlds);
>  
> -	if (!cxl_mbox_background_complete(cxlds))
> +	if (!cxl_mbox_background_done(cxlds))
>  		return IRQ_NONE;


Can this now return IRQ_HANDLED on a shared interrupt when the mailbox has
never run a background command? 

>  
>  	reg = readq(cxlds->regs.mbox + CXLDEV_MBOX_BG_CMD_STATUS_OFFSET);
> @@ -159,7 +159,7 @@ static void cxl_mbox_bgpoll_work(struct work_struct *work)
>  	struct cxl_mailbox *cxl_mbox = &cxlds->cxl_mbox;
>  
>  	mutex_lock(&cxl_mbox->mbox_mutex);
> -	if (cxl_mbox_background_complete(cxlds)) {
> +	if (cxl_mbox_background_done(cxlds)) {
>  		mds->bg.poll_tmo_secs = 0;
>  		if (mds->bg.opcode == CXL_MBOX_OP_SANITIZE &&
>  		    mds->security.sanitize_node)
> @@ -371,7 +371,7 @@ static int cxl_pci_mbox_send(struct cxl_mailbox *cxl_mbox,
>  
>  	scoped_guard(mutex, &cxl_mbox->mbox_mutex) {
>  		/*
> -		 * Ensure cxl_mbox_background_complete() checks are safe
> +		 * Ensure cxl_mbox_background_done() checks are safe
>  		 * amongst each other: no new bg operation can occur in
>  		 * between while polling.
>  		 */
> @@ -397,7 +397,7 @@ static int cxl_pci_mbox_send(struct cxl_mailbox *cxl_mbox,
>  		timeout = cmd->poll_interval_ms;
>  		for (i = 0; i < cmd->poll_count; i++) {
>  			if (rcuwait_wait_event_timeout(&cxl_mbox->mbox_wait,
> -				       cxl_mbox_background_complete(cxlds),
> +				       cxl_mbox_background_done(cxlds),
>  				       TASK_UNINTERRUPTIBLE,
>  				       msecs_to_jiffies(timeout)) > 0)
>  				break;
> @@ -408,7 +408,7 @@ static int cxl_pci_mbox_send(struct cxl_mailbox *cxl_mbox,
>  		 * until the next successful command submission and the driver
>  		 * can get back in sync with the hardware state.
>  		 */
> -		if (!cxl_mbox_background_complete(cxlds)) {
> +		if (!cxl_mbox_background_done(cxlds)) {
>  			dev_err(dev, "timeout waiting for background (%d ms)\n",
>  				timeout * cmd->poll_count);
>  			rc = -ETIMEDOUT;
> -- 
> 2.39.5
> 
