Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620730;
	b=pUGmcai+O0RymDM/VMokNdc75q8avO6avpNs3/BE1F8vNOS0Zse0FPPSR8QBLoHZUt6o
	 m/s1tFCq9Ie0JdVbFVGBgg9J3S84g0rDiabJ6yH5jCd7gDgMFR/UE4d5sNU7FOyzmvMpM
	 2DS8L9eKlEqgPVBk/sNMH2gJDwZ+mCb/FvkxzNuJ/1vwlV+PxaK5i9eDxuBkUEUM8QuQs
	 EMsoTA0wfhkALU/p8hyQPQ9MdA7pL3J/dUt5/6tWcZOCMBQTXfEIBiqOjyxW92sf950j4
	 j2h6Q/mpNRE72bryqlSxLVJW4aF+wrzIiTHGDL1XY79R4DKuvutdnupRnSJiJDdDgVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620730;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=rUwfGk+/6iUaq2iidxuTgFVUc+qEG1r1rhGoWCLei1U=;
	b=mCMsTV+2xXoieb9qF7ff/h2cbFVY1mZXh++bcX8PZaH5w6ZRCyvFvxcNblMC8SrDuxES
	 GyXG/t462vOW1BNwlL958HO8+HzxOYEit+fF1223dvSQlUyvSWQGTZY/mMW1n/gvKs6zS
	 zzt4V333K2o/SLz8NiMkImu3t7w1ER5G2hpAgqrKwjL59VEnbQNPTEgoE8JD2uP3hGpDB
	 kZkM7idD7FE7y+n/qIVduWwRHi5/2W6B8RkQR5Mzh0SDseDS1fAkAIeXPnk9WdfK7L3Xn
	 6Na2cV4KUuN4O4F4jZE9rUm1IbrxWeYfGNtzQX/y+IdZhOV99v+ZirqlNXFkpokt1+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NRfd/dcf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E24CF606A33C
	for <linux-cxl@vger.kernel.org>; Mon,  7 Dec 2026 05:18:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NRfd/dcf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE1221F00A07;
	Mon,  7 Dec 2026 05:18:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620729;
	bh=rUwfGk+/6iUaq2iidxuTgFVUc+qEG1r1rhGoWCLei1U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NRfd/dcfX+95Pji/tfG4oOX4yFgPiwB4HmFac0fSRoOOcA/6ktsvHvAYlFqHnMoii
	 Vm4c5DjJkzOTmUN77AYlkoulz490DaDp4DbGESZuw92x1+5EV75OSNylPtv99hgzKV
	 o8PqnDaixpJ+IV+ohlCTubo4z5YRMVmY1KCHiH+Lc2X/gkAsRdIgQCozm1zflm0T/7
	 w7U7PWZ3kGvDknP/YyIj+5EshwljSFArmKHLYaeF8I9dsk4tzJSgWtDBGkLUD7i2nW
	 ozkiNdqV7m42Upxkk3Gvoit3P2gDa9+ZgiQy6QOiNK/JPlc6OlLaQE/phewRKUpsv8
	 rWE3Fy2S6s1ZA==
Message-ID: <sashiko-outbox-253338@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 3/4] cxl/region: Start unmapped poison scan at the
 committed decoder boundary
Reply-To: sashiko-reviews@lists.linux.dev
To: "Richard Cheng" <icheng@nvidia.com>
Cc: linux-cxl@vger.kernel.org
In-Reply-To: <20261207045420.24585-4-icheng@nvidia.com>
References: <20261207045420.24585-1-icheng@nvidia.com>
 <20261207045420.24585-4-icheng@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:18:49 +0000
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] cxl: cxl_get_poison_unmapped() underflows if cxled->part
  mismatches dpa_res
--

commit aabc4e4891b1a2d3eff996ea8a44b4e7a7e98bef
Author: Richard Cheng <icheng@nvidia.com>

cxl/region: Start unmapped poison scan at the committed decoder boundary

This commit updates cxl_get_poison_unmapped() to resume scanning the
handoff partition at ctx->offset instead of after its last child DPA
allocation, and resets ctx.offset alongside ctx.part in
cxl_get_poison_by_endpoint() when falling back to partition 0.

> diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
> index df663f925967d..1899c866d92fe 100644
> --- a/drivers/cxl/core/region.c
> +++ b/drivers/cxl/core/region.c

[ ... ]

> @@ -2950,10 +2949,8 @@ static int cxl_get_poison_unmapped(struct cxl_memd=
ev *cxlmd,
>  	 */
>  	for (int i =3D ctx->part; i < cxlds->nr_partitions; i++) {
>  		res =3D &cxlds->part[i].res;
> -		for (p =3D res->child, last =3D NULL; p; p =3D p->sibling)
> -			last =3D p;
> -		if (last)
> -			offset =3D last->end + 1;
> +		if (i =3D=3D ctx->part)
> +			offset =3D ctx->offset;
>  		else
>  			offset =3D res->start;
>  		length =3D res->end - offset + 1;

[Severity: Medium]
Can length underflow here if cxled->dpa_res no longer lies within
cxlds->part[cxled->part].res?

Before this change, offset came from res->child or res->start, so it
was always within [res->start, res->end + 1].  Now offset comes from
poison_by_decoder(), which sets ctx->part =3D cxled->part and
ctx->offset =3D cxled->dpa_res->end + 1.

On a dual-partition ram+pmem device, cxl_dpa_set_part() only checks
CXL_DECODER_F_ENABLE, so mode_store() can switch cxled->part to ram
after dpa_size_store() allocates cxled->dpa_res in pmem.

cxl_region_attach() only checks the mode of cxled->part, so the decoder
can still attach and commit.  cxl_get_poison_unmapped() then sees
ctx->offset above res->end + 1, causing res->end - offset + 1 to
underflow and pass a wrapped length to cxl_mem_get_poison().

In the reverse direction (allocating in ram and switching mode to
pmem), ctx->offset < res->start issues a single poison query across
both partitions.

Rejecting partition changes in cxl_dpa_set_part() while cxled->dpa_res
is set would preserve the invariant this loop relies on.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207045420.2458=
5-1-icheng@nvidia.com?part=3D3
