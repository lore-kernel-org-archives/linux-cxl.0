Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451676;
	b=PLr+3+nUuIPHNir/oWn0596LfrqIloW8CAJ0iXLWoYHeRvlgI949deVFPF40jxGVgynB
	 orl8XLMOtDR+URC0WlsVHlmIwjja2mpBAoiQX28aiAuY3HeBg8AsaoEYOQWVaWTHspDnb
	 Hd4LkDEyd+A7f1OJWV70flkKtGdta/uFmLY0PImdsPIdx/6kuuNqZDnAsG2QyLcQ41Q+L
	 +dnvV9mApb7CwF5oHXTGB/yQ3hFvF1vfR7Gur8CL7JbUFMaveRPKRHzGsFoooxI/tKBun
	 uKrvgEkpG5WLeernHHA+ij7H7OHMgEKVMl8WQgMGSwzF0VpLZI3NOoPKjJ6bU+rDF5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451676;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=rNSl27cPQflB7uI5TYJFgkuWqF64NlJggUMniQYY59Y=;
	b=AkZwjlC2FrKhScTtDnAFkncqKqSLsCX8o4S+UttaZePOt9qR0l2WQ44WvjqIZ8fSbhs9
	 BWG3WKn+Fq2AlPVKvzBWSWMRhacmAOLMg7KQ3Rwewl5jujNtudYaxB1qtkCUN2nngViRH
	 5zX7+h8pZFoXFGjomTCzWoIKdCSTQAHxU6KKOwAfCTW230NNLXVkyEyLsQHCGcu0t2e1W
	 NVq9kNEU+R4JO8g6IDrJ35WvaMD5cO4Gi+ucaY4oz+xy8xDjM1jKPUtfqB1Tlpfve1Wvs
	 GdRXCHWZbw4awVy6JWeGVjPAUAng7BE8MKonHSG1Qop1tNsN5AWhxBWhAfTjPYNmOlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N00860aT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0E85606A681;
	Wed, 16 Dec 2026 20:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N00860aT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 182E61F00936;
	Wed, 16 Dec 2026 20:07:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451675;
	bh=rNSl27cPQflB7uI5TYJFgkuWqF64NlJggUMniQYY59Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=N00860aTvhE0h93QId1ooNUN/TzCuN98rgGY988KnHeDcmAeiXcgzpTEoBPm3GK+s
	 AeqJecRusUdiib88qI9LTdZvyNKr1Im+/hEfBmYcQL0XdABkseGNAXYUHfH0mNsj8p
	 4CiJCiVrKTGPZOGusLq6io26BZPlmbUDU6FxwOzNqunXRzo7/GmqGlIknj2D9llpjr
	 h7iBoxG/ja6C02Xuj+G0PFmFZoMdpitwZT/Sdhzw2Fv3kMHp5cMxVb2b9QLzffbz1u
	 nP2RL8BhWpKdOW+qrX2bwXCzPSlOCEoevoTyrX8wDGgjD3zpy8wGY+87bOt0nuYii2
	 aD4+e2iVsX+5g==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:18 +0100
Subject: [PATCH 18/28] mm/shmem: don't pin inodes in the huge shrinker
 without __GFP_FS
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
Message-Id: <20261216-fixes_core_4-v1-18-294d43c772ab@kernel.org>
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4340; i=david@kernel.org;
 h=from:subject:message-id; bh=3f5KUZ1LSE/pwLcaWLmnKhT1F+DpyqPgcmCmYSWwmJ4=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jXm/kw7IMK+xj7pxZf3D6+o5V75P8nw91/VaXZLY
 62ORP7g7yhlYRDjYJAVU2QJCr5v8PLlutpqNz5mmDmsTCBDGLg4BWAiu8sYGZ7kdMSfqDg5Sf7O
 PoPJJcfPf9v1//7zvTL3ElewdjoLn1ZnZOiNZP3W269+56THjmnNftm5xh21vkcYeqa2aMRvK16
 rzQkA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

shmem_alloc_and_add_folio() unconditionally calls
shmem_unused_huge_shrink() when running out of space to split large folios
beyond i_size.

