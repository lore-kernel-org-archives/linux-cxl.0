Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248329;
	b=NQuMXZKvGNaxjEACFXe4PJyhCHE7oeMpvqgjI7QuSUT71CPiB4ltAuxp8mY8Ym+fiK2H
	 +hGE/b5DLzEEvFQyzNHahsPp/3nvcC0poBx/Vr5RfNHbFUqKYbPK6Q8+MxWEWGXS1dCGx
	 q0mxnGrPoOgSg8ZYUIgoHeSM2iermwuM/tdPQI02cXyoJMLGibACG/fA0yVfQUoGC+BDG
	 q6mrkPaLhquGv9EzYg4K603RbAfD2DgDUi60mIM0+uzP+2Xgy9l454by8e2tknEO9eydp
	 Qrm2V/hl881dzSFj/9p92AokqinQ29PiR6CgJYextrg3uRBW/oeUj56PLCoGv92so9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248329;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qyGrppwqNUVUj3BDDij8Ou7ATppespxBnd1fDqSmDus=;
	b=QO+Np58GIlEM4U/hpEP8Bz3XWcsyRdqR89G9uuMANoVqSImMRBw1QEU/CNCdHnSUHw3x
	 iOEFGRClkebUtp4lPjS1pbXhYcAWYAqEj+QdwohOObRB8ywg/6TvNwu3RyQRC5UxMyBfO
	 oY4KjbwskMfQkb8Y+VxGfZDxPUCW0P52azIe0tGVCu925pplJt5yo9721XzX4Mf/rKJCD
	 MxNcjnLIGncCdqfPYne7JSte9JdqicAxJKS+fxkP540/CSGk+d22bbb2WIzZLqT+xIxE3
	 Eve5l0hbYiin3G3iq5ivsX4rk29weB5zQGA+cpQuLpB4RLuK52G8DK8iRgXAYdmGMUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oEwKW8D4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38202606A31D
	for <linux-cxl@vger.kernel.org>; Mon, 14 Dec 2026 11:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oEwKW8D4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3FF91F00936;
	Mon, 14 Dec 2026 11:38:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248329;
	bh=qyGrppwqNUVUj3BDDij8Ou7ATppespxBnd1fDqSmDus=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oEwKW8D4AEVA2tagq4oQPSd3Y4FP8Za/GHMyCCISHIHda/pJqSAajXb10Pm0/OE1R
	 5QLYEmUMUWgNDb9FuBk4FVfRQSafFCBdfP5bGOQbyCoG3or7xMQTKc22PVHWucMwiQ
	 7fTOMOvpQVeQT92QraohQZXcL79nKQ+dsYvDJqbo5oH5JNIZOvRel3JqaVl65w+NLY
	 ZRpcHcBcZPG1TYPsVdC3zgGN8q3GnmZ/An0cqJl/XGhGDRyqr+4wKWbvdEFFYuqwTm
	 VeUWRH8eyehGWdziRtwwpvwM3gc6AOV4rAaQ98wZGJaGCZEGadiKAn/1qV5DxKAe2P
	 nJX2vxRAjVkOg==
Message-ID: <sashiko-outbox-268454@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] tools/testing/cxl: Fix Get Poison List length unit
 conversion
Reply-To: sashiko-reviews@lists.linux.dev
To: "Richard Cheng" <icheng@nvidia.com>
Cc: linux-cxl@vger.kernel.org
In-Reply-To: <20261214112821.69721-2-icheng@nvidia.com>
References: <20261214112821.69721-1-icheng@nvidia.com>
 <20261214112821.69721-2-icheng@nvidia.com>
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
Date: Mon, 14 Dec 2026 11:38:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] cxl/test: unchecked u64 multiplication overflow in
  mock_get_poison()
--

commit 72f3d47a407be507b218b8f672ba2251c5dcc636
Author: Richard Cheng <icheng@nvidia.com>

tools/testing/cxl: Fix Get Poison List length unit conversion

This commit multiplies the Get Poison List input length by
CXL_POISON_LEN_MULT in mock_get_poison() to convert it from 64-byte units
to bytes before filtering injected poison records.

> diff --git a/tools/testing/cxl/test/mem.c b/tools/testing/cxl/test/mem.c
> index c740372bdaaa5..f6cd62329af8d 100644
> --- a/tools/testing/cxl/test/mem.c
> +++ b/tools/testing/cxl/test/mem.c
> @@ -1176,7 +1176,7 @@ static int mock_get_poison(struct cxl_dev_state *cx=
lds,
>  	struct cxl_mbox_poison_in *pi =3D cmd->payload_in;
>  	struct cxl_mbox_poison_out *po;
>  	u64 offset =3D le64_to_cpu(pi->offset);
> -	u64 length =3D le64_to_cpu(pi->length);
> +	u64 length =3D le64_to_cpu(pi->length) * CXL_POISON_LEN_MULT;
>  	int nr_records;
> =20
>  	po =3D cxl_get_injected_po(cxlds, offset, length);

[Severity: Low]
Can multiplying pi->length by CXL_POISON_LEN_MULT overflow u64?

When raw mailbox commands are enabled via debugfs raw_allow_all, a raw Get
Poison List request with pi->length >=3D (1ULL << 58) wraps length modulo
2^64, causing cxl_get_injected_po() to return an incorrect poison list
instead of rejecting the invalid length.

Using check_mul_overflow() to reject overflowing lengths would avoid silent
wraparound.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214112821.6972=
1-1-icheng@nvidia.com?part=3D1
