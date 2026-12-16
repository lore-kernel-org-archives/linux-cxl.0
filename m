Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392233;
	b=X7b7MR74Kr3Srw148saugcx7MBe3WSJUpSZYpyL9veoFL+scfeYAK8rXiyijEBcH+C4K
	 liKMUc6nVVjnrTNIR7V2bC61yVonXtgk+37ELwKwh7hKpyTeFdAVxCxceNjwfHFyllM8r
	 R/ECc0n1lmSAyFNGXtI6q8/EJE5mSdBetCNH+YYVVqrO53wqvbF0rbFY2froYLJ2nph/X
	 a7mfJeiDYYsdKeP9UNeVdct4HgUMq4kDBzHwEVpwLbjSf/Zahc7DI3I3k9s7c3FJS2/13
	 alNL0fFLjFUsveNnsPqS7JONhKl1i+VPFj1tUTdnQBwUVRHHpha4vE5ITA0nZY1DR6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392233;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8kNOW1f25pejkQmS2dFJt/TUDkgx6utcZtO76uvWeLU=;
	b=rNzsTW9XlBxm4R8JjYJIVR0rCEMzfXYOme5/t8Olku3ymhiZxbwkm6nWHiLFB8BX/J5O
	 xyCHJyeVe409nhJj+5Y26RiP04zMic+bs5qh0fYwaUqeU/QbSbaa7q+LULMqtEp9Hnkld
	 MrdiNXFO46Xt38r6CQAicA0dP/kFtTTgGsMdcHIWoqsrVIBIsyeYELK+cp9jcd2e09cfG
	 VB6QZuzdXRLOUDGe3qLmhLfmade2xef09VHlvczBCj9kgnd+sT+t/Sz8lNP+k7vJXt/lJ
	 9TE918mK7zEjhOfOMXssHt7ePaIl3CkaFO4zjhjPN8XJuV19BDj3ZSgkPz2SK55x3AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oXIJ9R+g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7D73606A31F;
	Wed, 16 Dec 2026 03:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oXIJ9R+g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 789141F00936;
	Wed, 16 Dec 2026 03:37:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797392233;
	bh=8kNOW1f25pejkQmS2dFJt/TUDkgx6utcZtO76uvWeLU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oXIJ9R+gofzlHrfO4OVhCz/pfY5L9glQMZxYmcrirVZZ5hcl45nq1F0T3c/KY8lXE
	 f/vfY7pq4kjJ3XMgfjmArHWFCQbrunIAvw4a1Undnrg7f1oqzs63REVYOAMS7n9R/0
	 eqnB43TCtmj7s7P2Z8FfzkvKfqoAj1EyPNzrFNHwkEDnmTKAz7uyZwcESbjx34Hoen
	 oEnZqrtb+iYF/fpOr0cKMXdqcpH3SFvktdqLyNzsPbbYOp3gj6d8xCMea+nSsK7qGc
	 Ol/wf24oiYn+fUrpkrf4B75D3I0BJbTkl18yZJPANF18akIRTAL4vbSDEjoaf+sbBN
	 i/8D9WS//C9sA==
Message-ID: <sashiko-outbox-271996@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/4] vfio/pci: Fix short capability lengths read from
 the device
Reply-To: sashiko-reviews@lists.linux.dev
To: mhonap@nvidia.com
Cc: kvm@vger.kernel.org, linux-cxl@vger.kernel.org
In-Reply-To: <20261216031739.2510285-3-mhonap@nvidia.com>
References: <20261216031739.2510285-1-mhonap@nvidia.com>
 <20261216031739.2510285-3-mhonap@nvidia.com>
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
Date: Wed, 16 Dec 2026 03:37:13 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] vfio/pci: config reads past cfg_size before bounds checks in
  cap init
- [Low] vfio/pci: commit message misstates header write behavior for
  VNDR/VSEC/DVSEC
--

commit 79cf5947897cfa8e4bd91ca3c6ef06a9f1dacb26
Author: Manish Honap <mhonap@nvidia.com>

vfio/pci: Fix short capability lengths read from the device

This commit enforces minimum lengths for Vendor-Specific, Vendor-Specific
Extended, and DVSEC capabilities in vfio_cap_len() and vfio_ext_cap_len()
so their headers remain mapped in pci_config_map.

> A length shorter than the header leaves header bytes unassigned. The
> user then reads and writes them in the device.

[Severity: Low]
Does mapping these header bytes actually stop user writes to the device?

vfio_pci_init_perm_bits() sets writefn to vfio_raw_config_write for
PCI_CAP_ID_VNDR, PCI_EXT_CAP_ID_VNDR, and PCI_EXT_CAP_ID_DVSEC, matching
unassigned_perms.writefn.  This change virtualizes header reads via
vfio_direct_config_read(), but writes to those bytes still reach hardware.

> diff --git a/drivers/vfio/pci/vfio_pci_config.c b/drivers/vfio/pci/vfio_p=
ci_config.c
> index 34d8d617e0cc7..1127e246b7869 100644
> --- a/drivers/vfio/pci/vfio_pci_config.c
> +++ b/drivers/vfio/pci/vfio_pci_config.c

[ ... ]

> @@ -1467,7 +1469,9 @@ static int vfio_ext_cap_len(struct vfio_pci_core_de=
vice *vdev, u16 ecap, u16 epo
>  		ret =3D pci_read_config_dword(pdev, epos + PCI_DVSEC_HEADER1, &dword);
>  		if (ret)
>  			return pcibios_err_to_errno(ret);
> -		return PCI_DVSEC_HEADER1_LEN(dword);
> +		/* enforce minimum cap length for sizes read from device */
> +		return max_t(int, PCI_DVSEC_HEADER1_LEN(dword),
> +			     PCI_DVSEC_HEADER2 + 2);

[Severity: Medium]
Can vfio_ext_cap_len() read past pdev->cfg_size here before
vfio_ecap_init() checks the capability bounds?

vfio_ecap_init() clamps len against pdev->cfg_size only after
vfio_ext_cap_len() returns, and pci_read_config_dword() does not check
cfg_size.

For a DVSEC or VSEC at epos =3D=3D 0xffc on a 4096-byte device, reading
epos + 4 either fails with -EINVAL in x86 pci_mmcfg_read() (aborting
vfio_config_init()) or wraps to 0x0000 in pci_ecam_map_bus(), where the
new minimum clamp turns a zero length into an exposed 4-byte capability.

The same pre-bounds-check read happens in vfio_cap_len() for
PCI_CAP_ID_VNDR at pos + PCI_CAP_FLAGS, which can read past cfg_size on
quirk-truncated devices such as quirk_citrine() or quirk_nfp6000().

Checking that the header fields fit within pdev->cfg_size before reading
them in vfio_cap_len() and vfio_ext_cap_len() would avoid these
out-of-bounds config accesses.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216031739.2510=
285-1-mhonap@nvidia.com?part=3D2
