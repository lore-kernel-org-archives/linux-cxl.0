Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591375;
	b=I6OQBaXmY3xnoDu87Z4h1Wi0azA3NdpNKk63B08emdG579Sr0WPDwtT0ih22o1Y5O2oL
	 mu+Z6irfh+0+P9sUqjo+jMjOYt8wArBmAA/lpce+NGUUe8EDsueH/JtOFh+rnmEIQ2u0O
	 6uUE0k0rDrpfnkrBPpxlwIxBfaRdxAEToKAO3ddkY5gZnOE4lwC8TmazX8G6g2vm88S65
	 sCN8h19bHXwbkTwPOttydGa851ePA0GzGs8DQJBf2itCtnr6Y30oNLtmb27RpddyCdqEC
	 kRyYP5fgBb1mdlpEQnUKu9mE2H5GNpehM2gGa+WkhWpFXY7yliwirNgY3zDWFVJo/rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591375;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=TFUUboHLSyVY2xeKIE/b4D3yEfKp3IR4CZTVMM67wCk=;
	b=utHLMseM/is1RZgXejm0tjl37JnOllNb4fbHGECXGEKDZTKQhUON+W2LSCSSHVdKxbJw
	 kwmT0WNxrdOSIVSl2+ZONe5L7ucgbFNiI2Om1NDjp33mZij/xR6Mv0iVIxQkivwsb/ta9
	 +piopK+Ushcnz5LjQevuwj8NDTmmij3+e3DD89ULGY9+yAdpAKCICzd1l8aUQbM4joCDM
	 N+8ygttMWBQhcJRBzc5Clce6jPdm4z3rI/j8z62ly5rcQI/rLEeeh7UsKLV/Q88fEJGdR
	 0JcsBLigt1QggXE1frLqP7WeRk1u/kjVzDOsfa3hufOWnLRZPhlvJW/MUT1Y5eRoj0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=OUBURqDt;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B5A3F606A32D;
	Fri, 18 Dec 2026 10:56:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5A3F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=OUBURqDt
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6897D1AED;
	Fri, 18 Dec 2026 02:56:11 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 7F0983F86F;
	Fri, 18 Dec 2026 02:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797591374; bh=uQ6XGx0VCZsN5EVsjrgRcePz7VjdXeVa41V57q/+VY4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=OUBURqDtYfQSGnjQwHvGju52leZHYVcpa+nV1DICNjoZxIIQJuSEfj3MdunhZjhzn
	 XTm/gsWlAOWTHZwdxEoqodkjQl1OmqufO9FRZiiisgaDuhCAUc6o5gIiIU+fUA4vps
	 pwXjzxEbyLJ2NPfoh+lytDESHzs3yQVnFrihPpyQ=
Date: Fri, 18 Dec 2026 10:56:02 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Balbir Singh <balbirs@nvidia.com>,
	Yang Yang <yang.yang29@zte.com.cn>, Xu Xin <xu.xin@linux.dev>,
	Xiaokai Ran <ran.xiaokai@zte.com.cn>,
	Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>,
	Andrey Ryabinin <ryabinin.a.a@gmail.com>,
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Hugh Dickins <hughd@google.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	John Hubbard <jhubbard@nvidia.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Naman Jain <namjain@linux.microsoft.com>,
	Michael Kelley <mhklinux@outlook.com>,
	Roman Kisel <romank@linux.microsoft.com>,
	Dave Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>, Muchun Song <muchun.song@linux.dev>,
	Dave Jiang <dave.jiang@intel.com>,
	Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>,
	Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Wei Yang <richard.weiyang@gmail.com>, linux-fsdevel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org, Chris Mason <mason@kernel.org>,
	stable@vger.kernel.org
Subject: Re: [PATCH 11/28] mm/gup: don't treat truncated folios as
 non-secretmem in GUP-fast
Message-ID: <ayURQvZbirqoPWr-@e129823.arm.com>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-11-294d43c772ab@kernel.org>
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
In-Reply-To: <20261216-fixes_core_4-v1-11-294d43c772ab@kernel.org>

LGTM.

Reviewed-by: Yeoreum Yun <yeoreum.yun@arm.com>

On Wed, Dec 16, 2026 at 09:03:11PM +0100, David Hildenbrand (Arm) wrote:
> GUP-fast must not grab secretmem folios, as they do not have a direct map.
> Since commit c494788faffe ("mm/gup: fix GUP-fast fallback for
> NULL-mapping order-0 folios"), gup_fast_folio_allowed() treats a small
> folio without a mapping as not being secretmem, assuming that secretmem
> folios always have a mapping.
> 
> However, truncation clears folio->mapping while GUP-fast might already
> hold a folio reference, and secretmem only restores the direct map
> afterwards, in ->free_folio(). Consequently, GUP-fast can return a
> secretmem page that is not in the direct map, and the kernel can oops
> when accessing it. This only triggers if IPIs during TLB flush do not sync
> with GUP-fast.
> 
> Let's fix it by detecting concurrent unmapping+truncation by looking at
> the folio mapcount: if the folio is now unmapped, we must reject GUP-fast
> and fall back to the slow path.
> 
> This has low urgency, as the race window is tiny. Still CC stable, as
> unprivileged users can trigger it and it is easy to backport.
> 
> Fixes: c494788faffe ("mm/gup: fix GUP-fast fallback for NULL-mapping order-0 folios")
> Reported-by: Chris Mason <mason@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/gup.c | 15 +++++++++------
>  1 file changed, 9 insertions(+), 6 deletions(-)
> 
> diff --git a/mm/gup.c b/mm/gup.c
> index 86a9447d3ca91..b3a914ff041f0 100644
> --- a/mm/gup.c
> +++ b/mm/gup.c
> @@ -2922,13 +2922,16 @@ static bool gup_fast_folio_allowed(struct folio *folio, unsigned int flags)
>  	 * determine whether the folio is file-backed, so a long-term writable
>  	 * pin must fall back to the slow path.
>  	 *
> -	 * Otherwise, a NULL mapping proves this is not a secretmem folio
> -	 * (secretmem folios always have a valid mapping to the secretmem
> -	 * inode's address_space), so in that case, we can continue with the
> -	 * fast path.
> +	 * Otherwise, a folio that is still mapped cannot be a secretmem folio,
> +	 * as truncation unmaps folios before clearing their mapping.
>  	 */
> -	if (!mapping)
> -		return !reject_file_backed;
> +	if (!mapping) {
> +		if (reject_file_backed)
> +			return false;
> +		/* Pairs with the fully-ordered atomic in __folio_remove_rmap(). */
> +		smp_rmb();
> +		return folio_mapped(folio);
> +	}
>  
>  	/* Anonymous folios pose no problem. */
>  	mapping_flags = (unsigned long)mapping & FOLIO_MAPPING_FLAGS;
> 
> -- 
> 2.56.1
> 
> 

-- 
Sincerely,
Yeoreum Yun
