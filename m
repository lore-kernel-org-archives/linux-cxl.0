Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093501;
	b=dx9I8+JOgA95SuSbSanK3LcVqmEsAD/X2RlcoEjJBTsJxiFvQHAh23hvchb6XPjUAO6A
	 ddgUdl451/HQ5pVGTJ/eHGJrWyzJPzGk3aqvHf9pr2IWLu/1QXk1wrv+YesyV/ALkckBL
	 +3Rgkm7LPOCRZeb/T4Oie+WHLgGSMfvJCudn0b3ywY6bE0IAoNj60hn3n0P+/L+tG9cOw
	 pyzdDvfIj+p9MRF5Ceb2doE6RdXZsLJhCfSA0vTw2ScE1mdLdbX8Jb95ya+8ZBafxn6Nn
	 8pp8p+FuB25Im+ApkFg5xZfqAuVNMmsveWw+aSlOO97LQhNDsrUMFnQFj0sbAH3wl8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093501;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=gumQLXjCeg2CfY8/4pH/Bp/sYZvapcIhYuHqeTwZX4Q=;
	b=JFC7yL24iE4MT1v/51V2BaUznGS/d8TEbldi5ufypg3GhW1WFd+fhaM1DoV7WAXEiFTo
	 QQBD2YGlk/IBpKuiDAF2ZA7F0AE5q3RStFU2K0lstm09mAZXHXdA7o5MxAqwsBwB/qCM7
	 ty6H9M1CptxoC/6NG9TI2a5UUdh1VT0kHqPQY0EWzwgd+8N4m8Cb4z2VUyqFueoWztXDz
	 eNcmZvla4AMbxAqUparhgEwQgl8dfhyGj7a5j5zdDtjaq3CIHF8brf3tYBrAr5OL60zKS
	 eySufvVVqrEFqyweHI4XMgaIIfJVm2VNCGXr5uvUUosx0NKn9aNVtCyyXLDlHCZ6DXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jy6WlQid;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B273E606A31A;
	Sat, 12 Dec 2026 16:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jy6WlQid
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E9BB1F01562;
	Sat, 12 Dec 2026 16:38:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797093501;
	bh=gumQLXjCeg2CfY8/4pH/Bp/sYZvapcIhYuHqeTwZX4Q=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=jy6WlQidqE9P+4Wz6O3cuMmkZPcI27qdAMCNCAKQe4xL8DXjZm5qm2qjLSVmCD2nM
	 ysH/E4ll1gOiLBJs/LqpTBDPBmnSmNvSX0I4pDLf4rVCRIaVnjYhFFJDVreanP8IV8
	 yl2cxh/DFZIlWjE8WvPiJy57ji3Bzt6DJg5xjOR7vAC8r2EXT/6Zpbg9MHhL2MwNJI
	 /hedGgY9mJfdUd/XHObAK87sbkM4wm2DTnTZwEOv8gMEBBt2yO/yTUQ3EGAMDa6Fd5
	 d5Wl+jcR8T9ZhmQMUoW8H/pLd1H7toKrGXWwL8DkAPs/FJCclga4i3vjSPAm6LHcTK
	 hzqgwz6z5QBkg==
Message-ID: <101296a8-81f9-417a-9f1e-0d88418ebc64@kernel.org>
Date: Sat, 12 Dec 2026 17:38:08 +0100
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
Subject: Re: [PATCH 1/4] mm: use release semantics in set_page_refcounted()
To: Pedro Falcato <pfalcato@suse.de>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Andrew Morton <akpm@linux-foundation.org>, Jan Kara <jack@suse.cz>,
 Kiryl Shutsemau <kas@kernel.org>, John Hubbard <jhubbard@nvidia.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org,
 linux-cxl@vger.kernel.org, stable@vger.kernel.org
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
 <20261209-set_page_refcounted-v1-1-9608eebc4f7d@kernel.org>
 <axsTjHGM5VsEysUN@pedro-suse.tail5790ac.ts.net>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <axsTjHGM5VsEysUN@pedro-suse.tail5790ac.ts.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 22:12, Pedro Falcato wrote:
> On Wed, Dec 09, 2026 at 09:20:08PM +0100, David Hildenbrand (Arm) wrote:
>> When we hand out a refcounted page from the page allocator, we can get
>> speculative references as soon as we set the refcount to 1
>> ("unfrozen").
>>
>> Users like GUP-fast expect the page to be fully initialized at that
>> point. For example, they assume that a compound page is fully
>> set up (especially _pincount initialized and can be modified).
>>
>> However, set_page_refcounted() uses a plain atomic_set(). Consequently,
>> on weakly-ordered architectures, we can get a speculative reference on
>> a page before initialization finished; for example, GUP-fast can then
>> corrupt the _pincount, or leak references on large folios.
>>
>> Let's fix it by using page_ref_unfreeze(), which uses atomic_set_release(),
>> just like we do when unfreezing frozen folios.
>>
>> We'll now trigger the page_ref_unfreeze tracepoint instead of the
>> page_ref_set tracepoint.
>>
>> The release is free on x86 and costs a store-release instead of a plain
>> store on arm64. Even when setting the refcount of many pages, for example,
>> in alloc_contig_range(), this should not be relevant. If it ever is, we
>> can optimize in set_pages_refcounted().
>>
>> This has low urgency, as the race window is tiny. CC stable, as hitting
>> it is rather unpleasant.
>>
>> Before commit ee66e9c34fd3a ("mm/page_alloc: move set_page_refcounted()
>> to callers of prep_new_page()"), the page allocator set the refcount even
>> before prep_compound_page(), so kernels without that commit require a
>> different fix.
> 
> Ok, so I should probably destill some of my thoughts, and our off-list
> conversation about this:
> 
> Mainly, I looked at gup-fast's try_grab_folio_fast/try_get_folio(). It felt
> weird that we do so much speculative work on these folios. But there's a key
> fact that makes this ok: refcount never overlaps with any other member. Even
> in cases where it's a tail page, refcount will be safely 0.
> 
> Could this ordering be avoided? Yes, possibly if e.g. you had tighter pte
> checks in GUP-fast. Essentially something like:
> 
> 	pte = ...;
> 	page = pte_page(pte);
> 	atomic_inc(&folio->refcount);
> 	if (pte != ptep_get_lockless())
> 		atomic_dec(&folio->refcount);
> 
> where you minimally touch the folio, don't require snooping around weird folio setup (the
> whole premise is that, if the pte matches, you've definitely observed the folio setup; if it
> doesn't, you shouldn't be touching it).
> 
> But it also doesn't fix every issue and it's flimsy and invasive to other
> speculative users.

Right, and memory ordering is a nightmare. With the try-get it's clear that we
have a full memory barrier and we don't have to worry about the folio state if
we make the allocator side also have a memory barrier when we setup the page/folio.

> 
> Anyway, many words just to say
> 
>>
>> Fixes: 47e29d32afba ("mm/gup: page->hpage_pinned_refcount: exact pin counts for huge pages")
>> Cc: stable@vger.kernel.org # v6.14+
>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> Reviewed-by: Pedro Falcato <pfalcato@suse.de>
>

Thanks!



-- 
Cheers,

David
