Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451796;
	b=inkKuItalqZS6uNf4fuD6dHagmPHDeunIW2nJ/sZp6V6KmHeTFDYdSA/ToUSF6CRvW3q
	 Bs9TzbeYmp+btUejJz0gTyOXHbVdb7Xbnk2k6wxlvh5AAAWAin0g2aPQTp7kyjyQV35Qs
	 Oh/JpMN5xGIyHppDgnODj6LE3gtSrWYEGdVWHGDT3SRsJsd35P70g1qu7dm6g40Zni88W
	 qhksGN8Zeqkn4D37wngF/Tgg8Jw+6iX/JrrAmZe/OGqvmwp3/DjBrIsJNxDFvskkPzSkc
	 oxotv+PXp7eKHUECxU7q/7oaISmKOJ4y5vS/FEpAG4yOdHExIOKfBGhcKDfY8W+G1SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451796;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=K8RmkXU43TLTNAUFmWZVNpILM0SfzOeUzdX0Xkv5WfI=;
	b=wiktZGPnR4BOhIul/aroLnQNiKtdCHOVBNB1YWNQpyezvMZxaYL2HZ4BZX2Iy5Rojd7V
	 AueBXSxkA6BiQYZzDjDbI3oC6diZhy8fJqa65DlJWTG+N61J7RqCC61ND6062sQoYfFrq
	 JPcZ8bCbYMwHvc1rtOTKiZxsmcdGn6TIl50foKISinNLl6BHELhq1nyF89OBCCLn0A3q+
	 YfXdePFQ/NKoLQ4NX2QUFYNTMHKacHn88E2yJcuwR1YxQk7HdsxQN7KeQNJbUYuFqz47C
	 c6ooXYAKmVB556/AJ40o9fm1BWWo7iArfmb0NXuuywncX1LbIYm+nOB+/ljzN+HbdXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cstiNiQ3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6CEC606A693;
	Wed, 16 Dec 2026 20:09:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cstiNiQ3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27C3F1F01566;
	Wed, 16 Dec 2026 20:09:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451796;
	bh=K8RmkXU43TLTNAUFmWZVNpILM0SfzOeUzdX0Xkv5WfI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=cstiNiQ3/JXTICM1EtkjSUfDyyVho3fT+73G+4IgaqMK8UxH0Z7/gyQNWwNf2Qe3f
	 LSFLG+g/XXSwtDCri+aE6+hS6B+5BRkGlAviMxOPpdlo+hC6ADf5O3/jHkejrRexwC
	 tZDhC7v5m3qWAc67TTooQtDnStUkN7dE0pQjLihdmykAu1ZTIMwTYSYw2uqFWCIowC
	 f0Qo9cvrmXCSUyqhVqnaJx9XQNXQRiB3VCVvORmFGpPZ0/7YWo/IOfq6+tdvKbF46H
	 U9LwofxCf2wv+AuxqXAxrGBrPjjM0p5pxvRPu9haTeZVo5GBdx0IcXkVQ0Zdz9RROW
	 imRfJi5KGQgwg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:26 +0100
Subject: [PATCH 26/28] mm/mempolicy: make mmap_lock waits for write
 killable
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
Message-Id: <20261216-fixes_core_4-v1-26-294d43c772ab@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2127; i=david@kernel.org;
 h=from:subject:message-id; bh=mVGc7X4KWw+fS8QRHyfYzeXwwsaas+40lM5rRE1FTdc=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jX9Wj+Rff7iBdpu7rdtQ3k8bhu+9Fp+5YSL3Ofvn
 S8P/NBZ3VHKwiDGwSArpsgSFHzf4OXLdbXVbnzMMHNYmUCGMHBxCsBEntQzMiyfn2GjsEt3y6Ea
 84klzdYevS98NqU9tIw6/3Lp+xnhL2MYGbqOZpVnrf/fFON0cOr5wsL69ry3f890fNq9JTSUa3m
 YIzsA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

From: Chris Mason <mason@kernel.org>

The OOM reaper reaps the mm of an OOM victim after grabbing the mmap_lock
for read using mmap_read_trylock(). With a writer waiting for the
mmap_lock, mmap_read_trylock() fails.

However, mbind() and set_mempolicy_home_node() wait for the mmap_lock
for write using mmap_write_lock(), so killing the OOM victim does not
stop such a wait. Consequently, if an OOM victim waits there while
another thread holds the mmap_lock for read, the OOM reaper fails to
grab the mmap_lock, and eventually gives up without reaping the mm.

Let's fix it by using mmap_write_lock_killable() instead, like most other
syscalls already do.

This has low urgency, as it requires an OOM victim waiting in these
syscalls while another thread holds the mmap_lock for read. No need to
CC stable.

Fixes: aac453635549 ("mm, oom: introduce oom reaper")
Fixes: c6018b4b2549 ("mm/mempolicy: add set_mempolicy_home_node syscall")
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: simplify description ]
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/mempolicy.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 8d1f9cec580bc..cce6875c06531 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -1591,10 +1591,12 @@ static long do_mbind(unsigned long start, unsigned long len,
 	{
 		NODEMASK_SCRATCH(scratch);
 		if (scratch) {
-			mmap_write_lock(mm);
-			err = mpol_set_nodemask(new, nmask, scratch);
-			if (err)
-				mmap_write_unlock(mm);
+			err = mmap_write_lock_killable(mm);
+			if (!err) {
+				err = mpol_set_nodemask(new, nmask, scratch);
+				if (err)
+					mmap_write_unlock(mm);
+			}
 		} else
 			err = -ENOMEM;
 		NODEMASK_SCRATCH_FREE(scratch);
@@ -1860,7 +1862,8 @@ SYSCALL_DEFINE4(set_mempolicy_home_node, unsigned long, start, unsigned long, le
 		return -EINVAL;
 	if (end == start)
 		return 0;
-	mmap_write_lock(mm);
+	if (mmap_write_lock_killable(mm))
+		return -EINTR;
 	vma_iter_init(&vmi, mm, start);
 	prev = vma_prev(&vmi);
 	for_each_vma_range(vmi, vma, end) {

-- 
2.56.1

