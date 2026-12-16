Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451424;
	b=pTJ2QCLw8EaeR70O20buurF7saWFITLVOAqMxdGix5/K7aWcvaSRNQOt3alwyyrgdBFu
	 TqKiNLM8lUrIYYooIh+ySTaZLVREAiBRAdaLF8gsH6ezIwsoQjkVOI1K7Ie7LoPAhPSdO
	 VveJgr/AQocLprPd10cHG20NmtbnohLXFGuQJMuz/rvaG9e69Q06346mJDf/y7QqhkTIM
	 93N3oMv+x9DOJp4wo1MxzsEmgCMK5/z9yoGyuM1f0qRco86KA0AJDxJ6KqKCsUlaZWnuh
	 XgZf2pBpKKRPO/fHc5GsNdRHO7GLaCtx57ieZdoh3u8TyZ/ytzZvxaPoGYxbXm4zsig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451424;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=XiAjU6zfBtkv1YcM4FxN984pTp1fxpbjUpmKTmaR19s=;
	b=gG/GmoGE0E602WP5lHdMw43ASYHJprerv1MbiJYlKjRHM0f/DIEWzio3+KCU9yro+KtU
	 zqXI0tt9Gdw09TX81SmZ7YSGQ5plH3gr83FAWwcAMroUeZrTf+jBeSZ5nxNr/K9sRuINt
	 Aoy+U5WWD+4BBgI4k++ECCBJhW4R2zHCC9adPq6jX04JPsiz/BOFTEqlHYc1yHNgthemd
	 w9GPC52mkh7G6EbnGYuc0Kgli+kaMNGZz4EDBc7YgtuKg/miORImyXfXloOOuBbbtTBfw
	 /NsSRR2e4Glqvag0V+kT1a7w4Y4IEmx2PLwcUaOdTN4VSO+lphWR2FuQze+RNJ/buiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VjC0KQHE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CEA3606AC4D;
	Wed, 16 Dec 2026 20:03:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VjC0KQHE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE0931F01569;
	Wed, 16 Dec 2026 20:03:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451424;
	bh=XiAjU6zfBtkv1YcM4FxN984pTp1fxpbjUpmKTmaR19s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=VjC0KQHEQgm0pvXhylcxFBkhREnyA2AJRAkiiIS/wkVG5uoCq7tDcXsWDlS78WMZK
	 8D+ntuSOQ80eUZ6XcCvWqoTSR9nPYALfdulgQnR43LvmH0tTTVTK1eIAzblXyaxRCX
	 tZBomlOFrcJtGSh/8PFH0VELvrf516FAnAAHE3aLoJG01aN/uAM6EP1fh395xEmSQm
	 3U/T0vl+bxhUEifTPXeiNDZT2t5enspF2LCeh/9Fcw+15YhldBy22PFTqBsmev5exH
	 E9RolV5L7naSD2yXGnw8uDJUpfyl/4avY9iF/nuS45RyqaUyIWtIXQmekOk3Xqs0G5
	 o7XtMUbn3P9ww==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:01 +0100
Subject: [PATCH 01/28] mm/migrate_device: don't block on folio locks when
 splitting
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
Message-Id: <20261216-fixes_core_4-v1-1-294d43c772ab@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2460; i=david@kernel.org;
 h=from:subject:message-id; bh=e31dB30mnWbXpHT5eQp7NLLxdv+3xgkEkrLJBV1Piz0=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3tW1BP6ZMS9g6lF+DpEtLN/3u909WXgvPTvuyfPIm
 11Xp36a2lHKwiDGwSArpsgSFHzf4OXLdbXVbnzMMHNYmUCGMHBxCsBEDngy/NPJeZ1y/+K0Scoc
 PpzeJvPnStskBmyYm6Uqf+3yhGKm/qWMDDdTz6xPmBT18+DJl+9FPnaEG634XzC1ZHWAzD7NVaf
 P3+YEAA==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

In migrate_vma_collect_pmd(), the fault handler still has the fault folio
locked, while the function collects and locks more folios.

To avoid deadlocks, it only trylocks folios it collects, similar to
other migration code that works in batches.

However, migrate_vma_split_folio() uses folio_lock() on any large
folio other than the fault folio. Therefore, a device-private page-fault
can deadlock with a migration that already collected a THP as a whole and
now wants to split the fault folio:

  CPU0                              CPU1
  do_swap_page()
    folio_trylock(folio_B)
                                    migrate_vma_collect_huge_pmd()
                                      folio_trylock(folio_A)
                                    migrate_vma_split_folio()
                                      folio_lock(folio_B)
    migrate_vma_split_folio()
      folio_lock(folio_A)

No in-tree driver can trigger this as is. But two page faults can deadlock
the same way if a third thread zaps folio_A using MADV_DONTNEED at the
right time.

Consequently, both tasks hang while holding the mmap lock in read mode.

Reproduced with a modified test_hmm that migrates larger ranges at once
and sleeps in the fault handler: after fork(), the child faults on a THP
while the parent migrates that THP and the one before it back to system
memory.

Let's fix it by only trylocking the folio, and failing the split if
trylocking fails. The callers then skip the remaining range, which is
fine as migration is only best effort.

This has low-medium urgency as we can trigger a deadlock, but the race is
hard to trigger.

Fixes: 022a12deda53 ("mm/migrate_device: handle partially mapped folios during collection")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/migrate_device.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index 3e5bd8a2ee136..d59413d92b089 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -96,7 +96,10 @@ static int migrate_vma_split_folio(struct folio *folio,
 	if (folio == fault_folio)
 		return split_huge_page(fault_page);
 
-	folio_lock(folio);
+	if (!folio_trylock(folio)) {
+		folio_put(folio);
+		return -EAGAIN;
+	}
 	ret = split_folio(folio);
 	folio_unlock(folio);
 	folio_put(folio);

-- 
2.56.1

