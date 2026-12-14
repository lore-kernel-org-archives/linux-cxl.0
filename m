Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797255492;
	b=UMZigJcXSS3uOz/fY1QnNuaJ/3saLr3FzontewSASYENozB5zdkwQTk8t8aBybT394MP
	 FgUDaMDhobQ3FWqWV+KcMaOXOj54K3a3fOpF3FKsDauP2cZAWxIDRa0/0MRk/nKtZS2z5
	 mj0t/rAWAkNd9hdZaLXBrdr4plNNwSXU/C0TmLC7xMZJxKWCMn84dR8noXKvjY3KsIPRV
	 mL4lQuhY2vtuTx1iFZrfyeMzueHEH43BU/m1fdj/2EstQ+5Xu1AjPtX80P8wcwIypT1x/
	 hPFfNNju1VE2LL3pdynmKw0Z+VyWCIrMi7mw3QwAiMgL14A//jv50RXbOPgEA4C937A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255492;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=oJBY25DYUKO4sRgSYQon/uO09kQB7Q73QmrsY9ylCXI=;
	b=Mg1beYnF3ru2x+0Iif94BjHAubgudcVbcqoymK8oCwb11cz8md+vSeoWQmnXInzldUuG
	 0DRx9je1hxaBfA8HTsWzWNwsmZ+WNFcrB7d7Ok8JXRbEJLWlkk+3UY3KA35rUui0PMFvS
	 L+YxZIeFeXb1NHG55/XbpgGVBq6yJAiuA5NOv1svz3mN5DJT/nC+mCnY88mp5pIYmsHR1
	 diSTswlqO7hN47NGSAb+XZtY5mvWxE4ZOT7egQ9qL4tZxhqrHTpgndtSW6oK3xTvUoGsR
	 hFum9Db4T7N42GS9kB1JmikWkh6JXTKS5dLQULtF6A0XN4KgHFGe2u+4pDK6HaUC6Dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jmo3zq7L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.40
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010040.outbound.protection.outlook.com [52.101.56.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF02606A31D;
	Mon, 14 Dec 2026 13:38:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CF02606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jmo3zq7L
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mEcFPUwKAskp1X9ybuxDA4U7tbY/EQnZ//+93S71QXX6nu5G4+ARqzeMgrSQcOd5CXxbQoSv7/I1ZO8P5GC0nWH8GvGzLRt5sTuRE1AVWD2nDu4EO9uGkK6FOHjb1EnnXaVs9iFOlFds2RO39JtfUkfI6YRMVt4NzadZ6DFClTw9cZwVwNVXthKQP2T8UZSy+QXu7NbL+fEQnrSEPji9xD8/netMI8sGQq3GolLCRpHvnAu1xnzFeov1r4dYm+CG3PT55Xq6V885dbq0zrmjNVhpeypCL6w8MxptJTRv0BrJVFVJ4Y4dFmsPPem6yWsrConjcrbCDlnvnW41jFq06A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oJBY25DYUKO4sRgSYQon/uO09kQB7Q73QmrsY9ylCXI=;
 b=rxdrwIVWzB2cocKYc5lWmZwsXLoPyqmGS4Byb/tFvQ1hwPlsZ78cE+mByY8P9DAElUzUg94S4vvBSn9nEcPGHDZ/TD3i7OToNJoEbgbM7TDEfB2sZ2Uw5AHbrnYTZCFgYZcrPvj0AelR+88UzQBeuvBhEDPHAQ2h29poURzSQfrXidVRi0bhRFyHFVD7nMinanzd7T3yf2WMjleS7oduFvTY1zqY4U72/75cnlEFWOe13/ZPjalNcUUgt2jgCwbKWp4ixHyqpAUi2Q/g4U8yCHTCFofi82TN0n66aIk56IUQhij1r4U42gbjSWHHttK3oqVFBWa2K8WdL7Z9s6jb8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oJBY25DYUKO4sRgSYQon/uO09kQB7Q73QmrsY9ylCXI=;
 b=jmo3zq7LAs/UXkr1h2SHhgoPkzAYdpMuWgg5FP1U9hEub4GeVgE5RC9mXprscFQLUzcKzscLdeheMJdZ0nCL4UuxPzy2gjSiosVePo9iGJGSEq7SAvGfmMt2sA0z9o7jJZ79MIYKgh/dENjpndOvcdAoGoVUqbqnF7/ICLoZ4LiuOowBFzJip0khCgQ4TpomTD6PzxImXFLgB9hdT+EUnpOn3xCrNCcZ1ddT8mX567nuDDQ5ueOsOzEzxr3ptg0AaZVPR7IYH2xeHDOPJ6PBrXQpjyZeqMkQIpIsIgLeTrCREhUBUZzxKPlX2KELvAXTtgiQc/9FnWppQO+6IP2v5g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by PH8PR12MB6772.namprd12.prod.outlook.com
 (2603:10b6:510:1c7::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 13:38:02 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 13:38:01 +0000
Date: Mon, 14 Dec 2026 21:37:56 +0800
From: Richard Cheng <icheng@nvidia.com>
To: Yongxin Yang <yangyongxin@kylinos.cn>
Cc: Davidlohr Bueso <dave@stgolabs.net>, 
	Jonathan Cameron <jic23@kernel.org>, Dave Jiang <dave.jiang@intel.com>, 
	Alison Schofield <alison.schofield@intel.com>, Vishal Verma <vishal.l.verma@intel.com>, 
	Ira Weiny <iweiny@kernel.org>, Dan Williams <djbw@kernel.org>, 
	"Rafael J . Wysocki" <rafael@kernel.org>, Tony Luck <tony.luck@intel.com>, Borislav Petkov <bp@alien8.de>, 
	Hanjun Guo <guohanjun@huawei.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Shuai Xue <xueshuai@linux.alibaba.com>, Len Brown <lenb@kernel.org>, Li Ming <ming.li@zohomail.com>, 
	Robert Richter <rrichter@amd.com>, Ben Cheatham <benjamin.cheatham@amd.com>, 
	linux-cxl@vger.kernel.org, linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v10] cxl/core: Create EINJ debugfs files when EINJ is
 initialized
Message-ID: <ax_t4quJyZ5-hFTM@MWDK4CY14F>
References: <20261203082800.1661949-1-yangyongxin@kylinos.cn>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203082800.1661949-1-yangyongxin@kylinos.cn>
X-ClientProxiedBy: SI2PR02CA0054.apcprd02.prod.outlook.com
 (2603:1096:4:196::13) To LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22)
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
X-MS-TrafficTypeDiagnostic: LV2PR12MB903269:EE_|PH8PR12MB6772:EE_
X-MS-Office365-Filtering-Correlation-Id: 8547f67b-9172-4a40-9559-08df59e7794d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|5023799004|11063799006|6133799003|261022075727099003|261021121427099003|261021123027099003|261026140227099003|261022105027099003|261026121527099003|261009223027099003|3023799007|18002099003|22082099003|56012099006|261028144727099003|261102130727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	kyhl4PZjMCUvVS3jmKl+ZA3bZ+BnKc9yp7MRrkeUwxb1fVfS0ygUBtxEMoTDj3KizFGeLzwpRGscWwmpoRSI3yxTSCqlkBQY3qWXnapSYWdHqp5hG9Fq3eZVTog0n1gUsoUTrQQTy1XAJ0XqCzYJrdfK4FhDH23h/qwPa7O1CrOqGSbw4uAbywV+B8lg3ffSmmTa4I1+0wqqUmyUZm4SddndAhXhbJQtn73oFRnKLjFJdkoA83Y0Rtz+OoT4PY0jSiKMip+L56OyZb4l6EIrx9quue0mSjXEChRWMDcQLEWzeVGdHlis5t+ThfqvJdyUVJSb1JQ+lj8/+KmfSi/NAm/PniUfgymiJPGaowqXzyGU6G76a+/cAUWMax+ZXhacVuwsr3wZdJhgcfSfVAczXFxbEErTEG8JNPGyw/3jaongP5GwvNKceuSIRVnAZrw/LNlFZQBJrZEn09T5Smt+juUwzWFwcucyRzQbWiOrKTS/SaoqxsQdVwYaCfgMhoLkVE3vBhycxNBp+Mq8cuZD2BJvCjYTbAKWeRTLuYMHGKrjQ8w/EfY3eTZTLzayZ5SCga6//v9z2HvrkjjFeq89Q694tZMOFx/wIxoC249qDD4szRFwVKXGa+xjlhNQ/eVvkv/90fElE7vGlpFGhJTDKcZROpTYpa6jFdTqsQEn+V0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(5023799004)(11063799006)(6133799003)(261022075727099003)(261021121427099003)(261021123027099003)(261026140227099003)(261022105027099003)(261026121527099003)(261009223027099003)(3023799007)(18002099003)(22082099003)(56012099006)(261028144727099003)(261102130727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Hlu6LpvTaUxS0lWVng2HdDkloMuIUX1kyseDBt3qhR9vx7KZGxX5ZrxxMZpP?=
 =?us-ascii?Q?CFf4ytoXwh+niZ+XS+PgiEz1QW9bC9o5AW7RNNdFPlTk5coIrdwCOtQoKrzx?=
 =?us-ascii?Q?chwYS0WXQ4lwah4p0ZBVCR3dSE+jqw0ANr+ayxtrhapc44kxukud7+hRzzW4?=
 =?us-ascii?Q?f6Wx9vD2KYpF9tSNeZnU2hSDOhyT11LXdaKGMCf+h7WX2v5BZUB55uE/WjdC?=
 =?us-ascii?Q?Sef5QbSzbe1nt1EmdF0ClkddG8/Ur3hFUzuHjryitm+FWsud0881/RSrkz9L?=
 =?us-ascii?Q?1EhovBWQZfPStV0z0+cw4ntyFVhrOz0BjPML91FCs1kEJw2Wisj/y/erk5Yb?=
 =?us-ascii?Q?gb/QuO7x+dJHQ55Rm0k7GWpxpkFDW/StXsBifW3TUEuvIT3ZUvvGc3zOcV3Q?=
 =?us-ascii?Q?zA0cPg9mLkQ41yLmP/DnJYkw3aZbYwJUqA96yZU7QbMVqRjg/i97vo+BT75M?=
 =?us-ascii?Q?VwXccpCIRcqqLH8Udio3FhwdrDU9d6y/aKq0j+m8kFIUzZ1jXqq0iOAeKNFH?=
 =?us-ascii?Q?Y+HHvqDZqBhDeCvzawT/oRvzhe03eMQeibZBLJNJtXNi3WwCzMK9F6e7PmOo?=
 =?us-ascii?Q?dZ0QMCV+iYM5HDAHsm5sb1SpfOIG2fW4S2mb2ldrp/o9kLgRWWxnJqp/Gpsi?=
 =?us-ascii?Q?2pRI16alVWV9VDzJb2aEvTA+j633ZUptnm+SYu5XCAC80GHzryk8a3w/R20h?=
 =?us-ascii?Q?Z73MEhKzPA0bvG1ZKt0gD1fFUfaAchnpn17Aio1fqE66hJc5X3aPwXUEsjDA?=
 =?us-ascii?Q?5E66b3abW8dbNUAcMzW+rq0zb/LCu/i7NAF7+KUBCbi+VCyT8O7xH9hrNs4F?=
 =?us-ascii?Q?bcO1WsqP/104mnPt17Oii/zsw1pKYyjAhBrhe7HYIhvTcYACw9IAFnB5CdYs?=
 =?us-ascii?Q?6YKbZrt1AIQ2mFxwC2vl1bohvC1pr67NqR3ruhwdedQMexYsNwIJcxloodQs?=
 =?us-ascii?Q?EAXEU98W9rv9TMwRUHzx0sRyit5/xzbQxj1r8De7zM3ZEHAyZIMK7QejgwqZ?=
 =?us-ascii?Q?Q54rfuZA6++efi/u20I2QvBy/FDXGBugcZFhJt+yL8y2HGY4zwQ0ENnrsEyb?=
 =?us-ascii?Q?E5PiOsPgrSQll4CAS1OU8FWCdAK0L+MqTX+y7USJQdmkv4ACXmaBZrdL9ttq?=
 =?us-ascii?Q?YjpbYoAOKiE31HfhKQT2GdvZSNS0EopnMxZE4l1MZV6p57+wlGpPQsEXkgBr?=
 =?us-ascii?Q?J6BhxEqLyAKfA+96bvBR84rpDnYPYc2OtoymOQsQhz1BRLg8kztkH3tCFHl7?=
 =?us-ascii?Q?iGLxVkFA93dTFWPcSpAWke2PytEnP1JJ6PpakM5gIjDAUvaPtcrjG+QAUyzt?=
 =?us-ascii?Q?JleA12eUPhS04ui/MNkZv/MBXUzxo4+PrXBbADr6NorzPn64AMPjgak+sWtN?=
 =?us-ascii?Q?DnsOiLr6emupb4esLjCavOfKfYdQ7mXM2EusBCQp41dZRN/EREI+Cp5d7+8h?=
 =?us-ascii?Q?BVpNcgt6PEEkWTcOaw+JIGnjqbuOGTJZXCsNHBtFeqzNlhGl69zNTwh20iX5?=
 =?us-ascii?Q?P1XtkrfBCI5/YuW4Iv60gjO1ATbiMBFY1CpoOjgrgWQxGtDszk0yr31wepZz?=
 =?us-ascii?Q?tEzoLBvC7Zj+jVtxMLNXrv5RFO2AlYupUWAkV+wAjva+dNe9KzKnyEhaW23x?=
 =?us-ascii?Q?pUqyaU5E/C+2DfXiS1b8aGndMrky1wjQmw030TEruqVWNw2XcjMaA6nmFJLv?=
 =?us-ascii?Q?RVHlKQqMHc4Ngkd6XP0o7D4KhxBjidWhyNzH6jUt4Ataf4fSyrUgdBibjYn4?=
 =?us-ascii?Q?Mn/QYOhG0w=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8547f67b-9172-4a40-9559-08df59e7794d
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 13:38:01.8885
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: H4AJrzwG3XL+avC0jWjQOcoOMfHq4bmKHYMYiWMoBClk35zHcFIvuLVIkG8EZO3LEgh+DNXrq9k/h1uFhMm3jg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6772

