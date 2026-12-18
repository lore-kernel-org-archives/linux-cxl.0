Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596695;
	b=LLVwDcql3CC+EfENlbtldQTFJy++dR69ZfWH/lt6bStHhfszOWztBAkArsxkbufSp4yG
	 uhdj4OTCB2OSGG0v1OSLSfMy2NPlpvRCgdfYc5yp/OfLAb53XcvQrNTn/yO8w908vZAsW
	 r0m8XHHRvyy0VG3VqEF01xeZyJ9CRhuPcJF/i5K63pqnLpf7hDU4me9C+T2N14l+A4y7C
	 bCxJoT/pRa9tpnnF9zJms5zZAjT6NwZG86gJQmcA39oBJwZbKrPbNkxYV7tSyhi6vm4ZS
	 QrYCWsye+w/ZcTuoLRxYLdTRezHrCW+qOjlcgm077OkbKWPm6LDZh/ZCyUIJTVYQZgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596695;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=f0N6Db/jsaFSY5coI2jV62Hv7fa/dD+teD8+81MTdSs=;
	b=UsUSntW507BxRuIrEoHVt1MuDp+pBsxRUxdi17sCMht4ZFB3EsWHn3LtigOWnrydY5Qu
	 ebOi5KFI3HPVweq9b6KS/wC9TLGh9UolgnKSWw0EUkHxMhn69a7FAbiMo1FQkxQyTwyMt
	 aVDm6y5OrcPAgsP9MrAAMmhp1IqMd1EdeX5/0iGknmJHBQ2DST8wxBYHidma6XAq6zdyk
	 BAzDdWwWCo9H8afEbU+ws9xNLe1N3XdAqaLBXb5B+vYQDA/2MahWnQdJAyPwitIK9rhhD
	 2ysGQgssPCMa6T9ADfhZ9QeSk5cLAj+p7iOAmbo1CmZXL357/+1e+1K4nJsmzTdq2hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="A/0tw8h9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 908B8606A32E;
	Fri, 18 Dec 2026 12:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/0tw8h9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E693E1F000D9;
	Fri, 18 Dec 2026 12:24:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797596695;
	bh=f0N6Db/jsaFSY5coI2jV62Hv7fa/dD+teD8+81MTdSs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=A/0tw8h9M7Ea1mDYT1xccJw7Trc7MNZ+O7EOM15Fqn6dLZyGhDKBgRu4ef3SrVh0x
	 qR0tLqk6I++anrcYd2apWa/s1nfV1X7C1p4j8NoB+HYvXB1d0fF8CmFFm77QofHMBz
	 pxszU5+SHd4thikcRg6+b4mHgfJ4FGrIzWcQqGJuwrH8/AeAhuaE6PEHRfkg70lAyo
	 yAN4d4H5jIvdjxa+zoxNgCwE31p5r8z6FqOBKRIIcxf9H/PDRP+98dmOsBdyGfNW4r
	 hbbd/PHy3cYVWaOHYEMf4BloWzMC6NBIazRXvL/I3H/RVh+2XVw8K/5EoZ+GF0q17B
	 LNgcubYfWicqA==
Date: Fri, 18 Dec 2026 12:24:38 +0000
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
	linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH 07/28] mm/memremap: remove the KASAN shadow under the
 hotplug lock on errors
Message-ID: <ayUi_fln7u_-TIqd@gremlin>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-7-294d43c772ab@kernel.org>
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
In-Reply-To: <20261216-fixes_core_4-v1-7-294d43c772ab@kernel.org>

On Wed, Dec 16, 2026 at 09:03:07PM +0100, David Hildenbrand (Arm) wrote:
> pagemap_range() adds the KASAN zero shadow for the range under the
> memory hotplug lock, and pageunmap_range() removes it under that lock.
>
> However, if arch_add_memory() fails, pagemap_range() drops the hotplug
> lock before removing the shadow in the error path.
>
> Consequently, kasan_remove_zero_shadow() can free page tables while ptdump
> walks them, or modify them concurrently with other users of the hotplug
> lock.

Ahh, good old ptdump!

>
> Let's fix it by removing the shadow right after arch_add_memory()
> failed, before dropping the hotplug lock.
>
> This has extremely low urgency and was not reproduced as the setup is
> pretty special. No need to CC stable.

:)

>
> Fixes: 0207df4fa1a8 ("kernel/memremap, kasan: make ZONE_DEVICE with work with KASAN")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/memremap.c | 11 +++++++----
>  1 file changed, 7 insertions(+), 4 deletions(-)
>
> diff --git a/mm/memremap.c b/mm/memremap.c
> index 96e61b93469fb..d5510b133a394 100644
> --- a/mm/memremap.c
> +++ b/mm/memremap.c
> @@ -220,6 +220,12 @@ static int pagemap_range(struct dev_pagemap *pgmap, struct mhp_params *params,
>
>  		error = arch_add_memory(nid, range->start, range_len(range),
>  					params);
> +		if (error) {
> +			kasan_remove_zero_shadow(__va(range->start),
> +						 range_len(range));
> +			mem_hotplug_done();
> +			goto err_kasan;
> +		}
>  	}
>
>  	if (!error) {
> @@ -233,7 +239,7 @@ static int pagemap_range(struct dev_pagemap *pgmap, struct mhp_params *params,
>
>  	mem_hotplug_done();
>  	if (error)
> -		goto err_add_memory;
> +		goto err_kasan;
>
>  	/*
>  	 * Initialization of the pages has been deferred until now in order
> @@ -247,9 +253,6 @@ static int pagemap_range(struct dev_pagemap *pgmap, struct mhp_params *params,
>  		percpu_ref_get_many(&pgmap->ref, pfn_len(pgmap, range_id));
>  	return 0;
>
> -err_add_memory:
> -	if (!is_private)
> -		kasan_remove_zero_shadow(__va(range->start), range_len(range));
>  err_kasan:
>  	pfnmap_untrack(PHYS_PFN(range->start), range_len(range));
>  err_pfn_remap:
>
> --
> 2.56.1
>

--
Cheers, Lorenzo
