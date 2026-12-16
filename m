Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392275;
	b=nO8XJwSsTRL2zi0sMysv864GRAfUZsYPWJi6Mq2f7Vm4hdRIhlGl8WMGLnRBXcv6fVAd
	 4QCP3oMqEr2RHwOe39HjwjHF4nMQvQzcj2enGTXUwBhmXp8YKtb5ew/J+8aehNRkLFkQ8
	 X0y8Tx3bBSM0bo5PPF0tFzUDGrkihbDbZGcBUqb5dXjcpNa0zi1Grb+gmaN2fo/aaNc/3
	 qmoAM1LvKzpiZwDsbNcFJSr+Ju9giZ3Hrv+GiRnvD6sfcWjbmDoqJFBB1k2i1GLpxMASX
	 t1Cz+kFsukTSBU577dpPYyLfHuB8TJNIUhIh9jukW+H2iPPXESI8QvZJqWZ8JMEfjmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392275;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wYbaM6N+ZhsjlI42RxNSHQZolzgiV0+uEkbRcRA/qIU=;
	b=es10pHPbgf39S2kYpdBLa03f26dHXyBYzz5HtJYNo6sRNIskge5StpE+W1f/FtZK8zRD
	 l1pg3MYu4b2HIG74nZUQh/1uOC8wySyhn43GIQoS1x8Hkw0eldcIBPjh/3QSNhXdKbjrp
	 tFW+y2vffYonIPNfJie72OW/qFcNeMrhsak+P0zz43a+EleOWDpwdHrchWPdbu/7rPtej
	 FiGye6jzAeP9qGIgb6H7M4gxfNPxoUusjMF3oJaeoRI78vwohApHM9H4YuXvBhAvDAlFS
	 G6EggrjZChgposRf7XBg28I9tyCXyJk0P0TCvZLHUhkbaW1yAVlyUbc4je/9gR8scBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvcEdzIl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB90F606A32C;
	Wed, 16 Dec 2026 03:37:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvcEdzIl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D6CA1F01562;
	Wed, 16 Dec 2026 03:37:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797392275;
	bh=wYbaM6N+ZhsjlI42RxNSHQZolzgiV0+uEkbRcRA/qIU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gvcEdzIloLMEgHdHqMYVJ4br5jseSBFUWJayPPEMMpk4GUOB2+SDKXwHiJltbUjYS
	 vE8WxsvAEsvQD6sLxQk7zzwCytJSypSa3HD25pIuZ7pnuFBkpJhuJBATjA3kTxv7Wq
	 WFgUjrgChygcyhKm0f3hAYbhe3ONF43Ct7qJAre3Qqo6eutfuWVmN7r/fTOHsMotbL
	 i7VrwmFVDqSJdstUwoi+2n8VQXxjdU52HqnvT6YFpklwYrZtTMVpqfaCq8rwNsyot4
	 gAOu963v1uGwCMe+XDX8FjOUrv6BWUOr/mU1MAaPOUYDIbvAszlG49EqQCi9ME0fZa
	 iFKZoWe/1EUfw==
Message-ID: <sashiko-outbox-271998@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/4] vfio/pci: Prevent user writes to CXL DVSECs
Reply-To: sashiko-reviews@lists.linux.dev
To: mhonap@nvidia.com
Cc: kvm@vger.kernel.org, linux-cxl@vger.kernel.org
In-Reply-To: <20261216031739.2510285-5-mhonap@nvidia.com>
References: <20261216031739.2510285-1-mhonap@nvidia.com>
 <20261216031739.2510285-5-mhonap@nvidia.com>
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
Date: Wed, 16 Dec 2026 03:37:55 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] vfio/pci: continue capability dispatch after
  WARN_ON(!cap_start)
- [Medium] vfio/pci: uninitialized vconfig read in
  vfio_dvsec_config_write()
- [Medium] vfio/pci: missing cfg_size bounds in
  vfio_find_cap/ecap_start()
- [Low] vfio/pci: uninit vconfig read in vfio_dvsec_config_write() via
  ecap truncation
--

commit d2f5330942d0bec1f9b2ca360be07f7ea2122344
Author: Manish Honap <mhonap@nvidia.com>

vfio/pci: Prevent user writes to CXL DVSECs

This commit replaces the raw DVSEC config write handler with
vfio_dvsec_config_write(), which inspects DVSEC Header 1 in vconfig and
silently drops writes to DVSECs with the CXL vendor ID.

