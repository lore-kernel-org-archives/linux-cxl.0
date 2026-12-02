Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796184244;
	b=1W6HC7GLG/407Gi3DhWDmw0Jnq+bgmhePg431KaZNQpXnqdm9Ek8fsXWbSqPNPxmSRe7
	 MRvLF89NiSxnVks4eLCDxEgsr+7ZfAYPOz8pP/ZV+IcCbZjJfi0RovoybRg6P0YjAzyPZ
	 x2dg39I/8lx/SX5YiZYBDYW3C/dlriCC2ovrr7Cfm4Xej+ddI5csKT4jiiHswtlRNFRKZ
	 Zb7INd/yB8TMweLbzmnRVW6g3e1yPIl4FkPDyI9S1rlMMSUfissx3Mx5O1AiTyEPQS1z8
	 YH5teBcCAmj7aWHyHrhQZ6yxiRzC/kpEt/lqvLBfD5Fcugk5xlJywdj+n/5J6QubwiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184244;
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
	bh=WUBgHC2FbnpJfLngByMmmEmj4FxTbQRN79mwEClxs8o=;
	b=QXjjNiY967vTwoqpSvlrx7+UfGeEFz6E8uLhvSNXUIKBB8L4eE4J9kT3F5DT7e+RxDxt
	 ejMuzsDVbsmdmi3sPguodT+CciIYyXu4APNbUXKwJhPQ5kw0DxECRwGzXCSG8qI6Twg3p
	 97j9mns0kI1zLaYA01X3qAi70b1F3at7Hv48PwcFVe/j9W6veZk1yIGM+YZUURaNW0Y80
	 r5sH0R+BaWYgaUBujEaesg3JYgFEa+33QPXqKKbCBWLamBXp6OZbE5TXRXPM58ncHEt7x
	 y9G9DZ9byl7r1u2YvVyq7eAIlamXzii7CfszVfx99ZnZAB0GP5HKCIGIYv/7Xvif4Cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OrdmA2p+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.42
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011042.outbound.protection.outlook.com [52.101.57.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A7D1606A31A;
	Wed,  2 Dec 2026 04:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A7D1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OrdmA2p+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cysPZXarHMskeittEVYpKPvac9OX38DI8v7qgnhdopLsXnwscc8EGcj0XOvMSZ9iYiWLsNHcA/n248VA6H//A+w7vtpWCNUSJ6M4T1VH4MhpjMUl+jpOSI1NE4e5ZNA6zbJkxQ8AoZDnYBb4Mn+vYppF/gUla0lgin0eooLsPyiuR4Hxn/BLO4ZfeJxHgmI5a4eSpRbVfuTmuNHG14Dr8MaTgjba365ozr7ZFYmoKHkD1OimmK7olZg5dvP1SQWYA7Bo5KCTld9PSwMg4jai+atF4as2i3U7EPu60FEF+lIFvglaM6URpqlGQAf1IIEfySjqKCwmLibSZd/Ob2uugg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WUBgHC2FbnpJfLngByMmmEmj4FxTbQRN79mwEClxs8o=;
 b=GD5LNyZMsM+/nLpciZYRuAdoWrxoi99qIvTcmW47F2+YLi7fITUPU81smOU3z2qjrd9deS7I+ClGkkurqmW1sxbyOkY9eXgtMHLplCo1hYOkmJD6BJ4FiIyveHUxhsCK8TwHuy3mlSm1/rL04dQatCrM53TFUZvlyhyi+tTeBbElrMLfZuzEWUuQVqKxsPbNgFNrG7IH/jqVDQCOmXPRvRZS3trsrEUNCi9WOUYHm3B5QHoVBvjmq0WqgM41RqiIP1gNDTHzv9Ol0am4iNz+hWGPb6gH6llsygRJcBddWQSjfJsyws965JAc9ujcT21qtMmzvsCLGPW25Q7WXx71JA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WUBgHC2FbnpJfLngByMmmEmj4FxTbQRN79mwEClxs8o=;
 b=OrdmA2p+W5gXCkWc5TBOFZAthC1JmzNa21f3pw6KPWzSWhnTRxC10D/RzEXTnj64njFueuwYXk06XIIFtqqUZxSEhKqevL5Zv7lDgdGlPn/PqtFkunCIE7wQiVo5WGMvKXEYyysyOKYSYJ4wcu63MS05VItEhNZYlXOHZxEA8+vWaJIkyoTK53BGT1LZXAKEA/vqzeiGK1L6bXuxyUReLP+ZEgdQp25twC84r0WldE9vB2Yy2jPMFXkU1Kz8b67lIG6DD9Ku6Kj2ED72Pf4eMw8X7e5z10NrGl679RKRw3uzu5YGW7DUshbHGm6KeaJow386lfzgH9NfTyUwq811uw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by PH7PR12MB5998.namprd12.prod.outlook.com
 (2603:10b6:510:1da::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Wed, 2 Dec 2026
 04:03:58 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 04:03:58 +0000
Date: Wed, 2 Dec 2026 15:03:54 +1100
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
Subject: Re: [PATCH 20/32] mm/migrate_device: don't collect secretmem pages
Message-ID: <aw-XP6biCIj93iW3@nvdebian.thelocal>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-20-f66094116801@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129-fixes_core_3-v1-20-f66094116801@kernel.org>
X-ClientProxiedBy: SY5PR01CA0068.ausprd01.prod.outlook.com
 (2603:10c6:10:1f4::17) To SA3PR12MB598757.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|PH7PR12MB5998:EE_
X-MS-Office365-Filtering-Correlation-Id: e7ff2522-6099-472b-64cd-08df50294a66
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|4143699003|261009223027099003|18002099003|22082099003|56012099006|261026140227099003|10067099003|11063799006|261021135927099003|261026121527099003|261021121427099003|261028144727099003|261102123227099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	rrHYW5u4MnvOfWtUSUyCCqU2gSRKB4ZV5px0jS14Rprq6tTSbmsZxVwUmZJvI+h3Otjz8/gZ4nJFHzmQEtngU/b1bqosjCeTomxKToBZ22KN8DQxwaQKSAKa3GxIibj83Ed6t6AL2MkfWL56YIS/uAZSWRObQsXXxBCuaGa57YrYxkmzOreHsXA2P4AI/Y+OtnilX2IQUMTPL3A+/4tH9OQQ5hsN5EGpzLbwG6zhjJ4pQf5sNF0pna1+fN3PP983noM4Isvs5WoPXu6BJ0PRU0FWqx1aMdn2UI+MpAlA3Ysd+F4SG6wI+Mz8/HTyyeHZ20M8wZdY+HBPSM9pvsMtAL7qDhQwxosp6fMTzW3i3sOY6uqt6ACZyUFdIy/80nLQ1NhJaHfseuElFCw4DcnrGrYETGZkBBGPAqsnrnDGHy8a1n9wuKL3KXDhJvDkfHl4O2XCWiQtduNR2sj/ICMpk5JIx43Ph2f8Zd8Ifyg9wkI5ClFgyj4zkecJFLRNG+r+hzLreunqbyxy7VC1ggtmyOXT7gsqeG2x68jhbGKU7eN1irW9NgJESCKgVbVfO/CooIv8aIs2wxdMj8SeXoKwyJC5LYg4uUpQ4EC3k/14TwVlBk1bW7uOPhvBb0p7qSYBRxZHM/euryRBGMt6wvsmGJ+e3NMnI7HHZKd4iTjueo4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(4143699003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261026140227099003)(10067099003)(11063799006)(261021135927099003)(261026121527099003)(261021121427099003)(261028144727099003)(261102123227099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?aVNzD6Wi6w3DQ+XV8ZiprFFGMPTkWuxW0qeFNd8mVXSqdH0PMisNwkHkWeUc?=
 =?us-ascii?Q?oq4NUXyKRoUXZy2oDDhm8mi7W/EAqCIvTQiFGeDRoqr+y7CGy9S77IaDz2B/?=
 =?us-ascii?Q?kKrjLpbp5hHpM6egBCmhXq7t48pwY82o/61XFy6/fR8rw3hfW/lpgCdVSGf9?=
 =?us-ascii?Q?GwiJwR2stwNBcuVOz77iRzaAA2z/1R1BU+RVkK+fdPVDtiyxjBqSPocSzVNO?=
 =?us-ascii?Q?/n9sBZEr2KWdFi/ESI1MKRU5iGw4jPs6ImJTytjfaZ+ARY0PzQt2k+8a3iTB?=
 =?us-ascii?Q?VY8tFnaofeybXgJ2VFdxVBmKicJlfdiE1budbezangn/qqZpxLFMf8VbBmof?=
 =?us-ascii?Q?0xLx8Mim/+RQdMusRy+8M7LGoddgwqAgN4pShPmLrVWN100720OAqYpUNZUt?=
 =?us-ascii?Q?IVr96sRUzkTfi0m9Gf3+pJrLsSowTUg/h0b6W6FunxP8WoRSiSEeNu/65FWM?=
 =?us-ascii?Q?PbQi0thy8SGr4NA/0NjpBDfSOgaaApjm+lcEir9KNEE5T+xFH0WLhkW5kbVV?=
 =?us-ascii?Q?GaJL0vdEjr4OYNixHEN5S85AWDbduXtWcvxdhRgiRkA+l519x2pwMoFZMDhh?=
 =?us-ascii?Q?gwezFEXizO+zEEQO81U1BrQr/m67tBneVD0kAe0PMFZgBZP/785mK9dJ7b2Z?=
 =?us-ascii?Q?QirZE2nRf7+00LE2svnDsN0bqqNvJqoCvObDInhatcyb+fRyDJRCVn8Y1cxd?=
 =?us-ascii?Q?VYkqYmUQMWM4dyCgTylCz9X4c2ujHKYL1o8BY9MTOf5y475GyC0YTNeTN1tj?=
 =?us-ascii?Q?jHwjqS3AbZufzjk8vd0Vi2uZoL8em1OiY/dMD7dfeyj6o82LyuzANfRO9V3E?=
 =?us-ascii?Q?xKqfJslFjhBlXsKNrvtM2JzKptaRa4McFkylcgMMFSXY9kHwe8Fva9XZzugI?=
 =?us-ascii?Q?qZ/Gag7IZ+YTbgjDC/TKWeNJc9S50XJ+uqQTgMe4mRhY0rOF+QTxK1rE/6R0?=
 =?us-ascii?Q?03EXQWb2l/NsJDBnGVNPJ6iRYv5J4Yxej0dM8Y6ZqWqAoyM8RwmOkgIdQMvf?=
 =?us-ascii?Q?JHq5Ybuf94BHy6HThVjU2JPjQOrZLKJUcPCP7ywNn7mK0+P4fDeyllW8RIN8?=
 =?us-ascii?Q?SoANRa1NtISdhGPrP9YsAObvuxFYZbYbiBDgIhY/3oKRA98mJg7cHaE1jRIa?=
 =?us-ascii?Q?yhn8apw+F+QuDhehjP7zM4X+6C/7mJJVzriWKrtjgxTPB+x7TF62q5xYHXwy?=
 =?us-ascii?Q?CyM5dFIxz+i8NT2Hkr2Mu2b4WdZYa82FozdnMHeLc/muGpv530lJKjeAEzSv?=
 =?us-ascii?Q?a+x+BGeukCiLg1s67bYiSFzmpp6jlydbzZ3Hu9XnNHnHM55EfOudxl/SnkQb?=
 =?us-ascii?Q?DqISzH8kg4UtRE3lgDlkxdpF27T0F2jX7fjc0k1xUrKvkqiuz+xSTX6ZYGB9?=
 =?us-ascii?Q?UJvjjsCl6SIpUIUDEsS3a0GzW3A7Wce9KqcNzLTCxeD8r+vQWAQ/SPJsduiS?=
 =?us-ascii?Q?hDHXd5/c+U9wAoVAyHo+LFaklLZxHMaqD8AeawDxS1kOyFCF2T8GUNcoeeIB?=
 =?us-ascii?Q?Ht+/LnendVzRoWTINdw61i5ouQi5fDkKl2PI2i3hILf0FPtkP359EuxYa2DQ?=
 =?us-ascii?Q?eEBrDz2QNkjrCR7dOCaLrAan10SjnvBNRsPaDS5r1/R8nLmfk/mtgBG7zt6x?=
 =?us-ascii?Q?tCArvc6jfab2Vvtli97tx+k6Ta0VOyWzGTABbpMWd5rXBIN1XZXjOQ50cLqr?=
 =?us-ascii?Q?imAjV2pS/qfiYc3l47iPEMhzFV39wjt8YNV50tXtAj/AWnE9epGhnDsUqu4T?=
 =?us-ascii?Q?62UNRc7Yqg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e7ff2522-6099-472b-64cd-08df50294a66
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 04:03:58.2794
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uAc5P09do2eAIEYEq45u/5S64EBy0ULBidBw8v3ETYNV2RFaBG2ksakAMky4nZk3bkckm+1eBh5pJeV5OxEXTg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5998

On 2026-11-29 at 21:06 +1100, "David Hildenbrand (Arm)" <david@kernel.org> wrote...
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

Ouch.

> Let's fix it by not collecting secretmem folios in migrate_vma_setup(),
> just like GUP refuses them.

Sounds good, but I think we should actually do that in migrate_vma_setup() not
migrate_vma_collect_pmd().

> This has low urgency, as it requires a driver to migrate secretmem to
> device memory.
> 
> Fixes: 1507f51255c9 ("mm: introduce memfd_secret system call to create "secret" memory areas")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust description and comment ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/migrate_device.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> index a953e7acbea61..4d1b2067b60aa 100644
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
> @@ -244,6 +245,13 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
>  	struct folio *fault_folio;
>  	pte_t *ptep;
>  
> +	/*
> +	 * secretmem folios have no directmap and drivers are not aware of
> +	 * that; don't collect them, just like GUP refuses them.
> +	 */
> +	if (vma_is_secretmem(vma))
> +		return migrate_vma_collect_skip(start, end, walk);
> +

Ie. I think this should be in migrate_vma_setup(), as there is already a
nice long list of things we don't support migrating there. It serves as nice
documentation when trying to debug "why on earth did my driver refuse to migrate
this thing".

 - Alistair

>  again:
>  	/* The fault page is in another folio once its folio has been split */
>  	fault_folio = migrate->fault_page ?
> 
> -- 
> 2.56.1
> 
