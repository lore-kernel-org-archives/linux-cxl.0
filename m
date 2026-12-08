Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796691668;
	b=a3xeiU5X9CarRzUEG9ylCpoXs9ZaHt4ZNLFUrZCQgzlBoBOJcCjxIf7IKQxnnbWoKSoQ
	 FLh2sCuMfe+vkERNYJo8dgNIDxLVF7dgCZqZxAODHdm0wiVjJywOVKQ+nSD5srr2+bNHA
	 bjlwpnoS5PH5BZS43HPRG3NHi+I4yOR+w39XbetK4GsUM0zex6ks54jntlNfhxmxnYkCv
	 QTRq/nZE0Qk6N0ceTz2Sp8CI1VMFJxCoHUr0uSZX3zZq6NiUpDR2ZGsjUfBeBSxh+Ni2N
	 z5gJS3iSH35CnT4eTUg7oRTuyAYCpHVmchLEWcNmlDQ41oORFWk23WrJpVfn8uY+v3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691668;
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
	bh=uQsWZ4K6r7dGktjpFhBxyB3GsPWUrpveib/p9bKEbtA=;
	b=cO3AXbZxpSI+0mVNLRJu6GW1ZPJvGFJxNBffHg+sodv2mvqWM91upPacPVpl/aXYpAaB
	 i+K8m6QBDgfmnMGRD5qShI923Z9r1fh2ND/owebkrjqFDk6tGXrD6ZA0jD27d0Ot+h7Xa
	 32ZPCbFSfe3YZPcTuyIh0AT7q0nU36mU7BivpGQxJl3B+Bm8MRH0FZdPCnqdFk9mvPk0W
	 3C5aKr5MgHP+yb/ZH8Qf2EoBbrfAt1bR7nO/8/T1aVWg4nePQGCWTZs+NzARA2PSLyywj
	 jgf2UcCl6TBXc7quh3RhtCEmnx3brO4YpKQeBCDpMCLf7XVMPPtpYbD8N4P1zeOCnVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZOVsCsgA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4087F606A32F
	for <linux-cxl@vger.kernel.org>; Tue,  8 Dec 2026 01:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4087F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZOVsCsgA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796691668; x=1828227668;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=uQsWZ4K6r7dGktjpFhBxyB3GsPWUrpveib/p9bKEbtA=;
  b=ZOVsCsgAL4Gz9p+9mPo0ADtg4NNmgOwTLlen5GII+sa0y8R/XkizsXWE
   oAwn3uoY4KP19CaZo4V7g2FGXyJX7CfbSWQvWd8+5Z1aJl9KNVLbu+j98
   GNcv/YzKA+nFzsDHmRxYv+tJz64ExhXTgvvrru+TTekAYaxMiZ8JC0eps
   Tw9XL3aL1fpTZOJMDUbEQDyjphSb1qPOyHvCGVNVkISwad8kfCP04pBb4
   2/MfvkalrC8nYXv3dOYXjIIPZvTd++t3ZabTrGDHSZGRuvS+FzMIrnGtV
   2iIYUXDegl3J1i9dcRJm4Tpm0CslExXzaZm6YQfGUVHqDcHcYE0d01tPh
   w==;
