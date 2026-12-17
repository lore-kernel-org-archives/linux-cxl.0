Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493136;
	b=anebxAkD8yxbkN7YZC/Y5cFn9j1uUS1yCs/UotwL0KLjIGrkUIVO9FGqfImTEGiqua+Z
	 blQP8IhaSGFKxMmbegjezlGXgscFSK0TdzraY4VruVphFg9ghWKDab7KKmMYo93jKtumz
	 rD4ypxxlM9Hi0k5UPgGMAEBGkQuShE+bBkS7p82Lp3myfCnbGSFufaE45xGj1xhhU4GUy
	 arWgm07feikbFcCTtSFyF+tcmYbhU9A+Qwf1V3lD7hAL0iFG+SvVsugk0lCTYS9Zkv9gN
	 9lBtJuU9OaUjN6TpqwIerfZ1Tmbkb1Z6li/0XNJuNYvcDRghSi1QQXxzRjhtVO6LpNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493136;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3sGqeixo/oPUKBSrlH9J64pCsnlgUanckzHxPVGt1UU=;
	b=V8u/A/LUPSiBW3srj6CmmQH4B7YwFqSqG3OWC1kEEUk+p3CkilG1fSPalwypGedq516E
	 vxdWYCIysF6d4c8+NSkkupTxZ9c7RajiUL/+p02uuXcp2tBUj8J/bkw7OYkyhHOEwoMq5
	 sqxEla7UpY7Xzdyfte/XlPKk4uJqxBkbUJ2ynuJBaV9eJJ5TW2xI7ahrWQthOrTVYXias
	 bzfScan3rFxKerVvWNZq2yzjn0eurZgiOI4SU+3HYJIDc0pxTWIy8ZfTmKVMVDruk7Uof
	 6KucguBXWHpeBfECwgiQ0gCWTdVDYjBh2q9+vv5dJyDMsSGhW1tw/LXenvyxTMRHiNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ekh+Xkub;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4640E606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 07:38:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ekh+Xkub
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BBE61F00936;
	Thu, 17 Dec 2026 07:38:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493135;
	bh=3sGqeixo/oPUKBSrlH9J64pCsnlgUanckzHxPVGt1UU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ekh+XkubnfLn3J51MdKvPc8xvIaAC+4lWdrspE6pCxg7+OlbIc5+vUkxpXb1hIe8k
	 oSG9fZ/L2iLzu7/D7RxdTwfn2wKfmNIDY9rs1AJeb4QaK5UgPw8UewUF7vVzzHioAo
	 Hb9njPNxzTqsFAP/Z0Z/jVkwfa7qQ8K0KZdYtlZL/xg59R3YsUeNZcAzjIPzdjDQAW
	 Rhc5BHssvydd5uJWaLT7u+nDIHzrt0zeSx3vfTf6XhK7kOH0mI8AohvWAcUoiBWCCd
	 ziYNgo28XcF5qh0XcKpBhZ+SzUTueBwmYCl8qwXLFuOE36GbJP5CKgEGlq/d82mZ8C
	 B2uxHg9zlMO4A==
Message-ID: <sashiko-outbox-274695@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/28] mm/migrate_device: fix splitting the fault folio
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
 Stoakes" <ljs@kernel.org>, "Wei Yang" <richard.weiyang@gmail.com>
In-Reply-To: <20261216-fixes_core_4-v1-3-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-3-294d43c772ab@kernel.org>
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
Date: Thu, 17 Dec 2026 07:38:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: unnecessary folio unlock-trylock in
  migrate_vma_collect_huge_pmd()
--

commit 265b7eda9660bdf5ef14986ae1d2616c35813527
Author: David Hildenbrand (Arm) <david@kernel.org>

mm/migrate_device: fix splitting the fault folio

This commit fixes splitting the fault folio during device migration by
using migrate_vma_split_folio() in migrate_vma_collect_huge_pmd() and
temporarily dropping the extra reference in
migrate_vma_split_unmapped_folio().  It also factors out
fault_page_folio() for looking up the fault folio.

> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> index c7c7752657298..4f2f9f5576005 100644
> --- a/mm/migrate_device.c
> +++ b/mm/migrate_device.c

[ ... ]

> @@ -222,14 +227,17 @@ static int migrate_vma_collect_huge_pmd(pmd_t *pmdp=
, unsigned long start,
>  	spin_unlock(ptl);
>  	if (!folio_test_large(folio))
>  		goto done;
> -	ret =3D split_folio(folio);
> -	if (fault_folio !=3D folio)
> +	/*
> +	 * migrate_vma_split_folio() expects folios other than the fault folio
> +	 * to be referenced and unlocked.
> +	 */
> +	if (folio =3D=3D fault_folio)
> +		folio_put(folio);
> +	else
>  		folio_unlock(folio);
> -	folio_put(folio);
> -	if (ret)
> +	if (migrate_vma_split_folio(folio, migrate->fault_page))
>  		return migrate_vma_collect_skip(start, end, walk);
> -	if (pmd_none(pmdp_get_lockless(pmdp)))
> -		return migrate_vma_collect_hole(start, end, -1, walk);
> +	return -EAGAIN;

[Severity: Low]
Can unlocking folio here cause a spurious 2MB migration skip for
non-fault folios?

migrate_vma_collect_huge_pmd() already acquired folio_trylock(), then
unlocks folio only for migrate_vma_split_folio() to immediately call
folio_trylock() again.  Callers without MIGRATE_VMA_SELECT_COMPOUND,
such as svm_migrate_vma_to_vram(), hit this path for every PMD THP.

Besides the extra atomic round-trip, folio_unlock() wakes waiters; if
another thread grabs the lock before migrate_vma_split_folio() trylocks
it, migrate_vma_collect_skip() skips the entire 2MB THP.  Deferring
folio_trylock() to the compound fast path avoids both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-fixes_core=
_4-v1-0-294d43c772ab@kernel.org?part=3D3
