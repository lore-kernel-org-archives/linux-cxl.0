Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451781;
	b=ustfqqeH0SGLIKcCz107VICFmMNfIq3r7hzlToChc6lUQCsfWS/p76ad/BoYlmqdDA4f
	 NSKeyE1/sYhoLz1ZUsJxKiayas3J+GICNZao2miYr7nnu8blCYrc+wy9UuYZrLIgdbfDr
	 liAPsxbgUdEg0YUyVbRBpQQLuWupJ5oOLSGTdHbP4X4p86GtK4TNBxU46JIf5HE+n3o9a
	 NAqB3aVGH8MR5r+FARco1j55GHrj2kuPsZoLB8mVeCtxoIYsoWNUvTqSN+40nor8sYDqM
	 yEKrDm0VFBsY/XJ3vC3WOckruKYi65ToEwuVWmNwtiA02FcXbEaz+KIy4l+nX8MvENA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451781;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gJjVBs3jAbDg5V3SsqFomWMxk4fpfAiW2MxIOAZpqy0=;
	b=B8LDHw3lnSq6k3+QtpClyzFh/FRTa2YBmDDj4zmavxyYz0tWycALVLCPGuvtRpzNTDHL
	 Nh0rNCqWyPl4TZFJG2dGSUVn3Fi4Kf8a8AYSV3FWhFjePfm/YoMZa8GKCDFruR4yAQ3eP
	 BLrtLJk/M8NQIDJ6JP3CD9JTVuPeCvYVrPyeICmHMvLiJtBpqyfKLR7ol9v68JZRPe8eR
	 sKncPOUhWvViSvPPbKXoatuZRmyKU6fPEIEmjrHe200KziojtIsO0NqCzF/RUg176OaKI
	 hbN36mxfs4zsZ5nu6Pa2Q03RymdPmAfXTmzM5Z3SrnaTLFTGaaEipYhagw2V/e/XLVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4y9KX4r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B84F8606A31D;
	Wed, 16 Dec 2026 20:09:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4y9KX4r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C4141F0156B;
	Wed, 16 Dec 2026 20:09:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451781;
	bh=gJjVBs3jAbDg5V3SsqFomWMxk4fpfAiW2MxIOAZpqy0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=J4y9KX4r+W3PDTHViJikGloi3+IPOIZxJI4hjupCaREoRMph1YDZKSxJzdzd+ZaV9
	 0rzzNx13QV040o+xLQ96rXZuvQiVNdHcLzqNYJDYJFyVrSU160wpbAqD7Rd9knUdEa
	 D0sa0bCNPsc9+yXe7k5VYelB+xS4c1GpBjG1WEzZk0BEe2CAAsLWR3SwJg1bBI+BMk
	 rsIugORTZlIL8BIC8UBSa6xu+fWN3asKnH9chxZaPLU14w3uDHyrOaM9DIORTolfY4
	 hMO3YjtHQi8MmYJWNOBFV+z3WPHi4zQIdItj3ezeSH42jgh3YqTQinvnD0+Yzn1EOM
	 no3TnuYAJ/2zw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:25 +0100
Subject: [PATCH 25/28] mm/pagewalk: only walk PTE tables we observed
 without a VMA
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
Message-Id: <20261216-fixes_core_4-v1-25-294d43c772ab@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1893; i=david@kernel.org;
 h=from:subject:message-id; bh=I8PzJG1XDh7AZliLOhDam3U01Yly8oES3NP4V+XxMV0=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jX5yeieSQ5ZbqFx/VTSBrlt96Jq97EXHC74+lhm9
 6n5k7eldpSyMIhxMMiKKbIEBd83ePlyXW21Gx8zzBxWJpAhDFycAjARg02MDO2rpe39fKffWVCX
 JXgq4mv4ah33y7MiHJyX6M4LOJ7qnc7wP7pZLeGeZcOxudGSz+t+ui4QFjUXbAlZ/8zP5diJeHd
 XHgA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

Without a VMA, walk_pmd_range() reads the PMD multiple times to check
whether it points to a page table, and walk_pte_range() then reads it
again to walk that page table.

However, ptdump only excludes page table freeing, not vmalloc clearing a
huge PMD and installing a new one. So the PMD can turn from none into a
huge mapping in between, and we walk the huge mapping, such as an
ioremap'ed PCI BAR, as a PTE table.

Let's fix it by reading the PMD only once when walking kernel page
tables, and retrying if it does not point to a page table, like
pte_offset_map() does.

This has low urgency, as it requires ptdump racing with vunmap and vmap
of huge mappings. No need to CC stable.

Fixes: 488ae6a2b933 ("mm: pagewalk: allow walking without vma")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/pagewalk.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/mm/pagewalk.c b/mm/pagewalk.c
index e6493bbe6919e..b7b85f2221c7e 100644
--- a/mm/pagewalk.c
+++ b/mm/pagewalk.c
@@ -72,10 +72,16 @@ static int walk_pte_range(pmd_t *pmd, unsigned long addr, unsigned long end,
 		 * fit its pmd_bad() check (_PAGE_NX set and _PAGE_RW clear),
 		 * and CONFIG_EFI_PGT_DUMP efi_mm goes so far as to walk them.
 		 */
-		if (walk->mm == &init_mm || addr >= TASK_SIZE)
-			pte = pte_offset_kernel(pmd, addr);
-		else
+		if (walk->mm == &init_mm || addr >= TASK_SIZE) {
+			/* The PMD might change concurrently: read it once. */
+			pmd_t pmdval = pmdp_get(pmd);
+
+			pte = NULL;
+			if (pmd_present(pmdval) && !pmd_leaf(pmdval))
+				pte = pte_offset_kernel(&pmdval, addr);
+		} else {
 			pte = pte_offset_map(pmd, addr);
+		}
 		if (pte) {
 			err = walk_pte_range_inner(pte, addr, end, walk);
 			if (walk->mm != &init_mm && addr < TASK_SIZE)

-- 
2.56.1

