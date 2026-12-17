Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493154;
	b=SGtrmihdSCi7L6iNyT8zD0joeDdrehkBw1TCk8FktngoK+XaB1XiJXJlLkeUzxsOqEGu
	 EVYC9kMxrRbb8MOHZa++S40HOJ5eqnBWffOTfw/RqwbTXAELzRLqd4B6bsjGT/4PCLAb2
	 rz2g9M+9XJFDS1AL8JZQJWgkZeJwqc1Tmy4/JrgPyN3BLfcu/s3ho3oA/x6xChzi29ADV
	 uza62o0bdk1CgH87NZZ+WcDXmVLgnd+ul+CHkwkuyuTeKHx2+Q1NeiO8Mtbkr7xBBPh0L
	 RGOn9dxrNLc16qUP64AhmpcdUdA8FaB1eQvrU3nohdpmsMW7mM7vUmg0cnRjSYeYTFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493154;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=81Z6inRAc67+wMmwB1EuR5usZ7yVlV6DN+TIhVbmwhU=;
	b=Ag5MRLrHlkKLIaC5isnslDwwh7hb2xiR4o/D75HmcnevVZMcF8Fo9UahWDUWkHu/qa49
	 nMtGwr07KK+HqrzyPIa7H2thtjV/F3w+br/Bs3uiKowYrJzsZNvho8XoxQL83XcLRypq5
	 xRWFOpp2DuQgM4rLC3EZH/muutKJ4JDMZG1yLwKjVKQgwGwyP1USuwWHjwxylxkqvT7WD
	 ClqFVrXspJpJn5Jxg4w1Nf+ynhvskSrHVE0RmwQB+96NXqi3o4EiSDrIqMidCIK8Iu4Bz
	 Bo7WJMkq7wfd4GU31fupVyP50/s0ZiyeO/n0W0FLgR0x4NuuZXowWu/dgTPG7y4DJRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VHlisB+Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 680E4606A329
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 07:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VHlisB+Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 081961F01565;
	Thu, 17 Dec 2026 07:39:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493154;
	bh=81Z6inRAc67+wMmwB1EuR5usZ7yVlV6DN+TIhVbmwhU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VHlisB+YwBzpuZ2mY+BZeopN20eij+EwJpfmZbG/AgVcsv+uKebc5hVGxAx6Ywhd5
	 zOHWonSF2O7/0GQQSDOkwIr+WpNzRgbMTarVKJcLAw0ZtGYMOEDHZ65d7bK2nyrtzv
	 ntPTH7pG7a21UfsXQaXG6ZMF+zb/OvuwV+IduaR5PPgQRHcXdC9CHQWVTEaet8wWof
	 PNoil1E14dcX7K66u7rLKaYAALUX4w+0p4jEjQaGZyv6lTGmqtlnxD9RD7KflH9rHY
	 6o+l2MDdBPqWsnxjtFhCu7HrsXc1Wg3pFiZaIYZxOFt380DjpJ9bOG1N7jv3mJ4+ee
	 ENo/+JzaUAr7w==
