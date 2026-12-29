Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798568886;
	b=dwsvwH3ngqmW6TmyzOUO/aV8zaw3qepO82X6M54TrAD9n4+MN6rAeK66dNLtZeXrluZc
	 k3T3QhuM8UTKEiTOaZmINTkjY5/vS8e6hPK0+fG9wlYbxaya1sNkQBBAHduzpSQaZMYv9
	 1K67oJ6HuKIGu4Lu6RpQQB7TgWC5ND0eaVQfOVKDfhZuNBiQ2xmdXEfEzANKeZ40N4KFW
	 8jwxxOhvZaW8TVEz7OM7ILabGExO/HV6/oGe7E02Vr+C3sc/eYx3Juatnd7f0B2a/b0dA
	 k6LGwcS9lXr1SimPiMiiDF+clMR3tNa07RtUZxHK86Vb+fJxADvWFEvJOFoIlakVajA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798568886;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uGuw0lCb95u0EafM6SeG2UOq0HZ5ThQUx/ocFA7tnUc=;
	b=3MvXRfiQPYzZciP/DIwV9ccmcL3SlQdMwpRVWhTCzlJbMevaXtHX6xXUhtHNh4NH2gm/
	 TPl1+8f9Bpgc0kC0ugHEgV8gNiqZDc6iGxFouDxk2TUJycIi2/82hwk7gAO9MnwirIcu1
	 oAEnUi4DdIzk+acQGRsrL9yUH1zyzyd2xqMn6j1Bt98ziyfvwcAT4O1m3gb8s+doMQnUB
	 JvVlnqevwDNCQi/BCEHTj6m7jAI+1AzQbSqSeMhBHTxODKj1nH5UCYL4A7768g+NIj7RI
	 BwUyugBt5d8yYo2wAfHnD5Bko6l7OEQfmdELUGl8OZQ1F6fUaSOdfoOpqnCYgyT9/Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gVvpJWFo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66682606A682
	for <linux-cxl@vger.kernel.org>; Tue, 29 Dec 2026 18:28:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gVvpJWFo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1C011F000D9;
	Tue, 29 Dec 2026 18:28:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798568886;
	bh=uGuw0lCb95u0EafM6SeG2UOq0HZ5ThQUx/ocFA7tnUc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gVvpJWFohJ2bAsy4HlIx/fnfvzFeg3TnQLaXkg9Cdd9HdcgFeZj7tm9qLxLHcUjAz
	 QhZ9MnjjfdUhkH5uo9zue39pwvYwQvqvHxhn9jOWAhHM00BwzBre0dqxPg88QS8HrR
	 X2FtMAFqaEZ9GqlQFNDX5H0Nw9+EJ8B9bas/A81ebMHexW11KUI4caxkQ5lfaYFmYQ
	 DYX5drv89Y2ESRadTFfW/s+LoNh1LdMHmrdy1+2t3k8nE7UWsMaTwKegcS7ChIqH2c
	 86Q0pkrUgI12GI60N6a0KoDLNM0pKFZO1KAueT95UIWAapqQbXfg6ZHI1I2cIaJW1S
	 JGfUVtnVs/h7g==
Message-ID: <sashiko-outbox-291945@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] cxl/regs: Map component registers in a BAR the
 driver already owns
Reply-To: sashiko-reviews@lists.linux.dev
To: mhonap@nvidia.com
Cc: linux-cxl@vger.kernel.org
In-Reply-To: <20261229181217.1604355-6-mhonap@nvidia.com>
References: <20261229181217.1604355-1-mhonap@nvidia.com>
 <20261229181217.1604355-6-mhonap@nvidia.com>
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
Date: Tue, 29 Dec 2026 18:28:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] cxl: wraparound bypasses resource_contains() in
  cxl_map_component_regs()
--

commit d47cb7ffa3da18b759e0a760305ad2100a94a87b
Author: Manish Honap <mhonap@nvidia.com>

cxl/regs: Map component registers in a BAR the driver already owns

This commit adds cxl_reg_map_set_owned_resource() so a driver that
already holds a component register BAR can record it on a
cxl_register_map.  cxl_map_component_regs() then maps sub-blocks inside
that BAR via devm_cxl_ioremap_block() without requesting them again, and
rejects blocks outside it with -ENXIO.

> diff --git a/drivers/cxl/core/regs.c b/drivers/cxl/core/regs.c
> index 4b24ce6225fad..f70b609f0b936 100644
> --- a/drivers/cxl/core/regs.c
> +++ b/drivers/cxl/core/regs.c

[ ... ]

> @@ -240,7 +273,15 @@ int cxl_map_component_regs(const struct cxl_register=
_map *map,
>  			continue;
>  		addr =3D map->resource + mi->rmap->offset;
>  		length =3D mi->rmap->size;
> -		*(mi->addr) =3D devm_cxl_iomap_block(host, addr, length);
> +		res =3D DEFINE_RES_MEM(addr, length);
> +
> +		if (map->owned) {
> +			if (!resource_contains(map->owned, &res))
> +				return -ENXIO;
> +			*mi->addr =3D devm_cxl_ioremap_block(host, addr, length);
> +		} else {
> +			*mi->addr =3D devm_cxl_iomap_block(host, addr, length);
> +		}
>  		if (!*(mi->addr))
>  			return -ENOMEM;
>  	}

[Severity: Medium]
Can unsigned wraparound in DEFINE_RES_MEM(addr, length) bypass the
resource_contains() check when map->owned is set?

resource_contains() only checks r1->start <=3D r2->start and
r1->end >=3D r2->end without verifying r2->start <=3D r2->end.  When
cxl_probe_component_regs() reads a reserved HDM decoder count (such as
0xffffffff on link loss), cxl_hdm_decoder_count() returns -ENXIO and
rmap->size is stored as 0xffffff50.

On a 32-bit resource_size_t build, DEFINE_RES_MEM(addr, 0xffffff50)
wraps res.end below res.start while staying inside map->owned.  Unlike
devm_cxl_iomap_block(), where __request_resource() rejects end < start,
the owned path proceeds to devm_cxl_ioremap_block().

That returns -ENOMEM instead of -ENXIO on most architectures, and on
32-bit powerpc __ioremap_caller() wraps addr + size into a valid mapping
instead of failing.  Checking for offset overflow, length =3D=3D 0, and
res.end < res.start before resource_contains() would close this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229181217.1604=
355-1-mhonap@nvidia.com?part=3D5
