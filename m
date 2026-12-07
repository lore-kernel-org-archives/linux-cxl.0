Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796681689;
	b=iBrsQyhftJwq6UlN1rnghxqso4KiZZGYe2WvIjHOlyq3Y2JJ54kuesu8pFzxmcMC7YyB
	 lrcnFkKA6pvjsp+DE2ikgz3Hs8l9D7/6zRO7uMln4UoaYRs9vCn53BqxD/dQOWIMYPpmv
	 5J+TduJkkuQXQaDI0A3ytsCI522xVAjgMLHYcA9rzWXLW5xoZF0Hj6pRiQaTxopcxFP4Q
	 w0oarBzvJgm8WZnIqsPyId8JbXRbam5pNZDu2kRA8iKVj537C8Ld+7LICuMlTYEDOllWq
	 hZncJRB/0EPupzkkpIw91rlWFWWNvFyctpIGQYXd9I5Aap1SEesohh+l28dnJhxMpvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681689;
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
	bh=B0Ijbv5Dm9NRENj3xTIJfTd6FuoqwOj+FSmsZHhpviw=;
	b=csQ3qn1kVRwqXpUyPEszEJuOiBSC8Rujkj159fOU/b+TnRkVm8lOcUcUNKADIvuQLQgF
	 bIBzXbFpSFkTOhEY3YYD+hkTazMv/lPXuZ8XTxdrrgtONGtoCXfNbI0VCRp3ZExhd+Rjy
	 /1AUypzcAk1j/Bw+7l7+BoMIq37F1JxQchRDvaGhhDEGWu78QeIOQS9hihudX6GwsQDIz
	 N3op3+HU5VId5PQVWVaSRZCfwrKimDPDQYelFdYtIC6nl71G2q9dKIFzobsjnIXzVGPEX
	 gP1MMntnbXI1q+u/zGSg16o6s5gJUkZREyZfZQAKEgg7Ru8E5+vCmApOl/YDu1z7KrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g0oLkMBt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C65606A32D;
	Mon,  7 Dec 2026 22:14:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6C65606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g0oLkMBt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796681689; x=1828217689;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=B0Ijbv5Dm9NRENj3xTIJfTd6FuoqwOj+FSmsZHhpviw=;
  b=g0oLkMBtA7Gu2csFIieCusrsL6zzAQPe7ptn/24sU5I7DUT8wmwXk+Qn
   nJcnOr+LmoXYuNG2XKQvcXi7LmHHEMcLnkaAUvrWhmaID+wJpnfDM1fbl
   JjS49JmPdmbMCqb4O1jO+oyFYbGcHDO4bTf8RuyGYFoRkzhli1f8gHe5h
   iIwalikW22AYeN9stsL6sWF4jGTSElVk4j4ZrKBzGLeKogVc/5ZSgbaYY
   xqQrPE/APFpS+56c+oCtghj7lxjG13yl/xns0Je8lZq4c4N0OIlqHfzT0
   YihcpBcVxJzoe1rYXoL9nBQ4tHboL0M1NfPmFqAFa79bOF56G7O5rGyUM
   A==;
X-CSE-ConnectionGUID: ToUxF/grT0eyKGHjvOh8uw==
X-CSE-MsgGUID: QYgxGa1sQ2iExAi3B2WgAA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5630072"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5630072"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 14:14:49 -0800
X-CSE-ConnectionGUID: HHZDfltVRF++qXX+WDz5ag==
X-CSE-MsgGUID: 7hJA58MyRc++uhCfEqzB0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14949873"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 14:14:48 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 14:14:47 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 14:14:47 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.29) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 14:14:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qSKEesO1NKIFmbRNc0l+4sbDdGVOWUW0k3K7b5+4aTmFqHqUypSOdTqX4Wq4BjwRrgOITEjqtSeWXNPreSFSRmnzJcB3okfVvaOYvwzrYP30Ob1E5P6C5VwOrOrZZZsi6JEUmNBUcv2l+iprEDwQ4aBNvXPfvYGwIU6B+v9b0s3Yu6HSQw/jY4AQr2DtbjG/9fPybnzyIVb7CExsAMcqHT9VB/hOzTlEHNEsp3SpsyteXCqKre63q59XaEMEdpFDa3Dnt8YB8dRObei3XA//J51aSKQ93js9IcNcE2jBjO3OhCS+iNw2JMp+qH9xc8B6daxsN/GkLuuYhdW1KxcKAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B0Ijbv5Dm9NRENj3xTIJfTd6FuoqwOj+FSmsZHhpviw=;
 b=pHH9uF6UCdbljViAmUmal/5VwQBFzHWzy0/8QzOxhRCYxj611Y71kVzCfaYvRMxDUYV5CgProlk/74VmiMoyNzzeW4eMLJcuy6uv9axzLSIJb10eTdnhypAuySv8++oYtg7fphP4I0Uy2CXw1Wt/M7fzNgJ6obKsjRIbC4svZ1l4I1f1ebd0AOoiGpF7ygQzI2iy0ma6yZJMNbM9WmqKtijzYvusW/56Zo5mSFOObeEhkefclGMnzxdHOzSz2NP5yKYPn3Yzhun99fcn9fKBeJkhVXit9JEer0+LKhRa8XZFJIhHnlCsaCqwgbgwz6Y3cgZNk80cz+SkmKSYISDGoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by IA1PR11MB7320.namprd11.prod.outlook.com (2603:10b6:208:424::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 22:14:43 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7%6]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 22:14:40 +0000
