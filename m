Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796058237;
	b=Qqj5Sxpqs7I5hG0mB8KmWeOMPqv/fHfII1is+mx2BKmRpLljdIGTzpcWgUFKb0ypebRe
	 pdBhMygT1fMnFRDtS1utNexXoWfLXyStXZPCGGWhoc4TEJJK8avKZtQ+WCvGPj9dgNSGv
	 Q/VLFGbU9roLnCqkIbmsQ7J9JVcvuJb8Er9Jc8gkm+6LzLndYEd9e7nNsBPAH5zuBfjis
	 SHEhQn8JvcobTOwgZExjjKeHcdimHjaF81vBAWpX347ptNRkr8GNo6yx2Jcly5QcNKBOZ
	 zcD85w/04BJlYXazotoBYEizm0ENw1rPzAXC4ENvucWtCu5yAQYJs+iOyO9qPNZsObQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058237;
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
	bh=VKh+paOZffLrp8dKwfFF2F5fUCYiLBeVZrGYvllMMRI=;
	b=Q2f3FocWj3oSPwNaY4A0IOhCXmOPj1qMsvfKXy7ti6rfyzFXz1OPkH1vlmV4MGEJaSjd
	 lFKYFUUaKntXRTgAPmMy1uUuUX3k92cGSX+yYfGUHJ1DKmCjtyY/2rfmRtaoSJnG2QKYp
	 3Ho0KALNcFSMaBxuWoGws9JPaL1FwynSl0Zl+7IxO2AjKndozkQt1cAlUOdnmOHk5foTR
	 QFYqkSjpEhUugWO/2InPrwIiFBjX6bQX26qVQKKnNIUsBl+OquAd+S05Ngb/drTK1VqMa
	 oTR9WuxSJoIV7Pf2blq2+LKIFBsBp0xPNA3YRh3bVsV/BwUIexBRstJGrLKxD7bMmdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=a37wWnNx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.0
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012000.outbound.protection.outlook.com [52.101.48.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 741EF606A31C;
	Mon, 30 Nov 2026 17:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 741EF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=a37wWnNx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gyU9AHJ4g/rBeV2vaurbRILg9b1Yj3xmd8OsDZj84/rNBOuY2fw/HSBYQEBcenkZBululfxpfyJLG2EyHqsokLZ8aVhDCVH5Pg85D2nti7E1FiMX6lBXhrUn/GOGv7BbrfdYdMzZd1O1NkZsNfHs5u5n54N2QPgg0HJyDL3jJpfeglLvctsRfy6mcIge4zZqzyYjI2crwYEPY6iaReqp3ErpA261yGxDg8SLp6Bt9ijPWyElKjvZW+4BekzoLpLQXRHeDEm72gHfA49FH5IxwNGHtoZ2C+f7FDzgEnf3AMFa6kJLD+V8plsZzzNbloBPRT1VOeQcI62cN99NI2h2Ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VKh+paOZffLrp8dKwfFF2F5fUCYiLBeVZrGYvllMMRI=;
 b=lP0Ctus4pM1hjzFNr0CbClMD45ma0vIHP4JHXNryM2yDVmWDCT+6/KnAcj+vk8VlutsBQh8WMCIdBz9YT28NhIgYGq+BoQAihrWKWKVhstmx8YmhMvmDjsY9RbHZNCZwHKXsjDyInl2KHXl7vm+nHP9vc94xfXYHb9siMFjzfkDuOcinxQIntmQXJQh/aSa3If+1xT9YDpUuuqk6GiVvcALLq0v4mvQvv2OFZJZbY4uwTEkvkwNkaLDAsbbGRCCApP8tbqc+Wl4X8Mpu0OmCSwOv9i98dw6Vl03KkFT6oXJPntyUdYuUOssaTOaH5/+n3P5gotosWLtHJUQpCqCQ8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VKh+paOZffLrp8dKwfFF2F5fUCYiLBeVZrGYvllMMRI=;
 b=a37wWnNxRWybB1637EJO3WseD0JyTWTlIxMob4bGLuhYvT8uZVLhtmhQqSeT9p+3E8OCq76M6Fk5pQjMJsP7NPM5jgdsz6jEdewzjgiygyZ1e/1h/HNI2BnNmTv7lzLWhHwJ0wOZ/YXgM+r5gDCVb4ht0J3Py1wbQtstgM5yhae6OzJwT8w9rAFWZrbR0lA+EsfGXZO35ojnH2bc0Vs061DnSo4BnDMmCK3D/+ygyWTRpAi1LyImJvucmFiiGAZrrByM/pFEwJfYozUfF4YH/rV0Ew2IVZ9zy1EomMkDGvKqKzDefMEu8EmQXSgJ45iAYTedI81KyPB5wV9OPJYmIA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by CH3PR12MB9145.namprd12.prod.outlook.com (2603:10b6:610:19b::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Mon, 30 Nov
 2026 17:02:19 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 17:02:19 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 12:02:13 -0500
Message-Id: <DN8PH04Y0AZC.3FCACQ8TDNAUX@nvidia.com>
Cc: <linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-cxl@vger.kernel.org>,
 <linux-rt-devel@lists.linux.dev>, "SJ Park" <sj@kernel.org>, "Chris Mason"
 <mason@kernel.org>, <stable@vger.kernel.org>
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
Subject: Re: [PATCH 08/32] mm/khugepaged: flush file after unlocking folios
 in collapse_file()
X-Mailer: aerc 0.22.0
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-8-f66094116801@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-8-f66094116801@kernel.org>
X-ClientProxiedBy: CH5P220CA0007.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:610:1ef::13) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|CH3PR12MB9145:EE_
X-MS-Office365-Filtering-Correlation-Id: a1ff3c3b-c20b-43d5-f254-08df4f03b159
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|7416014|376014|366016|18002099003|22082099003|921020|11063799006|56012099006|261022105027099003|261028144727099003|4143699003|261026140227099003|261102123227099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	pJE0geT38bUwJr065a2tUP6NWSihmNjCCE1Mbhf2IL4cm/BMaGJ/rwe23+mqL2k2mZLcZ+4W1myQluS1WHpmfyIbb5REjEqKsW1O/dWY7BZlZTfgdDt4b+AUiwmmWfhOT7MPyliBtVTyvbWForwAB6+SIWgEQhqAlBaWX7PgA/MVJP9AuTwJ5rObBFBrHPl3L2OV05InBRpOydryDN9SCDVMZWghsF3Qgk9S8DaYDejSGmuh4I82t5X7vHcmdqkbcePgk/y63O5dFwBf58Z07vegSH763kVlL/q4EryyLsqVaADj2NwjJPd1uNWriQpSn9xbvrSSpWpyQRpBFza60DBCSPckprmSFcGuUAJp9i+54iHP+4wmJnlz1B1/vYDHBC4bakjT0BthbM8g8WbJL9f830fNTIJeWmU6IIqJHv4441DnZ6EAIy32jjAb2twnZXIiGBin2IQJZKG2arNMuYBupdJZFVjwHVvil8Ob5ArjU1zgB48Fb8z5SA2TQZDxWqoSOnoN8Y10aHY3Z1qJXThZQ+4G/rZzWxitdNipJSmF+X7W3lKwEjU1RD2OjLYiTGid1ae6ezNOLprB2Zso0YK8er/8pF+VAMtwvjCOb61bnNAr/NyUi8FqphAVBWEX4qb+PPr4E4/zxTD+SZBqlZSPLLnuv6lJLbEqBmg1d3Rv+kjLJpws7j0AEIwxkN6y9Wzmd/iEvzeJmvwEbWtVPQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(7416014)(376014)(366016)(18002099003)(22082099003)(921020)(11063799006)(56012099006)(261022105027099003)(261028144727099003)(4143699003)(261026140227099003)(261102123227099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZlpUR2Y3Y0R3eFlVRGNUQW05NVI0RHEzc3N6R3I2enBmbXdMSGk2RVIyVjQ2?=
 =?utf-8?B?Z3paQmRRMndPSGZxSHYxUityNWdRUURXeWlzZCs3QmFWaDlkcXNlK2d1NUhU?=
 =?utf-8?B?aFY2czY5YlE3bTU3ZnBOWEFPZE1aQW45bU5KSWsvWEVUd2hKUVpHK0hQUVoz?=
 =?utf-8?B?ek9sazY1VytuMHREaFBnd1YySStsNkVyVHJHaWNVbDJIQzRmMlZIaVM3aVFE?=
 =?utf-8?B?R1ZSdTVURndiSG9VMDR0Y0kvOTY2U1NSMFBZMENSR25uREZpV0RiRnY3QUJi?=
 =?utf-8?B?UEttMW1Ud1NFNWtIbTB0VzRrOHAwVmpjQ3R1QzJlUTNWLzNBbFVPRUNHNEZw?=
 =?utf-8?B?VXp6VXk0Nmpka2d1RGw2THpIemN2Ni9URjRtM3R2NnRicU5YWURLakQyVFp4?=
 =?utf-8?B?UkRwc1ZIOFRQd1RBLy9BeE5DQloxZHgzNGozODhNU0xVaXVWK3lqcFlrTmVh?=
 =?utf-8?B?U1h1b2FZaGozMFBwbWRWTTFIU2lhR3cyWjlXbmk4RFU0amY5SGJoMWgxdGM5?=
 =?utf-8?B?cHF2dGdGcEZvUUJkbEFSd2dQNnNybWQzUWI2TFdhNGphaldxRGxQRVBJckYy?=
 =?utf-8?B?dS9yOGFudHdvR242Zkk4cG15VnF1UW1IRnhIcGFnc0c1ZWhQYXdndEw4aDIv?=
 =?utf-8?B?VjVsaVRjeXp2M01JQktMSmlhS0ptQUM1VjNOZFBoUms0RDd4WkFvSFI1M1FN?=
 =?utf-8?B?Vzh2ZEpXRWdOeWQ0MFVSMENGb0RCbHYwVWRUWFpSMTJKZ1k5OElOTG4xdW03?=
 =?utf-8?B?dHZKQ0pXOFREUitqZ0RrczYwTlFEbk1DRlpXdExNdVp3K1d4OExZbW1hOWtj?=
 =?utf-8?B?NWd1dlhnUXBZRXNtZzNiNjJwQlV3OGIzZXNZTUZQYms2czV3RUpFSWRFRGZp?=
 =?utf-8?B?Y2VtTXhxOGxJWmpJWmFRRm1NRjYxL1V4V0dQd05iN2IvMnJpZ3FycjVWYnZr?=
 =?utf-8?B?bmN1VCtZWTRSU2E1aHpQaGVJdTJTdFlGZVFwODR4Vk9BWEY0UE5MTEZVZzMr?=
 =?utf-8?B?dzFYVGhhTTNmc0x4WExrZ044RUJxMkxpM3k4MVN1YlBnOWYxbzVZYlZLRWtJ?=
 =?utf-8?B?Y1V5ZGs2RVlRV1JXdHQxd0xrYkJvWWlNK0E0RzBJT003d3hQbzJBQnRlcUVM?=
 =?utf-8?B?L0pHYXF3ajVmakJsUWRTcFFETGovVFR2L0xUeFRFN2Z2M2N1ZjFaeFFMa1hC?=
 =?utf-8?B?V3JvODFjUFBxS2RYdlA3OGgwWFVrdXdKVUFTTitWcEtpN1RHR1Z6MW9icm9K?=
 =?utf-8?B?OU5Pc0JseVFPWG5rcXgrK08zRCtSUGdJZzdleWIwU3RhSS9LMHBnQ29STjZE?=
 =?utf-8?B?T2ZiQTZ5Y0FWQXpCYjhVTjhHRUtubjZmaFQyT3NVanFUbHkzUWM3Z2p2RW4v?=
 =?utf-8?B?US9lOTRiSEJzNjQwZXVrUVNqaStXeE8rT3lwdi9rMUlURWlzdGQ5ZG92THAx?=
 =?utf-8?B?SHN1RklQNDArVkp1UnRNN2JyNVpVMDZCUVBaTEhEMW5MaEZJZU9GR2FudnRk?=
 =?utf-8?B?MGsraXJLR2VtcDFweFo1M3JmL0JnTXRiZW5CQWJmK2h1Z2pYVDRwczdBbUVU?=
 =?utf-8?B?TjF6WVBFU2pvUE13NW5tWStmUGl3dysvNjhCTi93NXJzRzZneG4yYzJ1VUgx?=
 =?utf-8?B?OHBOeW9yWGpxUkNnSUF2T29oM1dHVzZGYUh4MjJyMTBKbWxrcnRET0p5SFBK?=
 =?utf-8?B?b0JBeG16aVA0ZTgvdlk1T0ZzVWd5cDAxUmpVNWtlUmFvazVndm5oY3dvSFkv?=
 =?utf-8?B?VncxeUkrZjh6aEIxZmdONlRXbVJVbTlSbVlTSjgvMElxTnA5Y0xlRzdiUUFJ?=
 =?utf-8?B?cE1JQndHbUQ0UVpIS2RVRkdaVVFOaDZmRlBiOCtlM2Vyd043bkNLdVVOUmVR?=
 =?utf-8?B?Y2JmRTZlS2lBTHZmcGlyQTIxKzJQbXJvUHF0WlZaUHJybDBNYU9YVExhcFFo?=
 =?utf-8?B?VU5JTTcxRHBISkZPMjVuOE5mbGsra3hiS2VFQTVhNXk0VnN3WldIZGdlTWZl?=
 =?utf-8?B?MVlINTVQa01pa0hDMDF3K0ZrZkhYZWZLT3N4TndaVElBMTRoa0p0QW5aRkhY?=
 =?utf-8?B?NWtzRU8vc0FpSW83SjdUNlR3dCt5VzdWVlk0K2lFTEFkNU5VY05Ub0QwVHF0?=
 =?utf-8?B?R2pJVW9NMFNKS0paR0dEc1ViVHVzZDNXamdna21kL2JIdm00cnBzVEhBRko5?=
 =?utf-8?B?YjFXZkk5TlpCV1NHUkN0cVFoa0paV29OZHRId0g2NU5YL0t4MXpjQ3RGTjAx?=
 =?utf-8?B?WlhPZ25DSjREb1Q5bnBHNlVZOFRlSmlPczZ3eWxQdjVRU3NlM1QwUXpkbHNw?=
 =?utf-8?Q?sogZhvL5JqIpK3pf57?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a1ff3c3b-c20b-43d5-f254-08df4f03b159
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:02:19.0181
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MpX9zAgGwwGU2Wfn+a/5a8tE7egTpKYVgOOBjcLHoHq4DKa4htSRAaoQmtys8imP
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9145

On Sun Nov 29, 2026 at 5:06 AM EST, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
>
> collapse_file() calls filemap_flush() when it encounters a dirty folio in
> a file that is not open for writing. At that point, source folios earlier
> in the range are still locked. The writable-open check is racy: a writer
> can open the file after the check.
>
> On ext4, the flush may need a journal handle, while EXT4_IOC_MOVE_EXT
> takes a journal handle before locking folios, and a journal commit blocks
> new handles while waiting for existing handles to be released.
>
> Consequently, we can deadlock: collapse_file() waits for a handle, the
> commit waits for extent movement to finish, and extent movement waits for
> a source folio lock.
>
> Let's fix it by deferring filemap_flush() until rollback has unlocked all
> source folios.
>
> This has medium urgency, as it can deadlock ext4 in some scenarios.
>
> Fixes: 75f360696ce9 ("mm/thp: flush file for !is_shmem PageDirty() case i=
n collapse_file()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: rework code; simplify comments and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/khugepaged.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>

Makes sense.

Reviewed-by: Zi Yan <ziy@nvidia.com>



--=20
Best Regards,
Yan, Zi