On Thu, Dec 03, 2026 at 04:28:00PM +0800, Yongxin Yang wrote:
> einj_types under /sys/kernel/debug/cxl/ and the per-port einj_inject files
> are how ndctl learns that CXL protocol error injection is available, so
> they must exist where it works and stay absent where it does not.
> 
> With cxl_core built in, cxl_core_init() runs at subsys_initcall and
> einj_init() at device_initcall, so the is_initialized() check there
> always reads false and einj_types is never created.  Register
> cxl_einj_debugfs_setup() with einj_cxl_register_ready_cb(); EINJ invokes
> it from einj_cxl_notify_ready() once it is up, which creates einj_types
> and the dport directories skipped before that point.  The three helpers
> check einj_cxl_is_initialized() and return -ENODEV until then.
> 
> The dport walk runs from an initcall and can overlap with a cxl_acpi probe
> that is still in flight.  Root-port dports are released by devres on the
> upstream port device rather than on the cxl_port device, so take the dport
> host lock as well as the port lock; otherwise the walk can dereference a
> dport that probe teardown is freeing.
> 
> Test on a host with an EINJ table.  With CONFIG_CXL_BUS=y and
> CONFIG_ACPI_APEI_EINJ=y (CONFIG_ACPI_APEI_EINJ_CXL defaults to y),
> einj_types and the dport directories are missing before the change and
> appear after it, and writing a type from einj_types to a port's
> einj_inject reaches the dport path.  With both set to m, cxl_core depends
> on einj, so einj comes up first and the files appear when cxl_core loads.
> On a host without an EINJ table neither file appears.
>

