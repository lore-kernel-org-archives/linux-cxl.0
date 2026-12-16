Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451584;
	b=wSUKoktSw3Uy+964ny0Fj50CGHwEn7Oo+98UhIjo/83j4ilu6VzwcaLu6JZ5XpU/5JN5
	 q6L8Epz/v6lRvLjMptKAqYOb2TGZyUFrL8qMOj8zSh7LtqPP1dk+T22G3VQPPtyi3c2w8
	 nqd9zU0vP500dV/nS1Z/WUjwmUdNX1V/ZlewsXyZ2mTLzioLo/9VomJjOCjRmSNRDsk+A
	 2hSDJP2eihJ8N/iLgNmf+WpnYwc+2upO99Eg+hwwsI6nG4z4fMDgiQVCzZJXiGc18HVhZ
	 5g+UEU4wT0ARJdxsn30ZzZpJJ/aoCHq+cQcvvVsPoTD8LbBS37t+XITZ7e8PgG/Qm6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451584;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=zYH2e84hgSqTkM8HxXkBAMMyMagDnMpEhoSg6gzeCK0=;
	b=sbWfYv1hWpYoUlOAxVLbhDBsXSo6FkB6ArtZpEYXz7YkEQtPmdy2Z8ld82oeclpyQYRW
	 g8ZbgVIYfIuhuBa9Km1yrOy8lLvCfBENipeQIDUtSLA68iWEBSOraxtMFGKlpbV2nZdlJ
	 tiJxsgX2OBIYCBVno0WHNAB7kLiuhrLnM9jc3YfXOEQ3WmrCZ1gVLWLYvFAmuw7UqNgk4
	 iDBqkz0nSG1rgPw7vTUAoALyBgv4fdCXVpkw9wVmjN9zgXa0rnHX8WygdQIgise6Slj6d
	 LRYp4Rlb2DrTKPHbBvqoUTrjZuSHy7xqeIT0fz9d3zCt34OaEbmWb2E9oULZLA4amzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kG+SqHLg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B84F606A6AD;
	Wed, 16 Dec 2026 20:06:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kG+SqHLg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6FC71F01562;
	Wed, 16 Dec 2026 20:06:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451584;
	bh=zYH2e84hgSqTkM8HxXkBAMMyMagDnMpEhoSg6gzeCK0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=kG+SqHLgG8CRDI4KMjD3IiaWTaUlAi/iaXRQ3iVqbZQkHW1UNZYpSNiLzNo50D2+Q
	 AMlEzDdUCbd2NR1HQ9hJbMEPWqH7gysETynrFFba+I5TDJ8RdWVp5pfHi1golH6bNc
	 Hi8fN9yggkFT61tTOs0J6FqAqyHhOElL3/o1YiJVH3TR4QLK4M65HxQdAzwaqLAad4
	 EfdUIbWc+vnqqg2Sm/4LdCe1BYw/T9oGRHJvjS8n56A3vvxdyDx+bPVjTgIIja/nRW
	 OaZopNhEVe2ObulBmjXhiUgV/AnWekCCiwgxcNr/9nO1valBYklSQKGio6oH+wdlBE
	 aFxKfAzXAKnsw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:12 +0100
Subject: [PATCH 12/28] mm/gup: fail memfd_pin_folios() if folios overlap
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
Message-Id: <20261216-fixes_core_4-v1-12-294d43c772ab@kernel.org>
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1834; i=david@kernel.org;
 h=from:subject:message-id; bh=GUDXMx7u41F2W2/0jzv4guRMc7UirGlJSqnm5y4XJDA=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jXI1j8xzIqqFTqzfs/6GwLXP7eImnHnXpmU0xGuU
 1LBmKLUUcrCIMbBICumyBIUfN/g5ct1tdVufMwwc1iZQIYwcHEKwET43Bn+aWXudW15vYap4tXi
 +ef/ub0zrzfpPXFxg2P/xO4rxaG2IYwM69zvTxGfMFtkidjVD435n/sVL6k+1lt+647Zlu1q0YL
 8jAA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

memfd_pin_folios() returns contiguous folios: each folio starts where
the previous one ended. Existing callers (udmabuf and iommufd) require
that we neither return holes nor overlaps.

However, a racing truncation (e.g., hole punching) can remove folios we
already pinned from the page cache, and a large folio can fill these
holes. If we then also pin that large folio, we return overlapping
folios.

Consequently, udmabuf maps the wrong pages, and iommufd leaks pins.

Let's fix it by failing with -EBUSY if a folio does not start where the
previous one ended. Users that truncate the range while pinning it would
already run into this bug today, and there is no reasonable use case.

The alternative would be restarting, but that can just keep us
restarting an unbounded number of times ... all to handle something that
isn't relevant in practice.

This has medium urgency, as iommufd users can leak unaccounted pins.
It requires shmem large folios for memfds, though.

Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning memfd folios")
Reported-by: Chris Mason <mason@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/gup.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/mm/gup.c b/mm/gup.c
index b3a914ff041f0..c7fa85a4e71df 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -3692,6 +3692,14 @@ long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 					break;
 				}
 
+				/* Never return overlapping folios. */
+				if (unlikely(nr_folios && folio->index != retry_idx)) {
+					folio_unlock(folio);
+					folio_batch_release(&fbatch);
+					ret = -EBUSY;
+					goto err;
+				}
+
 				ret = try_grab_folio(folio, 1, FOLL_PIN);
 				if (ret) {
 					folio_unlock(folio);

-- 
2.56.1

