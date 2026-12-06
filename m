Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796561940;
	b=eAxAAsjSDpoc3vugdxLi+FscarAdWk7lKj0rK9tQ87N1Sj4dpi5r5bvYBGpx40wrfewa
	 kNeeenN2FeBmMm1ofkYOLzK4NcUnt1UiXggZrIRFn3ZxrECsB4wwXutgSGOdasvU4/CAd
	 9KEzPI9YEaCTdbUvdzNEnC9yRELZi6KAZKCidVmUpTGNQJohjcpj+GaAsMwkA8v9w/0Tp
	 1mGmr98MKYpSKRdiLEMrCVae1PwQikZyd5g/4pZWOAuRLym/dZQpihM2GaNezpdBWcagD
	 En3ww3W8eYwcWrnAS42HNPPw4ocFSn/wYN9K1vN0Pk34sJX/NhKlegkdH8FKf1RK8aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796561940;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=w3S6b5ugOcpy3TOtCYvXAna5wqsOWHxYXciwkNnmgjQ=;
	b=XRwwY+nzFDsbPV1vYvKgVNL4eM1HSuhtQQ3W1fTG4vjEhu9bQ/YzGVVSVTLQEKbtRaMJ
	 PKp3N1FQhxBV628qRIwhBWEVK+a+f87eLtWRcRq7/zJGTyd0RGW69e2FnWEW5H6VmGCSx
	 C3dCSmK/+Nb+CiC3jUIL3VrRx3eLZRnkOMnGeKuf0BMNnnKo6Exfvk4TlFLrAdeeCq4TP
	 DljT74C07J/ili7IoaDoXfJitiDzlTBm00VcUFPgUMELUnPTh485WUFQOeiXI/29D3XV9
	 iGuhY2jUvQOSib6jE+q3NqSHjw58SgRFjNnh8qqK4hZpJbfZAK75DGVxLkTWojokjnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B2t65HhP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CED5606A31F;
	Sun,  6 Dec 2026 12:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B2t65HhP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D494E1F0092B;
	Sun,  6 Dec 2026 12:58:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796561940;
	bh=w3S6b5ugOcpy3TOtCYvXAna5wqsOWHxYXciwkNnmgjQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B2t65HhPuEL9FqukrijDYd3kE4QvkX0oU9EjQw8dM+i9uqqFlcSCR+6jcbtkeG1bq
	 RZ7hatzHixUCCpsRIm9vSbERl0ejbzeit/4wd1VlK6fOVcZWbNbYibSLoFl56e7vd4
	 sqY42uIGGmhayKHs/rvSrOWu+zGJQ7sy7vpg2F4xaVPsBQsZv4Z4bFpUMaAk4Mkcvg
	 fqJo9hSjoXWgmUxAigCq20/Z7HE9XTNFtJIgCUsiDmqrTpUGBnsB1vOYW7zKD6GS99
	 Egig2q/2iki/hS1wt1LxwsOA1IL3goPfUZcD+mdPWlehMR2QSU+3o6u7el+8UqGaMb
	 BmC4DA0RCTpFg==
Message-ID: <sashiko-outbox-252434@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] vfio/pci: Find the start of abutting
 capabilities with the same ID
Reply-To: sashiko-reviews@lists.linux.dev
To: mhonap@nvidia.com
Cc: kvm@vger.kernel.org, linux-cxl@vger.kernel.org
In-Reply-To: <20261206123637.1726947-2-mhonap@nvidia.com>
References: <20261206123637.1726947-1-mhonap@nvidia.com>
 <20261206123637.1726947-2-mhonap@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 12:58:59 +0000
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] vfio/pci: OOB perm_bits read when overlapping caps break
  vfio_find_cap_start()
- [Medium] vfio/pci: uninitialized/OOB vconfig read after loop
  exhaustion in cap init
- [Medium] vfio/pci: ecap ID truncation lets userspace break
  vfio_find_ecap_start()
- [Low] vfio/pci: unlocked vconfig data race in vfio_find_cap_start()
--

commit 56035ec8d88007482112bc029be5461c4c4ac566
Author: Manish Honap <mhonap@nvidia.com>

vfio/pci: Find the start of abutting capabilities with the same ID

This commit replaces the backwards pci_config_map scan in
vfio_find_cap_start() with capability chain walks over vdev->vconfig in
vfio_find_cap_start() and vfio_find_ecap_start(), and ensures at least
PCI_CAP_SIZEOF bytes are mapped for each capability header.