Date: Mon, 7 Dec 2026 14:14:36 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Richard Cheng <icheng@nvidia.com>
CC: <dave@stgolabs.net>, <jic23@kernel.org>, <dave.jiang@intel.com>,
	<vishal.l.verma@intel.com>, <iweiny@kernel.org>, <ming.li@zohomail.com>,
	<linux-cxl@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<kaihengf@nvidia.com>, <kobak@nvidia.com>, <newtonl@nvidia.com>,
	<kristinc@nvidia.com>
Subject: Re: [PATCH v11 3/4] cxl/region: Start unmapped poison scan at the
 committed decoder boundary
Message-ID: <axcvzF-LhUgnspVp@aschofie-mobl2.lan>
References: <20261207073519.66191-1-icheng@nvidia.com>
 <20261207073519.66191-4-icheng@nvidia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207073519.66191-4-icheng@nvidia.com>
X-ClientProxiedBy: MW4PR04CA0378.namprd04.prod.outlook.com
 (2603:10b6:303:81::23) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|IA1PR11MB7320:EE_
X-MS-Office365-Filtering-Correlation-Id: 400d5e9c-ef20-40c9-ba95-08df54af7cf1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|18002099003|22082099003|10067099003|261102123227099003|56012099006|261022105027099003|261026140227099003|261022075727099003|261028144727099003|261021123027099003|261021121427099003|261009223027099003|11063799006|5023799004|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: EYW9avOWeISXGRY+krnstF6RUDsJtSbvOfnNZwBz1PtSwg08jOG9R7JY0PNYH2A2iQp0ndEVsl057cqABCi9C4hT5wrMXMDaXAD5O+/IIT+/QOxZHREEqWcPzySGmO8Jjt5aSW2E0g8thO8LqhU8mTU69oATUg52YK9m5Em+sELdnGdVmM0ESxDHf9g+QNKCKJhy1f6DXd+M+y0zoGGZmhtoDkFkiYkGCgnNqL0MzbREJJaO4FX2LqkPn3y/xQc61pHvQirQVXWS332kDuaxywEnIkvKTQxSdrfd6hynxnBvAqjqjYyiO5Oo3HHOmwwi/ib9ZHTSEzmryk5sj5cKJ5XTmbrtXlKFpIQjeqaxBHorZzp+xh9ajZPVJPbLfzfQs1crOECxSolqvti2axzk07ZdvCcRax5I71ARKYvI2uGenFUXB/7jTyrL/FSoZCtbdwDmF6FfAJMBk+yeKbVzujz8KV4yngGX4r6SkVENwZ4JJ4NxXqTOHgwPRVoHcV3zeE8gOOXzH6suJqS+46ZtzcVyp9Cjv3FcR81/4j30DG/PlpLxx21ra8XbOACV9f5LOJ0bg/Rg2VOv2ddseTfn1KSUVLa6Ux56Ev6OCMl24X8hOhQ0/nG0XAKVEcWurzqdzbV7leojNZuJEG5y+qzTNRlmNYPwnbwLXAFnl4TwfmQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261022105027099003)(261026140227099003)(261022075727099003)(261028144727099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006)(5023799004)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0kKwvMbtE+HuglLk0AxZScCr0DYqnDt2jTMgzw45aYgAtBETqCRWy+Ggk1MZ?=
 =?us-ascii?Q?LXp2JVRDJXeCP33wXSBpxygU0QcQtUHaz5WMn8PkEYwb0QMnVZbWHRj5IUAj?=
 =?us-ascii?Q?Euxd2ZuDv4ktYlvARCh4D5Qww0ZCggVW4WtQS+OfD6vXEfuz8DiTZk3BOPI6?=
 =?us-ascii?Q?/3mNRcOrexaLd3SstxKuVsQaISUeDZO9wGsTYBuzRRFUQfk3SiMEA7eNiBMH?=
 =?us-ascii?Q?eGS/WT+wi3WneaOEnZmidvjV2Pk49MSohzRbHzhkRbld+KLlRgFbXm77GuTZ?=
 =?us-ascii?Q?z4L5WhQnZU3WPW1KDHGZUEW+0cfbXb6mlffmFRVIcgEvlidt2oknNTzGv7gq?=
 =?us-ascii?Q?cbuaq5wFRJY06w6mlcQtK4Prnc1kibryazqP9r05d6ll7l36NCIbgLnNNgVJ?=
 =?us-ascii?Q?o3P4AQPDSCA4DaFvC9F/0U1E0iECIOgIUh0yLzdURZZjBmmJYVPTcf5OXqHb?=
 =?us-ascii?Q?kYw4eTDZJRM3cj5/timUV12mYUuMQofiHreZ9VXGAMh6iIJZNmrz3kvBPwvz?=
 =?us-ascii?Q?NvkEwy1QfPlA8wL+S+nDbanSmdkwkmWaoexbuCyKGF3Td86v9/Wx7uoegsrD?=
 =?us-ascii?Q?8ncPm+8Iql8saDF/MTSOp1gjfP9QuPtOA89sDhADXmBmTKvyEA6VW86HcbCs?=
 =?us-ascii?Q?mk9zxnGTsLwzO6oP85t0jMd53XqM6UtTwo/0h90Cy+ypi4XbOsoIuxYs5Ukd?=
 =?us-ascii?Q?tXEhgmbYbpCsI8VO1mCwbwJk3ppvNJZS6/H4T58g5OG4oWuGLYBK4IygsnXN?=
 =?us-ascii?Q?38WP++Fsnal6kcsdsqWZ2KMQE7dOAqq9zWqM4olLR1NXpD9V8ry16kc3OiCo?=
 =?us-ascii?Q?LS+PllHQCttx3B4SnfCX9O2MozFgheTjfX8ibD81pcQrrxl5M7GxucjJ9WSX?=
 =?us-ascii?Q?bmOUA1gQSxhErZKYPeZBXTneClUyebmsOY+oxklvIflYgYj8PEsSg3Q+Uypq?=
 =?us-ascii?Q?vZv0/Cp+cfMPNzP8lRuHhye0kix0uixggTy+8D4/NpkJvH12Yy7dOBygYHS8?=
 =?us-ascii?Q?jLV1hlEYfG6OCYEXCL6XfDSXh213CYQtUk3LgU85gHnx+mhBNgIqfK0gnNHs?=
 =?us-ascii?Q?BuaBWtFEGzwzZBai3gRFwDKSJqbeXCYNRT3LoyMmbxFEx/x7zDGZ6gXRcqe2?=
 =?us-ascii?Q?MXe8Jyik6Gu+2LhcPN5Xo7JIYbnNx1Bdyg2ZIfoBzjAsg5ZxNS/I2RzKH8ds?=
 =?us-ascii?Q?nI6saIn/+fDc1QZMlIFuO9sO+WoS/1gROZN8rJtrUJQyhK8APsTSD9oF5+XM?=
 =?us-ascii?Q?4BiXpiZdBKQZvSmaKDiNJQesKpqA5HPcwZv/8tw/i/cdh+GZ5+HM9/DJicgt?=
 =?us-ascii?Q?x8Y+YK3+bUWzMep2TZd9jOKhmQxtR45ZbcNzuuqfBsXNbji3bVfLUvOcVQza?=
 =?us-ascii?Q?/7Z9RXXRjBUOmWSDAAVb5pCQbfmEPY9kZwZEShAB3TBi3Yl6CZNCO5zHr5SD?=
 =?us-ascii?Q?Ky2gM0CL4Gi9x4adQWM3/PixBQmrqIjiCP/iHaxTshOVIPoawBNHAiftlQdD?=
 =?us-ascii?Q?wnooEBkpR6URyQW+Au5hGJ07O4tyq/lUhjXm/QkpvxFuAR6X9ShFH7teemRV?=
 =?us-ascii?Q?VNU8WXiAf0I9qbpjKBgM+wTska5ZU4az+pt7jCWiqesCwBIxlFbaUYuFc0Zn?=
 =?us-ascii?Q?KYpFDTF/urOxdT4UdZ4KVgaK8WYXpNjlc5PP/+OvNJxkvdQiGwsE401O7nBb?=
 =?us-ascii?Q?1cdmSnRKsebK5J4b6wkEFHuiN0USKk2jyaWwxbXkPXpzgvfxkEZ50cGiBc5o?=
 =?us-ascii?Q?rA13T0IdKjpDjOfyenxYDf1VDn3eQ3Q=3D?=