X-CSE-ConnectionGUID: gCqJ2r5NQJ6pzwQiDn2rJQ==
X-CSE-MsgGUID: FasRc1kHSYiuYSyAsc5srA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5668400"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5668400"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 17:01:08 -0800
X-CSE-ConnectionGUID: D929Z6VrSjqwaq2aZV80+Q==
X-CSE-MsgGUID: 7M2G4rIrRGSEDaPWBXLpBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15363541"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 17:01:08 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 17:01:07 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 17:01:07 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.17) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 17:01:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rhuBSpynauQPkvaHyDn+hc/IgwK07vamS1C9pyA1Q/jHIvyWD2Vz7/uAgjmFKuES4u+ISSw5DcXj7WnyQkUgxhcqOl7uhrnWbWpHRFOgMysbv5vfKg3XZzhiPxfVYp9unZRTTyf1eu26OpwLtqSDrO/SyEqfADxoYANIPVe3RphgqYEhLDgT90mT7W9tf4L3MCca7/yySYmARjRAFmBzSI59fcsCLFva3GU+H+qCvX7sLb2eO5ie8a7qxJiDDEMC5uOEdz9RsrCHOANLlFiVC84kZOwmdhafZQybtRVRcWOje7u3oTXZm2grFucIcsVjfurPkg/wwM7DqaQBBm/8MA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uQsWZ4K6r7dGktjpFhBxyB3GsPWUrpveib/p9bKEbtA=;
 b=KOeJPCnPBNaJdgezujLfRQrlGyHGPeCPqOuuVoV3/bXFoT9sumMtbjJkJvw1pWisn+KmwkYb2uP3XLXCp5MXDcfJhkLLYeDNgRsXxDwe5ti53hJhaxoa53jc+ojP73IdzroHwTNpKukwRqsk5KgmQlXez4imRraMImOoKn3CErCRQgR3PTRmc4ev4WO50qCFVtTukLHEgBOIGPDev3qHFMkCX7C0etno476D7VlxrWMkNAs/D534rqG1JVTVjMcJK28cL7F9BTEiMQQ0a85n39KCHWNOStaH7GYfarQceKaKsqXUgFsSls8r3AOJYH+F1GNcny1IT4yErYx9bY0Hmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by PH0PR11MB4999.namprd11.prod.outlook.com (2603:10b6:510:37::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 01:01:00 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7%6]) with mapi id 15.21.0688.011; Tue, 8 Dec 2026
 01:01:00 +0000
Date: Mon, 7 Dec 2026 17:00:51 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Davidlohr Bueso <dave@stgolabs.net>
CC: <dave.jiang@intel.com>, <jic23@kernel.org>, <ming.li@zohomail.com>,
	<icheng@nvidia.com>, <benjamin.cheatham@amd.com>, <unsung0317@gmail.com>,
	<linux-cxl@vger.kernel.org>
Subject: Re: [PATCH v2 02/10] cxl/pci: Preserve Mailbox Control bits when
 ringing the doorbell
Message-ID: <axdWw5WrPItsMFqq@aschofie-mobl2.lan>
References: <20261202154404.4016305-1-dave@stgolabs.net>
 <20261202154404.4016305-3-dave@stgolabs.net>
 <axNcUhoqZd4zivui@aschofie-mobl2.lan>
 <20261207042224.2t7gborvwuey44nk@offworld>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207042224.2t7gborvwuey44nk@offworld>
X-ClientProxiedBy: MW4PR03CA0279.namprd03.prod.outlook.com
 (2603:10b6:303:b5::14) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|PH0PR11MB4999:EE_
