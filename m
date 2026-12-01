Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137314;
	b=Kj5TQ2fRCrvXCijAK8cpCC3DgcrWo0wsCVeN7OSbUiZzscCFjGGR6lqehzxhJCWNyG8a
	 5D4/ecfP37dF5NogMeglwgSAUD5fuSXYiOB9irJJrhSgjLlbdQWnFZhsdqkRiCX0BRViO
	 ycXf0nPDdJl90YXrsZ6ww/zLj4aVbP8uvFMBlnAKnhRTgBFxmU6YCeeia06qcKmb8uXtq
	 48HzGuOAobFwHuUxzNoNPqfOVJguruaLMR3t23nb8pDMVm2ITnpNEeBEpCONRg8dJjAk8
	 v+ydpjvIlWcaDkn5Mb8Nn9+VvAuM0KoU67/+wi9Y54btRKfGqm3sUvkJ57YEZBwjP/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137314;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=kPRaPs8yMJ3HLluMcR5hxay1vOxz7H9qtXDkt8X4/6Y=;
	b=lRkiaj01hQAD9ji/BK96uftG8gaXmjXWeApp6k0uVD4LguI8XFXov92aaYU1XZG0nn+m
	 T1byYZE1t+EZCfzxIeQkRKEhnWwtU71tt9uQIc21ekJb2K0S+/KisNL6luAHQX1y+AdOB
	 ictCflVzr/mYr7skgDzTa0ChuTVVsus4a9fa/bTZNf8hOjKhNoN1xPf4kGq/uPXKlq2Qq
	 lSXbyBPM2mob+TlLfw1dqn1cIDjVNog6jVxAq0brrH2YBki/+qigqYQPaY60TVB/1YPIA
	 7wFa+UYlxgKU0qzPCF96fcaE7oLKGX8nxMaKDOPD4DjarQmGLqs6li9TN6RggpiIBIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FDGggl0B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51C38606A32E;
	Tue,  1 Dec 2026 15:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FDGggl0B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82B061F00897;
	Tue,  1 Dec 2026 15:01:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796137314;
	bh=kPRaPs8yMJ3HLluMcR5hxay1vOxz7H9qtXDkt8X4/6Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FDGggl0BkpkY8MIyF3SQ5/y6KTHKzR4iESp4IxjSU9EdKj61+SU9FJOKG3bco8IY9
	 oYDHbvjjweEFQ8dLZJMTe3K/2DYYH8Qj4CKrxMW99eW5M4Ty8AWE0lb1h8daqxdwg0
	 XSdhuwO5e1D8Ot6OGhWdj1TOenzeqffb1+UJJ+sbWnAggNl2vibbapuUEKKoLtmMP6
	 fIfchVgib0fxfZQE9B/TMRue3YA/JyPupOuTTvhxSQFUOO6ObXaqFZp61fWk5mqSIW
	 aeIXY8oksyknflsUkJbYhYel+hTGhrJa+/Y3HqeEy6WR5XQeAQ+a+NUUgLwWXGhgCt
	 v/taZr/p6HHmg==
Message-ID: <5c6f0477-546b-470a-9ca0-0a99788bdd22@kernel.org>
Date: Tue, 1 Dec 2026 16:01:31 +0100
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 27/32] mm/ksm: copy KSM folios at swap-in without
 VM_MERGEABLE
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: Hugh Dickins <hughd@google.com>,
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
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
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
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-cxl@vger.kernel.org, linux-rt-devel@lists.linux.dev,
 SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>,
 stable@vger.kernel.org
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-27-f66094116801@kernel.org>
 <179613701470.412063.16914787842119276918.b4-reply@b4>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <179613701470.412063.16914787842119276918.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/1/26 15:56, Gregory Price (Meta) wrote:
> On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
>> From: Chris Mason <mason@kernel.org>
>>
>> So far we were under the assumption that only VM_MERGEABLE VMAs may
>> contain KSM folios, because we unmerge when clearing VM_MERGEABLE, and
>> KSM only merges within VM_MERGEABLE VMAs. Various infrastructure (e.g.,
>> rmap walks) relies on related properties: for example that a KSM folio
>> is always mapped at rmap_item->address, also in child processes.
>>
>> We ignored one scenario: when unmerging, break_ksm() skips swap entries.
>> If the KSM folio is still in the swap cache, swapping it in after
>> clearing VM_MERGEABLE will map the KSM folio in a VMA without
>> VM_MERGEABLE.
>>
>> Consequently, rmap walks can miss such folio mappings, resulting in
>> the KSM folio no longer being reclaimable or migratable.
>>
>> Worse, until ksmd notices that VM_MERGEABLE was cleared and drops the
>> rmap_item of the process, rmap walks still look for the KSM folio at the
>> old address. If the rmap_item belongs to the parent process instead,
>> that will never happen. If the process calls mremap() while the kernel
>> is migrating the KSM folio, mremap() moves the migration entry that
>> try_to_migrate() installed, and remove_migration_ptes() will not find it
>> at its new address. Once migration frees the source folio, the moved PTE
>> still holds a migration entry that refers to the freed, and possibly
>> already reused, folio: the next access through that PTE will hang, or
>> worse.
>>
>> Let's fix it by copying KSM folios during swap-in if the VMA lacks
>> VM_MERGEABLE, like we already do while KSM_RUN_UNMERGE is set.
>>
>> Note that mremap() in a VM_MERGEABLE VMA can similarly move a swap entry
>> of a KSM folio, as break_ksm() skips swap entries. But in that case,
>> rmap walks will find the KSM folio again once ksmd scanned the new
>> address, and we cannot end up with a stale migration entry, so we'll
>> leave that for another day.
>>
>> This has medium urgency, as an unprivileged process can trigger a
>> use-after-free if KSM is enabled.
>>
>> Fixes: 5ad6468801d2 ("ksm: let shared pages be swappable")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Chris Mason <mason@kernel.org>
>> [ david: code cleanups; clarify comment and description ]
>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> I could reproduce a stale KPF_KSM flag through some convoluted
> interactions with vmsplice, swap, and toggling ksm.  This patch
> does fix that.
> 
> In theory this could generate a UAF or the hang as suggested, but
> I couldn't find a way to reproduce that.
> 
> This otherwise does seem fine.  I am now a little worried that
> toggling KSM can generate some other degenerate race conditions
> that aren't otherwise covered (haven't looked at the other ksm
> patches yet).

I have another fix for something in KSM staged for the next round (it's only a
handful of patches for now, no need to be afraid ;) ).

-- 
Cheers,

David
