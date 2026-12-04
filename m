Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389084;
	b=B8K9fMEIGuv2KHgAHughw6sPoimO+MEgj3XomPHey/IYWA0kPUyDBiYXFnycXl+q51oj
	 JBPBLFJemdV4sstdUacc6WQcg/DrCrqoslhtU5/x7jmYkgVPyqWGS6V69jKvlRn7Q9OCd
	 ilIgTlQmsUmtWhq1xZ2My6Jm4jD4rKHZplmDfnZBXcyFDE6QWRgQv/Q6FZOOHUBnhPwV7
	 yCobvadOE5T6DCtGpdAV91uRx65k4IiFIgBb+a5pBbvPMgVffVp/03q/Myh0x/Inf0LTg
	 nqLGhpyEFn6JBLvqWo27PUG39GxS+qAWUMoASHMBU4MHtruJX1lTmTY1M7ZSlONb74w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389084;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/5MRb1r4i4K6s9NcGPy3MZqw+RuyhZyo9TMFGMva3os=;
	b=K5ZUspOa1cVT4j43E6iwfWozyKU1q44dhbOm47RtpoFS2t1Ml8dGpEZJ9i32hU3jS3tC
	 3NFJEeGzw6fCWVRkVe0DkusFUw/VaNYIy25aIA8X2c2/DB2mHLLJXWv7GmwDbrHx8IDxe
	 iErwKfoyZ7j0wS7muCZ0CLBxWAaCzS3lGMBZxFdo4lMkZ8t0HlJ0h7oJ3UqoHk1kqlJKC
	 M4E9wQt1jdA8Kk8mZqE1QlMi/b0xGvW9766RV5tE3wLmG0eF0b8p17pmp8W1NzbjxBgJj
	 KXwms9ea1jxLW+0Mhng3vQ+oeEk75LIgasKq751pU6MQQ+ysIPtxBiLZKO+NvtOA8lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HpjEyjVP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2712E606A322;
	Fri,  4 Dec 2026 12:58:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HpjEyjVP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 780261F00931;
	Fri,  4 Dec 2026 12:57:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389083;
	bh=/5MRb1r4i4K6s9NcGPy3MZqw+RuyhZyo9TMFGMva3os=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=HpjEyjVPEQLK8S/MG//En2uButZwadm8l4gc2yTEC9sm1QQm6dbVnZEZ/lg+E2scN
	 qGRFXIDllVgSCFxrNCw8OVwc0+JDSnaJY70UoX+8JcZlMg4+0scKYiFRM9aLrQaVnI
	 l+w9Vvm6U+SaTPJD2nwrxfGS3iy6P7yw2hrsevCUubX2owvHYR6xsPTP/2y1JsHHU7
	 Mw5DMoNAIndsrIwesfg6bExO3uh9GQLsME+mrDmFel2C7Jc++MQWef+RKlV4mpXq1f
	 cGydnWC85mfRLzi2KFOgAVzsaH33x0A5zoJwz+56QU1+HQDSJPDnaEDLfJ2jgMAd9I
	 zA4sXAs8RC27A==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:50:16 +0100
Subject: [PATCH v2 25/31] mm/ksm: look up the folio again in
 cmp_and_merge_page()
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
Message-Id: <20261204-fixes_core_3-v2-25-9aad65727632@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1662; i=david@kernel.org;
 h=from:subject:message-id; bh=VWAjoizusvd/qCaOWqizRNyvGJdNVP38ifvDvTcdMuE=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtjO8eN9+x+HQxJ1fxGVX6Bd37NFfxhP38MXed5vV0
 5snrH2d2lHKwiDGwSArpsgSFHzf4OXLdbXVbnzMMHNYmUCGMHBxCsBEFt1iZHhlMb+G79HPU89O
 qr7SaVjb/PX/eVP3XftND9a4VR9fqdXO8E9/P4ut3CXzT3rb7bfuZpwbys75bsldm5LwvUnL3Kz
 sHXkA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

From: Chris Mason <mason@kernel.org>

try_to_merge_two_pages() gets a page (not a folio) passed and can end
up splitting a large folio in try_to_merge_one_page().

However, cmp_and_merge_page() does not look up the page's folio again
after possibly splitting it, but compares the stale folio against
tree_folio since commit a35d8872dae7 ("mm: remove PageTransCompound()").

Consequently, we can end up locking a folio we hold no reference on and
never unlocking it, but unlocking another folio that someone else might
have locked instead.

Let's fix it by looking up the folio after calling
try_to_merge_two_pages().

This has medium urgency, as ksmd can leave a folio locked.

Fixes: a35d8872dae7 ("mm: remove PageTransCompound()")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: simplify comment and description ]
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Xu Xin (vivo) <xu.xin@linux.dev>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/ksm.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/mm/ksm.c b/mm/ksm.c
index 444bb7bb62cfe..90cc83275764d 100644
--- a/mm/ksm.c
+++ b/mm/ksm.c
@@ -2361,6 +2361,8 @@ static void cmp_and_merge_page(struct page *page, struct ksm_rmap_item *rmap_ite
 
 		kfolio = try_to_merge_two_pages(rmap_item, page,
 						tree_rmap_item, tree_page);
+		/* We might have split the folio. */
+		folio = page_folio(page);
 		tree_folio = page_folio(tree_page);
 		/*
 		 * If both pages we tried to merge belong to the same (large)

-- 
2.56.1

