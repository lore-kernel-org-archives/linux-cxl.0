Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847655;
	b=ccQAFq/9cxKZffA07mNDGrMqLOw+ioWd4BsgrhxC87PnSnSp5FyZhJGZrccpLdVIYcas
	 rHO5A4BU9UodK1kO9KEGm4oaCCD7rcxNlozZ+jMzwY9++XSWaw6i7CWLBSUVEYogI45uc
	 xPMuXPYG6ObZp0Agx+0Wg4RRRzLvzJuk5rEHBs2F01sub8Sbm7ffrsR6rVmGjXBUJUPo/
	 jApBGEWUohs1vns2G+cFPjgP5as9b2xNf2sVnU50SUUkHLBA8KaSNl9Oqp8zZSIRlXdq1
	 jUCXkGmPPisE4cM6OHAV/T9Gs59gKY81JIVHRL63SRvLyMIgFQRs7tTi8DhwXILcHPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847655;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Z2nY2ev4t/gnaIC6zbE9hT53ZeDv3V5UzgHmJCHA31k=;
	b=3nSxja/1ddmN91dGOiiZkFjni/xMSHYVjIt6Pw4wxr3o1OcrDQU3LajdGJCFjLJJ0HkN
	 4zTth4BThAN7JgmnJb/Zt6J5HPL46/juKPG5mR9B1iOA4bBP9MJuUgSWlI24c4Y1ELjs7
	 zREsenkKLzv2HzGVNmyuEFhdfxE6eacs72y5pAZiW6W5AJjSPgCnlvLbmA+TcXLSjzIUa
	 CDI3kBNdSEpSUi4SEApb/LViihRYgg48JKB5WNFgCSeMRYE4Z+SPpJ8p8+vWmWk9tLVaL
	 +kaZd09AlQSBRv5lKew1YEKZfxBJyItfhr2NUWnO3QKZQ1RfYUGS20X04pVQzyn3gJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVM3qrkY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE934606A31A
	for <linux-cxl@vger.kernel.org>; Wed,  9 Dec 2026 20:20:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVM3qrkY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC13A1F00936;
	Wed,  9 Dec 2026 20:20:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796847655;
	bh=Z2nY2ev4t/gnaIC6zbE9hT53ZeDv3V5UzgHmJCHA31k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=NVM3qrkYJ9emLpxnBXLHw5hZziChfrPnw31c91RkweGMotUFpskfW4DJXI+45Ty7X
	 +rXkyXFkBUI69m07cCSvkGJuAedT6gMpOudeOMYVSv5u0IYUOsMUQT6UY6nHonvZWH
	 mAsvdpGbd0/Na8FTx557YGD8dGaGwm4SjzRaKipDyYiU2i7Rs5h3WqmnDVzvb/gkRk
	 PHxdUM1F1VngJSozWfD/43qlYGuhY1p9XY+W0ElHVdue4K182hEvHnmfIyRe677HOT
	 e3YTCiHDiG+zxyj4N9vkztQo3IReY4CRgfNI01kzdU1JNWyj6v64Ja5gJwELvzlzKl
	 6s9JnQTYqUvIg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 09 Dec 2026 21:20:11 +0100
Subject: [PATCH 4/4] mm/memremap: call set_page_refcounted() after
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
Message-Id: <20261209-set_page_refcounted-v1-4-9608eebc4f7d@kernel.org>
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
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=866; i=david@kernel.org;
 h=from:subject:message-id; bh=g2YlLF0hUl7iR3qm4uvB6W2q3WyenfOwEiGGLBnOKUY=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIld7DkMqZ/LFt+YXIh15znl9dN31nzOzooOU1b+fKKf
 tGTzOXXO0pZGMQ4GGTFFFmCgu8bvHy5rrbajY8ZZg4rE8gQBi5OAZjIvakM/8zd2Hob5adtz1sq
 3LfGxuFF3Z7m8vrUXTW+6qd5V00PXcvI8OvsztrT11qF2PI/d3Lsjy52CTsr5V5xb6b1AUvN7mR
 RLgA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

Let's just be consistent and prepare the pages before exposing them
to speculative refcount users like GUP-fast. Nothing should be
broken right now, so this is not a fix.

Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/memremap.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/memremap.c b/mm/memremap.c
index accba23aef28c..7a256323fd73b 100644
--- a/mm/memremap.c
+++ b/mm/memremap.c
@@ -520,10 +520,10 @@ void zone_device_page_init(struct page *page, struct dev_pagemap *pgmap,
 	 * memunmap_pages().
 	 */
 	WARN_ON_ONCE(!percpu_ref_tryget_many(&page_pgmap(page)->ref, 1 << order));
-	set_page_count(page, 1);
-	lock_page(page);
 
 	if (order)
 		prep_compound_page(page, order);
+	set_page_refcounted(page);
+	lock_page(page);
 }
 EXPORT_SYMBOL_GPL(zone_device_page_init);

-- 
2.56.1

