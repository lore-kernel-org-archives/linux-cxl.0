Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595216;
	b=M4qq/aVwIcqToEcIjYH9S67FngFqoG1SczWM8z02vXiAHq7FoZ7eMBEf9Il1O/+6ZCf9
	 uTkkL0ekNgakLRRIwrwjivgJCVm2hzLVzEelrzmJcpQ+cX846x0jDforRKSkJwZ3nwoNR
	 rqYqXJDkD8XU/ysIUUo8GjnBSSt/UjbXcL3Ka3GVFwJ1z5xWcQgNkfZX01gfkG29AnMcn
	 MVPUQcmjs1c3BKC2GEXrB9GBVKc5EB422gjT1Mq7NX0B0GNQNnAgyWY+fCuPIjm7tgKCa
	 KxXXG+0KBOElP1Vom1LwfZF2YckzevoAEN/N12Zy47OSnLxtxYrnf91ZBmNEPsmJxPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595216;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ie5UaAzh5kh5l8trgqr514PWojHAIc6Zj/6/d0Tfwbc=;
	b=HWfxVA9hjj5mffbF00hiJakcU1e/toHTBMSQqoF5lONsoXOmp61CX+VQ5jA+rLFTyFuL
	 pwlZAhgEJRcXCFFRUeUq0YpWf26UfKzG4CzPrhVGGsO6q5KwLTbcQsL3fXzrQv4GQgB/s
	 m8gpqJS4RK9LfX+2uye5BrrrmzgwWR+LPcsZyLojtlWX1unygiIJqtPBeEpOts/IGhS6k
	 gs2Si1vz/RiWtDRhT1sFyxCABeh/xIf6sQ8qVtJOIIyXjtRQ4bX1PqkBSjsTBnDcpmyQv
	 E4psX5tV5a46W4IRofJkUzsEhXHS2zJYybQOlmnQX/+1td+SkCyE6S3buTrexTA0lQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VdSa0Prl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E8C2606A32F;
	Fri, 18 Dec 2026 12:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VdSa0Prl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A77D01F000DC;
	Fri, 18 Dec 2026 12:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797595215;
	bh=ie5UaAzh5kh5l8trgqr514PWojHAIc6Zj/6/d0Tfwbc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VdSa0PrlkBYvikChHkB4AfGENudW6toRkVD10jgvoUeKnKv3aFcbIVrQF1WIKhbYS
	 R//3b9B3FaSBDe9BZJItrhoRZTdiZFTAgCzdkM8Asu/oPuwEwFpk++Q5JOobQtUWPl
	 XwZgME6Eutkcsn1H7M9EXb6Nm45WH47TFpZTMZRti/1kgCXW+Dsu/UY1AoRheKQAj8
	 /o/18zvO+t1qNFhfydGdEjebbkOzwBqcV0Clo2mB8t30nLG47imayArvF4wtyk2eVn
	 EwRIuZ7D9s/6WRBizYkdWGKpixUIMDlolf03Nux6yYxRs4VO6zvKdHDS730tbb5lVL
	 9B+EExTC2r3Kw==
Date: Fri, 18 Dec 2026 12:00:03 +0000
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
Subject: Re: [PATCH 03/28] mm/migrate_device: fix splitting the fault folio
Message-ID: <ayUgEAK62VUFj7gg@gremlin>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-3-294d43c772ab@kernel.org>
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
In-Reply-To: <20261216-fixes_core_4-v1-3-294d43c772ab@kernel.org>

