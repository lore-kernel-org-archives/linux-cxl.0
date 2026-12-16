Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451510;
	b=nargPgMIsTLZ4RdH5f8rwv4GYIGiBWN9AFnvzGn5uSFRJ5c80PRG9/6XpEW6hBfMEhVc
	 mACzBWtRHpbX8tJEH7W145kr1fYe93Q+2/BP2nPzOwgnxk+t5UlYckc5ob/STm/7sF2l2
	 DYevv0DXcmwtaD4PLvBnXOu2dwcOIwb1CKeJwP73+abAYqQCYAktt7tGdiQzGanmbc4dt
	 ACaxZKbGkYP2FX1mfm0bmkD7oa20MnIygSFjlr/Gk+O2MgNxlYyYZtastYniPqK7YJP7c
	 owFR9zMRYRYDqMg2dJz+Ywe5+thwcUasSRsy/g+/q/EPY96+KBV+nLEfquI/V7uFc8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451510;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=38JzkfmN9GVtfv4j8RyvH67a2If2lhYkEK5KlSS81F0=;
	b=MuXILdH0xtOTzGOajY9GriAqOLgNXLhGcnao++TeFBVs0i5kpWGEpNY65PzevSTKVDwB
	 If1F6UNznlhY6/5HctAXSrag/xaVyWSm5TtZ5DkrihlDbRqGk5KCAnSTr0+sHpupTU/QD
	 GDAQJqmXVlmTFOwrjS5tznrtoSZjVFYvCFmsJwP1bmm62FijfB4a+QMYm4HRj+AgQU/dn
	 dvdejvouEvi7Lp1ifgITJ9THzlfy89t+cH/BwVXHFuEUYsubFixKIt4Zkn3GXPXBmLNNE
	 KBi2teJ5pwucCNLEwNkf4pkU7DOgQP4pFa35rUiCRqVTxZboyn9sR85CXX4+wLeor8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6H1zPQF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A4A6606AC7B;
	Wed, 16 Dec 2026 20:05:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6H1zPQF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAEB31F01562;
	Wed, 16 Dec 2026 20:04:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451509;
	bh=38JzkfmN9GVtfv4j8RyvH67a2If2lhYkEK5KlSS81F0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=f6H1zPQFCEliYsglj+ThwYq/IezEJsXg1/lZzZKyhmEyB81dpn8k2c3fTbdafgoFj
	 MrXQMJO87muTMccor5h1TYcJFphNbGI36oBErlylXynTLU4/QZPU7eOwcXyhdbBvbS
	 Fc+dgshi2xi7FU4OCUe52cwPU/cSHVXWio9iQH4II5I7uvsNFMGJ6pTXQsvS6EziYE
	 rk1xC3Rq3k8fEElqtKZhZhQA0cGBHaNnnaaXFWO6R1de0mOFjE8CsJHWrJu95obAT7
	 SoOYp4AeSKVwlj1h+tMYQaaMhPPec3hnSe0DB3RAmsLoM3DLFBWJs74mQSgC0PdhKz
	 FcT4iI+90gBUA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:07 +0100
Subject: [PATCH 07/28] mm/memremap: remove the KASAN shadow under the
 hotplug lock on errors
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
Message-Id: <20261216-fixes_core_4-v1-7-294d43c772ab@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2076; i=david@kernel.org;
 h=from:subject:message-id; bh=jtL928N+Y3qTirtCiWCsu/tcA0ggF8WAqF0nsTxPwjI=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3tXfe8XSq9x1+WWxSsoyjrN1ArO/vL0lMTFq4baDi
 y6FROz+1FHKwiDGwSArpsgSFHzf4OXLdbXVbnzMMHNYmUCGMHBxCsBErNcwMiySijq9oSphV0pt
 juWbpoqLXeHPP6fe1bwrbDRv4qOe6fsZ/gq4rHzKdOuFpf/p6IVvvaPlTOdVdk/O/Xi7xtf9xD2
 ROTwA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

pagemap_range() adds the KASAN zero shadow for the range under the
memory hotplug lock, and pageunmap_range() removes it under that lock.

However, if arch_add_memory() fails, pagemap_range() drops the hotplug
lock before removing the shadow in the error path.

Consequently, kasan_remove_zero_shadow() can free page tables while ptdump
walks them, or modify them concurrently with other users of the hotplug
lock.

Let's fix it by removing the shadow right after arch_add_memory()
failed, before dropping the hotplug lock.

This has extremely low urgency and was not reproduced as the setup is
pretty special. No need to CC stable.

Fixes: 0207df4fa1a8 ("kernel/memremap, kasan: make ZONE_DEVICE with work with KASAN")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/memremap.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/mm/memremap.c b/mm/memremap.c
index 96e61b93469fb..d5510b133a394 100644
--- a/mm/memremap.c
+++ b/mm/memremap.c
@@ -220,6 +220,12 @@ static int pagemap_range(struct dev_pagemap *pgmap, struct mhp_params *params,
 
 		error = arch_add_memory(nid, range->start, range_len(range),
 					params);
+		if (error) {
+			kasan_remove_zero_shadow(__va(range->start),
+						 range_len(range));
+			mem_hotplug_done();
+			goto err_kasan;
+		}
 	}
 
 	if (!error) {
@@ -233,7 +239,7 @@ static int pagemap_range(struct dev_pagemap *pgmap, struct mhp_params *params,
 
 	mem_hotplug_done();
 	if (error)
-		goto err_add_memory;
+		goto err_kasan;
 
 	/*
 	 * Initialization of the pages has been deferred until now in order
@@ -247,9 +253,6 @@ static int pagemap_range(struct dev_pagemap *pgmap, struct mhp_params *params,
 		percpu_ref_get_many(&pgmap->ref, pfn_len(pgmap, range_id));
 	return 0;
 
-err_add_memory:
-	if (!is_private)
-		kasan_remove_zero_shadow(__va(range->start), range_len(range));
 err_kasan:
 	pfnmap_untrack(PHYS_PFN(range->start), range_len(range));
 err_pfn_remap:

-- 
2.56.1