X-MS-Office365-Filtering-Correlation-Id: 96830f21-5617-42b0-069f-08df54c6b951
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261009223027099003|5023799004|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: ZDBM5JjJu4pMI6puPYKoJSRbmK6VBWCP7IrMfnSxoouilZggz2zCM8RTNur3iqj1u159KaubFrv/hBPSQ8kwqZb91HF8jvCNF4yV8U4TaEEy9Wu0UEmz/1MKD4cp2c0jk2A66Iyyrim2+y2j5a8Xt4TYKT3QbqPKupRc4Tse4RdYLkyZUUo0ybSz2lw4UQgLDovi7EAHuBCQrePFRks9hlSXJTIZTgjWx+CI4q7SVJG2oPVXvcYqwwgSx9qUkVlHjhQ/9XWkJ84AZRcrlSs2MU1pcQNEbzEFwPx5u03zle9eIVFs5yFPqNgsLIkmcJ2JpN91biRFve0GJbD2gVv73Z5Q8/USqo0y5NUndMCcd1K0Vd1jX69rTuudLAcbnKmORysNoESUS222ZflcaMr31063omlkTQL//E8sqQ7N4OtDgXfkB9qaEdPLEpWY1sjjQXhNHeCs+lOsBFKe6MSKtukMSCNGoel7Fk0h7ZRpIU+isCDa1gprhMGyPFza624vIkcRJMge5YPaf5FRWRlklA/68C3zz4mkIHifrrlkH2jVqpNQX6ll+WLotnY4u2FUQ1J9Z/8y31k++2s0f5mvgWPOsTKyl3pZbvzY2I/kUd4paXYhxRG9LNfsU0FyY5lbXGP/zsw5r5sF3NnYFFF26WxxnSmb/KmhMJal3Qoa5KY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261009223027099003)(5023799004)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?44SoYVUFLVlmHWxOb4fxAJW76g9GEkFTjM7eFhadky8KaLRgeRMr8lQrF2c6?=
 =?us-ascii?Q?ejmXzLjtPIau+wXMRmCm0OzGYhgty0ViaB4PahuNHSSSrQ1sGVc3fCCTTrPG?=
 =?us-ascii?Q?cZ4fgHtVnGhYudiovYzaF8TnDcHOoqebComH8ob2Vek/Ua4stVM1KACSAJmB?=
 =?us-ascii?Q?yP3cSeyMb+rCgO3aHy5XSptBybcVxulr4b4806AdZEOynH8m1hnknJ8dac3i?=
 =?us-ascii?Q?auEGYSYlprf0fHDpH12sS2a1D+bDCOoA6UOldiAdPVin4eN5rPKE7rknBukk?=
 =?us-ascii?Q?f+rCznyIbTdBu4nfh96U+o2kA9KSIKHrHTRAa1yb9NopqX7KE9NR1oYurIgo?=
 =?us-ascii?Q?lJEY5wSN950nIR6mT3ZP/OhHcA9bYG2E+TFFocMuyyYluJoDm0K0+CEcxzc7?=
 =?us-ascii?Q?1fWQt0mUJDKsf8b+WTy0IWFIKcmewAb5CHzDehPxtbYBoS+e69sLReqL1Fkq?=
 =?us-ascii?Q?62p6MrL9eCS9SERGvtQK1EDQAQHaQWEv5SeVSZWJBxMzy4cP7bHFIGz3rCgr?=
 =?us-ascii?Q?6o3xqkGiOLB7okZ91UpqaYPrrXfjCnBEOkrkqktL9tDHcWWarh557erO5yo1?=
 =?us-ascii?Q?2x55ePo6kO2tGbRIEn7boNoRygcVl2dr6uXRSeQUgRZXibs6UCb7SauRj99Q?=
 =?us-ascii?Q?gKpWRQKkLMeNJ14Pm+hQhjIXsMZUwiXa0573nk4ysM5PDVG8Xp2ZpqE6XJnp?=
 =?us-ascii?Q?1y6GVrCAcZrhYyNX/vvZmzfeFsuW529IwxtGOBeAPGpJmv5PQCXmCCRPSOOk?=
 =?us-ascii?Q?P7ctru/vAL0ETxo+YeN1kdjGcxqfacps9Qb2bTT6ZPuvVnIu9gYx9nsnnzGa?=
 =?us-ascii?Q?ClncfnDMHPdG8noI2G1hLt+VwTxgqXBSyaBOcxx7COE/IgQvE2pZUOX1IRU0?=
 =?us-ascii?Q?ZT2WxpULYAJ4WbOwZbYueQVzSqMMuT95aS4dXU5oui3yaN+8csEEFWZnULUW?=
 =?us-ascii?Q?Zjvntygu4xB5Vs6U8UPPRVtgXK/JlFgmLoJKkNjOO3VWUA1lazPgjaP6RJge?=
 =?us-ascii?Q?74mtnEV3kAGZGD05mSKKKGU0P5CrQ6RMmjLtAJUCvNt13H2D5dJhjoLJfUnG?=
 =?us-ascii?Q?E8cZ7/Xnj5k5B+UIWxvS8AWgHlpzOSAHKDCHS2s9iqrs05OYiYa+tsSQwls5?=
 =?us-ascii?Q?6n/elSR9VJvKPzOhrJvPzrUTONRAapWR3hHM27CO4dOKrBbsVuERdbwxeOFk?=
 =?us-ascii?Q?SZIPLq0RteipZvt5ZEZeyqGnbwao7yMGl0y4sg7sI9RBE0C+29JshnArV9v/?=
 =?us-ascii?Q?cIqAhKftZXYItgwGtmuR8RIFrrhwpuJrTwnVA6l6lsp+FOgGRI3HfUDq1EUv?=
 =?us-ascii?Q?jC4QHY4Zzax8+qR6O+6iYxe3t/7uOZwaMbedgEJHxK5qCNKO3SeWGJxynqL4?=
 =?us-ascii?Q?CdX/4wTWZMj1376gwR2eW2vCZxw4xDgIn0+E/2wV3+ML2OAAQCkxyU5PaVC9?=
 =?us-ascii?Q?M06K21SWhVty4wCUAz3NbNtWPzJUV+PgldLI3VgyCv+h6Y0Az0B566gTQZy1?=
 =?us-ascii?Q?fqIwkcHSeLoJr1UhLGyviZmwnERLgYgCnC8kCHUPgAgyps24D9m6fvB2DHPe?=
 =?us-ascii?Q?IS5TrdgXDc6uvyWudKlE8Ti6XLdXNFYdGYW7TOVWhLwDmBBhiZkt6vRT1l6J?=
 =?us-ascii?Q?O7wVUQe8PnRUr76+UidNs6DmwzI7k8cf6QpZoDttOWogyWC3AftVwkfEimkU?=
 =?us-ascii?Q?BlXoNJ3fquzlZYWhGsXgM3NJTVgjNbogzBbaslX0D/bMuKJ8lOC4u9n2disJ?=
 =?us-ascii?Q?5cMSSfS1e8vd+Ns85krO3xZzXcwDVQI=3D?=
