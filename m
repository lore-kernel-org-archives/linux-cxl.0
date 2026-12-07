Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669808;
	b=qetm9OWY5OVCmk1F5kpMS9v6JN/brLEIaOs7SEs1HMU0ErmT0yI5KzkfZTWxTKJ2dyK1
	 zPXfWBcFnCUhl5rnOcC+C/jnj1itbwjAzHFg8bw2Sxcsh3CNYv5V6wV7p8RR5dET+AG/r
	 cDNKHuYaJs6QpkVqGlMm7E2Ww/CICf3kLJWKTc4dVVNcaX75u8qvTygufMkp5Cmw7tGJC
	 n445GJecGPmHIGsue0P7XBY1xORXCSeRdkLHOY8D/UEUcYYwl4iTojL9FYlwI87izlpEr
	 jcoNglMUJq/EOlrYclauG2dM6WumQJY97dhbQRjTSmn/QiX2J+gzZjthcxCWT3OigWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669808;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=+xQ2hnTOS20jjz7LsFC0Qo5u5eetkmLyrI2FpiBQCno=;
	b=bPiyD78Vr0EN0vqAnbBkrjaRwtUrpY/ANjY3IRsu49qwnU2jV2tTfN+QpPW3KjDRRAsx
	 Xaa4X46aLL+SqDYm7XUBf6NFEZnso7gAW9DJEp7XibEdJhGeHHTzwiSvdgexnzIy+O1D5
	 lzATKjHAPaKf/QdKqfPN4TW9m0q2G9PEE3IVFwj4zmwpP8wcP/SyG4raSqy9jYo1MX2aS
	 sxB9KAx16ZzliHGg5C9PLjffm1dEJcTWSpNvIomclvoKwjrl5q9M7o4nEzJt2ltM7VNH9
	 GfHOgg9l1+8VJ4G7aJWZcVFSiUW37KXpmUHip7m4PwzQI5h4vKiKXwlNkFc0lUuT/SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QSGHUAqT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC6C606A336
	for <linux-cxl@vger.kernel.org>; Mon,  7 Dec 2026 18:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QSGHUAqT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF3ED1F00A06;
	Mon,  7 Dec 2026 18:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669808;
	bh=+xQ2hnTOS20jjz7LsFC0Qo5u5eetkmLyrI2FpiBQCno=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QSGHUAqTX9pbu/sS+3OD+b4MgvOhorMaiXJ+wk0XlvI2/nzPBvyCYMYtdeYL3l9Nw
	 x5+sZ8AACuElnwWS6JnqxjgdpyhiLuXpeBqtE3keWXeQl7aS5f1unyantjvwsFRt9q
	 OXCWq9HK/Yl5t1JvNPn8J71abam6d9w8XpaUTfW9LaGFUqa6I23oELGuGRcz+niIPj
	 My0OvlyWdOXEJC5cqL1fY2N8I7P+35fuy8mVeL25QRI0+YreH+uOzT85opDGWAgDPP
	 8xtSTkXYxE2f4gs1lt2dadpHRyh3dUFuro/LR15HKSSoFnlU5X0DkKzxKY76+wZMDL
	 v3Ak1NJl80Tmg==
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfauth.ams.internal (Postfix) with ESMTP id AB7A7198004A;
	Mon,  7 Dec 2026 13:56:29 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Mon, 07 Dec 2026 13:56:42 -0500
X-ME-Sender: <xms:XQEXa6eYbcpVGTKSkxazbYLBJRzHZyQM1IIJQGGESf04hrUw3rknBA>
    <xme:XQEXa8YGKUlZSYLPTjcf7pUdsCBE5prYoPJ5_RxZL9QjtMuDd0YXWmybW6YKGyH2V
    ixt__FoBTwZvoJEa6rxHlKTJ4vMKVK9MB6iX47wkY5-joVCoRWURm-P>
X-ME-Received: <xmr:XQEXa37ILo5gEkplesH6Vxqqej1Pnh6vWgjuau3hWysjVCA9_oWP6xsam8w>
X-ME-Proxy-Cause: dmFkZTEmXPji9bUAbvtBgS/f39vYbXiViBbmYpunq79/ISoUOHzsvyK0++rMSMs0edI/sY
    3SDGdBFEyNIUUfJkZjl9Ie0X1mYud2ljeaqSQkg2g+YZUeU78g6hGRP3YHRK+h+OdFTBZh
    tOgDjrqd3BTsIsG0nRQAPAY2YXw+2gu7Vi9dgmg6HDUV/s2xuJM4UawGAZ+NCbiQ5CNWCA
    7HRFD9PSQKWYgGS7xT7wJfAZNXd5YZBn4POMbnxpSNQwjp585LcwCO+9qwbS0W8ySmfAss
    WELrVXJ+3HEdXzyMwGU4s7PT/bI1P8B3Ml9iveIYd9P6W1TH0j3xupxWpxxVdWBKcMjiAX
    G5b60hPeKzX3IjVyahN+ADkgIx08DfXkmesWJGtvMGeV5M81Sum2vHmfbqZlUn9XstCfq+
    Y9Bfj631BF8WFU8ba+Wyx1W6otrVcJmA7Hm3fp0hUHtw70VDKiNEwDnFmkCQSQrwSv/mYL
    dBXxCTAr0e2ydlVIziDyWYRnZMc1BA8iiwrYBcgnOpUoGSDWT5Gc9v1G2TS0hlTAcFKhFG
    sHl6XsPw9iG9tACAXyyOtb0A0yoevUhtBDmLkyYmKKTPGtXMy20VjrMLG73Iuj5C50ugS3
    /fCFKU5ZqWoL4/gP9bhVvKkqmokm2k1WOK/l7KwvVMgJ2drOoM3KFxTfTsGw
X-ME-Proxy: <xmx:XQEXa7-fquVnrthUAs495edeJGOkxIynIy5NEVUd038FHTfm8UM5Pg>
    <xmx:XQEXaz0cLn9xi3Ck4Dlq_JZ3PBS8mecU2FaUAX_ZuweGu6gnbc_bDQ>
    <xmx:XQEXa7RpKB4z0JWlWpe92H-6mjQNr6YWZI-4bwMrr18aDuV2S5gqAQ>
    <xmx:XQEXa-cNu0vymSPRqGQ4jrEo16URJhFNRa7GfSxh-HnZVtmw3ib96g>
    <xmx:XQEXa22wx6uAoJrem56k0cukUDeR6AAPSdWOI4LzLouFn3jQg8KN4FgM>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 13:56:25 -0500 (EST)
Date: Mon, 7 Dec 2026 10:56:24 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
	Manfred Spraul <manfred@colorfullife.com>, Davidlohr Bueso <dave@stgolabs.net>, 
	Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
	Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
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
	Alex Sierra <alex.sierra@amd.com>, Balbir Singh <balbirs@nvidia.com>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v2 01/31] mm/shmem: count only the swapped pages in the
 requested range
Message-ID: <axcBFKnzC3CBc6cZ@shutemov.name>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-1-9aad65727632@kernel.org>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-fixes_core_3-v2-1-9aad65727632@kernel.org>

On Fri, Dec 04, 2026 at 01:49:52PM +0100, David Hildenbrand (Arm) wrote:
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
> Fixes: 50f381eccefd ("mm: shmem: extend shmem_partial_swap_usage() to support large folio swap")
> Reported-by: Chris Mason <mason@kernel.org>
> Reviewed-by: Zi Yan <ziy@nvidia.com>
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

-- 
  Kiryl Shutsemau / Kirill A. Shutemov
