Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596893;
	b=o3Ex7I2+SI5Sb+YJUxhVcFZmo5vgPnqjBSI6QXiEj3SnZgWSBSJGhR/eFMXS/hqCud85
	 DdBoqq+S3mVZsoFCFUh5Btx35Vg5Zxg9Sf8HhgxEFobcwhzz1ZxNc54fg3yqV4kR6+h49
	 xWbSXv7kN5hUr4oPfDCI0zUOHRG6V4vKSuClLZDbwL4/DZ1DEz/70TLEWeCJJ8yC45GIp
	 j7ISOErXvncCRxPhH+sLuONJccna1SWymB0sM0Ui8IZPMl4n2TprvrtAOldnklb3GiEaD
	 s6aMqGSTCbO/jd2rRD9pqa2bK6Z90Smztk0K9MW2084SHA7nXlrvMV7uP1dB0s5wwIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596893;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dan0A+hNuQVSKaZ46+SN96qehRQ7q+4G4hZ/9Kx47/o=;
	b=mpqd56lKBW9RAEJ7NBcZ84GWLupuWRlwkGtGSeuIXNYGySBn7ujGw2xEjx9org8V64/V
	 RfA/ttowqBCLc2PDncgTme5AoU8SznFMa5ZTqc/3H+NQVf2JlerG3Wn9K1i0dLoHXCFg3
	 yqhiAmX2m44SHmFLML4Fmd9BpjdsluG+Xy+KPg9cisVGNX3/q4bfwI4qIwl3ZPhuSf2DL
	 w8oQ3y5QBSWo91e+vyhEQ92l7rHSoyqeI6c8Y2QoQESpQ7yqDQsLcBiYGv/qK0Qh7Qawb
	 /F5kjuEo85prbKt98XxS7lu8tzAT7E+2Ls/ZBljtGsBpz6F5IPRghWLPfObbNXN86AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgcaK7PE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED3F606A32E;
	Fri, 18 Dec 2026 12:28:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgcaK7PE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F36FB1F000E8;
	Fri, 18 Dec 2026 12:27:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797596893;
	bh=dan0A+hNuQVSKaZ46+SN96qehRQ7q+4G4hZ/9Kx47/o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QgcaK7PEdGeT0aGZlyjUBYCK8GI/vc8p4pBRzS51e6DBKvYJgYf5mpq9Z7hT537Sd
	 5Bh4xlpa5IvFKCkiwmcin8s53dEZFm51jvTxEzO3eI3XMxBV9kRPTn9B0BIYntpAMi
	 i01sOXJ86VETfAR2LU8L1MdrjBxWa0M6tp4J/8jiGtRtepTxgDy0dU9oAn2VdrK64G
	 VW3n/f8/d1Y1KyGAawifWIYtRrycC0WrrfgeGojtdrn0/zXcpUmTe02TJ8W4sesT3F
	 4kKVXIy8pu0ggMftMepx2f5L9E0ADY8f4r/ruU8CWCIly0E98hITPzgiqjG6aoFgSm
	 +JtatY7IKrhYg==
Date: Fri, 18 Dec 2026 12:27:55 +0000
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
	linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH 08/28] mm/userfaultfd: don't move KSM zero pages with
 UFFDIO_MOVE
Message-ID: <ayUmvUG6F3EocKfi@gremlin>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-8-294d43c772ab@kernel.org>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-fixes_core_4-v1-8-294d43c772ab@kernel.org>

On Wed, Dec 16, 2026 at 09:03:08PM +0100, David Hildenbrand (Arm) wrote:
> move_zeropage_pte() installs a new zero page PTE at the destination. If
> KSM placed that zero page, we lose the KSM marker (dirty bit), so the KSM
> zero page counters never get decremented.
>
> UFFDIO_MOVE refuses to move KSM folios. Let's fix it by refusing to
> move KSM-placed zero pages as well.
>
> This has very low urgency, as only statistics are affected. No need to
> CC stable.
>
> Fixes: eb1521dad8f3 ("userfaultfd: handle zeropage moves by UFFDIO_MOVE")
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/userfaultfd.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
> index 4bcf18a2188b5..8f95f866311b1 100644
> --- a/mm/userfaultfd.c
> +++ b/mm/userfaultfd.c
> @@ -19,6 +19,7 @@
>  #include <linux/userfaultfd_k.h>
>  #include <linux/mmu_notifier.h>
>  #include <linux/hugetlb.h>
> +#include <linux/ksm.h>
>  #include <linux/list.h>
>  #include <linux/sched/mm.h>
>  #include <linux/mm_inline.h>
> @@ -1455,6 +1456,10 @@ static int move_zeropage_pte(struct mm_struct *mm,
>  		double_pt_unlock(dst_ptl, src_ptl);
>  		return -EFAULT;
>  	}
> +	if (is_ksm_zero_pte(orig_src_pte)) {
> +		double_pt_unlock(dst_ptl, src_ptl);
> +		return -EBUSY;
> +	}
>
>  	zero_pte = pte_mkspecial(pfn_pte(zero_pfn(dst_addr),
>  					 dst_vma->vm_page_prot));
>
> --
> 2.56.1
>

--
Cheers, Lorenzo
