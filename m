Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796691056;
	b=JXuDys7vnCePXM8dfP7RqzZP3M8ebYAKTj9iM5ftjvML5cXymriO3/vg08EtL/ysBhkR
	 F3Uv7m+zfbynBdroW9hwyg2RL9Jelpg7MrBVEOZbNumy1icLIy44psynbWlH3+r4+6NJf
	 g8v4L6edlBQEjSKKZ4TZa8GrLKENwWLNyA5BiKUBoW9dR7sUGKjctQcedRM7NQcX9inqD
	 Ih7o8VFEoAsC7HIgujMa6LSEiec5/ZnqEy30CLwGkkF48j4gE+mcGs7FpTTTT8Br29sOd
	 3Y42lgoSqQVS6BtLBfV59KNFngbNSgvBsZg8XpDhOGxzqjagU1AX2rN1sOM43I1i5pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691056;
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
	bh=ZhpLj6QI9ZaqlIzrg9VAMV0d8kl38mfNKhI1Q9iSzT8=;
	b=DCH4pZ378EYZ2u5nJiSPti/BiChfl1gCFB2MQvYSOsuntKOFf+ICQCuBLL0an6uhyihI
	 iKM0M0txXm5OAfkOgMsk7I3KHhAMUWAX4F6HIHYszityI5wn/3Gt74y0y2JHb+bII+Ybc
	 85HLVqCTJCCxqoQVLGMrfmWcZ4r9/sVEyZv8Xzko5JvlyjecrRtapP2w2tN3+UH6JNkmu
	 /aQyE2NC9jckgaIYS9psA59eenI4XzwIyIkRWO8lZVdToiFkLvMOxgRtih7Gwwt1v2DIu
	 6uOZRweFlnZ7PdoGgOWdHchzdvqcF+ZdGjN9nhgdPXk8q2bsob4wPMd8qMhfXpjiGrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JJ3d5fCq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFEB7606A31D
	for <linux-cxl@vger.kernel.org>; Tue,  8 Dec 2026 00:50:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFEB7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JJ3d5fCq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796691055; x=1828227055;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=ZhpLj6QI9ZaqlIzrg9VAMV0d8kl38mfNKhI1Q9iSzT8=;
  b=JJ3d5fCqOo6peJWcRXoP/ZhUWn8zIQU0GrEK/yCo4EYCOJoHfZC/Sq8J
   aWtwl2RQk6Gmt6jvaiYU1H6b39s0O4MBmpbLRM5VfT6GYxf/+KvGf5VTM
   kI2zh0CbOMtYVUaJaym3l1KRxrxCFqn+Jr0WKPOz1Vn3pFBZ/pRSKgi98
   y0Vnrm2yfX3Kq+UBgAyk8VU3wzpD4E9sHAFtES1O4SS5F87hEfAbnzrA4
   F51Rpq+R9fhsOp+qWVt9PdQrRLZkJsvG4SK6rT/avB4w9EeZLwCksoDY/
   YaySuu/ln7ce0vzOG2VAgjApKAZKfDLphuVyUV/eiIHCGf5hvzxXDRgwt
   g==;
X-CSE-ConnectionGUID: 0naqVCftTAKt4ECiuCGsFw==
X-CSE-MsgGUID: omhMJviAS1GYrEv6iie3vA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5532029"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5532029"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 16:50:41 -0800
X-CSE-ConnectionGUID: XJX7APIWTZGejPIjxHGVSA==
X-CSE-MsgGUID: C03dDYLARoqiGbVQmZsm7w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="6297956"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 16:50:41 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 16:50:40 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 16:50:40 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.22) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 16:50:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CkjFD6koJ22cz1FJc6rTfo1A0YvHNooMDHyba/T7jV9kNseh83++tzjwx+xouUqfN4Dcvj6mw/6GUE42F8gQ3ebEvqHda21v3RwL0iTqXCM84pV5sp1QPb+/SMG1umTS6lD81P9bxeYiSKgUkBGFGX3iwuNXiFyZ5ZrXr3VY+UKTFJ9ahPWOb7LWIYgQdcwbaZe/dH+x6dF7pa0fk6SsGQb6saT0RprrrwKTMIDUi1XkB2iva6oR0Kx++PIFJOS1VkjRER6DiAMeBPlCRRRFQZVNMuD+XGQ+9obNPTnH+rlno3lmi5EC8ayv1/+0meCrWMomTDSkGFVZzxoqxiq1sA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZhpLj6QI9ZaqlIzrg9VAMV0d8kl38mfNKhI1Q9iSzT8=;
 b=XdW5lH7g8BqYa336ZPoBYYYkCAqPIOHrdoWn9kSTEtWa+MDqEIbylzf4PL8P8xmuZY64hEPzqmEkD1Di6m9xTTzF8bVcDvo3kNu4nSdEeUWa6chDWBgPXQ6HwuAO7Tvq4xGInqSWObEogEOMTxlDkTVNWeuNqg5NgNx446Oxblb+tQWlOAd0/GxEdLgIPl+zBpC1iy/sqsQRCAZ7BzFrKzGGFYrHadgGT6gVQxjmQNqNTZwqu2gbXgTeBPHoGVOgIew1SzdiuQUBWKWiqLSP9z0iGPc0MPyrVSeT92xqIO3ykC3WcW4E2Dp7G2LCRRyBqaf/+PhaZq2kbJhdZD8cOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com (2603:10b6:f:fc02::9)
 by LV1PR11MB8841.namprd11.prod.outlook.com (2603:10b6:408:2b2::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 00:50:38 +0000
Received: from DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7]) by DS4PPF0BAC23327.namprd11.prod.outlook.com
 ([fe80::a1fc:97e0:329a:4aa7%6]) with mapi id 15.21.0688.011; Tue, 8 Dec 2026
 00:50:37 +0000
