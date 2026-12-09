Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847649;
	b=Avyv8JgpGCK2ymC+vLlkJL5mzq2tSmY8qByJ0VDZf0fZ1Do/rf8p8kfYEQvqOs4KPIhn
	 ATG7qQTYryfBMc7KK3vpzGHHDtNBdb/9dKl/hXLsWzLkiWVHMf/OSPnMoMI+wGeRMbCnF
	 jYgVNSxsCXw09UFk/rJZ5Rc0t92TVqdcVl/Vs4JUbJFM05/dXlnqrHxFK7PvqtR+3MHXa
	 FKUnufGZocW0YalOwyDGTX8+N39fnjX6+ZEHx5kGY96t+bV8hWvB4AXRYLn59HCe3Zyxb
	 fe6hr3XsvoB8/K2enuF8mdYc2zLpR4dPY3IE1xFrD+zatdqXe/dmlmapuvpkmHDsTuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847649;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Jq9do0muuvKFUGgsoo/q78CBvtMuo31nugQrfqCs228=;
	b=3JGsexy4JZ/qiraQRYAickH835u/Ys168CTfUvAXf80am1KVLWDcJ0MirtzSTxFQz6EN
	 dgkvg28TbP8V9GVGUwFll2bo9qpkG8uIiWC4XVfRub26XONqLRa3raoTFCCgSJnt4b+dx
	 zS6K+AtRkdaf2n/vojlhoauMic+7+HQsK4GwEpjHMQHJdmYz8b7IzzEF+g/Wo2sIWML/B
	 +iFlXbT5OUgpHwbBJoTW4rux0eQMJOc67PETzF912w5qkSBhdZSE187HD8L5BKVcscZv9
	 zTxPElTcNae7t2+mpIPHaAO5tE4/d5guvZac5A37K+gXmP9LGW0mffWwYAGFNOI8iDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lk4yndQc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD2CF606A31A
	for <linux-cxl@vger.kernel.org>; Wed,  9 Dec 2026 20:20:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lk4yndQc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF1AE1F0092B;
	Wed,  9 Dec 2026 20:20:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796847648;
	bh=Jq9do0muuvKFUGgsoo/q78CBvtMuo31nugQrfqCs228=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Lk4yndQcNaMqOcRx2ps/paU5oj5cDUtzZFdItajzS2WTaMy+OlRTv/jptz9MHeNVw
	 tgCQc/PEpRxpYxmLQET55k//1YBC7srw1c36epCVHccywyLqqV4EO6CQNoJ6oOsAuD
	 RT5H9B2aNS5AYYGmFCHU5q9JVyi4QwAE/wqRW+jqMd6JrWB9Exqv47wgpL20SxGxDu
	 CeOH+Cwo/g7W6FN2ZJfB+lirYP/wF9Iul09/UyZ+3LdJde0KdgoygG4Z2Ka/7w2VcY
	 EoTo9xNoyERflocvGmGPJP2ftlUwk7ZHnyS4iM9+Z+vuYE/gBYNLm8iiS0kzh85Jz5
	 ZUjsDY+sRBgHA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 09 Dec 2026 21:20:10 +0100
Subject: [PATCH 3/4] mm/page_alloc: call set_page_refcounted() after
 preparing the split pages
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
Message-Id: <20261209-set_page_refcounted-v1-3-9608eebc4f7d@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=775; i=david@kernel.org;
 h=from:subject:message-id; bh=JXIiS0ZMSWElp1awpu7tbUADde5EiU18H2R5wAWEWws=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIldzCvkblsYpd347RkyBK9vW8/rdz8i+vvC8NX9jm3L
 bvvVF1I7ihlYRDjYJAVU2QJCr5v8PLlutpqNz5mmDmsTCBDGLg4BWAiurUM/x0myLzsUPY5Mue8
 6acvS1+9qfH/eCHzxL4HG7TOGfzmmRzCyLDUeE5/d9fqtTYBNuX3b+hs6lXkuP377S+7O5e0Wlb
 smcILAA==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

Let's just be consistent and prepare the pages before exposing them
to speculative refcount users like GUP-fast. Nothing should be
broken right now, so this is not a fix.

Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/page_alloc.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 34cac2b63d0de..f0f2c53b97fff 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -3152,10 +3152,9 @@ void split_page(struct page *page, unsigned int order)
 
 	VM_WARN_ON_PAGE(!page_count(page), page);
 
+	__split_page(page, order);
 	for (i = 1; i < (1 << order); i++)
 		set_page_refcounted(page + i);
-
-	__split_page(page, order);
 }
 EXPORT_SYMBOL_GPL(split_page);
 

-- 
2.56.1

