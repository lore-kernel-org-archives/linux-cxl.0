Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024149;
	b=ZUtDksQ8Oq0XWNKmDDYKc2t4awXLLWMWEYAJ05WBOyKAxxXEotEL7n0z3XfoSnMVEjcT
	 Tp3l6UhDwMqH2Cj+2Jl5XBgZwmL/sMVZwi7qsuAW859Thtd68zRroLTRdtfpnvNgSO+ar
	 6/oTdBf3H1aqcm9RO0drWanxRaB/wz+yQ3iINkUx/tponVtpdbsa3u1O+m0rODMMwK42m
	 Kc97ZgBmQpN24wFpco5+Y3c3ZXybxCbT2x+SX32cICG8Qf+JFswTxHRYygL8MrZ+Il2Z3
	 abOZdzE2S8A1tedmK+vEkwIaRTDauwsPGVEBw9qZRq3wj8dvCY+eOvkye1/5FAVX7iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024149;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5UMEuU8u1Z/CDSqu8YX2ak2WyUocA7YWx3xVqzcQFhg=;
	b=VsJ9V2vXfB2q5+eyaPAHWBpaUyjeQY4ytwzstmfEor2+NsTZ5xMzBHJHCfcw3VO0doCy
	 iXGMYZQg0Q/L9IHYGQPuV5l94TLz7/y/2aUZEQcBFlV0crrF7WgdFZsLE2JSm80G3KoJa
	 1AJkL3ZdeVd60eSuURN9Xt9KJI8UTOl3i4uMDPh8XhA8Zzb2MkHzuBQ2x7kfxsOjJRrCn
	 DOyVCUxMVDwbYG4qFw2A3jMeswBVJ6sVrCFxCc7bs0OQKQFHZvaaADlUSGmfEDxFPB+I4
	 EtWaqomkq/YdiKPV1t5Cyglltv3Jq/gxMltMJ7xXE6sEQDCNBKap5Scsto3e2XykguA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eDmGEhW5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B296F606A31A;
	Fri, 11 Dec 2026 21:22:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eDmGEhW5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBF481F01562;
	Fri, 11 Dec 2026 21:22:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797024149;
	bh=5UMEuU8u1Z/CDSqu8YX2ak2WyUocA7YWx3xVqzcQFhg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eDmGEhW5u4JnE4W+lSEmXySNtxV+G1oP7+4/cxmz8nGj027wvFnTXqh1GZVNzGU65
	 ibplHNxSJSuwlvW32mQNYqjvtLwlfp7wx068I3+0PM8LiGt/n1d30IPsRJsByuaPKO
	 rC7a6f1EqqPikK/OdlRV+R6iBAsN/O8GGX3NisbKjrSeirHqqDK8d0QHgX4TncBr8Y
	 S5UpahnO3K3Wwv+9VQAg0gdwdqK9MaWzhtIvcpj7/xG+aq4lh+GF3/l1gsi/oYl3Rq
	 YyE29TrrExCshkPU321DcfRcs77zrROdu/a5iMJ1x/nI9McrPkW8eQV3EwR5ql0Tme
	 Hv9yvL7fXwf3g==
Date: Fri, 11 Dec 2026 21:22:27 +0000
From: Harry Yoo <harry@kernel.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Mike Rapoport <rppt@kernel.org>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, David Hildenbrand <david@kernel.org>, 
	Oscar Salvador <osalvador@suse.de>, Wu Fengguang <fengguang.wu@intel.com>, 
	Haicheng Li <haicheng.li@linux.intel.com>, Andi Kleen <andi.kleen@intel.com>, 
	Christoph Lameter <cl@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Zi Yan <ziy@nvidia.com>, linux-mm@kvack.org, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, linux-cxl@vger.kernel.org, Chris Mason <mason@kernel.org>, 
	stable@vger.kernel.org
Subject: Re: [PATCH 1/2] mm/page_alloc: uncharge non-compound pages before put
Message-ID: <axxjzFKjp_qoj5e1@kernel.org>
References: <20261211-pgalloc-ai-hotfixes-pt2-v1-0-37c5a6be380c@kernel.org>
 <20261211-pgalloc-ai-hotfixes-pt2-v1-1-37c5a6be380c@kernel.org>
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
In-Reply-To: <20261211-pgalloc-ai-hotfixes-pt2-v1-1-37c5a6be380c@kernel.org>

On Fri, Dec 11, 2026 at 06:42:02PM +0100, Vlastimil Babka (SUSE) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> __free_pages() leaks the memcg charge for all but the first page of a
> non-compound high-order page if it doesn't drop the last reference.
> 
> A __GFP_ACCOUNT allocation charges 1 << order pages but sets memcg_data on
> the first page only. If a speculative reference makes put_page_testzero()
> fail, ___free_pages() frees the remaining pages without uncharging them,
> and the last put uncharges the first page as an order-0 page:
>
>     __free_pages(page, order)          speculative reference
>     =========================          =====================
>                                        folio_try_get()
>     ___free_pages()
>       put_page_testzero()  /* false */
>       __free_frozen_pages(page + (1 << order), order)
>         __free_pages_prepare()
>           PageMemcgKmem()  /* false */
>                                        folio_put()
>                                          __folio_put()
>                                            mem_cgroup_uncharge()
>                                              uncharge_folio()
>                                                nr_pages = 1
>                                                memcg_data = 0
> 
> The fix used here is to uncharge the whole allocation in ___free_pages()
> before dropping the reference.
> 
> Fixes: e320d3012d25 ("mm/page_alloc.c: fix freeing non-compound pages")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> ---

reminding myself how problematic the interaction between non-compound
high-order pages and speculative reference was...

The fix looks correct to me, so:
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

>  mm/page_alloc.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index 2fef4092c913..01d3b0eb76b9 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -5599,6 +5599,10 @@ static void ___free_pages(struct page *page, unsigned int order,
>  	/* get alloc tag in case the page is released by others */
>  	struct alloc_tag *tag = pgalloc_tag_get(page);
>  
> +	/* uncharge before we drop reference, put_page() assumes order 0 */
> +	if (order && !head && memcg_kmem_online() && PageMemcgKmem(page))
> +		__memcg_kmem_uncharge_page(page, order);
> +
>  	if (put_page_testzero(page))
>  		__free_frozen_pages(page, order, fpi_flags);
>  	else if (!head) {

-- 
Cheers,
Harry / Hyeonggon
