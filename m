Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795947008;
	b=CvFdgNa/20DaBKFH4fCkGcSkwdQMrQ3pblcFmeF66wnZeooFdkXAh80vImO79NesY662
	 aYw0LMjbESbJ2bt0noKWWEvaqbWuRDi1MoFTl9lmVywcRUWBEE5elitKmdmz3oiXQ8XWN
	 DwUYpfU7QTjI63dvx+rLK64T6BFDqRU8/OtfZKtkpPwPCj333babfmnnxJwF2+8j7cAA6
	 WS+950GEcVOM0mb76bMzK8dzybUnG8IY1oJ84yRv3DKSdKreZza7rfi0MQOxwQ/a1D0cz
	 WLS3GuF9a7z2Uy05UaafFk+DsHbxY3+gbKJGxTQsPhE4vyUJfk8Ir68zCq7txCsegzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795947008;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=u25TT7SK9fduxaOufwDwQsg1M2BL+9VP7HyHp8Yb6S0=;
	b=is176xKLEJ+yE6vB4TaraGQvciPhnvpJqZg7Radt346Al4PgiwNhwog1EbRoe9ZbEjvf
	 Eucx4iGr1Fz2GGstavVBeOkGZA0v6B3l/wh7Uy6MEPyy7zbhAxzEXpxHdAltz1zlibOTf
	 QLOguWKpy3SkJu5DlXZTycr6Za81gtivd50J2X+gYmeRkUzOY5iNctlIIPsxG4tqMfUHN
	 dDNSBQvsQzSWBr4ytx8X0d/7v2e1U+hd7mkbTBYowJtVyJSVWQLrl4VMvy6cQJqkrzukr
	 9k4VTTBp/Uj9NlsDJ6Se26WPRWjaAhKxhScs4dhdt/F5No2Df+Ve0lU3+9l4nkxkp+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFjcGOfL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C98D606A31C;
	Sun, 29 Nov 2026 10:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFjcGOfL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26EF31F000C1;
	Sun, 29 Nov 2026 10:09:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795947007;
	bh=u25TT7SK9fduxaOufwDwQsg1M2BL+9VP7HyHp8Yb6S0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=nFjcGOfLxXhl/0Ojp3UsPMIkCsIDpn0eXuKkz7xR8EYFS8dNGx3mdIqyoWtXf/hqW
	 hHoSgIHvyI7+KpNKSR/M5YZ5GMYAkAXsytdD6Q7/s4Dk8nuc6G8lvalvkGuWRKc3Vj
	 Ls7MnTorXNk7jrOuivFvDNnb7Vn6C9KdF1fOUxUbhkHiIRlr4A9OPKB1f7iC68i1kU
	 pKbgAFvlfrf1kwHS+0183lM5hBhGc1AYQ7+1GbMKAyHo4NY4Aq1iN55qrhMVu+WMmW
	 4yBxamoKWcpox9MHnOfVzSFGe8uwFpsmpIbnKg6nKYiMMS8otSECdjiVMNC3XZNVnR
	 rvB0V1h3Sg2mQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:41 +0100
Subject: [PATCH 10/32] mm/khugepaged: don't wait for userfaultfd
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
Message-Id: <20261129-fixes_core_3-v1-10-f66094116801@kernel.org>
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
 "David Hildenbrand (Arm)" <david@kernel.org>, stable@vger.kernel.org, 
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1331; i=david@kernel.org;
 h=from:subject:message-id; bh=yb7fLC7h5P1jTZPeO6rUBauFC9VvbYmK1YgIVOTE7+Y=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f+o8N1XqsptRI9TStonb8UfYS41na/81Fn1hXrzk/
 GU1juT3HaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEyEfTPDf48z15dYB230nSCz
 ZOPN1G4+Fbvwl9VaLBZV0zbV6D4JzGBkuHPCVshky4z5TeH3T6+Y1Lzl3+M1ykbzjouYLM+UqD1
 zlgUA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

khugepaged and MADV_COLLAPSE can end up triggering userfaultfd faults if
MADV_DONTNEED + UFFDIO_WRITEPROTECT races with collapse. The fault flags
are FAULT_FLAG_ALLOW_RETRY alone, so handle_userfault() sleeps in
TASK_UNINTERRUPTIBLE.

Consequently, khugepaged or the MADV_COLLAPSE caller can sleep forever,
if user space never resolves the fault.

Let's fix it by rejecting anything non-present that is uffd related by
checking pte_swp_uffd_any(), just like in collapse_scan_anon().

This has medium urgency, as unprivileged users can make khugepaged sleep
forever.

Fixes: 2bad466cc9d9 ("mm/uffd: UFFD_FEATURE_WP_UNPOPULATED")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/khugepaged.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index 5fa9e67351332..708a73f45dd81 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -1185,6 +1185,13 @@ static enum scan_result __collapse_huge_page_swapin(struct mm_struct *mm,
 			goto out;
 		}
 
+		if (pte_swp_uffd_any(vmf.orig_pte)) {
+			pte_unmap(pte);
+			mmap_read_unlock(mm);
+			result = SCAN_PTE_UFFD;
+			goto out;
+		}
+
 		vmf.pte = pte;
 		vmf.ptl = ptl;
 		ret = do_swap_page(&vmf);

-- 
2.56.1

