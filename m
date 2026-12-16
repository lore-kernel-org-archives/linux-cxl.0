Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392198;
	b=etxTXEsenHvykoa+ayBFkRLv1sC7GmEN4njHPPFk9Izzh1eJPwJdGVJqu7Y7cLx/xzaI
	 8W4rxG1oE5ynbxgf+GAt7jg0yLOy9Wp4LZ60i+LnygRX/o+PQ1Gvgb9Bf1QSVp5VhJEw3
	 IBy5PG4gr9RZqypOH9SBU6a6560jxPFpg6xsclepX4U5OEQSGiZ7cOFH1CM+xherKUYkw
	 BnEurbpd5TjsWNBIFOdQn8Qtr6pEMpW0BCdQhV4HPa0+ywDSDdw42IMIq0HScEdfnyG2r
	 /uI7VbFRQyFwAT3cWaPwsfj1ZzhHKSaJndVSH1eJtBGx/qbLrpL1rX2Yki7VcTa2auA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392198;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=C6CB7I/dzkWjKvFn29v18ho+cGNLUyfZRMiQ3ox8sPI=;
	b=KDxj7AM/HziPA0JRym6kVyxYuufMhLlXwtgDey6As4OQR8kcH6H4v2WTHGCKxYg/27sl
	 xxAMUx+5Jqndn0D4VvPeJesiZGDas8WAjQIO7Worq2GWkStoa4RDgrbAhaS8a02SGNQBE
	 MO3hTQ4swtKhEv/X7+CorNs+zJui1+MeegdzN0Qmg+VjsVRnuGhq8jD9Wm224TR77I66B
	 FN7LQ26YHL+j+pAvXYInk9iR1vXDqYUD7JUpHZdp5YHNACzhlLmiDPcZ9UsF46t4biQF7
	 mq35bEnffn1FgHb3R4OIUHXrbjbjRNH40bumu88ZAMDf3FeNlW3lm4RIULuI5gRr0Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nhToW93i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CF3F606A31D;
	Wed, 16 Dec 2026 03:36:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nhToW93i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D18F51F01562;
	Wed, 16 Dec 2026 03:36:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797392198;
	bh=C6CB7I/dzkWjKvFn29v18ho+cGNLUyfZRMiQ3ox8sPI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nhToW93ilMrz1DatrPKIrU/FbkP7NmSHKjK0qDztTGkR8KZB0DAjZ1wPfQZKJTxw1
	 1sHtHOugRKCCzNjAnplfXKtgLJ4UkNMUxdL3824fMX0veIgFx4yBmICGKWsAHpj8df
	 6BWAYUhAw2wJoONm7S5B9rXtlwGAF3H8Cv3IP/SPgi8Sjhv65nJo15n2i2a06cu3pI
	 h9RYEkEN2LigoqHLFULkReWNorGsZY3sZtmLUBhqtpOUlpfFqlL+PCP0+CA3qZX6Oz
	 Umk0aTOT50BOfoGTmS/k+lAS0ue8TXGeutre7YsUAF+/f4gHbkRotuLF0Dup+1IZMV
	 DEdB5b6PgLs8w==
Message-ID: <sashiko-outbox-271995@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/4] vfio/pci: Fix capabilities extending past config
 space
Reply-To: sashiko-reviews@lists.linux.dev
To: mhonap@nvidia.com
Cc: kvm@vger.kernel.org, linux-cxl@vger.kernel.org
In-Reply-To: <20261216031739.2510285-2-mhonap@nvidia.com>
References: <20261216031739.2510285-1-mhonap@nvidia.com>
 <20261216031739.2510285-2-mhonap@nvidia.com>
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
Date: Wed, 16 Dec 2026 03:36:36 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] vfio/pci: truncated caps cause init-time vconfig OOB in
  vfio_cap_init()
- [High] vfio/pci: truncated standard caps cause runtime OOB in config
  write handlers
- [Medium] vfio/pci: cap init reads past cfg_size before clamp and
  leaves dangling next
- [Low] vfio/pci: vfio_cap_init() allocates vdev->msi_perm before hiding
  OOB MSI cap
--

commit 0e36f7ff0eabd307f1e90e01c9f3dac031aa331e
Author: Manish Honap <mhonap@nvidia.com>

vfio/pci: Fix capabilities extending past config space

This commit clamps standard and extended capability lengths in
vfio_cap_init() and vfio_ecap_init() to the end of config space, hiding
capabilities that start at or past the end.

