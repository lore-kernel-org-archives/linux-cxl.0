Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392191;
	b=qorFKlsm8aPaOKtQvIN5YwnUcSHp1jEaoD5ycrTdq+HoULfXslS1fl7Mpbg6REoHLwlr
	 t/zwNpqMKV6kvWceTwWdMUiqDPLZSRc06Hu5R7sZa4yfDHNJs2V2ZYWU5xTOeJkMWgZtr
	 m+umNEUZKz0g6+5TOphspzwZuUVW22wrwXZ07BAtGZzjh+RNN7CUrY5MdjhxXK2iqQNtL
	 V12iRhEV20HoaLy6xGJWwc40emlRsEcDCRCugND39ibvf2Ln+2oognKphODqFMEOiSizS
	 8ITMdgeyfwSfTZ/RnNAb52v4DCdzzIYQxThQahi8skE6uupn1pfTrgDVJooBruJ0Mcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392191;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=93QcNt4KQKcyynjClLyLn+eBw9xMQ10cAEqVivyGknc=;
	b=X2QmfEcvnaXnxX9DCjCx2/evPX7NeHSjs9xRURqzQ/jQVLPQhQvAdf764ggOfJbiRyt9
	 rbrDxn7jnCmE2hIM29Kvq7ZG47rBbH/t02lrVVl5Me/dlPMegLqxfbVQrOcGrZ5DbtYjd
	 nMz8OicrOBh2CNCILDiuoV7SQ3cueWfY9tteROctnE+AOf+rm2OPILwAuZqpWir0kbIBf
	 dlctLSDxbIa7l0rQhIqkLuvVglPLTnWlhGjIuP/hGvv74MAq0ccnl9CuScThq4DSPuUBx
	 uFzNt4MMRQhrV0P/eoK550osb6T69XUnxk1CwSY4ixigR76uYPxFeXOYX8GEScomwug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PJdvp1cW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E95606A31D;
	Wed, 16 Dec 2026 03:36:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PJdvp1cW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A07E1F00936;
	Wed, 16 Dec 2026 03:36:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797392191;
	bh=93QcNt4KQKcyynjClLyLn+eBw9xMQ10cAEqVivyGknc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PJdvp1cWwOuiPhDWDuC1Y/5C7XpSAW82Duik2sM3MjHx58a82hl6igmkc87DyuudJ
	 XDaQq6xeTER7BWc9kNW6sAZAHL/wrsQ9I7o3pFvz8tmi1XdkZku1lytptNmQAc28pz
	 NrtIxcQNH+4iYJpEuYmQNqlydnpThxQluCYV1MejySOUvO9AcQ7p4AkiE7FFLf7GGJ
	 jzb7Z8Bg0b66WkgDg7CTafIxIq4vAJWU6VN51yIIyb/mvX7OwcipG18BN2qjZVlCaT
	 Ypg0PisI81SrDwV7LAXwUgzC0UJGaD66UHK2hmzndMHM3Ut4N5vfAt5BPlkO1U7c0q
	 q5rYC6egaGfUA==
Message-ID: <sashiko-outbox-271994@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/4] vfio/pci: Fix the start of abutting capabilities
 with the same ID
Reply-To: sashiko-reviews@lists.linux.dev
To: mhonap@nvidia.com
Cc: kvm@vger.kernel.org, linux-cxl@vger.kernel.org
In-Reply-To: <20261216031739.2510285-4-mhonap@nvidia.com>
References: <20261216031739.2510285-1-mhonap@nvidia.com>
 <20261216031739.2510285-4-mhonap@nvidia.com>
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
Date: Wed, 16 Dec 2026 03:36:30 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] vfio/pci: overlapping caps make vfio_find_cap_start() return
  0 and read OOB
- [Medium] vfio/pci: missing cfg_size bounds checks in
  vfio_find_cap/ecap_start()
- [Medium] vfio/pci: hidden ecap 0xfe alias lets user hijack
  vfio_find_ecap_start()
- [Low] vfio/pci: data race on vconfig next pointer in
  vfio_find_cap_start()
--

commit 14d44d51908c6c22dd81104fd14037070fe15286
Author: Manish Honap <mhonap@nvidia.com>

vfio/pci: Fix the start of abutting capabilities with the same ID

This commit changes vfio_find_cap_start() and adds vfio_find_ecap_start()
to locate capability starts by walking the virtualized capability chains
in vdev->vconfig instead of scanning backward through pci_config_map.

