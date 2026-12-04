Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.205
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349283;
	b=BfzUv3sktXqYbtQTt7iTXE6lbeRzOnA7Rsgh0hPUd3ri5h/dqa79Op+8u+frr9h6ccLo
	 OzEYRxVf57VpGxzz2VQQi/oQ3hHsQhbTckOc5kbGhK65+HHv1uJCQyjE0yuAkCHaD9K6S
	 PuRsTlgx8nyxF1FbxJpJj3avmZUJtNEcfb2v9fAAnAjiPhy63qFe9ZIbov0zujx3lBjjJ
	 OQJZkP2xWTLfd3tbg31NCg1zaF8XQOTPbcNe7mMWuQOOgcTOK+AwKBhg3xHuFkspWwQ1S
	 EltreQw2b3RdYcpQnUy4kWZ2gnMntXIRbaXZS0oGww+BQKvnhW8qXn0jyOiGS7KX9/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349283;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9PjY/5RMyrNKZQRguJMDb31EBn1Sa+deXTkstOHUiYE=;
	b=x5ab21XqJzoKOg87Jm28FjBH8NHKJvG+7e6unekwlM45RHBdr92iCyYNvYhY5iq9fKfa
	 RoUFb9L8oicZW9vAsghZIXG0jahD20vVmlSBxyotoAOjyTFYTWsFMjv/76mK6/qGSMSPm
	 c4YEHODAAYRiOVkg7IzVDaPIeOF+iCjdAsfzvnYRXbLYOKmubelYaWlzAevwueRA3rFcQ
	 IhlYMcOg9vguboXfCzKGXnA5hWojPIYdaOLF3fG7y90ZG99FqjPyip1f/cMWSfu0hz5hB
	 QsdaXhTqh7UiWVbP1379O++uRe0tTvKUKaOpb2tcS7oi0W6FgkMvJ7iajSuIrRbjKMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Vp06BP7n;
	arc=none smtp.remote-ip=95.215.58.205
Received: from mta1.migadu.com (out-205.mta1.migadu.com [95.215.58.205])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CDAD606A32C
	for <linux-cxl@vger.kernel.org>; Fri,  4 Dec 2026 01:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CDAD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Vp06BP7n
X-Envelope-To: linux-cxl@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zduADO8axO4fg97fXISpr57BUvFk8ZtWBfPvXONi9IE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796349279; v=1; x=1796954079;
 b=Vp06BP7nushDVRcKolx4oeZGu0AO0FeQJG7RGgOJQFVZEcFxjnxWkCmY5zf6itR4OkYxCLmV
 s+78h9vRsDKweSwW2R70EaStpqSKNVW79kG7e3vf4828jlP3N14EJicNphLnfThI6WM61ggtOp8
 yL+G4ok1bHGhVyyjYA0QBID0=
X-Envelope-To: linux-cxl@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id ccc2c8f51ef38293;
	Fri, 04 Dec 2026 01:54:38 +0000
X-Mizu-Trace-ID: ccc2c8f51ef38293
X-Migadu-Flow: FLOW_OUT
From: "Xu Xin (vivo)" <xu.xin@linux.dev>
To: david@kernel.org
Cc: Felix.Kuehling@amd.com,
	James.Bottomley@HansenPartnership.com,
	airlied@redhat.com,
	akpm@linux-foundation.org,
	alex.sierra@amd.com,
	alex@shazbot.org,
	apopple@nvidia.com,
	ast@kernel.org,
	axelrasmussen@google.com,
	balbirs@nvidia.com,
	baohua@kernel.org,
	baolin.wang@linux.alibaba.com,
	baoquan.he@linux.dev,
	bigeasy@linutronix.de,
	byungchul@sk.com,
	chengming.zhou@linux.dev,
	cl@gentwo.org,
	clrkwllms@kernel.org,
	dave.jiang@intel.com,
	dave@stgolabs.net,
	dev.jain@arm.com,
	djbw@kernel.org,
	gorcunov@gmail.com,
	gourry@gourry.net,
	hagen@jauu.net,
	hao.li@linux.dev,
	harry@kernel.org,
	hughd@google.com,
	jack@suse.cz,
	jannh@google.com,
	jgg@ziepe.ca,
	jhubbard@nvidia.com,
	joshua.hahnjy@gmail.com,
	kas@kernel.org,
	kasong@tencent.com,
	kraxel@redhat.com,
	lance.yang@linux.dev,
	liam@infradead.org,
	linmiaohe@huawei.com,
	linux-cxl@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-rt-devel@lists.linux.dev,
	ljs@kernel.org,
	manfred@colorfullife.com,
	mason@kernel.org,
	matthew.brost@intel.com,
	mgorman@suse.de,
	mhocko@suse.com,
	muchun.song@linux.dev,
	nico.pache@linux.dev,
	osalvador@suse.de,
	peterx@redhat.com,
	qi.zheng@linux.dev,
	rakie.kim@sk.com,
	riel@surriel.com,
	rientjes@google.com,
	roman.gushchin@linux.dev,
	rostedt@goodmis.org,
	rppt@kernel.org,
	ryan.roberts@arm.com,
	shakeel.butt@linux.dev,
	shivankg@amd.com,
	shy828301@gmail.com,
	sj@kernel.org,
	song@kernel.org,
	stevensd@chromium.org,
	surenb@google.com,
	usama.arif@linux.dev,
	vbabka@kernel.org,
	vivek.kasireddy@intel.com,
	wangkefeng.wang@huawei.com,
	weixugc@google.com,
	willy@infradead.org,
	xu.xin@linux.dev,
	ying.huang@linux.alibaba.com,
	yuanchu@google.com,
	ziy@nvidia.com,
	zokeefe@google.com
