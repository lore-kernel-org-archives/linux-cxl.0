Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797488155;
	b=rDPFi2+3ELmzgxGCMCLEXv57wq3UlHN4Y8YepjqzLTy0PAExAs1uJxf7CrRSRfoZ9/1e
	 rvy7JM/arySW9FnCMguVPvCbAvKHdc8H6cyR4dAUzyKBzZe1GVvy4fWXvN68/PoqIVT6Q
	 qqJPKkhmdpix04+++mB0FzupJYpYZhaid7SM/JJ4lFsgbtinhJzW/i3cRtQtRiFNi884o
	 DFcT4JOduLSbJ8/kdLigYpymiBaqmeET4KqHRF7JA6E6C2RbieqJAib5vQpEjuOQT1o1J
	 lTt6ZBRIie0GmYUhpE2HS3tRR7pZjMDrQcxnTaHdhhnBro8JoTYTzul4dQCREiYgbmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=aSsf/TJgnVhF7JWcZUTbT/InUKaNiTQ5Lj2h2NZr0KM=;
	b=hO63a+XL/VfFuR7oonNpVqZ8eIdph7dkuNJalmwug1RuON4uqAM3FEQe8YMUqyUl+nF9
	 4+7qeok2fKZzkVf7qY5tsfsriklGLY3FxTdwCGe+siOAnuxIzwLNVkbTkiZT7SqwUkcpG
	 x+PHOG11xyeGgmTL6TM/MUaG20q3flXEl5ZAymJmsbZNxLpjiKyl304mU4IoBipCbJIhQ
	 Hn9hObmVyfeKjiwK9pFXveorEaN+s+ECgguueFmA1eJCFUUiMgyCq4sQz/qbH/Fqu42Yw
	 CLGWWuiTODVw6Jr+cZYdNZrIZMpKzhK2gXCpNUO64Ao91kyz9I5gEI80EBHTFw5Crrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=MVyyWg+j;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D19606A322
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 06:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62D19606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=MVyyWg+j
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-923f3cc84f5so2377656d6.2
        for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 22:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797488154; x=1798092954; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aSsf/TJgnVhF7JWcZUTbT/InUKaNiTQ5Lj2h2NZr0KM=;
        b=MVyyWg+jcboA0qV+k1WhsJRTFqAhwANPiz/2eYGb9SZ+BGlAVNSCh1u5BKwPwkT97W
         ysKSOT/pJUEEhNPG0vIWutMF7p+DuognbiOI5w97r2L/3tT4lYxZbGNQ6chobMSm0jdr
         33lrqRt3/hznwdxqLYSLMzTa/psZUYBBRDy7DNyD9I0x0s24bVeSK7PApUOkb+Moqcw/
         mZcQZgmhVEv3mV9AcVhjlfTNL+NX6aR4d93JsGq4FKCnTaTFxITT/qKkOhh4KPmJ7/NB
         bSZiTzgGTnKMwpkW8iOGxBazlDvgi9zVnpDkBo6P+R+vZ98GAsZS5GEg0rekCVEvq+Mh
         78Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797488154; x=1798092954;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aSsf/TJgnVhF7JWcZUTbT/InUKaNiTQ5Lj2h2NZr0KM=;
        b=QTuiAL/EXnRxKI/oh7j0LVYpVIeIxoefvGPUcbjpGmwOfB8O+MKHjWve7wZMOZHwJs
         pu+gCWNU/9+iInUgf14BF70xmnXK/gNLgXszTH+P05kv3KVB0cGlEEP/yLvlHZbJ1r79
         uCMCcr2BzMDEqormmoiLmtNckTI+yFETYyxWoxvFZ9sljUYHu4TIoePP6pl3XALTii9c
         6TfkVEHHBbSeWvpefIHO8KiIRlX61FIt5M1SLtvhRf2HSgXWwyGI43cSpUCNRW0Lt2aP
         f58IlOxqhvoOk+H6Y5AumzDJwGw2fWoqZemgBk3SHmI6fRBPJ8XS0mT+YtusJTN5yu0C
         GMtw==