Hi Yongxin,

Can we have some brief introduction of how you draw the ownership
boundary especially the synchronization part between init system
and EINJ part ?

I see the issue clearly from your commit message, but lack of
description of how you design the solution.

 
> Link: https://lore.kernel.org/all/20261104061256.1449275-1-yangyongxin@kylinos.cn/
> Fixes: 8039804cfa73 ("cxl/core: Add CXL EINJ debugfs files")
> Signed-off-by: Yongxin Yang <yangyongxin@kylinos.cn>
> ---
> 
> Changes in v10:
> - Take the dport host lock while walking port->dports, so the walk cannot
>   race with root-port dport teardown (reported by Sashiko AI review).
> - Document that einj_cxl_register_ready_cb() takes a single registrant and
>   relies on initcall ordering.
> 
> Changes in v9:
> - Add the v7 -> v8 changelog that was missing from the v8 posting.
>   No code changes.
> 
> Changes in v8:
> - Go back to einj_cxl_is_initialized() as the creation condition and drop
>   the IS_ENABLED(CONFIG_ACPI_APEI_EINJ_CXL) test from v7. The files must
>   exist where injection works and stay absent where it does not.
> - Move the creation out of cxl_core_init() (subsys_initcall, always runs
>   before einj_init()) into a new einj_cxl_register_ready_cb() callback run
>   from einj_cxl_notify_ready(). This makes einj_types appear in the
>   built-in case.
> - From the same callback, walk cxl_bus_type to create the dport
>   directories skipped before EINJ came up, skipping any that already
>   exist (debugfs_lookup()).
> - Move the einj_cxl_is_initialized() check into all three helpers and drop
>   the duplicate check in cxl_einj_inject().
> - Add einj_cxl_register_ready_cb() in include/cxl/einj.h and
>   einj_cxl_notify_ready() in apei-internal.h with a !CONFIG stub;
>   cxl_core_exit() cancels the registration.
> - Move the static cxl_debugfs definition above its first user.
> ---
>  drivers/acpi/apei/apei-internal.h |  7 +++
>  drivers/acpi/apei/einj-core.c     |  4 +-
>  drivers/acpi/apei/einj-cxl.c      | 42 ++++++++++++++++++
>  drivers/cxl/core/port.c           | 71 ++++++++++++++++++++++++++++---
>  include/cxl/einj.h                |  3 ++
>  5 files changed, 120 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/acpi/apei/apei-internal.h b/drivers/acpi/apei/apei-internal.h
> index 77c10a7a7a9f..5fb28cb4c7aa 100644
> --- a/drivers/acpi/apei/apei-internal.h
> +++ b/drivers/acpi/apei/apei-internal.h
> @@ -137,6 +137,13 @@ int einj_error_inject(u32 type, u32 flags, u64 param1, u64 param2, u64 param3,
>  int einj_cxl_rch_error_inject(u32 type, u32 flags, u64 param1, u64 param2,
>  			      u64 param3, u64 param4);
>  bool einj_is_cxl_error_type(u64 type);
> +
> +/* Notified from einj_init() once the CXL side may set up its debugfs */
> +#if IS_ENABLED(CONFIG_ACPI_APEI_EINJ_CXL)
> +void einj_cxl_notify_ready(void);
> +#else
> +static inline void einj_cxl_notify_ready(void) { }
> +#endif
>  int einj_validate_error_type(u64 type);
>  
>  #ifndef ACPI_EINJ_CXL_CACHE_CORRECTABLE
> diff --git a/drivers/acpi/apei/einj-core.c b/drivers/acpi/apei/einj-core.c
> index 1f3fa2278584..a3e7185f1e5a 100644
> --- a/drivers/acpi/apei/einj-core.c
> +++ b/drivers/acpi/apei/einj-core.c
> @@ -1187,8 +1187,10 @@ static int __init einj_init(void)
>  
>  	einj_dev = faux_device_create("acpi-einj", NULL, &einj_device_ops);
>  
> -	if (einj_dev)
> +	if (einj_dev) {
>  		einj_initialized = true;
> +		einj_cxl_notify_ready();
> +	}
>  
>  	return 0;
>  }
> diff --git a/drivers/acpi/apei/einj-cxl.c b/drivers/acpi/apei/einj-cxl.c
> index e70a416ec925..154004ef2740 100644
> --- a/drivers/acpi/apei/einj-cxl.c
> +++ b/drivers/acpi/apei/einj-cxl.c
> @@ -30,6 +30,9 @@ int einj_cxl_available_error_type_show(struct seq_file *m, void *v)
>  	int cxl_err, rc;
>  	u32 available_error_type = 0;
>  
> +	if (!einj_cxl_is_initialized())
> +		return -ENODEV;
> +
>  	rc = einj_get_available_error_type(&available_error_type, ACPI_EINJ_GET_ERROR_TYPE);
>  	if (rc)
>  		return rc;
> @@ -72,6 +75,9 @@ int einj_cxl_inject_rch_error(u64 rcrb, u64 type)
>  {
>  	int rc;
>  
> +	if (!einj_cxl_is_initialized())
> +		return -ENODEV;
> +
>  	/* Only CXL error types can be specified */
>  	if (!einj_is_cxl_error_type(type))
>  		return -EINVAL;
> @@ -90,6 +96,9 @@ int einj_cxl_inject_error(struct pci_dev *dport, u64 type)
>  	u64 param4 = 0;
>  	int rc;
>  
> +	if (!einj_cxl_is_initialized())
> +		return -ENODEV;
> +
>  	/* Only CXL error types can be specified */
>  	if (!einj_is_cxl_error_type(type))
>  		return -EINVAL;
> @@ -111,3 +120,36 @@ bool einj_cxl_is_initialized(void)
>  	return einj_initialized;
>  }
>  EXPORT_SYMBOL_NS_GPL(einj_cxl_is_initialized, "CXL");
> +
> +static void (*einj_cxl_ready_cb)(void);
> +
> +/**
> + * einj_cxl_register_ready_cb - run a callback once EINJ is initialized
> + * @cb: callback to invoke, or NULL to cancel a pending registration
> + *
> + * cxl_core cannot tell at init time whether EINJ will come up.  If EINJ is
> + * already initialized, @cb runs immediately.
> + *
> + * Only one callback is supported: a later registration replaces the earlier
> + * one, and callers serialize with einj_cxl_notify_ready() through initcall
> + * ordering or the module dependency between cxl_core and einj.
> + */

