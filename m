Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389119;
	b=MWRDTo9cjWAsLh7pjt6+U2oOc6KEzW09nz+O+/NgOj0ucD68UJqwqRI28xkauIHTXUCZ
	 SkSzD/siTBS2xI7o73qIwfKL+w7rYtQTToJ8bWocW/lCuR6Gme5cGWjzgMpSUOVfaGgYA
	 iYeoSogg5wtp7lu3ZoPiooexbZnWFK+cmStVeRvLXTg82h0h0axWjSHEDRtBuXapL5PGL
	 1yHNIDReLNOcvyqmfJrp+PXouF/sZjsBFedTo8UVXUuPSILB0XYnTa6EOgpKIVn/IPcTm
	 qZN4hvBEG/Fky5dEoL6loEC3GmLO5L4+vsGOyhw1iDyDcr1/eeQR7+0Wfq8SIILRmSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389119;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ci678X6+TD4w8s10y99DTaL5/HRx/AFCrcH+FhAJl9M=;
	b=cnX48llGbTKGzZcf3ie0APEtZd8Smf0KbVuBdZB0c9PGhFe+ukojduyllSPwsj41TLny
	 e7vX1qrWeaZ/afhy8OnPSj1n9kitHKcgwRS1cQ+BnVDElaxgCEkW23temrrwbr6tRIBqP
	 9G7jq55yHCMGF6XMZEultnngEldzlCarrDs2FO37+SUMS+YCBKDrxgvoKE3BEAnrIqSqm
	 KZWK8gzDufKpyP74eiYhxBPJr00+rgJXP2imIUGsLY5VEh5BWyHpgRkbeWxNI1NXKebhC
	 jNj1s2RO17DJ6khUYtvFXciXy0KuhQSeyHQK2SFadSckbGRJS8yZ5fhENm+iWYJyzBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXJ4z2NR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68AC0606A322;
	Fri,  4 Dec 2026 12:58:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXJ4z2NR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7109C1F00933;
	Fri,  4 Dec 2026 12:58:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389119;
	bh=ci678X6+TD4w8s10y99DTaL5/HRx/AFCrcH+FhAJl9M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=iXJ4z2NR04EvYYj5Q49atEaTUyds4MOXfYkI4blcXIUv2VOgxOeCy9kcbWm2lrtLU
	 vKesacII1QwUVL48fkoBBCDnxYjWdDLYutI63caZo+F/ZVgpWjRyqsf/gmil5J5ye9
	 a4u+Jp9V6JizNT4x16Mg0yv8B3KAuylYjLRzDGKwhkSIcj4REPql5K9onTcBTeye66
	 ATU7lMg6xxJ0eqhSGZflrusWNWeuOPHSUeGJxI9Mx4vhpK3gtNmGES9YKc/BewFtVR
	 I0TdOTrMyeyDS2eNuk9wTU0Mv4h93MyUSVGedp5AWvYNcRSQuP5zb928i7vArxQ5b2
	 GHylqrGgBye5Q==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:50:18 +0100
Subject: [PATCH v2 27/31] mm/ksm: don't convert a shared anon folio into a
 KSM folio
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
Message-Id: <20261204-fixes_core_3-v2-27-9aad65727632@kernel.org>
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
 "David Hildenbrand (Arm)" <david@kernel.org>, stable@vger.kernel.org, 
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8086; i=david@kernel.org;
 h=from:subject:message-id; bh=8zAYhg0sAtPWIY7BEQKSKZNZeDQD6AjMLVHgDwEt1xY=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtjNKT3ntf10gfNLlo2ncwgXmLcH39///4n+qd0rK5
 tvf1r3q7ShlYRDjYJAVU2QJCr5v8PLlutpqNz5mmDmsTCBDGLg4BWAiNlwM//OXc6S0xfIZMBy9
 /4xPX3lHxewgo5TNaz079x0xFXbnOc/wV968uOF06QXHnY0799grr7jxZcam8laPVafczOK9Hjb
 e5AIA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

So far we were under the assumption that only VM_MERGEABLE VMAs may
contain KSM folios, because we unmerge when clearing VM_MERGEABLE, and
KSM only merges within VM_MERGEABLE VMAs. Various infrastructure (e.g.,
rmap walks) relies on related properties: for example that a KSM folio
is always mapped at rmap_item->address, also in child processes.

