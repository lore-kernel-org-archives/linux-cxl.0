Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527991;
	b=sHM8UZU6ivaFnmBkRUwbLTHYN7kyuFQJxS043tgyRkppHJdZypPLprKOJOmd0Jir1s6P
	 BNozEnN2Wqyx7oZP+IULCP38hvo9AcKZ5IjeSSBtxNTOjTxGDExeknC3utTbud5fXDGeu
	 5FMfpcKD6OrYTw1NmLfpl8bivkU2cPTX6EmAsilSv1VMhuomI0M21jeCw3dJo7I1uZdfV
	 2zSNzhVL0RJpv4l1FqeauVq571qYK790pPMzoTaaLHwSGpLaRmXiNTyzEVLqaicw5cJU6
	 GdkHTOYIOITvRA18jDao4+psLle0F9bUVPs+92+8fEgL7X6do+WRfaC/mepLUpsLoRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527991;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=s1l/VJuQWdNo7ld2aF/MKPnlZ8YxhGIQ6UKfewgeAVQ=;
	b=RaZIx3/9s2f16GD6m9N2M1ggBpU4YEL2409zRkzCFa74vSHkCfQBCM3ZvJ4YPBUWy8Ww
	 /9QEG1mMgHP17E9IByyyOCjko1P0PRMAw0e+eBzGv0oe+LVEkKU0G1jGnk9eRe47YPkoW
	 mcnO6TFmQziga6anJ1gfky+p+iJMKFG1RTcIT83MKhns7GCwLewy9nEd1dIL2yXmZ0DZ9
	 Df4MPgUCC1Vxr7QgpOw7zh3oB5A6Pyrop6sQ9oe///CbPp69da+LwL9e+rl6vjcgAo6Uh
	 mB5k7KKo/BNNghpeYj4gzZU+90Gmbq89/msxxrWxLuula6MvsPXQE+2mNN9pN5zVMig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=k+WWSMZt;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 40071606A31D;
	Thu, 17 Dec 2026 17:19:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40071606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=k+WWSMZt
Received: from [192.168.1.70] (unknown [52.172.102.187])
	by linux.microsoft.com (Postfix) with ESMTPSA id 7120320B716C;
	Thu, 17 Dec 2026 09:19:32 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 7120320B716C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797527989;
	bh=s1l/VJuQWdNo7ld2aF/MKPnlZ8YxhGIQ6UKfewgeAVQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=k+WWSMZtVOWRrBNcyl9Jsc/72dXu/3cFMt1/Uc1AdMHlmzt21Drtwf4kppcbCAZgH
	 0E+NsBmeOkMAqKjIGgidOG4+22usxizxyrhqqirLe3CA0QXjQuCOUk2ErUUAFftBwQ
	 txeutTokWR3YsMoUrpEAgfWJka80A8QJNVlBoM4w=
Message-ID: <898a81ae-ef7e-4111-977a-557c8aa459fd@linux.microsoft.com>
Date: Thu, 17 Dec 2026 22:49:29 +0530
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
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-10-294d43c772ab@kernel.org>
Content-Language: en-US
From: Naman Jain <namjain@linux.microsoft.com>
In-Reply-To: <20261216-fixes_core_4-v1-10-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/17/2026 1:33 AM, David Hildenbrand (Arm) wrote:
> follow_huge_pmd() and follow_huge_pud() are so far not aware of special
> mappings that don't map a normal folio; they only handle the huge zero
> folio correctly. vmf_insert_pfn_pmd() and vmf_insert_pfn_pud() can
> install such special mappings.
> 
> GUP-fast rejects such entries (special PTE/PMD/PUD bit set), but ordinary
> GUP only rejects VM_PFNMAP, not VM_MIXEDMAP.
> 
> With VM_MIXEDMAP, as used by /dev/mshv_vtl_low with large PMD/PUD,
> GUP can end up grabbing a reference on whatever pfn_to_page() returns.
> If the PFN has no memmap, we can crash. Otherwise, we might grab
> references on free or frozen folios. If the PMD/PUD spans multiple
> folios, we take all references on the first folio, but unpinning drops
> references of the other folios: we leak references on the first folio
> and underflow the refcounts of the others.
> 
> Let's fix it by using vm_normal_page_pmd() and vm_normal_page_pud(), and
> handling special entries just like follow_page_pte(): fail with -EFAULT
> for FOLL_DUMP, keep allowing the huge zero folio, and return -EEXIST
> otherwise.
> 
> This has medium urgency, as it can corrupt folio refcounts, but only
> privileged user space on OpenHCL can trigger it through
> /dev/mshv_vtl_low.
> 
> Fixes: 7bfe3b8ea6e3 ("Drivers: hv: Introduce mshv_vtl driver")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>   mm/gup.c | 22 +++++++++++++++-------
>   1 file changed, 15 insertions(+), 7 deletions(-)
> 

LGTM.

Reviewed-by: Naman Jain <namjain@linux.microsoft.com>

Regards,
Naman
