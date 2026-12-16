Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451453;
	b=VwNYS2FOpjpyD6BDf9ydUt+/yb5TJvH2sdywsYMFN82bEixcHwgGD5ITbBSdLup9euDa
	 xsHdko4+koMiB+6tbIxG3EKBbTkktCNbSCkFs6Aiq0blZN0Wh7M2pAmMtXOG2LM6z2jH2
	 0i7pD3AXLFr+i2BU3Vww8VwlXVsfDKiLq9/3ZSRDannOSCIgUsxIHBiSyed5jy51sxYd8
	 +CtR5lM3d180M3RFnuOoTxi1mdhf8eZ/umaGfvMKyaVWsl2q17X4PT3vyKpUfprW7H3fD
	 8ugZy7EOViW4Y1Qp080dEffR4YMZXGX1MDV3/kLZs54YgWbMVJ7pci1NMEpbDI9Z4AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451453;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mMQzQ4TmM3QLuWDJRVGVnv3v6SnR/HabW32rxDvGDQ8=;
	b=uJkHrahoduoZd9l4w/5j6uDlO3hUUERAGvkqAsgmjEAE1tsytfHu6PH5kXIjIQxLRp5I
	 qJ8gBRc4dnkha5bttJ0PgCae+Si4bDlaFjHif6jQfSVxQdcR6loVoJUt4jlMlSPiz3KBu
	 BB+FmQ01yc89SxycJ4rDp3jfLmtMiTaFuDmTMQqJ5QH+LiTTBd/Ujhd7wGN1+7e71otbu
	 np52+nNm6Aoa5QRvN7f5B94oTW/zqH7UyeOLP3reh2G98f3xnQImOSJ7x4PdnS0mrqQ/F
	 hjdDho+V/yBachQ8vn4mJ+JI1OylDUyUP040fqee6U2oF1rd/BxGNkRojpFmjL7TzOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dSC+KHwQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E39FE606A339;
	Wed, 16 Dec 2026 20:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dSC+KHwQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2297E1F01577;
	Wed, 16 Dec 2026 20:03:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451452;
	bh=mMQzQ4TmM3QLuWDJRVGVnv3v6SnR/HabW32rxDvGDQ8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dSC+KHwQDVd9lwUyhFK1LdAesaUoY9w0gHBmYRWYatNqO49EmNuig1QLDHftSuT2B
	 fbPvrdl22DQlyMo7A9j6c7vKh6AywwdEQZX2TUdVtOgmkXEpkBxyyRlt8maUIf8uBL
	 V0nl6ZR9fhTYP0c77mGvQx70wWiXOooAbdRRZIn3/RCNW5F90N4JbcGENen/xtaaQL
	 3nfH0vVC6CBSk1B+LzKozTqMtPp8RuztdEOVik43MLq0nY2HbVIa9fdPfSGaYoXIvp
	 sS68RdEtTz2r7tw51wajK2gD1lZQKdOCtfOPPHIDv0Kwj0ZLdH0H6iVHmP9+JoGWPl
	 2vK5D9QWH+58w==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:03 +0100
Subject: [PATCH 03/28] mm/migrate_device: fix splitting the fault folio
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
Message-Id: <20261216-fixes_core_4-v1-3-294d43c772ab@kernel.org>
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
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5468; i=david@kernel.org;
 h=from:subject:message-id; bh=Mf7XVoydPLoALS0iICoFmOHK/GLJpvZBolNZ0ev8nvY=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3tXv0z5T2rJxWU4U79/C9bPj4s4t97K/+Zdx6oz+V
 +Epe2ysOkpZGMQ4GGTFFFmCgu8bvHy5rrbajY8ZZg4rE8gQBi5OAZhI7H6G/zEevheeGRhquG4r
 Lw7fclRzjw5X+dE3LlOKrQ5NXDTjbQDDX5kFfxINSv2+9v8/495w8q1wb3aAdG2K5z3mhxselPh
 8ZQEA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

When migrate_vma_collect_huge_pmd() cannot migrate a PMD-mapped
device-private folio as a whole, it tries splitting it.

However, the fault handler already holds a reference on the fault folio,
so if we take another one, split_folio() will just fail. And even if it
succeeded, the lock and the reference of the fault handler would not move
along with the fault page. We really must use split_huge_page() on the
fault page instead of split_folio(), like migrate_vma_split_folio()
already does.

Let's fix it by splitting through migrate_vma_split_folio(). Then retry,
so migrate_vma_collect_pmd() looks up the fault folio again. Retrying after
splitting makes the check for pmd_none() unnecessary.

In migrate_vma_split_unmapped_folio(), drop our reference temporarily
around the split; the lock and the reference of the fault handler stay
with the head page, which is the fault page for a PMD fault.

Factor out lookup of the fault folio from the fault page in
fault_page_folio(), so we can reuse that.

