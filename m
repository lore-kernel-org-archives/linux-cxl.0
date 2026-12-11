Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010934;
	b=HLM7AC9vONastRabc1pYhdaM7AgiIu2shqnhSHIzU9f08qeCrbqlKGtc0nmVKhEuDWHF
	 NPdYId8BLUiU+nzPAIRcG8hiOKtn81mfiqxBcY9Ki7ZALOh80EuliZnAw4xfgfw1w3T+J
	 1qrLC3ZLU+8x5Wf0ocQ5lVSBA2qqF02KBCGJ2NONJ4tLzdejki6s065005Xic4WKj3r/3
	 xV+/Y6yX4vk9cb0vgJRP2ZwdmdYXgM0fAFYhw7xi3RtUnLfuiVZyzopXijVtDLkY/tzYz
	 2z0gTYCMIkAS3HBHQbxJrnv/qqSRx/PIWdlcBYDZMcDpTwhXMHtcPhUuLVpRxdGguzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010934;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=g9XS8U+bVQ4z08jbTDmYB2qM8Qpk5ARQHBsx0iGlcXg=;
	b=Y6DgpDxbbag8SVwTdAf7aSmBXBmCu1DsS/9CUrsnfb1+euWnVzpryld0eLZp3fhVQb4p
	 VWgeuEocDa7a4jehoskks6vZql4ntHN6ODyS5atsPfQ+wSHP6MNA8ENDqj6gPedaHQ9FO
	 sVAId/3SsVLQ0idj6GZ2UxA4niZj9SjEh8SBH1BHAaL2Ckqa3vzd0kCgky358rY6CeJld
	 83e8mWEHX+UT2OWQQgtH/qiTgIEnNL/KIbMxo+p4jM6J2dXVyodxOSFs7AAiH8JBORhda
	 WiCAjfhOz856+BhVPlS2i2X5hJ3KQoEUEVssIVEg75snveG5hLrRuq3FhnFrifHobbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HL+b/lYf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E5A606A32D;
	Fri, 11 Dec 2026 17:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HL+b/lYf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 855A81F01564;
	Fri, 11 Dec 2026 17:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797010934;
	bh=g9XS8U+bVQ4z08jbTDmYB2qM8Qpk5ARQHBsx0iGlcXg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=HL+b/lYfcKppilVLmnEkz29PQJDZg6I4NQDU98gmxGrPGLu8vv4rRe16ebQfDUoQR
	 NEC9ymRuOyMdI9EfPgBv5xoPbbVF5GKG3sW1ttaBkzY42L5Dc5rJOViKQPuHoWUbrz
	 DHrM8sbJj4ux5fST5uL41O4d5UB7UiD+4rAJWFjD8kNu2SEfMiwsOmPbCRxi/LEvBF
	 6TGgRJsRBbLzaTNc9VyLfzwZN9g+pwMgs319uvNU2WOhYa4VAptKJ389DD732yoLGL
	 nG2SWYRcj1jKTnwO2bx8KTycZfabB7GR8rgAB1zU/h62CGWh0Nj4r2mkOKIndORlQa
	 x983GVc8z6XVg==
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Date: Fri, 11 Dec 2026 18:42:02 +0100
Subject: [PATCH 1/2] mm/page_alloc: uncharge non-compound pages before put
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
Message-Id: <20261211-pgalloc-ai-hotfixes-pt2-v1-1-37c5a6be380c@kernel.org>
References: <20261211-pgalloc-ai-hotfixes-pt2-v1-0-37c5a6be380c@kernel.org>
In-Reply-To: <20261211-pgalloc-ai-hotfixes-pt2-v1-0-37c5a6be380c@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>, Harry Yoo <harry@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 David Hildenbrand <david@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
 Wu Fengguang <fengguang.wu@intel.com>, 
 Haicheng Li <haicheng.li@linux.intel.com>, 
 Andi Kleen <andi.kleen@intel.com>, 
 Christoph Lameter <cl@linux-foundation.org>
Cc: Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 linux-mm@kvack.org, Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, linux-cxl@vger.kernel.org, 
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

From: Chris Mason <mason@kernel.org>

__free_pages() leaks the memcg charge for all but the first page of a
non-compound high-order page if it doesn't drop the last reference.

A __GFP_ACCOUNT allocation charges 1 << order pages but sets memcg_data on
the first page only. If a speculative reference makes put_page_testzero()
fail, ___free_pages() frees the remaining pages without uncharging them,
and the last put uncharges the first page as an order-0 page:

    __free_pages(page, order)          speculative reference
    =========================          =====================
                                       folio_try_get()
    ___free_pages()
      put_page_testzero()  /* false */
      __free_frozen_pages(page + (1 << order), order)
        __free_pages_prepare()
          PageMemcgKmem()  /* false */
                                       folio_put()
                                         __folio_put()
                                           mem_cgroup_uncharge()
                                             uncharge_folio()
                                               nr_pages = 1
                                               memcg_data = 0

The fix used here is to uncharge the whole allocation in ___free_pages()
before dropping the reference.

Fixes: e320d3012d25 ("mm/page_alloc.c: fix freeing non-compound pages")
Cc: <stable@vger.kernel.org>
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
---
 mm/page_alloc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 2fef4092c913..01d3b0eb76b9 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -5599,6 +5599,10 @@ static void ___free_pages(struct page *page, unsigned int order,
 	/* get alloc tag in case the page is released by others */
 	struct alloc_tag *tag = pgalloc_tag_get(page);
 
+	/* uncharge before we drop reference, put_page() assumes order 0 */
+	if (order && !head && memcg_kmem_online() && PageMemcgKmem(page))
+		__memcg_kmem_uncharge_page(page, order);
+
 	if (put_page_testzero(page))
 		__free_frozen_pages(page, order, fpi_flags);
 	else if (!head) {

-- 
2.56.1

