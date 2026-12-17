Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516775;
	b=k5xjxAXcWNu+sJ/m4m/hByXBm/kuUwrKNXMv3MWlPG0Xz54PAOIW7Ymk3ZqD2Idgm+u5
	 A1YwCMJDX6vphQoSTH5TvGNPb90ISlL+DRj84a9w9U2FBh704uEsJ1boLKdMEOucDLIgX
	 xXMSmrAZ3tlE4eBpnPmnnzNhaWiWHgrsxCGvNPmlC0EcaU1qhnNPk6L+J5QEZoR2Vj7xe
	 bhEkzBnkawwYjYBFQJ3d0+ckig0+vMRu+BNbIW59ffQl+h2+pnzSR86om5H23zPo7HbDb
	 +txTqpR18JUdZqm41xxjYe3tzoSC6hLC3L3dB+l0v0e70u9b5MvSIn9Oj1d2T0bXBjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516775;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4Lm7juT0z6ocDJzdcikOQe00X9lXnusaUcYvdC7HtoI=;
	b=48M76Pg2ZKK8xxokQgWHRZex7BrbQ5RfQubr6elGhagnvRbMxH3CpXFzKxMWW7aIX7iY
	 mTyzsLURTuUlsDtF/UCtRGuSjZ2phgLua+AXcOqI6/hp6ROQwZNXXa7yhgqXcDT4w87M0
	 LNZh6gnhEcyy2JbeIWeN9kXoE87Euueazi1WjNFUgmopPN3P7uklsbAj8KTvA0rTtTUcO
	 QrshFmerhcKGqNsu/Nco4im1HTraTl8AZIHMR9vdXAeIdzz/D8ze3rSmFOJ7XeHNP5oYc
	 9vDhNiGHiaFWJb+KuFuX/O+wDguKKMsTniVIPhOTYdWl0HrMvy84Ovt2D6CvIf/nAgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AAaQvN0f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 558C9606A31D;
	Thu, 17 Dec 2026 14:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AAaQvN0f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCDF61F00936;
	Thu, 17 Dec 2026 14:12:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516775;
	bh=4Lm7juT0z6ocDJzdcikOQe00X9lXnusaUcYvdC7HtoI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AAaQvN0fQ0nub3Lz7+EhLZNYzQc8wwkfUQGbsFDRFxsf3UTegI6ZSwfkFCp8G2DcF
	 eBPNK5EO8jFk6SqDCk0cbUcZiWw45JmmAXC2tvN/OWe5ZTg0KHmSCtQ1bR2RXtdoZo
	 /t5vhvZK49KIMLAuQp6c5K2lrmY/B0oLHnoL57MUMQVXe0ZgP07t/BCngSMiReA0f3
	 ujdQNIfHgu3MZbNtKppDCFqi7AZ3RIiZ2hMVvs/7+Q9en2YmWRXpv0uwmcqYqSar3o
	 4Je1mb9Z7DbI0DPto5IBhQ/OQ3sJkX/fO/DJpFXeWY2bLKrwGwFxlBADJtPbKusM0N
	 /QDlEnRZ5d36Q==
Date: Thu, 17 Dec 2026 14:12:43 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, Xu Xin <xu.xin@linux.dev>, 
	Xiaokai Ran <ran.xiaokai@zte.com.cn>, Oscar Salvador <osalvador@suse.de>, 
	Dan Williams <djbw@kernel.org>, Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
	Suren Baghdasaryan <surenb@google.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Hugh Dickins <hughd@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	John Hubbard <jhubbard@nvidia.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Naman Jain <namjain@linux.microsoft.com>, 
	Michael Kelley <mhklinux@outlook.com>, Roman Kisel <romank@linux.microsoft.com>, 
	Dave Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Jens Axboe <axboe@kernel.dk>, 
	David Howells <dhowells@redhat.com>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	Jan Kara <jack@suse.cz>, Muchun Song <muchun.song@linux.dev>, 
	Dave Jiang <dave.jiang@intel.com>, Steven Price <steven.price@arm.com>, 
	Rakie Kim <rakie.kim@sk.com>, Mel Gorman <mgorman@suse.de>, 
	David Rientjes <rientjes@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Wei Yang <richard.weiyang@gmail.com>, 
	linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, Sashiko <sashiko-bot@kernel.org>, 
	stable@vger.kernel.org
Subject: Re: [PATCH 01/28] mm/migrate_device: don't block on folio locks when
 splitting
Message-ID: <ayPt1KCwifBKhFBC@gremlin>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-1-294d43c772ab@kernel.org>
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
In-Reply-To: <20261216-fixes_core_4-v1-1-294d43c772ab@kernel.org>

On Wed, Dec 16, 2026 at 09:03:01PM +0100, David Hildenbrand (Arm) wrote:
> In migrate_vma_collect_pmd(), the fault handler still has the fault folio
> locked, while the function collects and locks more folios.
>
> To avoid deadlocks, it only trylocks folios it collects, similar to
> other migration code that works in batches.
>
> However, migrate_vma_split_folio() uses folio_lock() on any large
> folio other than the fault folio. Therefore, a device-private page-fault
> can deadlock with a migration that already collected a THP as a whole and
> now wants to split the fault folio:
>
>   CPU0                              CPU1
>   do_swap_page()
>     folio_trylock(folio_B)
>                                     migrate_vma_collect_huge_pmd()
>                                       folio_trylock(folio_A)
>                                     migrate_vma_split_folio()
>                                       folio_lock(folio_B)
>     migrate_vma_split_folio()
>       folio_lock(folio_A)
>
> No in-tree driver can trigger this as is. But two page faults can deadlock
> the same way if a third thread zaps folio_A using MADV_DONTNEED at the
> right time.
>
> Consequently, both tasks hang while holding the mmap lock in read mode.
>
> Reproduced with a modified test_hmm that migrates larger ranges at once
> and sleeps in the fault handler: after fork(), the child faults on a THP
> while the parent migrates that THP and the one before it back to system
> memory.
>
> Let's fix it by only trylocking the folio, and failing the split if
> trylocking fails. The callers then skip the remaining range, which is
> fine as migration is only best effort.
>
> This has low-medium urgency as we can trigger a deadlock, but the race is
> hard to trigger.
>
> Fixes: 022a12deda53 ("mm/migrate_device: handle partially mapped folios during collection")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Seems reasonable:

Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/migrate_device.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
>
> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> index 3e5bd8a2ee136..d59413d92b089 100644
> --- a/mm/migrate_device.c
> +++ b/mm/migrate_device.c
> @@ -96,7 +96,10 @@ static int migrate_vma_split_folio(struct folio *folio,
>  	if (folio == fault_folio)
>  		return split_huge_page(fault_page);
>
> -	folio_lock(folio);
> +	if (!folio_trylock(folio)) {
> +		folio_put(folio);
> +		return -EAGAIN;
> +	}
>  	ret = split_folio(folio);
>  	folio_unlock(folio);
>  	folio_put(folio);
>
> --
> 2.56.1
>

--
Cheers, Lorenzo
