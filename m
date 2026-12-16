Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451645;
	b=gJIZ8NeNzeYnol7FbhaZvOPZ4cPnMhDgvvl2U5UV9cDFhBmCO0zx+uxBPdNMZWKH8GP2
	 C/l13BNIXresj2qft79i3UIFcUvEy7uwknuNEOLQhaCDxAahhnq+/EMCeWO7yoti1opFb
	 xhM0T3IZCOc1tFmEs8VIEcJhhYZbVqg8w4VtV87VGUgcWvq0+wkD6VhymEyW+uFn6jfEg
	 qF6lYZqf4hd8ZG/6SQzvifu1Ls+GOfQdrQdtnkOfEc5GX7BVYVErEES0hXj+IYLEN6VTK
	 /yRlU7NTeAHZvhaOzipjADhUEyMN2axumE0f7AWMn8yAtFBhFTT54E/L4hA9MAN9HSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451645;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6RJrg+Dwsa18md8lyanCsQiN8NYjzvS79Bmb5vndJEs=;
	b=wN0R+ZmUTCGmTbVddBML07mCvAE4bEP4+/DfmnXj5fjQWQz4AgpfsIKAQfvml00Hxoo2
	 OsABpLNQy9E2Efjpzn4JZfFTY6rK5mI61hxljQWELb/LojKVSCFt67M1uEBKjW4I63JrO
	 PFMDQ9B8L2t1JGoDxla2abJwtwlXa8Zu2bCB/kyj6RJAy6YBuP6Jd0wEWhJDtvu3ybRVj
	 hmnFsr7INnluzg1ktr3cu7cjjtSoLtJW9RU0ONgxLW6iz5QpmT5ngnle1pOYYhA5GDCOA
	 Xw6UO8IZTGr+oQO+75jXBHuuvCggKWW67fjmLK68BoOADenSYoDt2LfZavBpduYFGOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V78zfWl1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1760606A6B8;
	Wed, 16 Dec 2026 20:07:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V78zfWl1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9604F1F00936;
	Wed, 16 Dec 2026 20:07:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451644;
	bh=6RJrg+Dwsa18md8lyanCsQiN8NYjzvS79Bmb5vndJEs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=V78zfWl1pmagAXBXCXpq7mhzkMKqXICKAnTm4zNjKfQBtq3QSUcpvanqaBXL1PHMF
	 d/hp1NcySU66g6ySIJKiFT6LMRhtoq+I6u2mGuOXcqIK93TBap+t1POaAqspbtA4MQ
	 h1YcaskQ3rz1q4juNqaB6wtNjZpdaLExKRO1B0SQl9PHN+jGxJCgwbPnIQgAxhcVex
	 +QI0pj7PDogEdEEycsfrxezo5ejSXHuqION54lNI//4N2GpryvXf3hCK1FZs+RfHiW
	 cwDXAj6lbJoS+sk6N+KAJZD8ExAd1zYj4i+WHpIs0x0APCm9RkUqwRqN5NC5TGHN/r
	 YF26S9UHd04Wg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:16 +0100
Subject: [PATCH 16/28] mm/huge_memory: read i_size after unmap in file
 splits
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
Message-Id: <20261216-fixes_core_4-v1-16-294d43c772ab@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3393; i=david@kernel.org;
 h=from:subject:message-id; bh=lMLoWxb3mgq7r1ih9SqgOqYR0Zc49mcdOddB6kye6tM=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jUwcU+cdH5yjsrzLV2Tv4Yzd0kp7forv/ao2e+i8
 z62qnpSHaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEykhIvhv5dDceziXTxnGYR2
 TxI9/Hbm8WMRxn5HahauUNJ88CFVrI2R4erFs0s+/HbglT9zK9LiyOudH9VS/nM5X2f/NKsoYlu
 LOjsA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

From: Chris Mason <mason@kernel.org>

When splitting a large file folio, __folio_freeze_split_file() drops the
new folios beyond EOF from the page cache. As i_size_read() cannot nest
inside the i_pages lock on 32-bit, it reads i_size early, before
unmapping the folio, relying on the folio lock to serialize against
truncation.

However, i_size can grow without the folio lock, and shmem maps large
folios across EOF. Consequently, a task can grow a shmem file through
ftruncate() and store beyond the old EOF through an existing mapping, or
through a GUP pin, while we are splitting the folio. We then drop the
written pages based on the stale i_size, losing data.

Let's fix it by reading i_size only after unmapping the folio and making
sure that nobody else holds a reference, so nobody can write to the folio
anymore. For that, we now freeze the folio before taking the i_pages lock,
like we already do for anon folios.

This has low urgency, as it is hard to trigger in practice. But do CC
stable as we can lose data.

Fixes: 006d3ff27e88 ("mm/huge_memory: fix lockdep complaint on 32-bit i_size_read()")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: simplify comments and description ]
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/huge_memory.c | 38 +++++++++++++++++++++++---------------
 1 file changed, 23 insertions(+), 15 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 49660d86b7df2..cd79003e8e7b8 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -4340,33 +4340,41 @@ static int __folio_freeze_split_file(struct folio *folio,
 	/* Currently device private folios can only back anonymous memory. */
 	VM_WARN_ON_ONCE_FOLIO(folio_is_device_private(folio), folio);
 
+	ret = unmap_folio(folio);
+	if (ret)
+		goto fail_mmap_unlock;
+
+	/*
+	 * Page cache lookups spin on a frozen folio, so we must not get
+	 * preempted while the folio is frozen. Disable IRQs, which the
+	 * i_pages lock below keeps disabled until we unfreeze the folio.
+	 */
+	local_irq_disable();
+
+	if (!folio_ref_freeze(folio, old_nr_pages + 1)) {
+		local_irq_enable();
+		ret = -EAGAIN;
+		goto fail_mmap_unlock;
+	}
+
 	/*
-	 * The loop below may need to trim off pages beyond
-	 * EOF: but on 32-bit, i_size_read() takes an irq-unsafe
-	 * seqlock, which cannot be nested inside the page tree lock.
-	 * So note end now: i_size itself may be changed at any moment,
-	 * but folio lock is good enough to serialize the trimming.
+	 * Read i_size only once nobody can write to the folio anymore, as
+	 * i_size can grow without the folio lock (e.g., shmem). On 32-bit,
+	 * i_size_read() cannot nest inside the i_pages lock, so read it
+	 * before taking the i_pages lock.
 	 */
 	end = DIV_ROUND_UP(i_size_read(mapping->host), PAGE_SIZE);
 	if (shmem_mapping(mapping))
 		end = shmem_fallocend(mapping->host, end);
 
-	ret = unmap_folio(folio);
-	if (ret)
-		goto fail_mmap_unlock;
-
-	xas_lock_irq(&xas);
+	xas_lock(&xas);
 
 	/*
 	 * Check if the folio is present in page cache.
 	 * We assume all tail are present too, if folio is there.
 	 */
 	if (xas_load(&xas) != folio) {
-		ret = -EAGAIN;
-		goto fail;
-	}
-
-	if (!folio_ref_freeze(folio, old_nr_pages + 1)) {
+		folio_ref_unfreeze(folio, old_nr_pages + 1);
 		ret = -EAGAIN;
 		goto fail;
 	}

-- 
2.56.1

