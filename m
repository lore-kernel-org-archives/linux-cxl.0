Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168099;
	b=Leo/jZYin0db0yAvTslLvXtMTWdowfmJu2/jCv/4/RNUo8rZJ1INYvwRpeAJscpjkmlx
	 qRUqfXwXIwOiHDUDOn815B49OWGSm/yJxFJZeBEgvMciSNSk9MAQOhG+hBToUrmO3VhPC
	 BjJsZr09qHn63jXr+yDAU3KtOe0hVLkqJgDTIrn2aTTbXBzERQo+G0vRs2DAr3rF3NsLd
	 waVz6Fw9X2c4H1K2DEpVl9ekNmlZL862+KNwPjJS4w+zN9cnUi6fGLuvd+EekMU6LEPSO
	 3OZ0OSU68vjaLGbBlLICH3v/anSo5Pgr645/44ccxVceZWIo29uh2n2orRypcOqDasQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168099;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1yfx638OBoNihUWY31pZok0fyfbRIBVje9YehM3Irb0=;
	b=atxXUhh5ho+UWChjZd7dV4/IHu5SPZF95StnLuk4W+Z3SBU0eVNHdrwOAVkJTgDFYD/0
	 zHpEXRKcKchmvvpYnCxvCVQPnw/6Fy6hskmY5Jl3O0w/zvr7MqXKtWTgRGtGiFQtXZ0ps
	 1r4MZZHZKdYC0gQpIjZFMera7lEEbq9Tvq+71mAijuN3qWEdFWCTRGNxV/1Jt+irfHqux
	 pjgn0hgaQSavDPGG0VcsadeOYS/r7wOYrLOJ8PYNmwcjuYYsKeP6qs+W96C6a03dEZl2u
	 e5HXBWJTSQmWujnsVVCCUkOk4kzdxVwne5p41EAO9oS4Fvufqhv+tyyGXN6UTbNE9YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G7qx9CNs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3925606A31D;
	Sun, 13 Dec 2026 13:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G7qx9CNs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FB1B1F00936;
	Sun, 13 Dec 2026 13:21:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168099;
	bh=1yfx638OBoNihUWY31pZok0fyfbRIBVje9YehM3Irb0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G7qx9CNsJbkHcnWrf97m1gnHNkR8Ab2pnFkmXIGDbQPYdmsnugR95z7t/2sIRklni
	 ncMmGKErTa5HjAtccFCUlYwLXV3XShGaEjxpOW4E9pldU4JyWuLTDxTjDBm8cs8NSd
	 BGsFT+f8hqwVvO9NGtzL5BTUHuTJCav+fudpPVhheheTGJ/2XR0RDFfy3sTQ8nHWGi
	 DktvYiFx78xPt5Mo7lT419hiTFcZyo9ujguAb/Q4ocJJjOUGNZwENbFemrdD71WxXe
	 1xeaB7o6+f66zhqOLaIX5HB/coTZOnRKr+zbag9XbnzhCqPj4TvSJr8UOKgC/pokns
	 aWLwqRR3Kc9Wg==
Message-ID: <sashiko-outbox-266806@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] vfio/pci: Find the start of abutting
 capabilities with the same ID
Reply-To: sashiko-reviews@lists.linux.dev
To: mhonap@nvidia.com
Cc: kvm@vger.kernel.org, linux-cxl@vger.kernel.org
In-Reply-To: <20261213130236.3683937-2-mhonap@nvidia.com>
References: <20261213130236.3683937-1-mhonap@nvidia.com>
 <20261213130236.3683937-2-mhonap@nvidia.com>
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
Date: Sun, 13 Dec 2026 13:21:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] vfio/pci: hardware config reads past cfg_size before bounds
  checks
--

commit 27cd3593606dffd7f6d855d7fd34d840d10d8c7c
Author: Manish Honap <mhonap@nvidia.com>

vfio/pci: Find the start of abutting capabilities with the same ID

This patch tracks PCI capability start offsets in a bitmap so
vfio_find_cap_start() and vfio_pci_cap_remaining_dword() can distinguish
back-to-back capabilities with the same ID.  It also enforces minimum
lengths for variable-length vendor/DVSEC capabilities and hides
capabilities that run past config space.

> diff --git a/drivers/vfio/pci/vfio_pci_config.c b/drivers/vfio/pci/vfio_p=
ci_config.c
> index 9914f3ac69aef..3cdcf3c9f5168 100644
> --- a/drivers/vfio/pci/vfio_pci_config.c
> +++ b/drivers/vfio/pci/vfio_pci_config.c

[ ... ]

> @@ -1663,6 +1683,12 @@ static int vfio_ecap_init(struct vfio_pci_core_dev=
ice *vdev)
>  			}
>  		}
> =20
> +		if (epos + len > pdev->cfg_size) {
> +			pci_warn(pdev, "%s: ecap %#x@%#x runs past config space\n",
> +				 __func__, ecap, epos);
> +			len =3D 0;
> +		}
> +
>  		if (!len) {
>  			pci_dbg(pdev, "%s: hiding ecap %#x@%#x\n",
>  				__func__, ecap, epos);

[Severity: Medium]
Can vfio_ecap_init() still perform hardware config reads past
pdev->cfg_size before reaching this bounds check?

If a variable-length extended capability such as PCI_EXT_CAP_ID_VNDR sits
at epos =3D 0xffc, vfio_ext_cap_len() reads epos + PCI_VNDR_HEADER (0x1000)
before the epos + len > pdev->cfg_size check runs.  On x86 MMCONFIG,
pci_mmcfg_read() returns -EINVAL above 4095, aborting vfio_config_init().

On generic ECAM, pci_ecam_map_bus() masks 0x1000 down to 0x0000 via
PCIE_ECAM_REG_MASK.  With the new PCI_CAP_SIZEOF minimum in
vfio_ext_cap_len(), a zero length read from 0x0000 becomes 4 and passes
epos + len <=3D pdev->cfg_size, exposing a bogus VSEC.

vfio_ecap_init() also reads epos without checking it fits in cfg_size, and
vfio_cap_init() reads pos, pos + PCI_CAP_LIST_NEXT, and vfio_cap_len()
registers before checking pos + len > end, which can read past cfg_size on
quirk-truncated devices such as quirk_nfp6000() or quirk_citrine().

Checking the capability and length-register offsets against pdev->cfg_size
(or end) before issuing the config reads would avoid out-of-bounds
hardware accesses.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213130236.3683=
937-1-mhonap@nvidia.com?part=3D1
