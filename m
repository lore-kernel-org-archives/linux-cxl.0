Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796010123;
	b=u5GMUyQflYTb6CrIaKudaEQEVj4n1+AY3BzorFHDbWOW+UTW0VAQtWq/dQ4Tp+2MjFqD
	 bPbTANnxxA+B5VxBz1cxGr4UPkB7iTIM91w6BUIuPBCkVMMZcDlh1JwXvmv9pnR61sY/E
	 XLIMLY8UU4B4sSu4MGJSMa8QvwW4XiyMbiL4+3xzU69q3Apzyy3xCWXT1b91FNDm1Zg8w
	 0G/ZbQ1sngDyqzZpF1UE75kJiXu2j+S7XLSbm4ObDF0VBB9W/6xJrY/4W4dHz60Hhhk1a
	 lrg5QNhz6IE7EwW+EKxjWFZ/JwZn2nb0tKqSJMEFJnfD9+zVUwfnNbLsv8Gwo7yhcXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010123;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=cW55AfI99IE9f3b/aDmiTJJ4QbqXlifSktZWwU2vaRo=;
	b=X0rbGaqu267hPP4Gq0v79FOJ2RSltVU2aQavYDN09qiv0f8Z2PNAgIsaT3RdPAFA9lA5
	 YdKk+0RCN4PuyiYS778+gzxnbBy5BvfNEHUkymw6Qc8cdMzSFR1dt497v6vtMCBPM6tMu
	 xP815cZArBBfOWLFiyPn5Afqw6tpcvn5kWHuOh69dwUC/3xL5jZwPYL6R2BRBQUpzQa1w
	 QQKukunaCNMGo1bL8o8Lr2Ti5oYZQWLjqycxVpxkHXVjjy1fNg4ybmQXmZpQUBcpBlh3+
	 dmWvccTbeVMq1evADjV5B15yY8JgJOgaYhF3ajtvJ441y5BhgozxirWGe/9A9DASZDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="rojTD/O7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.26
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011026.outbound.protection.outlook.com [40.107.208.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FC4F606A325;
	Mon, 30 Nov 2026 03:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FC4F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rojTD/O7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uNeySNzyju0i9ZFNFJSxc+bSuDmaSgB5w7GSg0GK51BLhixpR+5Im8fP01z8bORX0UpRAq84m3GKdd/tKZLXBK9YlEt2fR7Mh5HLpX+j/yMwb4czvLm0S47HMo5NVJAWiTMWWMjusQKDO2BMZ9KrijJ8/ZGiS2dg51KD79lSbZlvpcVDKIQM31tRtTbpM0UT4nge3m5nom/0KkC3gM0YLJ386CJHL/imJ/QUzTVS+whdMoeWB0H1hv9+eZd5oe4CNVc+ZfRkjv6wmQ78X9acsXYUs9ukyrGyCDiyR81R7Xj97LGvNL11bdMg6oeH6ClnKalI0kPtPWtNK0YEW0i64Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cW55AfI99IE9f3b/aDmiTJJ4QbqXlifSktZWwU2vaRo=;
 b=ruO9LWdGvQNKMWmktlCyzZRy/XTC/PdCBmFh1Hb3mIuiDqLVKJJSRBdHkdQ2QkvC/HAUBB7O1hhPGfAd9NyIcHBMB3UK0DawtYLYnxI/A/cjk/Iwtwr80IegVMrScswTM5YisM5sV2T5fTWvPdy2ypSuGbWyC5UplwJz0od9H8rsr8RR0ZouWG2eGBS6bDzE5R7UOfHqLcZNvaJ5q0zWzffHUECsSLdfaqkDiXtrhQlb+o3LnEryaUlyP7c4bOjF2pXSQmpKe17TvaUraQrk/YKlCJfOIzAbJ2CtyeO6tur69B3Wjaa3+I2MFMSRtEQirJ1KPZpZOuzrzHdLAl1N6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cW55AfI99IE9f3b/aDmiTJJ4QbqXlifSktZWwU2vaRo=;
 b=rojTD/O74Zx0sMo222IFHaeVWsKqZECgLA5JFo7pVzszsogt89SF6czV0Mjwx0xfwp5DCd707rXddVyqM4H2SKsa/nUfNHZPVQM/dVoUYqtGzxpSmjx4xOeRkExidtQK6iVW8XwNGfGS8GTX0AocqHUXJ8smeE+VB6vs//rnL1KQ67H4/QULAeg+MTH2AZ50tImWue+hUiMgQv1kJX6nAe0fpBBZDJ0RRiJXydnViIRQm48EhjpSr4SoXTnssJJtb6vid2/gpfKOz/oQfmERfP0D3bQkoAT4TzWfiXtELZOTxvOAp/2Y89+GbhjRxqrYUzk3T11SL1tHRcXRoi0BZg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by CY8PR12MB7340.namprd12.prod.outlook.com (2603:10b6:930:50::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 03:41:55 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 03:41:55 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 29 Nov 2026 22:41:53 -0500
Message-Id: <DN88G7VDHS58.126NH3KZN5OMN@nvidia.com>
Subject: Re: [PATCH 01/32] mm/shmem: count only the swapped pages in the
 requested range
Cc: <linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-cxl@vger.kernel.org>,
 <linux-rt-devel@lists.linux.dev>, "SJ Park" <sj@kernel.org>, "Chris Mason"
 <mason@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>, "Hugh Dickins"
 <hughd@google.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Mike Rapoport" <rppt@kernel.org>,
 "Peter Xu" <peterx@redhat.com>, "Michal Hocko" <mhocko@suse.com>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Manfred Spraul" <manfred@colorfullife.com>,
 "Davidlohr Bueso" <dave@stgolabs.net>, "Cyrill Gorcunov"
 <gorcunov@gmail.com>, "Liam R. Howlett" <liam@infradead.org>, "Nico Pache"
 <nico.pache@linux.dev>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev Jain"
 <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance Yang"
 <lance.yang@linux.dev>, "Usama Arif" <usama.arif@linux.dev>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Rik van Riel" <riel@surriel.com>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Harry Yoo" <harry@kernel.org>, "Jann Horn"
 <jannh@google.com>, "Yang Shi" <shy828301@gmail.com>, "Zach O'Keefe"
 <zokeefe@google.com>, "Song Liu" <song@kernel.org>, "David Stevens"
 <stevensd@chromium.org>, "Kefeng Wang" <wangkefeng.wang@huawei.com>, "Alex
 Williamson" <alex@shazbot.org>, "Suren Baghdasaryan" <surenb@google.com>,
 "Dave Jiang" <dave.jiang@intel.com>, "Matthew Wilcox"
 <willy@infradead.org>, "Miaohe Lin" <linmiaohe@huawei.com>, "David
 Rientjes" <rientjes@google.com>, "Shakeel Butt" <shakeel.butt@linux.dev>,
 "Jan Kara" <jack@suse.cz>, "Mel Gorman" <mgorman@suse.de>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "John Hubbard" <jhubbard@nvidia.com>, "Gerd
 Hoffmann" <kraxel@redhat.com>, "Vivek Kasireddy"
 <vivek.kasireddy@intel.com>, "Dave Airlie" <airlied@redhat.com>, "Matthew
 Brost" <matthew.brost@intel.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>,
 "Byungchul Park" <byungchul@sk.com>, "Gregory Price" <gourry@gourry.net>,
 "Ying Huang" <ying.huang@linux.alibaba.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Hagen Paul Pfeifer" <hagen@jauu.net>, "James
 Bottomley" <James.Bottomley@HansenPartnership.com>, "Felix Kuehling"
 <Felix.Kuehling@amd.com>, "Alex Sierra" <alex.sierra@amd.com>, "Balbir
 Singh" <balbirs@nvidia.com>, "Kairui Song" <kasong@tencent.com>, "Qi Zheng"
 <qi.zheng@linux.dev>, "Axel Rasmussen" <axelrasmussen@google.com>, "Yuanchu
 Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, "Baoquan He"
 <baoquan.he@linux.dev>, "Oscar Salvador" <osalvador@suse.de>, "Muchun Song"
 <muchun.song@linux.dev>, "Dan Williams" <djbw@kernel.org>, "Rakie Kim"
 <rakie.kim@sk.com>, "Hao Li" <hao.li@linux.dev>, "Christoph Lameter"
 <cl@gentwo.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Sebastian
 Andrzej Siewior" <bigeasy@linutronix.de>, "Clark Williams"
 <clrkwllms@kernel.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Alexei
 Starovoitov" <ast@kernel.org>, "Xu Xin" <xu.xin@linux.dev>, "Chengming
 Zhou" <chengming.zhou@linux.dev>, "Shivank Garg" <shivankg@amd.com>
From: "Zi Yan" <ziy@nvidia.com>
X-Mailer: aerc 0.22.0
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-1-f66094116801@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-1-f66094116801@kernel.org>
X-ClientProxiedBy: IA4P221CA0005.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:208:559::10) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|CY8PR12MB7340:EE_
X-MS-Office365-Filtering-Correlation-Id: e9d07e29-aa1a-4772-b110-08df4e93e12a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|921020|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	2X7Pc6Q2IW3ZmtiiKXpSXqY+JQgUbC4S6hYzmMCMa+VPK4JtAUfZMTTBEKt6R7W7IHaVdjF/S0wTTFlSYRQhQDfcl9YORn33rk1U0CmGP3njKfXKvc3vZ/3tXTzZ+MbKCJcKNoiTAqhSCHVN4ZPKcKPOTyS9EQQpW3cl5Iwmb2z6wUSZLQA50OzoaIfTCZ+vExdK+XuelA8+4YoY1UjUbf8S5C+ry1TL1W+fXIevJ6wt/mf50q6xT8v2gCX5MnUF1ATBX8EKXiXQNrGZ2tgp/PbALD/AQkbxgl5mijDXpxobv90t9AtVShCaGAfCG7+qnYrJtialpHJdGH8b8OMK08UVfL1lS2gxMg6M7rxb4RDsNxq5+K1Kr9D6dA9LbOBe1l986Wk4UYs+O7Zt6BVc1fGl3Kv2vHYIB1Txx46c5hNMmEB2k1ere3kuYMQXX9J36IQhSDoAGQz7d31b6yZBD49AnJWqQSlIiGt8hYkDRNGeCU6KoQMwvltrSWe8FaE1+Mi+WeRZCOzCdfufEBdhc2A6YMPNASW1YrgTitxESDUwZOH73jlPxJ0HpaXGV0KTB78uWGlKCFwd8NX8nniVqbiNE+aQnZfK46A9beoBMxH+OM1Gr86X9xMcgOPXMlMZT1H64TN8aIFAyfgH2Hq0E1iXBF5p3TOKI0GRRlhSLW9uZki5xnp8qUP8GT/e6YzSzvm5l/7uaTmZClaIeRmIuw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(921020)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SVliYWNjeGtxVmJjV1NuVEVIYzNmNkhzbFVacDZodFZIczhYYzZwUXVxL0tp?=
 =?utf-8?B?WURHT21aZm9vMmhGdzViMXgyR0c4aEpaSWdDNk5nT0RQeGtCbndDdFhqYzYv?=
 =?utf-8?B?OUdoVnhqY2Q0emNiK25QdFI2YzJ4TGM0Mzh0SUpubC9OTkdlcENCRTF6TUxl?=
 =?utf-8?B?dVRNZldKZ3k1T0VQT3VLWWQ0bFFlYkZBeGVuOGpoVWcrNHZncExuYm9ocmNY?=
 =?utf-8?B?MjRKVDZVbFZtSEJPQUJjWXF6S1J0bXRuRUM3WS9pQzJFTmtoNndIeGVUTTlz?=
 =?utf-8?B?SmhqRW5lQVVwbU5HWFpSeGJ4WGxGUDlWa001WjRQYnZjaVJyOHhUS2RaS29q?=
 =?utf-8?B?S2pwZ0dENjliT0o0bGhzTGQzaUJEWHU3ZEZISWR5WEJvRjRNMUg4R2RhdTRk?=
 =?utf-8?B?amxvZlR5d1k0S0Jva1JtSGE4dnlFZk55SmRIb3hvMGRLRmNxSi9BMFpXYlRB?=
 =?utf-8?B?UjBscUJkdVNwQ3MrZ2lVQnFPaUJWMmt2SVFVNGFXNi90eHI5a01ETEwyM3p4?=
 =?utf-8?B?dGw5ZzVScTdCS2lBNGs5TTRaQzRmS1pjQlJGRGVZa1ZHT25uOHFSQUFibERq?=
 =?utf-8?B?MHZvMXM4SEI2K3Q3dGR6OXl2SUhZc2FmNXh6enViTGk5WU9LT0hLNitnSUdl?=
 =?utf-8?B?SWJSNS9tT3FnRWJXeVA5QXQ3TVZONkUrTlNQZjNtbW1tMUdjeTU2ZUxVaG1n?=
 =?utf-8?B?UEZtT1JQQVVJUmt1QkRRRWRqTExDM2piaDVEaVdNdmlGT011RjNSK1huZ2l1?=
 =?utf-8?B?MUxURFdYd0J1eE9EaHR6STJVUitLTGZFZnZPT1RGYVRjb1VBOThKcHRGNXlN?=
 =?utf-8?B?TEt4Z3VwNU9jZnhrcmV6UjlLczlCZjRzV0NIMFNOUEhxRzdKQTZMYTV2Q0hE?=
 =?utf-8?B?SDlIQnZ6MzNuZExUd0c5OGc4THl4RzRaazRvL3A4YUdjenlFTGJjd1dFaGty?=
 =?utf-8?B?ekwrT3F6NWtwa0czeDIxSVBCTk5kSXFZcUJzREhYbE1aa1pEUFlXdUlJTlpM?=
 =?utf-8?B?UmN4Tm5BbE14VkMxMGxKOTZkaU0vbXA5TmtieXJOVUJzYzkrOURqMXh3aURo?=
 =?utf-8?B?Y3N1L1E5ZlRYdlJmcDkvVmQrUFRSN0RYUlBuQllRNHhGbUpMWTVDV3dxQnd1?=
 =?utf-8?B?TTBUT3FwUTBXTWwyN3RtdkQ2eWlKTDB2WHNGRG03SlJUT1p4TVo5czg2N0lh?=
 =?utf-8?B?cmxMRmNzdElFL0IzMXAveEFDTGlMOHlCVzhQRUFGRTZ5bGcrd2Y1eldsK0dB?=
 =?utf-8?B?YmI3WjlXV1lSRmFVYk1SdnBiZWRIa0M1TXA4WmxQeldrL0ROdEE1eFBDRFhB?=
 =?utf-8?B?RFpDMVNXVUNFcFcySFhtY0t1dm51a2dtakE2TXhBTTBJSEQxTmRrcXdaSEJu?=
 =?utf-8?B?RDV3Rjl2Z2hYcGhpc2hNTzJSaTRhVXpVemxaZkF6NXdVY2x0RFNDdTlkZnJW?=
 =?utf-8?B?K1R2Qk0wSkdmbmZjQmx3eEVONkNXaFltZGZZbEozd1IyUVFIWEVCTFM3RGJY?=
 =?utf-8?B?di9vZThJZ1VrNkp5cFhwUUUrbFpmQ3NSRzQ5ZXN6ZlNXSnRXZkM5bXhSQTlk?=
 =?utf-8?B?RzF6SzB0Mzk3MEVuV05IZnBHRFZoNnNoOUxDRkJNWmFUdFFYSFEvUGhiY2pH?=
 =?utf-8?B?bnFwZG9lMG54dlppS3lmZFU4Ni9LWUsvUnlLT2wxT01JWUpuMmM2MWZjNXVP?=
 =?utf-8?B?dTVVQitCaStFOFVNdGFWR1B1Wk9kV21wRUNLU3VlR3UzQnNITlVtYWNTZHg0?=
 =?utf-8?B?RWFNM1RSemJ5MlgxM01PanZja1BuM3c5cEhBaXpaL0VodjE3SGVQcXg4SVBP?=
 =?utf-8?B?cDBFNWJvQUkzR1UrMytkK2VJcTc0K0M2em5IL2ZIdVJ3VUlOSkxZV1ZOMHZu?=
 =?utf-8?B?V2dleWlqbVlQTE1xSStFeEhTeFNhNDh6dGF6ck94elpUaVF3N2JxcVBIdHAy?=
 =?utf-8?B?eUVnTHBRNjhiK25Sb3hBVXZGNCt3dmxnWTVRVGRtY1FrVFh4aHF2R28wcFZO?=
 =?utf-8?B?S1VDK2tKY0ZJYVlXUnYvbitsbm1KUk50TXA4c25Oc2JMVExHNEVQSkRQT04v?=
 =?utf-8?B?QVlNNUVCQnZjZmpEcVozL3ZmZXhXUGdXbzdJQUdGRW12KzBjVVlTWWVjckxL?=
 =?utf-8?B?RmVzM0Jlc3pYVE5aR2F6KzNoVGpIb2pCYVFjbFFSRWJQRmk4YitFNERib2RF?=
 =?utf-8?B?alpiRHI2THh5ZElXVmpOeUJDYXpvZjFIMncwMmpPb3V1YUl6cTkxMnVpM3BJ?=
 =?utf-8?B?OXBmRlozOTJGYk5hRDNQQmh3UmdydVU3K3h4cVpZYlYvMVRMUzJVZnYwUmNE?=
 =?utf-8?Q?0rnaoQmEfQVm07FFEY?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e9d07e29-aa1a-4772-b110-08df4e93e12a
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 03:41:55.6452
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LuYrk5pZZMIS23zt4XRHQiDDR9yaZiYUg7AA2L82Uan7Z3V5pjU7CStv9NwpgcEF
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7340

