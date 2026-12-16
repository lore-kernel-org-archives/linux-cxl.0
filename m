Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386044;
	b=fwSSEhg2ndRFdasFiD88mRPYjn1D9EUDXGhQkC322ZFeU0IT1VECtMCYUVmwlYfZD4wi
	 t/klFCyYX4OJRTUosiXEMOus8LgwnsgyHLTeCqchhHnCEK3a+mv1hDxPFsMO+sFsd1eI7
	 B/ragwlSXH5iqEjpbUNUrMtWVmel5mppnInErak75PZ/DhLSr3F64Y26Di4XhGGLhCwmd
	 0lGtUQ7AyBt16919kKsHAD97JgWf8Fh/k8uWfIYVLltmtQedbWeJPKE0c5xpD0URlK1my
	 UChztCnJdyhDPXWKPKRaiKXRVLWWH8CLSRYkwRexlj08q40Dl09rxXVbI3UjfQqC8Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386044;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S2TbclpvVpBwZ8KvgeLsmS7IrXTi76WmNzEoi7T4BY8=;
	b=1PtqQr0sz6iaRhEBmAexc/9qQhnaHt1RsLMmcWs7+a4i6VIyymVEFbvhnUavv5d+t1rW
	 IkVCXpbhPqQsXb2Bs4PkpDJ4bXHBXtOTZDPSKbv5Llot3tGMKC2VcgkRRAEM3wkGMW6J7
	 6Wl5PD9NRj7gOsHDcwT9wXEeaDxOwadtjfFf9a5iVj43B7mi+hlxxZbYWuTzzphb6CHDr
	 JjqQhsJpFwjCI2FcQWbloLK3P884VTW0xKV7gt0ldWX2EdaF+Q+rUWutCaLMi0pdV2zD7
	 LsgLq6WHTNFU8yHd2rOwPfpJZd9Butm2vF+guqqL2Jwa7krTSWoGWyPkNRO+bfR2MGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VCVftxtN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D5F606A31D
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 01:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VCVftxtN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7F3B1F01562;
	Wed, 16 Dec 2026 01:54:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386043;
	bh=S2TbclpvVpBwZ8KvgeLsmS7IrXTi76WmNzEoi7T4BY8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=VCVftxtNIS/GJb+/QtyJi2s+YDYXoinyAA2UXRFnHXHobs/07v+ILZUlr3MSnvvZT
	 n+v7ywXwgcqI/1k0d27+153lb8RHomhDBAXCiuZ2vgkULnCtyF+kKEZaKAXgyN5Z4s
	 nVZ53jhQHqWvBMUqHXtzguWomO3B4mDD9PgA7KJ9q0vTegBB/DiLLQYkFVB+Fj5/ax
	 R2jPGt1nWTVhrnq0bhyZu2p+JswGlHu7lqTnRPA+BvdjIjIe5VNQ/h+26VyACqhN4R
	 w61KMkUhET1m3ygHssPMYpjhjSNqIifpDAYhqeOu9w2WQXZweO4gt/iAkYhbzJRZH6
	 FG9MIT/FmfEFg==
Message-ID: <sashiko-outbox-271823@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 06/20] cxl/mem: Drop misaligned DCD extent groups
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anisa Su" <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org
In-Reply-To: <20261216014157.17959-7-anisa.su887@gmail.com>
References: <20261216014157.17959-1-anisa.su887@gmail.com>
 <20261216014157.17959-7-anisa.su887@gmail.com>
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
Date: Wed, 16 Dec 2026 01:54:03 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] cxl/extent: cxl_validate_extent() checks PMD_SIZE not
  memremap alignment
- [Medium] cxl/extent: cxl_validate_extent() ignores
  CXL_REGION_F_NORMALIZED_ADDRESSING
- [Medium] cxl/extent: dc_extent_build() underflows HPA under Normalized
  Addressing
--

commit 3668134f4ba8baa7a45a847b6815e5a56a0a6fa4
Author: Ira Weiny <iweiny@kernel.org>

cxl/mem: Drop misaligned DCD extent groups

This patch adds an alignment check in cxl_validate_extent() to reject DCD
extents whose host physical address or length is not aligned to PMD_SIZE.

> diff --git a/drivers/cxl/core/extent.c b/drivers/cxl/core/extent.c
> index ab234e61de45a..ed638b94267e6 100644
> --- a/drivers/cxl/core/extent.c
> +++ b/drivers/cxl/core/extent.c

[ ... ]

> @@ -178,6 +180,18 @@ static int cxl_validate_extent(struct cxl_memdev_sta=
te *mds,
>  		.start =3D cxled->dpa_res->start,
>  		.end =3D cxled->dpa_res->end,
>  	};
> +	/*
> +	 * The dax region maps extents at PMD granularity in HPA.  A DC region
> +	 * is 1-way interleaved, so the DPA offset maps linearly.
> +	 */
> +	hpa =3D cxled->cxld.hpa_range.start + (start_dpa - cxled->dpa_res->star=
t);

[Severity: Medium]
Does this HPA calculation break on regions with
CXL_REGION_F_NORMALIZED_ADDRESSING set?

Under Normalized Addressing (such as AMD Zen5 PRM Address Translation in
cxl_prm_setup_root()), cxled->cxld.hpa_range.start stays at the endpoint
normalized address, while cxlr_dax->hpa_range holds the translated SPA.

Because linear DPA-to-SPA translation is unsupported in that mode (as in
cxl_dpa_to_hpa()), this validates alignment against start_dpa instead of
the SPA that DAX actually maps, and fails to reject the extent.

[Severity: Medium]
Can dc_extent_build() underflow dc_extent->hpa_range.start when an extent
on a CXL_REGION_F_NORMALIZED_ADDRESSING region passes cxl_validate_extent()?

drivers/cxl/core/extent.c:dc_extent_build() {
	...
	resource_size_t dpa_offset =3D ext_range->start - cxled->dpa_res->start;
	resource_size_t hpa =3D cxled->cxld.hpa_range.start + dpa_offset;
	...
	dc_extent->hpa_range.start =3D hpa - cxlr_dax->hpa_range.start;
	...
}

On an auto-discovered DC region with Normalized Addressing, hpa is in the
endpoint normalized space while cxlr_dax->hpa_range.start is the translated
host SPA base.  When hpa is below that base, the subtraction underflows and
stores a wrapped offset in dc_extent->hpa_range, breaking DAX mapping.

> +	if (!IS_ALIGNED(hpa, PMD_SIZE) ||
> +	    !IS_ALIGNED(length, PMD_SIZE)) {
> +		dev_warn_ratelimited(&cxled->cxld.dev,
> +				     "DC extent DPA %pra (%pU): HPA %#llx or length not %#llx-aligne=
d\n",
> +				     &ext_range, extent->uuid, hpa, (u64)PMD_SIZE);
> +		return -EINVAL;
> +	}

[Severity: Medium]
Should this check align against max_t(unsigned long, PMD_SIZE,
memremap_compat_align()) instead of PMD_SIZE alone?

DAX allocation in drivers/dax/bus.c:alloc_is_aligned() requires alignment
to max_t(unsigned long, dev_dax->align, memremap_compat_align()), and
check_pfn_span() rejects ranges not aligned to SUBSECTION_SIZE (2 MB).

On architectures where memremap_compat_align() exceeds PMD_SIZE (such as
s390 with 1 MB PMD_SIZE), a PMD-aligned extent is accepted by the host and
then fails DAX mapping with -EINVAL, leaving unmappable dynamic capacity.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216014157.1795=
9-1-anisa.su887@gmail.com?part=3D6