> diff --git a/drivers/vfio/pci/vfio_pci_config.c b/drivers/vfio/pci/vfio_p=
ci_config.c
> index 1127e246b7869..ab0b7c82eef70 100644
> --- a/drivers/vfio/pci/vfio_pci_config.c
> +++ b/drivers/vfio/pci/vfio_pci_config.c

[ ... ]

> @@ -1129,21 +1132,42 @@ int __init vfio_pci_init_perm_bits(void)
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
> +	int loops =3D VFIO_PCI_CAP_MAX_LOOPS;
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

[Severity: Medium]
Can overlapping capabilities cause vfio_find_cap_start() to return 0 and
trigger slab out-of-bounds reads in vfio_default_config_read() and
vfio_default_config_write()?

vfio_cap_init() and vfio_ecap_init() tolerate overlapping capabilities
with pci_warn() and overwrite pci_config_map[] with the later ID.  If a
later capability overwrites an earlier one's header byte, map[cpos] no
longer equals map[pos] for its tail bytes, so this skips it and returns 0.

vfio_pci_config_rw_single() warns on !cap_start but continues with
offset =3D *ppos, so vfio_default_config_read() and
vfio_default_config_write() memcpy() past perm->virt and perm->write,
and may write to hardware if out-of-bounds perm->write bytes are non-zero.

vfio_find_ecap_start() has the same regression for extended capabilities.

> +		cpos =3D vdev->vconfig[cpos + PCI_CAP_LIST_NEXT];
> +	}
> +
> +	return start;
> +}

[Severity: Low]
Is this plain load of vdev->vconfig[cpos + PCI_CAP_LIST_NEXT] a data race
with concurrent config-space accesses?

vfio_pci_config_rw() does not serialize accesses to vdev->vconfig:

CPU0                                  CPU1
vfio_pci_config_rw_single()           vfio_pci_config_rw_single()
  vfio_find_cap_start()                 vfio_msi_config_read()
    vdev->vconfig[cpos + 1]               *flags |=3D ...  <-- data race

vfio_msi_config_read() performs 16-bit read-modify-writes on
vdev->vconfig[start..start + 1], overlapping PCI_CAP_LIST_NEXT while
mutating byte start.  A 4-byte write at offset 0 of MSI or VPD in
vfio_default_config_write() similarly writes all 4 bytes back with memcpy().

Although neither writer changes the next-pointer byte itself, the
overlapping unlocked writes form an unmarked data race and trigger KCSAN.

> =20
> -	/* XXX Can we have to abutting capabilities of the same type? */
> -	while (pos - 1 >=3D base && vdev->pci_config_map[pos - 1] =3D=3D cap)
> -		pos--;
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

[Severity: Medium]
Can vfio_find_ecap_start() and vfio_find_cap_start() read past the end of
vdev->vconfig and vdev->pci_config_map when next pointers are not bounds
checked against pdev->cfg_size?

Both arrays are allocated with kmalloc(pdev->cfg_size, ...) without
zeroing.  On a device with truncated cfg_size (such as quirk_nfp6000 at
0x600) or after a link-down returning 0xffffffff during init,
PCI_EXT_CAP_NEXT(header) can reach 0xffc and read past both buffers.

vfio_find_cap_start() similarly omits bounds checks on cpos (which can
reach 0xff on a 256-byte cfg_size device or exceed quirk_citrine's 0xa0).
Also, if vfio_cap_init() or vfio_ecap_init() exhausts loops, *prev points
at an unvisited offset and these helpers chase uninitialized heap bytes.

> +
> +		if (epos <=3D pos && epos > start && map[epos] =3D=3D map[pos])
> +			start =3D epos;
> +		epos =3D PCI_EXT_CAP_NEXT(header);
> +	}

[Severity: Medium]
Can userspace hijack this chain walk when the first extended capability at
0x100 is an unknown 16-bit ID whose low byte is 0xfe?

When prev is NULL at 0x100, vfio_ecap_init() keeps a 4-byte placeholder
and runs memset(map + epos, ecap, len), truncating the 16-bit ID to u8.
If (u8)ecap equals PCI_CAP_ID_INVALID_VIRT (0xfe), vfio_pci_config_rw_singl=
e()
dispatches writes to 0x100..0x103 to vfio_virt_config_write().

Userspace can then overwrite vdev->vconfig[0x100..0x103] with 0 to sever
the extended capability chain, forcing cap_start =3D 0 on subsequent
extended capability accesses and causing slab out-of-bounds reads past
perm->virt and perm->write.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216031739.2510=
285-1-mhonap@nvidia.com?part=3D3
