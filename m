Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451495;
	b=O+69GHM/IHMPw1TeVgY+oXSsNLpZKJwT5fKC48KoE4r4pMh3hUKhjrjSy76z2gMAZP3L
	 gbWqGCxz1sPx+K8qnW7d/EYB3e7eA3dhgKBX3jsia95C/CFV5aVcc2DhP2B2HWjCuTiLv
	 6wjIZ0+stqQ2HNArQ9DXggcYRhgESzyzKVSN7fr+Zcr/Q05kg7EW5yWOCNU0rotWy34f3
	 qUhk0nvlsztQBZ4GYHRPHTazeSC+vbfg4Ax3zJhaC0WqzMARScyFPZm9fYOfy0juM6M/a
	 4fXQzvPI9HfQ6WbutRIBv36iKrpQXEw0Jf9EUpcyASDJyEdNpO6IFwJ6xVntcVGKMow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451495;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=najYKZnklPIcAwzmg7+LeZhVGjM2CCQvNSc3d6sDyc4=;
	b=jB1ghsqwPuDM6R0bo9g3j8k2YcNDor0y1sizxb+tRJdndyS+RFW9MoItx8jM+eVKWUtc
	 kzHc/W8cGW0PwSiWoOIhpuPyZQOVVSb+rhAfU99u2FulTGsu8K05o7jcOzjlxGtqdm/fo
	 YH3d5Wgla0Yelip+qPvpTXBY9cMu6Lr3Xcxt54eco7EkEE1HrP1564tXAaaRmHZb1KDlY
	 SN2xD5WgLnuEHxok4WPOoNLcXlXyxFoN8I3Z6cslbL4Aw1a8coihmQtkpcrnjnAZCnH4w
	 rj/B6S8gRU/A6bIY3/ofpVuqm539xcj77C4q+520g4h/TXYKFQbsLY7ThwFn2OhJYOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="THAMY/6g";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFFE8606AC67;
	Wed, 16 Dec 2026 20:04:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=THAMY/6g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 698101F00936;
	Wed, 16 Dec 2026 20:04:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451495;
	bh=najYKZnklPIcAwzmg7+LeZhVGjM2CCQvNSc3d6sDyc4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=THAMY/6gTXjC5bZ6BMxbBJbijLkYooRf9akRD1aUs03FPROjVjoSXFRxeC5Jxxlg9
	 Ns2QfJn/6MXHqZxriBOrtK1kNps7cAP96pu+4dGJVKaGuzkRwO8GiSfCF4DZ4+dI+f
	 LPWs5fAPpJqAZ5TlvjuzS8lUpuYlf/nIpImAGFuwNDRQgQmWQgJZZaFb8+W+jh9xMh
	 x1RKfF852V3PWHxtTnjUo8k1JeugLO9l7qTmVAwkApjzr4hUeAIskjtSxaarq1YKVF
	 Z/0Iu5BRKb3c3SdgtKSxyTpxpziBtaiQD++FbmtqNeP8oV7OxGOR6/Rnvu596NS0Pd
	 jCu5jXkxK+iJg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:06 +0100
Subject: [PATCH 06/28] mm/zone_device: clear stale page flags on reuse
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
Message-Id: <20261216-fixes_core_4-v1-6-294d43c772ab@kernel.org>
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
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2804; i=david@kernel.org;
 h=from:subject:message-id; bh=1XXiBZuzza4Ml3GMiqMz6VpmX9qay30+l2/S+miUVqA=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3tUHR078t+RNy+3dZTcUZc7/2Pp0Z2/PCi8uWd8kz
 wnNr1R/d5SyMIhxMMiKKbIEBd83ePlyXW21Gx8zzBxWJpAhDFycAjCRaRcYGaYteT3v+bLeP/8y
 z+pHmrDkKZRzr11gu/tdzi+xfXfXBS9kZLi06M6HpIsPjeZmTLsZ86tjo/LeTxG3YydU9T85ztu
 UepMFAA==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

From: Chris Mason <mason@kernel.org>

The page allocator clears the page flags when freeing a page.
For ZONE_DEVICE folios, however, zone_device_page_init() only clears the
lowest flag bits when a driver reuses a page.

Consequently, some flags can survive. Even though ZONE_DEVICE folios
don't participate in LRU, we can still inherit some flags, for example,
during migration.

For example, migration only ever sets PG_swapbacked on the destination
folio. So if a device folio that was previously an ordinary anonymous folio
(PG_swapbacked) is reused for a MAP_DROPPABLE folio, the folio becomes
swapbacked when migrating it back, and reclaim swaps it out instead
of dropping it.

While setting some of these flags on ZONE_DEVICE folios is nonsensical
and should be cleaned up, let's fix it by just clearing the same flags as
the page allocator when reusing a page. Note that we have to keep
PG_reserved set.

Reproduced with test_hmm by migrating an anonymous page to device
memory and unmapping it, followed by migrating a MAP_DROPPABLE page to
device memory and back: according to /proc/kpageflags, the MAP_DROPPABLE
page is swapbacked afterwards.

This has low urgency, as it only affects device memory. No need to CC
stable.

Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: simplify description ]
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/memremap.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/mm/memremap.c b/mm/memremap.c
index a1e99a4c55c56..96e61b93469fb 100644
--- a/mm/memremap.c
+++ b/mm/memremap.c
@@ -491,6 +491,9 @@ void free_zone_device_folio(struct folio *folio)
 	}
 }
 
+#define ZONE_DEVICE_FLAGS_CLEAR_AT_INIT \
+	(PAGE_FLAGS_CHECK_AT_PREP & ~BIT(PG_reserved))
+
 void zone_device_page_init(struct page *page, struct dev_pagemap *pgmap,
 			   unsigned int order)
 {
@@ -503,12 +506,12 @@ void zone_device_page_init(struct page *page, struct dev_pagemap *pgmap,
 		struct folio *new_folio = (struct folio *)new_page;
 
 		/*
-		 * new_page could have been part of previous higher order folio
-		 * which encodes the order, in page + 1, in the flags bits. We
-		 * blindly clear bits which could have set my order field here,
-		 * including page head.
+		 * free_zone_device_folio() leaves most flags of the last use
+		 * set, so clear what the page allocator clears. new_page could
+		 * also have been part of previous higher order folio which
+		 * encodes the order, in page + 1, in the flags bits.
 		 */
-		new_page->flags.f &= ~0xffUL;	/* Clear possible order, page head */
+		new_page->flags.f &= ~ZONE_DEVICE_FLAGS_CLEAR_AT_INIT;
 
 #ifdef NR_PAGES_IN_LARGE_FOLIO
 		/*

-- 
2.56.1

