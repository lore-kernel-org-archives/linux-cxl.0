Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798568708;
	b=PgzNy/dS6tTua4DVPpSIyCWRhGXbECP5oDP4Ue2TQU3QgXEB7E3VTrhooI9eiE/3CIhp
	 8FgDe2QI3bTgQa3JJU59G3ewfj1TcfuFnDiDugF8Pv6JYUbYFzlV8vWLqXmRifsysKyoI
	 Qxh85nYfslwsZcqenLlInhUgTGSVbAjnBr/BtSMYFm5BCpdGfSykE/4UJH8HFAk3TIYQc
	 n5KJYBIjGyb7/P4B+x8qpW/WvEWSiUoxrOXPsEgHIQ0jzGeQEqrYqO4RRtsgzriQ6M2w/
	 QkeMRJSbFR0EveqYIIoAE6X+nW9czgaUiHUkyiafDL+jixNjW7wZNVUqkqZVwmTxiNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798568708;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ytIbaFyxclEbTKnQdUjY33Bcbf0774iPW9ljK7MRgCQ=;
	b=0NLTQ7nm3JKE369h2cmRfSiGWc5NMXCuXmTQF6mrYpG4MCBmWD1djTiLctfViPspm/L7
	 woWrTHOqGd6IE2IEn5vjCW9uK9cPfrSu8HSYIioJcFgQQMPhVTxppzamw2TJfmGGCIq9i
	 NDRbOyh6bZLWw8RE7qVN7JY56BsKjg3gnzwm9SBvN4dWVKYUrC2eNBOMA2kYOfxj8YkOB
	 bB/o2VEZNfXjQCiglrmECCEFY5UcVFE64APBnWKafcPmheW41UmSVDvpKs4O/3gBRBKrB
	 KOOcHd7ITC66S3wFfwDzXmcKHm4y2PWpZkYMuvtyk0lmLT1GXYjn/2nMc3au9MzJQNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aTDvz40g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C44A6606A31F
	for <linux-cxl@vger.kernel.org>; Tue, 29 Dec 2026 18:25:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aTDvz40g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53A9F1F000DA;
	Tue, 29 Dec 2026 18:25:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798568708;
	bh=ytIbaFyxclEbTKnQdUjY33Bcbf0774iPW9ljK7MRgCQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aTDvz40g1GIbvvzLTyZ201P7g0YTYsjfSxDicklxaiEVwpn7P4ymV/f+LC/B4tm1Q
	 gNiQ3OO5DqiyWSlEH8uszKQt3dDLwAqPt6oIS39vgOPRm8Lar136dmc/NqV6LvNKhw
	 jd59Eo7B7wfQQbsNEWgsIKAnB21ag65JhGvjk0D5Miyqk1ule7ZsUcg/IyrXjTo6cY
	 FmCQd8sx3NnK6/KBOdy6gXwIZTULzGwfehKVuD+oOsIbFz3/h+azPjbwOYFUa2SN/u
	 lvTs1ODNjAFfD2m8WHiKnEMQJ0Fa/NpHLJNgkOPNIT98dp2NOMTNLS+VvVSRjOPWdS
	 AYQ+3pfbsaX3A==
Message-ID: <sashiko-outbox-291944@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] cxl: Wait for active memory without the memdev
 registers
Reply-To: sashiko-reviews@lists.linux.dev
To: mhonap@nvidia.com
Cc: linux-cxl@vger.kernel.org
In-Reply-To: <20261229181217.1604355-4-mhonap@nvidia.com>
References: <20261229181217.1604355-1-mhonap@nvidia.com>
 <20261229181217.1604355-4-mhonap@nvidia.com>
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
Date: Tue, 29 Dec 2026 18:25:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] cxl: missing PCI_POSSIBLE_ERROR checks in
  cxl_await_range_active()
- [Medium] cxl: uninterruptible msleep in cxl_await_range_active() for
  userspace opens
--

commit 8e33db9c5712ced916f1baf386f48b6f0431ac0f
Author: Manish Honap <mhonap@nvidia.com>

cxl: Wait for active memory without the memdev registers

