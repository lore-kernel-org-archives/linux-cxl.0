Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796189358;
	b=fkb3lzjjwapRVME2Q6EkI3hmZOh/3bQWEgurK5rgIG+QBNdAjkwGhKDtS9oadQWXzqrs
	 D3AoMdZjBik2t3ptvYY0mkUQ/1JlD9LE41suUHSGdDrWY3aKgxFDeYXUL3gNvk51VErsO
	 ZkD4gMKrzwrFHTwvMqu04SN5nj5+JFtI6aKoyzgiKSZYzonXkpIGJ5+iMc4IJOvgnSbcm
	 /8opyBwR+dTuleR/6aCs1r6eghNDwD/q9U7VypcmxEFqFvYP3YkXci2Aid4eijAPqYIlb
	 FEB2iBDmmdN1tGxLKyFzhQv5YNP8hREGVglGLI3RNDu/W9guNCpITGVfDRaKnpE//BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796189358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=/gLsXwCO88v6gH2I+qPhRjcAak97AysThcGLeY7TIos=;
	b=CuEyO4ytAXS/xqUsgBjjxfaB3QkJTEFDmR1XEklM9cQS31RdSdu+mfSIMT1VMIOdwANe
	 W1g6MOG04ThJzWeGkCM0x1VBngsIGpqiHZE8wR/5+BGUSpBMV3BwIm16MppSfi0isD2bq
	 tEYI4I35Nje+5N4XXju7BU+rlYD2ARHPrQjMLvT96rc2onwpO7aQn1cpVjXscT1CzjJ6l
	 2K52HgF2FtIxGBFgEr4Ry7BfFvVroY0Ua2enLBuQmyRcNjt/6YmWOotbKWc3LmFnxlRrc
	 bTjTIZvOVTz3O3r2IBeyFiC33602arT63k+Bj388D6xJA3186oJ4FQaaoQntNkAFjXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=cE7XQO4E;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 550DD606A322
	for <linux-cxl@vger.kernel.org>; Wed,  2 Dec 2026 05:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 550DD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=cE7XQO4E
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-9211bbce3abso96798356d6.3
        for <linux-cxl@vger.kernel.org>; Tue, 01 Dec 2026 21:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796189356; x=1796794156; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/gLsXwCO88v6gH2I+qPhRjcAak97AysThcGLeY7TIos=;
        b=cE7XQO4E/6t1FkaTzc+WF7YXYXabY+OK/+QsenDElID0g8NsqbdA3qeR0ud790MRIw
         5DEIlTK75EuMPsvNPqECvtfmfPF3ySour2ltBqnFVv+b+I9TBnRMkCsJsjLxM0MoWaPH
         2MpEa7TmC63zOZMWYxHGKKad6/wVseMxf1euDgrJyvBDIk6APvmUPJYpbpJW5BFIQC5p
         asQmUFpby28DBJYui0A3aJ10DbHqyvAyzV0C1wao5jPseuQOQbhbAc8iLetNMH3ILzXt
         G8T6VILpIpoE+3KH8E8MgMeiT+2P1di2jy3b88rj+8PUrvIfsA2kMWCieMtb9a4+iEHx
         PUGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796189356; x=1796794156;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/gLsXwCO88v6gH2I+qPhRjcAak97AysThcGLeY7TIos=;
        b=Gfx0rrJk0F6/5yaRYG/EpmOSGcXjWZ0UzrKkbYZTQ0K9vMQSOP4kPW1foq4DpBeXsG
         sgytxSDpb3j38KUhUpbY7kDPQhM9JySvUtk6mE9gG5ImB7tdujE8Q9wglyvj33LPxI2B
         yyGerLBFhMWQuL+bJ+BWbJTatD5GMdsFaV2pBHwMkooejGVQgbRW0qzoPkGnOLq6YALU
         vyWj4wYvdit16/UIrzeWQIjaJ9lIXglO74I5IfuIGyD+lfP7bdy3EHoFrNhk1lYA1cFy
         RvmX9EpACDzZGlEIdEHKvIj25Eh9Ng3lW3+8c4RbbyitcDL9ZhKJPL7rGS7XYsZQoRDw
         6ucw==