Subject: Re: [PATCH 29/32] mm/ksm: use a migration counter to detect KSM folio migration
Date: Fri,  4 Dec 2026 09:54:09 +0800
Message-Id: <20261204015409.492628-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261129-fixes_core_3-v1-29-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-29-f66094116801@kernel.org>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> ksm_get_folio() holds no reference on the folio referenced by
> stable_node->kpfn. If the folio at stable_node->kpfn is no longer our KSM
> folio, it was either freed or migrated. When freed, we can drop the
> stable node; when migrated, we have to look again for the migrated
> folio.
> 
> However, a second migration might have migrated the KSM folio back to
> the very same page in the meantime: stable_node->kpfn would be
> effectively unchanged and the KSM folio is still alive.
> 
> Consequently, we might remove the stable node of a KSM folio that is
> still mapped, resulting in a use-after-free of the stable node, for
> example, in rmap_walk_ksm().
> 
> Let's fix it by storing a migration counter in the upper bits of
> stable_node->kpfn, incremented on each migration of the KSM folio. The
> existing check whether the value changed will then also detect a KSM
> folio that migrated back, and a freed KSM folio will still be detected
> as such.
> 
> As a pfn never needs more than 64 - PAGE_SHIFT bits, convert
> stable_node->kpfn to a u64, and use the remaining PAGE_SHIFT bits (at
> least 12) for the counter. A wrap-around would require 4096 migrations
> of the KSM folio while ksmd is between two reads in ksm_get_folio():
> not relevant in practice, because even two migrations back and forth
> would be hard to hit.
> 
> This change doesn't grow the size of a stable node on 64-bit, which is
> what we care about. We don't care about 32-bit and likely we should make
> KSM 64-bit-only soon.
> 
> Note that on 32-bit, the pfn will always reside in the lower 32 bits,
> and every update changes the upper 32 bits, which hold the counter. So
> even if we read a value torn by a concurrent update (2x32-bit accesses),
> the pfn will be valid, and due to the existing barriers, the value
> cannot look unchanged after a migration.
> 
> Rename stable_node->kpfn to stable_node->kpfn_seq to catch all users,
> and add helpers to access the pfn.
> 
> This has low urgency, as it should be extremely hard to hit in practice.
> As this was not reproducible and wasn't reported so far, and the change
> is not trivial to backport, let's not CC stable.

Yes, It's very unlikely to happen and I have never met it at least.

> 
> Fixes: c8d6553b9580 ("ksm: make KSM page migration possible")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/ksm.c | 89 +++++++++++++++++++++++++++++++++++++++++++++++-----------------
>  1 file changed, 66 insertions(+), 23 deletions(-)
>