X-Exchange-RoutingPolicyChecked: bgfQZVOG+ZAhG7BIz+rAnTALWoHNAy8N1O81HV3h9V/LYYvN0E7Kfnjrgb5cyLo0CqFJU43a/ETmOXyBA5fLi+Uh7KY19kZkPc692gCxR1wt9DL2rUG+i9F1Mgvz7ltFx7PGIVJc5P20k2WAhuWdShNQol9bRjSUtCH0DIWZn+jKo/54hsN2P8uIed01fktMzqin3xcToS0E9qWGxMiISWRb5ukODGiSZUigjPL81CcsHp++XFrvfkTf/+8k6QOI0jCMU0X28bzcRv1R4ldm4KD3XoNHqhFpkNzrD3vQtxsosT64aPWAo2yqeap92OzPNe8grF8nVqNjclvoNWnBuw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 400d5e9c-ef20-40c9-ba95-08df54af7cf1
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 22:14:40.4802
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PI4ubMvTwyOTknru1zfGXjnBn2OnFOiAuqlC9wUq6JaY7SEDngol/ueVT79Ii3GbHQenrks05TDAR1QSeCteJSlZKXWn/Gqh7A6e83A46gU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7320
X-OriginatorOrg: intel.com

On Mon, Dec 07, 2026 at 03:35:18PM +0800, Richard Cheng wrote:
> Endpoint poison enumeration is split into a producer and a consumer of
> the poison context. poison_by_decoder() is the producer: it queries
> each committed decoder and records where it stopped in ctx->part and
> ctx->offset. cxl_get_poison_unmapped() is the consumer: it continues
> with the DPA that the producer has not walked.
> 
> cxl_get_poison_unmapped() ignores ctx->offset and starts after the
> highest DPA allocation. Uncommitted decoders have allocations too, so
> their DPA is skipped by both and poison there is never reported.
> Resume the scan at ctx->offset, and scan later partitions in full.
> 
> That requires the context to describe DPA that was really queried.
> Some decoders might not be contained by a partition. Such a decoder is
> not queried, so it must not overwrite the context. Update the context
> each time a decoder is queried, so ctx->part and ctx->offset describe
> the end of the last queried decoder, and ctx->part == -1 means no
> decoder was queried.
> 
> cxl_get_poison_by_endpoint() already resets a negative ctx->part before
> calling the consumer, so drop the unreachable ctx->part < 0 check
> there.

