Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451524;
	b=OgLQdJg3Up+eQVPTi9lcSLq24vlFyKc4gkMKl/wzDDFRVAV5W0sF0vO8BrO9DL/Qv8wJ
	 ys0qjjGjXHvtZbctE7NnMZJOXmSGR0cin9TymWAzMv5z8hMvJrlUVZwSw9s1Jzm3mcGF1
	 6EKBqs1F4FN/ClN17Giw9TTzIgG+yXuiTXSYYAFIyyExZTU0pN9Fi1BpwL/EhMal3/xs0
	 QWkXCELTOA10oEo62mGBLJsit9edskHL3LNkIj8xrAYtkdS4nYLz5Dfajt95QcImNgcms
	 irjFsIuwK/zTQY0CBL3hW4GWUQKeGLKlf0Ef4O+Ow1aF3eAleddIRqrw9mCALxmbjBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451524;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=rEkhJLHRjm/peNaQPA6kENCPd78CVCV1pSboTWnijao=;
	b=tiY1dn1bv9LBITkCEt1FMOf9xzUuv1gWnn1bqS1k5xoarhUdrLSlSAqEecE0ig5DFYPM
	 Ev1tTBBRBItsiWQ+Ror9hwIDYsrTxDv+905+3YUif5pIkPvedO7xgbxxH/PvknZgEG1Kf
	 32yor2CynH7xNinH0onk+690iggCMkAwUUDBmblurUdTnWHwxRC998KAjqqVA4ZLVg1i3
	 BpLsjk71Un9k9u6S8anrHgFsbtjX1cObqRUmUMuytJ3mY3U3EN7IcljIGqNCZbUmOZaSR
	 IvfS5TPmzn6TuIkTKopKfOc482fmtB56BsV9Z8WPTc9jXxoF5ZyfTDc+qcYesBHcYkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cW12GtwD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0348606A6A6;
	Wed, 16 Dec 2026 20:05:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cW12GtwD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 584031F00936;
	Wed, 16 Dec 2026 20:05:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451523;
	bh=rEkhJLHRjm/peNaQPA6kENCPd78CVCV1pSboTWnijao=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=cW12GtwDawUKvjwoW9CeUWqPnzd5rf46Ca7mk0EPjPoYCnB7qZuQwsLBDuSftAbUs
	 1uCrgLcXVvEC4GMmwzvds17dBdNBdaZqElwPdjIGZv5vc0b2yywyGZ/mBz/2BVLfij
	 mwf2drIowyRNUHHITu8nm+rvXQ2t2eIWzyJvtBOAe0qBmZGt/rmxbICx220mjw9X2B
	 6T070Chnz7ecZ9JnmjCqibyc6YDpQRIueNfpQwqi+A1SlgliiotQn0swCekTB2hv0Y
	 trC4FnnwhCRBf/XgTyMkS4cN2WS19rONtCt5HWWqvd1VoFKJEHrcd7IT0qGqAmgvJO
	 QGACSW+pcl/Iw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:08 +0100
Subject: [PATCH 08/28] mm/userfaultfd: don't move KSM zero pages with
 UFFDIO_MOVE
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
Message-Id: <20261216-fixes_core_4-v1-8-294d43c772ab@kernel.org>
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
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1312; i=david@kernel.org;
 h=from:subject:message-id; bh=whWbEvDdEXlzspfbOdlTXYdZZJas8aEQ3W2OQskx5ZM=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3tVz7Hvewhom3F5SN/P87NYs9/IJvwqvBedmZl8MC
 hb+0G/dUcrCIMbBICumyBIUfN/g5ct1tdVufMwwc1iZQIYwcHEKwETiPzAyfPuWY2KX6CGzrkRd
 8qv4+sn/nPee+b/ipej9DqaWXz9KlBn+aT1Yvzs52P35nOkCpwR+/LQumSL2qPGSzoxfu/2Nbbm
 WsAAA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

move_zeropage_pte() installs a new zero page PTE at the destination. If
KSM placed that zero page, we lose the KSM marker (dirty bit), so the KSM
zero page counters never get decremented.

UFFDIO_MOVE refuses to move KSM folios. Let's fix it by refusing to
move KSM-placed zero pages as well.

This has very low urgency, as only statistics are affected. No need to
CC stable.

Fixes: eb1521dad8f3 ("userfaultfd: handle zeropage moves by UFFDIO_MOVE")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/userfaultfd.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index 4bcf18a2188b5..8f95f866311b1 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -19,6 +19,7 @@
 #include <linux/userfaultfd_k.h>
 #include <linux/mmu_notifier.h>
 #include <linux/hugetlb.h>
+#include <linux/ksm.h>
 #include <linux/list.h>
 #include <linux/sched/mm.h>
 #include <linux/mm_inline.h>
@@ -1455,6 +1456,10 @@ static int move_zeropage_pte(struct mm_struct *mm,
 		double_pt_unlock(dst_ptl, src_ptl);
 		return -EFAULT;
 	}
+	if (is_ksm_zero_pte(orig_src_pte)) {
+		double_pt_unlock(dst_ptl, src_ptl);
+		return -EBUSY;
+	}
 
 	zero_pte = pte_mkspecial(pfn_pte(zero_pfn(dst_addr),
 					 dst_vma->vm_page_prot));

-- 
2.56.1

