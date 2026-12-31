Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682398;
	b=fQ1RjLXLXZ7zGeCwq265DZqXfu8BCxd4xWLFaayRvfs971Quuni9zl+LPJzYUXmGUgnj
	 I3Ov0E3ST5f5kLaoBxG773v/kGkBRfk1O1xvP//7+/HxQGIWv58Hb4og7XRxcBwSdeV8d
	 ylvN/zKzCnFYq2ecr+5ouAmtgQWVEl5rVRJLsAotTcWiU/ou5zmra5rHbPCFZ7hMqly3h
	 2pD+dlSu1AXjLimHRq/Jfa9p7xkI55KnXRPa65aMk89TAqNqGmSQvolbVa2aRM6rqH6UZ
	 xbOO2iD1yRpV883zzQYQSOHzM8aD/z3acTESCTHgylNbuQco32bqwC8BUqlyLVblZVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682398;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=JnTU6LTAoV4iiXIfaJN+DemfRIznvVGu6zFDB7lTbT0=;
	b=Twr3E5g7J7KD4fkjEMA5o104LIbuWsezWY2xFlJd55/Paac4+FU0Soj74F8x0GVkk6BG
	 jzdq0+i2p/tDU3diZPX9PzdKnJOPLKA15aICkCWiQUrc6ds1BRztgJPLDDxWGl/EBH+eY
	 pTG5B6/1xnh28t13IE8/QSZSmzEfJ97t/LZGdZwY6Q7++ohvPTycvlgMLYS63mXToJ9II
	 JVsiOGRoADVVm6U0SJ7VoQ7kuqVTM/QWI6JjXwZSUC45OIBo+16sf/lgKCCJcpzE5fT/y
	 6Jh+ZEghyX1Jde31W1d05B3YQmMHYKbnkK/AcLKBKI1LmkKqpWiRbgOLpDwbkhuYteQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wwCH3iyk;
	arc=none smtp.remote-ip=95.215.58.185
Received: from out-185.mta1.migadu.com (out-185.mta1.migadu.com [95.215.58.185])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4993A606A31F
	for <linux-cxl@vger.kernel.org>; Thu, 31 Dec 2026 01:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4993A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wwCH3iyk
X-Envelope-To: linux-cxl@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=FefDsvpkx9g+ZY7sXTyr1Tdm8MXw9KDtcwARtx2/y4Q=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798682395; v=1; x=1799287195;
 b=wwCH3iyky5FYwQ9GgxMwQs9LNFQcHZc/eQY7NxvRDFx+r2BjTPAVjDJ4z/9e+QGUR9dXcxIM
 DzqEM3ilLjWXVjmWBEyimtF3q1306ZmOtv979uSNqjl2iOR6MhAfl+DPUgu0GWJRMNyiwls8qFC
 ZZDC2P65TH9yU/iI20zrgeNg=
X-Envelope-To: linux-cxl@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e08fd723a51f7fa4;
	Thu, 31 Dec 2026 01:59:54 +0000
X-Mizu-Trace-ID: e08fd723a51f7fa4
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [PATCH 00/39] mm: end-of-year tidy: drop unused exports
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
Date: Thu, 31 Dec 2026 09:59:35 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Alexander Potapenko <glider@google.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>,
 Gregory Price <gourry@gourry.net>,
 Harry Yoo <harry@kernel.org>,
 Hugh Dickins <hughd@google.com>,
 Jan Kara <jack@suse.cz>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Lorenzo Stoakes <ljs@kernel.org>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>,
 Michal Hocko <mhocko@kernel.org>,
 Oscar Salvador <osalvador@suse.de>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Vlastimil Babka <vbabka@kernel.org>,
 Alistair Popple <apopple@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Dmitry Vyukov <dvyukov@google.com>,
 Hao Li <hao.li@linux.dev>,
 John Hubbard <jhubbard@nvidia.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>,
 Marco Elver <elver@google.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Pedro Falcato <pfalcato@suse.de>,
 Rakie Kim <rakie.kim@sk.com>,
 Suren Baghdasaryan <surenb@google.com>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Zi Yan <ziy@nvidia.com>,
 Christoph Hellwig <hch@lst.de>,
 cgroups@vger.kernel.org,
 kasan-dev@googlegroups.com,
 linux-cxl@vger.kernel.org,
 linux-fsdevel@vger.kernel.org,
 linux-mm@kvack.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <CF1E2D98-48F8-4913-8C00-BD45DFB7790E@linux.dev>
References: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
X-Mailer: Apple Mail (2.3901.300.60.1.1)



