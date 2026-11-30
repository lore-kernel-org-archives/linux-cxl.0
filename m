Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796058846;
	b=YzwRqA02smtKy6CqiFqZre2Uq4ew3Gs9g5VSCuoYrXHbRdScCAsDnzd7Y4T+Dv8FnHMi
	 IxWYX6iRQ2k+mCyy/CO8OGZ1T3hK76IeNEzw4nx90TI2heC0f5NJ/WB8dd5eUAx3ubjb4
	 63fKpGA5TMdJqU6oJwoXfURsM5uaaqj4m8VIE4vd3ZHTOvijy+4Ue6Mi+I5WCUStur1Hx
	 g1LSfMLipKT/6XkWNFiW9Z403x6eck6r3MdPgb0MRSuzTpRyXyxXUA5Tb/5/8TXIgDnjw
	 48Jn5R0U3VOoDLt0agRXZsEx8rZl+ssIWglcc7ceDg+5Dwuzs4+10WkDEqZIUYmDyBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058846;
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
	bh=FJKYL0vExSZns7fTN/LqAupdHdhVQiujjbDv8O0WqCQ=;
	b=CfXhBb+ah0vgzF+nEj5NwbbKQUCHxYWqq5WNa9rV52Xz+lYCSgqNGLPlKWfIxrto0HcA
	 IBClxpEcLOEME3GWEXVr9RQ/yTwXhzEr2HC2KWU6Z5JLMglLdHvL8UYfCUYoxI07Z6dt1
	 STjj3rMB7m24RJwl4QXUYdoY94VcjBfWeHgpvcPmQwGq/5MuHpe4Cy+CDaFc2iUdEbPVN
	 udCFizUgqZt/fT4I6+0zvkoSEqYcCHVT8h9g9nfvE+nuVvCGKx5ngtJsJa0MAEQ1zHGpP
	 oO75YzpK/dFELMl16CBiZAnUTkJdStX0P9RrZBixNIYI7Y0LmrnAjyiHyZ4TWWjZHsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iDQK1JiJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.32
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012032.outbound.protection.outlook.com [52.101.43.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA0D606A31C;
	Mon, 30 Nov 2026 17:14:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AA0D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iDQK1JiJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ot3krHNAgV/EL25HT9i4jyngXm2zD8FZZA7I/vIXwJ/EhPjImRWzKKuH4+khmwiB5EDcM3LbUNyq8pfTNSWYIKBbVwjtS/XRv/TqQ32+kMEqbPuOm6IxEV27cgq2ZHPGNJt/g4nVBgN0YYLBb33DnzmkXoG7qcexKar11wlr+6nnhXy9AsqQCe43QLA9Kab0JpLU/LxiCSh0lSEsKrWBu0Tu2HyAkbcLEEadL4yN4yf8xsFcv1sluyMvDeK9pLwGWlc7EFkaJig69SabcNRH2rjKpSdW9ZEZimDJoeP9sc8OUqudQBVSdANNeLF5GrqjKueaCvbYI4GQcgElXRCl/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FJKYL0vExSZns7fTN/LqAupdHdhVQiujjbDv8O0WqCQ=;
 b=uLtuSGVUPB3xg3ZvJK0H2PqQJxqTW+tyVHNydk8HQaczm//NBy0lzwYKP/N0QttOVk+XDq47lWnwhta02M2bteticyBhfrIJJOYI5LeOYx6FH7OQ26QYG+yXlbWEXgyaJI8zaGCLNpuPS8CrQ51OB7UdW+eF59fYowbGdveFD3/s8t3pYckaCVHZo9ElYXpJJJtaRsJ59ItKOwlp44dKXBlwzxIirYeVdIw9cxUW646/iXRQ5sBZZgwVjZ7iXlYdIG2nlcNyX0Y53HkQy9t6mh3ANNGKLae81IGIAbbWhOxVjMiriKYlRJtn90TABjMS8jZMn6wTgEKGwKIHGahE7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FJKYL0vExSZns7fTN/LqAupdHdhVQiujjbDv8O0WqCQ=;
 b=iDQK1JiJnBArCygCjp3Pjv3zJywIhJSD7HxSoEnbXHOCpsQ5dJ12/5LADNAxBPhzkJd6GAjedwC8kiG0sm/K4sC6r6Nf71jlairwUhknOYyKhAHnCh2hV+C6qAXzm3m+uOQcgZhQn62uXFHENOl8S/EfoveuFPyJx4Il3VKK3MVgVHwGnxpuLbKM9Fol/RimdKo+AGmee8IQPZSkXamCUzI0Cp47HHO1AXuTU6kT5R+OWyeyDroPFlzHVVBJVmmODkAqXfRHX5MHcFaYsuQxNwMFbji1pEXY8ObnB3MwXTjqRZkIGhAHBtW0vFA0xeAsqx324N6cvQ3h6CH7ddHtSg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by CY5PR12MB6432.namprd12.prod.outlook.com (2603:10b6:930:38::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 17:13:52 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 17:13:50 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 12:13:45 -0500
Message-Id: <DN8PPTXFQE3T.14XLA9ISEGSJB@nvidia.com>
Subject: Re: [PATCH 13/32] mm/khugepaged: stop MADV_COLLAPSE on a fatal
 signal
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
 <20261129-fixes_core_3-v1-13-f66094116801@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-13-f66094116801@kernel.org>
X-ClientProxiedBy: YQBPR0101CA0074.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:4::7) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|CY5PR12MB6432:EE_
X-MS-Office365-Filtering-Correlation-Id: 4fb3efb3-e8c0-4122-bec5-08df4f054d58
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|921020|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261022075727099003|18002099003|22082099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	oNPWpllApSZys3XprV4n5L4A5axAUGBEKdq4/VIAMcRayH8noeB6rqyHZrLbVAPF0NlnnVxEzMJJwOl2P0YpVdGtrH9ZPopR68fik7iCw4uLDPrpuqe1BUgIJxm/St17U2GiF6tiipFNdbPk6DSGWg9Pwm5UjX/BdZ4W/rbVBlw+OTV7HkDDQF4VtXgDITPL2AOXtwHyPhbp9pu9CZ6ATLP7DIOXIaZB4b9cwxXN6WAGdsajX6AzlVqdX09TUhBXtdzFeNuWtVZYOr7Cg5eJ2fucqNU+k4epRvDNOtr+Yq9bvCynoZehQSxmtjuLjw5AW1zw+S/LUz9CM/MAddlM7RToABDQC9YfAVi/BHt5tJYkN0NFAp1IMz4/VM7j7pptCmLGrE+xCk2mpoKGkzjKSe3MIHOK9ol79AVMd4Jd9oJLmVvORVNQJOMBipYmbrqv1endsnyQD0qDgQnoWo2zD5N86WlX85y/RSbJWWaMFUWaxYHuGiMkGEWjzvErynCW9WG1oeOHBMsXNIpZ4rvpmr49ohkyW2UA8FdUYV/jU69CtgWzRrHsdC1Zb5OlCcL4g4vquPCT2IH1eBuaJh/nv073XN2DgEasmXg0qxClGly/L3/CUvPjsuJlzDZksn0iLaL15DUU+9sHbWcnvtguwMpI8VSE+hHaQnaw2/tvXJw3BC3zKpbeParPhU1xUg6cH2VF/p2UJZs2lXjt6TZs5g==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(921020)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261022075727099003)(18002099003)(22082099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VEs4VGs2SVVoUW11UFBGcmJ0UUx6OW5FTE4vWFlUZnQyWEpJS05wYjRNcUdN?=
 =?utf-8?B?Ky9IUUJBRnJnRENPVXpNYWc4UUZwOSs2dFRNMGd5NnJnQ1ZEcWpFZGJJQUNp?=
 =?utf-8?B?bHVEU0Yycjl6THEwOGVZTHM1bGZVT1B0Wjdla3R1WDBHVFJ5OUdGT0xoYVdH?=
 =?utf-8?B?SjQ5a3RBa1FGQXNMTTlFRDNOSGtRc2tGR2hFQmk4djJFMVJkbGN5M0E3MGti?=
 =?utf-8?B?UnZCemdoVTNhZTBYMjk2SDE0d3d3U002TGJWVUpTRnNZeDU1ZkpqZzFaZ2No?=
 =?utf-8?B?K1NLdkRrVjB1T2paaVhkREJuY29yOVphYW1ybVVsdUZUZ1dHdkdLSHl5Z3Q0?=
 =?utf-8?B?WTBaNU1tZzErTHg3MlRFaE12OER5bVNFUlNWc3BNeEVzOThaeGtzSjR4RGV1?=
 =?utf-8?B?NGlmc1hHWTlBNytZenJ6amdBY2VNbzNXVFo5TnJDdnJ3UnJzbTBSTmMzWXp0?=
 =?utf-8?B?REJMNldHdG5MU1RubVg5V0tmR3VqK24wb0RkNjV0UFlpSmZqZ2lnOUVXWmln?=
 =?utf-8?B?UjNzRUJPWlp2QnlTaXc3ODJvMUY3NDFtSmZuOTA5UnlPbVNIODVGZE80QVpV?=
 =?utf-8?B?YjFCUEZ3RUw5M3pod3NzZkVQNURGK2FzM1lmdzlPeTFGbDRvWEQ5ZHBOK3ZM?=
 =?utf-8?B?N2dGc3VZblJybENSTG11QlhsRTdhelhTbkVodHVlcnVrZUpWZGxlSWpVOWx6?=
 =?utf-8?B?ZVZickpCMVFrMGF5elJKbm9WWG9kelc0NlRDbjJuMVZsZnZsWWp0YnN3SkRC?=
 =?utf-8?B?TmRXUVFNWHVQZHlpbFBZV1ZKY2F3TGpvWm03QmRGREVVb2pxQ1h5NUllTDh0?=
 =?utf-8?B?cjNEc1JXVFRycnNNeEltVU1PSVp1VVJoQ1VUWjl3ZVk0Uk1mU0I4REpRSmxR?=
 =?utf-8?B?TThrYVlHdGJKQngrRTgzRG1EcWxDTFF5WUNQSlRRbVhMdGUwQjdYd2FoT0l3?=
 =?utf-8?B?N01rTkJYSWN3YWJnN2JsTWNIQys1dW5ESXlrSnhqaVNZeXN1VjZxb2VROHJN?=
 =?utf-8?B?WDZPZ3J1ZGNkeW9Kc21FUWFIU1BwOHRJNmpWUzhCZmdnUlhDSUJpVG5oUmg2?=
 =?utf-8?B?d2ZZUlNOb09kRWFnWkFoVzU1Zmo0S1o1QkZZbHgyVjduOTdvY2pQc3o4UVdE?=
 =?utf-8?B?MVBTdlBmZWk0cmVNVDd5cGNkN2RkbDVOb0ZlMWVoT2RmRkMzK0tRajFLdS9J?=
 =?utf-8?B?OTM1eEcvc01aV0hFVkVLczIyQWVXWlJlYkp0bkl1b0oxZlNBWW92b2RWV3VW?=
 =?utf-8?B?M1BobVRscWV1UCt6TnVXVnN2d0ZDT1NUY1ptUHJBOTl0d0JBK0E4UGdGa2Yw?=
 =?utf-8?B?YnZIMUNsVlBqbnMwY0UraVMvYWFvV1hIR3pBdzhhWWdVcUY1S214ZFI3T2tj?=
 =?utf-8?B?bzNyQi9qU01zbjVXN0pFNXpnSW5LVStWN01zNlRyMVFkVVErN2hrUnArdGNN?=
 =?utf-8?B?Y0sxSDlMSTRTUi9odm1MNEdzZ0wrUWhlS3E5SDV3TEdRcVBNbGErdXlSbW1q?=
 =?utf-8?B?ZG1kSGdpZDZzUjlsWEVXQjR2cnRISXRIZmxCVEswMkNDRTY1NTN5dG55YlNT?=
 =?utf-8?B?QWhpWmZ4ejdrOTNHaWkrclFEWUVUaVU0REVYTm9reHlmekRvOHZLcWROYTFz?=
 =?utf-8?B?RlJGM2lMWFRKMkVEaUdYczN1d1FydEtRK29Ia2dWUnMrdGNHbDY0WGFNQ1lC?=
 =?utf-8?B?RXVHSnkrTTdQVG1pK0kvS3BrQWMxUWEvZjl1WVoyV1ZrWS9TS3JPOEdxS1lO?=
 =?utf-8?B?VmF2S0RycmFmZkFaVVJBNktuRmZ0UVFtZ1BMcWZmU1dNNGJ0YXFxZHhrRW01?=
 =?utf-8?B?cXBzSTlabFQ3c0MwQ1ROYlZvU0JKZkpPdjA0TVJZOVZzcjIxUUx2STNna3No?=
 =?utf-8?B?NmpiQzZMU3hyZXJTM283cXcybXlaVFZMSndReWxIZkZ2LzZIMUpRVjNwWG1N?=
 =?utf-8?B?Zk5xSmNFNkVrYjN4anVnclFIWFRteERUUExaeUNNaHZoQXNoY1N2Y3o4WmVs?=
 =?utf-8?B?TXpMMEJzVmVGQkxLaitheThhc3VqU210RTFiOFNKY2NyTmR2bVdyS1VBa2Zk?=
 =?utf-8?B?Yytrc3JhWjJYRXN0QlRtekIrcnU5S2FRRk5MVHFBUStvcDA5MCt0c29pU01C?=
 =?utf-8?B?TWM2djRtcFZVeEFkQnNkakJTVlVMOERxVnBYYy9HeDFMOHFZVmhIZkVTV0xn?=
 =?utf-8?B?RERmRnc5bmM3M0lNR3hnZ2FvYmVvY1RwZWNhanhiUXpBV05teEJ0T3R6Vkc4?=
 =?utf-8?B?bzZyOUYrcHZFajRzOFBRdi9NZ1RPSGZWTDIxVWZyaTVVQjlMTkp1VDdmUmsx?=
 =?utf-8?Q?NTclCHBKAWffZj1mJR?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4fb3efb3-e8c0-4122-bec5-08df4f054d58
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:13:50.2406
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: M19Ha7BJj95k8vGGNDOM3sNlflsG7tEss2/k+RFEccLQZJLRAq9VLOjvnky8hTbn
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6432

On Sun Nov 29, 2026 at 5:06 AM EST, David Hildenbrand (Arm) wrote:
> A task that gets a fatal signal during MADV_COLLAPSE keeps collapsing
> the rest of the range. Consequently, the exit of the task can be delayed
> for a while for a large range.
>
> Let's fix it by checking for a fatal signal before each PMD, simply
> breaking out of the loop. User space will never see the return value,
> so no need to return -EINTR.
>
> This has low urgency, as it only delays the exit of the task. No need to
> CC stable.
>
> Fixes: 7d8faaf15545 ("mm/madvise: introduce MADV_COLLAPSE sync hugepage c=
ollapse")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/khugepaged.c | 4 ++++
>  1 file changed, 4 insertions(+)
>

Makes sense.

Acked-by: Zi Yan <ziy@nvidia.com>

--=20
Best Regards,
Yan, Zi

