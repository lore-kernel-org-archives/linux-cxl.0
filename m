Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119999;
	b=B7yj9B1nds636t0SWajfjJ7mQXlA36Po7Iwr/4caWTOT99JrkBQDeujBv8q75Z7u7zip
	 zh3VegbRsfxE/8qk9x1iyUwQS7HBOUsgcitDOZwcIz2IXJBQ++msgV/Pnmru2izLI4GLD
	 Tn76fFCUsskysilnaQb2muQl0qSipH2enMSiDG1ZuNbEwCSuYbIa2Slvk7zfuDLtX9IVB
	 w66PBIiP3ddT3cWwxbj2FyZsLKEhssvFIojG79TP0EUp4iIRIJakBkprgfsI3cVAJVYnk
	 qOXsC4QhgJ/FqJdeG1JhneUhQuACNAEXIBJp4vkUdxhe9zKvIISiGgNb30r4ZIr30oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119999;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=SzAmbG7b9dhqdHXq4GwoNso0Q0PmFhbUTUMiBQoVx+k=;
	b=MEue/jn//WCSNJdipb3KxlqaAZ3PqD0ny+3FjkrDyihVjazzV5oEJnGYGNSlTMxNjHWN
	 ZT7SAxwAzC+nkoqiG5+OAseT3xvhqxR15rH8rsflyC7e7lOd6CDqA0srwYajaIG6WSb9l
	 jvYPxfvXxtRv273g9E5OzyJn9HQBv+GxszscHfpPFFDbgjldVhvFogbgfpg5iarCN4YcS
	 dM8A4SQdFsdm8rVqcMLUb2qtjiXktXc4O+dSFm1KBQgzbbErHW/j0hhxnTiv+rLVTHpSh
	 3GxkMYh61QnR68nOPSYIX8syTMsicmOR+mJ8ubsETiOTOrlAALtIV1x6EP9I+qFesbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DEFPACDg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55328606A31A;
	Thu, 24 Dec 2026 13:46:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DEFPACDg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CC141F000D9;
	Thu, 24 Dec 2026 13:46:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798119999;
	bh=SzAmbG7b9dhqdHXq4GwoNso0Q0PmFhbUTUMiBQoVx+k=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=DEFPACDgeEpqaptscXM0ty1dlTeK4RimfMU/D0T5JZSGV5wkHSIH/VWLvTu0W8dpV
	 a+pFFXhzIK6PRgerRUtLdqAQ8uxyadzVF56QynW2gau4JElncdNcS+Gst2EUT4ROJs
	 DTwuGaoKG2MKcenPZ/lYj11EQGcdyJoct3Qb0mxS1dEzA2s9MZtPrdhxtxdqrF7UxP
	 xDMUC+NO6xrgiqK28PfXH6bbcihyraMde8j7AW5XARuzld6dOUGARni0asiboQHHkO
	 cJR3AtvIqZsE0li2fybgxC778oD6ZpwPwLOxNg2kJ1CnufdPyC5y4NAcHbzYuERz/5
	 TENPHouaZrCuQ==
Message-ID: <c40b4150-b50f-46b4-ae7a-eaca0110abc7@kernel.org>
Date: Thu, 24 Dec 2026 14:46:32 +0100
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
Subject: Re: [PATCH] mm/memory_hotplug: handle hwpoisoned large folios in
 do_migrate_range()
To: Ziheng Zhang <zyhengzhang@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>, Oscar Salvador <osalvador@suse.de>
Cc: Zi Yan <ziy@nvidia.com>, Jinjiang Tu <tujinjiang@huawei.com>,
 Miaohe Lin <linmiaohe@huawei.com>, linux-mm@kvack.org,
 linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org,
 Ziheng Zhang <zyhengzhang@tencent.com>
References: <20261224110420.1256975-1-zyhengzhang@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261224110420.1256975-1-zyhengzhang@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/24/26 12:04, Ziheng Zhang wrote:
> From: Ziheng Zhang <zyhengzhang@tencent.com>
> 
> Commit 397f6d14f9c3 ("mm/memory_hotplug: fix hwpoisoned large folio
> handling in do_migrate_range()") avoided passing large non-hugetlb
> folios to unmap_poisoned_folio() by skipping them. When memory_failure()
> cannot split a large folio to order-0, it exits at MF_MSG_UNSPLIT_THP
> with PG_has_hwpoisoned and PG_lru still set. A later offline_pages()
> then loops forever on the same PFN because scan_movable_pages() keeps
> picking it up via PageLRU() and do_migrate_range() skips it. This is
> easy to hit with a THP that was transiently pinned (e.g., via vmsplice)
> during memory_failure(), or with a large block size filesystem like XFS
> where mapping_min_folio_order() > 0 prevents splitting to order-0 even
> without pins.
> 
> For pure anonymous large folios, try-lock and split to order-0 with
> split_folio() as suggested in [1]. On the next pass, healthy subpages
> migrate and the poisoned subpage goes through the existing order-0
> hwpoison path, leaving no page-table mappings or cache references. Check
> folio_expected_ref_count() + 1 first so a transient pin retries without
> repeatedly unmapping and remapping the folio in
> __folio_freeze_split_anon().
> 
> For file-backed or swapcache large folios, log the folio and return
> -EBUSY instead of spinning. Folios with min_order_for_split() > 0 cannot
> be split to order-0, and even when min_order_for_split() == 0,
> memory_failure() returned before removing the folio from the page or
> swap cache (shmem and dirty swapcache keep poisoned folios cached via
> MF_DELAYED anyway). Splitting them here would leave a poisoned order-0
> folio in the cache while offline skips it, allowing
> remove_pfn_range_from_zone() or memory removal to poison or free a live
> struct page. Pre-existing order-0 MF_DELAYED folios (such as order-0
> shmem) have the same cache-lifetime issue, which is out of scope here.
> 
> That earlier commit avoided aborting offlining so a concurrent
> memory_failure() would not fail an offline. Because memory_failure()
> sets PG_has_hwpoisoned before taking folio_lock(), do_migrate_range()
> can still win folio_trylock() on a file-backed or swapcache folio in
> that window and return -EBUSY once; retrying the offline succeeds. Once
> a folio has actually exited at MF_MSG_UNSPLIT_THP, failing with -EBUSY
> avoids hanging sysfs offline, ACPI hot-remove, or virtio-mem unplug, and
> offlining works again after the file is truncated or unlinked.
> 
> Fixes: 397f6d14f9c3 ("mm/memory_hotplug: fix hwpoisoned large folio handling in do_migrate_range()")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/linux-mm/8c9719f0-c072-40bb-b7f6-6f2cc41a31dc@redhat.com/ [1]
> Signed-off-by: Ziheng Zhang <zyhengzhang@tencent.com>
> ---
> Tested on next-20261221 (LOCKDEP + DEBUG_VM) in QEMU: unpinned anon THP
> splits and offlines; transiently pinned anon THP retries without split
> churn and offlines once unpinned; XFS 16K LBS and tmpfs huge=always both
> return -EBUSY while cached (tmpfs pread returns -EIO) and tmpfs offlines
> after unlink.
> 
> Disclosure: An LLM coding assistant helped analyze the code paths and
> draft the patch/changelog. All code changes and patch details were
> reviewed and verified by the author.

Take a look at your (LLM's) do_migrate_range() changes and how they create a
schloppy mess. No thanks.

In any case, this is not urgent and will be ignored:

https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org

-- 
Cheers,

David
