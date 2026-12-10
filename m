Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902417;
	b=S5vdijDVHgVhVlwMGx1vTWJWF8S1eza9BSh1RZwj2rz+mQgbsmxQffpHPFgJrZuetHz7
	 CXzBH+2OHfuoOg1aJ7w9K/v1JTxY8X4yPFukqSegwqSQc3tXmSIBophgYPsx8yhxnmQZt
	 KP00+UUbelyarOCfAxpH/RU41JTvozDxIhjbiGbzbqwXl397WctHIfpHP5ykkWkXm7TM0
	 uNyumDo3N8Cjz3d/hMo2waPmWBmkwtu02Ukv1pAToeBfFJJlwPvb30+ghmHy0umA3968q
	 1h7WkQOnowSL2ReThIwSZFt+nhriLtd3tjZ4p6Vsgk/hDNnlSUChQV07CakHtY3Td3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902417;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=5WRATbDP/eVdnN7sQFWc3qzst8qoxY3zJ7dZn4MkJVg=;
	b=Bm+EyZtsheOrlqQsWtqqrlbN8th01PoYkP+K14KKragy5+lEVkQY4kVO+VIAKHvTLC8B
	 C8OWoUfYyfr4la4Lxn9KOTOlkyxDCqHBbi2e1aG7nvQMU3emf72KRnW0JZQtFrLtrKnGs
	 Gma8jZiCOgvKFEvOdvtE6g9D4NSqY0GwaL4Ti5Sogr41YNBqdZsSkRZbpbLri2pkZrCBn
	 N70bDcpwIa0i4VJjRw2Fq7Z6TohPWlMzGU/GLlOUQEIJMehe2hfgx8XRtOJ7tQzwmn7YK
	 J+KP0B7kwXXuRaV4+bn7+kWj/5A8l7c9yOg8Z3QB6BLqYwI6syDedaVR4frzLN1aMzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqHopw+E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E869C606A31A;
	Thu, 10 Dec 2026 11:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqHopw+E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44EBF1F0092B;
	Thu, 10 Dec 2026 11:33:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902416;
	bh=5WRATbDP/eVdnN7sQFWc3qzst8qoxY3zJ7dZn4MkJVg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=RqHopw+EvjHnO1wZ/nRt3KLXX/dcLpflId3xEpFpVsR6G4Lkr4V25KFuqgBKGUrbG
	 xXy/SCoQdTPpwlkyegjd692mF+r88xKe6sjxDA3MVfKJGWFd+DBgEYORc779SYAsMo
	 KGds8WFbV9dBo8HUWH0XbTlJ71q6CHXO61xwDAzbchC7ztjQi0XtRqqlCO7Dut/NKi
	 iaYejGu3k0c0soyc6wZ5WRPorjXogVW4L33SwRM0jW2m519nhxMfTvPk3HifKqDGZf
	 m9y355JuxG+ZBcwPGgBwxd/zoCMta7vSu4nWb+WINGPxq6ESLE8VqOane6Wa/OcW68
	 fdxR5WAn4SGaQ==
Message-ID: <13507f59-5ae7-4ea8-9fa8-c3bf3be0db73@kernel.org>
Date: Thu, 10 Dec 2026 12:33:28 +0100
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/2] mm/page_alloc: add release_cma_pageblocks()
To: Avi Kivity <avi@lists.scylladb.com>, linux-mm@kvack.org,
 kexec@lists.infradead.org, Alexander Graf <graf@amazon.com>,
 Pratyush Yadav <pratyush@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 Avi Kivity <avi@scylladb.com>
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
 <20261210-kho-runtime-disable-v3-1-8ea70b1b94a6@scylladb.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261210-kho-runtime-disable-v3-1-8ea70b1b94a6@scylladb.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 11:33, Avi Kivity wrote:
