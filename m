Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247675;
	b=kxwFipDqs2iCwnR4w2yY08NxgqPMzjHYdTbObanqB9NEA4u1xRDY0aLaB1JtL48Ksa15
	 3tHMn/zaITWtZxrIoC2Q9ileqvUdX3wCKfhLKmXo9SOvb+efV3cQiqKnNh62RJ7io9mrZ
	 7ePzKAm1WhOVDf0wThuuiypgMCVTJh/6ZD8rgriTBs6cCfAHXMSTf5kgyQqyNx9Tpf5iQ
	 hyjfhWxOivrgMf+7KNRQ3pxgz1E7UlGGnp7hxKccWMVftz1dww1n2ahlMGF2xv2Rv7fpJ
	 kyDlW2n54pvMQs7/7EOpQxcVJNMYRSYRVrSjaS5QjpToCNT7cZMLyZBEDNQzXYbVLIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=hSaQpShxk9EjCSZ2FBbLHl2g/kWDCJGAwav2ziMcQ1E=;
	b=qbfgsEgWCgAJsTDrrS2o3AVvOWPc5Mqdd4ZP7LEUyg3rx0TpVbnQUR+qkhTTuwVrdfmm
	 VywIsH12qBXO/HmZ2rSQR/0v4jWt+gAzbp2ZHLeceX3WwvZG2UIfDLGju0ZlsSap8MnCv
	 Kl7AJJ6Yk/fb6XQQerlZB2Tskd1Zz8Ccln966tP7Zq1ZfOTzTxnaeicYRgcpbwlsW4t4o
	 arSbmglQmQsEMywrhlzddLXPOGatH5RKBt9vRJsF89rFabKtFk9zE2VVGreE7y3aHdwTY
	 ObWcmv0EHoffKWoWmpVMpPIiGbgKUYTL1frcmwOkDlTU7Nr53N7GdLuZVW6LTSdBh+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=TAIi23Ca;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 475D3606A338
	for <linux-cxl@vger.kernel.org>; Wed,  2 Dec 2026 21:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 475D3606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=TAIi23Ca
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-9495c633eb5so765507285a.1
        for <linux-cxl@vger.kernel.org>; Wed, 02 Dec 2026 13:41:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796247673; x=1796852473; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hSaQpShxk9EjCSZ2FBbLHl2g/kWDCJGAwav2ziMcQ1E=;
        b=TAIi23Ca2YD4F1Rs72Z/KciWxyCU18n5MWIoFEAfqPRF7oyPFLtGTVJmcl2jmAZAvH
         3blBwan21c1YliAOazkOWgTH5SCFFWbV9jVSv0OeY0q8NDQRQuZdJiwcP4S6kCzcjNUT
         rdIxGKbOEqI3JI/4aCKIkbN0yoGaYDDECpvDkMaX0koWbir35DniSutEsIn7XM/Jt4yl
         qXaNYVIPwA/D11kkcJl2seW04EIXw2OwUmHaygqoIYoldvPsKA+sRF8hkR0GITxOwZZ4
         FUVKv9qVwc9No/4Ki2MOl4kLqAhXTihQHr0x2gexli20YFohrFx1ifO7IQO8HwNWpt+y
         XS9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247673; x=1796852473;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hSaQpShxk9EjCSZ2FBbLHl2g/kWDCJGAwav2ziMcQ1E=;
        b=A2Yo8KZsh9FDaU63csPglJ7odVsP7gd5fZCzgxA7hp+DxTQg1TuIkb1mjuHfy1PzYV
         yt7LGqsP/rpPa+1ip/8sD+F+sa706RSetl2pTHmTxezHFwaR+WI1OMbVzeOjJPxGPBB6
         QlhWeEnF3SbJXalgHWvz/Oq7TW0Yr7auTs/t3rp+t/733DMUWd2Fa3Qn6y1Xrn9m8LW5
         yYP2EAtJ5wYhKh71JypbYfS+ubn1pPokF+Jx9iLsmaVZATv4iGl/GiVyTMtdKYclc5p+
         zcrhUdvCuPCBrA4Rpog9UnzK4VZ80hUF5m/sdxpdRsvawYljdvMHCYusemLlsQvlzhjl
         rmcA==
