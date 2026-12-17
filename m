Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493903;
	b=bDSal8SSPQvIFA/IgF6FJZZNMGze2m+350zY9U2OCxvV51PN3PCYFWZeSuEpBwu0ve4k
	 jWvPxnTB6fjUppf2BcP4Hpy7pGfBKbR+BQKtIvOc57WASqRF9J2YklcrJgWL9vXcDUfpZ
	 P/fIm/VebbVGGtyUGMnGTBtPerhXjO5J7+Fo6tVsDfO4vdd/Pq67mbFUHEYFNA5F6Kn2t
	 TI8MuaW/BsqBxEeMlLHAsnf6RmP0at4/0RGK9kdshXDDJ+NncHrn9iGC6XSmkH+Hyz047
	 BkIzJSPaboOrgN45IAZp/eZ+CdClbfHfX1IiYyt16fDBEDOcdEDWMXbuFEFU+gwOVHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493903;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=wb3+GiF2+1qMcgdAqve6BUpdPuSuOKQoi8+FnukREQQ=;
	b=c9elxMiIJD+fsEKfYFCFyuYGMKvhezHDcpcQnxxDmPpi6HKx8cAjbFkwQzQNxGFMv1HC
	 UzQDAquk0DgF23J03JfCr/BZMarvfyoI8SEkKaSOHI0NrccTxVQIWjFitF5yzec63Akdh
	 8HjIOfVUL5P2UohkqkGOi+gOSchUDUQSf63L54qqv3D3YOo+WBvblh5XVxOBsL+lvKklc
	 nofTZC3KlCGRD1y9e0T3w/ByVYcOOrdk3kLBzgu3wlpqNFRlI65Ynf1FIVdR7WaDuwX5U
	 /NbcLoWqcMo/CCZ614jqir1lVoFwqCVcLhv0sN7Y1EiAP23lJHK92hg3sviHzglBa9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qrv7prsW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6D71606A329;
	Thu, 17 Dec 2026 07:51:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qrv7prsW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B65161F00936;
	Thu, 17 Dec 2026 07:51:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493903;
	bh=wb3+GiF2+1qMcgdAqve6BUpdPuSuOKQoi8+FnukREQQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Qrv7prsWJPvTJA9RAX6qhTFGhZFKwJP4PNxKYfNiDN4o3Ikk6se0IIsFpAcawTcYH
	 YWLHSmkPPsKwu4Cqb6q1sv1LjhPCBe2gUTOxIfSteEXB2UAo6vQGosZzL3mUUm+0lk
	 Hs6OIssPoRBtoLiNvohjji9YJSYPWyKVUmG2XvbPC/85LQbYIOb1+NeNYfm+7ueSKy
	 Tj+16vN6KGTUMMOQdunYWgWd+3QJBc2aarYn1/k6UrwpyXKiqZ2ux0vi6gIk9EKc5C
	 0vOA1WrebNfgB2ichOGV+QSREABqLDZDhHPPKN3e11HehGTmkyJnhhqx+iOydTD6V4
	 q8ApA5YFFFvSA==
Message-ID: <887ede06-ae72-48aa-9928-7e9b0287093c@kernel.org>
Date: Thu, 17 Dec 2026 08:51:16 +0100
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
Subject: Re: [PATCH 16/28] mm/huge_memory: read i_size after unmap in file
 splits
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
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 Chris Mason <mason@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-16-294d43c772ab@kernel.org>
 <sashiko-outbox-274708@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <sashiko-outbox-274708@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 08:39, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: __folio_freeze_split_file() freezes folio before
>   acquiring xa_lock
> --
> 
> commit 87742be97cdec0982a7a293620d842cb7d93906f
> Author: Chris Mason <mason@kernel.org>
> 
> mm/huge_memory: read i_size after unmap in file splits
> 
> This commit moves i_size_read() after unmap_folio() and folio_ref_freeze()
> in __folio_freeze_split_file() so that EOF trimming cannot drop pages
> written after an ftruncate() growth.
> 
>> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
>> index 49660d86b7df2..cd79003e8e7b8 100644
>> --- a/mm/huge_memory.c
>> +++ b/mm/huge_memory.c
>> @@ -4340,33 +4340,41 @@ static int __folio_freeze_split_file(struct folio *folio,
>>  	/* Currently device private folios can only back anonymous memory. */
>>  	VM_WARN_ON_ONCE_FOLIO(folio_is_device_private(folio), folio);
>>  
>> +	ret = unmap_folio(folio);
>> +	if (ret)
>> +		goto fail_mmap_unlock;
>> +
>> +	/*
>> +	 * Page cache lookups spin on a frozen folio, so we must not get
>> +	 * preempted while the folio is frozen. Disable IRQs, which the
>> +	 * i_pages lock below keeps disabled until we unfreeze the folio.
>> +	 */
>> +	local_irq_disable();
>> +
>> +	if (!folio_ref_freeze(folio, old_nr_pages + 1)) {
>> +		local_irq_enable();
>> +		ret = -EAGAIN;
>> +		goto fail_mmap_unlock;
>> +	}
>> +
>>  	/*
>> -	 * The loop below may need to trim off pages beyond
>> -	 * EOF: but on 32-bit, i_size_read() takes an irq-unsafe
>> -	 * seqlock, which cannot be nested inside the page tree lock.
>> -	 * So note end now: i_size itself may be changed at any moment,
>> -	 * but folio lock is good enough to serialize the trimming.
>> +	 * Read i_size only once nobody can write to the folio anymore, as
>> +	 * i_size can grow without the folio lock (e.g., shmem). On 32-bit,
>> +	 * i_size_read() cannot nest inside the i_pages lock, so read it
>> +	 * before taking the i_pages lock.
>>  	 */
>>  	end = DIV_ROUND_UP(i_size_read(mapping->host), PAGE_SIZE);
>>  	if (shmem_mapping(mapping))
>>  		end = shmem_fallocend(mapping->host, end);
>>  
>> -	ret = unmap_folio(folio);
>> -	if (ret)
>> -		goto fail_mmap_unlock;
>> -
>> -	xas_lock_irq(&xas);
>> +	xas_lock(&xas);
> 
> [Severity: Medium]
> Can freezing the folio before taking xas_lock(&xas) cause lockless
> page-cache lookups to spin while splitters queue on
> mapping->i_pages.xa_lock?

We indeed want to minimze the time we freeze folios. Let me see if we can
improve that without making the code a mess.

-- 
Cheers,

David
