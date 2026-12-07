Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679535;
	b=NgGeoxIXVwGIrqo6fcbDJkwe398EADhw782DkrKLul0PXPfZq3WQc40n0Zv70WdacMKh
	 6FyG/dG9JLzxIk05ThQNOZkpJW96II2ElKiVJmNdINuqdY8uQtEe+CNpwUZKa40CkIlCH
	 AxNFzqkSq0v2MrRdNQANstx3mAQ0Xd5l7PFtMZ+VdDt1x+a9Uefs9oHdG7CrF+e9PO/71
	 2rAKH/4DTKK+og28QINCRNSgCSRJuqzLbdX+2XifOjVpBdV27VzkCdW14WAJqkqKnQXOp
	 a1Vxxim5ZqHKe6pPyp0LBMr0PR8GilT3M2fHZHDDd2pTIyY+UfC7aj1mnPNH3uVPc6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679535;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=w5lLnoLFcwgtw4+IpwzazWfeEtNRzQ5V43HfJyY3tx4=;
	b=Xk+cBWSG1r6MVaLcLP9oHGx2n6HpViSdyLt4wv7GVqm3uonLpJTNzQ/PaFhdTioMzN0b
	 noVtYnxy6dstoySeMzUzSDPYIKKc/jZ9GxkesFEVZ0QFwPRiLeoceNL5Gdfg88BR7JjvK
	 1SEGlPJEp6Or6sY6Q3DyV+p3V92zw3v2qFfRzjxb/AR3jbpcyKdnOuSI97chi9aQBrm+6
	 PQGuoBbf1c+4LcDKeUd6HXPvRV7frk3Upgt1XPqRjYijDavuI3yE4VVIKh0f4V7A7RJ5U
	 8Cl0JyqMzhxtcu9KSkC2tATZHy7Z//N14ZDqbfho4k3vERAqV4Z4ilxrCR4tMIzFlLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Au6jQ+fd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D73760A3803
	for <linux-cxl@vger.kernel.org>; Mon,  7 Dec 2026 21:38:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Au6jQ+fd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED6CB1F00A13;
	Mon,  7 Dec 2026 21:38:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679535;
	bh=w5lLnoLFcwgtw4+IpwzazWfeEtNRzQ5V43HfJyY3tx4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Au6jQ+fd8D9bLdx22grP365idR/uj6Gp+2m9TVG9rROhN/8cq5C+++S8HQiuUcjgN
	 4rTscA/sf5JPxFAFjJgUoHyGEadTGXvlYnmFvuOxbnWMKcw0clRfrRZYzvXdnKFAz1
	 hJCZLcWvINS7FJcEEOKZH7CVbOfm6niHIvOT3wNifiS79n+zp2bERZ+EKsjJNhlmy+
	 gfOGXqYDNstLHRoPSJNqFphgwkJB7I85uH4uTnYqDQIyx1v0KvEA/oJDJEq3o6gWlF
	 3Pb3HAHFvf8huNnYEPEJVoPse9fSG4Nf2wFmjgHLne8ybYWmhR1PfyVXLNnS8JmcLF
	 HnZVY/qFEM++w==
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfauth.ams.internal (Postfix) with ESMTP id D1D62198003A;
	Mon,  7 Dec 2026 16:38:35 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 16:38:48 -0500
X-ME-Sender: <xms:WycXa3mB8Vj8a36cKdCPC6pAphrYdva42mjFRzFRmiP8K7IVShCROw>
    <xme:WycXa4Cp-0y53_dlpiJLQU95M8SZeTeRT49fs-H5jDI0Z2zOxYcfGINE1In_Oqm6v
    3TaBaHHp94Iug4U8g_2syOvQsol1dRGMH7MDpssi4SzpVWE7HfyJ-bK>
