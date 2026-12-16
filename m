Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451439;
	b=QuCs0R4t5oUuLzzZkXtuWA3ab2+LD2TYDzb+CodxrYq9H49+aHDL900qxdHeInEKpHh2
	 0X98bgAmjJyMMoPj5pdQ6dA7lNnp6AsSEdcSjlZLd7EIQ7b+mWV86vZuSMoAz9/2QaCzK
	 jOxsIuf2Db/0FhB/B+DEa6y0xkt65Fo8PvmNnG4/wO30/FHPuwesryDsBTbVyCwIlnTXj
	 2Nm4tZaBcg14db/pihQW4gynWptxA0SVtJwfu50JY4rJvfXXF13cYdQsEfjxFHJS9socL
	 stza1XnvD6SaCDN/mYe+J8QVLXkIOlEDEGWVL8JSOydqBC/mmi6aTf9DuR03v6pTKKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451439;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=z5O6U+ujkWlj64cqx4U8hnHfjaJ4M2AGKSTnJBFx3Xk=;
	b=G6fCLQ3SpL15Mm3YYN73WB/PLtYRmFW8sDpNzRjJ+hiZ06DEkmOf7gij4aL7JHSurn7k
	 hi0TOsZHPMzdQ1MHHmH6bzfbCWFIUwt4MtA3HwAUFAArzeEqjsgmylYJTgBHoEGVeLyA/
	 VljEacq+TArL6BUjgclB4e8QGqNlj9p3u3vLps0zATzzT7kyhzlP4Ooirrzzf30e8PFIr
	 Dxo4xMhVDQ+zNPoC8eXTQQ4kIVyd/Ejs1QL0iQcKOVWWsiuxFZGNK3nB+0AMSd3v7tVuj
	 3zS56/jJwoaN0QQJYbJQLFfsVyX3T4nqbjGMmMVQJhJgs7cyCtLPnXpabZtCmO+/y5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5kN0PH6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC7C607069A;
	Wed, 16 Dec 2026 20:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5kN0PH6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97A7E1F0156A;
	Wed, 16 Dec 2026 20:03:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451438;
	bh=z5O6U+ujkWlj64cqx4U8hnHfjaJ4M2AGKSTnJBFx3Xk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=a5kN0PH6sEJ36iMD92bBBktcue6aGiXuywcbhz8bZxQoCv6MWv0XJtS4J4G65OD8z
	 qZWBKc0Ivb8K3z+O9ouAx6dKinVPLW4UpYgY0fXcfhpJPLeJQ0V8JH3/latRJoRcZJ
	 btY+zr2I3umQ8urALpZpk4a+R2nCkQrVFFfg2cgBewnsOaGq9sY9XAr+6yrHOO03QM
	 JE4P/MauzLnQCGRwcht7q6s97PewkFnVWL7D8d+DylMSeAzq+yOi+J+zlrYXZEI8xn
	 rGwCGCQluxRenDWpzrlBlo8NIgoQrxj9Yn7mbSDzuJ9pdH3kR4s1KMcxlCaAS14JYu
	 wFTdgNf0xAOrg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:02 +0100
Subject: [PATCH 02/28] mm/migrate_device: split PMD migration entries of
 all processes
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
Message-Id: <20261216-fixes_core_4-v1-2-294d43c772ab@kernel.org>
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3886; i=david@kernel.org;
 h=from:subject:message-id; bh=k7D89dhoHXHU+YOaytIAfzr6uNXfbeIQ6vgPWPfo9Us=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3tUXPxOvOCMcsUxBessFkbnNC3aZF2RJ/ZgTu+Lne
 fWZ25ff6ihlYRDjYJAVU2QJCr5v8PLlutpqNz5mmDmsTCBDGLg4BWAi8+MZ/soXtARm175+WSP8
 +H1A6O7/O9ZIHD/kLnQ+yFc21CX++wpGhudCbt/v/cpXbxEKDZM4cYjRqul7s4bN1blmzkxHOK/
 3MgEA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