> diff --git a/drivers/vfio/pci/vfio_pci_config.c b/drivers/vfio/pci/vfio_p=
ci_config.c
> index ab0b7c82eef70..6625ad6441191 100644
> --- a/drivers/vfio/pci/vfio_pci_config.c
> +++ b/drivers/vfio/pci/vfio_pci_config.c
> @@ -286,6 +286,27 @@ static int vfio_raw_config_write(struct vfio_pci_cor=
e_device *vdev, int pos,
>  	return count;
>  }
> =20
> +static int vfio_dvsec_config_write(struct vfio_pci_core_device *vdev, in=
t pos,
> +				   int count, struct perm_bits *perm,
> +				   int offset, __le32 val)
> +{
> +	int start =3D pos - offset;

[Severity: Medium]
Can start be 0 here if vfio_find_ecap_start() fails to find a matching
capability start?

In commit "vfio/pci: Fix the start of abutting capabilities with the same
ID", vfio_find_cap_start() and vfio_find_ecap_start() return 0 when no
chain entry has map[epos] =3D=3D map[pos].  Because vfio_cap_init() and
vfio_ecap_init() only warn on overlapping capabilities before overwriting
pci_config_map, a later capability can overwrite the start byte of an
earlier one while leaving trailing bytes mapped to it.

vfio_pci_config_rw_single() only logs WARN_ON(!cap_start && cap_id !=3D
PCI_CAP_ID_BASIC) and still dispatches perm->readfn() or perm->writefn()
with offset =3D *ppos.  For capabilities using vfio_default_config_read() or
vfio_default_config_write(), perm->virt + offset and perm->write + offset
read out of bounds past the permission table and can treat slab memory as
writable bits; here start becomes 0 and reads vdev->vconfig[4] instead of
DVSEC Header 1.

Returning an error when !cap_start for a non-basic capability would avoid
dispatching with an invalid offset.

[Severity: Medium]
Can vfio_find_ecap_start() read past vdev->vconfig when resolving start?

vfio_find_ecap_start() checks only epos >=3D PCI_CFG_SPACE_SIZE before
reading *(__le32 *)&vdev->vconfig[epos].  If vfio_ecap_init() skips a
hidden or out-of-range extended capability whose next pointer is beyond
cfg_size (for example 0xffc on quirk_nfp6000 where cfg_size is 0x600) and
exhausts its loop limit, that next pointer remains in vdev->vconfig.

Any subsequent config access then reads out of bounds past vdev->vconfig,
or reads uninitialized kmalloc memory on 4096-byte devices and follows it
as the next offset.  vfio_find_cap_start() has the same missing cfg_size
upper bound when reading vdev->vconfig[cpos + PCI_CAP_LIST_NEXT], which can
read past vdev->vconfig on 256-byte devices or quirk_citrine.

Checking epos + PCI_CAP_SIZEOF <=3D vdev->pdev->cfg_size (and cpos +
PCI_CAP_LIST_NEXT < vdev->pdev->cfg_size) before indexing vconfig would
bound both loops.

> +	__le32 *header1 =3D (__le32 *)&vdev->vconfig[start + PCI_DVSEC_HEADER1];
> +
> +	/*
> +	 * Writes to a CXL DVSEC can disable CXL.mem or CXL.cache, start a
> +	 * CXL Reset or set CONFIG_LOCK (CXL r4.0 sec 8.1.3).  vfio-pci does
> +	 * not track any of this, so drop all writes to DVSECs with the CXL
> +	 * vendor ID.  vfio_ext_cap_len() includes the whole DVSEC header, so
> +	 * Header 1 is in vconfig.
> +	 */
> +	if (start + PCI_DVSEC_HEADER2 <=3D vdev->pdev->cfg_size &&
> +	    PCI_DVSEC_HEADER1_VID(le32_to_cpu(*header1)) =3D=3D PCI_VENDOR_ID_C=
XL)
> +		return count;

[Severity: Medium]
Can *header1 read uninitialized slab memory from vdev->vconfig when
extended capabilities overlap out of order?

vfio_config_init() allocates vdev->vconfig with kmalloc(), and
vfio_ecap_init() only warns on overlapping capabilities before overwriting
pci_config_map.  If a 4-byte extended capability at 0x120 chains to a CXL
DVSEC at 0x110..0x123, map[0x120..0x123] becomes PCI_EXT_CAP_ID_DVSEC while
vconfig[0x124..0x127] stays uninitialized.

When userspace writes to 0x120, vfio_find_ecap_start() returns start =3D
0x120 because 0x110 > 0x120 is false.  *header1 then reads uninitialized
memory at vconfig[0x124..0x127] instead of Header 1 at 0x114, which can
allow writes to the CXL DVSEC to reach hardware.

[Severity: Low]
Can a hidden extended capability at 0x100 also cause *header1 to read
uninitialized memory via 8-bit truncation in pci_config_map?

If the first extended capability at 0x100 reports a 16-bit ID above
PCI_EXT_CAP_ID_MAX whose low byte is PCI_EXT_CAP_ID_DVSEC (such as 0x0123),
vfio_ecap_init() turns it into a 4-byte hidden placeholder and calls
memset(map + epos, ecap, len).  That truncates ecap to 0x23 in
pci_config_map while only filling vconfig[0x100..0x103].

A write to 0x100..0x103 then dispatches vfio_dvsec_config_write() with
start =3D 0x100, reading uninitialized kmalloc memory at vconfig[0x104..0x1=
07]
and nondeterministically dropping or forwarding the write to the hidden
header.  Writing a dedicated read-only placeholder ID (or 0) into
pci_config_map when hidden is true would prevent the aliasing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216031739.2510=
285-1-mhonap@nvidia.com?part=3D4
