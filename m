Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595604;
	b=ZJU76Q5nvSkfbBOCvuAc2JOA1TrJcnV+d8C3BQwTZt6YMbB0mggPNphMGwLF6LlEa2p1
	 NyKwl/jXwJmvGBrhelMFL5S5x1xy/PlTC9wQHRSC281NUHABhWF/r/H7jDJzsVVwdr+bx
	 oJAvpLyREMBbUlzgKyZxVKxgYuo9H4Tzntpogu5z+hRxC5MwgCahhIJ25BT7M+dpcy0XE
	 5ii3OC6/CwTvxEycGnuH/iaSJmW3CIWp6lpG35l2Gt7HV9hiGgTDprBOEHgpjoaSXfGz7
	 6QNfDn3X+iEZLy/RTi9AdqxS9K6mM23O6Liu27oEtO+JguQIpLPn7IBJDjlnXliegfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595604;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=/7wxswsyIdLkliCR6GHUuo2pC0+dvr0C8jvDwamrU48=;
	b=uH8J5fVQ87BkoQ0GUL32tAHD4durUEN9xyX+q3O1Aqap5cirkWb3rvkqgerxTAxOyR7i
	 stCU9cRYE6Z+nYqdVAZNf5dLPgSnntDs4JqBw+BmNT8uVm+f/ILS0J6fsEMMQOTIiL6mx
	 gEFbYkU9iJV+BQXaixWxJ8xSUa/aH3PnrcSVOMczmmYeAXIr+J7yqgMZiFZ1fYJElBsNI
	 bWO1mmL1JBKNauEIoJ9iak2tdYmjUqXgNrV24YFBJncHAwAsneufKYUMO8dPisbUOFetr
	 E6gM+CC0XsNmss43zX0WwMdKahvZBfBiPqX6gvswD05Z1dsNZ743lhFXQbu6n0tH9fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K0suvVT2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12575606A32D;
	Fri, 18 Dec 2026 12:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K0suvVT2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 791381F000D9;
	Fri, 18 Dec 2026 12:06:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797595603;
	bh=/7wxswsyIdLkliCR6GHUuo2pC0+dvr0C8jvDwamrU48=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=K0suvVT2xkNMiv2mPpbKpHGac4uXFrMaPE9tDMif8yhaJlPkGyF77xjopCykaCF1R
	 N4bWVS1sbSsGQ8tT7TlU106y1NsVF1b9JD3OlbzvMtJ69AEvYMWj7ZZcEM8n3U3vSq
	 isnJLRbdonifW7BL9XKuKAY0SMIkO8x2ug7KYEKe0X0UZGnk14ZEQGLPlwZ36uc+cO
	 93T/h7tPaVUQzyYYO8dSKF86WmNdA3/bOaEC6gABaWDgf4vJSn9lT6NHASGI3jkYCQ
	 2fObJktS3qnjmeI154FzJRUkzLkWOcQ7rf0aFt+VBK9aaTcL+CjdMpz/Dx5P9LZLPp
	 8iWTQOBKoTYXQ==
Date: Fri, 18 Dec 2026 12:06:26 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, Xu Xin <xu.xin@linux.dev>, 
	Xiaokai Ran <ran.xiaokai@zte.com.cn>, Oscar Salvador <osalvador@suse.de>, 
	Dan Williams <djbw@kernel.org>, Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
	Suren Baghdasaryan <surenb@google.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Hugh Dickins <hughd@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	John Hubbard <jhubbard@nvidia.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Naman Jain <namjain@linux.microsoft.com>, 
	Michael Kelley <mhklinux@outlook.com>, Roman Kisel <romank@linux.microsoft.com>, 
	Dave Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Jens Axboe <axboe@kernel.dk>, 
	David Howells <dhowells@redhat.com>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	Jan Kara <jack@suse.cz>, Muchun Song <muchun.song@linux.dev>, 
	Dave Jiang <dave.jiang@intel.com>, Steven Price <steven.price@arm.com>, 
	Rakie Kim <rakie.kim@sk.com>, Mel Gorman <mgorman@suse.de>, 
	David Rientjes <rientjes@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Wei Yang <richard.weiyang@gmail.com>, 
	linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH 05/28] mm/migrate_device: account KSM zero pages that get
 replaced
Message-ID: <ayUhuVK4JlQ31cbJ@gremlin>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-5-294d43c772ab@kernel.org>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261216-fixes_core_4-v1-5-294d43c772ab@kernel.org>

On Wed, Dec 16, 2026 at 09:03:05PM +0100, David Hildenbrand (Arm) wrote:
> migrate_vma_insert_page() can replace a PTE that maps the shared
> zeropage. If KSM placed that zeropage, we don't decrement the KSM zero
> page counters.
>
> Let's fix it by calling ksm_might_unmap_zero_page(), like other code
> unmapping / replacing such PTEs does.
>
> It's a shame that migrate_device code duplicates core-mm code in broken
> ways ...
>
> This has very low urgency, as only statistics are affected. No need to
> CC stable.
>
> Fixes: e2942062e01d ("ksm: count all zero pages placed by KSM")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/migrate_device.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> index 07bf84f6a8f38..e5841f5a3c39c 100644
> --- a/mm/migrate_device.c
> +++ b/mm/migrate_device.c
> @@ -5,6 +5,7 @@
>   * Originally written by Jérôme Glisse.
>   */
>  #include <linux/export.h>
> +#include <linux/ksm.h>
>  #include <linux/memremap.h>
>  #include <linux/migrate.h>
>  #include <linux/mm.h>
> @@ -1180,6 +1181,7 @@ static void migrate_vma_insert_page(struct migrate_vma *migrate,
>  	if (flush) {
>  		flush_cache_page(vma, addr, pte_pfn(orig_pte));
>  		ptep_clear_flush(vma, addr, ptep);
> +		ksm_might_unmap_zero_page(mm, orig_pte);
>  	}
>  	set_pte_at(mm, addr, ptep, entry);
>  	update_mmu_cache(vma, addr, ptep);
>
> --
> 2.56.1
>

--
Cheers, Lorenzo