This commit extracts the CXL Device DVSEC wait for Memory_Info_Valid and
Memory_Active out of cxl_await_media_ready() into a newly exported
cxl_await_range_active() helper for vfio-cxl, and adds a
PCI_POSSIBLE_ERROR() check in cxl_dvsec_mem_range_active().

> diff --git a/drivers/cxl/core/pci.c b/drivers/cxl/core/pci.c
> index 125abb36df7f1..86696dd61d48c 100644
> --- a/drivers/cxl/core/pci.c
> +++ b/drivers/cxl/core/pci.c
> @@ -126,6 +126,9 @@ static int cxl_dvsec_mem_range_active(struct cxl_dev_=
state *cxlds, int id)
>  		if (rc)
>  			return pcibios_err_to_errno(rc);
> =20
> +		if (PCI_POSSIBLE_ERROR(temp))
> +			return -ENODEV;
> +
>  		active =3D FIELD_GET(PCI_DVSEC_CXL_MEM_ACTIVE, temp);
>  		if (active)
>  			break;
> @@ -142,16 +145,21 @@ static int cxl_dvsec_mem_range_active(struct cxl_de=
v_state *cxlds, int id)
>  	return 0;
>  }
> =20
> -/*
> - * Wait up to @media_ready_timeout for the device to report memory
> - * active.
> +/**
> + * cxl_await_range_active() - wait for the device memory to be active
> + * @cxlds: CXL device state of a PCI device
> + *
> + * Wait for Memory_Info_Valid and Memory_Active of every range in the CXL
> + * Device DVSEC (CXL r4.0 sec 8.1.3.8.2).
> + *
> + * Return: 0 when the memory is active, -ETIMEDOUT on a timeout, -ENODEV=
 when
> + * the device does not respond, or the error of a config read.
>   */
> -int cxl_await_media_ready(struct cxl_dev_state *cxlds)
> +int cxl_await_range_active(struct cxl_dev_state *cxlds)
>  {
>  	struct pci_dev *pdev =3D to_pci_dev(cxlds->dev);
>  	int d =3D cxlds->cxl_dvsec;
>  	int rc, i, hdm_count;
> -	u64 md_status;
>  	u16 cap;
> =20
>  	rc =3D pci_read_config_word(pdev,

[Severity: Medium]
Should PCI_POSSIBLE_ERROR() also be checked on the PCI_DVSEC_CXL_CAP read
here and in cxl_dvsec_mem_range_valid()?

When a device stops responding, PCI_DVSEC_CXL_CAP reads 0xffff and yields
reserved hdm_count =3D 3.  cxl_dvsec_mem_range_valid() then treats 0xffffff=
ff
as valid and reads past the 0x38-byte DVSEC at i =3D 2 (d + 0x3C), which can
return -EFAULT instead of -ENODEV before cxl_dvsec_mem_range_active() runs.

Checking PCI_POSSIBLE_ERROR() in cxl_dvsec_mem_range_valid() also prevents
cxl_dvsec_rr_decode() from treating an unresponsive device's 0xffffffff read
as a valid range.

[ ... ]

> @@ -172,6 +180,23 @@ int cxl_await_media_ready(struct cxl_dev_state *cxld=
s)
>  			return rc;
>  	}
> =20
> +	return 0;
> +}
> +EXPORT_SYMBOL_NS_GPL(cxl_await_range_active, "CXL");

[Severity: Medium]
Can cxl_await_range_active() leave userspace tasks stuck unkillably in
TASK_UNINTERRUPTIBLE during vfio-cxl device opens?

Both cxl_dvsec_mem_range_valid() and cxl_dvsec_mem_range_active() sleep with
uninterruptible msleep(1000) loops, blocking up to media_ready_timeout
seconds (default 60s) per range when a device is slow or fails to activate
after reset.

For comparison, nvgrace_gpu_wait_device_ready_cxl() in
drivers/vfio/pci/nvgrace-gpu/main.c uses schedule_timeout_killable() and
returns -EINTR on fatal signals so userspace remains responsive to SIGKILL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229181217.1604=
355-1-mhonap@nvidia.com?part=3D3