We ignored one scenario: turning a COW-shared folio into a KSM folio in
one process will make all processes mapping it suddenly see a KSM
folio, even if VM_MERGEABLE is not set for them.

Consequently, rmap walks can miss such folio mappings, resulting in
the KSM folio no longer being reclaimable or migratable.

Worse, if such a process calls mremap() while the kernel is migrating a
KSM folio, mremap() moves the migration entry that try_to_migrate()
installed, and remove_migration_ptes() will not find it at its new
address. Once migration frees the source folio, the moved PTE still
holds a migration entry that refers to the freed, and possibly already
reused, folio: the next access through that PTE will hang, or worse.

Further, if ksmd scans the child, rmap walks will not even find the
parent's VMA: the child's rmap_item references the child's anon_vma,
which the parent's VMA is not linked into.

Let's fix it all by refusing to convert a folio into a KSM folio if it
might be shared with another mm. When merging two folios that are not
KSM folios yet, try both directions: as long as one folio is not shared,
we can merge.

Shared folios can still be merged into an existing KSM folio, the shared
zeropage or an identical folio that is not shared. Only identical folios
that are all shared will no longer be merged, which should be fine for
the known use cases.

Note that other processes might only hold a swap entry for the folio,
and map it after swapping it in. As the previous commit only copies KSM
folios at swap-in into VMAs without VM_MERGEABLE, also refuse to convert
a folio that is in the swap cache, unless we can free the swap entry.

This has medium urgency, as an unprivileged process can trigger a
use-after-free if KSM is enabled.

Fixes: 80e148226028 ("ksm: share anon page without allocating")
Fixes: 5beb49305251 ("mm: change anon_vma linking to fix multi-process server scalability issue")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 Documentation/admin-guide/mm/ksm.rst |  3 +++
 mm/ksm.c                             | 47 ++++++++++++++++++++++++++++++++----
 2 files changed, 45 insertions(+), 5 deletions(-)

diff --git a/Documentation/admin-guide/mm/ksm.rst b/Documentation/admin-guide/mm/ksm.rst
index 8968ae3f55c0a..079db28bfc5b4 100644
--- a/Documentation/admin-guide/mm/ksm.rst
+++ b/Documentation/admin-guide/mm/ksm.rst
@@ -27,6 +27,9 @@ KSM's merged pages were originally locked into kernel memory, but can now
 be swapped out just like other user pages (but sharing is broken when they
 are swapped back in: ksmd must rediscover their identity and merge again).
 
+Note that KSM might not merge identical pages if each of them is already
+shared between processes as a result of fork().
+
 Controlling KSM with madvise
 ============================
 