However, as it doesn't check for __GFP_FS, shmem_unused_huge_shrink() might
drop the last reference to an inode. Eviction then waits for swapoff (or,
since commit 8f59173b5ca3 ("mm/shmem: hold off eviction in
shmem_writeout()"), writeout) of that inode, which might in turn wait for
us.

For example, the loop worker of a tmpfs-backed loop device used for swap
can trigger this.

Let's fix it by not grabbing temporary inode references without
__GFP_FS, like we already do when eviction is disallowed. To have that
check next to where we grab the reference, forward the gfp mask to
shmem_unused_huge_shrink().

Without __GFP_FS, we therefore no longer split large folios beyond i_size
when running out of space. That only affects unusual setups, such as
tmpfs-backed loop devices or NFS localio, or writers in NOFS/NOIO
contexts.

Maybe in the future we can just avoid the temporary inode reference?
That would clean all that up.

This has low urgency, as it requires an unusual setup, and we were not
able to reproduce it. Still, CC stable.

Fixes: af53d3e9e040 ("mm: swapoff: shmem_unuse() stop eviction without igrab()")
Reported-by: Chris Mason <mason@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/shmem.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index 52d061d054562..44311de947be5 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -864,6 +864,7 @@ static void shmem_unused_huge_del(struct inode *inode)
 struct shmem_unused_huge_scan {
 	struct list_head list;
 	struct shrink_control *sc;
+	gfp_t gfp;
 };
 
 static enum lru_status shmem_unused_huge_isolate(struct list_head *item,
@@ -885,11 +886,11 @@ static enum lru_status shmem_unused_huge_isolate(struct list_head *item,
 		return LRU_SKIP;
 
 	/*
-	 * Do not grab temporary inode references if eviction is disallowed, as
-	 * we might later put the last remaining one and deadlock (e.g.,
-	 * swapoff).
+	 * Do not grab temporary inode references if we might not be able to
+	 * put the last remaining one: without __GFP_FS, or if eviction is
+	 * disallowed (e.g., swapoff).
 	 */
-	if (atomic_read(&info->stop_eviction)) {
+	if (!(scan->gfp & __GFP_FS) || atomic_read(&info->stop_eviction)) {
 		spin_unlock(&info->lock);
 		return LRU_SKIP;
 	}
@@ -991,7 +992,7 @@ static void shmem_unused_huge_requeue(struct inode *inode, struct folio *folio)
 }
 
 static unsigned long shmem_unused_huge_shrink(struct shmem_sb_info *sbinfo,
-		struct shrink_control *sc, unsigned long nr_to_free)
+		struct shrink_control *sc, unsigned long nr_to_free, gfp_t gfp)
 {
 	struct shmem_unused_huge_scan scan;
 	struct inode *inode;
@@ -1002,6 +1003,7 @@ static unsigned long shmem_unused_huge_shrink(struct shmem_sb_info *sbinfo,
 
 	INIT_LIST_HEAD(&scan.list);
 	scan.sc = sc;
+	scan.gfp = current_gfp_context(gfp);
 	if (sc)
 		list_lru_shrink_walk(&sbinfo->shrinklist, sc,
 				     shmem_unused_huge_isolate, &scan);
@@ -1088,7 +1090,7 @@ static long shmem_unused_huge_scan(struct super_block *sb,
 	if (!list_lru_shrink_count(&sbinfo->shrinklist, sc))
 		return SHRINK_STOP;
 
-	return shmem_unused_huge_shrink(sbinfo, sc, 0);
+	return shmem_unused_huge_shrink(sbinfo, sc, 0, sc->gfp_mask);
 }
 
 static long shmem_unused_huge_count(struct super_block *sb,
@@ -1112,7 +1114,7 @@ static void shmem_unused_huge_del(struct inode *inode)
 }
 
 static unsigned long shmem_unused_huge_shrink(struct shmem_sb_info *sbinfo,
-		struct shrink_control *sc, unsigned long nr_to_free)
+		struct shrink_control *sc, unsigned long nr_to_free, gfp_t gfp)
 {
 	return 0;
 }
@@ -2334,7 +2336,7 @@ static struct folio *shmem_alloc_and_add_folio(struct vm_fault *vmf,
 		 * Try to reclaim some space by splitting a few
 		 * large folios beyond i_size on the filesystem.
 		 */
-		shmem_unused_huge_shrink(sbinfo, NULL, pages);
+		shmem_unused_huge_shrink(sbinfo, NULL, pages, gfp);
 		/*
 		 * And do a shmem_recalc_inode() to account for freed pages:
 		 * except our folio is there in cache, so not quite balanced.

-- 
2.56.1