> diff --git a/drivers/vfio/pci/vfio_pci_config.c b/drivers/vfio/pci/vfio_p=
ci_config.c
> index 9914f3ac69aef..34d8d617e0cc7 100644
> --- a/drivers/vfio/pci/vfio_pci_config.c
> +++ b/drivers/vfio/pci/vfio_pci_config.c
> @@ -1538,6 +1538,7 @@ static int vfio_cap_init(struct vfio_pci_core_devic=
e *vdev)
>  {
>  	struct pci_dev *pdev =3D vdev->pdev;
>  	u8 *map =3D vdev->pci_config_map;
> +	int end =3D min_t(int, pdev->cfg_size, PCI_CFG_SPACE_SIZE);
>  	u16 status;
>  	u8 pos, *prev, cap;
>  	int loops, ret, caps =3D 0;
> @@ -1586,6 +1587,9 @@ static int vfio_cap_init(struct vfio_pci_core_devic=
e *vdev)
>  			}
>  		}
> =20
> +		if (pos + len > end)
> +			len =3D max(end - pos, 0);
> +
>  		if (!len) {
>  			pci_dbg(pdev, "%s: hiding cap %#x@%#x\n", __func__,
>  				cap, pos);

[Severity: High]
Can truncating len to a small positive value still cause out-of-bounds
writes to vdev->vconfig during vfio_cap_init()?

If PCI_CAP_ID_PM starts at pos =3D=3D end - 4 (e.g., 0x9c on quirk_citrine()
with cfg_size 0xa0), len is clamped to 4 and vfio_update_pm_vconfig_bytes()
still runs.  It unconditionally modifies vdev->vconfig at offset + PCI_PM_P=
MC
and offset + PCI_PM_CTRL (+4..5), overflowing vdev->vconfig by 2 bytes.

Also, because pos is not 4-byte aligned here, a capability at
pos =3D=3D end - 1 gets len =3D=3D 1 and sets prev to &vdev->vconfig[end], =
so
hiding a later capability writes 1 byte past vdev->vconfig via *prev =3D ne=
xt.

[Severity: High]
Do the runtime config write handlers handle capabilities that were
truncated instead of hidden?

Because pci_config_map still records the capability ID, a user pwrite()
to VFIO_PCI_CONFIG_REGION_INDEX dispatches into write callbacks that
assume the full capability fits in vdev->vconfig.

For example, writing PCI_VPD_ADDR (+2..3) on a 4-byte truncated VPD
capability makes vfio_vpd_config_write() read or write 4 bytes out of
bounds at cap_start + PCI_VPD_DATA (+4..7).

The same out-of-bounds access occurs in vfio_exp_config_write()
(+PCI_EXP_DEVCTL when len < 10), vfio_af_config_write() (+PCI_AF_CTRL
when len <=3D 4), and vfio_msi_config_write() (+PCI_MSI_FLAGS on an
unaligned 2- or 3-byte MSI cap).

Should capabilities whose virtualized registers do not fit be hidden, or
do these handlers need bounds checks against pdev->cfg_size?

[Severity: Low]
Will vfio_cap_len() allocate vdev->msi_perm before an out-of-bounds MSI
capability is hidden?

For PCI_CAP_ID_MSI at pos >=3D end, vfio_msi_cap_len() allocates
vdev->msi_perm from out-of-bounds flags before len is clamped to 0.  The
allocation leaks if vfio_config_init() later fails, and a subsequent valid
MSI capability would reuse the stale vdev->msi_perm.

> @@ -1663,6 +1667,9 @@ static int vfio_ecap_init(struct vfio_pci_core_devi=
ce *vdev)
>  			}
>  		}
> =20
> +		if (epos + len > pdev->cfg_size)
> +			len =3D max(pdev->cfg_size - epos, 0);
> +
>  		if (!len) {
>  			pci_dbg(pdev, "%s: hiding ecap %#x@%#x\n",
>  				__func__, ecap, epos);

[Severity: Medium]
Should the bounds checks in both vfio_cap_init() and vfio_ecap_init() run
before reading the capability headers and variable lengths from hardware?

pci_read_config_{byte,dword}() do not check dev->cfg_size, so pointers at
or past cfg_size still issue hardware reads before len is clamped.  On
devices with quirk-reduced cfg_size like quirk_nfp6000() (which warns of
bus lockups above 0x600), those reads are still forbidden.

Additionally, if an out-of-range read returns all-ones (0xff / 0xffffffff),
the hiding path writes the dangling next pointer (0xff / 0xffc) into *prev
and keeps looping until loops expires instead of terminating the chain
with 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216031739.2510=
285-1-mhonap@nvidia.com?part=3D1
