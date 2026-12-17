Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492091;
	b=lv7pkgeHJ8bOufzRbXCPN4qb9t/j4nWvZXMV/y6ecx6RT+VwH91CE8If05rqdaxivSSe
	 /9mmqB8Z22ZmZDMN/Bhcde6JxgdpT4WzVUVZVqoS2ByolkjYmSzQvFtS826Uvur453WrM
	 1NafKuwLzgkMxGm1aEjMGpNFctWAJK5pLQa6bI9IixdzfFHkztdqc5EKT5WEAI6sJZVPX
	 smhTmlA4FIDQbYIPJ7V3mi3t5zCFVQFONt2DeQGDeJlndr+pb/bf041nJ/VKA1vnK5Lhh
	 f6Y6ACLt76sAWldaqgANyZUZ7SRtKokf9zi3xKH8T8yLwxGU3oW27+Pk7qpCVa4rI8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492091;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0mAy0l7DFCzXK+v/dkr/K44pLkCN1ed0ytp5Obh85jk=;
	b=x4WfyN2NGNuDriy7j/+q+Dw/r21Zlpdb28PgOuRD2YPOFGObkCwtd3YOfFCDBzFzEgHs
	 SQ5deau8oJqUDvSC7dF7Hg4tmocYTWj54qPa+JJgPMAAHSQ2v5irqF4xJ+hmtM2melOgR
	 aSNb6yFnobN7pwbdSAV7/Q3f5aZpnZvTZotV8MT0kHdUJmwpLhslH4F4EKp8BUHPEJGKo
	 dHRSvtjWn+3Iyp6ay+/8qgi1X2dNRmxkygJiaMSat2kiU1TqGoX2dHKhKWeda4z5rlOsj
	 Zjz6zw1EJVtPjYzrihGENkGCUglM8aIDh3CYCovsGh/tN2KfvJsmCdnfWwk9lQ+nZ7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q6XSmtbL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74CCA606A33E;
	Thu, 17 Dec 2026 07:21:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q6XSmtbL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EFF81F00936;
	Thu, 17 Dec 2026 07:21:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492091;
	bh=0mAy0l7DFCzXK+v/dkr/K44pLkCN1ed0ytp5Obh85jk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Q6XSmtbLsg4JO9hOtMQ5OFnlCa+YbbTUxj7mU4byQ83wykdFXq/A9GWHLugCZnXdL
	 B8zgbFi2IbnZdteQ3cyQeOlxrsimKB4SZDVve1xAJBHRmgDRiCUEa9va7yLVJkC6sx
	 A9N6hVk7bCErwxkdEeBR42KrRCONzfGVKQ4xeWsVCzkVhNOyYMbJSPjkJNpvWmOxTc
	 lhtUL4Ip0Y74eVqziUBWXXpQy+7wLhf5+JUQaV9TWw2QxrDVIcEOCpbruwM4NcE6t7
	 K5RuH7FH1o3QtiBj7nr2Ix3ZbxvmeUyJDkMfPp0dYy6V2l7VUaOKFFiAoXDIemUPwS
	 ejDpfPyCq0MBg==
Date: Thu, 17 Dec 2026 09:21:08 +0200
From: Mike Rapoport <rppt@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Balbir Singh <balbirs@nvidia.com>,
	Yang Yang <yang.yang29@zte.com.cn>, Xu Xin <xu.xin@linux.dev>,
	Xiaokai Ran <ran.xiaokai@zte.com.cn>,
	Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>,
	Andrey Ryabinin <ryabinin.a.a@gmail.com>,
	Peter Xu <peterx@redhat.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Hugh Dickins <hughd@google.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	John Hubbard <jhubbard@nvidia.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Naman Jain <namjain@linux.microsoft.com>,
	Michael Kelley <mhklinux@outlook.com>,
	Roman Kisel <romank@linux.microsoft.com>,
	Dave Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>, Muchun Song <muchun.song@linux.dev>,
	Dave Jiang <dave.jiang@intel.com>,
	Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>,
	Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Wei Yang <richard.weiyang@gmail.com>, linux-fsdevel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH 08/28] mm/userfaultfd: don't move KSM zero pages with
 UFFDIO_MOVE
Message-ID: <ayONZBdGlk2RPBOI@kernel.org>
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

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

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
Sincerely yours,
Mike.
