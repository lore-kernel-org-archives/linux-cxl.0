Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795947084;
	b=iUROU1PZp7SH1YoSwCbzTWEcSpTE+aICVT71szA7pnbx4q3Zq4VxfEXqYKmNUxBVZPEG
	 KFh/dRY4Npc5L3F66igJaY0EcVnQUIS6NLCDDAQD3jg8jQfaC33vR7/sDhYd+y7qTKGNM
	 Nhi770GzFcUbfj/davi0e8VtAfnGGM9InjjYaloO7UZ+xMvJC4+aoRhrUE9WtRCVmihQ4
	 2D5khubWjhPRa3lZxwNN+uxUS5fSCm+ljCJt1MBrQUa2OvAytaUPgdvjbJURVAaFqJQ1Z
	 n74Rn8GXKuoStSm7jRaqWTEmmerZsLt8gzYPrlQOJnbXT1tC0B37PUzEXN4Il7iUOtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795947084;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=uxBUo9BW68m04W51cn0tYMyQjIQrF5fLNJ2gjhFc4dY=;
	b=Sw6gSDfCL3S3kru2c68BUWGY4NRZczYnlwwmm/uUVOKwjkOKjg1LnxwP8v5b9oNKNjed
	 nFPgNf6vwC53Oz5irNw37opr8ypsq/KVD9rNrPh/igLpyk3Vy/+LpM2T5Tfq3WgdstsBO
	 Jh9Sf5h9pMX+Oar+tDZ34Yg4LIWv9yHBdzavw2kHPSCrOYRJU8yduNUTO+8evsIif6UEL
	 V17U/trxDdNpxsD7/vbbaxZ3QGLF1OyQeRR84Gh3ExPjeLjr8EC3gCx93nEn7eTCzO3L4
	 TrWd2JyJ6nyS9sTM9p2kF+qkBZeFwi6r3UlnlLW3k9sLHUOmpO62twa7DCbg4TtqGTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLgUyGo4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A94606A31C;
	Sun, 29 Nov 2026 10:11:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLgUyGo4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E6AD1F00896;
	Sun, 29 Nov 2026 10:11:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795947084;
	bh=uxBUo9BW68m04W51cn0tYMyQjIQrF5fLNJ2gjhFc4dY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=OLgUyGo4OMNLp/aeR9uj7HGmtfyLmvBqrSqLrwo6Xsyxk5KX+ShOB/r8oPAKehnMW
	 +RzeboUCe/BfUxJZQTEcrw4X2AhBGRGZ6YwrlNhUd8wHrGn5TYHFAiu0CcEK1RCBHs
	 uYqyru6xDKOztiMo0PVGSnyp+chjSzxZnOYeBdaRI8vjm6h0skTdcslIzzWXg8uk+p
	 0UimnytcSzZ3Gati6PRpoLK4uC9vTe5qMnLxTE9zp9IkXCpxczC/J/s7QD9iyQO+te
	 dypppWdZxQWj39H11lVRKiQRnlo6cTmTtC2ZlykfdCjGyuaA57KIOsr23KAb3nNRqF
	 ZRrhqi8DrzHpg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:45 +0100
Subject: [PATCH 14/32] mm/huge_memory: split huge zero PMDs on unshare
 faults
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
Message-Id: <20261129-fixes_core_3-v1-14-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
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
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1933; i=david@kernel.org;
 h=from:subject:message-id; bh=ctjUqRCFT3PSU98LTpepv3JzrE6NQOJILJsmu+Ub3DY=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f+o0VbEtuuS1t3mb484/O6YLe7Eaft4+Yap+aMMhx
 X1mYccPd5SyMIhxMMiKKbIEBd83ePlyXW21Gx8zzBxWJpAhDFycAjARn8cM/0z2eER4nf0ndSFs
 4qsqzouvAn7bP15fNL1tuVzlnT42q+uMDI+vuZb6fuG7Nmmd1PXyKfeUywNiO+t3OPivLEnbr9x
 pxwoA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

FAULT_FLAG_UNSHARE breaks COW without making the mapping writable.
Unlike FAULT_FLAG_WRITE, it must leave write protection in place so
that a later write still faults.

A read-only long-term pin can trigger an unshare fault on a huge zero
PMD. do_huge_zero_wp_pmd() treats it as a write fault: it marks the
replacement THP dirty, makes it writable if the VMA allows writes, and
drops any UFFD write protection.

Consequently, a later write no longer faults, which, for example,
bypasses UFFD write protection.

Let's fix it by returning VM_FAULT_FALLBACK for unshare faults, so the
caller splits the PMD. The PTE fault path already handles unsharing
while keeping the mapping read-only and preserving UFFD write protection
and soft-dirty state.

This has low urgency, as it requires a read-only long-term pin of a huge
zero PMD. No need to CC stable.

Fixes: 1ced09e0331f ("mm: allocate THP on hugezeropage wp-fault")
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/huge_memory.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index b15e5b22b1801..0b4834f843c73 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -2182,6 +2182,10 @@ static vm_fault_t do_huge_zero_wp_pmd(struct vm_fault *vmf)
 	struct folio *folio;
 	vm_fault_t ret = 0;
 
+	/* map_anon_folio_pmd_pf() does not handle unsharing correctly yet. */
+	if (vmf->flags & FAULT_FLAG_UNSHARE)
+		return VM_FAULT_FALLBACK;
+
 	folio = vma_alloc_anon_folio_pmd(vma, vmf->address);
 	if (unlikely(!folio))
 		return VM_FAULT_FALLBACK;
@@ -2224,7 +2228,7 @@ vm_fault_t do_huge_pmd_wp_page(struct vm_fault *vmf)
 		if (!(ret & VM_FAULT_FALLBACK))
 			return ret;
 
-		/* Fallback to splitting PMD if THP cannot be allocated */
+		/* Fall back to PTE level. */
 		goto fallback;
 	}
 

-- 
2.56.1