I think the serialization guarantee should be provided by EINJ
side itself. cxl_core doesn't need to know any detail, only things
it needs to do is to register the callback, simple as it is.

For all the initialization ordering sequence between those 2, if EINJ
initialization finish first, cxl core will just know the info, if cxl
core finish first, EINJ needs to inform cxl core by itself.

I don't see where this guarantee holds here ?


> +void einj_cxl_register_ready_cb(void (*cb)(void))
> +{
> +	if (cb && einj_cxl_is_initialized()) {
> +		cb();
> +		return;
> +	}
> +
> +	einj_cxl_ready_cb = cb;
> +}
> +EXPORT_SYMBOL_NS_GPL(einj_cxl_register_ready_cb, "CXL");
> +

If userspace helpers are enabled at rootfs_initcall, before
einj_init runs at device init time, and cxl_core is loaded by an
even earlier userspace helper, the following interleaving might
pop up.

"""
CPU0 (cxl_core_init)                 CPU1 (einj_init)

einj_cxl_is_initialized() -> flase
                                     einj_initialized = true;
                                     einj_cxl_notify_read()
                                       cb = einj_cxl_ready_cb;
                                       /* cb == NULL */
                                       return;
einj_cxl_ready_cb = cb;
"""

At this point EINJ is initailized, but the callback remains pending.

