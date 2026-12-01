Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133362;
	b=d/6SgwMij9Zf9z/vx3bY5ybZtm07aS59Z7lwcczhnqCObtsgaNGuOHpV4a1LvJ81FZUY
	 2ZMM+e/xbdixmn69XHfmGnnDEu72/1zd51TTNR/w5x3oUyGoKCxOSoGH0jXneCJxDeOtX
	 oMIG33XekFPZHl2azFYhGVBQ+PNbrgKjb9E1bntTTFPRLW8gn0DqIji61VRoJ7EZFS/R8
	 XeiKL4FYOYEZiW7ubTrrHrGZHoEuzOxeKeVIVw33dcxobOqIFpL4DwA1ze61aM6aLmgxW
	 4tOxYnTjXvno4qou39tiGTFqy9qlVR8lRb3tIWwZffnEeLHvoBSiQVvRzSGGSkoMy3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=eXBWzu0e6z8OG7uOvte6aDqb2e3Vuh7OKyGiPCFsrQY=;
	b=x7Mol/clE9Y6oEm8qfxte1eD5gvMMDX02tLVqrcEqRVZKkjqmSvT/B9zjuK6Q1Efbe90
	 UTa9F/bslCHgVEIuHz758P+Vlmr1qLxgqHuSfCLY+eAbs94yXMjnybW1H3hhoGptk/l+X
	 omtgY0mjUNGsX6yX0yt1FJ367XfWEJjWAnqBrsMnc/SuTfn5mLXUWxpz0oexLp3GW+xwb
	 fj+ZEoHPlzGMgOPoBqDl2iF6h4kLoDbmMZbqm8zGAY1AMgZpO26T6AUAumRID3Yl/sv21
	 TDraskXw9lIuhSv12VbT9mk/G5gawpZ3mMPhRR68IkgemyUWu8domPCXmpRq4SEt6rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=alOagc1T;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0965606A31A
	for <linux-cxl@vger.kernel.org>; Tue,  1 Dec 2026 13:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0965606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=alOagc1T
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-9217800e7f3so63614686d6.0
        for <linux-cxl@vger.kernel.org>; Tue, 01 Dec 2026 05:56:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796133360; x=1796738160; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eXBWzu0e6z8OG7uOvte6aDqb2e3Vuh7OKyGiPCFsrQY=;
        b=alOagc1TzGV4ifiuHTgWFTei7bVj/y3ry9mjaQ4EPw0oNC5Lu/saapESRs5usSDqri
         Z1ApqoUqyksuvyIw+k4vL2yIzqI8wg14zkHfMdv1axBNCIIvYpG0Pi0no1KhggE8YV2y
         ZFpG59k84GP6tmjVNs2erFK5ZLoz8WiKm9aaS+LZe91zaJZhKqEKdZVa+61Qe6l9oNkD
         GnqPgkIXlThY83majbTZlQq0FMTm+2RcwoK3WRrNs3FCLxWdPL50AkDqECZfGlvDcNPs
         bIkh/uGII4hSt5Fm1ndMjniLIgsX5ldvIGIz0YWKgg8IVskvwpicHft87V+MhFG6a5U4
         Yt3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133360; x=1796738160;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eXBWzu0e6z8OG7uOvte6aDqb2e3Vuh7OKyGiPCFsrQY=;
        b=c6el714n4Sa8XRw0Xtr644eNDhuQZCcS7u6zDQDAJfheLR7g5trdmueZryXN1EWjTH
         s76O7yidNMrA1Cd+K7kXDlo6fqRQHNPO7Bv4wclcet0DY39MUXu86ycgE5GnGglHD0dQ
         F39O9cUygpYjlPF3Y1rWq50CfYmfZLPNz60b8YQaaf7rbLUugXgLWU4E9v/BSbrEmIXO
         dOucXKIoJ/zBFI/cGqJf1qSif42at8MJsxmhr3N7bw56v7tz03vwIBIlVcnFkOtkP4k+
         fX5JoiDVUFj9F22dCK7sJaXHY74d7i8lMW6J9PGFca7StSskb+t+Lvr+oZgmR1cC3nIN
         4U9A==
X-Forwarded-Encrypted: i=1; AL+hErEndakHvUyGEs8CQcEaWLOMHuJHs6DPZb5pvGa6zX+oNhHIWLH5FIB14Y0YcwlXqrjZN9RWpFLt/VQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8QLgkhxou+qtYEFD+7xLbtgM8g7bsLha51vtZBhsS4qQSd676b
	UWF4QRQSMF9VOrLLHwbJVJwsD9x6CDTAJgI+wXJLgJUtwjM67R050YKrMJtHveQBv78=
