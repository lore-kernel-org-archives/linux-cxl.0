Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451570;
	b=LKqNHxt9fhI2b7BRQwMMTkD+RkvSrqidB1LYFsJ4IfZEoro+JkLZ53E7H9vGsSQKsgh6
	 QryN9wd20j+mihgucwlBy2i276gSqtFNJqlOpeP1ReaTjZlSJSQhCYFNN+JtjZX99pMOS
	 pqTChQtCunSqv6lqqikv0ReYgu6ESUEXG1sZlxTlmFTZaF3OGduBfdJYbbwzrPM4IgE8P
	 N3Uh11iVOXeAg3VtpXOcSS/5uIRlgKog4YaprsyBxckB24xCPOfsmqoHjuNWK0KGYMOhu
	 CjxL3W3JuW/pXXCz1WhA/+J7II49p1m2MLN452znewXekUoWl8+cd4QlYCfCUShs8pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451570;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6nl08th6fzj2d24IGQanUNx0fFwJxzTItIfgBLGSn0s=;
	b=Nu2OZT9edoT8nLwn0aKv/cKZjwDh3BdAgYSBsiJyJtilDmU7D8bZLn72Gs1Ok2Ry9Sdt
	 ZR6oWJX4vqb7/iOUzA96dBckCXFFebpxghFNeChL8hJwYpbt4YUei8QTaNyYn9xcqcRXp
	 a1thFuLT//vZ7Lu2ZMIKMfrRuVSyW8/pOQyggKbsmBNlsyf3ef6BPvSA9n5Zu0poOYPHx
	 eRHH5LeqbadaZfJgX41jikpaAPsXNL7smkFSMpESVTRBGeDQcJvluQx+gnXu4GQ44ljA9
	 OcZLslqoJjHRn9m0YaKq+Mc/BF9ib9mIJdlFiIOUInH361tBeFsSGd14b3ddos8r6Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsVBvufo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E12606AC55;
	Wed, 16 Dec 2026 20:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsVBvufo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 655351F01565;
	Wed, 16 Dec 2026 20:05:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451569;
	bh=6nl08th6fzj2d24IGQanUNx0fFwJxzTItIfgBLGSn0s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=SsVBvufoDREvhcv8ykQwS2z2Zlr868xYzzOKvh4yCcKrf5TObnfN1ObiNtQhpXtki
	 OLB6QZOvsLmpEsAdz9o1gBmhbwiaVCAHiGdhQgSQKJLSTNc1ckF84MLu+CTCWr/ron
	 5UKoHIzjfJO+FLt8zqvkCm7fuE9LHnWesqynfDDF3R33Vygn2y6HHRSJYWA+zz/BPq
	 cwhdf8DATZmNrQDDmGk5oVaMN4YgYbjW329igb5rKACYjndi+awqGm8mXfhT4hLsS2
	 aQrHaXdKXyGQE8JKqKOWYKklrdQkryYGExse04BEWUmC6nEhLb9zBOvMMBcYW0zqd0
	 RE0G3A9PNQi1A==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:11 +0100
Subject: [PATCH 11/28] mm/gup: don't treat truncated folios as
 non-secretmem in GUP-fast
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
Message-Id: <20261216-fixes_core_4-v1-11-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
To: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2389; i=david@kernel.org;
 h=from:subject:message-id; bh=CmYDqx3DxGtoEJVfGsilCsQAhCoWbSqdsOZiaT7mjkU=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jWIvLJ2+rlQtUXyTdqsgISq5S7BK84c5G14KviHq
 UnzStrrjlIWBjEOBlkxRZag4PsGL1+uq61242OGmcPKBDKEgYtTACYiqMLwv1x9F8MG5mdvTb6z
 tm812jZT9FfBooViSh5JQcsEPFXuPGRkeHWrQTHk/eJUWU+HsmWtffrSW4SWXdZne3U5nOdHz7t
 dHAA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

GUP-fast must not grab secretmem folios, as they do not have a direct map.
Since commit c494788faffe ("mm/gup: fix GUP-fast fallback for
NULL-mapping order-0 folios"), gup_fast_folio_allowed() treats a small
folio without a mapping as not being secretmem, assuming that secretmem
folios always have a mapping.

However, truncation clears folio->mapping while GUP-fast might already
hold a folio reference, and secretmem only restores the direct map
afterwards, in ->free_folio(). Consequently, GUP-fast can return a
secretmem page that is not in the direct map, and the kernel can oops
when accessing it. This only triggers if IPIs during TLB flush do not sync
with GUP-fast.

Let's fix it by detecting concurrent unmapping+truncation by looking at
the folio mapcount: if the folio is now unmapped, we must reject GUP-fast
and fall back to the slow path.

This has low urgency, as the race window is tiny. Still CC stable, as
unprivileged users can trigger it and it is easy to backport.

Fixes: c494788faffe ("mm/gup: fix GUP-fast fallback for NULL-mapping order-0 folios")
Reported-by: Chris Mason <mason@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/gup.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/mm/gup.c b/mm/gup.c
index 86a9447d3ca91..b3a914ff041f0 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -2922,13 +2922,16 @@ static bool gup_fast_folio_allowed(struct folio *folio, unsigned int flags)
 	 * determine whether the folio is file-backed, so a long-term writable
 	 * pin must fall back to the slow path.
 	 *
-	 * Otherwise, a NULL mapping proves this is not a secretmem folio
-	 * (secretmem folios always have a valid mapping to the secretmem
-	 * inode's address_space), so in that case, we can continue with the
-	 * fast path.
+	 * Otherwise, a folio that is still mapped cannot be a secretmem folio,
+	 * as truncation unmaps folios before clearing their mapping.
 	 */
-	if (!mapping)
-		return !reject_file_backed;
+	if (!mapping) {
+		if (reject_file_backed)
+			return false;
+		/* Pairs with the fully-ordered atomic in __folio_remove_rmap(). */
+		smp_rmb();
+		return folio_mapped(folio);
+	}
 
 	/* Anonymous folios pose no problem. */
 	mapping_flags = (unsigned long)mapping & FOLIO_MAPPING_FLAGS;

-- 
2.56.1

