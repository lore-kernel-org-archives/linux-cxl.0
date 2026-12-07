Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685523;
	b=EXEoauiqsfUF6UFbAnJtrRaeI9rvZI5n8lPcYlUKimPVAAU8MeBoebkk/AV+TjDakPFq
	 Oe59729jnTTdKOP3IfLvNBp5MogVbssQ8IuIjA18l6Lb0CSTc+Nh07MKZT4cDgGcq7RTB
	 FS+WVm0rinQsSYt0YQxDshForIzjasFa8D8r6oeugnyxKMnTyd/aJTwS8uAmyyElKPp7o
	 ruuYmf/6mz9ywn0+72f+KwqDnkUfqH5QhPPIw2tD8HOTeDMelZ4EJDETYip5x/edfv1rK
	 BThO1v59Cb/ubFgRfIApekB5RGNePFYIX2KJxOyusTbmrq9s+yEY99/cu/0N7V1QXXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685523;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=l/7yxYB71rtHZBE8ya73dPKHZoZ4xYYHUGsIYRrDYKg=;
	b=y6WWTfKCOX7InrFKl7uG7GJemEBYTpmGCOsJsVBskpLdlo1+cRb1IP74vs4zkyuXDrao
	 XF8cGM+IQCUJ95wf20k8XKVjhCy7Tj1+VbCSNLsKqMbqwJtqJceqitPbNVw8ZawzojgGh
	 VHIMO5UgRQt2a5Rzo0JKVUdm1KihSGe10kea4tM1uiWHSh4lH1WxDqelP/tnHLKsT1zYF
	 9CaX8lPko5TNF3IBC0Tid8XCDvghx9cldIxJ5ptnLY821UsiRQVY8H53LtOskwzPtXha5
	 HdUAGmTv12W9LEyBXo/5UcPjvKHAPV8uDy04b8A7MdunMKG/g/BhE6cOMNhF3/0rbfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ld1ZluqT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 159F3606A32D
	for <linux-cxl@vger.kernel.org>; Mon,  7 Dec 2026 23:18:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ld1ZluqT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86EC61F00A04;
	Mon,  7 Dec 2026 23:18:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685522;
	bh=l/7yxYB71rtHZBE8ya73dPKHZoZ4xYYHUGsIYRrDYKg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ld1ZluqT7AxmZ5JgAtPzA72F1GsTjLol5miQ3+00IKUxp7jA7RxJS6wnst3Rr19Hz
	 XNdxhx3fjxhmSIzhHUY8eEV96mO+knpQeQuBrUQWdutxEwVSUUTs4ooYWU6InuE3QA
	 9HYOb331hoNCMglqfVE7sT8WkNWtzeCJZejrKV/Hhm1srdTqoC9E+jIWeGSWtppofU
	 KK8tG8yQMuv+OgFnKwvsGzMgZLRP7Skm4Te89mVNrdqwXU1cLF3IrDFH1mSLTmkaHg
	 rJYQHuNgVPIsHtpk06jYxOM5RM0J9WfSmEseptXxlFTck4gUi2TTwJifKO5UcO3pxn
	 xHk/4e8BzUQwQ==
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfauth.ams.internal (Postfix) with ESMTP id 4A992198003A;
	Mon,  7 Dec 2026 18:18:24 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Mon, 07 Dec 2026 18:18:37 -0500
X-ME-Sender: <xms:vz4Xa-SBZg0kPqu2QdlSgyAgebwWniSW8xl24FBJ78pKkVw4CQqL9g>
    <xme:vz4XaxPzNPddDjo0-yKNVSSLm0t0stryktXmgrcCBYaaFcIZpJX7zYXJ0gUtkzENA
    ohIJVtDnU0U1MkSvNF_Sgx4otGU1Yb898n-oPMmTUdtFlRZKrVn0Lma>
