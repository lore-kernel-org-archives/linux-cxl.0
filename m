Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687076;
	b=nZVMecjFAmkPgR4cOO2W3VqZrv6F3QEX6PCeBIf0ebK1IyEEFWaBRnUkbEPP3Nk8MVMX
	 pYrltCN7E4i+G67baYWhjLXslEu0ll6ZwHW26cfG0cGrixQyImk2VpWUr0D/9VZjujA6A
	 xXCPnD3BwzetggmC4Z74GPVw8Om5vjHNz1bNeLnh4C3EIMrjKd1LY7pyP04pKp32rLG4l
	 mj3hOR35VteQQzvaxLZopBz1TCgTM3st/jLH8GS8dfNlj+kiaI73KLirQr7M1bpg0xOG0
	 mu5QuHd2It5W4Jxy4w07vsv4HuXABEv/f3DKefFpGAbhXHihKah4dH0gjaot4zIt4Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687076;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=dJS2G0KvEahGTxx1I4WW8+dP9EeK70BfJA+QLkOwzNw=;
	b=puJCBZXBVjoEi1TtC3a2fAa/fhTRX6Kf2k8QGn59d9QJoZfmzFoT70WrJ4z3R2WUADrt
	 9orr1CFIO5jex5dgwe+jjlvuRbWwGXficuwKnew2JXiYvXoZJbkf7vFgAq6q3bws8pVNt
	 l1lyVhKSqGWCa/TcCVfOEECuSZO63Nc+vwkjEFkfzeele896q/jM8WvVYfuFGKaG1ceRk
	 CDtXcoHbxjgrmsPu7y8AzfXwfS1bJp+F1R4J+1oUR6yysnUtuJ/Js2dKotnduFGvV5Ncw
	 rqKpQHY9NdzgjjiNiDfnaiJu8FU5QctMfUuZX3rgedN4M1T9kqiPmuOwXBXAfSL2Z0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q3KYC5Ul;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59D2A606A31D;
	Mon,  7 Dec 2026 23:44:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q3KYC5Ul
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4F551F00A04;
	Mon,  7 Dec 2026 23:44:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796687076;
	bh=dJS2G0KvEahGTxx1I4WW8+dP9EeK70BfJA+QLkOwzNw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Q3KYC5UlkpHpLxWjyyz+UOsNzrAaXSjRrKowmd/vdMKL0vnCju184tx54w0wpW/IX
	 YIg+CgeJRucjbQui+x6TLs+8WcAoeDNifMkpeLrzgDjBHJ5i30MAe2BytDcRD6GKGA
	 ON0uD2fgSMLnZvLgNSK8RyBYzLdbW7QoMA2K80D6d8GD21iZpOeg15Ya5MV76bCMb2
	 2kJpw/vMNlMD87ssWJ//lVkQ+/L7yc5J7KAAWMBSr9tKZq/MOXuS33XGiCvS6dagii
	 dmcBqYDyaHM+CZHSpOYXwT4Zen+O2M5cwwIBBHitAA1i8wIYWk7LBOB5OBfvj2qUU0
	 q45sasGQJb+Pw==
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfauth.ams.internal (Postfix) with ESMTP id 7DE06198004A;
	Mon,  7 Dec 2026 18:44:15 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 18:44:28 -0500
X-ME-Sender: <xms:zkQXa3zps5fDswar0nLSD-0o9Jes-wQUB0NrKB0CZE3bhvrfpgEpzA>
    <xme:zkQXa9tW5gdBnRkz0X3cdQX8WnPsX5PB85VEJqWvyhfPZD9jydHVZpbB0WdSOyKvq
    -5ZTJpLbJeJhWSjNjv-1C9uN-hmlYKgd98Hvoz90lI_Oc5LX-dme2T6>
