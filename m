Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451814;
	b=LODJi78CXaJIe37FLaggZBq/MwVDbWyndvOu+BbTTOYbtzDg20MTwOTDfyJAXHY3/449
	 0BhqLZ5sl/9NY4c2QKQtocofOGQO+ccsclc9U38Oo4jt7Kw928UV5jieoTfxq/RtJblv7
	 Zbk567fK/+hnqydI3vxS0RUJgDP72LuiV5W3IL7eauaz8XuO9KEmrhVXhRhb2wA1zwAiV
	 LO9f9Iyoh2YVc9CMWNZspNOr/lyK1kuvyOmGvEWiqJfPGtCYs8YZAEl8kfFbp//CmMfXO
	 FWz06eRS7aTjnDHUIAquK1sfrdeddcuXGeGrgrGUHvQlKkGTiDyyJsJ2/n6o0nyuLqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451814;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=pnQIgzijB13IuQoY8wbcsgqRQ1NHz1PR3lNd7uDfTZ4=;
	b=Q/Z4GxNvTguDLVEdqmKQ1zaQzT1MxlcGm99tw9viOA42IBRx4AwAhYf6lC5kuQ9VKvKA
	 MONNa4eSfhFm9077S+lX32VFszm7Jq9bb9da+c+dSVlUnpfJFi2/rRpZsNB6ejO0suMt3
	 R33/jU9I0GUBIGCIxTX0HmFPvDop901Ou9++gk/b4E0SPDfi2icMfAXTrsr+x2g7ldip1
	 vV8Ies1d0Qcg8LlbXuIAkUDhhiS+/SwtzFhgaDEeKTX5yKFPc3g0VrM7hwgaqXjCBiaSq
	 M1+HLOG3n1ZKMgsUUSDBg+ko34wJ1ywTxZO42XYdFG+SDGf43WGk+1UP1jELrSWw3PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ALtIXTb7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DAEA606A338;
	Wed, 16 Dec 2026 20:10:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ALtIXTb7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36C251F01567;
	Wed, 16 Dec 2026 20:09:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451814;
	bh=pnQIgzijB13IuQoY8wbcsgqRQ1NHz1PR3lNd7uDfTZ4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ALtIXTb7CBVIjru8yOBd1A9J9gWfAZb+F8EG//qM7SX+h1G/NQmiHPFTHSHlOs3My
	 BgaqSLUeCVAtu7s/+5cw9hQ5UCJ/9HaBIwxzwslGdlA/c5asrBTfYHWx6lj1CmyFN+
	 hljoEiRxhtA6RNx+kgiZpodv6zEybnqyfpzHpcvpIhggv0xWFZZwzXwzKAhsOiof48
	 CU8BWe1dkQ4H5swIgqpb+qbMI5u0EorSdCrYiJqsToKRcsTGdnKSVRhfoVTrt8f8bM
	 /ABkmX5h/dWCJLHWSafMoebAREuCOJ8v7sYpSdg2EHZjg4VzeWpSABmyKqHytAHNAD
	 ecoO3nQSHfUbw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:27 +0100
Subject: [PATCH 27/28] mm/migrate: reject move_pages() of more than INT_MAX
 pages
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
Message-Id: <20261216-fixes_core_4-v1-27-294d43c772ab@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1233; i=david@kernel.org;
 h=from:subject:message-id; bh=TDuwN7RH+3JMIGzSLzzuHn9x77Ng7G0G82Udx5JTAf0=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jVtbY5atnyv6IxjhWsvsaV/Ng1ZpuTwq2dlyDJxJ
 YMrjNaeHaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEykfz7D/3DW1oqkhQa65j8q
 PBquLTa8u1A66xQXa4qz51nzcgubbYwMF6/pna60bXhyo+rW4gyBiVWhxprvdRYHfTj3+O+puV8
 f8wMA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

move_pages(2) accepts nr_pages as unsigned long, but do_pages_move() uses
int for the page indices and for the number of non-migrated pages.

However, we never check nr_pages. Consequently, with nr_pages > INT_MAX,
move_pages(2) can return bogus values without updating the status array.

As we only access user memory through get_user() and put_user(), this
only causes trouble for the caller.

Let's fix it by failing with -E2BIG for nr_pages > INT_MAX when moving
pages, as documented in the man page.

This has low urgency, as it requires an absurd nr_pages. No need to CC
stable.

Fixes: a49bd4d71637 ("mm, numa: rework do_pages_move")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/migrate.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/migrate.c b/mm/migrate.c
index 05372c7ced352..0c6dd7ddad721 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -2729,6 +2729,9 @@ static int kernel_move_pages(pid_t pid, unsigned long nr_pages,
 	if ((flags & MPOL_MF_MOVE_ALL) && !capable(CAP_SYS_NICE))
 		return -EPERM;
 
+	if (nodes && nr_pages > INT_MAX)
+		return -E2BIG;
+
 	mm = find_mm_struct(pid, &task_nodes);
 	if (IS_ERR(mm))
 		return PTR_ERR(mm);

-- 
2.56.1

