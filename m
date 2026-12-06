Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796599135;
	b=jxsoMFKCx8YwRWDUzxNYETuN4/qWlKzVsVVxbY3QBTnN6SndLD2jWNY6f4DIVbKifHug
	 sKkSzSnS3XGn8QHdTc8+nK9A2v9VE1Afv7CIkRiaGgXCWRcSe7gZHRXRyzBLw8wmJeGtQ
	 lJaN7FHhqLpXg66zhiCYpyZpikvZo6shaEHXKogHZVhsdPjdyJ7Y0OS0f60eUWiU20iug
	 GJDPJS2gAh2M9c4t4x4nzsRl55iY1+TrkopYb1opj3q2BrTM459/eR0mQ5MxU96k19dh/
	 X8zIMyJLyDLM2+kcCI0RPMlgEgrROf8nDULO8Xk7t3emn6l97rOtA8/1FygL3OXk+QQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599135;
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
	bh=S5z9NthIzirwks4Mz6KZKKMxlPpLIqJPar7VJGRrs+M=;
	b=26cmq0IF/PmTnWPBNM5OnEbf1K/iz+d5PM7lINpgl4UV0cwm2GF40pBEdqVzcFdPxlgV
	 L3lbmaCX6GcE2juNkwo8ytuvBykgK1VlyxNRcoEbezokomrH4gRhiXCPYoTRO3dIBVAIz
	 58foTp7dWIBCOkVqJVVSRJQPKwV4P0UJwk8MD5uG8o/F9iQJJZaBh2js9UY51QTwD2vkV
	 5HtMQypE4XDu061lGrl3a/xCBXBQvdA2wHcWLhtOnEGZ0thmFtiB9fYU7CAdzfXsAZHSC
	 K8/jIOvAkIN7NhS8cF49sSpJYhRBDRnYQYZvLidif57DrgsynHgsgkOSepp1R5DT8SA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cPDDO9md;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.10
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010010.outbound.protection.outlook.com [40.93.198.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A245606A321;
	Sun,  6 Dec 2026 23:18:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A245606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cPDDO9md
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n3Uz81PcUfn5SWAV251H1tjrsX9Hv/jWvbmZtzxllqmPQsKxHH6GeozHr3oXT1SjvgoZI9zwRT3dIFm0RCaGRupL9AA4nHy8xqpQS+2VWxWp/yLzSgRBC4k0X7VQ0MXMpt5tx72V67Hma39a1A6260SdMkLzxvx0BrZebzp//9sTmbxlqHcrxHKd9WKyvgZe3i1dEraPnOEOMKyPW4R2VODhfuaOc7uVpcYt7W8MS29hkDk5UnOwqjU8jg0FdCOxtiezQiAkak/j2NL680eMdM9T8lnni1ena3KUwAy+N8gi/fAS/t3RlLAWgj3yktEJJg8uEghKy3osmllepizydw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S5z9NthIzirwks4Mz6KZKKMxlPpLIqJPar7VJGRrs+M=;
 b=eZXsR5ewq4Ml/fl6qXx0LOm3LABDUKuxNt8RNdQGyT7o5/d8qnRerUgdovCaMjXhCdKKTdqQCv/miH34T+bgLK3Le96IdRtRneTNboNeqxEAjzUQZm5IRUGxhvkLX4+2wFbebcQ3EDipuxFIoFj7F113VvnQwH9rUaq9HTLFsQvavydFWUDtAFPvvqYPXXUPF8/p1zKrY94FB32YOXCKRK4eeoy0IHhB2WNwdpuR7M7VrIf8X9fiUdoqC22Lzb9xDbVTqM/3a45m6tMHmqhG1fijdajnMOcmPmHne/wRqE6NP8qreAGSVzFNeEZZb6nZLe/g1v9MM8Ukb1L+Kd6Bbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S5z9NthIzirwks4Mz6KZKKMxlPpLIqJPar7VJGRrs+M=;
 b=cPDDO9mdYOJH3KoSZ3wL8cDO22gySfNpC+M3WKHZwyHnYZedjZc7QMzxDGIcdGeSiNhqrxS/0aZdX00kssJxhm00f1SvJ5g8JOIw3kFidKTTyrWuPNmeV/ObWnyaJaWtkJEKehwqWf//ZIQYnwe++KhHU9wZWWzXzOMqVnQLqoqzCdMWdR0yxS+ENJduMkp+QS393SM7CmRCz59QHMaBejoqXe3Mw7BMDqtf4OMBbsDL42ExpSKSVLOCowzvXAIfoEPlzv/jO+dzHme7wnIRrlQ0p8sye0RQkVyyihEBblAFBlfuAoYGePTI9HcRmFV2COqM3J9FVmBLSVIIDVmtNw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by DM6PR12MB4204.namprd12.prod.outlook.com
 (2603:10b6:5:212::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Sun, 6 Dec
 2026 23:18:39 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.013; Sun, 6 Dec 2026
 23:18:39 +0000
Date: Mon, 7 Dec 2026 10:18:34 +1100
From: Alistair Popple <apopple@nvidia.com>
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
	Hagen Paul Pfeifer <hagen@jauu.net>, James Bottomley <James.Bottomley@hansenpartnership.com>, 
	Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
	Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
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
Subject: Re: [PATCH v2 20/31] mm/migrate_device: don't collect secretmem pages
Message-ID: <axXtHz52-GGvyjiv@nvdebian.thelocal>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-20-9aad65727632@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-fixes_core_3-v2-20-9aad65727632@kernel.org>
X-ClientProxiedBy: SY5P282CA0036.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:206::13) To SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14)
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
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|DM6PR12MB4204:EE_
X-MS-Office365-Filtering-Correlation-Id: a991ae48-ccda-43e3-c6bb-08df53ef42b3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|7416014|376014|1800799024|23010399003|11063799006|4143699003|22082099003|18002099003|261021135927099003|56012099006|261022105027099003|10067099003|261026121527099003|261026140227099003|261022075727099003|261021121427099003|261102123227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	wzOqjd1QmulDXC22p83+YjgLe0r1xtdtW/ZJCA3WV5VnXuNfO9HnvgTKkOf2NHbeZG637XODMVh5Eocx/6fCpntfMibSWqLG0Sq/2do0uI2GqNSGXOxPBJQjscxZ/Rv3OCVdKCM+YpjH6xyqhSY4LcMw2XTmGKbnwO9xhAn9V2pDKiQfHWn621ObSIBB7KsFVOLncSPj4zRztdQOzgLjYKDLk0cODM3ani5lv24xQPAB2ZHU5bhIW/OPi+ojszpdG870OuK4KTwwVfjq3dcJjXvzHkvsw6SFUM93Ns/rrsaQON1GRfvq++M2r9rWqIjbkk0+9fwogCZ85a/BKBVE4CdF6ACRoYtuTzHksmU2vyIbDJ09igffaqDP+I/iFiRKEPxyjlEJKWtO3h8rADBY7e579NYnx8PIXB4/pSiMM22Yg2f77cg8oo8uOFbgZKiBE+f7GtPR14d/4mJuHt8NLUrrE0LExcrfxFgOYEmSBhS0QmZbSVXwIIkAqDy8SQmKdZuVAgfjL2U9j/Vfecf32YZFFyNAAkfni0Y50gabC0Wa08CxJ7TCNK2FsP+TUjG4wodTu+Fyw4ULrbljg+19AMm0B5nv5l3fLOlYPRW+/+w58aigGza9TMMm1IeWqc8H4y7vQTLdI05ANcHAMwFwyv1WnLZk6K14Wtp1I7hDx2U=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(1800799024)(23010399003)(11063799006)(4143699003)(22082099003)(18002099003)(261021135927099003)(56012099006)(261022105027099003)(10067099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021121427099003)(261102123227099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Yg2iM1ApqyAqzh1j6tUUiSrrthvpSDmgZljhiewQz9TNOQ3yVGuEJHXMh18F?=
 =?us-ascii?Q?+ZEGWd8vuGP441n/q8NDvPpOVJZnHLJzH/y/E+khQqlrsyUon3oalwyyW7u1?=
 =?us-ascii?Q?53owsHWyZTm+Grf/EwfTwmFD/KOl8iUM/BotXSCs1HFx8Yu7jfghcf1oOdtw?=
 =?us-ascii?Q?gR1hUQALpW6qvd58eWdoadiwvlwWy/vUBO/IIA2fOssFadUAHuMSbkHgpw6y?=
 =?us-ascii?Q?WvTTunq63nTjMeEix26XMohx50gB/GMiqJs1VxstzSZbL0eQTp1lJJX+Fpnz?=
 =?us-ascii?Q?ycg10F0B1tVUm/PUobXS+C2PG9b7XmNHxlqOoXx/ZT7OthIyQsiasyPKI8a/?=
 =?us-ascii?Q?E5/Grw4mlGwzrIJUscpGmjeQCtnmBtPVUQIdA1oiHIKcQxCpOxaryBmYnRXL?=
 =?us-ascii?Q?wEjY48erMuHTH+JvEbLiV+nRrDHX94mXDznsXxP6V1d8I085cdYjZ2xrBvEn?=
 =?us-ascii?Q?6ZP/gLBcnIdhiBi2k2GEzcl4m88CU/ktNYLsaty59EjBZ/HVteRzfTzk1pkQ?=
 =?us-ascii?Q?sy8kXB8MVeMYD3wL7MSS1ew2Tso3SxF3NiLoJRNJAB84Yp8W9mOn9azQ2wXf?=
 =?us-ascii?Q?m86oCZ4X+x36i10qGu7J5RrA+5yWgddvgAcupJRMiBnbI8so1dOStDegjt1A?=
 =?us-ascii?Q?PJ+pGHh3JpT9CgCDzuKYfrK42Jfr+aX89P5CxmIRE4vhFiANcORsaUvm3ZeJ?=
 =?us-ascii?Q?M/AM30k/YqsN9yEZsU6D5gaFNVChdHw3MZNUXD7L0bNSXkfR/txlynmuEK0d?=
 =?us-ascii?Q?3PT4HcY0b7fdb7/u6+WxL29SpdDf9iPO+BAigPWTp+Cj4mdQUK3vdWR3KlU3?=
 =?us-ascii?Q?mDRA+s35oluo8zBu8z7NVTi03k+pk3g/+LgtQPftKCh854BiOrfRqrfSV3Wi?=
 =?us-ascii?Q?LUFxK0YGMDrYCwgmCYuODD9R9yP/XYUIz1wM6WvCITCXmPnlpLVe7PdJRk/l?=
 =?us-ascii?Q?Wxksh4DZHMG0MPl0bZQHvZ77LZE0d/elNFCQqCRT3szQtEPzsSDP0Y4LYjnv?=
 =?us-ascii?Q?b4iWlKEjv+DVhPq4UdXEkAAAk+iHSKxqykQ/Q3IjQY5Se8j0xfexZ7f90dv8?=
 =?us-ascii?Q?gBqwXux2ACRNsgnw1LGvOIExDdKDC8CwNU1qZaEg/0iCNx9tLtvqU7Uy0sWw?=
 =?us-ascii?Q?uAxVh7u497X94C1rqKSu+WcdciJYH1j/6WRRtqKKUc9B1ElncQCOvDtMxnQM?=
 =?us-ascii?Q?XZ1Fz1BM9TvZTRhY7Od+WGThky+BouNP+TPL80djFErbiwEgJMLwlF/KR3TA?=
 =?us-ascii?Q?7/fnOyln0h6+mveKWjNnvTu2LcWLYe4vgI/D3k1YnhdXYCYkqtRabAK7G70d?=
 =?us-ascii?Q?iLkN9nTWI2Hou2zJYw5TaChU8yNi0DNENbajoquiwrwzATGuDlPYChcJbhPJ?=
 =?us-ascii?Q?9GweAVGHrU44VZZrW+fv6Yqw5owhq4Vose7qpmWiZ6FFVlhImyzal5LOxzK5?=
 =?us-ascii?Q?4q5eikpySW0ovNLHNkOSBxUUlwd6J0Z1zIldUM6dMIkGU4gOxdIbX1puk7/K?=
 =?us-ascii?Q?V+scGzuVRUQSuOMRFRotREEkxlcho/UOt3x9pk3YFxsU2qh1DUJiXU8HLtjE?=
 =?us-ascii?Q?E7w3ujtbBsz/seKFBUaoiF1CtnEeeOUnECkhJTsbwZXOx4HjDtIuA6mCrxkH?=
 =?us-ascii?Q?YgzpILAhwx6Ut9iPSzv4yyq6WgRnlp/2Fbn9uBhSGz8pAL3j3yhqokpXLKR6?=
 =?us-ascii?Q?jUkJSL9YCxrCAdgfMMsk661tHv+ey9aVlCt0bMHy27tWmrDlszMCww4KAjBV?=
 =?us-ascii?Q?gofC2Du+WQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a991ae48-ccda-43e3-c6bb-08df53ef42b3
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 23:18:39.3799
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iVngfwbSMG8td82qJ7F50MBUTdiCZoCeTdqFyS9nrYjcnIBuoSW22cR+MiBeYYgqpaPZdYwlfh20Y20w+HVbkw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4204

On 2026-12-04 at 23:50 +1100, "David Hildenbrand (Arm)" <david@kernel.org> wrote...
> From: Chris Mason <mason@kernel.org>
> 
> secretmem folios are removed from the directmap. GUP refuses secretmem
> VMAs for that reason, but migrate_vma_setup() hands out secretmem folios
> to drivers.
> 
> Consequently, drivers that are not aware of this might access these
> folios through the directmap, resulting in a kernel page fault. For
> example, test_hmm copies the folio content using copy_highpage(), and
> nouveau and amdkfd use dma_map_page(), where swiotlb bounce buffering
> reads the folio through the directmap.
> 
> Note that migrate_vma_pages() refuses to migrate file folios to device
> memory, but only after the driver already copied the folio content.
> 
> Let's fix it by refusing secretmem VMAs in migrate_vma_setup(), just
> like GUP refuses them.
> 
> This has low urgency, as it requires a driver to migrate secretmem to
> device memory.
> 
> Fixes: 1507f51255c9 ("mm: introduce memfd_secret system call to create "secret" memory areas")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust description and comment ]
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/migrate_device.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> index a953e7acbea61..578a4419bb083 100644
> --- a/mm/migrate_device.c
> +++ b/mm/migrate_device.c
> @@ -13,6 +13,7 @@
>  #include <linux/oom.h>
>  #include <linux/pagewalk.h>
>  #include <linux/rmap.h>
> +#include <linux/secretmem.h>
>  #include <linux/leafops.h>
>  #include <linux/pgalloc.h>
>  #include <asm/tlbflush.h>
> @@ -772,6 +773,9 @@ int migrate_vma_setup(struct migrate_vma *args)
>  		return -EINVAL;
>  	if (vma_test_single_mask(vma, VMA_SHADOW_STACK))
>  		return -EINVAL;
> +	/* secretmem folios have no directmap; GUP refuses them as well. */
> +	if (vma_is_secretmem(args->vma))
> +		return -EINVAL;

Much nicer, thanks!

Reviewed-by: Alistair Popple <apopple@nvidia.com>

>  	if (nr_pages <= 0)
>  		return -EINVAL;
>  	if (args->start < vma->vm_start || args->start >= vma->vm_end)
> 
> -- 
> 2.56.1
> 