Reviewed-by: Xu Xin (vivo) <xu.xin@linux.dev>


 
> diff --git a/mm/ksm.c b/mm/ksm.c
> index fe7b3b60540db..33c270aae3285 100644
> --- a/mm/ksm.c
> +++ b/mm/ksm.c
> @@ -152,10 +152,11 @@ struct ksm_scan {
>   * @hlist_dup: linked into the stable_node->hlist with a stable_node chain
>   * @list: linked into migrate_nodes, pending placement in the proper node tree
>   * @hlist: hlist head of rmap_items using this ksm page
> - * @kpfn: page frame number of this ksm page (perhaps temporarily on wrong nid)
> + * @kpfn_seq: page frame number of this ksm page (perhaps temporarily on wrong
> + *	      nid), with a migration counter in the upper bits
>   * @chain_prune_time: time of the last full garbage collection
>   * @rmap_hlist_len: number of rmap_item entries in hlist or STABLE_NODE_CHAIN
> - * @nid: NUMA node id of stable tree in which linked (may not match kpfn)
> + * @nid: NUMA node id of stable tree in which linked (may not match the pfn)
>   */
>  struct ksm_stable_node {
>  	union {
> @@ -170,7 +171,7 @@ struct ksm_stable_node {
>  	};
>  	struct hlist_head hlist;
>  	union {
> -		unsigned long kpfn;
> +		u64 kpfn_seq;
>  		unsigned long chain_prune_time;
>  	};
>  	/*
> @@ -844,6 +845,39 @@ static struct page *get_mergeable_page(struct ksm_rmap_item *rmap_item)
>  	return page;
>  }
>  
> +/*
> + * The upper bits of stable_node->kpfn_seq count migrations of the ksm page, so
> + * ksm_get_folio() can detect a ksm page that migrated back to the same pfn.
> + */
> +#define KSM_KPFN_SEQ_SHIFT	(64 - PAGE_SHIFT)
> +#define KSM_KPFN_PFN_MASK	((1ULL << KSM_KPFN_SEQ_SHIFT) - 1)
> +
> +static inline unsigned long ksm_kpfn_pfn(u64 kpfn_seq)
> +{
> +	return kpfn_seq & KSM_KPFN_PFN_MASK;
> +}
> +
> +static inline unsigned long stable_node_pfn(const struct ksm_stable_node *node)
> +{
> +	return ksm_kpfn_pfn(READ_ONCE(node->kpfn_seq));
> +}
> +
> +static inline void stable_node_init_pfn(struct ksm_stable_node *node,
> +		unsigned long pfn)
> +{
> +	node->kpfn_seq = pfn;
> +}
> +
> +static inline void stable_node_migrate_pfn(struct ksm_stable_node *node,
> +		unsigned long pfn)
> +{
> +	u64 kpfn_seq = node->kpfn_seq;
> +
> +	kpfn_seq &= ~KSM_KPFN_PFN_MASK;
> +	kpfn_seq += 1ULL << KSM_KPFN_SEQ_SHIFT;
> +	WRITE_ONCE(node->kpfn_seq, kpfn_seq | pfn);
> +}
> +
>  /*
>   * This helper is used for getting right index into array of tree roots.
>   * When merge_across_nodes knob is set to 1, there are only two rb-trees for
> @@ -855,6 +889,11 @@ static inline int get_kpfn_nid(unsigned long kpfn)
>  	return ksm_merge_across_nodes ? 0 : NUMA(pfn_to_nid(kpfn));
>  }
>  
> +static inline bool stable_node_nid_consistent(const struct ksm_stable_node *node)
> +{
> +	return get_kpfn_nid(stable_node_pfn(node)) == NUMA(node->nid);
> +}
> +
>  static struct ksm_stable_node *alloc_stable_node_chain(struct ksm_stable_node *dup,
>  						   struct rb_root *root)
>  {
> @@ -906,7 +945,8 @@ static void remove_node_from_stable_tree(struct ksm_stable_node *stable_node)
>  	hlist_for_each_entry(rmap_item, &stable_node->hlist, hlist) {
>  		if (rmap_item->hlist.next) {
>  			ksm_pages_sharing--;
> -			trace_ksm_remove_rmap_item(stable_node->kpfn, rmap_item, rmap_item->mm);
> +			trace_ksm_remove_rmap_item(stable_node_pfn(stable_node),
> +						   rmap_item, rmap_item->mm);
>  		} else {
>  			ksm_pages_shared--;
>  		}
> @@ -932,7 +972,7 @@ static void remove_node_from_stable_tree(struct ksm_stable_node *stable_node)
>  	BUILD_BUG_ON(STABLE_NODE_DUP_HEAD <= &migrate_nodes);
>  	BUILD_BUG_ON(STABLE_NODE_DUP_HEAD >= &migrate_nodes + 1);
>  
> -	trace_ksm_remove_ksm_page(stable_node->kpfn);
> +	trace_ksm_remove_ksm_page(stable_node_pfn(stable_node));
>  	if (stable_node->head == &migrate_nodes)
>  		list_del(&stable_node->list);
>  	else
> @@ -969,13 +1009,13 @@ static struct folio *ksm_get_folio(struct ksm_stable_node *stable_node,
>  {
>  	struct folio *folio;
>  	void *expected_mapping;
> -	unsigned long kpfn;
> +	u64 kpfn_seq;
>  
>  	expected_mapping = (void *)((unsigned long)stable_node |
>  					FOLIO_MAPPING_KSM);
>  again:
> -	kpfn = READ_ONCE(stable_node->kpfn); /* Address dependency. */
> -	folio = pfn_folio(kpfn);
> +	kpfn_seq = READ_ONCE(stable_node->kpfn_seq); /* Address dependency. */
> +	folio = pfn_folio(ksm_kpfn_pfn(kpfn_seq));
>  	if (READ_ONCE(folio->mapping) != expected_mapping)
>  		goto stale;
>  
> @@ -1031,10 +1071,12 @@ static struct folio *ksm_get_folio(struct ksm_stable_node *stable_node,
>  	 * We come here from above when folio->mapping or the swapcache flag
>  	 * suggests that the node is stale; but it might be under migration.
>  	 * We need smp_rmb(), matching the smp_wmb() in folio_migrate_ksm(),
> -	 * before checking whether node->kpfn has been changed.
> +	 * before checking whether node->kpfn_seq has been changed. Due to the
> +	 * migration counter, a ksm page that migrated back to the same pfn
> +	 * changes node->kpfn_seq as well.
>  	 */
>  	smp_rmb();
> -	if (READ_ONCE(stable_node->kpfn) != kpfn)
> +	if (READ_ONCE(stable_node->kpfn_seq) != kpfn_seq)
>  		goto again;
>  	remove_node_from_stable_tree(stable_node);
>  	return NULL;
> @@ -1984,8 +2026,7 @@ static struct folio *stable_tree_search(struct page *page)
>  				goto again;
>  			folio_unlock(tree_folio);
>  
> -			if (get_kpfn_nid(stable_node_dup->kpfn) !=
> -			    NUMA(stable_node_dup->nid)) {
> +			if (!stable_node_nid_consistent(stable_node_dup)) {
>  				folio_put(tree_folio);
>  				goto replace;
>  			}
> @@ -2149,7 +2190,7 @@ static struct ksm_stable_node *stable_tree_insert(struct folio *kfolio)
>  		return NULL;
>  
>  	INIT_HLIST_HEAD(&stable_node_dup->hlist);
> -	stable_node_dup->kpfn = kpfn;
> +	stable_node_init_pfn(stable_node_dup, kpfn);
>  	stable_node_dup->rmap_hlist_len = 0;
>  	DO_NUMA(stable_node_dup->nid = nid);
>  	if (!need_chain) {
> @@ -2316,8 +2357,7 @@ static void cmp_and_merge_page(struct page *page, struct ksm_rmap_item *rmap_ite
>  	stable_node = folio_stable_node(folio);
>  	if (stable_node) {
>  		if (stable_node->head != &migrate_nodes &&
> -		    get_kpfn_nid(READ_ONCE(stable_node->kpfn)) !=
> -		    NUMA(stable_node->nid)) {
> +		    !stable_node_nid_consistent(stable_node)) {
>  			stable_node_dup_del(stable_node);
>  			stable_node->head = &migrate_nodes;
>  			list_add(&stable_node->list, stable_node->head);
> @@ -3416,11 +3456,12 @@ void folio_migrate_ksm(struct folio *newfolio, struct folio *folio)
>  
>  	stable_node = folio_stable_node(folio);
>  	if (stable_node) {
> -		VM_BUG_ON_FOLIO(stable_node->kpfn != folio_pfn(folio), folio);
> -		WRITE_ONCE(stable_node->kpfn, folio_pfn(newfolio));
> +		VM_BUG_ON_FOLIO(stable_node_pfn(stable_node) !=
> +				folio_pfn(folio), folio);
> +		stable_node_migrate_pfn(stable_node, folio_pfn(newfolio));
>  		/*
>  		 * newfolio->mapping was set in advance; now we need smp_wmb()
> -		 * to make sure that the new stable_node->kpfn is visible
> +		 * to make sure that the new stable_node->kpfn_seq is visible
>  		 * to ksm_get_folio() before it can see that folio->mapping
>  		 * has gone stale (or that the swapcache flag has been cleared).
>  		 */
> @@ -3445,11 +3486,12 @@ static bool stable_node_dup_remove_range(struct ksm_stable_node *stable_node,
>  					 unsigned long start_pfn,
>  					 unsigned long end_pfn)
>  {
> -	if (stable_node->kpfn >= start_pfn &&
> -	    stable_node->kpfn < end_pfn) {
> +	const unsigned long pfn = stable_node_pfn(stable_node);
> +
> +	if (pfn >= start_pfn && pfn < end_pfn) {
>  		/*
>  		 * Don't ksm_get_folio, page has already gone:
> -		 * which is why we keep kpfn instead of page*
> +		 * which is why we keep the pfn instead of page*
>  		 */
>  		remove_node_from_stable_tree(stable_node);
>  		return true;
> @@ -3505,8 +3547,9 @@ static void ksm_check_stable_tree(unsigned long start_pfn,
>  		}
>  	}
>  	list_for_each_entry_safe(stable_node, next, &migrate_nodes, list) {
> -		if (stable_node->kpfn >= start_pfn &&
> -		    stable_node->kpfn < end_pfn)
> +		const unsigned long pfn = stable_node_pfn(stable_node);
> +
> +		if (pfn >= start_pfn && pfn < end_pfn)
>  			remove_node_from_stable_tree(stable_node);
>  		cond_resched();
>  	}
> 
> -- 
> 2.56.1
> 
