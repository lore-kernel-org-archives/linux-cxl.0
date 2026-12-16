Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451629;
	b=PacP11X3rvZQ/MNQH0JzX3g/YQeUOGDPnKriKzTx0Vobg9Hq/utCWlAR63xybLearspz
	 eIc7BmZLIXkXBDwfaKSZcemvmYXgvB1w2BOcSLEPVOL6GlYBlgTAnXXG2JOsJEAfaaT6X
	 M9Z9zuTU0zscgLaQNsD2a+X2iNPkxn67eH+wmh7lJLOXSO4N2f3P4cmGJXOn/+F9KLgBh
	 r7nNoMi4/BlL/EKJh4J+XCiuQ1Xt8mO1EbN5+WVDxS+43k/LwGn/oTmdxI6YCBj3Wocae
	 r8mO7O8Z6W52bXJ+9Is+lY5ojL3nH9LtNkDjgJvI4weR8iBkbeadtV8UDN5Tq3vHRTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451629;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=zV6tUj1i0pN6t688UdlyuKs4yaz7xQJ9VQVTltKnoGo=;
	b=MMWP+cLmIubbPkfAgFukRIHs1K/yBHRjqcO2iBZo5n2LNll5PsdFuWdsLLgcUhYNhClm
	 fbCq6Xh9wgTjkzwhl56YMXskXXo+Z/XQ/4pAvRIbSALg/FcmzUJ6B1j3Xx2So2FXrfYrv
	 JH93ha91/XM6Fb4kyyXUyK8rTOup32gdIEVZgKgo/g0mAOUCL25Unbf0jeQR9RxtILbSG
	 kBUEt+OUl98nf7b4V9Prk179XNi1BCSM3t+I0UHqDtVbMKEicRuLb5Alt1Nd24vGGSTLf
	 yzlRKmVoTaJMl/kefltBROrN+CLyFFJAs6DvN9ZB2PR6TUt2IPzA7eRy6ZY7HJm7qTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EkO3oHq+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7371D606B55B;
	Wed, 16 Dec 2026 20:07:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EkO3oHq+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84E871F01576;
	Wed, 16 Dec 2026 20:06:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451629;
	bh=zV6tUj1i0pN6t688UdlyuKs4yaz7xQJ9VQVTltKnoGo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=EkO3oHq+HAo9joCZuQKidFqYxS0imLTJXkjktFYEmf1XMuWhfWZKRmig/CLGWTW/i
	 MINbzj8q7uYtoCsswIiDREgLufyb43qpTNRoF+4CSh1GnJ78gzCRBat36K2ROt2s2T
	 P0EcVp3T5nsmT7X0GZ6rrRaYc26/3LhjdIhR7KPCIhDi4Dv0X7GV3tfxEFNJVifiYM
	 r9stZdrc7WhTtZgxz/hDaVqGIox1QbpgzrFsGomThJWpcsA54cV0Um+JB1tdIUod2o
	 SL2P0J2FqEVapsJMYNn1UyunV41MLobnu+aKpXlxBNNDFNkpVzh/Wr44QKYma67y5D
	 vx1+QNDjBw+/Q==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:15 +0100
Subject: [PATCH 15/28] mm/huge_memory: deposit page table before mapping
 the PMD in UFFDIO_MOVE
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
Message-Id: <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org>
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1639; i=david@kernel.org;
 h=from:subject:message-id; bh=MffHPtN2h8jH2+Rr8uyP0yYF7MjxrfKcCsIm3Pb2F0k=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jUonVSawXfJ7eGPQ3tFlFmuTWrY7lV2uHSrhlOqf
 VTpjaVVHaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEzkpynD/+qP7Vv6PeeFZjod
 kLZqC9JesLjga7fwxCVzq+NvSApIKjEytGy1KfP8ZZykx2V7aqFrpurDL7x34kVSA8Wjlz9Tnru
 aBQA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

When mapping a THP through a PMD, we must deposit the page table before
setting the PMD. On ppc64 with the hash MMU, the lockless hash fault
handler relies on that, as it will use the deposited page table once it
walks the PMD. Note that ppc64 has proper memory barriers in place to
make this work correctly.

However, move_pages_huge_pmd() sets the destination PMD before
depositing the page table. Consequently, a concurrent hash fault can
dereference a NULL page table. An unprivileged user can trigger this
through UFFDIO_MOVE.

Let's fix it by depositing the page table before setting the destination
PMD, like move_huge_pmd() does.

This has medium urgency: it can crash the kernel, but only on ppc64 with
the hash MMU and 64K pages.

Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/huge_memory.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 5cc21030aa6c1..49660d86b7df2 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -3076,10 +3076,10 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd_t *dst_pmd, pmd_t *src_pmd, pm
 		_dst_pmd = pmd_mkuffd(_dst_pmd);
 	}
 
-	set_pmd_at(mm, dst_addr, dst_pmd, _dst_pmd);
-
 	src_pgtable = pgtable_trans_huge_withdraw(mm, src_pmd);
 	pgtable_trans_huge_deposit(mm, dst_pmd, src_pgtable);
+
+	set_pmd_at(mm, dst_addr, dst_pmd, _dst_pmd);
 unlock_ptls:
 	double_pt_unlock(src_ptl, dst_ptl);
 	/* unblock rmap walks */

-- 
2.56.1

