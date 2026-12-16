Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386120;
	b=bWxjVBO7tsAcWYJjNKbiFH9ss3+VspBj5ndx58canYAvLAJuyVDdXtowtEm+wtSiTYcL
	 CfNI9CY3nnHlNX0VeU8T5NRXUUdim+sWWAPGVcJxVO6Xm6EvaagmEtnCY79QNY+lRA9CF
	 QK5WTDXPm4fUBZG6GQPyVinQBxAHitvq9LuGkzGFzVFse3WvvG1ixtPjT2BhAqyPok+W4
	 qZALC3YSioK8a9sLSR/K7PJcfCgK9O9eVT6nG4BzzKRttE2JODRXJHagSR1r0tLOrOxzd
	 AfVXsSMlSUG1sVgH1pU++t31WegMCbzHHdvZNrwG/3NsfsGgU+slCqGw+mwVDeut3Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386120;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GMHlrbwfXYuKslxetRnpXvnVUYHj0gWRGZ6NW9yZYFc=;
	b=q9ti+i79nhFemPgpDtFOKEgGjuGLU8NfVbp+Ej3B9g0aRaQaL+O39bP4TvnFcfNl+S4a
	 SUuEyXzhX1ea01cdAAbPnPjd4BSo0EY0TJeEYCY6OmqU2UofSyNty/TVvWWnb4+lcrnTH
	 dTrSMHMCUUt4E/9ml1hvSi2R8EUYQBZ59Gx3nV6MrYINBGqZ2n5rPfd8BWN7Am94DyEa1
	 wX7zcm+2BAG0RD+u/tqG//7bPsJ143QfaTJBfwWswBXLgmK1CPpIqfKfeaB8CTJfnoms1
	 JP7UPfmiXdovZzesc+sPP+otDFq3FNysEwH5JfXwEGM20oqkAB558SMThnvXOW7R91w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUVU5HJC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D23A4606A31D
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 01:55:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUVU5HJC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 531F71F00936;
	Wed, 16 Dec 2026 01:55:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386120;
	bh=GMHlrbwfXYuKslxetRnpXvnVUYHj0gWRGZ6NW9yZYFc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=FUVU5HJC9PRwO1ouuRr2ieGyHApeSqB0v5QTNvMH8587VMTZUgum9WpfRl3F9X3DS
	 BjK9OYfJn6hVG7NNX9n97n5HwcmlA2AAelAqEXFECFhExFb4dUCFqLQ5dk28mk4DAR
	 Ry0IDbHnDzU7BodHQyur9WFjghSPx1QdyUMVDyC5HQeRL3qdZUzahAzyiMm79xVg9J
	 iEDe2qok0knYnRElnI3GElokO2hNIb4J7MHClakoZQsGy8aQaMgfFpHAm8J6sXmLUr
	 BK/0JyxLddu4XFMJsSKyOEa9x8d41KCFlxsSnf9HC9QUUjUZ+FeS1cXS9i35OeaN8m
	 NotAf+XKLJ4qg==
Message-ID: <sashiko-outbox-271828@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 07/20] cxl/extent: Validate DC extents against their
 partition
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anisa Su" <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org
In-Reply-To: <20261216014157.17959-8-anisa.su887@gmail.com>
References: <20261216014157.17959-1-anisa.su887@gmail.com>
 <20261216014157.17959-8-anisa.su887@gmail.com>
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
Date: Wed, 16 Dec 2026 01:55:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] cxl/extent: cxl_validate_extent() reads mutable cxled->part
  shareability
--

commit b0396c15aea7933ee8e5d8bdfff647bc93188dab
Author: Ira Weiny <iweiny@kernel.org>

cxl/extent: Validate DC extents against their partition

This commit extends cxl_validate_extent() to check shareability rules
for incoming Dynamic Capacity extents using the endpoint decoder's
partition, rejecting null tags on shareable partitions and non-zero
shared_extn_seq on non-shareable partitions.

> diff --git a/drivers/cxl/core/extent.c b/drivers/cxl/core/extent.c
> index ed638b94267e6..33e34d0bc0a4c 100644
> --- a/drivers/cxl/core/extent.c
> +++ b/drivers/cxl/core/extent.c
[ ... ]
> @@ -199,6 +201,22 @@ static int cxl_validate_extent(struct cxl_memdev_sta=
te *mds,
>  		return -ENXIO;
>  	}
> =20
> +	/* The decoder's partition says what its extents carry (Table 8-230) */
> +	import_uuid(&uuid, extent->uuid);
> +	if (mds->cxlds.part[cxled->part].shareable) {
> +		if (uuid_is_null(&uuid)) {
> +			dev_err_ratelimited(dev,
> +					    "DC extent DPA %pra: shareable-partition extent has null tag (f=
irmware bug)\n",
> +					    &ext_range);
> +			return -ENXIO;
> +		}
> +	} else if (le16_to_cpu(extent->shared_extn_seq)) {
> +		dev_err_ratelimited(dev,
> +				    "DC extent DPA %pra (%pU): non-shareable partition but shared_ex=
tn_seq=3D%u (firmware bug)\n",
> +				    &ext_range, &uuid, le16_to_cpu(extent->shared_extn_seq));
> +		return -ENXIO;
> +	}

[Severity: Medium]
Can cxled->part diverge from the partition backing cxlr here?

mode_store() -> cxl_dpa_set_part() only checks CXL_DECODER_F_ENABLE, not
cxled->cxld.region.  Writing decoderX.Y/mode after cxl_region_attach()
and before commit_store() overwrites cxled->part, and __commit() never
revalidates it against cxlr or cxled->dpa_res.

When that happens, cxl_validate_extent() applies the inverted
shareability rules: on a shareable region whose cxled->part was switched
to a non-shareable partition, null-tag extents are not rejected and
valid shared extents with a non-zero shared_extn_seq fail with -ENXIO.

Checking cxlr->shareable here (matching the cxlr->mode check earlier in
the function) avoids depending on the mutable cxled->part, and having
cxl_dpa_set_part() reject decoders with cxled->cxld.region set would
prevent the divergence.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216014157.1795=
9-1-anisa.su887@gmail.com?part=3D7