On Sun Nov 29, 2026 at 5:06 AM EST, David Hildenbrand (Arm) wrote:
> shmem_partial_swap_usage() counts whole swap entries even when only part
> of an entry falls within the requested range. Further, when a walk
> starts inside a large entry, xas_pause() can resume beyond its end and
> skip subsequent entries.
>
> Consequently, we can overcount "Swap" in /proc/<pid>/smaps and
> smaps_rollup, especially for private writable mappings where the
> function can be called once per empty PTE, but we can also undercount
> it.
>
> Let's fix it by clamping each entry to the remaining range and advancing
> "start" to avoid counting pages twice, and by using xas_set() to resume
> at the first uncounted index after cond_resched_rcu().
>
> This has low urgency, as it only affects the "Swap" statistics in
> /proc/<pid>/smaps and smaps_rollup. No need to CC stable.
>
> Fixes: 50f381eccefd ("mm: shmem: extend shmem_partial_swap_usage() to sup=
port large folio swap")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/shmem.c | 24 +++++++++++++++++++++---
>  1 file changed, 21 insertions(+), 3 deletions(-)
>
<snip>

>  		if (need_resched()) {
> -			xas_pause(&xas);
> +			/* Resume at the first index that is not counted yet. */
> +			xas_set(&xas, start);
>  			cond_resched_rcu();
>  		}
>  	}

This part reminds me of Lorenzo's fix to filemap_cachestat()[1]. But
there is no fix for racing with collapse/split like [2], doing
xas_set(&xas, start) regardless need_resched(). It is about smaps, so
maybe it is tolerable.


[1] https://lore.kernel.org/all/20261111-mason-migrate-et-al-fixes-v1-2-3d2=
454362e8d@kernel.org/
[2] https://lore.kernel.org/all/20261111-mason-migrate-et-al-fixes-v1-3-3d2=
454362e8d@kernel.org/

After the patch, the xarray walk code looks very similar to
the filemap_cachestat() one. So

Reviewed-by: Zi Yan <ziy@nvidia.com>

Later, we might want to come up with a common helper for them.

--=20
Best Regards,
Yan, Zi

