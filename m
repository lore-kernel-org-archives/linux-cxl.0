Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451481;
	b=yWtbDehOiARL85YRmYKbThytHcAJHTMqBXMjFBtd4n9fmTHamfdfSqgWh2W4fPCK1ECh
	 Jphu5j6tViELssEmNNe4nQnigEU9NMXFgxZue3BW1aq4nIocGs8vfYTjsQSJs70gP7/V0
	 lDesPz1/9R3Qu5MWpWRSoijTRsC2ImrPXo1CFODoP35meTTcJx0rec53M8iWZKISjQ6eO
	 szsAjOonqdc1IOB3rRwHKfjSQU3MG8ZZiKKj24RpmVRLOBQPObM/DFQN1wuT2d29Dt2Gu
	 Dbtucai+Myak5xgm2Wjo/QiDjc6yg9ldkK143MxS3rSNdk1exSMPirQrKqMzng/v6bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451481;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=03Rsmu1LLR0qv2O0ygkv+V6fTKo958cpAhcmmS1i4Fw=;
	b=cqWtj6p6Xi2qysSZXuKaMiBODVmi1Ark9u0beS3bO13H7/uQlIn0lZb/kGRKnPLEcBmc
	 cyVbiejObjW619Rc5jsLid4pk5U0mxFe3iWJ6uwYxgtlwUe2/KTI2JkG8mFxjkcme6sLW
	 8+zajDH8rksWgqGSkIaqptIeddMfApdcNSIVY5bvbFhrTZjHVQiYzZzCTZ706KXmHViTi
	 luwe8G0vcrjZU672PvrUIIp2yJzR47bQ4+V6cYp4AcKNAEi5mj4L6Uyrwq/fJuyZzY1Al
	 1by7fnY70QffGsFTtHsXQs/+KzNJY7lQ94KpOjj7QyIS8ySGruhn6D1z735O6lSmQkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TUlqB6+A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53414606A339;
	Wed, 16 Dec 2026 20:04:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TUlqB6+A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDDC61F01562;
	Wed, 16 Dec 2026 20:04:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451480;
	bh=03Rsmu1LLR0qv2O0ygkv+V6fTKo958cpAhcmmS1i4Fw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=TUlqB6+APk/c5fieoZWcuUaBEWTDRIzRzZng9wHTt6HaMHImcgxpWlJwUHhYFGSKp
	 QDUpavBrpu1TdlSs1JEvGv+DvPjnD5VnFTxYbOyDHRSu2f4j9hlMXAV7Z4pyXT0Mgg
	 kczTyGUdl+hUsftpry5yyyAswhhn+8YVMoef5c5LlEgVU6F5MbMZjGtE/nUZtvhyb8
	 pmSV6TBS9MK2rJF++/29wur7P0sxPSCD98jqJA2USy83pSl6UbLWQgPT1dTgibQLlr
	 qMjTil1EqQ8FjFmNRQFN1CRr/vH7YcvyTMeyUny6pMXs7kalVzYtZPuZ2OV77fxZBa
	 pzifCmUzByEAw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:05 +0100
Subject: [PATCH 05/28] mm/migrate_device: account KSM zero pages that get
 replaced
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-fixes_core_4-v1-5-294d43c772ab@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1371; i=david@kernel.org;
 h=from:subject:message-id; bh=7W/r5WzXjqUCcfv7SvlAIxI4fAq9APHg2Og3Q7KREQw=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3tXfqpsX4p4jcpVhYWjE+tV5bvzpAcuWWPKr2No29
 bietc3sKGVhEONgkBVTZAkKvm/w8uW62mo3PmaYOaxMIEMYuDgFYCJSzxkZOiTD3N88bJ+mP8M2
 RfuUmrOx/eLdyi6BNQJiN9eEnp8XzMiwOdfQxO3mnP9lq7df/rZNqMn/y9nFaYdM3fzXV+av6T3
 BBQA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

migrate_vma_insert_page() can replace a PTE that maps the shared
zeropage. If KSM placed that zeropage, we don't decrement the KSM zero
page counters.

Let's fix it by calling ksm_might_unmap_zero_page(), like other code
unmapping / replacing such PTEs does.

It's a shame that migrate_device code duplicates core-mm code in broken
ways ...

This has very low urgency, as only statistics are affected. No need to
CC stable.

Fixes: e2942062e01d ("ksm: count all zero pages placed by KSM")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/migrate_device.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index 07bf84f6a8f38..e5841f5a3c39c 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -5,6 +5,7 @@
  * Originally written by Jérôme Glisse.
  */
 #include <linux/export.h>
+#include <linux/ksm.h>
 #include <linux/memremap.h>
 #include <linux/migrate.h>
 #include <linux/mm.h>
@@ -1180,6 +1181,7 @@ static void migrate_vma_insert_page(struct migrate_vma *migrate,
 	if (flush) {
 		flush_cache_page(vma, addr, pte_pfn(orig_pte));
 		ptep_clear_flush(vma, addr, ptep);
+		ksm_might_unmap_zero_page(mm, orig_pte);
 	}
 	set_pte_at(mm, addr, ptep, entry);
 	update_mmu_cache(vma, addr, ptep);

-- 
2.56.1

