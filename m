Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795985243;
	b=tjUuH/NWM9Dz0Xk0aCRVYEh+3KoHCJCSpkEwygtDw77EFrUH+gaL8wv76psUuAADHe8k
	 0onirnt69x6oRg3/QOlrBOEXosDDMe/kkKAcUNv3IJ7ya1Ceoh7X9fZVq7ApnmsSGSLu3
	 8N+Sq2df18q7wqph9JYEqALuefv04fGVYOB26s5dcoYIkzJERqGwdpKsYNEgqfLDWLJp5
	 orkEBZG/f2jCAnBlRU+wjEet3ib5S57oZfJhewHFpvMRGwTz6oi4TrvujyRhSp0Ze/xc1
	 8pyuUD6jDNbvuOpC2hBGPtswze25svBnpwPIOHCHUXUoyvNM7s6Mrf7KE0wy76BnfVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795985243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=APFES6StdiqxBzrxTbfgbM++Oc/4m4ShSkwR9CWVtJM=;
	b=1jPxqSv+s9nJL2WlzkvEAK+FLjq15SXPsT4qufdG6DiJSYxff8tvJrNpwoYZiIno9hLo
	 p64F1aGqQf+08eDfIw8mLIP+LaD46gJO4W4v57I01ED8vTHiM3SBxHaVj7qPOi4vuLj4d
	 jyIj045lKZp0al0Rvt66BwA8WoZHTAcqlJ5uLW1OF6CfmbLlTlRzNsABv387u/Zu8981M
	 nnsGW0uRD1IG+ARuWBj3H9x086x1fnEd0tIstdOHd0WtqF4tVu+HywYBld9teDHsIUo/2
	 uy7m/h1McSXF4o3CWK77HHH3A4F9AlTVSZupELi5j7Its+8HFBSZFFS85Ajpi/c1PSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tv59ApUP;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C36FA606A325
	for <linux-cxl@vger.kernel.org>; Sun, 29 Nov 2026 20:47:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C36FA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tv59ApUP
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso97840345e9.1
        for <linux-cxl@vger.kernel.org>; Sun, 29 Nov 2026 12:47:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795985241; x=1796590041; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=APFES6StdiqxBzrxTbfgbM++Oc/4m4ShSkwR9CWVtJM=;
        b=tv59ApUP/mqrVLDWO8LpCfhzEdtAc0oqufhAZJG6nGUSH3qAOvVOsGojJsPolooPO7
         EZctEYBI1UPrSAByfSK563gFxnOimloljGQCDs3iNQLfrdUpIlkTcg3wf8RyTcA3szEo
         /tp+sU09S/+doh0edVB3Gv6lE/KzcWevaByEaTjSZNutNOGKW8x/pRBOX/lJiYRXi0mg
         5zPDX7O0WOT9dJGSQjxqOJXHj1EN8ovUqncXfPNDZhA8Dyw6DfsTOcSbOyE2UBbgabTS
         GlJ+ZJf4+dIeaYtVzmmpdClyN6HyuHt0B5BuK08qzVQvv+4AsjRElAn2ONedHAsiqaWO
         MGJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795985241; x=1796590041;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=APFES6StdiqxBzrxTbfgbM++Oc/4m4ShSkwR9CWVtJM=;
        b=jFJDjq3CJngGfTOorxIrwhjxVLfVUv8o9Pv6DczT1fieEcI+qFLnkPS85F+GvLnCNN
         K8MwrfllTCHYOveezJx5hYVeZWehggf1ONjuAGHdqp4XeWIXIcOta8dIjxZ4W6sG2wNR
         OncCsTytgp8aDvVC8cBuzViRHTddmDMwXYCdFhOPN8YpHJVvNZpyw18fmDUjJwx0rnZw
         IjBeTiFOBKYC4LUSW0kRUFtdrmfe/Z0YeATJxX1JHAjjjjX3j6fKzMC616SCVIcdPkkd
         01Yfm8vS/5YcRHVgln3tjaEL/FQMUdL62uOlfO0IkPYT1MZDDcTSvhMahdlLlZhISKbr
         Iiug==
X-Forwarded-Encrypted: i=1; AL+hErEeoejzMJlHaKz6FUDlsexdvCrg5/04FpMmD9KerZIbfvt4kBmYsWYlh+qrC4jj/8lvX5GNLx3MppI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9XVwMMDnAKZlDQYEs9w78VIY4L5xiU0U9vlaBbVg+Ue2d+7LMx
	q9yojdpniV/klJuiRzamsEGshxei3MpGQ1SR7qJ9/zyn0LxdepLU6VFW
