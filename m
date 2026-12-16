Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386492;
	b=lz5Esi9ZP4jx8EcMZow6O0KrFRqOJmvM76jW/PCVgxTGVUR+yAHyGKXndbQKU70O/Uqa
	 cXllHHkoNZ173KJ9cRNhwsfqyjTyvFodW351lMcLcbGby2wktmx6L7LNcu3nbVKiQ+dos
	 tUuMLhwDYvf+YY1JEA1y9XT1eklWKQXGFJSOrb5laZUkAGQTSn85oZNBDCNL5d7dZbqkS
	 6wjD6z0HTlWqgwi9iHVSSgdxcGE/xcmgw5DiJeEdiCFjQkU7wxDIzwGG/mCHMnM8i9SrO
	 v5JN+fdUSe6Y3X5chjQHS8uiV3Qd0+3ahaTPpmsfhGQsH2kp1dUgj/WDvmN220GnaBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386492;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HmXqxzoi2lQWHglBQKaKPt/8Blok0cKEwyD3Q8nSoK8=;
	b=SoiYHUxy4ftDlTTbZVTE4KpXrpWqVN19VGcSu5NW829ziBaP8Abu/NHr4yb9V7+jVqHt
	 vLBKYC2aw/iKpfhk60n+fzI3T/fkicd0JNdIiDpA3YmFyY4Cg5iF5iAM2HaH7DTp4hptM
	 ZTGoBSItZadSmaNZju4cDUTW6nkAOLCveL77yLTsRVJv9lmKhkn9Qu7clvwWvHFglfbvi
	 ke2I4zxgWYk1FGTVPbSMtsTTdg40hTkjWTGit+SdwuRSteat350ciJ2C6leeQuhbOfi2N
	 ciQRq4jOGKzv36B47Tz7Le42x3pN7mZlV7GUI2LA1PY3TpoYxJs29AKi36uuTHaKfgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ibQ2ECuJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 905A4606A31D
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 02:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ibQ2ECuJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D930F1F00936;
	Wed, 16 Dec 2026 02:01:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386492;
	bh=HmXqxzoi2lQWHglBQKaKPt/8Blok0cKEwyD3Q8nSoK8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ibQ2ECuJ4iKzph51X5HrZUrl14hnAfRECmOxsWoxlEqSvzJ2ZkKDMznPKc2G+VXQ/
	 lmvs/A/BcnoWWv1uHlDXL4xaJhVxHB7Cg5Ue6Ekb1eTuQ5YCOzkE+Pg4iCwBCu4+jj
	 qgfx1sQLrurKrOX6G/AQ5GlKCFORuh1tidU0g6JTAOwdVjWODaWegzOqAXNqGaEcd0
	 IwDWcdU/EXBEggC8W7nGeJj9h6sDXy68MicNSjmhO0fAQHMU7r8qo+AazpaMHSTyVI
	 y7ntBtPNXExlv4kNcfZKEUDEHGxqpmgdSno81Fk8oNzmzvCxZQ2Rr4ZzuSDVMAWqng
	 LJliW/lTetGHQ==
Message-ID: <sashiko-outbox-271843@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 18/20] cxl/region: Add create_dynamic_ram*_region to
 root decoders
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anisa Su" <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org
In-Reply-To: <20261216014157.17959-19-anisa.su887@gmail.com>
References: <20261216014157.17959-1-anisa.su887@gmail.com>
 <20261216014157.17959-19-anisa.su887@gmail.com>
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
Date: Wed, 16 Dec 2026 02:01:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] cxl/region: cxl_root_decoder_visible() ignores
  interleave_ways for DC
--

commit 1820a41773ed562c37faf7e565f849cfac32ff34
Author: Anisa Su <anisa.su@samsung.com>

cxl/region: Add create_dynamic_ram*_region to root decoders

This patch adds four create_dynamic_ram*_region sysfs attributes to CXL
root decoders so dynamic RAM regions can be created manually with fixed
shareable and read-only properties.

> diff --git a/drivers/cxl/core/port.c b/drivers/cxl/core/port.c
> index 4d0cefb412856..62a738c62147e 100644
> --- a/drivers/cxl/core/port.c
> +++ b/drivers/cxl/core/port.c

[ ... ]

> @@ -417,6 +421,13 @@ static umode_t cxl_root_decoder_visible(struct kobje=
ct *kobj, struct attribute *
>  	if (a =3D=3D CXL_REGION_ATTR(create_ram_region) && !can_create_ram(cxlr=
d))
>  		return 0;
> =20
> +	if ((a =3D=3D CXL_REGION_ATTR(create_dynamic_ram_region) ||
> +	     a =3D=3D CXL_REGION_ATTR(create_dynamic_ram_shareable_region) ||
> +	     a =3D=3D CXL_REGION_ATTR(create_dynamic_ram_ro_region) ||
> +	     a =3D=3D CXL_REGION_ATTR(create_dynamic_ram_shareable_ro_region)) =
&&
> +	    !can_create_ram(cxlrd))
> +		return 0;
> +
>  	if (a =3D=3D CXL_REGION_ATTR(delete_region) &&
>  	    !(can_create_pmem(cxlrd) || can_create_ram(cxlrd)))
>  		return 0;

[Severity: Medium]
Should these attributes be hidden when cxlrd->cxlsd.cxld.interleave_ways
is greater than 1?

On a host-bridge interleaved root decoder, a newly created
CXL_PARTMODE_DYNAMIC_RAM region can never be configured or committed.
set_interleave_ways() rejects val !=3D 1 for dynamic RAM and rejects
val =3D=3D 1 when cxld->interleave_ways > 1, so alloc_hpa() always fails.

Hiding create_dynamic_ram*_region when interleave_ways !=3D 1 and
rejecting CXL_PARTMODE_DYNAMIC_RAM in __create_region() on interleaved
root decoders would prevent creating unusable regions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216014157.1795=
9-1-anisa.su887@gmail.com?part=3D18
