Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847635;
	b=bfWNNWw/wn52OdNuljpm67SFzvzOySPVf8QfVvrYou7WVUfR0pKApH8goZiEqArGB5t6
	 nofiOCXsc+FspdVcallq3H7h1GovLVteBPsVpPOHI2765S5pjfbPz0dPumteGMeyzVJgf
	 JkddWw2dahrrcvE1GkGRfLi0RRJn1DTO2cprrwa7qAdXzz8GETQ/SVgEZdHYYvvXGAx9M
	 vKL8wGisiEYI3UMeQr4HehpeN7e0j9SqarxWzO8k3yVz2PlqG1L87zzEr5pPiSq9o6lg4
	 wG0D4Jd67v8XT9M3C+LK4s2B4FZuSNR6keYF9yT+62n0Mdez8RSqXHQWAe0JTH/PihQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847635;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=evaeOpwQHNbv3EPSQ5M0eRvQQbPoC8dQFLNPwmfk4+g=;
	b=HRmB/43B8aGpL4YyVAXxuK4DcpZEZqHeV9FqOt4O3C95ECVJlFCGKLADZ3/t0281qjWM
	 D0BqSJWmhPBULoNap9jbQhiC3VxolhsMMY/hxhQQ7Vp7bifubk1BV38pHuL2ippX1OcIo
	 MeF22X6LJ8marGAQjk60x+TwU0Qhg+Rhcob6obTYah4hqbGTJhXdX7W6jinpYxlssCjGQ
	 UHLW2P7m0SfU9eNTRkG4Hy38MHMcmXCWUZ401rIJiVYQLv2zv8UdJstPM/Z8tOIPapyd1
	 emCVzspXe0pCN5+0nMXeM0D4mj9I67nb5mxJYL73R/Y8dvPs9TduG/8QzZtie4WxtDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHNdID8X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15652606A323;
	Wed,  9 Dec 2026 20:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHNdID8X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D53D61F0092B;
	Wed,  9 Dec 2026 20:20:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796847634;
	bh=evaeOpwQHNbv3EPSQ5M0eRvQQbPoC8dQFLNPwmfk4+g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LHNdID8XP0oCF8RG4JnmmmQBNxuNhmN8b2DW5DPBZXXwhKOLWAfP1W/gT0qh2983I
	 7pT5+lyl/QGIHI2gem1mpo+s7/qwpVwHy/b9F8U5iXX8w1ThiFXgvjDwvt621jHQMG
	 HLvDrO84pjpuxbNLPyLi1dxAAO+LlU1NEBml4w+DlyPq5hcuEDbdYBDzA6ANTP+dlj
	 22i8Q+0XehHLIqES4uWsdbqHVEFA9vS7j8fWcDTPhZLiY8Bx/1JhhdUHsFhi7nU8u6
	 5wrmklKXXCyoOaOjrRaVlxyagfGKZDaclTFA2Hh2UVeEmRpDBuHSbiDGkWzVr5FXIM
	 vOpgt933RZMBw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 09 Dec 2026 21:20:08 +0100
Subject: [PATCH 1/4] mm: use release semantics in set_page_refcounted()
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-set_page_refcounted-v1-1-9608eebc4f7d@kernel.org>
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
In-Reply-To: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
To: Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Jan Kara <jack@suse.cz>, Kiryl Shutsemau <kas@kernel.org>, 
 John Hubbard <jhubbard@nvidia.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
 "David Hildenbrand (Arm)" <david@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2560; i=david@kernel.org;
 h=from:subject:message-id; bh=6M464jJtXvOuzAoFi8TTdZKMEqKJKz8dqFj3s2U+tm0=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIldzB39eo9Y3pctmjZdWU/l6RfzVu2Szk724iUM913C
 JcQumPSUcrCIMbBICumyBIUfN/g5ct1tdVufMwwc1iZQIYwcHEKwEQe6DD8r574OmtljJjD1rif
 l74tZEuNE7tzx22qe5Rf36x5n88kVDAyvOPnXfin3Mj9UO5/1/flxXPrXB/t3H/Nsf7FoYjtduU
 PuAA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

When we hand out a refcounted page from the page allocator, we can get
speculative references as soon as we set the refcount to 1
("unfrozen").

Users like GUP-fast expect the page to be fully initialized at that
point. For example, they assume that a compound page is fully
set up (especially _pincount initialized and can be modified).

However, set_page_refcounted() uses a plain atomic_set(). Consequently,
on weakly-ordered architectures, we can get a speculative reference on
a page before initialization finished; for example, GUP-fast can then
corrupt the _pincount, or leak references on large folios.

Let's fix it by using page_ref_unfreeze(), which uses atomic_set_release(),
just like we do when unfreezing frozen folios.

We'll now trigger the page_ref_unfreeze tracepoint instead of the
page_ref_set tracepoint.

The release is free on x86 and costs a store-release instead of a plain
store on arm64. Even when setting the refcount of many pages, for example,
in alloc_contig_range(), this should not be relevant. If it ever is, we
can optimize in set_pages_refcounted().

This has low urgency, as the race window is tiny. CC stable, as hitting
it is rather unpleasant.

Before commit ee66e9c34fd3a ("mm/page_alloc: move set_page_refcounted()
to callers of prep_new_page()"), the page allocator set the refcount even
before prep_compound_page(), so kernels without that commit require a
different fix.

Fixes: 47e29d32afba ("mm/gup: page->hpage_pinned_refcount: exact pin counts for huge pages")
Cc: stable@vger.kernel.org # v6.14+
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/internal.h | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/mm/internal.h b/mm/internal.h
index b8b16ec8fa0a7..db4c7aff2e365 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -691,13 +691,16 @@ static inline bool folio_evictable(struct folio *folio)
 
 /*
  * Turn a non-refcounted page (->_refcount == 0) into refcounted with
- * a count of one.
+ * a count of one. Fully initialize the page before this call.
  */
 static inline void set_page_refcounted(struct page *page)
 {
 	VM_BUG_ON_PAGE(PageTail(page), page);
-	VM_BUG_ON_PAGE(page_ref_count(page), page);
-	set_page_count(page, 1);
+	/*
+	 * Speculative references (e.g., GUP-fast) must observe a fully
+	 * initialized page once they observe the refcount.
+	 */
+	page_ref_unfreeze(page, 1);
 }
 
 static inline void set_pages_refcounted(struct page *page, unsigned long nr_pages)

-- 
2.56.1