On Wed, Dec 16, 2026 at 09:03:03PM +0100, David Hildenbrand (Arm) wrote:
> When migrate_vma_collect_huge_pmd() cannot migrate a PMD-mapped
> device-private folio as a whole, it tries splitting it.
>
> However, the fault handler already holds a reference on the fault folio,
> so if we take another one, split_folio() will just fail. And even if it
> succeeded, the lock and the reference of the fault handler would not move
> along with the fault page. We really must use split_huge_page() on the
> fault page instead of split_folio(), like migrate_vma_split_folio()
> already does.
>
> Let's fix it by splitting through migrate_vma_split_folio(). Then retry,
> so migrate_vma_collect_pmd() looks up the fault folio again. Retrying after
> splitting makes the check for pmd_none() unnecessary.
>
> In migrate_vma_split_unmapped_folio(), drop our reference temporarily
> around the split; the lock and the reference of the fault handler stay
> with the head page, which is the fault page for a PMD fault.
>
> Factor out lookup of the fault folio from the fault page in
> fault_page_folio(), so we can reuse that.
>
> Reproduced with test_hmm by faulting in a device-private THP with
> HMM_DMIRROR_FLAG_FAIL_ALLOC set: folio_split_unmapped() fails with
> -EAGAIN.
>
> This has low urgency, as no in-tree driver migrates only part of a
> PMD-mapped device-private folio on a fault, and only test_hmm falls back
> to order-0 destination pages. No need to CC stable.
>
> Fixes: a30b48bf1b24 ("mm/migrate_device: implement THP migration of zone device pages")
> Fixes: 4265d67e405a ("mm/migrate_device: add THP splitting during migration")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Looks sensible so:

Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/migrate_device.c | 41 ++++++++++++++++++++++++++++-------------
>  1 file changed, 28 insertions(+), 13 deletions(-)
>
> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> index c7c7752657298..4f2f9f5576005 100644
> --- a/mm/migrate_device.c
> +++ b/mm/migrate_device.c
> @@ -73,6 +73,11 @@ static int migrate_vma_collect_hole(unsigned long start,
>  	return 0;
>  }
>
> +static struct folio *fault_page_folio(struct page *fault_page)
> +{
> +	return fault_page ? page_folio(fault_page) : NULL;
> +}
> +
>  /**
>   * migrate_vma_split_folio() - Helper function to split a THP folio
>   * @folio: the folio to split
> @@ -86,8 +91,8 @@ static int migrate_vma_collect_hole(unsigned long start,
>  static int migrate_vma_split_folio(struct folio *folio,
>  				   struct page *fault_page)
>  {
> +	struct folio *fault_folio = fault_page_folio(fault_page);
>  	int ret;
> -	struct folio *fault_folio = fault_page ? page_folio(fault_page) : NULL;
>
>  	/*
>  	 * The lock and the reference of the fault handler stay with the
> @@ -222,14 +227,17 @@ static int migrate_vma_collect_huge_pmd(pmd_t *pmdp, unsigned long start,
>  	spin_unlock(ptl);
>  	if (!folio_test_large(folio))
>  		goto done;
> -	ret = split_folio(folio);
> -	if (fault_folio != folio)
> +	/*
> +	 * migrate_vma_split_folio() expects folios other than the fault folio
> +	 * to be referenced and unlocked.
> +	 */
> +	if (folio == fault_folio)
> +		folio_put(folio);
> +	else
>  		folio_unlock(folio);
> -	folio_put(folio);
> -	if (ret)
> +	if (migrate_vma_split_folio(folio, migrate->fault_page))
>  		return migrate_vma_collect_skip(start, end, walk);
> -	if (pmd_none(pmdp_get_lockless(pmdp)))
> -		return migrate_vma_collect_hole(start, end, -1, walk);
> +	return -EAGAIN;
>
>  done:
>  	return -ENOENT;
> @@ -250,8 +258,7 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
>
>  again:
>  	/* The fault page is in another folio once its folio has been split */
> -	fault_folio = migrate->fault_page ?
> -		page_folio(migrate->fault_page) : NULL;
> +	fault_folio = fault_page_folio(migrate->fault_page);
>
>  	/* [start, addr) is collected if we get here after splitting a folio */
>  	if (pmd_trans_huge(*pmdp) || !pmd_present(*pmdp)) {
> @@ -608,8 +615,7 @@ static unsigned long migrate_device_unmap(unsigned long *src_pfns,
>  					  unsigned long npages,
>  					  struct page *fault_page)
>  {
> -	struct folio *fault_folio = fault_page ?
> -		page_folio(fault_page) : NULL;
> +	struct folio *fault_folio = fault_page_folio(fault_page);
>  	unsigned long i, restore = 0;
>  	bool allow_drain = true;
>  	unsigned long unmapped = 0;
> @@ -981,6 +987,7 @@ static bool migrate_vma_split_pmd_one(struct folio *folio,
>  static int migrate_vma_split_unmapped_folio(struct migrate_vma *migrate,
>  		unsigned long idx, struct folio *folio)
>  {
> +	struct folio *fault_folio = fault_page_folio(migrate->fault_page);
>  	struct rmap_walk_control rwc = {
>  		.rmap_one = migrate_vma_split_pmd_one,
>  	};
> @@ -991,7 +998,16 @@ static int migrate_vma_split_unmapped_folio(struct migrate_vma *migrate,
>
>  	/* Process all PMD migration entries installed by try_to_migrate(). */
>  	rmap_walk(folio, &rwc);
> +
> +	/*
> +	 * The fault handler holds a reference on the fault folio. Drop our
> +	 * reference for splitting.
> +	 */
> +	if (folio == fault_folio)
> +		folio_put(folio);
>  	ret = folio_split_unmapped(folio, 0);
> +	if (folio == fault_folio)
> +		folio_get(folio);
>  	if (ret)
>  		return ret;
>  	migrate->src[idx] &= ~MIGRATE_PFN_COMPOUND;
> @@ -1374,8 +1390,7 @@ static void __migrate_device_finalize(unsigned long *src_pfns,
>  				      unsigned long npages,
>  				      struct page *fault_page)
>  {
> -	struct folio *fault_folio = fault_page ?
> -		page_folio(fault_page) : NULL;
> +	struct folio *fault_folio = fault_page_folio(fault_page);
>  	unsigned long i;
>
>  	for (i = 0; i < npages; i++) {
>
> --
> 2.56.1
>

--
Cheers, Lorenzo