Ordinary folio migration allocates the destination before unmapping
the folio, which installs migration entries. If it fails allocating a THP,
it splits the source folio while it is still mapped, and only afterwards
unmaps the source folio.

Device migration, however, installs the migration entries first, and
the driver allocates the destination pages afterwards. If the driver
falls back to small folios, migrate_vma_split_unmapped_folio() splits the
folio and the single PMD, but leaves PMD migration entries in other
mappings in place.

If the THP is shared with other processes, for example, after fork(),
remove_migration_ptes() then finds PMD migration entries with a folio
that is not pmd-mappable, triggering the VM_BUG_ON_FOLIO() in
remove_migration_pte(), and installing a PMD that maps a small folio.

Let's fix it by splitting the PMD migration entries of all processes
through an rmap walk.

Reproduced with test_hmm by migrating a THP shared with a child process to
device memory with HMM_DMIRROR_FLAG_FAIL_ALLOC set:

  kernel BUG at mm/migrate.c:377!

This has medium urgency, as it requires migrating a THP shared with a
child to device memory and failing to allocate a destination THP.

Fixes: 4265d67e405a ("mm/migrate_device: add THP splitting during migration")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/migrate_device.c | 30 ++++++++++++++++++++++--------
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index d59413d92b089..c7c7752657298 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -964,16 +964,33 @@ static int migrate_vma_insert_huge_pmd_page(struct migrate_vma *migrate,
 	return 0;
 }
 
+static bool migrate_vma_split_pmd_one(struct folio *folio,
+		struct vm_area_struct *vma, unsigned long addr, void *arg)
+{
+	DEFINE_FOLIO_VMA_WALK(pvmw, folio, vma, addr,
+			      PVMW_SYNC | PVMW_MIGRATION);
+
+	if (page_vma_mapped_walk(&pvmw)) {
+		if (!pvmw.pte)
+			split_huge_pmd_locked(vma, pvmw.address, pvmw.pmd, false);
+		page_vma_mapped_walk_done(&pvmw);
+	}
+	return true;
+}
+
 static int migrate_vma_split_unmapped_folio(struct migrate_vma *migrate,
-					    unsigned long idx, unsigned long addr,
-					    struct folio *folio)
+		unsigned long idx, struct folio *folio)
 {
+	struct rmap_walk_control rwc = {
+		.rmap_one = migrate_vma_split_pmd_one,
+	};
 	unsigned long i;
 	unsigned long pfn;
 	unsigned long flags;
 	int ret = 0;
 
-	split_huge_pmd_address(migrate->vma, addr, false);
+	/* Process all PMD migration entries installed by try_to_migrate(). */
+	rmap_walk(folio, &rwc);
 	ret = folio_split_unmapped(folio, 0);
 	if (ret)
 		return ret;
@@ -995,8 +1012,7 @@ static int migrate_vma_insert_huge_pmd_page(struct migrate_vma *migrate,
 }
 
 static int migrate_vma_split_unmapped_folio(struct migrate_vma *migrate,
-					    unsigned long idx, unsigned long addr,
-					    struct folio *folio)
+		unsigned long idx, struct folio *folio)
 {
 	return 0;
 }
@@ -1166,7 +1182,6 @@ static void __migrate_device_pages(unsigned long *src_pfns,
 	struct mmu_notifier_range range;
 	unsigned long i, j;
 	bool notified = false;
-	unsigned long addr;
 
 	for (i = 0; i < npages; ) {
 		struct page *newpage = migrate_pfn_to_page(dst_pfns[i]);
@@ -1240,8 +1255,7 @@ static void __migrate_device_pages(unsigned long *src_pfns,
 					goto next;
 				}
 				nr = 1 << folio_order(folio);
-				addr = migrate->start + i * PAGE_SIZE;
-				if (migrate_vma_split_unmapped_folio(migrate, i, addr, folio)) {
+				if (migrate_vma_split_unmapped_folio(migrate, i, folio)) {
 					src_pfns[i] &= ~(MIGRATE_PFN_MIGRATE |
 							 MIGRATE_PFN_COMPOUND);
 					goto next;

-- 
2.56.1