X-Gm-Gg: AZFdTZcliN5F9jVHmuyEe0knUdJF5ayPyFH8684KdDuYYJJafwhjk0O/C6tDW7A6eR9
	vW6AMSD6+yx5rYY2HBzRrtkbBS0laVCcRIL8LQ3aYT7Tu9RVIHfdkD0tORSWmSWTreuybq+HZIa
	p0OeRvfnLeSY2xT1lVJ0wfvcn8D6/vEW7SLU9VPBgPmAxaSJWWh3hq3GyqR6lBSOMCbdPFopcc8
	ob32Ag0hSgrshAp/fsimmD5rcmL2IZU/u3C8sCAEjkx21EF+GaCHmA8LOp6YzhRwX2Tqo+HFm/8
	uQP628NLoWmOWkUEy5Wlv0JYn1XS0NOYcUhFOBHtgqrOCfExerXr6zS2sIA8Fxa3itGBGsngHzy
	m6qOzD4oEmMSPgOYAgZKKVLwy8xxnzMthZRb79Tan49wdpf2Pj1G+jGN2J4SEnkDNI8ymVEhfR9
	+s6HSOYLjcwJ6/IEtekzdgg8XhASJVKP9x8V2wsfG0tlngqeHXg8M9219iRxZOlqLokfahBv8SL
	yAFA2I55N7GgOTKFE1ijyf9NR35eYx+skz5ItRZnbGPK9UaENjkEI0vQo1cP3tF23MMv/E8Vd1U
	jsftib4suxcMaZsj9ZEUMWsfCCPwd4DyTkhC9GThXqwXnwFH4QTdTl497WhOFNdtl85Q7RBpzE1
	JWdLhSds=
X-Received: by 2002:a05:6214:1c0c:b0:921:21c4:1d53 with SMTP id 6a1803df08f44-92134b9cd13mr711625106d6.50.1796133360461;
        Tue, 01 Dec 2026 05:56:00 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a08552sm321574406d6.34.2026.12.01.05.55.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:56:00 -0800 (PST)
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
Subject: Re: [PATCH 21/32] mm/migrate_device: mark folios leaving device
 memory dirty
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
In-Reply-To: <20261129-fixes_core_3-v1-21-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-21-f66094116801@kernel.org>
Date: Tue, 01 Dec 2026 08:55:53 -0500
Message-Id: <179613335337.412063.6101109255640231969.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> Device-private page table entries are weird: they are non-present page
> table entries, and the device can write to the memory without the CPU
> noticing or the CPU page tables reflecting it.
> 
> So there is no dirty bit on the PTE we could sync to the folio. And
> usually, nobody cares about the dirty bit for these folios, as these
> folios are not on the LRU. Device-coherent memory has the same problem:
> it is mapped through present PTEs, but the device writes through its own
> page tables and does not set the PTE dirty bit.
> 
> There is one problem, though: when we migrate such a clean folio back
> to system RAM, the new folio will be clean, and will be mapped through
> clean PTEs.
> 
> Consequently, reclaim can discard the data if the folio is lazyfree:
> 
>  (1) MADV_FREE on an ordinary anonymous folio makes the folio lazyfree
>      and clean.
>  (2) We migrate the folio to device memory. The new (device) folio is
>      lazyfree and clean.
>  (3) The device writes to the folio.
>  (4) We migrate the folio back to system RAM. The new folio is still
>      lazyfree, and clean just like the PTE that now maps it.
>  (5) Reclaim discards the folio, and the data the device wrote is lost.
> 
> Similarly, after fork(), a child that shares such a clean folio can call
> MADV_FREE, which does not check a clean folio for other mappings.
> 
> So let's fix it by simply marking folios dirty when migrating them out
> of device memory.
> 
> This has low urgency, as it requires MADV_FREE on memory that is
> migrated to device memory and written by the device.
> 
> Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
> Fixes: 8315ada7f095 ("mm/migrate: allow migrate_vma() to alloc new page on empty entry")
> Fixes: f25cbb7a95a2 ("mm: add zone device coherent type memory support")
> Fixes: a30b48bf1b24 ("mm/migrate_device: implement THP migration of zone device pages")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

