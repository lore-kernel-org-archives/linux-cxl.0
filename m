Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451466;
	b=XTki/B6ondVsLUOUHvUZRRf/XN51DgVrr3fqTz8wdOpZtQo9jTf047v2A8h/5WFw9t31
	 XvBlBGiF02nwIP0SvwoyrvITpt9OW8B13JbyqQPZ5sy/xlF04Gt2u4hioeqZqW0o3cKce
	 4OAAV3bfgv7l+C508Tlcx2d8839NAEcfboexU8/SPAVekzwgPAKDIm+IFSlOobq5om77W
	 bEGzk/CU8qEIt/qNDga5he0sHcVz1axpokeXjRBDSEg4Y3lh2D36nLJbBgRqSQ4i/VcDr
	 BHt+z3nqI1YYoIieuaKVyDuTpKuRVOzJzJtdiZooYKdxKdiP4Uxu0ztJf+QZWxVGfYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451466;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jNO/oEomoBXxfRgCetNpnGIL3ZTOFGehBE8hgULzkDc=;
	b=exvz8ga57Cz4INXCY0W/kOQGPHA11lKLrssJUfn7mku3PH1gOB3Z/5WIkzW8sSJa13AB
	 ADekSfN/H2e93SQ/waypwumpOwJ72U1tGUh1oicIBXH16Ol8R11Q2a96LJvE0+IhqRv8O
	 LrYewZcSHzwTP/qsutupKSR23jg0naXh6rRCgtrfXY8ZyNoKudCwVm5hBPh6MkwfEYPcV
	 YhcD5FHZeiiJ3r5xKgm9/BSUoT8sSw6c9dSOXFgvV/sjn5MGvcyYJN3ISHGlv5Az7aZ54
	 SZpn8N+HR/6DxoKtwDJDbqO/Eob0+OxZLHAmBsHntoAnXcy5PL4KBFt8t7wdcxcl8nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rm3nLdHx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C39606A327;
	Wed, 16 Dec 2026 20:04:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rm3nLdHx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED6101F01565;
	Wed, 16 Dec 2026 20:04:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451466;
	bh=jNO/oEomoBXxfRgCetNpnGIL3ZTOFGehBE8hgULzkDc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Rm3nLdHxWMDHqp3s/FVdVk4eUGXIsS4MYVUgOcXMVFdyo+m1DHYFcFDtBn5XhNBve
	 KbNmNNRj4RkWUOsxIptMiI+Kxy33HpMGz0Y3iU8ALLn1uXKM+ZryUW1T+SPJPkxGRn
	 wrqR95UBdaDVeFpk6QvoG3P4IALiQNFxnXOvVDPhF56ohUgOTI59wHCmsS0gcRT+rO
	 Bm2KVizhlc0ZfBIl5T6I627ktTwieYgOplJkHQsYS7Qp5UYK5fgmDogTo/8s7cGUU+
	 23a6qu9zf3cfluKpic5Yevnn0o7UcUi18cKbZOjUZrFsifHyvX0kCwKf3A75cemRWW
	 U+/lqIG3usWBQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:04 +0100
Subject: [PATCH 04/28] mm/migrate_device: reject unaligned ranges in
 migrate_vma_setup()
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
Message-Id: <20261216-fixes_core_4-v1-4-294d43c772ab@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1741; i=david@kernel.org;
 h=from:subject:message-id; bh=1aQaJGIG9dm1c+jKsnEPR2XX7b6BVJzbcnW4H+Oh9g0=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3tUfZTnuXLDz2lyeKb73dkz12jljdeCrt3OPdKxj+
 xa3dePBmR2lLAxiHAyyYoosQcH3DV6+XFdb7cbHDDOHlQlkCAMXpwBMRLSJkeF6fhHjkSXqO5+r
 NLjqtcv+m7TgxLfI8u2tMw649SeVyzxm+Gf5ffHCFjtPjquta1+GT8k7wr7HQDdJROrmxOigDIX
 djpwA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

migrate_vma_setup() computes nr_pages from the unaligned start and end,
but then rounds both down to page boundaries.

If "start" is not page aligned, the rounded range can cover one page more
than "nr_pages", and things will start to go south when filling in the
array, as we would write past the end of the caller's src and dst arrays.

All in-tree callers pass page-aligned ranges. Let's make sure nobody in
the future stumbles into that by just rejecting unaligned ranges.

Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/migrate_device.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index 4f2f9f5576005..07bf84f6a8f38 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -723,6 +723,8 @@ static void migrate_vma_unmap(struct migrate_vma *migrate)
  * Returns: negative errno on failures, 0 when 0 or more pages were migrated
  * without an error.
  *
+ * The start and end of the range in @args must be page aligned.
+ *
  * Prepare to migrate a range of memory virtual address range by collecting all
  * the pages backing each virtual address in the range, saving them inside the
  * src array.  Then lock those pages and unmap them. Once the pages are locked
@@ -785,8 +787,9 @@ int migrate_vma_setup(struct migrate_vma *args)
 	const struct vm_area_struct *vma = args->vma;
 	long nr_pages = (args->end - args->start) >> PAGE_SHIFT;
 
-	args->start &= PAGE_MASK;
-	args->end &= PAGE_MASK;
+	if (WARN_ON_ONCE(!PAGE_ALIGNED(args->start) ||
+			 !PAGE_ALIGNED(args->end)))
+		return -EINVAL;
 	if (!vma)
 		return -EINVAL;
 	/* The migrate_vma page walk has no hugetlb support. */

-- 
2.56.1