X-Forwarded-Encrypted: i=1; AL+hErFoAIWpgdCL0FZgJZnx6ZNXnbET9i8CeCpHuCGwXKmMkc5ErYKuUetXtPTwyMv1atXNmeOF8E9pYIw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZMsF/ZbOTDjqKzSw9xOQaYfXz2qqiHQDcpHzofL/+3HqOXN7C
	GaRt7dExWZrIwEUzRk6mOYMChztu/vx1E/bp3SdXaSK8zYRvSadJ34+515BxEy7+GjI=
X-Gm-Gg: AZFdTZdgmRAs4Y/m0LE24NvngNTe37vY2OGLop+BQv51nG3l6PiicgwUq8jv9AooRWf
	SH6GVGuBdECKZeg98NK7WGEJMTN9W8CFSGIcTUnhqmT/LMQz2k6xpyjdbKcdmm6SLEQX4giOLK/
	Z/bdBUziKYo2aifZraQ5eKoqYtuiTFfBxrT68EXixfVvq5lRZagQR/ceckbBKaqzDKxbx9QG8Dt
	nipEtfbKmYem4x2TmeLU/hRCVBWuP3NHGCmXMmI9kKxeLes4bDY1530aO2teh6M5mRT10hZMVEn
	QusXs20t5UwWJBQuXYDaIn/Gw/IuK1+TR/fiG393rXVEk59mbqrLF0KNx/qBqafdTsI/icJGyP+
	etOvAwaauxBNelNm8J4sfd7zyH+CzPPqnkxqM0nPh+Gb+DJlX3FJPwWi6YA6zsMACsHNCWLLkv/
	KSUbi2FlTYVeiC4Mcx7kqhVV9Q3xMWLWFNU9/bkD9L9G8ZHYGbOeFOx866zW5K5otoT/rNe7nup
	crLyaOuwcIeD3M7XcMnD3EnFmSx3+Lly2erHJmhsxNMUwgR22uZhiiIuj1vwGSzEOUo7+hyNIZp
	B2IHhvJNHthuuWC8vH2+3DgChAawkYbyvR3RaYM0hP50orEc0AX5a1kVOhl/oQrUdWb9YIulVpt
	LqdNEHdiJ
X-Received: by 2002:a05:620a:2b9a:b0:93c:62c4:e2e2 with SMTP id af79cd13be357-949ba8246e2mr7380654085a.12.1796247673001;
        Wed, 02 Dec 2026 13:41:13 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3bec3dsm3193207585a.23.2026.12.02.13.41.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:41:12 -0800 (PST)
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
Subject: Re: [PATCH 12/32] mm/khugepaged: check PMD support with the folios
 locked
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261129-fixes_core_3-v1-12-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-12-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 16:41:10 -0500
Message-Id: <179624767073.2841792.12585377635940907983.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> A collapse that races with chattr +j on an ext4 file can store a PMD
> folio in a mapping whose maximum folio order no longer allows it, as
> the maximum folio order can change once the page cache is empty.
> 
> ext4_change_inode_journal_flag() empties the page cache and then lowers
> the maximum folio order under the invalidate_lock. But collapsing only
> checks early, in file_thp_enabled() under the mmap_lock, and
> collapse_file() merely has a VM_WARN_ON_ONCE() that the same race
> triggers:
> 
>     madvise_collapse()                ext4_change_inode_journal_flag()
>     ==================                ================================
>     mmap_read_lock()
>     file_thp_enabled()
>     mmap_read_unlock()
>                                       filemap_invalidate_lock()
>                                       truncate_pagecache()
>                                       ext4_set_inode_mapping_order()
>                                       filemap_invalidate_unlock()
>     collapse_file()
>       page_cache_sync_readahead()
>       xas_store(new_folio)
> 
> Consequently, on a nodelalloc mount, a write fault on that PMD folio runs
> out of journal credits, resulting in SIGBUS and an ext4 file system error.
> 
> Let's fix it by checking again once we have the page cache folios locked,
> stabilizing the maximum supported folio order. A MADV_COLLAPSE that loses
> the race now fails with -EINVAL, like one that starts after the chattr.
> 
> This has low urgency, as chattr +j requires CAP_SYS_RESOURCE.
> 
> Fixes: 8a088263a097 ("mm/huge_memory: remove READ_ONLY_THP_FOR_FS from file_thp_enabled()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: rework code; adjust comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

reproduced the warn, stopped short of the SIGBUS but looks straight
forward either way

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

