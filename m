Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796204594;
	b=V30nrk78kjZkciWkJamjXE/DrnRa72eJTAD60A6bR2eEFpvU/xYzZD0bqXdTqpCL1ebg
	 0b+Gwi0zAnm3y0SXWM4Bw3cXnfNlGaww0H6nJ5YdBbto5KmmzBcemeTqOHUomIlykQRx7
	 Go/VWEqGdYNi6ae6duHiN0goxMkjcfOdwARsGJ3nBejEQv7MiX+ccqL4UmSECPw44G88d
	 tWSoDvurNHF/CI9Df87OnJbsoEz/zIM3D5bjA6+Kh5k0Vwso+qDGr5HuQ+K4MXbG/NkJN
	 JlQXTRCx5Vw1U2piLErxQSj9TTWccu925lG3/kkk44DTGmzgINKRj4wHc5SnnnWQngQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204594;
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
	bh=FCA0QvllTK/ZllXuhwOzdbk1jbGL9JFt8ELEXNOwGBs=;
	b=R4X6GApFYsIuGfjjcwJnc/IXQcnjqMzlEZhtKXsg+L3Rt8FCUbfHzfcVmqz+XKNSHy/T
	 9vcGBdKn+jJ4Mol2HbzQhODpAcCLMs3h6cjoPxE2fRZyWDsdeGJZNRyt0NBlSIBYE485L
	 bPnQkVYO3u+MANt+975o2xXDCKHRX/CZe2qQwb23yT5QPX03Uh2zc5zN4l8iuGNJoAVT8
	 rgr6b/bMeBIiJbEoQoKPR2Olv5+yOHPyKghFcQR/Cx1atAqo6iy2gDjgSNP7etreaMrUS
	 8EkOB4BVjkgSxA4gzK7+7jeB/oceV0gk5bY4vLglUzyE/PCJOfXVZ0ETpq/5gB8nNrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=L6rBwQRB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.47
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010047.outbound.protection.outlook.com [52.101.46.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60107606A31A;
	Wed,  2 Dec 2026 09:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60107606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=L6rBwQRB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HjCxfR1LLHcaSK6lT+Pvl5srMlAssojTR9Ku/i+FQvx3k5dHPPWyVG3ZDzb0OUaMcnMAMYlvYgN4ZIB7BTKOaN9YofuRPyBamwmoQJd1/k+XzXmAxAzqANaecuWK55Jp7/+3cB8yYbbW6oVWsTWzjVAO6q0ixo7lb/M8iW6hz06Ym0Y0jivYjV8py8tHQFzTtK08i0rgY8LkVbdJ7s6uiMJJB+14bhmOFLaMXMTGcq/d8mIedB5clKhBtqrSeuAeys8x/NH1BwkY6Ye6IrMcHJCKyUfZQoYLu9P61Ni1tHmnorMB0225IgErmvSVW44ak0nIrw3yJRIuh+/qU4L+Yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FCA0QvllTK/ZllXuhwOzdbk1jbGL9JFt8ELEXNOwGBs=;
 b=gWLdEswfwRb2eW1T0POINT7qqhPk2X3IFNsmaO8YGhUwxmKvtU/s0hd41K0lzKc0eSiIV53abAazt6MrOHw1LYVkTsnUU9Zc3hNUbrrKp/C/+5TNGYe/OkTD2UwH599Yby//+wj5yEVDCv/KlbO1nJJMm5otz6MT6R6vQoihcQPsoF4/XjVJzjvln51z47qM12hP11UbJ+5QI8BBBVqVSQBZZNd5UPSSEJfsLiTVsOLzE8VBaw7CzABNzk/QAio8RBWYwUrpsN/eWDi+3G3nCavNb1UpWN17j1p6GNP7E+obk2LycDPHdxAfP8XtedQsNyNQcS6GC979xdYO0x4cUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FCA0QvllTK/ZllXuhwOzdbk1jbGL9JFt8ELEXNOwGBs=;
 b=L6rBwQRBzVe/LFie3B8RiGJjzuTeN3211l8JbwTTitCAXOPUsGgMB3ZBp2fuR9HgdtHAav+gN52JGQmFtvu1IjcbtaXcWN5eBPLZkK2POSUxpKswScmxOkT4n0aCAVIdCdpED03lvabPXDS5V+vzomQOP8sE3y9FN5lcRnLK1/gbasZd67hyNDGiDW0WqVn7QxOO/sv11DFJ3gf66u3XvVGSC+ONT/+HUEvDlgkvGSspUtp2rlAzWo+iSlwudX449Md2ZsZ5XOlS9PH5dCSELMjsqHzRxwnJQNyOmlYkrfg9VhurkvGWsBMrMrGS2rkPuH4B1p8CjlbkFAVx7hRncw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH3PR12MB9730.namprd12.prod.outlook.com (2603:10b6:610:253::9)
 by SA1PR12MB8857.namprd12.prod.outlook.com (2603:10b6:806:38d::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 09:43:07 +0000
Received: from CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128]) by CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 09:43:07 +0000
Date: Wed, 2 Dec 2026 20:43:01 +1100
From: Balbir Singh <balbirs@nvidia.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
	Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
	Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, 
	Yang Shi <shy828301@gmail.com>, Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
	David Stevens <stevensd@chromium.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
	Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
	James Bottomley <James.Bottomley@hansenpartnership.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
	Alex Sierra <alex.sierra@amd.com>, Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>, 
	stable@vger.kernel.org
