Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795946969;
	b=IzLaNPrrq2Cv/I63w/fOFP8wLsxYNp+++42ikH9xncda0T3xxiMFqyxJ0NL2E8IAyHYe
	 jI/qp2BDu0aUk5l9tOZ8RU+zxCHsnANbcGOPMIzTNV+CLp3pzc87vL9wKXK7RmRqPJOIo
	 5rgQVQcC4IZFuLhyJWyJShq8G8DiSQR3ElLvkHBxLrnWCDC9MVstpP3/UA0c9vWrcut9d
	 azmOpYqVqBsu2Gge3nUY/GEyUfKZJVBhxK5f0vGf22jS8adHOwvA+F+UA69ap9FfjRP8L
	 1vakZ0Wkl9EYVDFWwZXYlYy3jZDk1f26P0LGXCfN/6gsLyJ5DpzLpN18uVlEUw0wgag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795946969;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2P1rpGaTp6YlmnufSrY9sCDjESpfRlPPOb9JHMdN4OE=;
	b=o0yZzWX1RPd6hfqETCVJk3YZtTeUUNhvrc3wEr3gNzyPsbsP5uEhgXYVQg1bgGkSaFJJ
	 Ke1kRI6bp9Z9ofXR2dlBKsHG5g1RhgWv5dNOmv5HWQ9dc03d9R9ebvYBNC5qEZqlqckj1
	 gFXk/ZHPGk6H/9QUwPP85rvxWAHVqXHFbzVzOWWxUB5mu25kuEwMBWj5Aj44cEcBES2yM
	 nPRkvBELlUDyjxLI6/MELS8ofWNEgTLKxOIFmV1Cct2GoSxshcN4GsWv1fiD2rA3H0prj
	 6LzbLiD6fygYN2ym+gdC32FzBG3JO4Jq4PuMsmYwLBvibfL5kmGRSSaNguAcz8H1U/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCFHYSpH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 955CF606A323;
	Sun, 29 Nov 2026 10:09:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCFHYSpH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3B651F0089A;
	Sun, 29 Nov 2026 10:09:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795946969;
	bh=2P1rpGaTp6YlmnufSrY9sCDjESpfRlPPOb9JHMdN4OE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=aCFHYSpHiIIKpwBHrskPyciOwI+PHpbHF1pql4nWSkNL9Yx0ADJ9TKXDuQ7lz/iAh
	 TpZZfQX9TpOPpi+chrwcelk6OwEmNqHIo/gqFcSCyVjAsBzHaBmLm8cei/M6HILNks
	 pMYN39wBJnGdPzfOhVdk4zzyI17sRq+7HxN2JJvnkUYq9Iw13FA6D/rCpcPdIBPwS9
	 qa1PEXZUv3FKdomiIrrIcW16ljwdSF3OHfpBakmZi2m8K813VCiyDXYJWVn+tY0Roi
	 hWeWyjrUpThPNp9os96iRg0GGKWzpBcpMhoVgXc24nFaXOOl/sIFPFwa6D3VNC0wEh
	 tu2DEKnZc4m9g==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:39 +0100
Subject: [PATCH 08/32] mm/khugepaged: flush file after unlocking folios in
 collapse_file()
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
Message-Id: <20261129-fixes_core_3-v1-8-f66094116801@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2482; i=david@kernel.org;
 h=from:subject:message-id; bh=jICKWjwihzllWX8cjqXBG/GHJkggykKycyHwALxdUd0=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f+q4XLz6R3atmEzfozlezvqaD01enreN/iTEeWVZH
 Pc8Xl6PjlIWBjEOBlkxRZag4PsGL1+uq61242OGmcPKBDKEgYtTACby/BQjw4TNMXxM+706Ji1+
 tyxg8eqmw/NZT9rXPV8n+O1k51/2tAaG//7mB6tCF85Jnd13R41tZYNO1vWwR1NNfmspbGSM3PJ
 PnRcA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

From: Chris Mason <mason@kernel.org>

collapse_file() calls filemap_flush() when it encounters a dirty folio in
a file that is not open for writing. At that point, source folios earlier
in the range are still locked. The writable-open check is racy: a writer
can open the file after the check.

On ext4, the flush may need a journal handle, while EXT4_IOC_MOVE_EXT
takes a journal handle before locking folios, and a journal commit blocks
new handles while waiting for existing handles to be released.

Consequently, we can deadlock: collapse_file() waits for a handle, the
commit waits for extent movement to finish, and extent movement waits for
a source folio lock.

Let's fix it by deferring filemap_flush() until rollback has unlocked all
source folios.

This has medium urgency, as it can deadlock ext4 in some scenarios.

Fixes: 75f360696ce9 ("mm/thp: flush file for !is_shmem PageDirty() case in collapse_file()")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: rework code; simplify comments and description ]
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/khugepaged.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index b133c378dac72..7296673378c72 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -2272,6 +2272,7 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
 	int nr_none = 0;
 	bool do_readahead = false;
 	bool readahead_done = false;
+	bool any_non_shmem_dirty = false;
 
 	/*
 	 * MADV_COLLAPSE ignores shmem huge config, so do not check shmem
@@ -2376,8 +2377,7 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
 				 * forcing writeback in loop.
 				 */
 				xas_unlock_irq(&xas);
-				if (!inode_is_open_for_write(mapping->host))
-					filemap_flush(mapping);
+				any_non_shmem_dirty = true;
 				result = SCAN_PAGE_DIRTY_OR_WRITEBACK;
 				goto xa_unlocked;
 			} else if (folio_test_writeback(folio)) {
@@ -2711,6 +2711,10 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
 	}
 out_put:
 	folio_put(new_folio);
+
+	/* Flush after unlocking all folios. */
+	if (any_non_shmem_dirty && !inode_is_open_for_write(mapping->host))
+		filemap_flush(mapping);
 out:
 	VM_BUG_ON(!list_empty(&pagelist));
 	trace_mm_khugepaged_collapse_file(mm, new_pfn, index, addr, is_shmem, file, HPAGE_PMD_NR, result);

-- 
2.56.1