Reproduced with test_hmm by faulting in a device-private THP with
HMM_DMIRROR_FLAG_FAIL_ALLOC set: folio_split_unmapped() fails with
-EAGAIN.

This has low urgency, as no in-tree driver migrates only part of a
PMD-mapped device-private folio on a fault, and only test_hmm falls back
to order-0 destination pages. No need to CC stable.

Fixes: a30b48bf1b24 ("mm/migrate_device: implement THP migration of zone device pages")
Fixes: 4265d67e405a ("mm/migrate_device: add THP splitting during migration")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/migrate_device.c | 41 ++++++++++++++++++++++++++++-------------
 1 file changed, 28 insertions(+), 13 deletions(-)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index c7c7752657298..4f2f9f5576005 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -73,6 +73,11 @@ static int migrate_vma_collect_hole(unsigned long start,
 	return 0;
 }
 
+static struct folio *fault_page_folio(struct page *fault_page)
+{
+	return fault_page ? page_folio(fault_page) : NULL;
+}
+
 /**
  * migrate_vma_split_folio() - Helper function to split a THP folio
  * @folio: the folio to split
@@ -86,8 +91,8 @@ static int migrate_vma_collect_hole(unsigned long start,
 static int migrate_vma_split_folio(struct folio *folio,
 				   struct page *fault_page)
 {
+	struct folio *fault_folio = fault_page_folio(fault_page);
 	int ret;
-	struct folio *fault_folio = fault_page ? page_folio(fault_page) : NULL;
 
 	/*
 	 * The lock and the reference of the fault handler stay with the
@@ -222,14 +227,17 @@ static int migrate_vma_collect_huge_pmd(pmd_t *pmdp, unsigned long start,
 	spin_unlock(ptl);
 	if (!folio_test_large(folio))
 		goto done;
-	ret = split_folio(folio);
-	if (fault_folio != folio)
+	/*
+	 * migrate_vma_split_folio() expects folios other than the fault folio
+	 * to be referenced and unlocked.
+	 */
+	if (folio == fault_folio)
+		folio_put(folio);
+	else
 		folio_unlock(folio);
-	folio_put(folio);
-	if (ret)
+	if (migrate_vma_split_folio(folio, migrate->fault_page))
 		return migrate_vma_collect_skip(start, end, walk);
-	if (pmd_none(pmdp_get_lockless(pmdp)))
-		return migrate_vma_collect_hole(start, end, -1, walk);
+	return -EAGAIN;
 
 done:
 	return -ENOENT;
@@ -250,8 +258,7 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
 
 again:
 	/* The fault page is in another folio once its folio has been split */
-	fault_folio = migrate->fault_page ?
-		page_folio(migrate->fault_page) : NULL;
+	fault_folio = fault_page_folio(migrate->fault_page);
 
 	/* [start, addr) is collected if we get here after splitting a folio */
 	if (pmd_trans_huge(*pmdp) || !pmd_present(*pmdp)) {
@@ -608,8 +615,7 @@ static unsigned long migrate_device_unmap(unsigned long *src_pfns,
 					  unsigned long npages,
 					  struct page *fault_page)
 {
-	struct folio *fault_folio = fault_page ?
-		page_folio(fault_page) : NULL;
+	struct folio *fault_folio = fault_page_folio(fault_page);
 	unsigned long i, restore = 0;
 	bool allow_drain = true;
 	unsigned long unmapped = 0;
@@ -981,6 +987,7 @@ static bool migrate_vma_split_pmd_one(struct folio *folio,
 static int migrate_vma_split_unmapped_folio(struct migrate_vma *migrate,
 		unsigned long idx, struct folio *folio)
 {
+	struct folio *fault_folio = fault_page_folio(migrate->fault_page);
 	struct rmap_walk_control rwc = {
 		.rmap_one = migrate_vma_split_pmd_one,
 	};
@@ -991,7 +998,16 @@ static int migrate_vma_split_unmapped_folio(struct migrate_vma *migrate,
 
 	/* Process all PMD migration entries installed by try_to_migrate(). */
 	rmap_walk(folio, &rwc);
+
+	/*
+	 * The fault handler holds a reference on the fault folio. Drop our
+	 * reference for splitting.
+	 */
+	if (folio == fault_folio)
+		folio_put(folio);
 	ret = folio_split_unmapped(folio, 0);
+	if (folio == fault_folio)
+		folio_get(folio);
 	if (ret)
 		return ret;
 	migrate->src[idx] &= ~MIGRATE_PFN_COMPOUND;
@@ -1374,8 +1390,7 @@ static void __migrate_device_finalize(unsigned long *src_pfns,
 				      unsigned long npages,
 				      struct page *fault_page)
 {
-	struct folio *fault_folio = fault_page ?
-		page_folio(fault_page) : NULL;
+	struct folio *fault_folio = fault_page_folio(fault_page);
 	unsigned long i;
 
 	for (i = 0; i < npages; i++) {

-- 
2.56.1

