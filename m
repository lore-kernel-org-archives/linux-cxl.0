Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670264;
	b=YjJXP8XhkRimp3A5B1oZMSLyMZkWCAmCiBS4U8FnvopsNck0JLefpxaq46Hx2diKUrqW
	 OkfCq9TibGdOqbMaMCt1iKzHRHJ0d+geGEetBY7V+/O19eHuDGcBHxoFbWHlV4/lWXPe6
	 yw+oZuddObiPbZq/sBAgUB7xnbxIQW93tpTP0LakUYarswajXMsWuygprAW4DzZmxweA/
	 NsYH8MUaA/y0izezIDmI15p4xWHMW8QtsWQJctD4IwGM3dVl+hIqxuXgeRCptae6EmctB
	 JS/Qxi7P9xTjmLKfPnrhrUAC8MVJLATPsK5sy6AsKAyO+27/UhocTr1asp+lOj7kvWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670264;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=95Vs2wdZF9pxj2U0biuBvhFGlj9HD6wXyBTWEp6/KZM=;
	b=4Agj5tKWw5VorZAO+JGZ7TL3s1HgK7LWs9CPnOJY3WhStJZ2n/zlp7oZQ5ueuAF8vof5
	 e7RQwj2FPdmNX7CvAViBvMRugxqFV7kkOcgEL5ro3bMAK3tqwhXPYR/FqdyEQVv7t+zU+
	 iJadsLvbGSWTbfdkuFod+hF2AgSIm3pnps0R9SNETh4TaA0obgA6FSTftgarFf9xReStw
	 dngUpUc10YFDET4pYPgd0FzN0fkjnzhVfqjn1FuPVsuDH5Hbdvsm78gBq/A7O9jKqFbl/
	 ikdXIZvVSKzJHOHwiWCSBIZtKxj6qV+FY8unDkNHwiFav5n+d9bPUxrET97R9IeH+OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWgag9ne;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F93606A31D;
	Mon,  7 Dec 2026 19:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWgag9ne
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16DC61F00A10;
	Mon,  7 Dec 2026 19:04:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670264;
	bh=95Vs2wdZF9pxj2U0biuBvhFGlj9HD6wXyBTWEp6/KZM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VWgag9neyglaoUKAVcoek69OqUzZ6A78hV1y85AnYq6ulIwaascsVjSRrLWeFqVNM
	 ROUTVl39o/PRtAofAwTU9BKAjOEY2DIyYapPqkGydr4ZBTXYJMNPAeppKPDDa8uzc7
	 F0+uKwQBXe97Rg4mZ55CQ2eIQcb6ImDKB1UNUhvyjqz0j/LrtqB7dEO+eHa2g0CO22
	 2822Js6JCwPtzHcmRkbJ0SdSFWwz8iEOkv6sPJ3POS7sl9t12+mOPhXOgpEn5MX+pF
	 D4E1NC9EkMt2mrpygeQ/QubyLBXN32YNQHWZx4Ag915xFeNhbnQqo4pXSjDqJQbG+n
	 RXm15fOM8al1w==
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfauth.ams.internal (Postfix) with ESMTP id 8CE2A198003A;
	Mon,  7 Dec 2026 14:04:03 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Mon, 07 Dec 2026 14:04:16 -0500
X-ME-Sender: <xms:IwMXa68dIfWzTWYwS79hhuFajmhzQf66szXGzE9pQU0y2O_GcpwH8A>
    <xme:IwMXa36wYWlFt9QKRhVIkVutZSprs3dZZH_PyS_O-Y615k_S3AEoFGvWjsv5sWLP3
    ad-vt6SwTkqOmBUwv4mcJXAmDFRoCj9tWrKXue3ZEw7A-TslgaBCx49Hg>
