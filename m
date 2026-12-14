Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248524;
	b=iTSVS7PWIr8TNF1jhMphNHRgTbKbwE8bnz7aVAAz0N3ssXYkjPWzp/NIfK0fBjCjxKTZ
	 hwm/20GzXkgcTnfvQuywiL5H2T89w9eE0KOPVbG8iAIoJHSEUpQ8UHP4rGSk72WUekUHd
	 0uksNPyBGgU7UIButjh93ceh9EKhO/OR5r4s2wqhYSORP5BLa68MTwb7ihn60+ZVkFZ5z
	 pX+aloX0alay7r3rUpsr6Yjvk5Wvz6vQg3TtVdPa+iHAlhoqhUlyMY+pi9X6UzOTj4bNM
	 Zy/gHX8OC/Z1eJTXYRLNq/GK/SRsAjkJrbl4AHk/BWJL6mvU2id6GCK3WJXXoA21luw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248524;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WZmtHkiFAIHcyOndqcR1Yf52JqK+zrqpT2Xd842pnlI=;
	b=n345rtaD9CVRCxRhMtGQgqdUUQmso/Su9JY9obz3UkdXQ3Y+Nh32D/UbQ7ut+Ln/W7PQ
	 D1yfQWOm4ANw2icbM0a5fbF3nZzDsaE1NvQaO6E7/2D03tCUeW0TILpwwlqnfQG/juu10
	 vgVghUsqKn/pEi+905OHzb7qc3mPvZXnaZKNyLsyveqDf41qMSXrxOz49EJhli9kAippv
	 iV+CA1N+3mRp5sMsjNfl2RVk342SjTBuviXeLIFrDzWV9yinbKIEZQNAthCHzL255IwVv
	 SKMYhdoSqRwagQXnvKrnvjZk2DkG6ZgBi03V7yu3cC56uSOG5ePGc09KA/R9uP0w/TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cCLv9hXR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0605B606A31D
	for <linux-cxl@vger.kernel.org>; Mon, 14 Dec 2026 11:42:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cCLv9hXR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 745B81F00936;
	Mon, 14 Dec 2026 11:42:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248523;
	bh=WZmtHkiFAIHcyOndqcR1Yf52JqK+zrqpT2Xd842pnlI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cCLv9hXRVC6XnnCZQINGe0nTcI4E/FNjdO3h54rUoCih0B4D+Cfzxh8lAfGx87QdE
	 2WT7Ax15j0soAncNKTu8qdYMzlpPZSarGi2HxkvuIx5ZlkAeXioA++4mqfijkYyiZ5
	 KJJ74ZItYO2pszsFf26M/SX4asPLDovmpk8avUbDPOxQvi1JvskTVETtjNSMgY+ih9
	 FIoHEC0puSyiyl6z374BpESQ/3cUtQhVuEHmRhC68PoY7gzPZWHTVpAkPK0XTxyqDx
	 pPufeack40plG19rqyKIQ3u5ZWNSXZpnUt+5zza4rfDhhhtn+rbSysW91gjKkjibY8
	 djrLeq0z0IlUQ==
Message-ID: <sashiko-outbox-268461@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] tools/testing/cxl: Validate input size for mock
 poison commands
Reply-To: sashiko-reviews@lists.linux.dev
To: "Richard Cheng" <icheng@nvidia.com>
Cc: linux-cxl@vger.kernel.org
In-Reply-To: <20261214112821.69721-4-icheng@nvidia.com>
References: <20261214112821.69721-1-icheng@nvidia.com>
 <20261214112821.69721-4-icheng@nvidia.com>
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
Date: Mon, 14 Dec 2026 11:42:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] cxl/test: Fixes tag for mock_get_poison() cites wrong commit
- [Low] cxl/test: u64 overflow scaling pi->length in mock_get_poison()
--

commit 2128daf766688719c7ab9a481b369250eb4334af
Author: Richard Cheng <icheng@nvidia.com>

> tools/testing/cxl: Validate input size for mock poison commands
>
> A raw mailbox request with a 0-length or undersized input payload can
> cause a NULL pointer dereference or an out-of-bounds read in the mock
> Get, Inject and Clear Poison handlers.
>
> Check cmd->size_in against the expected payload size before accessing
> any input fields and return -EINVAL on mismatch.
>
> Fixes: 371c16101ee8 ("tools/testing/cxl: Mock the Inject Poison mailbox c=
ommand")
> Fixes: 6ec4b6d23e3a ("tools/testing/cxl: Mock the Clear Poison mailbox co=
mmand")
> Fixes: 8eac7ea72593 ("tools/testing/cxl: Use injected poison for get pois=
on list")
> Signed-off-by: Richard Cheng <icheng@nvidia.com>

[Severity: Low]
Should the Fixes tag for mock_get_poison() be:

  Fixes: f8d22bf50ca5 ("tools/testing/cxl: Mock support for Get Poison List=
")

mock_get_poison() already dereferenced pi->offset without checking
cmd->size_in in that commit, before 8eac7ea72593 ("tools/testing/cxl: Use
injected poison for get poison list") rewrote it.

> diff --git a/tools/testing/cxl/test/mem.c b/tools/testing/cxl/test/mem.c
> index d5cb873e2d0ae..e381a30624f9b 100644
> --- a/tools/testing/cxl/test/mem.c
> +++ b/tools/testing/cxl/test/mem.c
> @@ -1175,10 +1175,14 @@ static int mock_get_poison(struct cxl_dev_state *=
cxlds,
>  {
>  	struct cxl_mbox_poison_in *pi =3D cmd->payload_in;
>  	struct cxl_mbox_poison_out *po;
> -	u64 offset =3D le64_to_cpu(pi->offset);
> -	u64 length =3D le64_to_cpu(pi->length) * CXL_POISON_LEN_MULT;
> +	u64 offset, length;
>  	int nr_records;
> =20
> +	if (cmd->size_in !=3D sizeof(*pi))
> +		return -EINVAL;
> +
> +	offset =3D le64_to_cpu(pi->offset);
> +	length =3D le64_to_cpu(pi->length) * CXL_POISON_LEN_MULT;
>  	po =3D cxl_get_injected_po(cxlds, offset, length);

[Severity: Low]
Can le64_to_cpu(pi->length) * CXL_POISON_LEN_MULT overflow u64 here?

With CXL_POISON_LEN_MULT equal to 64, a raw CXL_MBOX_OP_GET_POISON request
with pi->length set to 1ULL << 58 wraps length to 0.  cxl_get_injected_po()
filters records using mock_poison_list[i].dpa - offset >=3D length, so valid
poison records are silently omitted from the result.

check_mul_overflow() could detect this and return -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214112821.6972=
1-1-icheng@nvidia.com?part=3D3
