Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388646;
	b=WP8s9sg6W/oLMLHTnIvf0sDIHpYe2D6JbehU0Cx2wroG0FcGANJCvL2qCBFgsPW/1ZNK
	 i67qHN7jV6D9ICa+1VbfV5phNmQFz0cmFXKrkn3ywWGn+nLZqk5FqR2uhIo8k3LQFY2Bm
	 rMl3FBOLPB3NMEVK8vlg8G+ZGL7sqT5fUX8ibec0wPyZTsUpkrkmIbGMgjusZy9/AWbSo
	 /2e5L5Yc5OxWt5E8yU6mZAkztstAvUcTjr73dBMU2jxLligSK0I7mZhkiSj7LGgI3rsxx
	 mPWLsxbiFmUWP8c5Sb0KMg7RnSgN+Xo6/O40IPkU7U5ceRsL4Jzvdoj5scvTEsue2eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388646;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=VCCoQRC8oPvUt/LFbmbe/aW3Uz1cgePTy5nH6Dpn4+k=;
	b=pi9tcO9O22LlAu8Nf3xeA/Z2N8ARvvyT8/f02LF3EkgcbQ/9RAjVnzhzFy8nuT1AFeha
	 qsIEPbV56U44+EC0Mfq8ohKFjsj/m1wHh+IhuivxkrSWpGBfeWgR6XOi0SsLGdTvH9kCA
	 IXT66YXz7hPDfQNR1JsrCRWm3dlPYRwasEm9kAMVq4iqlEARkKB0DTmNOOr5z9mT6KvOF
	 heRopHDVZoDOGS9fp++fW967HaTF+uYQTFWGxqoaPdkQOKrqS+kDIWbZx2vCZLYnxekRO
	 vv0NpciuK4SMzb5WRBlX6pUfUlCkC0AdyaR50snnMHPE6DaK/EIQdWLcDdjl07EQxOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FILM7aBK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB1E606A32C;
	Fri,  4 Dec 2026 12:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FILM7aBK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B947C1F000CE;
	Fri,  4 Dec 2026 12:50:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388645;
	bh=VCCoQRC8oPvUt/LFbmbe/aW3Uz1cgePTy5nH6Dpn4+k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FILM7aBKh4hWLNkCNq03XKAnU3NFkiEShmxz6qwAbdtWzQeXpE1R/FRRVsCte3nHF
	 zmYp1Xs+PDfMqddwGhlSJUFnothSjg5wOHHQ5SJTmt7qIbmYBMsoJlkZkwE5IvtL2j
	 u0jwKNClRCX8McyqquzRkO+NoepUslPWIWdf+G6A7sHfQnJjiphMsvxnoSOhdwg1ki
	 5na271XkCgLmTgGsrrJYosJtb2JAMfS2SIeF74pCG2y8aC1rEr6uBRmcZqWQi/IbgO
	 wed8fZaSIxSLq77NOdUXt5z83D31CZ9E49bDQwD6FPjYjCAs0SEEe2uwcz45xyZV+h
	 9V3X+j0cu4WKQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:49:52 +0100
Subject: [PATCH v2 01/31] mm/shmem: count only the swapped pages in the
 requested range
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
Message-Id: <20261204-fixes_core_3-v2-1-9aad65727632@kernel.org>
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
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2363; i=david@kernel.org;
 h=from:subject:message-id; bh=zyYG7Lta+XYm94fI8HfaGG9D45I3ow24H63jT7XiV9A=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtv39sraq/FKa06ctWVVf30pNTmu4cm6fI1/3tb2JA
 qcf7Y/721HKwiDGwSArpsgSFHzf4OXLdbXVbnzMMHNYmUCGMHBxCsBENjAzMnx/kveg03+j9pst
 RVZfrZLFP/88vshFahpPTAH/Vj/eq7MZ/llWaq7ljk+deun7BqmDJTui/2vu6U69u0/PIrkhWlF
 NhhsA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

shmem_partial_swap_usage() counts whole swap entries even when only part
of an entry falls within the requested range. Further, when a walk
starts inside a large entry, xas_pause() can resume beyond its end and
skip subsequent entries.

Consequently, we can overcount "Swap" in /proc/<pid>/smaps and
smaps_rollup, especially for private writable mappings where the
function can be called once per empty PTE, but we can also undercount
it.

Let's fix it by clamping each entry to the remaining range and advancing
"start" to avoid counting pages twice, and by using xas_set() to resume
at the first uncounted index after cond_resched_rcu().

This has low urgency, as it only affects the "Swap" statistics in
/proc/<pid>/smaps and smaps_rollup. No need to CC stable.

Fixes: 50f381eccefd ("mm: shmem: extend shmem_partial_swap_usage() to support large folio swap")
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/shmem.c | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index 9bc4388e38c6b..57eaa867028ef 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -1256,14 +1256,32 @@ unsigned long shmem_partial_swap_usage(struct address_space *mapping,
 
 	rcu_read_lock();
 	xas_for_each(&xas, folio, max) {
+		unsigned long nr_pages;
+		pgoff_t first, last;
+
 		if (xas_retry(&xas, folio))
 			continue;
+
+		/* Obtain the range of the spanned entry. */
+		nr_pages = 1UL << xas_get_order(&xas);
+		first = round_down(xas.xa_index, nr_pages);
+		last = first + nr_pages - 1;
+
+		/* Clamp to the remaining range of interest. */
+		first = max(first, start);
+		last = min(last, max);
+		if (first > last)
+			continue;
+
+		/* Account only clamped range as swapped. */
 		if (xa_is_value(folio))
-			swapped += 1 << xas_get_order(&xas);
-		if (xas.xa_index == max)
+			swapped += last - first + 1;
+		if (last == max)
 			break;
+		start = last + 1;
 		if (need_resched()) {
-			xas_pause(&xas);
+			/* Resume at the first index that is not counted yet. */
+			xas_set(&xas, start);
 			cond_resched_rcu();
 		}
 	}

-- 
2.56.1