diff --git a/mm/ksm.c b/mm/ksm.c
index 509bd78156583..fe7b3b60540db 100644
--- a/mm/ksm.c
+++ b/mm/ksm.c
@@ -1494,7 +1494,9 @@ static int replace_page(struct vm_area_struct *vma, struct page *page,
  * @kpage: the KSM page that we want to map instead of page,
  *         or NULL the first time when we want to use page as kpage.
  *
- * This function returns 0 if the pages were merged, -EFAULT otherwise.
+ * This function returns 0 if the pages were merged, -EBUSY if page must not be
+ * turned into a KSM folio because another mm maps it or can still swap it in,
+ * -EFAULT otherwise.
  */
 static int try_to_merge_one_page(struct vm_area_struct *vma,
 		unsigned long addr, struct page *page, struct page *kpage)
@@ -1509,6 +1511,12 @@ static int try_to_merge_one_page(struct vm_area_struct *vma,
 	if (!folio_test_anon(folio) || folio_test_ksm(folio))
 		goto out;
 
+	/* Avoid lock+split if the folio is obviously shared. */
+	if (!kpage && folio_maybe_mapped_shared(folio)) {
+		err = -EBUSY;
+		goto out;
+	}
+
 	/*
 	 * We need the folio lock to read a stable swapcache flag in
 	 * write_protect_page().  We trylock because we don't want to wait
@@ -1524,6 +1532,18 @@ static int try_to_merge_one_page(struct vm_area_struct *vma,
 		folio = page_folio(page);
 	}
 
+	/*
+	 * Turning a folio that is shared with other processes, or that other
+	 * processes could still swap in, into a KSM folio can result in KSM
+	 * folios showing up in VMAs that never had KSM enabled, or in VMAs that
+	 * rmap walks cannot find. So just deny on any sign of sharing.
+	 */
+	if (!kpage && (folio_maybe_mapped_shared(folio) ||
+		       (folio_test_swapcache(folio) && !folio_free_swap(folio)))) {
+		err = -EBUSY;
+		goto out_unlock;
+	}
+
 	/*
 	 * If this anonymous page is mapped only here, its pte may need
 	 * to be write-protected.  If it's mapped elsewhere, all of its
@@ -1598,7 +1618,9 @@ static int try_to_merge_with_zero_page(struct ksm_rmap_item *rmap_item,
  * try_to_merge_with_ksm_page - like try_to_merge_two_pages,
  * but no new kernel page is allocated: kpage must already be a ksm page.
  *
- * This function returns 0 if the pages were merged, -EFAULT otherwise.
+ * This function returns 0 if the pages were merged, -EBUSY if page must not be
+ * turned into a KSM folio because another mm maps it or can still swap it in,
+ * -EFAULT otherwise.
  */
 static int try_to_merge_with_ksm_page(struct ksm_rmap_item *rmap_item,
 				      struct page *page, struct page *kpage)
@@ -1642,7 +1664,8 @@ static int try_to_merge_with_ksm_page(struct ksm_rmap_item *rmap_item,
  * to be merged into one page.
  *
  * This function returns the kpage if we successfully merged two identical
- * pages into one ksm page, NULL otherwise.
+ * pages into one ksm page, ERR_PTR(-EBUSY) if page must not be turned into a
+ * ksm page, NULL otherwise.
  *
  * Note that this function upgrades page to ksm page: if one of the pages
  * is already a ksm page, try_to_merge_with_ksm_page should be used.
@@ -1655,6 +1678,8 @@ static struct folio *try_to_merge_two_pages(struct ksm_rmap_item *rmap_item,
 	int err;
 
 	err = try_to_merge_with_ksm_page(rmap_item, page, NULL);
+	if (err == -EBUSY)
+		return ERR_PTR(-EBUSY);
 	if (!err) {
 		err = try_to_merge_with_ksm_page(tree_rmap_item,
 							tree_page, page);
@@ -2359,8 +2384,19 @@ static void cmp_and_merge_page(struct page *page, struct ksm_rmap_item *rmap_ite
 		struct folio *tree_folio;
 		bool split;
 
+		/*
+		 * Try merging in both directions: if one folio is shared but
+		 * the other isn't, one direction will work. Merging will fail
+		 * if both folios are shared.
+		 */
 		kfolio = try_to_merge_two_pages(rmap_item, page,
 						tree_rmap_item, tree_page);
+		if (kfolio == ERR_PTR(-EBUSY))
+			kfolio = try_to_merge_two_pages(tree_rmap_item, tree_page,
+							rmap_item, page);
+		if (IS_ERR(kfolio))
+			kfolio = NULL;
+
 		/* We might have split the folio. */
 		folio = page_folio(page);
 		tree_folio = page_folio(tree_page);
@@ -2375,7 +2411,6 @@ static void cmp_and_merge_page(struct page *page, struct ksm_rmap_item *rmap_ite
 		 * split_huge_page should succeed.
 		 */
 		split = folio == tree_folio;
-		folio_put(tree_folio);
 		if (kfolio) {
 			/*
 			 * The pages were successfully merged: insert new
@@ -2401,7 +2436,9 @@ static void cmp_and_merge_page(struct page *page, struct ksm_rmap_item *rmap_ite
 				break_cow(tree_rmap_item);
 				break_cow(rmap_item);
 			}
-		} else if (split) {
+		}
+		folio_put(tree_folio);
+		if (!kfolio && split) {
 			/*
 			 * We are here if we tried to merge two pages and
 			 * failed because they both belonged to the same

-- 
2.56.1