> From: Avi Kivity <avi@scylladb.com>
> 
> Pageblocks handed to the page allocator with init_cma_reserved_pageblock()
> stay MIGRATE_CMA forever. KHO uses this for its bootmem areas, so that they
> only ever hold movable allocations, but it has no way to give that memory
> back for general use when kexec handover is not needed.
> 
> Add release_cma_pageblocks() to convert a MAX_ORDER_NR_PAGES aligned range
> of MIGRATE_CMA pageblocks back to MIGRATE_MOVABLE. Free pages are moved to
> the movable free lists and zone->cma_pages is adjusted; allocated pages
> stay in place and are freed as movable later.
> 
> Since free buddies can span several pageblocks, all pageblocks of a
> MAX_PAGE_ORDER chunk that belong to a zone are converted under a single
> hold of its zone->lock; buddies never straddle zones, so the lock is
> switched when the zone changes. Isolated pageblocks only get their
> migratetype updated: their free pages sit on the isolate free list and are
> moved to the new migratetype on unisolation. Offline pageblocks and
> pageblocks that straddle a zone boundary are skipped, and memory hotplug
> is held off while converting.
> 
> zone->cma_pages could only change during boot so far. Update it with
> WRITE_ONCE() and have auto_movable_stats_account_zone() read it once.
> 
> The range must not belong to a CMA area managed by mm/cma.c. The number
> of pages converted is returned, so that the caller can adjust
> totalcma_pages, which it accounted the range in.
> 
> Signed-off-by: Avi Kivity <avi@scylladb.com>
> ---
>  mm/memory_hotplug.c |  9 ++++--
>  mm/mm_init.h        |  2 ++
>  mm/page_alloc.c     | 92 +++++++++++++++++++++++++++++++++++++++++++++++++++++
>  3 files changed, 100 insertions(+), 3 deletions(-)
> 
> diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
> index b9f02bc6ed0d2..83266da20bd77 100644
> --- a/mm/memory_hotplug.c
> +++ b/mm/memory_hotplug.c
> @@ -788,14 +788,17 @@ static void auto_movable_stats_account_zone(struct auto_movable_stats *stats,
>  	} else {
>  		stats->kernel_early_pages += zone->present_early_pages;
>  #ifdef CONFIG_CMA
>  		/*
>  		 * CMA pages (never on hotplugged memory) behave like
> -		 * ZONE_MOVABLE.
> +		 * ZONE_MOVABLE. They can be released concurrently by
> +		 * release_cma_pageblocks(), so read them only once.
>  		 */
> -		stats->movable_pages += zone->cma_pages;
> -		stats->kernel_early_pages -= zone->cma_pages;
> +		unsigned long cma_pages = READ_ONCE(zone->cma_pages);
> +
> +		stats->movable_pages += cma_pages;
> +		stats->kernel_early_pages -= cma_pages;
>  #endif /* CONFIG_CMA */
>  	}
>  }
>  struct auto_movable_group_stats {
>  	unsigned long movable_pages;
> diff --git a/mm/mm_init.h b/mm/mm_init.h
> index 0034e37dbabd6..0be00150d261b 100644
> --- a/mm/mm_init.h
> +++ b/mm/mm_init.h
> @@ -40,10 +40,12 @@ struct zone *pfn_to_zone(unsigned long pfn, int nid);
>  void init_cma_reserved_pageblock(struct page *page);
>  #endif
>  
>  #ifdef CONFIG_CMA
>  void init_cma_pageblock(struct page *page);
> +unsigned long release_cma_pageblocks(unsigned long start_pfn,
> +				     unsigned long end_pfn);
>  #else
>  static inline void init_cma_pageblock(struct page *page)
>  {
>  }
>  #endif
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index 2fef4092c913c..c6a500a2dc198 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -2050,10 +2050,102 @@ static int move_freepages_block(struct zone *zone, struct page *page,
>  
>  	return res;
>  
>  }
>  
> +#ifdef CONFIG_CMA
> +/**
> + * release_cma_pageblocks - convert MIGRATE_CMA pageblocks to MIGRATE_MOVABLE
> + * @start_pfn: first pfn of the range, aligned to MAX_ORDER_NR_PAGES
> + * @end_pfn: end of the range (exclusive), aligned to MAX_ORDER_NR_PAGES
> + *
> + * Hand pageblocks set up with init_cma_reserved_pageblock() back to the
> + * page allocator for general use. Free pages are moved to the movable free
> + * lists; allocated pages stay where they are and will be freed as movable.
> + * Pageblocks that are not MIGRATE_CMA, not online, or that straddle a zone
> + * boundary are skipped.
> + *
> + * The range must not belong to a CMA area managed by mm/cma.c. Adjusting
> + * totalcma_pages is left to the caller.
> + *
> + * Return: the number of pages whose pageblocks were converted.
> + */
> +unsigned long release_cma_pageblocks(unsigned long start_pfn,
> +				     unsigned long end_pfn)
> +{
> +	unsigned long chunk, pfn, flags, released = 0;
> +	struct zone *zone = NULL;
> +	int new_mt;
> +
> +	if (WARN_ON_ONCE(!IS_ALIGNED(start_pfn | end_pfn, MAX_ORDER_NR_PAGES)))
> +		return 0;
> +
> +	get_online_mems();
> +	/* Read under mem_hotplug_lock, which build_all_zonelists() runs under. */
> +	new_mt = page_group_by_mobility_disabled ? MIGRATE_UNMOVABLE :
> +						   MIGRATE_MOVABLE;
> +	/*
> +	 * Free buddies can span several pageblocks up to MAX_PAGE_ORDER, so
> +	 * convert all pageblocks of a MAX_PAGE_ORDER chunk that belong to a
> +	 * zone under a single hold of its zone->lock, to never expose a buddy
> +	 * that straddles pageblocks of different migratetypes. Buddies never
> +	 * straddle zones, so the lock can be switched when the zone changes.
> +	 */
> +	for (chunk = start_pfn; chunk < end_pfn; chunk += MAX_ORDER_NR_PAGES) {
> +		for (pfn = chunk; pfn < chunk + MAX_ORDER_NR_PAGES;
> +		     pfn += pageblock_nr_pages) {
> +			struct page *page = pfn_to_online_page(pfn);
> +
> +			if (!page)
> +				continue;
> +
> +			if (page_zone(page) != zone) {
> +				if (zone)
> +					spin_unlock_irqrestore(&zone->lock, flags);
> +				zone = page_zone(page);
> +				spin_lock_irqsave(&zone->lock, flags);
> +			}
> +
> +			if (__get_pfnblock_flags_mask(page, pfn,
> +					PAGEBLOCK_MIGRATETYPE_MASK) != MIGRATE_CMA)
> +				continue;
> +			/*
> +			 * Only zone->lock of the pageblock's first page is held;
> +			 * leave a pageblock that straddles into another zone as
> +			 * it is, like move_freepages_block() would.
> +			 */
> +			if (!zone_spans_pfn(zone, pageblock_end_pfn(pfn) - 1))
> +				continue;
> +
> +			if (get_pageblock_isolate(page)) {
> +				/*
> +				 * Free pages sit on the isolate free list and
> +				 * will be moved to the pageblock's (new)
> +				 * migratetype on unisolation.
> +				 */
> +				__set_pfnblock_flags_mask(page, pfn, new_mt,
> +						PAGEBLOCK_MIGRATETYPE_MASK);
> +			} else if (WARN_ON_ONCE(move_freepages_block(zone, page,
> +						MIGRATE_CMA, new_mt) < 0)) {
> +				continue;
> +			}
> +			WRITE_ONCE(zone->cma_pages,
> +				   zone->cma_pages - pageblock_nr_pages);
> +			released += pageblock_nr_pages;
> +		}
> +		if (zone) {
> +			spin_unlock_irqrestore(&zone->lock, flags);
> +			zone = NULL;
> +		}
> +		cond_resched();
> +	}
> +	put_online_mems();
> +
> +	return released;
> +}
> +#endif /* CONFIG_CMA */

I'm sorry, but I will push back against any kho things that affect core-mm in
ugly ways.

This is one of them.

-- 
Cheers,

David
