Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451704;
	b=KyuLl7RSf/NGNTnLU/xloSYCOIrm9gPrRKqWOO8FIWTEiVu4zzLWm8W6UESMVgniVwVP
	 Avg4ZLm1OIHSNH7DlL41XodJ35bj/VwALy/RLXFjIXs0UDDtxEnlHCCONd06T5fpdYLKQ
	 CiboUrgwJut5BH3Xmv4LSs2u8vky4xDVdv043TU0XcVMG3r18MKhqFuPo6XJatiG5rv5a
	 lpebYSMS+6RYoegq3PDWomjTeQnou0DRZd1ZyQZgQtVNQllvvOZ2SthiV4qzOamosTNCU
	 A2HkUGKWmB3VL6vjZUWCX7LS0w9Lm2ruGInW23oHg3TkkS/V8yqO7YMipFaWkgEmyDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451704;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=yaZmvjSNR9BlBQHCxIXsB1Mx5pIEuJ5KNHOn8PAHMaU=;
	b=WbaxiNyvIWQdhR30F6LcIawaF/7fM6HIEZzaObPCp36+1FN/a7vEXdy0dcX8yC5Kd1pN
	 1qer1gswfurbIpxonsPT20yNm40EFjL/712WtXzGlTXasN79jQXEaKt1A6wSsPD0ulNIT
	 q+AebXf4jYeb8ui8Thm/OMycnH3y1+5+94mGM5XFffHqUADLU+sKU/dTb/OSX/J/uWF1v
	 09DLpJrlFWO7UAZrg2cJ1w8i0ABFsmx7X3apy2B2k/p089OhZqxLAAeKKIwZkEfPKfyhH
	 aAdq2jN3ETYDpunbTIB7ZymVOPsvh/XpZWJQjcuwAYsB1rXVByrbSXj+OW4ybZDeYhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9c46crm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5EBA606A691;
	Wed, 16 Dec 2026 20:08:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9c46crm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03AAC1F00936;
	Wed, 16 Dec 2026 20:08:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451704;
	bh=yaZmvjSNR9BlBQHCxIXsB1Mx5pIEuJ5KNHOn8PAHMaU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=a9c46crmTYrnzWah/ZlXJDtLYA2rUtXtUCUaFnu1YavHMMAv5WUaLusc5lhlkZ7U9
	 HkE3eM6LLk0+wEeok9U62URFI/Jb673EbEBaAPvhBuwWPxm+tadi4j0SVCN5871xjD
	 c9RfDoOsX0tiBiWA1HudwxHvd++gsiVCbImbSeD4zopz0oo/+LRQhdMfay/ik4F7eY
	 7D/6MnSY0jkpim/QEJRsK4kQ1+ADKbmMBysEJbfD+18fKyjqV7JlIq1btaP8upRbm2
	 C8jCb8sKoCmjfpm8wEQmOanCtTXGtf2wbDLB4OJVd8nfJgvG0Wo0SrUdJyD4iJH/yH
	 A1Wurp7KjS/yg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:20 +0100
Subject: [PATCH 20/28] mm/shmem: don't read zeros for a hole filled by a
 racing write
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
Message-Id: <20261216-fixes_core_4-v1-20-294d43c772ab@kernel.org>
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
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1744; i=david@kernel.org;
 h=from:subject:message-id; bh=1xLmD7S3/uY+larLCh8HdlhwZqOy6+KWUwOShUCxziU=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jU2n79/ceW5XrEbFm/vb+YPn5/Heuro/n/TC+tq9
 KXerxL/0FHKwiDGwSArpsgSFHzf4OXLdbXVbnzMMHNYmUCGMHBxCsBE8gMZ/ooueiW0dWaUfk7L
 jUNZHyYxPT2asXX2jRV2qXwe7iab3csYGf6mBl3U4vHnaYnaf/nK1iVaL7x5/7C/OftIKuKt48b
 pJlwA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

When shmem_file_read_iter() finds a hole, it zero-fills the buffer up to
i_size. It runs without i_rwsem; therefore, it re-reads i_size after
looking up the folio. If the file was truncated concurrently, it will
not return zeros beyond EOF.

However, a concurrent write can fill the hole and grow the file after
the folio lookup. Consequently, we return zeros up to the new i_size,
within the hole's page, instead of the data that was just written,
although these bytes were never zero: they were either beyond EOF or
contained the new data.

For example, if a file was grown using ftruncate(), a reader racing
with a write that crosses the old end of the file can end up with zeros
instead of the written data.

Let's fix it by limiting the zeros for a hole to the i_size we read
before the lookup, using shmem_reread_isize() like splice does.

This has low urgency, as it requires racing with a write that both
fills a hole and grows the file. No need to CC stable.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/shmem.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index be722b480f7ed..8b0bd5ae8804c 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -3787,7 +3787,7 @@ static ssize_t shmem_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
 		 * We must evaluate after, since reads (unlike writes)
 		 * are called without i_rwsem protection against truncate
 		 */
-		i_size = i_size_read(inode);
+		i_size = shmem_reread_isize(inode, folio, i_size);
 		if (unlikely(iocb->ki_pos >= i_size)) {
 			if (folio)
 				folio_put(folio);

-- 
2.56.1

