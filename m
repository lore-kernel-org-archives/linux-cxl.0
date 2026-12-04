Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388994;
	b=oPnpgQsGa0tL/KDKi0hUlNJd767q1JHUAox9vKPX46nzPK4IRo+I6adsGSDuLSF68vbx
	 xiZnzfOO3Ixr2f5KOMlOg3tfV+tTjTdps582K5Jn1hCmEWKGrvxniT/+A4+DS6WuNvPX7
	 5nMB5xF1++L36t0X0iyKER2twUcxFJgtWPfwVhpaX2pIsNqoY+MCk+OOfMZD5JnnMJRto
	 Z6UnX9e+p6chohSNlI4qmridbdEUEuhuJo87rNBjAQQ8HkgdOSpUEzSNmpu5nTy87HNZh
	 BmgvyFzgk6AssRBU85AackMIre6JykxJ8WyyJonJPo4YqKrJNvtxtKx03qi0ubxag7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388994;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=hNFltnq0Cknu++IEBEF9ea9f1ppuqGfULZ8sgAD/9bo=;
	b=xtA902Vrv+Xd+rh0sRqzJ7iHd0wtu0L6MK/c6gHYGfo5UZXXtNvM4G9RnO8KHkliGEAx
	 z33eGMXiVM1UwRwMoOCAwb3LjLJNO2EDCoaDTRcqGxSHuh5SVwnTfBotcpBKor4BLeqBy
	 HN35sTuJ7uPwie+ii91zTje3JgWG7VkbY/t8aG1uWwGumy9ccDlSW4+zP1T1esGmLDC1f
	 iMn2OOkjRFacZhGVckfaoEYcDGo3jckl4kbODChxCbuqsl1NE2rh6Z2jTV32mLlVsOmuz
	 r9wd6fI/Gu4f9/uWN+oz/usP9IcIRv3/vRtTnTzxwnShM07lcILskNp9ptOyO5RcdRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oMOx+bqo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43985606A322;
	Fri,  4 Dec 2026 12:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oMOx+bqo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6050F1F000C2;
	Fri,  4 Dec 2026 12:56:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388993;
	bh=hNFltnq0Cknu++IEBEF9ea9f1ppuqGfULZ8sgAD/9bo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=oMOx+bqoQjyvLkocqMfq4z+CsbwMTBV+Sfb2/VWT/SUB79Btn0u4CvXxhHiz73B1n
	 F+dZ9rAwEGvPMPyBPTMfEAqQYGM9QszNDSWAU+EH1j3lI9aoG0WuvZnh97Yjs0mRjw
	 TOSl4j4+evhf5NvmT5smWk4Qz5vm6PJMImI0BO2wjtC/9xkx7CDu4BOZd+Jwl8MwMm
	 XvP5pJzghSMHIidIbgcxF+a5H7RZ9tWgK8lcD2c581nAIW8prJtWuzvzNSY3ES0ogI
	 8SZHSwTZQh4mUf4N35k7YHoL3jANYgXQrohOGfzpMaqgp2cRUQeY0mhoMkwgbPMKXM
	 slhShN+azpGPw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:50:11 +0100
Subject: [PATCH v2 20/31] mm/migrate_device: don't collect secretmem pages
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
Message-Id: <20261204-fixes_core_3-v2-20-9aad65727632@kernel.org>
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2045; i=david@kernel.org;
 h=from:subject:message-id; bh=oo3w6WcYtOviFIITV8ze9dDQqLgMVpShuxjHXi9m9RI=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtjO8Orznt28Ky76pH4xy+WJ8v0xP4Zot9FAqMmDLR
 KVCs/3+HaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEwk5iPDb1Y928u35JnbLxZd
 kGu9uMd/+dXCdhdVT68/C+/JGaY/u8Dwv+CWXLvu7Vc64pz3CjxOXni+TSTg1I7f+inVsSUZZ3p
 XMQMA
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

Let's fix it by refusing secretmem VMAs in migrate_vma_setup(), just
like GUP refuses them.

This has low urgency, as it requires a driver to migrate secretmem to
device memory.

Fixes: 1507f51255c9 ("mm: introduce memfd_secret system call to create "secret" memory areas")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: adjust description and comment ]
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/migrate_device.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index a953e7acbea61..578a4419bb083 100644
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
@@ -772,6 +773,9 @@ int migrate_vma_setup(struct migrate_vma *args)
 		return -EINVAL;
 	if (vma_test_single_mask(vma, VMA_SHADOW_STACK))
 		return -EINVAL;
+	/* secretmem folios have no directmap; GUP refuses them as well. */
+	if (vma_is_secretmem(args->vma))
+		return -EINVAL;
 	if (nr_pages <= 0)
 		return -EINVAL;
 	if (args->start < vma->vm_start || args->start >= vma->vm_end)

-- 
2.56.1