I think it would be better to synchronize the readiness check and
callback registration against the readiness transition and nofitication
within EINJ ?

Best regards,
Richard Cheng.


> +void einj_cxl_notify_ready(void)
> +{
> +	void (*cb)(void) = einj_cxl_ready_cb;
> +
> +	einj_cxl_ready_cb = NULL;
> +	if (cb)
> +		cb();
> +}
> diff --git a/drivers/cxl/core/port.c b/drivers/cxl/core/port.c
> index 625e4aa427db..bfb65181b2c9 100644
> --- a/drivers/cxl/core/port.c
> +++ b/drivers/cxl/core/port.c
> @@ -802,6 +802,8 @@ static int cxl_dport_setup_regs(struct device *host, struct cxl_dport *dport,
>  
>  DEFINE_SHOW_ATTRIBUTE(einj_cxl_available_error_type);
>  
> +static struct dentry *cxl_debugfs;
> +
>  static int cxl_einj_inject(void *data, u64 type)
>  {
>  	struct cxl_dport *dport = data;
> @@ -822,6 +824,17 @@ static void cxl_debugfs_create_dport_dir(struct cxl_dport *dport)
>  	if (!einj_cxl_is_initialized())
>  		return;
>  
> +	/*
> +	 * Skip dports that already got a directory when they came up.  The
> +	 * lookup returns an ERR_PTR when CONFIG_DEBUG_FS is off, so it must
> +	 * not be handed to dput() unchecked.
> +	 */
> +	dir = debugfs_lookup(dev_name(dport->dport_dev), cxl_debugfs);
> +	if (!IS_ERR_OR_NULL(dir)) {
> +		dput(dir);
> +		return;
> +	}
> +
>  	/*
>  	 * Protocol error injection is only available for CXL 2.0+ root ports
>  	 * and CXL 1.1 downstream ports
> @@ -836,6 +849,55 @@ static void cxl_debugfs_create_dport_dir(struct cxl_dport *dport)
>  			    &cxl_einj_inject_fops);
>  }
>  
> +static struct dentry *einj_types_dentry;
> +
> +/*
> + * einj_types cannot be created from cxl_core_init(): EINJ is not up yet at
> + * that point, so create it once EINJ reports it is initialized.
> + */
> +static void cxl_einj_debugfs_add_types(void)
> +{
> +	if (einj_types_dentry)
> +		return;
> +
> +	if (!einj_cxl_is_initialized())
> +		return;
> +
> +	einj_types_dentry = debugfs_create_file("einj_types", 0400, cxl_debugfs,
> +						NULL,
> +						&einj_cxl_available_error_type_fops);
> +}
> +
> +static int cxl_einj_debugfs_create_dport_dirs(struct device *dev, void *data)
> +{
> +	struct cxl_dport *dport;
> +	struct cxl_port *port;
> +	unsigned long index;
> +
> +	if (!is_cxl_port(dev))
> +		return 0;
> +
> +	port = to_cxl_port(dev);
> +
> +	guard(device)(port_to_host(port));
> +	guard(device)(dev);
> +	xa_for_each(&port->dports, index, dport)
> +		cxl_debugfs_create_dport_dir(dport);
> +
> +	return 0;
> +}
> +
> +/*
> + * Called from einj_cxl_notify_ready(), or directly from
> + * einj_cxl_register_ready_cb() when EINJ is already up.
> + */
> +static void cxl_einj_debugfs_setup(void)
> +{
> +	cxl_einj_debugfs_add_types();
> +	bus_for_each_dev(&cxl_bus_type, NULL, NULL,
> +			 cxl_einj_debugfs_create_dport_dirs);
> +}
> +
>  static int cxl_port_add(struct cxl_port *port,
>  			resource_size_t component_reg_phys,
>  			struct cxl_dport *parent_dport)
> @@ -2501,8 +2563,6 @@ const struct bus_type cxl_bus_type = {
>  };
>  EXPORT_SYMBOL_NS_GPL(cxl_bus_type, "CXL");
>  
> -static struct dentry *cxl_debugfs;
> -
>  struct dentry *cxl_debugfs_create_dir(const char *dir)
>  {
>  	return debugfs_create_dir(dir, cxl_debugfs);
> @@ -2515,10 +2575,6 @@ static __init int cxl_core_init(void)
>  
>  	cxl_debugfs = debugfs_create_dir("cxl", NULL);
>  
> -	if (einj_cxl_is_initialized())
> -		debugfs_create_file("einj_types", 0400, cxl_debugfs, NULL,
> -				    &einj_cxl_available_error_type_fops);
> -
>  	cxl_mbox_init();
>  
>  	rc = cxl_memdev_init();
> @@ -2541,6 +2597,8 @@ static __init int cxl_core_init(void)
>  
>  	cxl_ras_init();
>  
> +	einj_cxl_register_ready_cb(cxl_einj_debugfs_setup);
> +
>  	return 0;
>  
>  err_region:
> @@ -2554,6 +2612,7 @@ static __init int cxl_core_init(void)
>  
>  static void cxl_core_exit(void)
>  {
> +	einj_cxl_register_ready_cb(NULL);
>  	cxl_ras_exit();
>  	cxl_region_exit();
>  	bus_unregister(&cxl_bus_type);
> diff --git a/include/cxl/einj.h b/include/cxl/einj.h
> index 624ff6ff41f9..af2af62c8eaa 100644
> --- a/include/cxl/einj.h
> +++ b/include/cxl/einj.h
> @@ -21,6 +21,7 @@ int einj_cxl_available_error_type_show(struct seq_file *m, void *v);
>  int einj_cxl_inject_error(struct pci_dev *dport_dev, u64 type);
>  int einj_cxl_inject_rch_error(u64 rcrb, u64 type);
>  bool einj_cxl_is_initialized(void);
> +void einj_cxl_register_ready_cb(void (*cb)(void));
>  #else /* !IS_ENABLED(CONFIG_ACPI_APEI_EINJ_CXL) */
>  static inline int einj_cxl_available_error_type_show(struct seq_file *m,
>  						     void *v)
> @@ -39,6 +40,8 @@ static inline int einj_cxl_inject_rch_error(u64 rcrb, u64 type)
>  }
>  
>  static inline bool einj_cxl_is_initialized(void) { return false; }
> +
> +static inline void einj_cxl_register_ready_cb(void (*cb)(void)) { }
>  #endif /* CONFIG_ACPI_APEI_EINJ_CXL */
>  
>  #endif /* EINJ_CXL_H */
> 
> base-commit: bc35965f6940a9bf834d54187b6088b8eb09206d
> -- 
> 2.25.1
> 
> 