X-Forwarded-Encrypted: i=1; AL+hErGGD1OxhTam3fL5iGZ1lmOXgNFZCzkixp2kzVH5urEvVIbi1bqqB/alr365cKtRokL6UDKW+wCr7N8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+zAmccGitaS0vg0zBkVJQ7iLmEB/z/FFtqHtJF4QIBAAA3KkD
	s63DavIA8dTNgKLmDChL3qF+wUNtaWs+Y3DFiSHbwgWRwHmRqmkzFk0IR2jKDrLEslc=
X-Gm-Gg: AZFdTZe7pvwzyKROvSiX89YLwRmire0q5OkJjG43hHPUq272U083bORAboFTO7mBB0u
	lZN6+r0wl3XrWwDShYBfT9vkSG7/UXpFzCwHjmrutlc49gwjlExoFBtG/TLakhIdfsUHDULti25
	gMFrLsKh2fL3dlZaxKlLu4tDLi3leydG/fadaoHYcZblOAw48qs87GqLb7iGurmWMYDwcJh6D2Q
	gkraR8IL/94jlO87cXYDXfe6uBGBJH0VDUSIX//4krQgo/QLIFZO2woDhtXUMpdq8jWEO8d0prn
	gzWeorOKCATvMfM47LtO4Mp6i+nwefE8lyAlseoy+VMFvl5QmYuUkjkWpfZ8NSjbWu7QIiFmgdY
	HBu5E6Ty+h+KlObGbfVqzNytl940CZid/nVSY607KYvQ66naVdnX7HG/GQbArXrYRw0T1vrdcZQ
	O2eKupWLldHAbUfCLFGGUNNB4rLi0iNKxfLfHhOyb+QtRR52+Fgh4Y7sz/Hq5FnQrEUhkmnQPer
	osOzzcRPJSdPrKR8mqw8Id2KVdqeNZOvt2v6EtDIo0+JSvWrP7N93pf7lDdmoVtswJzZsiDCRQt
	wFa8SkpdSb0l1UAe4g/zHSysImJGKIPJuLzlQ6hctd6MOmdfor2lIEviGhcREmlqkhXroMbdYiX
	g/rhXoNGTiELesGse/rnDi2aH8NGj
X-Received: by 2002:a05:6214:301a:b0:921:7f88:9ae9 with SMTP id 6a1803df08f44-9217f889d14mr429145356d6.3.1796189356059;
        Tue, 01 Dec 2026 21:29:16 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921645f50f3sm241010036d6.24.2026.12.01.21.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:29:15 -0800 (PST)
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
Subject: Re: [PATCH 07/32] mm/khugepaged: check the VMA before walking page
 tables when collapsing
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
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
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-7-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-7-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 00:29:13 -0500
Message-Id: <179618935317.1767256.9826095834122728683.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> MADV_COLLAPSE and khugepaged can end up traversing page tables of a VMA
> through find_pmd_or_thp_or_none() before verifying that the VMA is still
> as expected.
> 
> Calling find_pmd_or_thp_or_none() on a mapping with PUDs
> (hugetlb/dax/PFNMAP) is invalid, as it treats every present PUD entry as
> a pointer to a PMD table.
> 
> Consequently, we can end up interpreting the memory mapped by a PUD leaf
> as a PMD table.
> 
> Let's fix it by performing the thp_vma_allowable_order() check before
> the page table walk.
> 
> Further, let's also make find_pmd_or_thp_or_none() harder to get wrong
> by rejecting any pgd/p4d/pud leaves.
> 
> This has high urgency, as unprivileged users can trigger it, although
> getting relevant PUD mappings (e.g., hugetlb) should be rather uncommon
> in most setups.
> 
> Fixes: 58ac9a8993a1 ("mm/khugepaged: attempt to map file/shmem-backed pte-mapped THPs by pmds")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

reproduced and validated the fix

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