> diff --git a/drivers/vfio/pci/vfio_pci_config.c b/drivers/vfio/pci/vfio_p=
ci_config.c
> index 9914f3ac69aef..7eb174b6d5fc8 100644
> --- a/drivers/vfio/pci/vfio_pci_config.c
> +++ b/drivers/vfio/pci/vfio_pci_config.c
> @@ -1129,21 +1129,42 @@ int __init vfio_pci_init_perm_bits(void)
>  	return ret;
>  }
> =20
> +/* Abutting capabilities with the same ID cannot be told apart in the ma=
p */
>  static int vfio_find_cap_start(struct vfio_pci_core_device *vdev, int po=
s)
>  {
> -	u8 cap;
> -	int base =3D (pos >=3D PCI_CFG_SPACE_SIZE) ? PCI_CFG_SPACE_SIZE :
> -						 PCI_STD_HEADER_SIZEOF;
> -	cap =3D vdev->pci_config_map[pos];
> +	int loops =3D (PCI_CFG_SPACE_SIZE - PCI_STD_HEADER_SIZEOF) / PCI_CAP_SI=
ZEOF;
> +	u8 *map =3D vdev->pci_config_map;
> +	u8 cpos =3D vdev->vconfig[PCI_CAPABILITY_LIST];
> +	int start =3D 0;
> =20
> -	if (cap =3D=3D PCI_CAP_ID_BASIC)
> -		return 0;
> +	WARN_ON_ONCE(map[pos] >=3D PCI_CAP_ID_INVALID_VIRT);
> +
> +	while (cpos && loops--) {
> +		if (cpos <=3D pos && cpos > start && map[cpos] =3D=3D map[pos])
> +			start =3D cpos;
> +		cpos =3D vdev->vconfig[cpos + PCI_CAP_LIST_NEXT];

[Severity: Low]
Can this plain load of vdev->vconfig[cpos + PCI_CAP_LIST_NEXT] cause a data
race with concurrent config space accesses?  vfio_pci_config_rw_single()
does not serialize access to vdev->vconfig:

CPU0                                CPU1
vfio_pci_config_rw_single()         vfio_pci_config_rw_single()
  vfio_find_cap_start()               vfio_default_config_write()
    vconfig[cpos + 1]                   memcpy(vconfig + pos, ..., 4)
      <-- data race

A 4-byte write at offset 0 of MSI, VPD, or AF writes bytes start..start+3
in vdev->vconfig, and vfio_msi_config_read() performs unlocked 16-bit
read-modify-writes across vdev->vconfig[start..start+1].  Even though the
logical value of the next pointer byte does not change, concurrent readers
walking vconfig will trigger KCSAN data race reports.

> +	}
> +
> +	return start;
> +}

[Severity: Medium]
Can vfio_find_cap_start() (and vfio_find_ecap_start() below) return 0 when
overlapping capabilities exist, leading to out-of-bounds perm_bits reads?

vfio_cap_init() and vfio_ecap_init() tolerate overlapping capabilities with
a pci_warn() and overwrite pci_config_map and vconfig.  If a later-visited
capability overlaps the start of an earlier one while leaving its tail bytes
in pci_config_map, map[cpos] no longer matches map[pos], so the walk returns
start =3D 0.

vfio_pci_config_rw_single() warns via WARN_ON(!cap_start && cap_id !=3D
PCI_CAP_ID_BASIC) but proceeds with offset =3D *ppos.  For capabilities bac=
ked
by alloc_perm_bits() (such as EXP, MSI, ERR, or PWR),
vfio_default_config_read() and vfio_default_config_write() then read out of
bounds past perm->virt and perm->write, and write callbacks using
cap_start =3D 0 can corrupt vdev->vconfig[0..] or hardware registers at
offset 0.

> +
> +static int vfio_find_ecap_start(struct vfio_pci_core_device *vdev, int p=
os)
> +{
> +	int loops =3D (vdev->pdev->cfg_size - PCI_CFG_SPACE_SIZE) / PCI_CAP_SIZ=
EOF;
> +	int epos =3D PCI_CFG_SPACE_SIZE, start =3D 0;
> +	u8 *map =3D vdev->pci_config_map;
> +
> +	WARN_ON_ONCE(map[pos] >=3D PCI_CAP_ID_INVALID_VIRT);
> +
> +	while (loops-- && epos >=3D PCI_CFG_SPACE_SIZE) {
> +		u32 header =3D le32_to_cpu(*(__le32 *)&vdev->vconfig[epos]);
> =20
> -	/* XXX Can we have to abutting capabilities of the same type? */
> -	while (pos - 1 >=3D base && vdev->pci_config_map[pos - 1] =3D=3D cap)
> -		pos--;
> +		if (epos <=3D pos && epos > start && map[epos] =3D=3D map[pos])
> +			start =3D epos;
> +		epos =3D PCI_EXT_CAP_NEXT(header);
> +	}
> =20
> -	return pos;
> +	return start;
>  }

[Severity: Medium]
Can vfio_find_cap_start() and vfio_find_ecap_start() read uninitialized or
out-of-bounds memory from vdev->vconfig?

vfio_config_init() allocates vdev->vconfig with kmalloc(), leaving unvisited
offsets uninitialized.  If vfio_cap_init() or vfio_ecap_init() exhausts
loops after mapping a visible capability (for example on a link-down
returning all-ones or a hidden-capability cycle), *prev is left pointing to
an unvisited offset instead of 0, so later walks read uninitialized slab
memory.

Both helpers also lack an upper bounds check against vdev->pdev->cfg_size:
cpos =3D=3D 0xFF reads vdev->vconfig[256] out of bounds on a 256-byte devic=
e,
and epos up to 0xFFC overflows vdev->vconfig on PCIe devices with quirked
cfg_size < 4096 (such as quirk_nfp6000 with cfg_size =3D 0x600).

[Severity: Medium]
Can userspace overwrite vdev->vconfig[0x100..0x103] and hijack
vfio_find_ecap_start() when the first extended capability has an unknown
16-bit ID whose low byte is 0xFE?

In vfio_ecap_init(), a hidden placeholder at offset 0x100 executes
memset(map + epos, ecap, len), truncating the 16-bit ecap to u8.  When
(u8)ecap =3D=3D 0xFE (PCI_CAP_ID_INVALID_VIRT), vfio_pci_config_rw_single()
selects virt_perms (vfio_virt_config_write()), allowing userspace or a guest
VM to write arbitrary bytes into vdev->vconfig[0x100..0x103].

Writing 0 truncates the chain so vfio_find_ecap_start() returns 0 for every
subsequent extended capability, causing slab out-of-bounds reads past
perm->virt and perm->write in vfio_default_config_read() and
vfio_default_config_write().  Writing a crafted next pointer up to 0xFFC can
also read uninitialized vconfig bytes or read out of bounds when
cfg_size < 4096.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206123637.1726=
947-1-mhonap@nvidia.com?part=3D1
