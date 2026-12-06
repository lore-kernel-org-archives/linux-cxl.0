Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796561919;
	b=OWAV32Hzl2mjVIjCCEfUi1qkwiNMTph/Ss5kihd6541PeQRAqH1vASM0JgzFpeblbUnG
	 4uIOxXo2hTXHlfLwaEB/d8YBd0NizBFh+REptjprqq/LzEZ5hXNhhv+/ruZRpPbzwab+1
	 6UGjZBPETHK2F0RnfKHgrW6iSy5F7zh81rsRZxXpbQgZdDKdcI389az5qvsJbDIKAt/5g
	 HHsGnfIWiH5ddeoXZ1K8mpEiXXxkUkWlSHRmQHoSotgKYFPIhUlfZek/MNFDDK/vm8XzG
	 pOJYY3RCJxFBlcUFiori+tiJg/cz9NDOFq0ta8+mGYQxOdv0JzMXTa0uHtbYeXRaepg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796561919;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=YE47rQhexaUnD4WyupV6w7i0kKTMquqipLJZWeOL9PI=;
	b=WyMeROyFkg8RVZhIwOXxIPFeSS7M0mnCOxt51WCszMuMDMor+OEfKLLnBLVcjcWR/mia
	 bFpm7XOz7Aw3j528bxjX/Fphareg5U6KSSULToh1wUpQVNKzIGf44K6vxsbbm0h4DOboY
	 wxXWTD9x1jsAQEk+yNb2f3SdwpXMbNO0hz70LIUk5T3CnbiTtSvm1XposXczMeivmmJIL
	 1fRXfOHihSVgqhnoSkHkV5+mR04NdFmZ5M+Zko9jd4C41X9GGnipXKyL6QNfYP8+nJ2H5
	 FI2dDRZ2cedM0fCdrGSf405ShFkqalBt4qZyRc7osfV/reqpL1yAKY//uoHiKzObu/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V2pTgeHN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F0B4606A324;
	Sun,  6 Dec 2026 12:58:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V2pTgeHN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE7491F0092B;
	Sun,  6 Dec 2026 12:58:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796561918;
	bh=YE47rQhexaUnD4WyupV6w7i0kKTMquqipLJZWeOL9PI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V2pTgeHNFcks+99qrB8pg5eho9mmcqHf0WptawJvTIVAmd3Kh6N6knmm3i0Uc0tTg
	 YI0Pndj8jXF0vLtXpsLf5TX+D2KTqTrFccjyHQkg/NJ4wopBAeewk9VQ8uN2MkIa1H
	 E0Oe6ABYuixtVzQkZe1nRfIEQwZHoilXGegop1WAVVgMuhm4AlWywpF4I4in6ykC3u
	 eh2X15VF5Z1TkEcobbCfPuhqZxUTp1NdBT0cMeE6s8Ucu1EK9iaU9J8c8J3USJqLg5
	 QMIDRJzsV5TmP2aEW672V2ySFJNk8BDC1QE0rkLwISUyG5FL5qj91GtJb7Z7rohBI5
	 Btp+mfCsUeuoA==
Message-ID: <sashiko-outbox-252433@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] vfio/pci: Make the CXL DVSECs read-only
Reply-To: sashiko-reviews@lists.linux.dev
To: mhonap@nvidia.com
Cc: kvm@vger.kernel.org, linux-cxl@vger.kernel.org
In-Reply-To: <20261206123637.1726947-3-mhonap@nvidia.com>
References: <20261206123637.1726947-1-mhonap@nvidia.com>
 <20261206123637.1726947-3-mhonap@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 12:58:38 +0000
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] vfio/pci: hidden ecap aliasing and over-expansion in
  vfio_ecap_init()
- [Medium] vfio/pci: missing cfg_size check for 6-byte DVSEC clamp in
  vfio_ecap_init()
--

commit de8b194ee8f5b953c922b959dc436163c4fc414f
Author: Manish Honap <mhonap@nvidia.com>

vfio/pci: Make the CXL DVSECs read-only

This commit drops userspace config writes to CXL DVSECs in a new
vfio_dvsec_config_write() callback and ensures vfio_ecap_init() maps at
least the DVSEC vendor ID into vconfig.

> diff --git a/drivers/vfio/pci/vfio_pci_config.c b/drivers/vfio/pci/vfio_p=
ci_config.c
> index 7eb174b6d5fc8..44494b33ebabc 100644
> --- a/drivers/vfio/pci/vfio_pci_config.c
> +++ b/drivers/vfio/pci/vfio_pci_config.c

[ ... ]

> @@ -1709,6 +1727,10 @@ static int vfio_ecap_init(struct vfio_pci_core_dev=
ice *vdev)
> =20
>  		len =3D max(len, PCI_CAP_SIZEOF);
> =20
> +		/* vfio_dvsec_config_write() reads the vendor ID from vconfig */
> +		if ((u8)ecap =3D=3D PCI_EXT_CAP_ID_DVSEC)
> +			len =3D max(len, PCI_DVSEC_HEADER1 + 2);
> +
>  		for (i =3D 0; i < len; i++) {
>  			if (likely(map[epos + i] =3D=3D PCI_CAP_ID_INVALID))
>  				continue;

[Severity: Medium]
Can clamping len to PCI_DVSEC_HEADER1 + 2 overrun vdev->pci_config_map
and vdev->vconfig by 2 bytes?

vfio_config_init() allocates both buffers to pdev->cfg_size bytes.  If a
DVSEC with reported length 1..4 sits at epos =3D=3D pdev->cfg_size - 4,
vfio_ext_cap_len() still succeeds because pci_read_config_dword() does
not check pdev->cfg_size (e.g. under pci_ecam_map_bus() or quirk_nfp6000()).

Raising len from 4 to 6 then causes a 2-byte slab out-of-bounds read in
the conflict-check loop and 2-byte slab out-of-bounds writes in memset()
and vfio_fill_vconfig_bytes().

At write time, vfio_dvsec_config_write() also reads
vdev->vconfig[start + PCI_DVSEC_HEADER1] without checking
start + PCI_DVSEC_HEADER1 + 2 <=3D vdev->pdev->cfg_size, so both places
need a cfg_size check.

[Severity: Medium]
Should this check !hidden and avoid the (u8) cast on ecap?

When the first extended capability at 0x100 is hidden (for example a
zero-length DVSEC or an unknown 16-bit ID like 0x0123), this clamp
expands the 4-byte placeholder into bytes 0x104..0x105, overlapping a
following capability at 0x104 or marking unassigned bytes as DVSEC.

Because memset(map + epos, ecap, len) also truncates ecap to u8 for
hidden placeholders, a hidden first capability with ecap > 0xff can
alias PCI_CAP_ID_INVALID_VIRT (e.g. 0x01fe) in
vfio_pci_config_rw_single().

Userspace can then write vdev->vconfig[0x100..0x103] via virt_perms,
corrupt PCI_EXT_CAP_NEXT, and force vfio_find_ecap_start() to return
start =3D 0 for a later CXL DVSEC, bypassing vfio_dvsec_config_write().

Storing a dedicated read-only sentinel above PCI_EXT_CAP_ID_MAX in map
when hidden is true routes hidden placeholders to direct_ro_perms and
lets this check use !hidden && ecap =3D=3D PCI_EXT_CAP_ID_DVSEC.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206123637.1726=
947-1-mhonap@nvidia.com?part=3D2