Date: Mon, 7 Dec 2026 16:50:27 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Davidlohr Bueso <dave@stgolabs.net>
CC: <dave.jiang@intel.com>, <jic23@kernel.org>, <ming.li@zohomail.com>,
	<icheng@nvidia.com>, <benjamin.cheatham@amd.com>, <unsung0317@gmail.com>,
	<linux-cxl@vger.kernel.org>, Ravi Shankar <ravis.opensrc@micron.com>
Subject: Re: [PATCH v2 10/10] cxl/mbox: Add Populate Log support
Message-ID: <axdUU7Zg-IMb2H0r@aschofie-mobl2.lan>
References: <20261202154404.4016305-1-dave@stgolabs.net>
 <20261202154404.4016305-11-dave@stgolabs.net>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202154404.4016305-11-dave@stgolabs.net>
X-ClientProxiedBy: MW4PR04CA0145.namprd04.prod.outlook.com
 (2603:10b6:303:84::30) To DS4PPF0BAC23327.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PPF0BAC23327:EE_|LV1PR11MB8841:EE_
X-MS-Office365-Filtering-Correlation-Id: a75e9efa-d8b0-4664-7214-08df54c54648
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|4143699003|5023799004|11063799006|6133799003|261009221727099003|261009220027099003|261009223327099003|261009223027099003|261009221227099003|3023799007|18002099003|22082099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 1A783hfJIlzz3vj3Xydf3PGQoqqIFa7meD24H9fPTPsmaO/DowVSgv4wmtBHcECipJNuEK/ws/KiUnEYarMjTm/pxc0uxV9T152JjROjnBdtya9wzepC46kYl9bUjWzbv3TO7D5YiLxI4DhnINPJQ/27zcKMLH4YsjlBRcISiI+QAnZbAFIfofPfvc5GuuTMAiqqEaidbbKEgNWiyypvI1rCP5npBze4Jq+Zt2xxWtm9xtsVCz8QDFgD+MZnDUvcp1/w41jQo4NwyPt/oJ8ViD+k5YDB82Q4QgVOlpBHXeDr+GSo/hS8d81EmVHEGNR45mYkqf9UtXR46sVIrqUjVu9QqMUrlTzbcIjWWnuuIVeotvZ8rJQSTRH/XNBkYjTIXMDAloXPKDOYkHNIgilIUaumTl4DJoiPPYcf50NtdkJqvyGY06hI+BmPqIWl2BwdsbLozIl4XFvUGiHoVwhtwUusr3La5E+yDW6rRNA22P3XAEl4pUeeY+mvIsHfXC0mHqmYvUxUoNpMnl2doUZstfDHx+fXKAaMoZznziVy5oeR/djf7oJpCCZjR03MYd7XmGqensniyRIlj2usbmtzhJqnZzVMmwenwpD4HG2BymY5dVPtKULzQLNtPn5BTackdw46mB4OVD8qm/xmHdz8laAFhP5aJSrJTJf2vu9wr8A=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPF0BAC23327.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(4143699003)(5023799004)(11063799006)(6133799003)(261009221727099003)(261009220027099003)(261009223327099003)(261009223027099003)(261009221227099003)(3023799007)(18002099003)(22082099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?s6xwEcFLWKGObrEfpRjnae7E31D5eWLV33DTlmbI/mZ7zYfX1W689h4FcleK?=
 =?us-ascii?Q?+8xEnoxVhMSdksklkJd+BWlAqwikknjYCC9t5pKeb4veJlSGjrVzo1ywiGgG?=
 =?us-ascii?Q?zFwj+vwdfvuRIioaofXn/+y/lNh3iV1M3j0MCePfAuWT20Mge1RkOpiLnDtf?=
 =?us-ascii?Q?Ts1vxXzYnZFpTrMKFcBxhTewp0dDn7DKgege6VQcOHvqMNZfSx1n45MIL4j4?=
 =?us-ascii?Q?GAukSM72u83EQ2aPHqXKgjDaHQa/op5PHlLxpNFaGGFvW+xzsgG62sA2MBXo?=
 =?us-ascii?Q?nL//ZmgPZ9uQfZ5MvaiFZEinq1RhFkgtott4diiTkRUeRrrwxomgo/yQfK1M?=
 =?us-ascii?Q?kfBw6NHNQaBoPaJP0yhl+vZ2S3qreNxrDCVQUScJBUcZVY3hPlclLkDRhIFu?=
 =?us-ascii?Q?KWVehSf65e+fzFmdah64gkn3b8pMnlkfX+6TVmC3QQhJwJKtw/Uvwr6DL0+b?=
 =?us-ascii?Q?+BHTSa2Zjk/sUqyXrv9a3vGNdZ/i1ITUjF4GOfXV/P4tY4gXAFRR2a+QCj/p?=
 =?us-ascii?Q?SgczPuRtpIEodfxC9lbZjg6jydfT1V4wtrjVVBImL9VZOy+OY1/pqLSzGb5+?=
 =?us-ascii?Q?BYY+6gzH5n/gwR5JayKoyS3zu+Nt5QzmATrAPBkUH/XGiY/JsUcdbthrPDef?=
 =?us-ascii?Q?VlCg1R7DElVYok5cZ7wTmkFzq3W3NbOtRh3NhrTrKwsygtTUJOeDS8iB4Ko8?=
 =?us-ascii?Q?jyQlEHeZoKHLYlb2Shg99OxBq4a/arUeCatmp9wUxNoPBvqhTLaYhtpxs1c8?=
 =?us-ascii?Q?vJSz+MoLjhhxDEqR1zI/TreOJVCICV7bXZI59Jz/tGBW2HZGv2Uwgzwz9a+D?=
 =?us-ascii?Q?qym9/ZQuf/pYCDnfK3xZoRMLYRu+X5G7rZ0su3ssCFKyZDgIJROuhbcO04mu?=
 =?us-ascii?Q?EsXd2p2t+NKokjrjHZSEwb0Mm1deKG03a1pcpRkETMTWfqdah3aprB6bm02v?=
 =?us-ascii?Q?PtrZTDukEcKcZgqp04HLZj5breGSl8mZ5lb4WkYB9mnSmJxavJDUcdGXB1jg?=
 =?us-ascii?Q?tsyveyz5THlJtDp/oO2HFqoO0VhPLwE3xLkudr0tseuUiNt0H/Td6n0gY2z1?=
 =?us-ascii?Q?2jK9Fe2qDYM95yfyQjisvkQS2juFu0/xh4dDpWc2EB+eLsOdMhBf54ihuPmn?=
 =?us-ascii?Q?9aEuFOwIvRj3r/yDThKlGH8mWumaLXThBuDtDgplpWECylGLP8LZU42bn4VH?=
 =?us-ascii?Q?J5O4PaNAv7I7S9/xLyjHcA5C1y0P8yfxvJs9tLuLbEZDXRrQtcXdgaoQeZcP?=
 =?us-ascii?Q?tP64Ss5Mz5XALGBcoEsbSGbr1b+Zb3kcXzZhvG8x3YjghCBYvizdBCPzKhAi?=
 =?us-ascii?Q?A5NiP9c1XoWubrfcMyn0cebj1BSSpXz36BO5G2u9GEGoAUIj+Yh/XVtqth3O?=
 =?us-ascii?Q?SbhFHRR8qcpwbyNXmH+jUUgGOiHUhRMMsGs2KOSyNUrI29C+Xko+yv2zq5Aq?=
 =?us-ascii?Q?F8JtWu6dorXz9iYnvMVgan8bMzrT/5eVjq7oTpkQcNhpJu0ZPuX1/dih/Hnr?=
 =?us-ascii?Q?la2i0ugIMN17ZMqLSoc0CE+4M40VP2f//ABcjp4Zw5HmcR+65ReqptHTezkB?=
 =?us-ascii?Q?cnlLqeICWtNxsd361GrPg1vwc6et2ZuHE9tuM/bX3KmQFwclosu0F4g0t7lF?=
 =?us-ascii?Q?f74TMrjk0s4Bd37fQiKGdz5UkmekT8V+Xc/vzIAl7ePvbWqkGtmSMIy9+IIo?=
 =?us-ascii?Q?RzdeoX5ccGc+uAuJl+8xMbnbsHVJrIObJC8Iepb0PDOQrell0teIvOX+vZgy?=
 =?us-ascii?Q?CiwMFfqXa9xCPLYoD+qJzs7ffbcaGTk=3D?=
X-Exchange-RoutingPolicyChecked: avilxeETrbTAtIR4OG9o4kapHlGiO4AGctmMBCH9dvWxF2Ag/JmV4UWdy9u+CvGuJzZqFk+/M/dBG27daUlodDp00StAZpryiqZp6H5z4MT0gELSafNAfz1YtKVtmiIFBISPfMkTJqNh+R/XO0ARpf6y65+rhRz8sNEpgcKdz09BeSznOoiCTxQteBoEXnJU6kWnoqpyjeJxtzPYA+u2c9bto+YtDQWf7JASI19AOuPQkblFBZ3J1i1nyyPWICeTO2zUIFz34imNJfZmY5Q/F0ENBlHGGsVUZL1IkKkP808HEFpWG0j8gYi+BjHDKwtrgVVUzeqCUSInnORQSQJ5xw==
X-MS-Exchange-CrossTenant-Network-Message-Id: a75e9efa-d8b0-4664-7214-08df54c54648
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF0BAC23327.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 00:50:37.7404
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1bPYmXXatelLX4AfKYm3oy3dPTgqykC6hPkUlCP4Md1neH/VLee7Qyxc4b7LyCcbUtpxjrnOSudhsq2sW8c2UNaFevGxy2zPG6HSh7X3QXU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR11MB8841
X-OriginatorOrg: intel.com

On Wed, Dec 02, 2026 at 07:44:04AM -0800, Davidlohr Bueso wrote:
> From: Ravi Shankar <ravis.opensrc@micron.com>
> 
> Adding UAPI support for
>   CXL r4.0 8.2.10.5.5 Populate Log.
> 
> Populate Log may run in the background, in which case the command
> returns once the device has started it and the kernel does not report
> its outcome. For the Component State Dump Log this is observed through
> Get Log (8.2.10.5.2.3): it returns Retry Required until the log is
> fully populated, and then the log, with the length and the timestamp
> of the data in its header.

Can a successful Get Log tell the caller that its Populate Log
completed, or only that a log is available? What should the caller
expect if its request was aborted or an automatic dump superseded
it?

Could you also say when the ioctl exposes Populate Log? If the CEL
advertises it as background-capable without abort support, the
typed ioctl returns -ENOTTY. Can the CEL debug message still report
it as "enabled" in that case?

> 
> Signed-off-by: Ravi Shankar <ravis.opensrc@micron.com>
> Reviewed-by: Jonathan Cameron <jic23@kernel.org>
> [ dave: track it as a background command, expand changelog ]
> Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>
> ---
>  drivers/cxl/core/mbox.c      | 4 ++++
>  drivers/cxl/cxlmem.h         | 2 ++
>  drivers/cxl/pci.c            | 2 ++
>  include/uapi/linux/cxl_mem.h | 1 +
>  4 files changed, 9 insertions(+)
> 
> diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
> index 017e1b9319a3..fcb3807d2581 100644
> --- a/drivers/cxl/core/mbox.c
> +++ b/drivers/cxl/core/mbox.c
> @@ -59,6 +59,7 @@ static struct cxl_mem_command cxl_mem_commands[CXL_MEM_COMMAND_ID_MAX] = {
>  	CXL_CMD(GET_LOG_CAPS, 0x10, 0x4, 0),
>  	CXL_CMD(CLEAR_LOG, 0x10, 0, 0),
>  	CXL_CMD(GET_SUP_LOG_SUBLIST, 0x2, CXL_VARIABLE_PAYLOAD, 0),
> +	CXL_CMD(POPULATE_LOG, 0x10, 0, 0),


Should userspace be able to populate any supported log UUID? We
restrict Clear Log to the Vendor Debug Log. Can a manual Populate
Log overwrite a Component State Dump that the device captured
automatically...is that something we want to allow here?



>  	CXL_CMD(SET_PARTITION_INFO, 0x0a, 0, 0),
>  	CXL_CMD(SET_LSA, CXL_VARIABLE_PAYLOAD, 0, 0),
>  	CXL_CMD(GET_ALERT_CONFIG, 0, 0x10, 0),
> @@ -244,6 +245,9 @@ static bool cxl_set_bgcmd_enabled(struct cxl_background_state *bg, u16 opcode)
>  	case CXL_MBOX_OP_ACTIVATE_FW:
>  		set_bit(CXL_BG_ENABLED_ACTIVATE_FW, bg->enabled_cmds);
>  		break;
> +	case CXL_MBOX_OP_POPULATE_LOG:
> +		set_bit(CXL_BG_ENABLED_POPULATE_LOG, bg->enabled_cmds);
> +		break;

Related to comments on patch 3 and 5...
Can this use the capability recorded from the CEL so Populate Log doesn't
need an entry in both switches?



>  	case CXL_MBOX_OP_DO_MAINTENANCE:
>  		set_bit(CXL_BG_ENABLED_DO_MAINTENANCE, bg->enabled_cmds);
>  		break;
> diff --git a/drivers/cxl/cxlmem.h b/drivers/cxl/cxlmem.h
> index 70037e526e01..ba28d34fe6a4 100644
> --- a/drivers/cxl/cxlmem.h
> +++ b/drivers/cxl/cxlmem.h
> @@ -303,6 +303,7 @@ enum security_cmd_enabled_bits {
>  enum background_cmd_enabled_bits {
>  	CXL_BG_ENABLED_TRANSFER_FW,
>  	CXL_BG_ENABLED_ACTIVATE_FW,
> +	CXL_BG_ENABLED_POPULATE_LOG,
>  	CXL_BG_ENABLED_DO_MAINTENANCE,
>  	CXL_BG_ENABLED_SCAN_MEDIA,
>  	CXL_BG_ENABLED_SANITIZE,
> @@ -524,6 +525,7 @@ enum cxl_opcode {
>  	CXL_MBOX_OP_GET_LOG		= 0x0401,
>  	CXL_MBOX_OP_GET_LOG_CAPS	= 0x0402,
>  	CXL_MBOX_OP_CLEAR_LOG           = 0x0403,
> +	CXL_MBOX_OP_POPULATE_LOG        = 0x0404,
>  	CXL_MBOX_OP_GET_SUP_LOG_SUBLIST = 0x0405,
>  	CXL_MBOX_OP_GET_SUPPORTED_FEATURES	= 0x0500,
>  	CXL_MBOX_OP_GET_FEATURE		= 0x0501,
> diff --git a/drivers/cxl/pci.c b/drivers/cxl/pci.c
> index a036f327ec7d..2e38d3cf4310 100644
> --- a/drivers/cxl/pci.c
> +++ b/drivers/cxl/pci.c
> @@ -201,6 +201,8 @@ static inline bool cxl_is_background_cmd(struct cxl_memdev_state *mds,
>  		return test_bit(CXL_BG_ENABLED_TRANSFER_FW, mds->bg.enabled_cmds);
>  	case CXL_MBOX_OP_ACTIVATE_FW:
>  		return test_bit(CXL_BG_ENABLED_ACTIVATE_FW, mds->bg.enabled_cmds);
> +	case CXL_MBOX_OP_POPULATE_LOG:
> +		return test_bit(CXL_BG_ENABLED_POPULATE_LOG, mds->bg.enabled_cmds);
>  	case CXL_MBOX_OP_DO_MAINTENANCE:
>  		return test_bit(CXL_BG_ENABLED_DO_MAINTENANCE, mds->bg.enabled_cmds);
>  	case CXL_MBOX_OP_SCAN_MEDIA:
> diff --git a/include/uapi/linux/cxl_mem.h b/include/uapi/linux/cxl_mem.h
> index c6c0fe27495d..ca7fbd1be873 100644
> --- a/include/uapi/linux/cxl_mem.h
> +++ b/include/uapi/linux/cxl_mem.h
> @@ -50,6 +50,7 @@
>  	___C(GET_LOG_CAPS, "Get Log Capabilities"),			  \
>  	___C(CLEAR_LOG, "Clear Log"),					  \
>  	___C(GET_SUP_LOG_SUBLIST, "Get Supported Logs Sub-List"),	  \
> +	___C(POPULATE_LOG, "Populate Log"),				  \
>  	___C(MAX, "invalid / last command")
>  
>  #define ___C(a, b) CXL_MEM_COMMAND_ID_##a
> -- 
> 2.39.5
> 
