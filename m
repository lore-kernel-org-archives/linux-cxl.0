Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388884;
	b=eLGphxz6APIauFK5SCjs0+W5c6i3gjQnv+zDaGIBgkn45+kPQ7+Is+vBlYqlcs2yhI/S
	 /g2hQ0rpyom1gTrUqCFePzGaIp5aMTUP+uJWlAI5a7yxdoO4tCzhF5cCWzPLehI/i+UFt
	 Gs4kr7yZlGbnL9a02/2j8LQN51hQGysL6iu4kKMx+ZxqYs3UzvIz5RI+kUOTXwpvBGxix
	 KvNu5wym/i0ZrMve+Jxpj0r/6+awAuN03u863lzoxCy898tL+VI3Hi77fb+/48nAqbXCY
	 jDHP2klBwRoLbuBecE9MGlL2ORYR/HIJgTZot9haEZg4SOppAuAiPYo0Rrt8nMnyECQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388884;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=eCdUlJ3CS7vL0Nxhr1B7+3I3ZjPUh1fXlRpdFaSVMBA=;
	b=vDb0Dbv9VZ1lu1wFnD7i+/0q6M7OlM6a+6OXSXrBBeBKtj6IaiCSqtZEG3Wv/f3KbjUv
	 qlMSQ1BfdeuEd7OYh3QXcA+4W3tlM/qv6hDG50Ia9UuCJ85ILqHn1MWxEcdthwYDE8iUr
	 iiV8dXDrawodhjgOKuAkq5+6TaX21x5Ic3zyA+y0g0IstBYXAJRmp9daCd08vyqbBx7JQ
	 RaahS3/CQFNGmnoIyQV8cd4mducjnO7aKhSftd2ErjqCfm9xLbvk0MwlMyr+e4WIdPIdG
	 LMfRWP23nG4CxBGPIk9KfHu8NPB1pGZMsDiLREqSX0xdr+2f0cejzsjytooWrm4N2Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RuzgBR6P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 204B0606A32C;
	Fri,  4 Dec 2026 12:54:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RuzgBR6P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B38BA1F0093B;
	Fri,  4 Dec 2026 12:54:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388883;
	bh=eCdUlJ3CS7vL0Nxhr1B7+3I3ZjPUh1fXlRpdFaSVMBA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=RuzgBR6PJwoX8RdMfEjmz7uvMsE6mnx0njdQTGGotvxsjX3zkSqcZoXFmPaYA1fw9
	 dJLFTLBfab2AOuAWbEe52/s3emQqIXB+kzMoDZs3zVBpQdz0yxdj7b5vUTbm8clPqO
	 uCOiErGICrDtejRT7vPhpabFKOZ268I1Pt5zMJAJgMZ51dppbXIjTWL5I7t4g9e5uc
	 c/TeRSRH7yqsSiUwkJy+ca0UQFZc4/FXVS109EsEp/Xy8dnjLNDhlVAd8d6Vk8Bn73
	 CBMgXv1HORoxcRGxIIIuDPzk63z2ylSSo5QOgkBnQgI6UL1D1TKS+y3azIT8XmpYv8
	 s3GMK4yptTt1Q==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:50:05 +0100
Subject: [PATCH v2 14/31] mm/huge_memory: split huge zero PMDs on unshare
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
Message-Id: <20261204-fixes_core_3-v2-14-9aad65727632@kernel.org>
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
 Chris Mason <mason@kernel.org>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2139; i=david@kernel.org;
 h=from:subject:message-id; bh=Q944h70YqqPBRGrduZeJbEDTw1RDMOtXuoPHtR+TSvE=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtv3fXhi7iNvamZF38UuhjywPFK/qXeOudRFKj3uu7
 +q1/eKjjlIWBjEOBlkxRZag4PsGL1+uq61242OGmcPKBDKEgYtTACby5AwjwyyhpNr9ez92m+//
 LGEtp9HzxJktYXugfl5wht+37ID2rYwM75WuuOux2PZEiGSkV26sYlp8N7haYvmHo1azz++6nZr
 LBwA=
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
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/huge_memory.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index f40875208b193..2c6dea7ac8354 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -2186,6 +2186,10 @@ static vm_fault_t do_huge_zero_wp_pmd(struct vm_fault *vmf)
 	struct folio *folio;
 	vm_fault_t ret = 0;
 
+	/* map_anon_folio_pmd_pf() does not handle unsharing correctly yet. */
+	if (vmf->flags & FAULT_FLAG_UNSHARE)
+		return VM_FAULT_FALLBACK;
+
 	folio = vma_alloc_anon_folio_pmd(vma, vmf->address);
 	if (unlikely(!folio))
 		return VM_FAULT_FALLBACK;
@@ -2228,7 +2232,7 @@ vm_fault_t do_huge_pmd_wp_page(struct vm_fault *vmf)
 		if (!(ret & VM_FAULT_FALLBACK))
 			return ret;
 
-		/* Fallback to splitting PMD if THP cannot be allocated */
+		/* Fall back to PTE level. */
 		goto fallback;
 	}
 

-- 
2.56.1

