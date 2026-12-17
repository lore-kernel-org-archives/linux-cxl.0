Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485482;
	b=KM2pz5nfnQZjTB6RMO0GJVGG1S2ju/5ywmRXwMT4/etDg2s00q/LxF5Fby6SxD2gGcek
	 YP8jZ7GXhHuLS2/FMae7LPHYIFL/5OUeqP+OnRlK1PIqidpWjatwefPjdKRPQsXn1g6d0
	 diiIbDX5wXwgNomWWPeAeg9oA3b7CbQguzluoEyBBrOYPSWPAooleX9TL5u9LkuihSNP7
	 FKkAsxZB4YBUG+QTkw/xnFdaGi3oJTTv/AtirT+11p8uhMXuSK0iNT3145mjrE0zZ5Qe+
	 yQA/aacAd03Don5j+QPua0ILLhWdplDfY6SYQliklAsYCoL1sfTj0EHP0ZXaIAhEgnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485482;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=FEDR6k+ae8rGiwfLuXTDXlgsoYnXbni2/7rZeTAUw5Y=;
	b=nI797C9XpO9o5qteCK+E2k+nvESdJT6qqcQ8o7vpqsoeFnoE0AmCGy8EqqFWDxG1NZvL
	 IU/mOeNWiQ6LI7EFFVQJIjS0kfQtzUTg99dr9mnYxFUPo/1/lsOJMbp8UrsFZ2ZRBwpIj
	 ayMHndn4EEKQy9EW85Rx+fWFyoBP9jJAfajKGmlS8qHk9vt6ggWm5Q+AUHNT2xoNCJ0Pg
	 IL0xsUtHvsTRidGOlprtlDoDWJqmxDYHcrxNBmRdSp0nvdxNK+CmQLPev+bkV5lhEvwlr
	 7kulLGQzYfj3lRA9Cq8Y7yy0DF0YrKRNy2Scgt6JCSlKmo52zBnguxd5kdaU33rbrcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=I08PE3ch;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 15B8A606A31D;
	Thu, 17 Dec 2026 05:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15B8A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=I08PE3ch
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 704071575;
	Wed, 16 Dec 2026 21:31:17 -0800 (PST)
Received: from [10.164.148.74] (MacBook-Pro-3.blr.arm.com [10.164.148.74])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C174E3F86F;
	Wed, 16 Dec 2026 21:31:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797485480; bh=fa6WhJQnxuDvPxyKLytCbQqUqYC4Bm6OiYPsIbqBbZo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=I08PE3chgmSht5oMMmSNkQOslK8h2+dL+5me6LWXPmwahGDF6gazlyysl87+Sno4d
	 Y68fc0WhKJHTbx4Jnv0I+CXLDDnbrIOAJ6gPgQjPYVa/cop1Iau4hQTk+o41l4tkKv
	 ZM6qXjBtvVs3uTfs0eBh3suX7K5+NrKeLUVejBPY=
Message-ID: <b6e66229-d6f5-42cc-a00c-edcde66a4248@arm.com>
Date: Thu, 17 Dec 2026 11:01:00 +0530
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
Subject: Re: [PATCH 14/28] mm/khugepaged: don't collapse anonymous memory in a
 reaped mm
To: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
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
 Ryan Roberts <ryan.roberts@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>,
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
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 Chris Mason <mason@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-14-294d43c772ab@kernel.org>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <20261216-fixes_core_4-v1-14-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 17/12/26 1:33 am, David Hildenbrand (Arm) wrote:
> We recently taught various places to check for unstable address spaces
> before populating empty page table entries in CoW mappings.
> 
> However, collapse_huge_page() doesn't check MMF_UNSTABLE yet.
> MADV_COLLAPSE can currently collapse in a completely empty PTE table,
> effectively placing a zeroed THP. Consequently, anybody still accessing the
> MM reads zeroes instead of failing.
> 
> Let's fix it by checking vma_may_populate_pgtable() in
> hugepage_vma_revalidate().
> 
> Note that checking under the mmap lock in write mode is sufficient.
> Collapsing file mappings already checks under the PMD table lock in
> do_set_pmd().
> 
> This has low urgency, as the target MM is about to go away anyway. No
> need to CC stable.
> 
> Fixes: 62b98015d988 ("mm: enable khugepaged anonymous collapse on non-writable regions")

So before this, an empty pgtable got writable = false and the region
got skipped. After this, you could collapse an empty pgtable, which
became empty due to reaper zap, and read in zeroes.

Reviewed-by: Dev Jain <dev.jain@arm.com>


> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/khugepaged.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/mm/khugepaged.c b/mm/khugepaged.c
> index 1c9fb79abd627..3a43063077ad5 100644
> --- a/mm/khugepaged.c
> +++ b/mm/khugepaged.c
> @@ -26,6 +26,7 @@
>  #include <linux/pgalloc.h>
>  #include <linux/backing-dev.h>
>  #include <linux/cleanup.h>
> +#include <linux/oom.h>
>  
>  #include <asm/tlb.h>
>  #include "collapse.h"
> @@ -1053,6 +1054,8 @@ static enum scan_result hugepage_vma_revalidate(struct mm_struct *mm, unsigned l
>  	*vmap = vma = find_vma(mm, address);
>  	if (!vma)
>  		return SCAN_VMA_NULL;
> +	if (!vma_may_populate_pgtable(vma))
> +		return SCAN_ANY_PROCESS;
>  
>  	/*
>  	 * We cannot collapse VMA regions that do not span the full PMD. This is
> 