X-Gm-Gg: AZFdTZc4te36+cgSomRb5Yr7LLD8GXqm5B69gRjX0CkOGBTYZ0D/QW7XckzvtOK+T1R
	GxvWWlie7B/zyaEM9uPg728vBbe8XoKdONoKVIkxvPDeLjFRDnTTIoZAqBwupiKHjJijd8ddz8v
	mk7cQoILMn8IZEvvu2eb6zYRNhZcNkwri6kRs52ft/nRx3ZmzHLWMLUQF1Q87YbgUxYGQKazW2R
	6thiFdqlPurKcFXxraFzl6VQ3r1vD4D4zkQ9Vavj8+4D395yuilVXKtrf9cF5QcCN8TrHZ9HV1E
	pvKF+LaxQWfmhHMNrbabEfrAOV2x8pJJhhMJ6aKHD9DHqY3VdWnPJcPRvTd+H9XgG/1AYVr2aWs
	ubRz/f27Dc+rB0f3w8vSGwyFyqYwbOR8oXJhubLOsdSZZ7QNwIreNxzNtW1/RLik6FQCj13Y0KT
	HXpXUF4k3EtybwkNIHu9BTMnbfgStZo5OfuhIS8uzXgsmYdgoGEq+WjaE+Y+i59JaoC8UOd1hkj
	rj/ii6HpTjJvZL6E2+SOy2FsidoxQ7pHUoLCJC29cbIm7UnF5qXt7pvy1dRdUFvrtaU6AbmN4sN
	1jk/OIcz3zhN85+iOEBAyQu4
X-Received: by 2002:a05:600c:19d4:b0:4a1:f377:5c6c with SMTP id 5b1f17b1804b1-4bb8880ac6amr632242175e9.10.1795985240955;
        Sun, 29 Nov 2026 12:47:20 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm722357445e9.0.2026.11.29.12.47.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:47:20 -0800 (PST)
Message-ID: <5a4cce05-da45-43fd-b85a-730bdc06e157@gmail.com>
Date: Sun, 29 Nov 2026 21:47:16 +0100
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
Subject: Re: [PATCH 16/32] mm/memory: don't clear a PUD leaf as bad in a zap
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>,
 Manfred Spraul <manfred@colorfullife.com>,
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
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Hagen Paul Pfeifer <hagen@jauu.net>,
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
 Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-16-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-16-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> A zap can race with a page fault that installs a PUD leaf, for example
> with device-dax or VFIO huge pfnmaps: MADV_DONTNEED only holds the VMA
> lock in read mode, and unmap_mapping_range() only the i_mmap_rwsem in
> read mode.
> 
> zap_pud_range() reads the PUD entry multiple times without holding the
> PUD lock. If it first observes an empty entry, but a concurrent fault
> installs a leaf before pud_none_or_clear_bad(), pud_bad() will be true
> for the leaf, and pud_clear_bad() will clear it:
> 
>     zap_pud_range()                   __handle_mm_fault()
>     ===============                   ===================
>     pud_trans_huge(*pud) is false
>                                       create_huge_pud()
>                                         insert_pud()
>                                           set_pud_at()
>     pud_none_or_clear_bad()
>       pud_bad(*pud) is true
>       pud_clear_bad()
> 
> Consequently, this leaves a stale TLB entry behind, leaks the folio
> reference, etc. Worse, a concurrent zap_huge_pud() or __split_huge_pud()
> can then read the cleared entry, and drop the mapcount and a reference
> of an unrelated folio.
> 
> Let's fix it by reading the PUD entry once, and by reading it again only
> after we split the leaf or failed to zap it. Skip a PUD leaf just like an
> empty entry.
> 
> Note that, in contrast to zap_pmd_range(), there is no need to retry if
> we find a PUD leaf after we split the leaf or failed to zap it: there is
> no collapse that could move mapped PTEs into a PUD leaf, so such a leaf
> was installed by a concurrent fault.
> 
> Keep falling through after splitting a PUD leaf, so we would zap any
> page table that a split might install in the future.
> 
> This has medium urgency, as it can result in a use-after-free, but
> requires PUD mappings, such as device-dax or VFIO huge pfnmaps.
> 
> Fixes: a00cc7d9dd93 ("mm, x86: add support for PUD-sized transparent hugepages")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