X-ME-Received: <xmr:zkQXa4DRe6xYmyX8n4jwU7ijVEsy9nFnAw5S3NDQZSC9d-AxniKtAACkwkk>
X-ME-Proxy-Cause: dmFkZTEmPx1IE8Arm8eAWMwP6gD31fOGx9kdZz9oRYrLlL1eDy1A/9JMZXHOpsAVL3q/Ym
    8EWsahI9RuIwG3Wnxkm3us7WQpCHaFy1I0KV42TXvpPRtIegfy1UwrvLXKiVeQ/eM/XU2R
    4+pItGTXqc7sI+LVoCCRddsL8aygqSb5K412mtuotTpzA3/nDRL6v5UyO6xzvUA7mu2plc
    2iQbtxkPUjV/js+B3I374omJN1WfHcVR71q3m6NXrabLOPhsDPNqfkM3AVxsyJfoaOQlt8
    i1l+5r/br0LLHnYc73NKTZYEsur1b4l3lkGtgXZP7mUjlfa+crFK5dAjf33i1ExtSFudna
    vsdF2Gx/5RFjSaZrwnKcshnN5dLclo2LIQ4kny4n62Dg1+oED5WTrLUy5WjeGQ0Syo2x6h
    6019o9gJxiQQI20y25OWbFYN/kw/RWRd+s2uOnRZpeVUCx4U83uF+PEZmIQAOZ2wcsViGX
    cH45vX8vJWBNgBZoFycrfVbUS+C1YUY2MyZ1JKq5V/Oj1F65QJgfYtWo+9HUSDAUfaCgEH
    wtW/A4xwmwjBEwEOsiXuMPau7MYlbWx2OnKn/MraqLNF9QIwpfHgiXvthgD4wG9O3ZpPoe
    1mHsyI5vy/4gkO2g5iW3rbtS5ZVIaDNklQj2ImVCv/KkurdO+8i7pz0Q6Rew
X-ME-Proxy: <xmx:zkQXa38AnoS3UStCznlrIjXURJ_mnEVfTybVD8dGcYjOk7AhhGu-hA>
    <xmx:zkQXa6RYjnPGY3zwZlfm70dZQn0NpfEIN7u346CdOn3gPY_l_v5w5A>
    <xmx:zkQXa54-KJm8oW__W6B8C69JPy1D6rRPZyzgdoJqBtmAqo-EyHrTfA>
    <xmx:zkQXa5ynDgk6TmtJJAL0tbMCBP4Uad-S24PjS99KuKjwe0Icyjw9eA>
    <xmx:z0QXa_FnEubI9sr7NhoFzvkIoMt6lUJY_ZRHJY1tAfNCJNPRZQz7mBCY>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 18:44:11 -0500 (EST)
Date: Mon, 7 Dec 2026 15:44:10 -0800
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
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>, 
	stable@vger.kernel.org, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH v2 12/31] mm/khugepaged: check PMD support with the
 folios locked
Message-ID: <axdEuGt_f7MKnayb@shutemov.name>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-12-9aad65727632@kernel.org>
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
In-Reply-To: <20261204-fixes_core_3-v2-12-9aad65727632@kernel.org>

On Fri, Dec 04, 2026 at 01:50:03PM +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> A collapse that races with chattr +j on an ext4 file can store a PMD
> folio in a mapping whose maximum folio order no longer allows it, as
> the maximum folio order can change once the page cache is empty.
> 
> ext4_change_inode_journal_flag() empties the page cache and then lowers
> the maximum folio order under the invalidate_lock. But collapsing only
> checks early, in file_thp_enabled() under the mmap_lock, and
> collapse_file() merely has a VM_WARN_ON_ONCE() that the same race
> triggers:
> 
>     madvise_collapse()                ext4_change_inode_journal_flag()
>     ==================                ================================
>     mmap_read_lock()
>     file_thp_enabled()
>     mmap_read_unlock()
>                                       filemap_invalidate_lock()
>                                       truncate_pagecache()
>                                       ext4_set_inode_mapping_order()
>                                       filemap_invalidate_unlock()
>     collapse_file()
>       page_cache_sync_readahead()
>       xas_store(new_folio)
> 
> Consequently, on a nodelalloc mount, a write fault on that PMD folio runs
> out of journal credits, resulting in SIGBUS and an ext4 file system error.
> 
> Let's fix it by checking again once we have the page cache folios locked,
> stabilizing the maximum supported folio order. A MADV_COLLAPSE that loses
> the race now fails with -EINVAL, like one that starts after the chattr.
> 
> While at it, drop the shmem related TODO+comment and just check shmem
> as well, as proposed by [1]. This change was made possible by
> commit eb92d97f7e6a ("Revert "tmpfs: don't enable large folios if not
> supported""), which went into 7.2 along with the commit we are fixing.
> 
> This has low urgency, as chattr +j requires CAP_SYS_RESOURCE.
> 
> Link: https://lore.kernel.org/all/12bac4614aa4b37490e92051d484f4f2cb215076.1789701677.git.baolin.wang@linux.alibaba.com [1]
> Fixes: 8a088263a097 ("mm/huge_memory: remove READ_ONLY_THP_FOR_FS from file_thp_enabled()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: rework code; adjust comment and description ]
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Reviewed-by: Zi Yan <ziy@nvidia.com>
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

-- 
  Kiryl Shutsemau / Kirill A. Shutemov
