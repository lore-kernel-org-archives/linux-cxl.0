Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920996;
	b=l3aW9Wvy4lrPSPFG7WFGgpbtJHMJ6NFGPJy+WErDjkt3Ow2ImVb+gAwGy0Yn5wpLC3PO
	 Lsh9LIugxXfW7VmlU6gVoZ6GE8x7xVxXQ59t8jhpJFhUmShP7DJ5HQXnC8pPIbEDYUzma
	 S3I/G9QkcFsY7X3DkbxfbFpzuNwcYXVtB/jldowXsFqnsmC/L+7ePG82pORXargbjJq/s
	 nzTBe3AkNkr9fc6leO0ApZkD+Jl0NTlrodUa5oI5UM8wOTFvDntRbgUH9ATLq2K0IWLmV
	 l0vHsMZzrKG+CRiJucmIHTbm3mimYZsY6jv56ussxpw4bwF0+jS6RGRfmmcnHFVyxoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920996;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=iM7TRyEjEoNg7mSluptCJXf+Nyv3LxNwOiQ4/d0rqXs=;
	b=ckBP8wymxAa5qAK9g1NQ3SA9FwIw1tOqmQDAM7jQTmknNx/qJ6WTnt+FO+GiNg4Sh9pm
	 p6oNZQ1e28tRLdXsZbd6R5USb3kSuuLu1ZR6506DAuMtPU4o3xWbwq39OOKGGlE8KDrr4
	 OYrdp8uOEvOVPLDyz4KvKLMIwxM7H8kn73BX2bVLTuKkMLyBu+OTg/AXkd8KcIMXaiwgU
	 pdumr/4BLUPCkntDanoyB4fQzLWXwyF+jVcwHa1U4v5BUsA7xKOIxzsWc/RChbUDSGb6J
	 u0StVhOMibLW9YUBJby9cVLPDHE7pAtW4lE7HeqVRELulYTe5NNNzgDUcGq8dxuQSpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=moXZBHu4;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE3F606A31A;
	Tue, 22 Dec 2026 06:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EE3F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=moXZBHu4
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797920991; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=iM7TRyEjEoNg7mSluptCJXf+Nyv3LxNwOiQ4/d0rqXs=;
	b=moXZBHu4ZDxAW5ruo9XCkR8fklILQ6wFJIH7npJ9ZFC4A+wSv//drYN314acB0Q+hdFdQTw8INuIo7zx9/eqb3x8pS4vjUO3h8L69q1VcQWBE24ANj+ydLxTrfMZAndWUKChU7KLsB09Zt/N9GsORDV87BsnBD6d9HNQefErcY0=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R731e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038125;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=62;SR=0;TI=SMTPD_---0XI2PCSu_1797920982;
Received: from 30.74.144.130(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XI2PCSu_1797920982 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 14:29:47 +0800
Message-ID: <5a03f36d-ae2d-4db7-bbe9-33f6be7c1444@linux.alibaba.com>
Date: Tue, 22 Dec 2026 14:29:41 +0800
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
Subject: Re: [PATCH 18/28] mm/shmem: don't pin inodes in the huge shrinker
 without __GFP_FS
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-18-294d43c772ab@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261216-fixes_core_4-v1-18-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/17/26 4:03 AM, David Hildenbrand (Arm) wrote:
> shmem_alloc_and_add_folio() unconditionally calls
> shmem_unused_huge_shrink() when running out of space to split large folios
> beyond i_size.
> 
> However, as it doesn't check for __GFP_FS, shmem_unused_huge_shrink() might
> drop the last reference to an inode. Eviction then waits for swapoff (or,
> since commit 8f59173b5ca3 ("mm/shmem: hold off eviction in
> shmem_writeout()"), writeout) of that inode, which might in turn wait for
> us.
> 
> For example, the loop worker of a tmpfs-backed loop device used for swap
> can trigger this.
> 
> Let's fix it by not grabbing temporary inode references without
> __GFP_FS, like we already do when eviction is disallowed. To have that
> check next to where we grab the reference, forward the gfp mask to
> shmem_unused_huge_shrink().
> 
> Without __GFP_FS, we therefore no longer split large folios beyond i_size
> when running out of space. That only affects unusual setups, such as
> tmpfs-backed loop devices or NFS localio, or writers in NOFS/NOIO
> contexts.
> 
> Maybe in the future we can just avoid the temporary inode reference?
> That would clean all that up.
> 
> This has low urgency, as it requires an unusual setup, and we were not
> able to reproduce it. Still, CC stable.
> 
> Fixes: af53d3e9e040 ("mm: swapoff: shmem_unuse() stop eviction without igrab()")
> Reported-by: Chris Mason <mason@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

Make sense to me.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
