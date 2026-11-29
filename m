Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795946838;
	b=AqlcQgM7Bpq0Jdp0Gsq4jzGHvdF2UMxDy6hPG6SdYn6S3M7FIh2fAk9a5QTbolrAE95N
	 B8cbzNTT+yVmK/yJ89jkYMGEVdpJBMFg2O6u6tNcZ2/w93t37Du8JRNyUwJCpbtwv4NVa
	 meg3u0baAfHwXHRmVpYEaudr/lIdSoGg+J3iCiI3YncR29CGMn6EWDZeXw5/6kFDkkGQ6
	 apRGqmZZsXigjemVKrV0OFzrMSoiq4W6hJmjDPGj8EghY666oQgkYLptAYN+oObS9DpWx
	 xJewn6IJGk5M47+L7o5eo+r1jtMFkWDFjRYhjYfNvPYZ5BVMteCNmhU3fcAv10cyrSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795946838;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZyJH1WYiA6kFmRfcWOxojPnW62gqYp97bfOje+XT3hE=;
	b=s+JShodueRub6TmHF4nzcAvzs+f+sF8Q+cVb7h8q6HOA2Y4LPjuJkzb8A4vkfxG9wu9x
	 A0kSnQlL5kl4D9fVDIlP0ZOoDMLP8hZBWHemej4MBtE1PN6mDwmJLmlmY6YSxkUfUpKQG
	 A32FLDxDV+wzv5LajlYgAKJoRh7PkW1NBwJItoqf9hw005JELlw10fI+9+7xDooz54Peq
	 t9SBEIpD0jEREeS3s1Tw4gdwb5aejkd8yTsPdJrkdhA4vrQJAjDohzMPADVI/kpD7G8Eo
	 HKYDzeE734XmACOE4wFh9I3yvxNgIWCQUAs0JJW75dVpx+p1SBto7uCcNZAI5/wwJPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQETh8qb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D35606A323;
	Sun, 29 Nov 2026 10:07:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQETh8qb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A1E81F00923;
	Sun, 29 Nov 2026 10:06:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795946837;
	bh=ZyJH1WYiA6kFmRfcWOxojPnW62gqYp97bfOje+XT3hE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=SQETh8qb3eHCob/9TwAxdQwpIit3ct2e+hB/ck869pLEr8N8b7gFDUaBa8skbubUX
	 l9oWzqfCX23F7ns/nuFlchqxK6DPojPA1VnRsE/GLyCDx5pIHIAb2/w3SDWtXCBhV1
	 iYuegks/Xmceob3boIMK1qGJeobFlvwUeVelRbO7+ssqa4rXmvhRvYPeB2SFToIUC6
	 uwbDPZEzWC8k6DMhnp8p1k1+jSeH01SWU579Gyqf/rBLGrY97EytFgyu8NSxeth4vw
	 QDJlm0RHibkgsjLIah/Ct2/B8+5kIwG2seM8ptRQQdWEESqeMIoornEf6VQ7xIZy02
	 h8i47Jswx1xTw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:32 +0100
Subject: [PATCH 01/32] mm/shmem: count only the swapped pages in the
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
Message-Id: <20261129-fixes_core_3-v1-1-f66094116801@kernel.org>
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
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2214; i=david@kernel.org;
 h=from:subject:message-id; bh=ZCU7/y7MvLJpu4yd6uwekoywpa5Ayt40GV9BCRjTR/E=;
 b=kA0DAAgWx+nLGEVVu3kByyZiAGsL+Sug2w9wKWldAr8ewxQF4/SqsgnhtXbhPrS9iQryF7Wv1
 Ih1BAAWCAAdFiEEUlPfMOnprn17Rg4Dx+nLGEVVu3kFAmsL+SsACgkQx+nLGEVVu3n9qAD9H43t
 3VoilWSxMawjj1slHrlTfZjkDD45Bd4U2j/O6ZwA/2JCR5yAizje3lZ0RbDfDkSWPrWp6x6segx
 aeT6HRb8F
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
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/shmem.c | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index 99374b6729a4d..fca7c1f6c8574 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -1255,14 +1255,32 @@ unsigned long shmem_partial_swap_usage(struct address_space *mapping,
 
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

