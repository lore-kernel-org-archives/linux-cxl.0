Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798196694;
	b=1DQ76Ymz4ZxBbvzzbdfoa+5dWvo1v3H61D20a4aU9FSMJ8gcSngp306ie2Wp/xnK2/kv
	 cVbJAMPkDlwj5tNr/5uNy6PXk3FC7Jw2w6sWlOi2B7qmRKUxT9ke4rgxEfRSQinF2L7HG
	 d8UfzXpXc0wCOiir68dQLY/lDRQpOH60Nk+ajNRkcEDd5BWg/RJInM5h/Pilt3hsf3M3F
	 Ji6Tnz6DP2aE5m0rbbH+/FFw5JXTGnLojT3mR7aZNL9a5bmS32v4h1plnAeBiFJPvxMtG
	 L0QWx8poCk+ONrQZOZmQuelOXDxruzs/Smagrg6EcTp6ski5OLGZ2IRS5pg24Y2s+dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196694;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SwwzTjKLQuy8CV0vfQ9hqchKx2A6cAbfMbdvKf11DUU=;
	b=5oe5+6+PQMZcgEv350xAYoEqgBwmcOF5FmXFn8NFPZkFzxR1FDbGRQ6+Vuw+k3QKz8uR
	 PrliWrCXjocJS/k3cUPp6PiIIADKap2ITWOf57I7jk/rXf5pids+wJIaXZbl0r/cUaDJU
	 GrWNd6DI5xAaCsyuBiqWqv0MCZEjt2wFhl+5TvjQ5S9yHi9na4Viu3ReLVHN8WAH7OrHQ
	 QSRXnn0BM6JpT8cIKYVFf0ESF+FfavX+1OBALZMLPRTBDxAyM5gej+vw6Tw4uGM2zppy8
	 wgxBSMjsGo29Znn4nNTGCjt3gEy2s9q63VtzQAznqxQ5VrswXD0TAiycnPvQWGImhlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="M6nMd/oW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD9D606A31A
	for <linux-cxl@vger.kernel.org>; Fri, 25 Dec 2026 11:04:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M6nMd/oW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6E5C1F000D9;
	Fri, 25 Dec 2026 11:04:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798196694;
	bh=SwwzTjKLQuy8CV0vfQ9hqchKx2A6cAbfMbdvKf11DUU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M6nMd/oWreNFS64EmDJyQoyzDqqxS6nZtJfoXJJk4pUVtf6i1Eg8oh0PW5A92g7a/
	 0SNQhxDz6qTp8fiT5avfQ6KJlDylBT/GH1VyKeG2CH02t/t4816PAD5gdOcCXcJyOu
	 Xi0kbS6ihKlBMSHxyWwl6mZ11p9f8QX2YgOpMUVba/yF5suTpVz3y4Jl/+16ZMrVBQ
	 aXGBDggU916ooPDEeWL2L8jP1A7/nDFykt7nM48zwdhdHHZk0PJFAfcO3Ux+nfffsS
	 K7KTZUx2KWN2qwpZHiudBw/JqhSYfATLd3oD5dd00vsv/wflPpiMOYjznUi1a7ofGM
	 k2MIrEQ+19dYg==
Message-ID: <sashiko-outbox-288176@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/memory_hotplug: handle hwpoisoned large folios in
 do_migrate_range()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Zhang" <zyhengzhang@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Oscar Salvador" <osalvador@suse.de>
Cc: "Zi Yan" <ziy@nvidia.com>, "Jinjiang Tu" <tujinjiang@huawei.com>, "Miaohe
 Lin" <linmiaohe@huawei.com>, linux-mm@kvack.org, linux-cxl@vger.kernel.org, "Ziheng
 Zhang" <zyhengzhang@tencent.com>
In-Reply-To: <20261224110420.1256975-1-zyhengzhang@gmail.com>
References: <20261224110420.1256975-1-zyhengzhang@gmail.com>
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
Date: Fri, 25 Dec 2026 11:04:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] mm/memory_hotplug: commit message misstates split_folio()
  refcount pre-check
- [Low] mm/memory_hotplug: missing hwpoison recheck under lock in
  do_migrate_range()
--