Subject: Re: [PATCH 31/32] mm/migrate_device: don't collect KSM folios
Message-ID: <aw_n04DxpSzDaiH3@parvat>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-31-f66094116801@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261129-fixes_core_3-v1-31-f66094116801@kernel.org>
X-ClientProxiedBy: MEWP282CA0184.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:220:1d6::18) To CH3PR12MB9730.namprd12.prod.outlook.com
 (2603:10b6:610:253::9)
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
X-MS-TrafficTypeDiagnostic: CH3PR12MB9730:EE_|SA1PR12MB8857:EE_
X-MS-Office365-Filtering-Correlation-Id: 291ce81c-e6dc-4bb1-ecf4-08df5058ab2f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|4143699003|11063799006|6133799003|261009223027099003|22082099003|18002099003|10067099003|261026140227099003|56012099006|261102123227099003|261028144727099003|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	HnlEUF48McK9y/wMBv4s3/J7bNQFLyK20jsbkBZtvYIyXUbYvthqb1XtrEdNYGZJGFatbVD23MchR2f/asQ0AutveDPc9+5a7VA3I000a9igBMpY3Gppyc/yuxYRXVeB+ZBLAreecj7uwuEeZkxDF57itT4oCOTBPWypqKQveXWiqO/kaUzAxoMlMYDKFsuwhJjAHGwsBOfkJGXz0UBRKIB3agVBqFkeutzTEY9IeD3BegnHi30l6cKxLOIWUZhfvEl2VPscQIidpJ0Cwg7vKMmSnNcXnwFuh0PKrTSTcKz0BbCMRxZHNzA44eVLnxqFG2u6mKpxsowwuAhRSPQheYmZa5P8hF2XGTQUVOKfk3vr5ju/IjSXRu/4I3PPykiwVMeXoqDlIXimG6KsLHTrufpoDnP5vWT4v9pl6uqLzUHe9KFT2tp9TWls+YPGmPRMYLclpDdbcGb8lkGjUO0Oln/5nHVB48WDPpH4+rDQmm+XNtp7aNmWZMJE2I4cKACL9esiooTlWlB/Gn7eez2I57YHF3mC1rAeJ/BxhUb4JUzhqwgfk9ZDJc0aH9rEpFfyEkdcbyAVLIlTK8+GEvrK+Ub6paL96fEgRjG6WETM1czkq9J5I1DHPHx/yXDydcDFyAVML8+WzmNIpH7Y328dX4Oy/e59qNEj6IBPD6YqAwY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR12MB9730.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(261026140227099003)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RDExTUM4eFJRUjU0VmE0Rmluck9ITS80VVVGK2J5dWZ3VEFMd0FHUEVEMmpj?=
 =?utf-8?B?ZlNaK092NmRPN2R1RjNDeGNBU3dBUGIvdnphd29Ob1NNNzhSS3piMk1idDJJ?=
 =?utf-8?B?a3VCM3BtVjNMejlzcWRyREQ5aThuMDl5R1FPZkZtWW1FeHg1aC9YTkdFeG9S?=
 =?utf-8?B?V2lxeUVpSUlPdVc0eE5xL0MzenBjdGRZUkVOT1NGemIyMDdoY2hxUFArWUtu?=
 =?utf-8?B?MWt2QU5ITzhhamM4WFR0V2lvZEQ5Zk1LUFNhTVAvbnVhcHduVHVoTDB0citL?=
 =?utf-8?B?ekNCRG1hWXVsUGdtdGxHeUE1TlkraHQ3Y0tHTS8rRDFFMW53ZTFnZ1F1VG0r?=
 =?utf-8?B?MzhHSFhUNkcwdEVJYzNZS1RRVmQzRzFtRVBXRVF6b0FUMVRUN0prbEpvbWll?=
 =?utf-8?B?OVExd3Nwb21abURiSjB2bzZ4VmpPSTRTRjJvNFBGWXVnQ0gzTUw4MSsyNzB5?=
 =?utf-8?B?NXM3VnY4V0REeVZwSzNnb3pXbkFsZzcvMkUvMFJpdzg5SVdYdzcyamcrVDdv?=
 =?utf-8?B?bTRQTytyeXhwQjl6K2tLemdEekYwVTNncnpiNG82YkRGanFBNS9XSGhXMy9U?=
 =?utf-8?B?NllzQytuZlNHNFhiY2RJcmpIY1N2aTB3R1d1OUtLSThCVXZ2WnlVaTduUDVI?=
 =?utf-8?B?Y1NrYUx0NTlmMjVDdUdHcWtBb2VmcUYwd3A4TDVDRDkvZlNWMG5CNjlZSCtw?=
 =?utf-8?B?ell2S2VYK2dtcnJ6Zy9SMmZqdE15bzFJYk9xWGREbGYzUVlQKytTZzNjYXJP?=
 =?utf-8?B?NmEvbjlNTXNYNjBRd3VtbENOMEl6cEhPQzFlcXpvZlFidTdmd1B1L09vMzFG?=
 =?utf-8?B?YTRBM2FndkN6N0RBbUoxdktaUFJLYVZJeXYwU2FVRUZWRnVRdmpISHllc3hB?=
 =?utf-8?B?TWE1Q01pRTBpQ1Y1RS9jMVcwcDBpempRTUxmZUFUbTlOcVpQbjZyanB4V1U1?=
 =?utf-8?B?VjcwT09pWTl0RTNyQTlRWVFhUWZNNFVJVHJPc0tCL211bTBKd2Zpd3VXUnda?=
 =?utf-8?B?RXFxZSttSDBjeERoTGlFNWRRdlJSam1LUmcxZWhxb1Jmd1BCYVRTL1NISndJ?=
 =?utf-8?B?NmdvRjZ3aTRKa1F5RXBpQm1DczNsTGw4RmQrLzkxMVo2eDhZSytLRjdCMG01?=
 =?utf-8?B?aUdqMmZ6UzAzSUN6b0djZ0VEMWNHWHNtSTBVRFlOeVFUYTBQcVFvSTY2Q29v?=
 =?utf-8?B?aHVGREJHamJSMmFLZFhqUE85dGN3MnV0d3dvb0s3aGR2anYvRFN4d3hPNkZ2?=
 =?utf-8?B?dURpWWZQbVNjbzVtWXFlYmc4aHRnUFVpeDViZDNiNFJUN3hMVTk4eWVFdlNq?=
 =?utf-8?B?KzlubkZjRG8wbmR6dmFFdXU5ZUN0Z0pDNlJzY2RpV3MwZ0JGb3NXU29wUWJI?=
 =?utf-8?B?UFNhakpxQmZzUGoya2pGcmpFVlAwVDF6Ukt2VjNwOUdlK1R2WUNINUVXSDlr?=
 =?utf-8?B?bEphazFaUWJ4eHpjWUlvM2xJM1VlbkZsdm9TMG5rV0pWNG9TN2UvRHVJZThu?=
 =?utf-8?B?YUJScFUvQ3ROaEpNRStIVnFBVXJNK2RkRVRpVng1V2MrWnNSd0V4T1lndjNo?=
 =?utf-8?B?WVdWSEo0T20xQ3MwMlpBcEJLOUhObzJ6Y3lpei9BTmxJakpkbnlnbUJtRFFJ?=
 =?utf-8?B?OFkvaHJWWGxTZ1JxeVJJVlAyVlVKdG9tZ1pEMDJSWVZoSVlLSDdKMlZ1Sktm?=
 =?utf-8?B?anJka1pGdW1qMUt5akNka2dBMnhaeDU1MCtHM3BSdEdXV2tSM1RPeUh2RzRF?=
 =?utf-8?B?NktjZWxVRnBMODJpOHgrN1djT1ZocEQ3S1BBLzFLMW9KUFRFUGo5bUVPcW9Q?=
 =?utf-8?B?bkxnTnlZZE44d1lxQi9KbzdyQ3FvNDZhQjUySVNmUDhNa2p2TjQwVHY0cEJj?=
 =?utf-8?B?WTZIeFpNaW56eUJ1Q2E4eGZJaUR5WHZXZ3NUejl6Uk9BcktZU1RaYUNBa2tW?=
 =?utf-8?B?M29Sc3lYWnhHcHZJMHFTZEtxMllyZUFqekxTOWhHME5tODJsRUp6TDZrZytZ?=
 =?utf-8?B?cVBTU3FKM2VqZ2dSYUFGNkxvNThvQ1hzQzh4UVVVR0JxeW1pTWZvM1h2UEFs?=
 =?utf-8?B?dmkyMnhhV1liR0FBdU1VaXV6aFg4d2g1NHEybXFvMjBQdHoxTU1vcFlrOFM5?=
 =?utf-8?B?TGtCamEyMGZtNDBCSzZ1TDU2MTNwUy8wOWFSUTZtSnFTK3RBRnhXWjNkOVBH?=
 =?utf-8?B?SHJDeUlSTTVMNTErUTh2QTJaL0lVbFY0T1RabW8vQS91c2EzeUt6VEFtQjNa?=
 =?utf-8?B?QzhMdm1sT0JHWXZZd3E0OFp0V2o2R3Bha2RkakN3dDNZcEkzRFhwUTY3RnBM?=
 =?utf-8?B?aHhGZ3M4WFNhODMzL2dMNG5IZ0N2b2tLUXNTR3RRMkxnUk1DNHRZQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 291ce81c-e6dc-4bb1-ecf4-08df5058ab2f
