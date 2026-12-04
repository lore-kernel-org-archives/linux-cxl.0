Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388847;
	b=enFI59pposAWbLef+xb+swtzyf3h0Vx6U5PsPQN3LOC/8CEstjwRCuVWVyOQl3qcp9OJ
	 7v8oMZJfDKIyCJ0V68FovsNQ5DhE5+i2D9gVzctMkf85eUnMGffZc0pt49uEvD9cWACwC
	 tyaPnftsEjG6Y6X71+yETi1bI3VQOrGa+KBthS89YA67MqQZsiQoDOfeWrtd2XfsNI7n+
	 LzpRkhe6QptWynnJaR6BF+VaR84hPd3im9P2AfZ10phM/Ihr6+wZW0tB5a0VF7QlEWbHa
	 mLlVdizZ21fk7iBj+Jz0sqB7x4t0OAtPlba2ju/s7OZzrHzisN8q1RCmPUKbO9qHeyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388847;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QpC4v/qRSxnd0Yv2+Oxj7ksvfGWgNEINzL8lChcscQo=;
	b=oTulYZbwoj1y8bpcPeF1ArWN58V1YncXpuP14Djx4WMQhPfKEt5F2+D+ozY5JHQVF3p+
	 zJf5KEYDi/ZAdPWHIuuw9lp5Oid5N3cWlfggeWslC2L4XZMAFeN2u376tAkKwRdk8Bf2S
	 ix+V1FdWD9BcVYFDhuy6f/5fAacN+F+bF7s+dId9MTq8LnLVl7qEx/Ae6Ddb8cLrp2BUc
	 EGWq37V0y33eXQ0Wbyoymg0wHoUGSu/h/3P9tiXxkW+Ipf4os8ou+whk4VFK+jso6Ssqr
	 WnFa7XfSj9tkvZ2Wq/gHocvZWfrju3O9qYZJcFZCZKTrprBdudUHUlpl+OFHKZ1xqZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWiNHT4j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23DAB606A32C;
	Fri,  4 Dec 2026 12:54:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWiNHT4j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70F4C1F0093B;
	Fri,  4 Dec 2026 12:53:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388846;
	bh=QpC4v/qRSxnd0Yv2+Oxj7ksvfGWgNEINzL8lChcscQo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=oWiNHT4jtaUr4Y2EB1fXLJFonEnMyWasUgrEZIVxAHXJLQ2BIQcXXPl9TiGgPAMfv
	 K2R/i5hEd4F5A4uMhcJmw5/HcCNe58diMC80o8BIvYvgYOJpItSORvPVXGLbxDZNsK
	 o1fhWKJHmbRkPK+xQz4YcPvo9QBMoi1VbxgKgCzoIZ8Ixc6EmghcyfQ1GkwvTylzOs
	 0nJdzopNEVR3LMacTQ1BCFz1nSWWG5vVW0rGwdgTCwMzYqzn0aWsdQUBDRBRlP8ZPE
	 QMkHdsk/V4BHdlXX50lp7GZ6YmQV415/imauFd/foq/DjZHFDqBfenFf5OcEx8bbn7
	 PUSwqUsvuaV3w==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:50:03 +0100
Subject: [PATCH v2 12/31] mm/khugepaged: check PMD support with the folios
 locked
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
Message-Id: <20261204-fixes_core_3-v2-12-9aad65727632@kernel.org>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
In-Reply-To: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
To: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, 
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
 David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3928; i=david@kernel.org;
 h=from:subject:message-id; bh=R+hgOF3rDUKgQzFrxAUNukyqMq8iD0QFAoTWFz17VV4=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtv3/v6yJL9yY69mOy2tXvEo7ebSjoe+lZHho8Ca/B
 9OTbu050VHKwiDGwSArpsgSFHzf4OXLdbXVbnzMMHNYmUCGMHBxCsBEnGIY/scx3NJ33PC1ZK+U
 1qc7Ky+L/1R7+On9h3DfyS8ir1cYxl1mZDjpsMbj3eVtc17KTf1qGbbRbHJdx/QK4SuM11jSQh7
 YCzADAA==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

From: Chris Mason <mason@kernel.org>

A collapse that races with chattr +j on an ext4 file can store a PMD
folio in a mapping whose maximum folio order no longer allows it, as
the maximum folio order can change once the page cache is empty.

ext4_change_inode_journal_flag() empties the page cache and then lowers
the maximum folio order under the invalidate_lock. But collapsing only
checks early, in file_thp_enabled() under the mmap_lock, and
collapse_file() merely has a VM_WARN_ON_ONCE() that the same race
triggers:

    madvise_collapse()                ext4_change_inode_journal_flag()
    ==================                ================================
    mmap_read_lock()
    file_thp_enabled()
    mmap_read_unlock()
                                      filemap_invalidate_lock()
                                      truncate_pagecache()
                                      ext4_set_inode_mapping_order()
                                      filemap_invalidate_unlock()
    collapse_file()
      page_cache_sync_readahead()
      xas_store(new_folio)

Consequently, on a nodelalloc mount, a write fault on that PMD folio runs
out of journal credits, resulting in SIGBUS and an ext4 file system error.

Let's fix it by checking again once we have the page cache folios locked,
stabilizing the maximum supported folio order. A MADV_COLLAPSE that loses
the race now fails with -EINVAL, like one that starts after the chattr.

While at it, drop the shmem related TODO+comment and just check shmem
as well, as proposed by [1]. This change was made possible by
commit eb92d97f7e6a ("Revert "tmpfs: don't enable large folios if not
supported""), which went into 7.2 along with the commit we are fixing.

This has low urgency, as chattr +j requires CAP_SYS_RESOURCE.

Link: https://lore.kernel.org/all/12bac4614aa4b37490e92051d484f4f2cb215076.1789701677.git.baolin.wang@linux.alibaba.com [1]
Fixes: 8a088263a097 ("mm/huge_memory: remove READ_ONLY_THP_FOR_FS from file_thp_enabled()")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: rework code; adjust comment and description ]
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/khugepaged.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index a2d13d989a558..de00e0d2a6d5f 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -2301,13 +2301,6 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
 	bool readahead_done = false;
 	bool any_non_shmem_dirty = false;
 
-	/*
-	 * MADV_COLLAPSE ignores shmem huge config, so do not check shmem
-	 *
-	 * TODO: once shmem always calls mapping_set_large_folios() on its
-	 * mapping, the shmem check can be removed.
-	 */
-	VM_WARN_ON_ONCE(!is_shmem && !mapping_pmd_folio_support(mapping));
 	VM_WARN_ON_ONCE(start & (HPAGE_PMD_NR - 1));
 
 	result = alloc_charge_folio(&new_folio, mm, cc, HPAGE_PMD_ORDER);
@@ -2543,9 +2536,17 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
 	 */
 	try_to_unmap_flush();
 
-	if (result == SCAN_SUCCEED && nr_none &&
-	    !shmem_charge(mapping->host, nr_none))
-		result = SCAN_FAIL;
+	if (result == SCAN_SUCCEED) {
+		/*
+		 * A filesystem can lower the maximum folio order only once the
+		 * page cache is empty. Recheck now that all old folios are
+		 * locked and still in the page cache.
+		 */
+		if (!mapping_pmd_folio_support(mapping))
+			result = SCAN_FAIL;
+		else if (nr_none && !shmem_charge(mapping->host, nr_none))
+			result = SCAN_FAIL;
+	}
 	if (result != SCAN_SUCCEED) {
 		nr_none = 0;
 		goto rollback;

-- 
2.56.1

