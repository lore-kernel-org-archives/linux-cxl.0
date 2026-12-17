Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493513;
	b=4W82teAcNlWtBPLX5+bh13fpqHQ1QJ/sSlWFqJwijBoGf+03VwGc/lWVLuJAwvcIYylQ
	 VgUp0vWvhsiimg11VoBRsdTdzlY9pID+w5V5/ARYcg9KOa9ox18QlhPoreayXqPB6zoL9
	 o7a4ZPPLrJQzCx7x/7JaGeP/zTUQdUPwTQvrKHq4VIAK+HVj0Nay5nqxgofIgx8oT0O7a
	 i1RPVc0p3Akhe1NUsgI4fSYpk5e+w48XrEkqEoe0f9ahYEegR44MmgbLiR3DGdrgeaenC
	 ZU+ujXY6N4Udh6OVrVNiC8ocsJP/XjDhioS02u86Ux5eep2uPjoCQE04Yn1So6mR/Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493513;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=PMi8rlMaudW3c0RKKEC9k6Rw9nT4kwu8YeBl/W9Mu74=;
	b=d65tMneTdCwhQJBvpvvkfxIpOq7QSf1lZ/hkKKuPRiogXgkXaMEhkdNVr3YRMf679CHf
	 NeaAA17gLmEpGaGbklLtQPttTCHXWUsNa/Hkd6joMrJ7ZaL+hvPRTJeqYDLD2zP/JGZrf
	 vLmJX8Ze4hLSaBBG4GIsX3BgPg+ZZWRcLWb921TdpJ1m2fsgO7ZO70MWJgWH6vzLf+noG
	 H6elqOT5WnFyIaSogwGMiKNynwhhbzgqo5z1IASVHkphh6a/bWe2sta1S2wI0MtLH5pj3
	 yyB22dzEVxwBb3LSA0Vvnegsy99ijZW/Q1KCbTJmRacur4a61gUm6aFkhn5tQN/52xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6yP5F0x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFD8606A32F;
	Thu, 17 Dec 2026 07:45:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6yP5F0x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 634161F00936;
	Thu, 17 Dec 2026 07:44:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493513;
	bh=PMi8rlMaudW3c0RKKEC9k6Rw9nT4kwu8YeBl/W9Mu74=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=O6yP5F0xma8OMpzAnACU3slr4PAwoHMVBQFRovtCWDK+gh/s1fidgQafvJe2VIku0
	 3CR17bga8YmfW8mMR2Xh80t5xZ8ZcBDVufIDoFdayTgcU+hSm0ybKFD+G2SgsFo+RC
	 Wi8djSwk/yC1JeA0bHbB8hPDAUIs0qNkf/teoxRJzElDwHUppwz/hqortz0mrwHaYh
	 cSYC8KFhPq/SkfwMYJ0dFQC/zayHB0IsS6ERt9/GTwyY6SSeNk6aGnc3DkHPCC+nID
	 T8100SOt5HxjLQ1O2b8HGFsiIDx1vYxMeAMbp6DrYbwwNDQJXALCgUerUdFHT0op5O
	 Bdl38MSOjbRJQ==
Message-ID: <9a09d2a3-180e-4163-9f96-f255089feb93@kernel.org>
Date: Thu, 17 Dec 2026 08:44:52 +0100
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
Subject: Re: [PATCH 10/28] mm/gup: don't follow special PMDs and PUDs
To: sashiko-reviews@lists.linux.dev, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Balbir Singh
 <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>,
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
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-10-294d43c772ab@kernel.org>
 <sashiko-outbox-274702@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <sashiko-outbox-274702@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 08:38, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/gup: follow_huge_pud()/pmd() leave page_mask unset on
>   -EEXIST
> --
> 
> commit 3d974c35cc6e540dfddc49433f22d2abdffc3cbc
> Author: David Hildenbrand (Arm) <david@kernel.org>
> 
> mm/gup: don't follow special PMDs and PUDs
> 
> This commit updates follow_huge_pud() and follow_huge_pmd() to look up
> normal pages via vm_normal_page_pud() and vm_normal_page_pmd(), returning
> -EFAULT on FOLL_DUMP or -EEXIST for special entries other than the huge
> zero folio.
> 
>> diff --git a/mm/gup.c b/mm/gup.c
>> index 00e61a5aebcf7..86a9447d3ca91 100644
>> --- a/mm/gup.c
>> +++ b/mm/gup.c
>> @@ -746,10 +746,14 @@ static struct page *follow_huge_pud(struct vm_area_struct *vma,
>>  
>>  	assert_spin_locked(pud_lockptr(mm, pudp));
>>  
>> +	page = vm_normal_page_pud(vma, addr, pud);
>>  	if ((flags & FOLL_WRITE) &&
>> -	    !can_follow_write_pud(pud, pfn_to_page(pfn), vma, flags))
>> +	    !can_follow_write_pud(pud, page, vma, flags))
>>  		return NULL;
>>  
>> +	if (!page)
>> +		return ERR_PTR((flags & FOLL_DUMP) ? -EFAULT : -EEXIST);
>> +
>>  	pfn += (addr & ~PUD_MASK) >> PAGE_SHIFT;
>>  	page = pfn_to_page(pfn);
>>  	folio = page_folio(page);
>> @@ -797,16 +801,20 @@ static struct page *follow_huge_pmd(struct vm_area_struct *vma,
>>  
>>  	assert_spin_locked(pmd_lockptr(mm, pmd));
>>  
>> -	page = pmd_page(pmdval);
>> -	folio = page_folio(page);
>> -
>> +	page = vm_normal_page_pmd(vma, addr, pmdval);
>>  	if ((flags & FOLL_WRITE) &&
>>  	    !can_follow_write_pmd(pmdval, page, vma, flags))
>>  		return NULL;
>>  
>> -	/* Avoid dumping huge zero page */
>> -	if ((flags & FOLL_DUMP) && is_huge_zero_pmd(pmdval))
>> -		return ERR_PTR(-EFAULT);
>> +	if (!page) {
>> +		/* Avoid dumping the huge zero folio. */
>> +		if (flags & FOLL_DUMP)
>> +			return ERR_PTR(-EFAULT);
>> +		if (!is_huge_zero_pmd(pmdval))
>> +			return ERR_PTR(-EEXIST);
>> +		page = pmd_page(pmdval);
>> +	}
> 
> [Severity: Medium]
> Should follow_huge_pud() and follow_huge_pmd() still set *page_mask before
> returning ERR_PTR(-EEXIST)?
> 
> In __get_user_pages(), when pages is NULL (for example during MAP_POPULATE
> on a VM_MIXEDMAP mapping such as /dev/mshv_vtl_low), an -EEXIST return
> falls through to next_page and advances start using page_mask.
> 
> Because follow_page_mask() initializes *page_mask to 0, leaving it unset
> forces __get_user_pages() to step one page at a time across the entire huge
> entry, repeating the page-table walk and page-table lock acquisition
> 262,144 times per 1 GiB PUD or 512 times per 2 MiB PMD on x86_64.
> 
> Setting *page_mask to HPAGE_PUD_NR - 1 or HPAGE_PMD_NR - 1 before returning
> -EEXIST restores huge-page stepping while leaving callers with pages != NULL
> unaffected.

It's hard for me to see why we care about optimizing some corner case. Can
always be done alter, if we really care.

(but all of this is getting reworked by Rik soon either way I think)

-- 
Cheers,

David