X-Exchange-RoutingPolicyChecked: DJSwv6HacsRxGA9Ff/pfFw84PzJGM0/4XeuALFYCEsaE4fCqNCw8nKurX7s+Gz+rU0Sr7vlazozlmSo8TnAKG921/zDf8SUzvFx3Y0ewa9iWleiCWX5fzSsf9SFz8fSzrgO2oRx/eH5nKJHxrskrYY3EEvrIP6gEem6JpArmc7zJsSqvLrxGM6spnn4m9cOA5Y1ONWpzRsreOD4J9R3ZfvmbjIRYYKsLV3p9irIiSQOUbSl485fPWcBMPw5UoU7uH4L5p70mzToTTwqTf5FVz+VqJsWG7yTTv9ulWtX10hl5AEETA2mK3c3cLTPdAASpiCUJvccdrSeicPYsGgXSFg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 96830f21-5617-42b0-069f-08df54c6b951
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 01:01:00.0937
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CaSGHNPOZeRmRlAz4htKWC3pLh4nxSR9g4O99nW+klKJ8fq8o2KrHC2ah5tmg39RcCELY0uc0rq4nSa4cvuDo4VriwxJ1d7hAso70lzlLwk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB4999
X-OriginatorOrg: intel.com

On Sun, Dec 06, 2026 at 08:22:24PM -0800, Davidlohr Bueso wrote:
> On Fri, 04 Dec 2026, Alison Schofield wrote:
> 
> > On Wed, Dec 02, 2026 at 07:43:56AM -0800, Davidlohr Bueso wrote:
> > > @@ -262,7 +263,8 @@ static int __cxl_pci_mbox_send_cmd(struct cxl_mailbox *cxl_mbox,
> > > 
> > > 	/* #4 */
> > > 	dev_dbg(dev, "Sending command: 0x%04x\n", mbox_cmd->opcode);
> > > -	writel(CXLDEV_MBOX_CTRL_DOORBELL,
> > > +	ctrl = readl(cxlds->regs.mbox + CXLDEV_MBOX_CTRL_OFFSET);
> > > +	writel(ctrl | CXLDEV_MBOX_CTRL_DOORBELL,
> > > 	       cxlds->regs.mbox + CXLDEV_MBOX_CTRL_OFFSET);
> > 
> > What about the bits the first cmd use to clear?
> 
> Nothing in the driver relies on that. The only other writable bits
> are MB Doorbell Interrupt (bit 1) and MMB Attention Not Needed (bit 3,
> from PCIe), both zero by default and never set by the driver. The rest
> is rsvd, to be written back as read, so zeroing it was the part that
> was off.
> 
> What does change is if firmware sets eithe of them. The first command
> (in the probe) used to clear them, by accident, and now they stay.
> The driver uses neither.

Right, it's the interrupt enables I'm wondering about. If firmware leaves
MB Doorbell Interrupt enabled, are we OK leaving it set when the driver
doesn't handle that interrupt? It shares the message number with Background
Command Complete, so cxl_pci_mbox_irq() would run on every command completion.

Also, what happens if Background Command Complete Interrupt is already enabled
and cxl_pci_setup_mailbox() returns without installing the handler? It's not
cleared on unbind, the first doorbell write no longer clears it, so the next
probe can start w it set.

Should setup explicitly initialize those two enables before we start preserving
them on each doorbell write?

-- Alison

> 
> Thanks,
> Davidlohr
