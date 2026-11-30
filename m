Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796058749;
	b=iLul1/OvYtdSCl7g7FZp14d13bHx0b8F/nmliU5gv/JrRRIqTgnG/HKDGkBmwmcviFvd
	 01SALLeX5+WCP/U5ehs+zcyUSDQqLecrJ7V7HOLv97nKRx6E5Gvv7lf06WbxTvxYInnEa
	 5R7SghXReGVg2ac3QTVfrJw7T7ewtj6NFjkC0vpHnQ7ASlldUSdyRZZ0ukVWefQT1Yh/1
	 5+rgezyoEXizFarAc7qJMRtliDfZzfyhcKx6CHdO3An4J7LH3fMw/3oymUNr3A5Ntnjj/
	 CEnBszE3ppVDwiKPqdrcPBUucYjweJiScQ6Vaypi7w0qOApO3tbdUDflGPIaefFKjBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058749;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:To:From:
	 Subject:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=FO2uvNuqCO15xZEuaoisqtMSCuK0mCeY1sp98yDTM1c=;
	b=dt4LRGHjYF5PffHTH61BOSHwwOCp7EkhJHBKeyxyMUdSbVoYOcban3ksms+Ch3p5XN5n
	 ryx9yrelxlAUdiCPX4+CiW7O8YYyqF9/c5B3zKjQRteIDqS3s4g7xBHJigsRRHmYyQb/m
	 hBxcsItEDfejmiFsN92v+86C1gJfL7DH0ktPv2jSEPXWrMbND1a9+hj0HI6k21UEwISi1
	 Kz67qi0WAWN4ri4lxLQH2KK4g8pnF2p1sbBkefbHe3tWOem8Q4E7kBFCVZnv18l2XaxHy
	 OFBDenLRcr/bwR1Lwl+dGOxeiVShxyKf4lSPBqobhMjXXuxJuoPKEY2muBiFXJWv6wQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bQrxQLpz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.67
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013067.outbound.protection.outlook.com [40.93.196.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3AF5606A320;
	Mon, 30 Nov 2026 17:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3AF5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bQrxQLpz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T9aNOL03JV1cpIA0w0YXpVjmNCJYBUw9yDro6GC5NbCkrTA1g3upmBnl4p37z4rznHkDlQAMp2MGyP0xf1OXjMeMvIogpqNz3Cmrb6872rroQXxCscBrgneZ6jeCXNInsxoW2YhsYXGyTIkPRoRHVvqQtVLJp1si5tR3Vanv47J0CI38fJG+ROcJ7fZJCzuDbraROyZYfOLCssU6NoxHBa8rStKLJoTBOgacm/TR51PP0WvxgQEwtZCX15iK0YKJHNfEc6H0Y7eoLHgD3lVjM3bFy4StKWC/YYrfs3vg5x3PeEvQIPN3LMHNqAX+yLmwaarnws0IVvws7Nv425V9Gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FO2uvNuqCO15xZEuaoisqtMSCuK0mCeY1sp98yDTM1c=;
 b=SKb6fC775N7M7d2ZIfHAt1YxnzmnRHXEmhW3IPJvrONeylKbo8xLnU9fLhvjUSfyK9SfephKkVxwJvNgSkDxOT52XyJSQXy0hngVP3Yt6JFVHNJnmQ1zRkGn1ZC/H52XDOCp2BkFohLWsJRrcj5uqL9XrrJmb+CBmH3hGoqlfVgq6R0akwyXdbCQfozq1s7kG0WGDY95C29k4SIMyN4YEtscti3v/xs6lmLL0+dYgiBydHrePntm4Hb9RtsL0BlADJr5OXvSO6kAJ/ul/qhMONVPU14karhSVMg9B9x0vrFz0W77rfP9LDmCJEgYGFLaYKCcXtswNUXGp8sUM02bRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FO2uvNuqCO15xZEuaoisqtMSCuK0mCeY1sp98yDTM1c=;
 b=bQrxQLpz959VmMBwFi3NInG3Qu/pmDuviVnE3bmtIByFoEPekkxG/6E+aiREJ5yRvZZKuX0FsjVFIgpj07kXt3B9OP43Z53l438k9cFqrgHe0pWsTuE64u+6AEfk7MV8Tqrlk79D+bLxORO/dz5OFn0mVl+LqkG9FNPVqghrt/PNaZ66Bh8VJDbstdDSYmfp/jc3gJ5Meix0xvsky92JlxJZZg9EaNbtnxTBj40H8ySkODlpN+Vqq20BJzobRkYnvl9KD0BF7YgAII8rnS18TuGRQUx0UsK8TmKkJE1lplLmHjFLgJH8u9YLEVDzgy3qohyAsydp18pT7jZ0ebheeQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by IA1PR12MB6532.namprd12.prod.outlook.com (2603:10b6:208:3a3::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Mon, 30 Nov
 2026 17:12:15 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 17:12:14 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 12:12:10 -0500
Message-Id: <DN8POM5PSWBH.2W7B5GYSZVE1T@nvidia.com>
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
Subject: Re: [PATCH 11/32] mm/khugepaged: store new folio before adding it
 to LRU
X-Mailer: aerc 0.22.0
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-11-f66094116801@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-11-f66094116801@kernel.org>
X-ClientProxiedBy: YQBPR01CA0145.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:7e::6) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|IA1PR12MB6532:EE_
X-MS-Office365-Filtering-Correlation-Id: 8b10f858-8f3e-4907-9eae-08df4f051475
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|921020|10067099003|56012099006|261102123227099003|261026121527099003|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|18002099003|22082099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	7fiqlhzAB47kRzFIb0m3ZI/zA/dZhhLsbl1I0CTm1v1smihzhDHTkPSU5RvVyDJb+136I/rp6+eU6KjFTNBx9dA5PmBQdb0g9fFt7TeSx90JWCQ6SvIFaphWJg2I0ijM86QpxH73KvmXXe2yfjLGaVRG0z5nJSOQPW9GkYKBcJFQ6i2P4K50fqpFRvxwr+NT5c+e35QGkwTl3GtqWmKsgJin0aFgnMj0a+95QG3uXSPo3SEPuIDzXAYKonQE1LOamvdN2ydeTF0sFyES3uTcTnG5B54cSsXk6gWnRpMNcJFgo/LozaVyq/uurCcAipYKz+Y4d/TShS/gKJsc7JS+aj0kjJYipfdDt8VnvAhpJdiCX4OwG3diILh7YuE9X7FFjQJKnXDCczq8sRpbIn2Iyb8LJeNbgfLuW9mbj/7HmyPYBbYhgRVPTENw6YNT0V0Ha7mv4Y92s1NwK5ldk0MJysVbhOafALWe/dSHFMMgt5bH3y4bcGQiU/TcqIsCXKzlCgTNK080dbhiIfcdyXXPEcUmCAvoExSEx/OWVxVeqeqOrnDL/X7xUNZUFDpESMMwK6NBQwuxhWJzzbZRtwTuj8LL85ro2eKBR7sPvvd7TDIe3AuuyOijCbEB0XSYf3KsfIRjmFrrCxHgCRLjohCPga+ULBM9TSHya6p3L1l9yaMjwVBxpPknphUfey80C4pA/4c6N6KOh8Rp3HtId43UOg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(921020)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NlgwcWcrYW53YmtNVzF3YW1KZUpvNldwWHRpOVVPUlI0YmZEcWpSYlQ2K2wy?=
 =?utf-8?B?SE1PdmVZZm51REh5Uno1S0ZwckxQc0UrWWhzb1NnZVFidUxJV0xjMlFtS3pL?=
 =?utf-8?B?NnJKSmNUNCtFZ0hHYVRrWngwK3cycUk1YjFaZkU2bTFyQXYxcXBxL1Myb2RB?=
 =?utf-8?B?aHVaeG1uOEd3aVY1RkcvNVBTQklGaGxTNndmRE9NVVN4V1NTTFNZK0JRUzZj?=
 =?utf-8?B?bDBtVDYwYnFybEcrM1V0M0I4Znk3cGk5Q29lTlVhazBwNHRWMEpCWTROZjVR?=
 =?utf-8?B?d24xYjB1M1JPMWFJTEZ0Qk45VEZiekdmT2hOekthNVc5Q2t5Z2lWa1E3SkQ1?=
 =?utf-8?B?Y2x0VTkrNCtJTVVXeXZHWmtNMmVjM1lJSE1PL25jTzNqdGMvQ0ZJYUp2eWZJ?=
 =?utf-8?B?aU14OFVYbUVzQWk1eFZ4cUVsQzBySFlFYUY5cVdBekt0TVVDMngyUlkvOWVw?=
 =?utf-8?B?SzV2QlY3L3U4RXRCQi9xck5neG55akxxL3IrbWVSYW9VM2VRK2k3NmtIczFZ?=
 =?utf-8?B?MmVad1V5UHlEMndRS0V0TTFyMGNEZjIzYzdyWjlDWWt2aWJrNGdFOHdta2dj?=
 =?utf-8?B?TUlZc2tPTjlaTk9XamdRVU1TeFNoaUhjaWowYUR4Um1TcGNhRFBXS2NNUGxa?=
 =?utf-8?B?ckg4c1NkcnkvOHRTTEJmckhnYkNsQmFONUZreStxbU8vRXZYb3dzdVRNWlcr?=
 =?utf-8?B?NXR1R013Qk02QnVRd0FwZE00OW5VUmtzSG1nM0lscjlMMmtvWlRHckxJQnk0?=
 =?utf-8?B?QjllcW1XbXhzMHlITFljOHVnNWxZMjlMbXJoZit1VUcrcnBoZS9IUmFLSG5t?=
 =?utf-8?B?clN4aDhkcHRBSmYyandMQ2htM0pWU1h5Mi9zUGM0REdpWDRQTU5RNWwzYjZ5?=
 =?utf-8?B?elhjRlV0NWxmZVRGbENvcDhGNWFneGhuK0h4ME9XdUE4K2JnNXhoN2IySnBi?=
 =?utf-8?B?MmNHRjRKMHBBNEh1MUErNEtLaEs2cVFQNnBpQ1lnUTdUVFUvTTZXVHRkbDNF?=
 =?utf-8?B?djlNejgrSk9NR1RNRE8zZWJiUlN4dDZaMVFaRXR6MmFiQ015VXFkUzZMZ2Jz?=
 =?utf-8?B?RFV6OFRwKzhpWmhCSW9LTVo2U09hT3FSRmxlUFVTNE5lelFJNVlEaVh1Vk5J?=
 =?utf-8?B?K1phcHo1TmM5MGRkWExrS0hjOVUwSVRUd2pzeWlqQWtsbXRTbXoxcjFuYWNH?=
 =?utf-8?B?cHNQZ2dTRGM2MG8yOC9HcVNEVmdTWi9NOE1HQWp3aTdsMDFXVTkyN0FNUzJ1?=
 =?utf-8?B?eG5rWjE0WlpnaFJBYWkxL2ZEYVFRZnJCalNxalVrUVR1cEdYMFJtdGtsSEJX?=
 =?utf-8?B?NlVvYUxYclM3NWtLaUJwNEVJY0lHaXAvYW54ZzFsdzA0NTkvei9LdDVSMEhw?=
 =?utf-8?B?dDV6U01WUlg0VHNBeUZleURVZXMrN0RiUzhncW5sejFTU3ZTSTdSQjhqR1k3?=
 =?utf-8?B?RzlKWFdFanppR1Y2cGpWRGFmK3N3TE9vNUdCQWZKVDdjK2IyZDRkM0toT0Y5?=
 =?utf-8?B?d2lJc0pxWW9ZTm1zNmVFUFJxVEhxQk5sTlNWK2pOV203QjN5VEgxSmNjNWkv?=
 =?utf-8?B?NHd5QU92dEtjblpKYVN1MFlBNFUzK0lNU2dLUGplMVZqOEV4dEMvWVZpZXVP?=
 =?utf-8?B?STAyYnl0VTRMOGM4NmxSNmlBSW1FZ2xVV1dDWWkxZzAzcnl3UHB6elkxOHVL?=
 =?utf-8?B?Q2RvVmgzdmx2WGRVOWM4b3NVK29Gd1BsY1pFakQxUFRvclNkTVpBbG5aMXI4?=
 =?utf-8?B?MDJSK2poU0kweVJiY2pRV1ZrdWM4RGVmMy8xbWlVTEcyOGFTWHNtOXJSTVYz?=
 =?utf-8?B?UzBkTjdYUVV4aEcwOTJmb0x1NUNQcmxMMjF3dmo2WTgvYWlVY3g0Vk1lN2x4?=
 =?utf-8?B?a2Q2b3NDZ08xM2tWMFM5SFVXWnVTNE45NlpFY2JTZSsrNDZGRlV4ZW9rWUFv?=
 =?utf-8?B?Znk3ZFV2Y2lSZ2dEM05RMlVZbTQzcjUwbkcxdVhuSGRQYlc2RVJRTWg1Nzda?=
 =?utf-8?B?eCtIaFplUUM2dTduNlpCUzI5K21IUnVpTUhmWHA5UVllcm9WcTdmekg3TnB0?=
 =?utf-8?B?dTIyUFR4a3RVeWJlMk9lV1dYSHdNbE4wZGVJT0VyVEU2cGhZdWRwTzdFQ1Zl?=
 =?utf-8?B?MVFScGhMTm94ZnRCOHZYVVZHRUVKOEJ3QUJvOHlWNEpaczB1MzQydDlNU2xy?=
 =?utf-8?B?MGRkKzBOMzVvaGN6MGxicUFZZ0I5cWtEVXVIUzdqRVVRbG9qRWo0c2ZTMkNz?=
 =?utf-8?B?SzBUVDZHZU5saDYxUkcrOFlDS0hocExqMDEvM1Q1cnlhSC9jdjFVcEUreW1F?=
 =?utf-8?Q?CMKZdqnKzwdF5fKgwy?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b10f858-8f3e-4907-9eae-08df4f051475
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:12:14.7968
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZgdHLZ/AEELatMm6YPUHqvLsKyP7TNob3h24DYsezGoAfg2qKWJwRWl78b2hCWXv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6532

On Sun Nov 29, 2026 at 5:06 AM EST, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
>
> collapse_file() adds the new folio to the LRU before adding it to the
> page cache. If SHM_LOCKed, the folio will be added to the unevictable
> LRU. A concurrent SHM_UNLOCK walks the page cache to make all folios
> evictable again, and can miss the new folio:
>
>     collapse_file()                  SHM_UNLOCK
>     =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D                  =3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D
>     folio_add_lru(new_folio)
>       /* unevictable */
>                                      shmem_unlock_mapping()
>                                        /* misses new_folio */
>     xas_store(&xas, new_folio)
>
> Consequently, if SHM_UNLOCK races with a collapse in a SHM_LOCKed SysV
> shared memory segment, the new folio can get stranded on the unevictable
> LRU.
>
> Let's improve it by adding the new folio to the LRU only after adding it
> to the page cache.
>
> There is a more fundamental race that must be sorted out to fix this
> completely: check_move_unevictable_folios() skips folios that are not on
> the LRU without taking the lruvec lock, while lru_add() checks evictabili=
ty
> before marking the folio as being on the LRU. That affects all folios tha=
t
> are added to the LRU, and requires a more generic fix.
>
> This has low urgency, as it only strands a folio on the unevictable LRU.
> No need to CC stable.
>
> Fixes: a2e17cc2efc7 ("mm/khugepaged: maintain page cache uptodate flag")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify description and comment ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/khugepaged.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>

Makes sense.

Reviewed-by: Zi Yan <ziy@nvidia.com>



--=20
Best Regards,
Yan, Zi

