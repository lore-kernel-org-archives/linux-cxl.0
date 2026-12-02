Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203343;
	b=Wq6pRhS3d8WXoXYeg58+4v3AWEr2K5KuoLsYnPkYs8jOEq44bIBEH1jLLgy0J7oB1/oX
	 fBLXQPxOur58TusMeUT5fJRn39dk4ZWmMjHUflb49laAlov9Bp+cSc8QSZICr53pF90uK
	 tfQHs76JKvcx9Erb7CBT6AAH9u8Tp8G6mb2hR365BuTxJsc2mmnd2+xqPTPfhUD0LjYGQ
	 Z9sQUhtimrnrH4GIlNk5Lk/pe/wo/I3pTQsUfCdqz9YTYgbNB930PKoy5ESMevbSsuSdo
	 e//uXrxx8yUbHcxZ/UV/9CCJcT+rPyPmvHmkYrK1QoKP711nJB1soi4YFAggRWU4ykA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203343;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=0eChLPGhRJNfXRHHuwGQDx1ZvpJ0IQtzFwpGjAYjsZs=;
	b=peDP0IhqK8qxRj5UHmFLXZf2YOx2eUCA5pxSlE6mkiBdCeljrVcFwQ7v2kge/orWxpe3
	 krv50kOptUaff7Gqi10Od1Z7UxnAavcaB3f3REJ/vNXcrYaVtVWe0Jpm0Li+ZIrSaduRR
	 GuUVbsQEN+skg8Wa0358DafLHPdlrbHdikYQDh60AtFdfYQK4BAPOWonqSc1CiHknyYWX
	 5n1vb1rXSolpIoxJbxAamC7C1hfSLkvTvKIyzvyj7ghqFMRf20XJwUe+sIhloIr9F9qPE
	 11zafC/zoc/joBpaf7wcSI2LIdfGASEY31TnYdAfECtn8GsUdqC4PhRfQQkPnaLctig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y/eoRFlC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F3FA606A32F;
	Wed,  2 Dec 2026 09:22:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y/eoRFlC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A04DC1F0089B;
	Wed,  2 Dec 2026 09:22:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203342;
	bh=0eChLPGhRJNfXRHHuwGQDx1ZvpJ0IQtzFwpGjAYjsZs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y/eoRFlCvA7/4gx/xs1aAr7moaqw12CSo8UtG+wIo9Pg0wByjhRkatd/88mARdZS+
	 vKvrnRQO5QdqM6Qw10vO6v874zVtwH4CBzQQY6/jBC6cgbAb3Yt7igpwrf6UIKxmEP
	 iPYt4iUePZnO8bqrI6f0AwCAmULyqYyQKz4Lqw70aQrWJiiltUSquloEASeO6WkuDb
	 fD+CLaEHzciGUzRE6zH5UUWpOwiQSqzyiOyqfggYLpPpxclj2CAJeIFpVLFXOeNUSe
	 7rqvTun/peZ7Btv9R1v2Q2a7OMCxADUVtqIc7pP33VTaLlMTE4K43RtLo2gRtxYM9B
	 v0TqYQ4ScxV3Q==
Message-ID: <sashiko-outbox-245290@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] vfio/pci: Make the CXL DVSEC read-only
Reply-To: sashiko-reviews@lists.linux.dev
To: mhonap@nvidia.com
Cc: kvm@vger.kernel.org, linux-cxl@vger.kernel.org
In-Reply-To: <20261202091105.1674275-3-mhonap@nvidia.com>
References: <20261202091105.1674275-1-mhonap@nvidia.com>
 <20261202091105.1674275-3-mhonap@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 09:22:22 +0000
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] vfio/pci: vfio_pci_cxl_dvsec() leaves single-capability CXL
  DVSECs writable
--

commit 19e2a95ba8c72061f8495872d7deca8225c841c5
Author: Manish Honap <mhonap@nvidia.com>

vfio/pci: Make the CXL DVSEC read-only

This commit locates the PCIe DVSEC for CXL Devices capability during
config space initialization and switches its permissions to read-only.

> diff --git a/drivers/vfio/pci/vfio_pci_config.c b/drivers/vfio/pci/vfio_p=
ci_config.c
> index dd0b899fbdfdf..2bc0c7cbc4b7b 100644
> --- a/drivers/vfio/pci/vfio_pci_config.c
> +++ b/drivers/vfio/pci/vfio_pci_config.c
> @@ -1746,6 +1746,23 @@ static int vfio_ecap_init(struct vfio_pci_core_dev=
ice *vdev)
>  	return 0;
>  }
> =20
> +static u16 vfio_pci_cxl_dvsec(struct pci_dev *pdev)
> +{
> +	u16 dvsec, cap;
> +
> +	dvsec =3D pci_find_dvsec_capability(pdev, PCI_VENDOR_ID_CXL,
> +					  PCI_DVSEC_CXL_DEVICE);
> +	if (!dvsec ||
> +	    pci_read_config_word(pdev, dvsec + PCI_DVSEC_CXL_CAP, &cap))
> +		return 0;
> +
> +	if (!(cap & PCI_DVSEC_CXL_CACHE_CAPABLE) ||
> +	    !(cap & PCI_DVSEC_CXL_MEM_CAPABLE))
> +		return 0;

[Severity: High]
Does vfio_pci_cxl_dvsec() leave PCI_DVSEC_CXL_DEVICE writable on CXL
functions that advertise only CXL.mem or only CXL.cache?

Using || requires both capability bits to be set, so Type 3 (CXL.mem-only)
and Type 1 (CXL.cache-only) functions return 0 and keep
vfio_raw_config_write(), allowing userspace to modify Mem_Enable or
Cache_Enable, trigger an uncoordinated CXL reset, or set Config Lock.
Should this check !(cap & (PCI_DVSEC_CXL_CACHE_CAPABLE |
PCI_DVSEC_CXL_MEM_CAPABLE)) instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202091105.1674=
275-1-mhonap@nvidia.com?part=3D2