commit 3c0ec6cc1dddef48af4f35cb0054d85f6f8f1e8a
Author: Ziheng Zhang <zyhengzhang@tencent.com>

mm/memory_hotplug: handle hwpoisoned large folios in do_migrate_range()

This commit handles hwpoisoned large non-hugetlb folios in do_migrate_range=
()
by splitting pure anonymous LRU folios to order-0 and returning -EBUSY for
file-backed or swapcache folios, preventing offline_pages() from looping
indefinitely.

Link: https://lore.kernel.org/linux-mm/8c9719f0-c072-40bb-b7f6-6f2cc41a31dc=
@redhat.com/ [1]

> For pure anonymous large folios, try-lock and split to order-0 with
> split_folio() as suggested in [1]. On the next pass, healthy subpages
> migrate and the poisoned subpage goes through the existing order-0
> hwpoison path, leaving no page-table mappings or cache references. Check
> folio_expected_ref_count() + 1 first so a transient pin retries without
> repeatedly unmapping and remapping the folio in
> __folio_freeze_split_anon().

[Severity: Low]
Is the commit message accurate about what the refcount pre-check avoids?

unmap_folio() already checks the refcount and returns -EAGAIN before
unmapping, and __folio_freeze_split_anon() skips remap_anon_folio() on
error.  The pre-check instead avoids anon_vma_lock_write(), split-failure
stat increments, and warning logs on each retry pass.

> diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
> index e5024f9349329..2934724a194f4 100644
> --- a/mm/memory_hotplug.c
> +++ b/mm/memory_hotplug.c

[ ... ]

> @@ -1898,12 +1899,46 @@ static void do_migrate_range(unsigned long start_=
pfn, unsigned long end_pfn)
>  			pfn =3D folio_pfn(folio) + folio_nr_pages(folio) - 1;
> =20
>  		if (folio_contain_hwpoisoned_page(folio)) {
> -			/*
> -			 * unmap_poisoned_folio() cannot handle large folios
> -			 * in all cases yet.
> -			 */
> -			if (folio_test_large(folio) && !folio_test_hugetlb(folio))
> +			if (folio_test_large(folio) && !folio_test_hugetlb(folio)) {
> +				int split_ret =3D 0;
> +
> +				/*
> +				 * unmap_poisoned_folio() cannot handle large
> +				 * non-hugetlb folios. Split pure anonymous LRU
> +				 * folios to order-0 so the next pass can
> +				 * migrate healthy subpages and unmap the
> +				 * poisoned one; abort with -EBUSY for
> +				 * file-backed or swapcache folios to avoid
> +				 * leaving poisoned pages cached across offline.
> +				 */
> +				if (!folio_test_lru(folio) ||
> +				    !folio_trylock(folio))
> +					goto put_folio;
> +
> +				if (folio_test_large(folio) &&
> +				    folio_test_lru(folio)) {
> +					if (!folio_test_anon(folio) ||
> +					    folio_test_swapcache(folio))
> +						ret =3D -EBUSY;
> +					else if (folio_ref_count(folio) =3D=3D
> +						 folio_expected_ref_count(folio) + 1)
> +						split_ret =3D split_folio(folio);
> +				}
> +				folio_unlock(folio);

[Severity: Low]
Should folio_contain_hwpoisoned_page(folio) be rechecked after acquiring
folio_trylock(folio)?

CPU0                              CPU1
memory_failure()                  do_migrate_range()
  TestSetPageHWPoison(p)
                                    folio_contain_hwpoisoned_page() =3D=3D =
true
  folio_lock(folio)
  hwpoison_filter(p) =3D=3D true
  ClearPageHWPoison(p)
  folio_unlock(folio)
                                    folio_trylock(folio)
                                    /* hwpoison not rechecked */
                                    ret =3D -EBUSY  <-- healthy folio rejec=
ted

A healthy file-backed or swapcache large folio can then fail offline_pages()
with -EBUSY and log a misleading hwpoison warning, or a healthy anonymous
THP can be split needlessly.  Rechecking folio_contain_hwpoisoned_page()
under the folio lock avoids acting on the stale check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224110420.1256=
975-1-zyhengzhang@gmail.com?part=3D1