X-MS-Exchange-CrossTenant-AuthSource: CH3PR12MB9730.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:43:07.2255
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9o+r90ENK3YifMdGpLApHlM7SO2llCO1SsJAzFDmLTx2Iinq3qzWd6OMQTBD0NrOrQDiXSQlLZy21xUWSa7Y/A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8857

On Sun, Nov 29, 2026 at 11:07:02AM +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> KSM can add page table mappings to a KSM folio without holding the folio
> lock, and only makes them visible to rmap walks afterwards, when adding
> the rmap_item to the stable node in stable_tree_append().
> 
> migrate_vma_collect_pmd() finds such a fresh mapping through its page
> table walk, locks the folio and replaces the PTE by a migration entry.
> 
> But when restoring the migration entries, remove_migration_ptes() relies
> on an rmap walk, and rmap_walk_ksm() might not yet find that PTE:
> 
>     ksmd                            migrate_vma_setup()
>     ====                            ===================
>     try_to_merge_with_ksm_page()
>       replace_page()
>         PTE maps kfolio
>                                     migrate_vma_collect_pmd()
>                                       folio_trylock(kfolio)
>                                       PTE = migration entry
>                                     migrate_device_unmap()
>                                       remove_migration_ptes()
>                                         rmap_walk_ksm() misses it
>                                       folio_unlock(kfolio)
>     folio_lock(kfolio)
>     stable_tree_append()
> 
> Consequently, we can leave a stale migration entry behind. If migration
> succeeded, the migration entry will refer to the freed source folio, and
> waiting on that migration entry will trigger a use-after-free.
> 
> Let's fix it by not collecting KSM folios in migrate_vma_collect_pmd().
> 
> This has medium urgency, as it can result in a use-after-free, but might
> be hard to trigger in practice.
> 
> Fixes: 8c3328f1f36a ("mm/migrate: migrate_vma() unmap page from vma while collecting pages")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: clarify comment; simplify and clarify description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/migrate_device.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> index c6473f2e5388b..f98ea2291d532 100644
> --- a/mm/migrate_device.c
> +++ b/mm/migrate_device.c
> @@ -418,6 +418,18 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
>  			bool anon_exclusive;
>  			pte_t swp_pte;
>  
> +			/*
> +			 * rmap_walk_ksm() may not find this PTE to restore
> +			 * the migration entry later.
> +			 */
> +			if (folio_test_ksm(folio)) {
> +				if (fault_folio != folio)
> +					folio_unlock(folio);
> +				folio_put(folio);
> +				mpfn = 0;
> +				goto next;
> +			}
> +
>  			if (pte_present(pte))
>  				flush_cache_page(vma, addr, pte_pfn(pte));
>  			anon_exclusive = folio_test_anon(folio) &&
> 
>

Acked-by: Balbir Singh <balbirs@nvidia.com>

Balbir
