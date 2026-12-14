Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248529;
	b=xDL7UmP+hPebjol7poJNAziqZA3UPPSGvE+UCuSYYKtor2xIOUenQSJ7zcpVABWmj5mS
	 bUnBGiJi3vtazMwVQCMApd4O0zAnf0wrG68uS9WxCKT+JXuwNvoEY/y2t6flycMs7bm83
	 reWsBwBtYuCvnQyhbUdsN1T2nDO7nxlZyVuG0/LhgjHTYYUlUtkPaLbkcmQywB+zEuhyF
	 wf39Y9Kax16Hb45AajkDuAj8MmQJlJ9SDv7kCmuGUqQGkzGBHvqhi/7pm/d+/MPl1SC+P
	 KuHDSbC1/6djOjgOttNZ9cELeczbsJqUzragFLOzfrtavLNwebwE/VP+o3yT2GIdt8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248529;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sBhMgtC47ov7crx3NUhmYOVDnMq1snb3FjJe+le9ejQ=;
	b=gFjv27C/sdMGp5KePOiCI3Oz7RNiVUXEvuIoFpUy2P01WxUqkKTiGsy+CWfKnCQMqLYt
	 vde0LkiGvXQHcBoE+KFZX+t6qBvlTcKOt3fSXI+PPJDCFEGI6uiNE4vMdOEsSFSw4oLM2
	 r3REZ7inx60X+oggz05ezY1c8t4qOslwiBRK91iyAUL+1AzDWj+17G/T3qsY+1Yb+0R0e
	 EZXgIImaRArjRfZzmJaMX4mVCpo5D4IeyLE//uczdEbQMLuaORwelPmSks3ZcaL4shD5N
	 Mekx1O2OVtysXOf11Hl/YXT/eZRCPtJ8hwh6nZCb5xDf581RnLoiZ7tu9513S5AaRzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FE5W0Rl+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E9AB606A31D
	for <linux-cxl@vger.kernel.org>; Mon, 14 Dec 2026 11:42:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FE5W0Rl+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B5B11F01563;
	Mon, 14 Dec 2026 11:42:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248529;
	bh=sBhMgtC47ov7crx3NUhmYOVDnMq1snb3FjJe+le9ejQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FE5W0Rl+zGSRbdCiRhaYV7Vz30edP07b7lV9xzvkIvc8ZufRuSo8NJgfGBFnNe9mC
	 loj0fVHYo/HpmbI0PtiqcXDHTrsxcpkCh9GEBpaaRGRX83o7nH6c6WAGQfLIBCm+QU
	 ZWev+PrDlJyYm+mKsEWDrSkMXSSGJzUAEnGqnvR37cy361MoyusUyDjgXisV7jE6Em
	 gVO8n2buGtdZTbpgJRjxKuWTAd98JP4G+rUrUi6ydkiAND6S7ymcEzam9U4Y76npEQ
	 wngzQXogRNSbdj3SZklvne/QiOBOmqqstlNRtcC+DeixVUHZqyPVSivsWCH4Br3ceU
	 6SsbfP4pFVMHQ==
Message-ID: <sashiko-outbox-268462@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] tools/testing/cxl: Fix range underflow in mock Get
 Poison List
Reply-To: sashiko-reviews@lists.linux.dev
To: "Richard Cheng" <icheng@nvidia.com>
Cc: linux-cxl@vger.kernel.org
In-Reply-To: <20261214112821.69721-3-icheng@nvidia.com>
References: <20261214112821.69721-1-icheng@nvidia.com>
 <20261214112821.69721-3-icheng@nvidia.com>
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
Date: Mon, 14 Dec 2026 11:42:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] cxl/test: u64 multiplication overflow scaling pi->length in
  mock_get_poison()
--

commit 188be271d72b1628639882ecd0a58d247f4beda1
Author: Richard Cheng <icheng@nvidia.com>

tools/testing/cxl: Fix range underflow in mock Get Poison List

This commit changes the upper-bound DPA check in cxl_get_injected_po() from
an inclusive end-address calculation to a distance comparison against length
so that zero offset and length do not underflow.

> diff --git a/tools/testing/cxl/test/mem.c b/tools/testing/cxl/test/mem.c
> index f6cd62329af8d..d5cb873e2d0ae 100644
> --- a/tools/testing/cxl/test/mem.c
> +++ b/tools/testing/cxl/test/mem.c
> @@ -1153,7 +1153,7 @@ cxl_get_injected_po(struct cxl_dev_state *cxlds, u6=
4 offset, u64 length)
>  		if (mock_poison_list[i].cxlds !=3D cxlds)
>  			continue;
>  		if (mock_poison_list[i].dpa < offset ||
> -		    mock_poison_list[i].dpa > offset + length - 1)
> +		    mock_poison_list[i].dpa - offset >=3D length)
>  			continue;
> =20
>  		dpa =3D mock_poison_list[i].dpa + CXL_POISON_SOURCE_INJECTED;

[Severity: Low]
Can length still wrap before reaching this check when mock_get_poison()
scales pi->length by CXL_POISON_LEN_MULT (64)?

In commit "tools/testing/cxl: Fix Get Poison List length unit conversion",
mock_get_poison() multiplies the raw userspace pi->length by 64 without
overflow checking.  A raw CXL_MBOX_OP_GET_POISON request with pi->length
set to 1ULL << 58 wraps length to 0, returning no records for a huge range.

Using check_mul_overflow() in mock_get_poison() would avoid this wrap-aroun=
d.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214112821.6972=
1-1-icheng@nvidia.com?part=3D2
