Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388902;
	b=zeoyWaf607jU4D8YPwNJcD/X+bLU177rUDA0sBCdaYJMO87SzkJ3Q/wA4x8evavRmWEQ
	 VWnTkleCusu86vOmXhM+bdJpnTvpYUj2FwaA6SNXej0JGbJk6tGkrGW04eSeQGHNN7bo+
	 NtCifQ/amLei+FzXiWeo63HFNqJZCuOm7o8MBruWSLtycJeQPxkXHg/PugU87jTHJdJJ7
	 OW2EO+H5S2zfc9jsyKGiY9J5XDo8IhpiWa5RF4HJX8SDJINfM7PkrlKH8avMOjp17XN2F
	 yN1d1/FdTDmJu751VVBTLnAuE9DEY6B3peWiSXo8tCyDWIWwNVo7GxY19nXkztfLLpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388902;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/QIopRIy07+3nzQC1J55pkzAYQg7bu+2EOAwxm9ADEg=;
	b=g9sDSfeUhmdm2UHSHcK4STBZn0U6/NMTdHi+ftcXqXDPwdetsuXp2tdYsrePupWBznHW
	 gUm8sbxCyLMpRek49rmhdNEpirdzKc/Y7RQTsfVjwSSviYvvVQncREZCXxMvZTyl52vrJ
	 ktMJyc6HQuTmKKRAeO+d5gvQtUE6iJTf8nfst2xAkiLc3Mvuhp4WEG+EjR/I5ssd+iTLa
	 UbY0fui+t3c6vIipD7NO0e4HLRzhUNSUNQOjO7u26g0CWuLt5uqCn2Li5BgCVXFSeJRwZ
	 xxFNHka5uR8M5cqTUZRL6PJHlRS55SjO5V27cFf0cOm9y7VoTPXJlbQW2BUgLH7r7bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ABjTyt4H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF582606A32C;
	Fri,  4 Dec 2026 12:55:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ABjTyt4H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1FF81F000C2;
	Fri,  4 Dec 2026 12:54:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388902;
	bh=/QIopRIy07+3nzQC1J55pkzAYQg7bu+2EOAwxm9ADEg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ABjTyt4HfSc4fzGIjeVAAVC/374m2/uT2LfAbA7DO/rs51sNH7jxC8ysijuokxT4C
	 U1jbzmcbKOIuyrZXMUB1y4noWT4na/qHTDHoB3i9jk8AJbXU7ECKpGmtiO+uUEhKr6
	 tQ2mITBQXTyzTGNWUvLeeNreq+IXZ6kaRgMaxLmDCpy5hQD4CMgQnVXWMTkXwDOUGu
	 SqPKFHYZ2efG/aJLr/cReshV5z0tjkJAy4mzLFAh0hc/IE/rKOqm9I+gvzTuJnBz5T
	 ZC/w/zf1elXpV1kewBVkLBeNYg6U0wC+O6ByYy1AA3S2bb+eDu5ipr5/hiND7bnv56
	 0kyxxOIqt8xbw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:50:06 +0100
Subject: [PATCH v2 15/31] mm/huge_memory: don't map huge PFN entries if the
 arch restricts PFNs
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
Message-Id: <20261204-fixes_core_3-v2-15-9aad65727632@kernel.org>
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
 Chris Mason <mason@kernel.org>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2839; i=david@kernel.org;
 h=from:subject:message-id; bh=HdZ/4HTpC+H9a8M8CPAMGcpmHCJ4r49a1h7Se/NDL+g=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtv3/pyDDUekpKsxRcqJGNIHdIH/fz2lT+T8uXmZ64
 fFKmYNLOkpZGMQ4GGTFFFmCgu8bvHy5rrbajY8ZZg4rE8gQBi5OAZjIBWWG/15POsw5JezV7vYu
 iuvKW+jXYDlt+6x7FwpV79qw6NRvP8jwh9/D/Kn8FSexjsYAaQ5bhlapSZMOlSb+Zudx5VUxmBH
 BDgA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

change_huge_pmd() and change_huge_pud() temporarily invalidate huge
entries, for example during mprotect(). The invalidated entry is not
present, but still contains the PFN.

On x86 with L1TF, we invert the PFN of a not-present entry, which for a
PFN at or above l1tf_pfn_limit() points into the lower half of the
physical address space, where RAM might be. That's why
pfn_modify_allowed() forbids such entries for unprivileged users. But
we never check it when mapping huge PFN entries.

This was not a problem as long as only DAX used huge PFN mappings,
where all PFNs have a memory map. But vfio-pci now maps BARs, which can
be at or above the limit, with huge entries.

Consequently, an unprivileged user with access to such a BAR can make us
temporarily create not-present entries that point at RAM, which is what
the L1TF mitigation is supposed to prevent.

Let's fix it by not mapping huge PFN entries at all in
vmf_insert_pfn_pmd() and vmf_insert_pfn_pud() if the architecture
restricts PFN modifications, and fall back to PTEs instead. We clear
PTEs instead of invalidating them when modifying them, and mprotect()
already checks for PROT_NONE PTEs.

This only affects old CPUs that suffer from L1TF; not worth optimizing
for.

This has low urgency, as it requires a CPU affected by L1TF and access
to a vfio-pci device.

Fixes: f9e54c3a2f5b ("vfio/pci: implement huge_fault support")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/huge_memory.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 2c6dea7ac8354..1b8e90624299d 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -1736,6 +1736,13 @@ vm_fault_t vmf_insert_pfn_pmd(struct vm_fault *vmf, unsigned long pfn,
 	if (unlikely(is_huge_zero_pfn(pfn)))
 		return VM_FAULT_SIGBUS;
 
+	/*
+	 * Disallow huge mappings if we cannot reliably temporarily invalidate
+	 * them later.
+	 */
+	if (arch_has_pfn_modify_check())
+		return VM_FAULT_FALLBACK;
+
 	pfnmap_setup_cachemode_pfn(pfn, &pgprot);
 
 	return insert_pmd(vma, addr, vmf->pmd, fop, pgprot, write);
@@ -1852,6 +1859,13 @@ vm_fault_t vmf_insert_pfn_pud(struct vm_fault *vmf, unsigned long pfn,
 	VM_WARN_ON_ONCE(vma_test_all(vma, VMA_PFNMAP_BIT, VMA_MIXEDMAP_BIT));
 	VM_WARN_ON_ONCE(vma_test(vma, VMA_PFNMAP_BIT) && vma_is_cow_mapping(vma));
 
+	/*
+	 * Disallow huge mappings if we cannot reliably temporarily invalidate
+	 * them later.
+	 */
+	if (arch_has_pfn_modify_check())
+		return VM_FAULT_FALLBACK;
+
 	pfnmap_setup_cachemode_pfn(pfn, &pgprot);
 
 	return insert_pud(vma, addr, vmf->pud, fop, pgprot, write);

-- 
2.56.1

