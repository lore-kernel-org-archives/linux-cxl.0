Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795947196;
	b=J49Wf/5nJLtJmTZTR2Zok21TC8j7zYL7yIBi8NaiwCZL0Zj1glUgijinK9OIY+Px4ask
	 ZlnVcAHf3UMm/j2mIDKTsQLne3W4DI05KON5Ib2QWysTnNhVR1PxCOSa1fzJuTo8lv9Uf
	 W6KPBC3dYRLzs0xzPtwfnf1+vaEt+IbK1/Ub8xvE8ckDkSxqJ5iR5pYwk5Gz3y8j1OQ5d
	 ngHVKyl0USFEqVmPZiwwYL7Xty1n0sPUwnIclVzS/CPtc9gRSoMvfYmQYBR4y0o3BUQt0
	 pMb3mNo9Xlz2/+xv5qBnkL1agiqkMr2IkbfA/quBNTIRrI2/Xrm1DotKq8s/8bi/XKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795947196;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=lhyTgs/C2vqFHqH68iAOPo5LmGKMUoZK0V3XXkRaDBQ=;
	b=0Aji2MNuxCtL9e4T1/mzeR+jlbqtr/3X0hsl3rnChIA0Ibhjg0rbVJPYn6UBovBMcHhd
	 xfdgBj9vXzx4GXnwl7kqrxJzpcJ+TJ2GAQCCv0yNA5r5xDsCsZggpvXy1N6gsjSrKkTuk
	 iIUwoa7tck0JZkD5J44YaxOvfztYnIgjHBS071bNnuCeakFuzjZvm1xq381KZwQgL+PAe
	 dxqPSyDqUJC2tTsp1+/+LURJv6lsY7fjKQ5mtSqRm+SwaILx6AmY54zk9Gi+x21P6+k10
	 CUVBct3Z+dlLYuUOcIxCx308xFRWMR8HYrAgOEKqfZ8mCDRXZF3diS0HiFeV3+YOCsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b+3l4mg1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CAE1606A31C;
	Sun, 29 Nov 2026 10:13:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b+3l4mg1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 533C11F0089A;
	Sun, 29 Nov 2026 10:12:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795947196;
	bh=lhyTgs/C2vqFHqH68iAOPo5LmGKMUoZK0V3XXkRaDBQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=b+3l4mg1C/z5lwanRTJeQkD96QfDJw3j9jFdL0Ip0rx30lbHqiYl/TXoLh+ffIYU1
	 sMm3cGXJA8qtQ117Ws/2Ya7bnDFVkN2CTYbwkKNzCzq/M7mUb+YGPBq4ViuTUevPoj
	 dOuECGzrqqou8CyD3OGcdA7oj4F2HPB4dQisGhhFQT6haVBQRSvAcpWrsUqfXj9Z9b
	 D4X+ZRu7jOpVm3PMtUW9bECa+A9LZbNGXXByViKHaIFIUa43BXOTJDbFlJxJRRfH5A
	 PyDLXO45FkmZ5gsWKQ3a6p4AYvCsZsRCgRlPeM2E0mDqfZPoB5SqG7ug+1jDbvyHnL
	 SbMZuJm8CwAAw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:51 +0100
Subject: [PATCH 20/32] mm/migrate_device: don't collect secretmem pages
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
Message-Id: <20261129-fixes_core_3-v1-20-f66094116801@kernel.org>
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2025; i=david@kernel.org;
 h=from:subject:message-id; bh=3jqtcM0SeQ8dvg8nBeJ0cO9lIPeX2oSVMc3OqLS4Z7o=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f+pyTjVXnnMu4cbmq0b+J8Tm78iVcN9981Woh7Cd5
 bYwGYdHHaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEyEaT/Df59uk18z2yznyArn
 336s4fnbSG5e6YEL0f7KzJ29V8+ERjL8D2I4mmNd/WnzZZNV4Vfj3B+5TNh++J/oiqOWD3z/RAW
 nswMA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

From: Chris Mason <mason@kernel.org>

secretmem folios are removed from the directmap. GUP refuses secretmem
VMAs for that reason, but migrate_vma_setup() hands out secretmem folios
to drivers.

Consequently, drivers that are not aware of this might access these
folios through the directmap, resulting in a kernel page fault. For
example, test_hmm copies the folio content using copy_highpage(), and
nouveau and amdkfd use dma_map_page(), where swiotlb bounce buffering
reads the folio through the directmap.

Note that migrate_vma_pages() refuses to migrate file folios to device
memory, but only after the driver already copied the folio content.

Let's fix it by not collecting secretmem folios in migrate_vma_setup(),
just like GUP refuses them.

This has low urgency, as it requires a driver to migrate secretmem to
device memory.

Fixes: 1507f51255c9 ("mm: introduce memfd_secret system call to create "secret" memory areas")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: adjust description and comment ]
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/migrate_device.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index a953e7acbea61..4d1b2067b60aa 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -13,6 +13,7 @@
 #include <linux/oom.h>
 #include <linux/pagewalk.h>
 #include <linux/rmap.h>
+#include <linux/secretmem.h>
 #include <linux/leafops.h>
 #include <linux/pgalloc.h>
 #include <asm/tlbflush.h>
@@ -244,6 +245,13 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
 	struct folio *fault_folio;
 	pte_t *ptep;
 
+	/*
+	 * secretmem folios have no directmap and drivers are not aware of
+	 * that; don't collect them, just like GUP refuses them.
+	 */
+	if (vma_is_secretmem(vma))
+		return migrate_vma_collect_skip(start, end, walk);
+
 again:
 	/* The fault page is in another folio once its folio has been split */
 	fault_folio = migrate->fault_page ?

-- 
2.56.1

