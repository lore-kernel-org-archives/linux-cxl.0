Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451614;
	b=CmcIYkxLEMmfyr1TCXniJayxK3cf5m91DUbppCN4sg2z/pphilIdQH3vRGZeNv8oCeCu
	 FDXIM/0kjQk1IDsOHUvhMO0Rxw3ZwilC71Ut40bWPq62UKSMI8l8FMe0mcUtW3mIr+peL
	 LPQM/q4A8PpgTDSOLlPr3xieqfIkGDlcAGfjdgG1hEFJDshq7iGMrYweJYoKiXsxHF0k8
	 SY7fUfoN8TGip/bHTKBifOh0lpeEQ8i+YJCHPhPw7hC7ohJCMhBXNMTVebUv5PvbZs3QL
	 WwuJH+YjtSnSM5yXGzPhlfdPK9rGSF4AAWhVL30Ix547OlzTzNa6tr+DYL5xbo2SoIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451614;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7N2xJLXzoqmSvjvZ0Bc3VSVnQi6dvF78VzUf+W7rkcM=;
	b=NXjHJahlfyonaRImqg5uWSv9Bqikvnu8uhiyNl9xEX1qaUyTpuvjWBVVggbDMaOsPGuk
	 YM+DjdplY8QOL34EsM3Tp2LG7cFVYRNLA7o6Llevxp64hjCRP4OLyswcAf9+e4lXabRAi
	 2ZQTaW3tOjYhNku3oli0V35RBRyyyIuE9K8pCkyH//kvgJ5Fb6ZDS/I3/mT1LutOlIygA
	 5BYdPiMQZb1/KqiGU3nEIJvn/fxiyhr/HqsS7Y4h7m6RUkXUkMT2VjsBwc9/NDZ3YeiFk
	 x1SAdQ8ruV4Mpm10DiRnxZ66cDeIPWIEn/wkyO0AIAts2CyifnYjacf4wkPFD/u7bNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FDCCfgLZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FA37606A680;
	Wed, 16 Dec 2026 20:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FDCCfgLZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEB1B1F0156B;
	Wed, 16 Dec 2026 20:06:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451614;
	bh=7N2xJLXzoqmSvjvZ0Bc3VSVnQi6dvF78VzUf+W7rkcM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FDCCfgLZVhfAKVUaXxJfYqvXlbdCOpAlpxw+GS/64W1GBqsIl6oypWl+AqY2b6XqT
	 AcezhnkTbtcc2NN7uQB8Y/1vwqRGRsJx5YqTXHE8axkyqB/0F0mT19bVpXaR0RFaaW
	 h7FzX04S1jFMSI9XoYU+p7nP/3nCTx514eyQPNC7GhU+dvH/04gCzOaomrW4FEBNF5
	 o7YszJVzPoS3LPuptM1xZp/G/X72aSd/aMOlLLhfd+6wsP3dB01vGh2pL31I6qEEhy
	 qfZL+CiJ09ZWwCmDkz30hvYYW760gs3S8+vwu4+Kr5RRVicW6bHq9qa0RxHVRQCe5i
	 ij09w9UaQqzqA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:14 +0100
Subject: [PATCH 14/28] mm/khugepaged: don't collapse anonymous memory in a
 reaped mm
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
Message-Id: <20261216-fixes_core_4-v1-14-294d43c772ab@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1653; i=david@kernel.org;
 h=from:subject:message-id; bh=gA1Rt/0maGgSDGz7C39t0WyRACv6Ca3u39pSulNV8eM=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jX432Tnl94550Dqu5SnaxWZSowv7ZpzhVHd84bmh
 aV2fxbodZSyMIhxMMiKKbIEBd83ePlyXW21Gx8zzBxWJpAhDFycAjCR1t0MfwUuW77PSozKN/e+
 +kDwwXwWro8GU/ujrI68t5aZv9Rsdhkjw9xFkvOPN31On8By/egfx7czeFb12iY6nGJnWnRnJkf
 bKR4A
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

We recently taught various places to check for unstable address spaces
before populating empty page table entries in CoW mappings.

However, collapse_huge_page() doesn't check MMF_UNSTABLE yet.
MADV_COLLAPSE can currently collapse in a completely empty PTE table,
effectively placing a zeroed THP. Consequently, anybody still accessing the
MM reads zeroes instead of failing.

Let's fix it by checking vma_may_populate_pgtable() in
hugepage_vma_revalidate().

Note that checking under the mmap lock in write mode is sufficient.
Collapsing file mappings already checks under the PMD table lock in
do_set_pmd().

This has low urgency, as the target MM is about to go away anyway. No
need to CC stable.

Fixes: 62b98015d988 ("mm: enable khugepaged anonymous collapse on non-writable regions")
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/khugepaged.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index 1c9fb79abd627..3a43063077ad5 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -26,6 +26,7 @@
 #include <linux/pgalloc.h>
 #include <linux/backing-dev.h>
 #include <linux/cleanup.h>
+#include <linux/oom.h>
 
 #include <asm/tlb.h>
 #include "collapse.h"
@@ -1053,6 +1054,8 @@ static enum scan_result hugepage_vma_revalidate(struct mm_struct *mm, unsigned l
 	*vmap = vma = find_vma(mm, address);
 	if (!vma)
 		return SCAN_VMA_NULL;
+	if (!vma_may_populate_pgtable(vma))
+		return SCAN_ANY_PROCESS;
 
 	/*
 	 * We cannot collapse VMA regions that do not span the full PMD. This is

-- 
2.56.1