Message-ID: <sashiko-outbox-274710@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 18/28] mm/shmem: don't pin inodes in the huge shrinker
 without __GFP_FS
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Zi Yan" <ziy@nvidia.com>, "Matthew
 Brost" <matthew.brost@intel.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Byungchul
 Park" <byungchul@sk.com>, "Gregory Price" <gourry@gourry.net>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Alistair
 Popple" <apopple@nvidia.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Balbir
 Singh" <balbirs@nvidia.com>, "Yang Yang" <yang.yang29@zte.com.cn>, "Xu Xin" <xu.xin@linux.dev>, "Xiaokai
 Ran" <ran.xiaokai@zte.com.cn>, "Oscar Salvador" <osalvador@suse.de>, "Dan
 Williams" <djbw@kernel.org>, "Andrey Ryabinin" <ryabinin.a.a@gmail.com>, "Mike
 Rapoport" <rppt@kernel.org>, "Peter Xu" <peterx@redhat.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Chengming Zhou" <chengming.zhou@linux.dev>, "Hugh
 Dickins" <hughd@google.com>, "Jason Gunthorpe" <jgg@ziepe.ca>, "John
 Hubbard" <jhubbard@nvidia.com>, "Saurabh Sengar" <ssengar@linux.microsoft.com>, "Wei
 Liu" <wei.liu@kernel.org>, "Naman Jain" <namjain@linux.microsoft.com>, "Michael
 Kelley" <mhklinux@outlook.com>, "Roman Kisel" <romank@linux.microsoft.com>, "Dave
 Airlie" <airlied@redhat.com>, "Gerd Hoffmann" <kraxel@redhat.com>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, "Nico
 Pache" <nico.pache@linux.dev>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Kiryl Shutsemau" <kas@kernel.org>, "Anshuman
 Khandual" <anshuman.khandual@arm.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Jens Axboe" <axboe@kernel.dk>, "David Howells" <dhowells@redhat.com>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Jan
 Kara" <jack@suse.cz>, "Muchun Song" <muchun.song@linux.dev>, "Dave Jiang" <dave.jiang@intel.com>, "Steven
 Price" <steven.price@arm.com>, "Rakie Kim" <rakie.kim@sk.com>, "Mel Gorman" <mgorman@suse.de>, "David
 Rientjes" <rientjes@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, "Kemeng
 Shi" <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, "Vivek Kasireddy" <vivek.kasireddy@intel.com>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Wei Yang" <richard.weiyang@gmail.com>, "Chris
 Mason" <mason@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-18-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-18-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 07:39:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/shmem: shmem_unused_huge_shrink() walks shrinklist even
  without __GFP_FS
--

commit d2254c7eae8b4c3ef58ad5fe6fdfee29c5e96242
Author: David Hildenbrand (Arm) <david@kernel.org>

mm/shmem: don't pin inodes in the huge shrinker without __GFP_FS

This commit passes the gfp mask into shmem_unused_huge_shrink() and skips
grabbing temporary inode references in shmem_unused_huge_isolate() when
__GFP_FS is not set.

> diff --git a/mm/shmem.c b/mm/shmem.c
> index 52d061d054562..44311de947be5 100644
> --- a/mm/shmem.c
> +++ b/mm/shmem.c

[ ... ]

> @@ -885,11 +886,11 @@ static enum lru_status shmem_unused_huge_isolate(st=
ruct list_head *item,
>  		return LRU_SKIP;
> =20
>  	/*
> -	 * Do not grab temporary inode references if eviction is disallowed, as
> -	 * we might later put the last remaining one and deadlock (e.g.,
> -	 * swapoff).
> +	 * Do not grab temporary inode references if we might not be able to
> +	 * put the last remaining one: without __GFP_FS, or if eviction is
> +	 * disallowed (e.g., swapoff).
>  	 */
> -	if (atomic_read(&info->stop_eviction)) {
> +	if (!(scan->gfp & __GFP_FS) || atomic_read(&info->stop_eviction)) {
>  		spin_unlock(&info->lock);
>  		return LRU_SKIP;
>  	}

[ ... ]

> @@ -1002,6 +1003,7 @@ static unsigned long shmem_unused_huge_shrink(struc=
t shmem_sb_info *sbinfo,
> =20
>  	INIT_LIST_HEAD(&scan.list);
>  	scan.sc =3D sc;
> +	scan.gfp =3D current_gfp_context(gfp);
>  	if (sc)
>  		list_lru_shrink_walk(&sbinfo->shrinklist, sc,
>  				     shmem_unused_huge_isolate, &scan);

[Severity: Medium]
Should shmem_unused_huge_shrink() return 0 early when !(scan.gfp & __GFP_FS)
instead of walking sbinfo->shrinklist?

Because scan.gfp is invariant across the walk, shmem_unused_huge_isolate()
skips every entry and isolates nothing.  When shmem_alloc_and_add_folio()
calls it with sc =3D=3D NULL, list_lru_walk() still walks all online NUMA n=
odes
and memcgs, taking memcg refs, bucket locks, and up to 128 info->lock locks.

Once a tmpfs mount hits its block or quota limit in a !__GFP_FS context
(such as a tmpfs-backed loop device), every failed allocation repeats this
futile walk and lock contention while reclaiming nothing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-fixes_core=
_4-v1-0-294d43c772ab@kernel.org?part=3D18