X-ME-Received: <xmr:vz4Xa6iZNNSYOlJ7TezltwlJi85Xea4gf0DwhrD-59zkLsfX38gaO_cRRNE>
X-ME-Proxy-Cause: dmFkZTEwyDDINFhHiGYLwON/oO7xGjQtvMO5RwjpZh/Qf9ETSJEW2LsWP2o5I9lBg/qymX
    qzuUjQ9hc8K+BXDNqvGT/DoT+xUB41j5MT42UyC8ixBhlW1OjmdB15xfvL4jcTuhYzQ6CQ
    5gucGuRLGzXUBMqvtwAOD1jjZx/zoBF3r+gGMGjIjIfI5FQPoqOkYmQqOQXGRqyyssN1SF
    k5old62QHh2X1c3p0KQYJSA80oiSE0YpwrOIeO5FMntxpoYNejaEwWoRVY64VQ2g9i79ck
    Ncl6h4xjepVYFKcfqy8GrMAnQsFT/BV8nCjSCsrvHDyMvQza3zr3WQIZajVRzKvAakUfNB
    ty3fBWw/Q1E7Ab/aysygfbUMcwv68Xa3lNQOseTz4Ij7f9BBSiTO5x6kj2FWmz2QZM1BTd
    mz4X23lqO/nSF0jhP+5cfMxEnvaB2EFumnTkFPNxkXo8dyMds/dzQrYMWWF087cBAe7M+o
    CKzCQ01lkdrCHbFRH9UkJ9GLimG7cONNt+qU96yYP1PXhanS/fpVSlE51QhztFM/gtUn21
    H0SIo0qeogo6THCtIk6ZwdnEYMZfSgM/LCa0+xDjdTv5C5LXJh/Ia/aeRDqzKByCfxjOpK
    NFlBkhM4f3TtmZ1NrcN+jmAYz8ezbmyd4x7nlaDbInMneEXs4Vdo6Nuzs6/w
X-ME-Proxy: <xmx:vz4Xa1KFC4bmp07tEnnzJNR08SQfgptUmalJuwZ7F5cjgRBWTzXY7g>
    <xmx:vz4Xa0B6SV17i1I_x6TgvLycAbfLs5C8hFqSoODKa-CT0Knnl1MrZg>
    <xmx:vz4Xa8VvjQNWfz906GkRjAnPW2JMxB-Ky3qyEZ0rU9zEciQco5SdGg>
    <xmx:vz4Xa7IC_kRvmxGwExbxGGTo0XcpxWUbMhKsYKt4rJh7-zJk6aTbvg>
    <xmx:vz4Xawi4TjdJ_PL0IL9O-FJsfyWpeYI2gzbnIdePKa0S7BKSIgECZQUC>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 18:18:19 -0500 (EST)
Date: Mon, 7 Dec 2026 15:18:18 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
	Manfred Spraul <manfred@colorfullife.com>, Davidlohr Bueso <dave@stgolabs.net>, 
	Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
	Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
	David Stevens <stevensd@chromium.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
	Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
	James Bottomley <James.Bottomley@hansenpartnership.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
	Alex Sierra <alex.sierra@amd.com>, Balbir Singh <balbirs@nvidia.com>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, stable@vger.kernel.org, 
	Chris Mason <mason@kernel.org>, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH v2 07/31] mm/khugepaged: check the VMA before walking
 page tables when collapsing
Message-ID: <axc-HI80tfXMs1uH@shutemov.name>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-7-9aad65727632@kernel.org>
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
In-Reply-To: <20261204-fixes_core_3-v2-7-9aad65727632@kernel.org>

On Fri, Dec 04, 2026 at 01:49:58PM +0100, David Hildenbrand (Arm) wrote:
> MADV_COLLAPSE and khugepaged can end up traversing page tables of a VMA
> through find_pmd_or_thp_or_none() before verifying that the VMA is still
> as expected.
> 
> Calling find_pmd_or_thp_or_none() on a mapping with PUDs
> (hugetlb/dax/PFNMAP) is invalid, as it treats every present PUD entry as
> a pointer to a PMD table.
> 
> Consequently, we can end up interpreting the memory mapped by a PUD leaf
> as a PMD table.
> 
> Let's fix it by performing the thp_vma_allowable_order() check before
> the page table walk.
> 
> Further, let's also make find_pmd_or_thp_or_none() harder to get wrong
> by rejecting any pgd/p4d/pud leaves.
> 
> This has high urgency, as unprivileged users can trigger it, although
> getting relevant PUD mappings (e.g., hugetlb) should be rather uncommon
> in most setups.

The patch looks okay, but high urgency gives me a pause. Maybe I miss
something?

As far as I can see, the bogus walk ends with a single read:

  try_collapse_pte_mapped_thp()
    find_pmd_or_thp_or_none()
      mm_find_pmd()
        pmd_offset()            /* __va() of the PUD leaf + pmd_index() */
      check_pmd_state()
        pmdp_get_lockless()     /* the only access */
    thp_vma_allowable_order()   /* rejects hugetlb/DAX/PFNMAP */

For hugetlb and DAX the leaf points to memory in the direct mapping, so
it reads 8 bytes of user data. At worst MADV_COLLAPSE returns 0 instead
of -EINVAL, if the data looks like a huge PMD.

PFNMAP looks worse: vfio-pci can map a BAR with PUDs, and __va() of an
MMIO address is not in the direct mapping, so I would expect an oops.
But that needs access to a VFIO device.

Am I missing a path where it goes beyond the read?

-- 
  Kiryl Shutsemau / Kirill A. Shutemov
