Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451689;
	b=QCdE73WtI+smU3FjG5bLzFd9QD7M0bVuJE7EpYxlrJ8y5mMt8Z6a1oS4w11Wb1F6Woim
	 67/ArDh323scm9Dbbf9mIhIZlflpBm7DcP4I71cSMBHXZ6WzCxzVzJ8a14BwKij75rKi3
	 xReA0cEqj9+jmCB8Pl+SpkTJTVWQQbJseAxGv0uyny8v5RA+/Qq5pQD8j3yiQiuGCI/DR
	 rn5GjCXXAX1D2hs/gbc/ArVyB2m8hUBQZoPByDV2OpQJ0pvutd1y2/rZJpe8AFYfZ57a8
	 ep4Ff/jahrSOx0oMbECM8/sKN+1miR83PbwX/dYl2hCt3X0aK1rixH3ckEy3OZRagtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451689;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=OnJYHNpdLJXUCC2OnlZOiBZFLIf594/SJl8RmpzoDZ8=;
	b=Pivbxa3QSEcEgaNrRhqzVG5ngAT9JW3AR8im8Dk5QEC0Kr7E9ZA+bI+GnMv82ndWOFiG
	 RZnZ02V1vnoC7fqCKslrY97h3RTru1D1EY/nmLeCFEUUCzwrrBbakRTGyPNGKp7Yzdp3q
	 BB4raT6ze/zfoCO7IcikGIHK8b0y+2tQqLny63i4Saa5sRoTITZbo3yEhZ3L8573MpTDX
	 PWcPE4J8JT+22W3Rz6bwDu1HD+NFHLEfHmjFoqyO2LSZZwejRnaSgC4/1f4BaXsWHNnk5
	 DM1j/7AtZWLO9ilGl1QwypIAF+i+y8+QIous5s11Ke6hvPxNXz+DHrGN08aHWkAQXfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NZKNqbw/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CACAB606A682;
	Wed, 16 Dec 2026 20:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZKNqbw/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1230A1F00936;
	Wed, 16 Dec 2026 20:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451689;
	bh=OnJYHNpdLJXUCC2OnlZOiBZFLIf594/SJl8RmpzoDZ8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=NZKNqbw/vfBPtIrJDn3xwazPQ10Fm3YiJ5+RYOTTIzNc7UBKC2QYAIiU1lUsRBrrN
	 j+7bYk0oChT6YajxEa6mTvDbfR2nYBA6xwal2SPlj+n3kB9RegDNK7zAwiOjs39d/2
	 lcs4h5XeIO6GbX7E9HTlALvyyKNLA6e/U/o0RZzkbKeivwD5BjP2yzqoKInJeFNsFR
	 iqHEokwYnbRFZQZ7cpmNdUb66FYnqCrjKteZ2A/m/L4TKlY1cVXznmPHbP8PeRD2dS
	 MG3Ge66hW7pPTdEJ22PHMvOizZy5D5EJsD6owW6zcbbhsvzXhcEy5ydYyHR5+Djb18
	 bRP4rq6thGm3g==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:19 +0100
Subject: [PATCH 19/28] mm/shmem: don't splice zeros for a hole filled by a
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
Message-Id: <20261216-fixes_core_4-v1-19-294d43c772ab@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2565; i=david@kernel.org;
 h=from:subject:message-id; bh=ERIA2uyjSjLE0/HOTBXYPi/L4c0TJVmYWSm8QcNKhQ4=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jUuFS184y/2QoEjcWff5S1d7I0iBlbfekJb26YIL
 AzdeTKwo5SFQYyDQVZMkSUo+L7By5fraqvd+Jhh5rAygQxh4OIUgIksUGFkOLhjceBZ+Q+yf8PY
 Ghcend40rzk7z+aV8gQJ2xUZB/beO87wv+Ksat+xiRZL+A5fm3pm3TYb51uLN8zr8F929HhcU4G
 BBz8A
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

When shmem_file_splice_read() finds a hole, it splices the zero page up
to i_size. It runs without i_rwsem; therefore, it re-reads i_size after
looking up the folio. If the file was truncated concurrently, it will
not return zeros beyond EOF.

However, a concurrent write can fill the hole and grow the file after
the folio lookup. Consequently, we splice zeros up to the new i_size,
within the hole's page, instead of the data that was just written,
although these bytes were never zero: they were either beyond EOF or
contained the new data.

For example, if a file was grown using ftruncate(), a reader racing
with a write that crosses the old end of the file can end up with zeros
instead of the written data.

Let's fix it by limiting the zeros for a hole to the i_size we read
before the lookup.

This has low urgency, as it requires racing with a write that both
fills a hole and grows the file. No need to CC stable.

Fixes: bd194b187115 ("shmem: Implement splice-read")
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/shmem.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index 44311de947be5..be722b480f7ed 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -3728,6 +3728,18 @@ shmem_write_end(const struct kiocb *iocb, struct address_space *mapping,
 	return copied;
 }
 
+static loff_t shmem_reread_isize(struct inode *inode, struct folio *folio,
+		loff_t isize)
+{
+	if (folio)
+		return i_size_read(inode);
+	/*
+	 * Without a folio, a write might have filled the hole and grown the
+	 * file since the lookup: don't return zeros beyond the old i_size.
+	 */
+	return min(isize, i_size_read(inode));
+}
+
 static ssize_t shmem_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
 {
 	struct file *file = iocb->ki_filp;
@@ -3931,7 +3943,8 @@ static ssize_t shmem_file_splice_read(struct file *in, loff_t *ppos,
 		pgoff_t index;
 		size_t size;
 
-		if (*ppos >= i_size_read(inode))
+		isize = i_size_read(inode);
+		if (*ppos >= isize)
 			break;
 
 		index = *ppos >> PAGE_SHIFT;
@@ -3963,7 +3976,7 @@ static ssize_t shmem_file_splice_read(struct file *in, loff_t *ppos,
 		 * part of the page is not copied back to userspace (unless
 		 * another truncate extends the file - this is desired though).
 		 */
-		isize = i_size_read(inode);
+		isize = shmem_reread_isize(inode, folio, isize);
 		if (unlikely(*ppos >= isize))
 			break;
 		/*

-- 
2.56.1

