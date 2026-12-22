Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797910912;
	b=CSrVi7DIOdeTiZyEvIDO4LeqL8nK2qV0n4PfRpIEUV0regvxdMKuObvLubQrep+FbObw
	 MJ2nmJMSapOYTr/LmtOy0sTnxpKe+3GK2KpO/rZnad8GuDNT17Au8QUnzhY8gSC6waZka
	 0DWm7hyY2O20Y+6FrByqx52dNylQB5iWRM23H2WSZQFv/ccmGsNt5J3h6aZJ7tjIEgQ4C
	 Dv6kazdenrZelpmFPvjU80Y+u+qVSdSR66atLldbnfqbSEVvX0AoiAugY1RrOuDs7QWJJ
	 PoFm063C+yrkeczqU0po2QpBGX2TzcEye/mwCxcW3HMzkYwrSPmwVug3ms1GUTGeFTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910912;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=WRkzaLKZ5JlOBzT+vtkm1FPT4Tx9Is1TCZTuly+hNS8=;
	b=IqQkfO7HS16N5Sqg28OC5tQl0zyTir0H396UrOS3SIl8sWSImK3sP2GxIzaNQXR6WEh/
	 6Bu5cKTPpnxK26uET609C01ohHXHlXer6Xb7FGbFhOk25pg26X3Bt1zZCnLYhiBOQ4jaY
	 1TyoUTEP9Nk28USbKaE+asLSiKXU8wriUBe0B/h3+rW/NiIwHhNu8JO9emvQXqlxXdJva
	 5vU3n6N+e3GtSVx+TTteBaSKZRyaSo3z+5CUgyA3zziLNJOJ7PUxa89AoJUIpWT0zgEGO
	 WQy4wc01gX5IvdDh9HZpTsfSDDMzMdH9/XsJZ34oychuKNLG31bbW+NJBnOkWSV/fWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=FY7HFZa9;
	arc=none smtp.remote-ip=115.124.30.100
Received: from out30-100.freemail.mail.aliyun.com (out30-100.freemail.mail.aliyun.com [115.124.30.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2112F606A333;
	Tue, 22 Dec 2026 03:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2112F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=FY7HFZa9
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797910901; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=WRkzaLKZ5JlOBzT+vtkm1FPT4Tx9Is1TCZTuly+hNS8=;
	b=FY7HFZa9RsOyYWiFtgTib8galYz+guTpBtyz3F64VFaNoyq4v/xfKpKG4qzTcb4vVsVGJdBWluMEhBMcPLqZTZHJQjpMH1F86kM+NU88k1o39ZYkG+kX4e0S9s63xL57ZSvYu67/fjbSsGBGfbjxcJEJSIEWd3tOojHmlBP6/Gg=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R211e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037045043;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=61;SR=0;TI=SMTPD_---0XI1BfRY_1797910893;
Received: from 30.74.144.130(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XI1BfRY_1797910893 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 11:41:37 +0800
Message-ID: <38eb1d93-012e-46f6-9cc2-fb2d40dec7e6@linux.alibaba.com>
Date: Tue, 22 Dec 2026 11:41:32 +0800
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
 Gerd Hoffmann <kraxel@redhat.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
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
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261216-fixes_core_4-v1-14-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/17/26 4:03 AM, David Hildenbrand (Arm) wrote:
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
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

LGTM.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