X-ME-Received: <xmr:IwMXa1c6lxdqpKoo2qlN3nnZ3XS0Ldw2b74R1nrIdg66A3B54HCPVERXn4U>
X-ME-Proxy-Cause: dmFkZTGWxdE4i9tMb+P8XBmZNaJ4tOMEQS+2nesLwQJu4h8vNXJ7gzBLXiIlOzSicGuQpo
    RXTutrII8fVPLsb8wUR5c4E1j4xHMrnyngJZpnbzdEAqrxb/TyR0uBAySPjp4uGFw4sGvg
    EtV5lABx561Ot3k7MErRd8KCAyyJEri1/Pr09fIycywSvNO0CAgkBq87VmNi8SeO0W0K3u
    gFvD93HlMKnRb5eDEHYDF2/FI9xBc2G6quw3JodcjRWnsbsdcu7fnbrk8pZ/7BK02txtH8
    S56p6PQkdVzKgFdUsIeVpljji+MtaJ608yyyIGViM0B2Nt5xqiv5veS12d+WW0NPlNu4AP
    noZvTsJ8HI3fZxV9r0vUx7XQQzgSI3hbMvh6nNAbQZqH/uQJnxXyqL6IqF0HRK/ZE+YQ9T
    XuUxQlkR6nIecjHqGBYa/H2Zh9lTyIAbsBfd/JEuqihPKqp4MWiK1EGr+vVvqeVAuEF7dm
    cs/Fq0uOChlUwX6OoJOgdPXPBcb99OmN2XjBP1pO13DGxg1VZ+qewKTgsmTBoNE2vSDmnv
    2JtJBh3TYm60Pk8VZBoOydXTGSz7TDx7Kfq+8O7ZaqlmOj7O6WcGZjQ1hETquP0Z1Gr1l5
    Aoj01jdSvHmBidiNvJ7GzATVm6uiCj7kBJh0eYCrW5L0pwZHAwLNmJYj8FTg
X-ME-Proxy: <xmx:IwMXa9gQwe4RoqZYertKaas1qyhkcTLitTEE60gp6ilWtMuw0WJ2gg>
    <xmx:IwMXa1Y48H9wuehWtoK8zwx8MpTeGTWZKlTK6JueG6g8PTtGQga1Mw>
    <xmx:IwMXa2OWLzNE1ETVaItf8ac7NyRgqnVUbIosbl2-EyPZn-NvsVGCfg>
    <xmx:IwMXa2sbdf-TfoTLid2Oz2Xgxu5R78atQSn1aAGrdM8kDJL37xIBGw>
    <xmx:IwMXaxyiJRoSl7Og2nWfL0MTi3de2MwLLv5mqziIC4e0ae3JX2XiB7ws>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 14:03:57 -0500 (EST)
Date: Mon, 7 Dec 2026 11:03:56 -0800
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
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, stable@vger.kernel.org, 
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v2 02/31] mm/shmem: don't skip parts of a split swap
 entry when punching holes
Message-ID: <axcC7sP43nn3DXgN@shutemov.name>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-2-9aad65727632@kernel.org>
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
In-Reply-To: <20261204-fixes_core_3-v2-2-9aad65727632@kernel.org>

On Fri, Dec 04, 2026 at 01:49:53PM +0100, David Hildenbrand (Arm) wrote:
> The final loop in shmem_undo_range() looks up a batch of entries and
> calls shmem_free_swap() for each swap entry. Concurrently swapping in a
> folio that is smaller than the swap entry splits the entry. The first
> piece keeps the value of the original entry, so shmem_free_swap() only
> frees that piece and reports success. The loop then continues with the
> next entry of the batch, skipping the remaining pieces:
> 
>     hole punch                        read()
>     ==========                        ======
>     find_get_entries()
>       index 192: swap, order 6
>       index 256: swap, order 6
>                                       shmem_swapin_folio(), index 200
>                                         shmem_split_large_entry()
>     shmem_free_swap(), index 192
>       order 0 by now: frees 1 page
>     shmem_free_swap(), index 256
>       /* 193 to 255 are left behind */
> 
> While truncate scans again until nothing is left, a hole punch only
> makes a single pass and does not revisit these entries.
> 
> Consequently, punching a hole into a shmem/tmpfs file with large swap
> entries can leave old data behind if it races with a read of that range:
> fallocate() succeeds, but later reads return the old data instead of
> zeroes, and the swap space stays in use.
> 
> Let's fix it by letting shmem_free_swap() return the number of pages the
> swap entry covered, and looking up the remaining entries again starting
> at the first index that was not freed.
> 
> As the first loop in shmem_undo_range() already frees all swap entries
> within the range, these additional lookups are rare.
> 
> This has low urgency, as the race is hard to hit.
> 
> Fixes: 809bc86517cc ("mm: shmem: support large folio swap out")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

-- 
  Kiryl Shutsemau / Kirill A. Shutemov