X-Forwarded-Encrypted: i=1; AL+hErGzeJOOITki4YA0rTtEFPWC2ytLAfHB29I1X17gKE/peqSdHTBq4bsagxfJgloCela2HSNHZFWHS08=@vger.kernel.org
X-Gm-Message-State: AB4q+uFd4dckgDaf/mQgcVKi+a9pVXU/NfkKgYg17Hy6ItSA+WyseG0k
	ovLkD3JQ0Dy4RLJfQX5NPn95I/IQoOE8d6Kynxy9nb9vMQQscQ1pkp7Tw+JvPzMfzAo=
X-Gm-Gg: AZFdTZeoa/FIH0XbRhOFUNqLLGZ8xFUeUYufAfB+qcRgUvlpzuCoXqfKHZzVyeuaCa1
	fuxKAKIyTfOW2JHh3jAdMZzAWXjy++ttR0BjuHXPWiIhUPHBnSSxqhcXCrg+f5hen4KxnvEu2u/
	/y8w9+Ao67BEQqCyEuh4TjSwV0dAg6HhIJfddfixDsMzYSM7maVD62C2kLikMnvrwobk3h09H/y
	VLbR1qnJKAZVZg5KbVSIhtzP4rL89xOrDuSEaNgeySiRh7bzJCPD/5ZyiM7dLtb8Tetf6hV/Go3
	TbfFd9dOsq1u0dtShjRI4Qb2kLm/lBNojYpBv/tVf7yFKqiQ5H/B0V2GQ6EDiZO/skMXF2wlqjc
	SNXe0J+IdiCoRjKyNqpiB9S04R00Ne+SQTs+mc+oSQw4WET+4QCJ0O1KbVuqm9ASk9hH++9znwD
	gr6NQCLwbjz5JpX+/9Jcqk//4nX/1+iLmmL+rTd5WH8hBwA2oSS0hEhaxGlTr/Gb4j8QV/bdxeU
	MZxdS941nOcQMDeYY6xPnB8vF6jwqOUhn4uhKwEIi8EFqfrYxqalCTppq+/2zZeBs3iQRm0ySXX
	WTlGfgINA6GQVdQdqinh9gp4Mso6fQmGoLEjjAdhMMYPqKuIACPdUrwMO7KcGjdyGDcGOlbLWva
	7rM3DJJDoyz1DabVBMs2bkzdd9pQ=
X-Received: by 2002:ad4:576c:0:b0:921:7815:2632 with SMTP id 6a1803df08f44-924533bbf82mr15180136d6.57.1797488153333;
        Wed, 16 Dec 2026 22:15:53 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92455fd410csm1810426d6.24.2026.12.16.22.15.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:15:52 -0800 (PST)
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
Subject: Re: [PATCH 25/28] mm/pagewalk: only walk PTE tables we observed
 without a VMA
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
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
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-25-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-25-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 01:15:51 -0500
Message-Id: <179748815160.2329398.14679420506482638529.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> Without a VMA, walk_pmd_range() reads the PMD multiple times to check
> whether it points to a page table, and walk_pte_range() then reads it
> again to walk that page table.
> 
> However, ptdump only excludes page table freeing, not vmalloc clearing a
> huge PMD and installing a new one. So the PMD can turn from none into a
> huge mapping in between, and we walk the huge mapping, such as an
> ioremap'ed PCI BAR, as a PTE table.
> 
> Let's fix it by reading the PMD only once when walking kernel page
> tables, and retrying if it does not point to a page table, like
> pte_offset_map() does.
> 
> This has low urgency, as it requires ptdump racing with vunmap and vmap
> of huge mappings. No need to CC stable.
> 
> Fixes: 488ae6a2b933 ("mm: pagewalk: allow walking without vma")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

one question below, though i don't think it makes a difference

Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

> +		if (walk->mm == &init_mm || addr >= TASK_SIZE) {
> +			/* The PMD might change concurrently: read it once. */
> +			pmd_t pmdval = pmdp_get(pmd);
> +

I think there's a preference for pmdp_get_lockless() here isn't there?

silly things like x86 PAE will tear the read, but also I'd like to
forget about x86 PAE some day bleugh... some day.

-- 
Gregory Price (Meta) <gourry@gourry.net>
