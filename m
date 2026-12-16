Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451554;
	b=QtSmLtOKkYwLqAgTAk6KzBSp1nOGn9hgf/w2nMR7JUw1hsP1+DBFbfPReoaL9wGYBqn4
	 aIkaW7BqgoOf/sOQhKH1+vEXO/4aiVpRrU9tJyr+VDB1dYinZwYb/MJJpHtlaxx+WuuOq
	 oDdFLIWwCR/pQ2cVwTKeCx4xIf5MOwz34kS5MAp4sO+TMaOrvdWVohKWjGS9xpybkrKqU
	 eiJSkLMmT8ZJKctvX+EN7PeUt6dRaX6Lr4y9ywZGgqkEuwNWZ9Hx7AcaZVvdFZcAyfKBH
	 Ny9sFYHOpKuTMjD8sm6+aiWWJCmy4Ih0Dwj+XJquRgT0oMjm5LOeSsHtfBETf/E1mrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451554;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=WlifPOE7hEeatsqS4iogGQFp3U/Q1j0+03dB+gH2hyY=;
	b=zMKv2TNhdFS12pYW06i4sNxIsJQgWUttAXUckD1kMqMXTR+T8VCKEdENC+LsFDWqMFzO
	 +bwNGSRqcPb7ybdvKTIVR9yMN58UKNi4PHBzdTQHiEpoyht474ofolrPbEdnpNOqt3M2G
	 1vnORA6r9QIkIBwY77bz1OOIat+vsx7Pd+KfMUbYl50rsSX+7SMUzyE0GqEF16cCiR+S6
	 yY8TNRnmdDPwRa54188Nym7GBIEMniA5be45Llc2RaKE6k0ZmpIdwLGWuXSNsFd4NFpUb
	 9FpnUcyXDX2YcmAtr2lS351ecc72TdTNb/TK7N5daUwPkRZu90cEWN2pdElQ4QKiitA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QehKivZR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E8F606AC59;
	Wed, 16 Dec 2026 20:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QehKivZR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4ABBA1F01562;
	Wed, 16 Dec 2026 20:05:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451553;
	bh=WlifPOE7hEeatsqS4iogGQFp3U/Q1j0+03dB+gH2hyY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=QehKivZRE269ab3wHPH5PPoyH71Mu1Krw68Oc029bKbfKfffnmI5vtfd8q3IAgHqz
	 BvPUofyUjkkP9v88w/BY/wiOcXOQ+BtgbxdU8CJEP1Vd7tAN4C5khkzVzT6E+WSKfs
	 8WUSRt6qC3bHEBHYfoAWh4hzCTmTAo/lVVfmgMnNay/9328aNrMJZzfk51pjwwQgdI
	 UJe06rjbw/Vl0jwwjYGSKzC6M7fNMQFRs8hODJwq3xpOY+zH5NLjwT98y0++9CmhcF
	 ORcgtSCQGpkKH24BuGKSxSO8xY+/8eccqmhKLDh9GMiUnus/HZNFwc/+lqceeWts3c
	 81C/KfAM25grg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:10 +0100
Subject: [PATCH 10/28] mm/gup: don't follow special PMDs and PUDs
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
Message-Id: <20261216-fixes_core_4-v1-10-294d43c772ab@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2975; i=david@kernel.org;
 h=from:subject:message-id; bh=SMP2VRccmODtUGVu779bbuJlcl9lrc7G7nLhRoZ0qXs=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jV8CT418VNYo330tN695yZPtq///vbCyq6Cbz53l
 jULOPB4d5SyMIhxMMiKKbIEBd83ePlyXW21Gx8zzBxWJpAhDFycAjCRXcsYGf7tOGc/VTjm9SPP
 nd3764pqr797e+M7w976U9KlXG8ji9sZGRqe7baLcEw9uVC54VKSqFKLwZsNrTYPX1/KtOuucbP
 WYgYA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

follow_huge_pmd() and follow_huge_pud() are so far not aware of special
mappings that don't map a normal folio; they only handle the huge zero
folio correctly. vmf_insert_pfn_pmd() and vmf_insert_pfn_pud() can
install such special mappings.

GUP-fast rejects such entries (special PTE/PMD/PUD bit set), but ordinary
GUP only rejects VM_PFNMAP, not VM_MIXEDMAP.

With VM_MIXEDMAP, as used by /dev/mshv_vtl_low with large PMD/PUD,
GUP can end up grabbing a reference on whatever pfn_to_page() returns.
If the PFN has no memmap, we can crash. Otherwise, we might grab
references on free or frozen folios. If the PMD/PUD spans multiple
folios, we take all references on the first folio, but unpinning drops
references of the other folios: we leak references on the first folio
and underflow the refcounts of the others.

Let's fix it by using vm_normal_page_pmd() and vm_normal_page_pud(), and
handling special entries just like follow_page_pte(): fail with -EFAULT
for FOLL_DUMP, keep allowing the huge zero folio, and return -EEXIST
otherwise.

This has medium urgency, as it can corrupt folio refcounts, but only
privileged user space on OpenHCL can trigger it through
/dev/mshv_vtl_low.

Fixes: 7bfe3b8ea6e3 ("Drivers: hv: Introduce mshv_vtl driver")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/gup.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/mm/gup.c b/mm/gup.c
index 00e61a5aebcf7..86a9447d3ca91 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -746,10 +746,14 @@ static struct page *follow_huge_pud(struct vm_area_struct *vma,
 
 	assert_spin_locked(pud_lockptr(mm, pudp));
 
+	page = vm_normal_page_pud(vma, addr, pud);
 	if ((flags & FOLL_WRITE) &&
-	    !can_follow_write_pud(pud, pfn_to_page(pfn), vma, flags))
+	    !can_follow_write_pud(pud, page, vma, flags))
 		return NULL;
 
+	if (!page)
+		return ERR_PTR((flags & FOLL_DUMP) ? -EFAULT : -EEXIST);
+
 	pfn += (addr & ~PUD_MASK) >> PAGE_SHIFT;
 	page = pfn_to_page(pfn);
 	folio = page_folio(page);
@@ -797,16 +801,20 @@ static struct page *follow_huge_pmd(struct vm_area_struct *vma,
 
 	assert_spin_locked(pmd_lockptr(mm, pmd));
 
-	page = pmd_page(pmdval);
-	folio = page_folio(page);
-
+	page = vm_normal_page_pmd(vma, addr, pmdval);
 	if ((flags & FOLL_WRITE) &&
 	    !can_follow_write_pmd(pmdval, page, vma, flags))
 		return NULL;
 
-	/* Avoid dumping huge zero page */
-	if ((flags & FOLL_DUMP) && is_huge_zero_pmd(pmdval))
-		return ERR_PTR(-EFAULT);
+	if (!page) {
+		/* Avoid dumping the huge zero folio. */
+		if (flags & FOLL_DUMP)
+			return ERR_PTR(-EFAULT);
+		if (!is_huge_zero_pmd(pmdval))
+			return ERR_PTR(-EEXIST);
+		page = pmd_page(pmdval);
+	}
+	folio = page_folio(page);
 
 	if (pmd_protnone(*pmd) && !gup_can_follow_protnone(vma, flags))
 		return NULL;

-- 
2.56.1

