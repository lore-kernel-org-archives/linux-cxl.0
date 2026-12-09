Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847640;
	b=pyol3jBGkatrMD7NchgMg1zxGZwGyKiWxgpwrvo4+2ISsqgw7mi5sxGtqBCz3QiXPhHZ
	 h83RQhVPBqw/+th07EIpwDcAYcEUfpajgWl5u019Nwi5tc9mUI8dgcUkHA6VTxtl2UfLW
	 nX/GDhjzDkC5f8Cf2gZ0Et6OUDhdoTeIDeJ0NBbKzbu0OgqruM5ly9Rd7B+ENvMeeMtF1
	 RkuFGotr549YWGYA8TFD4wfcR9EpnHPp1a3tAJVUjsVeVoyFrXNZOLHmOtd6qQ+T9TtY0
	 2anJULRgWq6Hl0mFJD7jaVFGoHRcJNz6EWT+2d+rfKG9LEfaaMoPfB4BpcoMx6dHU8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847640;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BDMZgOgHe0A0HAvRv01Y9K12Xd/K/aAFVws3U5J3VNE=;
	b=x3vle7gC0mfIeOsZMFy4QWLC1la60RD7pzkHfMCqMb291FNIjwabVzQzvWVjnyGpX3Ju
	 Q77nT6N1zyhPUKYMLUmDv6CvXcE2075M13o/iBgHRah58NfSA+ik8SMmMohAPuH8LO0WJ
	 Nh1AtbTAUw5tjh7mAgGE/zzZ7hfZtzwXVU67zpoNTyGhTZvW7ksESWIrX98vFtR8alsOB
	 GL1p7n4PN/wC+7HxLHMLNW5Gkl09AjwByeZfrjnDoudkM+tGf0iZK5Kg0yyHhDiwfChjR
	 BlU/BkSeUr/EWahxjch3eQs5m+79xhnC4nxe+mL+yu4zugnvLYKgJVB4hcLqLbNlfDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VvzrvFM9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C647D606A31D;
	Wed,  9 Dec 2026 20:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VvzrvFM9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 477B71F0092B;
	Wed,  9 Dec 2026 20:20:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796847640;
	bh=BDMZgOgHe0A0HAvRv01Y9K12Xd/K/aAFVws3U5J3VNE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=VvzrvFM9db76ItubG8JOWsRb3xYMjF7W6LjAdiICanGEgqH0t+b3wrstOukVZXg08
	 4Gru4aqTC4hrMO0bCOjCoQyH4gqOnExTfqfLO8HgZjC+1dFfa/sj/XWHHjyIlU7Yvm
	 gGIyemgpYS57vicxdOQkekY/zA2kZoL0E9HEApZvyspzRbAQTl5bd9/OtHh+Azz8ZC
	 /mXFxw6tA7DoA5LvR0KF1F8jQwFVd7IQm33ulIm+RvXzrOcrDWo2c31pPer6nQdsxp
	 YNMKeaukT56fcHR7wuw8x28iORMi//4VlaVaLVO4bTu/dSCoIJ114ZRKlxln4Y1SfH
	 KTXFKB4XI0KTg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 09 Dec 2026 21:20:09 +0100
Subject: [PATCH 2/4] mm/compaction: call set_page_refcounted() after
 preparing the new page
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
Message-Id: <20261209-set_page_refcounted-v1-2-9608eebc4f7d@kernel.org>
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
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1628; i=david@kernel.org;
 h=from:subject:message-id; bh=a8PhFcaQ+218YEvvs+cEnnz8TMeGbGTOphIPXEAJWcI=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIldzCb3PqsYbcnz8LBP2xTTZJihJFIzFRX/dpUmSXMi
 5Y5pdR2lLIwiHEwyIopsgQF3zd4+XJdbbUbHzPMHFYmkCEMXJwCMJEjagz/Pa8u2fQ9XPzSrtwl
 /EpHH1b6PuqpNzuz5Z1rpTeLVr7kTEaG577bfO+Zpnxj7L+QszVB4Irkgvzqkl2GfEd/lb1p69z
 PAAA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

From: Chris Mason <mason@kernel.org>

Speculative references, such as GUP-fast through a stale PTE, must not
succeed on a page that is not fully prepared yet. For this reason,
we changed the buddy to set the refcount to 1 (unfreeze) after
prep_compound_page().

compaction_alloc_noprof() still sets the refcount before
prep_compound_page(). Consequently, GUP-fast can pin a large folio while
compaction is still preparing it, which can corrupt the _pincount and
leak folio references.

Let's fix it by similarly unfreezing the folio through
set_page_refcounted() after prep_compound_page().

This has low urgency, as the race window is tiny. Still CC stable, as it
is rather unpleasant if hit.

Fixes: 733aea0b3a7b ("mm/compaction: add support for >0 order folio memory compaction.")
Cc: stable@vger.kernel.org # v6.14+
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: simplify description ]
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/compaction.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/compaction.c b/mm/compaction.c
index 0c068579e6db7..b4031348a7e61 100644
--- a/mm/compaction.c
+++ b/mm/compaction.c
@@ -1888,9 +1888,9 @@ static struct folio *compaction_alloc_noprof(struct folio *src, unsigned long da
 	dst = (struct folio *)freepage;
 
 	post_alloc_hook(&dst->page, order, __GFP_MOVABLE, ALLOC_DEFAULT);
-	set_page_refcounted(&dst->page);
 	if (order)
 		prep_compound_page(&dst->page, order);
+	set_page_refcounted(&dst->page);
 	cc->nr_freepages -= 1 << order;
 	cc->nr_migratepages -= 1 << order;
 	return page_rmappable_folio(&dst->page);

-- 
2.56.1