X-ME-Received: <xmr:WycXazEMtp_AkfYT8kZPQDVtUwTdFXf48di6dFPAb3BzXqE5GLklSJY9SRQ>
X-ME-Proxy-Cause: dmFkZTEtEv8u8Rk9qkijXrcy13YDcdlgomkeKggXhUIDVUNMb1UNnLJgIeUnqO2ueTGQkU
    sL9vcQWSHzcblQaLvOGjyRt7QFi7zcbd1wl7MAMjAm7qNxrnzu260AYFiSitM8UL6tBMmJ
    3UyYkqVK/engmyt7mf6y32/XzUqe91Rt1hqtZCfOMZgvPHamxo29h7afrvm+waMIjUlcUn
    uOX94BvnwhAM09t0oDGu3kTd0iwnxXJ7esNkmy1gFD0zRmxVofE1ska/robK+ZvJenhK1J
    w0EMVgVuW21lkDxtZaj6S/4ULYrsa3iHccZWbUxp4KA6sahLXgWCe1HnCUNgZz7mFrAcK1
    1E7jS1AFYrDKbn2tMU56iVgtxgbCEyD3SiWvr5IvoWSU+iuWWhWjIgkPi2ihzkrzy/369c
    3Mp/szSIAwTqwDMp/q8fJGy2JAcqPLuadQql+GQDGvrcLc3JTwO4vJ2d7r0vELe0zOELFA
    JecpI5qOvk+YFHy40G+AfZG1UEvdq7Vcu2HH7XNlieltwV1zpuFfC15A5BscSm17HhLxP4
    6+e3//q7QvICodPky+EXZLtxwJrlBwy5CYvaol8jQyfI1C0E69EpvsZtKWqCQ1aOLGwv1L
    xVXyIe+exm1Tzprw8xGlMUeTcilKSeZsgO8LMJhhp7b8FKkc4kDXCOD7HFEA
X-ME-Proxy: <xmx:WycXa6pGYhUdUCRrmBWZD7bcEhkJvcOjNrjCopHgrdIqH4GhCQJQAA>
    <xmx:WycXa8DOhoL3AMfVy0N3zoF8bAetDtAhV0qWyna92AAl2YDrIclm7A>
    <xmx:WycXa4XdKC4kgjwCQ11pCseTaYujl1JvEJbN3r6wnxFkxhay9Lr6jQ>
    <xmx:WycXa-Xw2OBqwM6utuALf-umAJEG25Q57hXBCT26f3WKc4H72NWQow>
    <xmx:WycXaw4j61vv7-Z5-JleH5-yFpgxn3RLkyd7GLjtwLdeHp-XhWTmxrzZ>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 16:38:31 -0500 (EST)
Date: Mon, 7 Dec 2026 13:38:30 -0800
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
Subject: Re: [PATCH v2 05/31] mm/shmem: don't pin inodes with eviction held
 off in the huge shrinker
Message-ID: <axcnOMFbHCiUbtf2@shutemov.name>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-5-9aad65727632@kernel.org>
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
In-Reply-To: <20261204-fixes_core_3-v2-5-9aad65727632@kernel.org>

On Fri, Dec 04, 2026 at 01:49:56PM +0100, David Hildenbrand (Arm) wrote:
> shmem_unuse() disallows eviction of an inode while swapping in its
> pages, and shmem_evict_inode() waits until eviction is allowed again.
> 
> However, swapping in folios will end up allocating memory with __GFP_FS,
> possibly triggering direct reclaim, where the superblock shrinkers can
> drop the last reference to that very inode.
> 
> For example, shmem_unused_huge_shrink() takes and drops an inode reference
> to split large folios beyond i_size:
> 
>     swapoff                             another task
>     =======                             ============
>     shmem_unuse()
>       shmem_disallow_eviction()
>       shmem_swapin_folio()
>         direct reclaim
>           shmem_unused_huge_shrink()
>             igrab()
>                                         unlink(), close()
>             iput()
>               shmem_evict_inode()
>                 waits for eviction to be allowed
> 
> Consequently, swapoff can deadlock against itself.
> 
> Let's fix it by not pinning inodes whose eviction is disallowed in
> shmem_unused_huge_shrink(), effectively skipping them in this reclaim pass.
> Within shmem, shmem_unused_huge_shrink() is the only place where reclaim
> takes and drops a temporary reference to a shmem inode.
> 
> We could also avoid the deadlock by swapping in under NOFS scope in
> shmem_unuse().  However, allocating a lot of folios under NOFS does not
> sound like the right approach.
> 
> This has low urgency, as the race is hard to hit and swapoff is
> privileged.
> 
> Fixes: af53d3e9e040 ("mm: swapoff: shmem_unuse() stop eviction without igrab()")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

-- 
  Kiryl Shutsemau / Kirill A. Shutemov
