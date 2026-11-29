Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795947307;
	b=wyx02tfoYa5HPkNLHcNhwqPdw/itT9Ld7X4ZqIFbIHTyK3cpZup7KUKQ/3pm4ndOXYuI
	 NxP9SnELzcrt6zTjMUr2EDiIH+eO9IcCBz1t0S622e3MAlUEtCE0EKqdY1HQGacDZLqhp
	 U2I+KsSE1zR9rbZlj3lj+Pas8EJMUl7yM+3E2Kbp2oZVO5EuwRvyhm8qn9uzipsJHhrEu
	 E1EqY9CYDZ9DYO7xkPgWjNm5EA5BkhmK/u2wed+1CFACk93tvXSFvnpQyR2zYRR3Tlfey
	 bOQtxVoeznfhdYkM7eqfSmrd7Z4PVB0D2t8gRHqzoXuHU1dopraXnpMj9XRWUHyylIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795947307;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=imLSDSZzkOmTf4TSat63H1MMHmu1zcfIRA5F/Tr9zSg=;
	b=AiUnF0rFH1RZgolIzACXuXgORtVkq3Ck4QjUwCvLhofrBarw6L3eEOl8wgUm6+xNWSAK
	 4GiRr43jDtmljTitPJdaYjskl6pR8f4p7dnev0ENVnqUgM4jHGcp/5w1QzVEQ4m3Gl7IU
	 vT1BrZHWIA09Ntyh+u0niuoJxIUd9eLgBun4q5Tr1j6D8GkR9hxzFCFNRSfvTVUx0Mh1l
	 HXHgEIeIDPi883MvvI+U5hL9izK6cFWKOhPqIv1MAaTJYrnWxGBwOpXLQWPrFyK9f6NeP
	 Rg09e+82Uz2fBnDDDIyySWFAwWQmreHjFHlhWHSEi7bvNyhCDkk1XhYyS6l6FTtiG0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jqcargUA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D23EE606A327;
	Sun, 29 Nov 2026 10:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jqcargUA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F265C1F0089F;
	Sun, 29 Nov 2026 10:14:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795947307;
	bh=imLSDSZzkOmTf4TSat63H1MMHmu1zcfIRA5F/Tr9zSg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jqcargUA5MQtwayG0xfhSIpolvMr3PP6nktxiBktnlb+hLhCkTROfwpbK+u/tAHtD
	 41BF2ABYAtEBsNVRHdR+hfe4BbNXCj4d2kKWS7b7UjnjM0lkPwZ64Axoj0LzEjRNv0
	 DnaeOaT42AdXxzhcRR/npgHcR+C2jVkNdW2cOlptwmWOw5+cxSKa6RAbrbXlVEkO/6
	 vGWHX67/+/XMd6Xzj6ACt0tEsGMNut0och3cqI1izLUK9Y19s0cx21lC8IGBRQwAem
	 qfA6koRqRbnAgNlbLt65sJQzd03EL2YXBOx5Gj5C1iNWzO+u3wo/OHeIFfJmgh67Bs
	 aHu4nJhDL3grg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:57 +0100
Subject: [PATCH 26/32] mm/ksm: look up the folio again in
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
Message-Id: <20261129-fixes_core_3-v1-26-f66094116801@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1454; i=david@kernel.org;
 h=from:subject:message-id; bh=eDqKzdLZQFcABhZMSyOpb4pH81D922PByjC60ECkQVA=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f+rdKApM1l4gmGz/aQtXV8BRrjcLeTyzWN9d1hH7m
 5m1M8Owo5SFQYyDQVZMkSUo+L7By5fraqvd+Jhh5rAygQxh4OIUgIm0BTMyHAnNqsp+HzO9Ne2q
 onToF9llK7hmf5WaIMIqwPSkc6tfP8M/e73nm+KT57/+NvnJX7bl9ZIPo/SmxTM3d578fu9rU6M
 tAwA=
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