Tagging this one and posting a separate fixup for the Sashiko complaint.
The fixup could go before or after this series.
See "cxl/hdm: Reject decoder mode changes while DPA is allocated"


Tested-by: Alison Schofield <alison.schofield@intel.com>
Reviewed-by: Alison Schofield <alison.schofield@intel.com>


> 
> Fixes: be5cbd084027 ("cxl: Kill enum cxl_decoder_mode")
> Signed-off-by: Richard Cheng <icheng@nvidia.com>
> ---
>  drivers/cxl/core/region.c | 18 ++++++------------
>  1 file changed, 6 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
> index df663f925967..f4d63c3b1a34 100644
> --- a/drivers/cxl/core/region.c
> +++ b/drivers/cxl/core/region.c
> @@ -2937,23 +2937,17 @@ static int cxl_get_poison_unmapped(struct cxl_memdev *cxlmd,
>  {
>  	struct cxl_dev_state *cxlds = cxlmd->cxlds;
>  	const struct resource *res;
> -	struct resource *p, *last;
>  	u64 offset, length;
>  	int rc = 0;
>  
> -	if (ctx->part < 0)
> -		return 0;
> -
>  	/*
>  	 * Collect poison for the remaining unmapped resources after
>  	 * poison is collected by committed endpoints decoders.
>  	 */
>  	for (int i = ctx->part; i < cxlds->nr_partitions; i++) {
>  		res = &cxlds->part[i].res;
> -		for (p = res->child, last = NULL; p; p = p->sibling)
> -			last = p;
> -		if (last)
> -			offset = last->end + 1;
> +		if (i == ctx->part)
> +			offset = ctx->offset;
>  		else
>  			offset = res->start;
>  		length = res->end - offset + 1;
> @@ -3011,15 +3005,15 @@ static int poison_by_decoder(struct device *dev, void *arg)
>  		rc = cxl_mem_get_poison(cxlmd, offset, length, cxled->cxld.region);
>  		if (rc && !poison_efault_forgiven(rc, mode))
>  			return rc;
> -	}
>  
> -	/* Iterate until commit_end is reached */
> -	if (cxled->cxld.id == ctx->port->commit_end) {
>  		ctx->offset = cxled->dpa_res->end + 1;
>  		ctx->part = cxled->part;
> -		return 1;
>  	}
>  
> +	/* Iterate until commit_end is reached */
> +	if (cxled->cxld.id == ctx->port->commit_end)
> +		return 1;
> +
>  	return 0;
>  }
>  
> -- 
> 2.43.0
> 
