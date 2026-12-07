Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630591;
	b=eWf9HjHIv70jNO1UEWe6y5+QFIwZ0kqOW22xecxmRSQKO/Cl9xM15nkGQS1El+kqer3j
	 QkgIKDlH9UxIDyw78iDhB8REcilk3n/+4HeBKqr5SC0STaSMMQou5anWKvP46IMvFHvfg
	 FMRRZkHKv9FgdukAgttgd+i/JeedWldB/YSCv0kedia68ubPwP7NQdEhtDSNu9UQ2ssRq
	 h9jsK0cNy59s3jgUwulhOYAyLfT5h8HJw1YEXGVpZjAKkPX/Yt1hpUyKVoVIPw9vBbP3e
	 k8zUWXqY09Heb9BLhpMMLEjxa13p5snbn4JyXeCtTSPTitcs/rCLgcCikmGn4Au3TfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630591;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=y1EE0L67Eu5ZxX8iYOnG9yA2zxjMi22UV0HoY6iYscA=;
	b=rxQXy7YnwhaYqWVwaFjrTSRiGaGrJvT6Var7Xi02nHiQ9eaULXyYjT0yvb8QI72Cik/r
	 CHXq3XrUPzxTJoT6O+iZGWFulsLcBmd6D0x1M+hR+3YsSrGzrxO9UCv41ZXy0jv4kf3tA
	 XAl7wDEMaZFtAsJORRztDas/E2TC3YKig5KdOWFEW9FE2++3rb5o1JkZABAaPGto3kRWH
	 twTbcxnQ7DMriqXsSrS4KrlCo+QLH64xxGkwTfqYxoFp/KzywQTCs5Py1Tph8BDQqLaws
	 FgHY1Kya3qA4oxSqRqT95Z2IB7Hl2YxYDRtmYeBsQ44YSDxobczceFLdNAyijue2J9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9yPsf9H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D0D8606A31D
	for <linux-cxl@vger.kernel.org>; Mon,  7 Dec 2026 08:03:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9yPsf9H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C06B21F0093B;
	Mon,  7 Dec 2026 08:03:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796630590;
	bh=y1EE0L67Eu5ZxX8iYOnG9yA2zxjMi22UV0HoY6iYscA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I9yPsf9H61KX+KdprsLr50FvCsRzT1AROAQ5j4sg4b9blXAAPMS2GFyALjt1TRP6W
	 u9dSiRdXDHoG9hdaxCs5qxNRqyoO6nqxw7BdrPQz936fGFfK/l6r2+5UqNmGPbVVBP
	 fiPX0hKIDHco3KAw5xdPcwqkldnBwDU0QLUbp2zbLE1STp+6r+U9fCQYpddeejvdPQ
	 /+MCl2gm3Z3KPl58BF69ROtRB93AUpCq9mQCIg/FNYpXUsJz147639M0EnLTlvdL4n
	 8JfKhbauyLHjxTFFiNr/k8eWZVc37hQew0TeECtaGSoSUbpH67vNIw3uB2gP/bS83r
	 Zfkzrd1CR/pkQ==
Message-ID: <sashiko-outbox-253530@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 3/4] cxl/region: Start unmapped poison scan at the
 committed decoder boundary
Reply-To: sashiko-reviews@lists.linux.dev
To: "Richard Cheng" <icheng@nvidia.com>
Cc: linux-cxl@vger.kernel.org
In-Reply-To: <20261207073519.66191-4-icheng@nvidia.com>
References: <20261207073519.66191-1-icheng@nvidia.com>
 <20261207073519.66191-4-icheng@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:03:10 +0000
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
- [Medium] cxl: unvalidated ctx->offset underflows length in
  cxl_get_poison_unmapped()
--

commit 1ec3f357b8606c1020ba25beae4b7bb8fe597255
Author: Richard Cheng <icheng@nvidia.com>

cxl/region: Start unmapped poison scan at the committed decoder boundary

This commit updates cxl_get_poison_unmapped() to resume scanning from
ctx->offset instead of after the last child resource of a partition, and
updates poison_by_decoder() to record ctx->offset and ctx->part after each
queried decoder.

> diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
> index df663f925967d..f4d63c3b1a345 100644
> --- a/drivers/cxl/core/region.c
> +++ b/drivers/cxl/core/region.c
> @@ -2937,23 +2937,17 @@ static int cxl_get_poison_unmapped(struct cxl_mem=
dev *cxlmd,
>  {
>  	struct cxl_dev_state *cxlds =3D cxlmd->cxlds;
>  	const struct resource *res;
> -	struct resource *p, *last;
>  	u64 offset, length;
>  	int rc =3D 0;
> =20
> -	if (ctx->part < 0)
> -		return 0;
> -
>  	/*
>  	 * Collect poison for the remaining unmapped resources after
>  	 * poison is collected by committed endpoints decoders.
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
Can length =3D res->end - offset + 1 underflow when cxled->dpa_res is not
contained in cxlds->part[cxled->part].res?

poison_by_decoder() sets ctx->offset =3D cxled->dpa_res->end + 1 and
ctx->part =3D cxled->part.  However, cxl_dpa_set_part() only checks
CXL_DECODER_F_ENABLE, so mode_store() after dpa_size_store() and before
commit_store() can point cxled->part at a different partition.

Neither cxl_region_attach() nor cxl_decoder_commit() verifies that
cxled->dpa_res lies in cxlds->part[cxled->part].res.  Switching a PMEM
allocation to a lower RAM partition before commit leaves ctx->offset past
res->end + 1, underflowing length in the Get Poison List mailbox command.

In the reverse direction (RAM allocation switched to PMEM), ctx->offset is
below res->start, issuing a single poison query across both partitions.
Rejecting mode changes in cxl_dpa_set_part() while cxled->dpa_res is set,
or validating ctx->offset against res here, would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207073519.6619=
1-1-icheng@nvidia.com?part=3D3