> On Dec 31, 2026, at 03:43, Mike Rapoport (Microsoft) <rppt@kernel.org> =
wrote:
>=20
> After looking at Paul's patch [1] that restored CONFIG_BPF_SYSCALL =
guards
> for copy_remote_vm_str() I asked an LLM to check for exported symbols =
that
> are not used by in-tree module.
>=20
> It found some :)
>=20
> And while on it, I made several functions private to mm and several =
other
> functions static.
>=20
> [1] =
https://lore.kernel.org/all/20261230113900.536865-1-pmenzel@molgen.mpg.de
>=20
> ---
> Mike Rapoport (Microsoft) (39):
>      mm/page_alloc: don't export __alloc_frozen_pages_noprof() to =
modules
>      mm/page_alloc: make alloc_contig_frozen_pages() private to mm
>      mm/page_alloc: don't export alloc_contig_frozen_pages_noprof() to =
modules
>      mm/page_alloc: make alloc_contig_frozen_range() private to mm
>      mm/page_alloc: don't export alloc_contig_frozen_range_noprof() to =
modules
>      mm/page_alloc: make free_contig_frozen_range() private to mm
>      mm/page_alloc: don't export free_contig_frozen_range() to modules
>      slab: don't export kmem_buckets_create() to modules
>      slab: don't export kmem_cache_charge() to modules
>      slab: don't export kmem_dump_obj() to modules
>      slab: don't export kvfree_atomic() to modules
>      mm/filemap: don't export add_to_page_cache_lru() to modules
>      mm/filemap: don't export kiocb_invalidate_pages() to modules
>      mm/filemap: don't export page_cache_prev_miss() to modules
>      mm/filemap: remove unused replace_page_cache_folio()
>      mm/gup: make fault_in_writeable() static
>      mm/debug: don't export dump_mm() to modules
>      mm/debug: move dump_vmg() to the VMA headers
>      mm/debug: don't export dump_vmg() to modules
>      kmsan: remove unused kmsan_poison_memory()
>      mm/lru: don't export folio_add_lru() to modules
>      mm/memcontrol: don't export get_mem_cgroup_from_mm() to modules
>      mm/memory: don't export vm_insert_pages() to modules
>      mm/memory-tiers: make alloc_memory_type() static
>      mm/memory-tiers: make put_memory_type() static
>      mm/memory_hotplug: don't export try_offline_node() to modules
>      mm/mempolicy: don't export get_task_policy() to modules
>      mm/mempolicy: don't export nearest_node_nodemask() to modules
>      mempool: don't export mempool_free_bulk() to modules
>      mm/memremap: don't export get_dev_pagemap() to modules
>      mm/migrate: don't export folio_mc_copy() to modules
>      mm/migrate: don't export folio_migrate_flags() to modules
>      mm/migrate: don't export folio_migrate_mapping() to modules
>      mm/shmem: don't export shmem_mapping() to modules
>      mm/util: don't export copy_remote_vm_str() to modules
>      mm/vma: move mmap_action_complete() to the VMA header
>      mm/vma: don't export mmap_action_complete() to modules
>      mm/vma: move mmap_action_prepare() to the VMA header
>      mm/vma: don't export mmap_action_prepare() to modules

Nice cleanup. I've reviewed the entire series, and all of the changes =
are
very straightforward. Therefore, for the whole series, LGTM.

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

>=20
> include/linux/gfp.h          | 11 ----------
> include/linux/kmsan-checks.h | 16 --------------
> include/linux/memory-tiers.h | 14 ------------
> include/linux/mm.h           |  4 ----
> include/linux/mmdebug.h      | 12 ----------
> include/linux/pagemap.h      |  2 --
> mm/cma.c                     |  1 +
> mm/debug.c                   |  2 --
> mm/filemap.c                 | 52 =
--------------------------------------------
> mm/folio-compat.c            |  1 -
> mm/folio.c                   |  1 -
> mm/gup.c                     |  3 +--
> mm/kmsan/hooks.c             | 21 ++----------------
> mm/memcontrol.c              |  1 -
> mm/memory-tiers.c            |  6 ++---
> mm/memory.c                  |  1 -
> mm/memory_hotplug.c          |  1 -
> mm/mempolicy.c               |  2 --
> mm/mempool.c                 |  1 -
> mm/memremap.c                |  1 -
> mm/migrate.c                 |  2 --
> mm/nommu.c                   |  1 -
> mm/page_alloc.c              |  4 ----
> mm/page_alloc.h              | 15 +++++++++++++
> mm/shmem.c                   |  1 -
> mm/slab_common.c             |  2 --
> mm/slub.c                    |  2 --
> mm/util.c                    |  6 -----
> mm/vma.h                     |  6 +++++
> mm/vma_internal.h            | 14 ++++++++++++
> 30 files changed, 41 insertions(+), 165 deletions(-)
> ---
> base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
> change-id: 20261230-mm-drop-unused-exports-7151bfd369ba
>=20
> --
> Sincerely yours,
> Mike.
>=20

