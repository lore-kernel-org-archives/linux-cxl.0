Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934086;
	b=SQvLsue3l2Jy40rx5fmvZ/8cJFczstGH5g4EULRfLB9UfVdVIGcR9C7/WEzz3iBf7Xrx
	 BSKHY0JgDg8MBC/EMjPFlidGA/uZ8sRYjy3oNw5y7Qauam1AiDlQEAJ8ZKmc7vayIuBGN
	 SjR4Z84mJ3PYdHxY4RIlQlO9yMsD+WOjTl6l3+OI+9Sw4ck4TDiH6rXATkJwlJdngG5tI
	 mBTE/14vYtTcE16SHnUeEWYh2wsX/EFM9rPHyBoKZPJqPbxvvNq9Cyme9gI4ONOQ/6znm
	 r+hAsxpauF7hlNqVS1IyrJKQ49njBcWKOAnK+t4FGDfgqpq8sH/aEkt4MmNThoKd8Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934086;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ld4YQ+1et9/m3LIi9xzGiPJqR6ziouwYJ4AbbSa0v28=;
	b=t4pXiJP7rKYbXIZioNMobot5tzBZg2YI6Zf+KTnkep3B249FzREoWJVoQ2a3PgLmV/VB
	 FCkFKf91lmsDXnNx5PRaoGivUVcBKV/q4hGBkmM/4l5wqHbG2RBh6+AXYx4s4nKN+15oG
	 obEwN1wku6RPx84aEZqV6d5QxLrauDA+P/GsLyGZuw1AihOlRmMIKDcHwDU/kMvbQxVXj
	 WyFfO7Uz5bdgY/7oy47D77GTli6638y1mAWd2D1BMAiR813S6Qd/qRiFgauBE1bXXIDEC
	 GTERsZcHvdtJmTsqCT5597CT8m2e8oEjMM8NsnVIzXVeOP0y4e1Hye3Utu3hvwF1oYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvBFEg44;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C6F606A31A
	for <linux-cxl@vger.kernel.org>; Thu, 10 Dec 2026 20:21:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvBFEg44
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E96DD1F0092B;
	Thu, 10 Dec 2026 20:21:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934085;
	bh=ld4YQ+1et9/m3LIi9xzGiPJqR6ziouwYJ4AbbSa0v28=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZvBFEg442IGutsi1c/qqw1MXg3LJH0D0lxEJzJKoodqHtcMNsJFX5xhiqLGnKnzF9
	 TVpurlK88HwVw4T6LM1jex1hGtQy/kSQDYTjiY+tn5rfdsd9GNa6pVleA1t0raxt+e
	 s7cF1bmAvchD9X/RBj2OqOzU6YEGJe4NIRTtxSd5dMYbWYhTDP0KiGSsGpMtqIdbbX
	 tpOLVYQcxfu9nrGzijMb+4Gc6Q3+eWIhI/UTa9FlgqmP5s9kf0T0SOxTiNAK3h0k62
	 iTMGb+5Jn6NsQmmaoy0jsxVX30V+V5rNS61KKX277FmFcoHD7uB4eqKvRKKlBK+ejg
	 V/PQRfAMz/cuA==
Message-ID: <sashiko-outbox-262001@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] mm/memremap: call set_page_refcounted() after
 preparing the new page
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Michal Hocko" <mhocko@suse.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Jan Kara" <jack@suse.cz>, "Kiryl
 Shutsemau" <kas@kernel.org>, "John Hubbard" <jhubbard@nvidia.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Zi
 Yan" <ziy@nvidia.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Oscar
 Salvador" <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org
In-Reply-To: <20261209-set_page_refcounted-v1-4-9608eebc4f7d@kernel.org>
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
 <20261209-set_page_refcounted-v1-4-9608eebc4f7d@kernel.org>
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
Date: Thu, 10 Dec 2026 20:21:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/memremap: missing Fixes trailer for zone_device_page_init()
  race
--

commit 0fe9df9c77058272dcc59ab1ebbe2655fbce9e20
Author: David Hildenbrand (Arm) <david@kernel.org>

> mm/memremap: call set_page_refcounted() after preparing the new page
>
> Let's just be consistent and prepare the pages before exposing them
> to speculative refcount users like GUP-fast. Nothing should be
> broken right now, so this is not a fix.
>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

[Severity: Low]
Does this actually fix a GUP-fast FOLL_PIN race on large
MEMORY_DEVICE_COHERENT folios, rather than being a non-fix cleanup?

Unlike device-private folios, large MEMORY_DEVICE_COHERENT folios are
mapped by present PMDs (e.g. via migrate_vma_insert_huge_pmd_page())
and can be reallocated at HPAGE_PMD_ORDER via zone_device_page_init()
(as in lib/test_hmm.c:dmirror_devmem_alloc_page()).

On architectures where TLB invalidation does not wait for IRQ-disabled
GUP-fast (such as arm64), a concurrent gup_fast_pmd_leaf() with FOLL_PIN
on a stale PMD could observe refcount =3D=3D 1 before prep_compound_page()
sets PG_head and initializes _pincount:

CPU0                              CPU1
zone_device_page_init()           gup_fast_pmd_leaf() (stale PMD)
  new_page->flags.f &=3D ~0xffUL
  set_page_count(page, 1)
                                    try_grab_folio_fast()
                                      folio_has_pincount() =3D=3D false
                                      folio_ref_add(folio, ...)
  prep_compound_page(page, order)
    __SetPageHead(page)
    folio->_pincount =3D 0
                                    pmd changed -> gup_put_folio()
                                      folio_has_pincount() =3D=3D true
                                      _pincount underflow <-- ref leak

try_grab_folio_fast() takes the order-0 GUP_PIN_COUNTING_BIAS path,
while gup_put_folio() later sees a large folio with _pincount,
underflowing folio->_pincount and leaking folio references.

Should the commit message be updated to describe this as a fix and
include:

  Fixes: d245f9b4ab80 ("mm/zone_device: support large zone device private f=
olios")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-set_page_r=
efcounted-v1-0-9608eebc4f7d@kernel.org?part=3D4
