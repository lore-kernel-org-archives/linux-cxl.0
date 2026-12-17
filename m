Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493143;
	b=uaJyBpkHzB1MbYxw5siR/oJNRg2HgzlfhlkKVLZj7aL2rDUiyjnSj3arqNYrBKgB+Tnn
	 gbiZ3wkAlxZ7bNrrmoe5SG1KctryvZfzfP3SfH5H8hUvYlgWN5jZPTkDkV0ziMucLgafr
	 6MTenmyFVeqq/2LqA85Amsc8KYGMyJGxCK2KiLN4VTBBYsOXAAJnGS0z+rUvGaV5h98JH
	 m1RAK3yFHuZb1VllScTCSyS0ZrukUOhRzOCpDfh2ioYAZaHmYXJkjYIi5Mcku9bEabpOt
	 T1vGZ0PHbnihev4PnOYIXuA4d+eIKRcP3+Gj82PGyUWPxGLus2pGOedOP4wJM4/PKsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493143;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=shzk0tL1j8MRzmQUUDDC50Li5NOXNySWmTwozRfkHi4=;
	b=SW/z+1jUyqQfQqJY++cavVmxntuWBFyC3a755YGCKk7XVSgeP9ItoJngg0oYCzFlPc6I
	 qd5nU36eGhaUVWCbPYt0lvCZGnnQJDvxQwYJ0WLaoGZArMAzFGtvz1XX4ybJLeXY1vEHo
	 smPF330Q4nrZhDTYE/0n/VMSTkPs9mcwvDC/UkVRlYHiMMyeoSV2BAjtlCOB5e4BaMQDl
	 SJ9j9CHcLPnFGfR+tsZzCTBBVakgX/YODRR1vLN30Fdel5m9BHMhWpWShHy3C2R+Sb0Iy
	 cIVUhzn7L1zrlx1UOW8Qu59d4SfR+zniYI3JsGEDlhCds4MPHlvE4YiZeq3SbOemkiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FKZu90ta;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E55606A329
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 07:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FKZu90ta
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43BFE1F01565;
	Thu, 17 Dec 2026 07:38:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493143;
	bh=shzk0tL1j8MRzmQUUDDC50Li5NOXNySWmTwozRfkHi4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FKZu90taQZSNLbNkHdhpFgbKG0CBjO/ujgnxSU+NtMBqDJxTdvN0C1UUDiwmK97Am
	 DFNR/p216wBZhez7ZpJC4K3wiEtnF7IvIQzmunEj1LJT7BzOYjVfXiAxBtavq3dhFh
	 xv1edkBPLr3YQkk6fUfTOBsWHhqC2Aar+QKWErJAE5/ZmNGu1+2s27dEd/5OEB1llE
	 F82NA3wMoo3AFfhY/OotGWxibDOseLcsOVh2vuDIA7fZWbE1dZ/eCxupigCRuwhtFB
	 JpOqWGq8D8519pHs94lVetar6Rxt617xt9ULpmnAxuO9wSBFmO/xbmqTZho9D6W3lf
	 qRcRWzP7D806w==
Message-ID: <sashiko-outbox-274702@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/28] mm/gup: don't follow special PMDs and PUDs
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
In-Reply-To: <20261216-fixes_core_4-v1-10-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-10-294d43c772ab@kernel.org>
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
Date: Thu, 17 Dec 2026 07:38:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/gup: follow_huge_pud()/pmd() leave page_mask unset on
  -EEXIST
--

commit 3d974c35cc6e540dfddc49433f22d2abdffc3cbc
Author: David Hildenbrand (Arm) <david@kernel.org>

mm/gup: don't follow special PMDs and PUDs

This commit updates follow_huge_pud() and follow_huge_pmd() to look up
normal pages via vm_normal_page_pud() and vm_normal_page_pmd(), returning
-EFAULT on FOLL_DUMP or -EEXIST for special entries other than the huge
zero folio.

> diff --git a/mm/gup.c b/mm/gup.c
> index 00e61a5aebcf7..86a9447d3ca91 100644
> --- a/mm/gup.c
> +++ b/mm/gup.c
> @@ -746,10 +746,14 @@ static struct page *follow_huge_pud(struct vm_area_=
struct *vma,
> =20
>  	assert_spin_locked(pud_lockptr(mm, pudp));
> =20
> +	page =3D vm_normal_page_pud(vma, addr, pud);
>  	if ((flags & FOLL_WRITE) &&
> -	    !can_follow_write_pud(pud, pfn_to_page(pfn), vma, flags))
> +	    !can_follow_write_pud(pud, page, vma, flags))
>  		return NULL;
> =20
> +	if (!page)
> +		return ERR_PTR((flags & FOLL_DUMP) ? -EFAULT : -EEXIST);
> +
>  	pfn +=3D (addr & ~PUD_MASK) >> PAGE_SHIFT;
>  	page =3D pfn_to_page(pfn);
>  	folio =3D page_folio(page);
> @@ -797,16 +801,20 @@ static struct page *follow_huge_pmd(struct vm_area_=
struct *vma,
> =20
>  	assert_spin_locked(pmd_lockptr(mm, pmd));
> =20
> -	page =3D pmd_page(pmdval);
> -	folio =3D page_folio(page);
> -
> +	page =3D vm_normal_page_pmd(vma, addr, pmdval);
>  	if ((flags & FOLL_WRITE) &&
>  	    !can_follow_write_pmd(pmdval, page, vma, flags))
>  		return NULL;
> =20
> -	/* Avoid dumping huge zero page */
> -	if ((flags & FOLL_DUMP) && is_huge_zero_pmd(pmdval))
> -		return ERR_PTR(-EFAULT);
> +	if (!page) {
> +		/* Avoid dumping the huge zero folio. */
> +		if (flags & FOLL_DUMP)
> +			return ERR_PTR(-EFAULT);
> +		if (!is_huge_zero_pmd(pmdval))
> +			return ERR_PTR(-EEXIST);
> +		page =3D pmd_page(pmdval);
> +	}

[Severity: Medium]
Should follow_huge_pud() and follow_huge_pmd() still set *page_mask before
returning ERR_PTR(-EEXIST)?

In __get_user_pages(), when pages is NULL (for example during MAP_POPULATE
on a VM_MIXEDMAP mapping such as /dev/mshv_vtl_low), an -EEXIST return
falls through to next_page and advances start using page_mask.

Because follow_page_mask() initializes *page_mask to 0, leaving it unset
forces __get_user_pages() to step one page at a time across the entire huge
entry, repeating the page-table walk and page-table lock acquisition
262,144 times per 1 GiB PUD or 512 times per 2 MiB PMD on x86_64.

Setting *page_mask to HPAGE_PUD_NR - 1 or HPAGE_PMD_NR - 1 before returning
-EEXIST restores huge-page stepping while leaving callers with pages !=3D N=
ULL
unaffected.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-fixes_core=
_4-v1-0-294d43c772ab@kernel.org?part=3D10
