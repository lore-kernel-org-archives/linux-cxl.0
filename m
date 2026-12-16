Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386189;
	b=CbPTnuLP9R4VMUf+zmuAkO712GZNFs1t5M9f+hVZ3DhaD5pBE37mCZ5MMrIBqw5EM1+l
	 PN54jznIQ6QoLF2/zkojsK82Q8GpXS6FZxNqLuir6b6cJsBxGXOQwpfpIxVVnHiVu80cp
	 5QYjteLUso4qY8OHhvI0b1Tst6ccE7rq5QXj1bY4Nnx7tfu4LGR9roDzthpjBbHBFU6/H
	 xu0q2kYctN0JHlvwX8CAU90oSu8pd31apJn7frpNtJNiMnlwLwZrgRFahwWBf/3G7FN37
	 c4LcXtmwlKvHIu+igiS2LesWv6rYmDq34T5SygwJpsdzoo8fp5Mkaelko2jxoNATqFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386189;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4/VdajJweFMkerhaoM/KgLjpulicKbTi6bJim6nj/gY=;
	b=kNLiHAUwawGlDigqiCJIO/HDyfz4EoJ75Z2x+/cLvvKlM12zImSFj6FjHWNom9Qh8bQu
	 Ama9CEXgQddaBHwQGBYOM5qHpzHMpZM3BkilOH5fjg4s/G5kpJMZwESKkLfAIahqmYaoD
	 PkzWupuPR5PINHh/KECvl0G6qcN1k0w2Ng/4qtLbm9jwpV2lRta4WHj7Ve3gi0JTO+luy
	 XCroObSjcc/lQxI5p/tBusBeNs5HxcSYiT4LywzLFe8xBt5XRvQHM5HBfvH3D+9aKsQRc
	 RnrgtlW2zWRmsEcpl7VVghR9FQNCVWe7TTsIfgbtR26t5izvtBhmK3zH2hdXCmeslJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RerwQmWZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE84606A31D
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 01:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RerwQmWZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBC2A1F00936;
	Wed, 16 Dec 2026 01:56:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386188;
	bh=4/VdajJweFMkerhaoM/KgLjpulicKbTi6bJim6nj/gY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=RerwQmWZ0oandE64JQRvi8ZWegNyz7Pg1onjr9OxyhbmyUk5bHg44ZvUWFfZXbita
	 FPZeuCW6A/UXpvuRfDfOozYHVcEBCYjWP9MFzl5d6yKKyC8b6fjWMxL+iwNHeO9l7o
	 9Pk4bt94KfLSdCexbM8nEiMMaf0e9RRiGWKwl1+qMLJuwEifbvp8A5trShmOtrkJun
	 H/eFWNhrSVoPUC9yyH3MjXCrsYHJz7TjCBVU8SjVzZcnRnIt39E/gg4UOQ4CmIb7yO
	 X/h9dJZVHkVM9rSwFH5tv9F/NEbSg+GUCRO44eJJOnW19VIx4tf1O4jBrTijPS41Zv
	 vfSGEZpojaf8Q==
Message-ID: <sashiko-outbox-271830@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 03/20] cxl/region: Add dynamic DAX region support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anisa Su" <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org
In-Reply-To: <20261216014157.17959-4-anisa.su887@gmail.com>
References: <20261216014157.17959-1-anisa.su887@gmail.com>
 <20261216014157.17959-4-anisa.su887@gmail.com>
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
Date: Wed, 16 Dec 2026 01:56:28 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] cxl/region: poison_efault_forgiven() omits
  CXL_PARTMODE_DYNAMIC_RAM
- [Medium] cxl/region: cxled_dcd_enabled() races with and precedes
  cxl_event_config()
--

commit b1b36284056816100d628ffbf2fe29091e9e6958
Author: Ira Weiny <iweiny@kernel.org>

cxl/region: Add dynamic DAX region support

This commit adds dynamic capacity (DC) region support to the CXL region
and DAX bus layers, enforcing matching partition properties, disabling
interleaving and range mapping, and creating zero-sized seed DAX devices
under IORESOURCE_DAX_DCD.

> diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
> index 58ed0735fcc20..0c393bc103950 100644
> --- a/drivers/cxl/core/region.c
> +++ b/drivers/cxl/core/region.c

[ ... ]

> @@ -2085,6 +2092,24 @@ static int cxl_region_attach(struct cxl_region *cx=
lr,
>  		return -EINVAL;
>  	}
> =20
> +	/* A DC region's flavor is fixed; every member partition must match */
> +	if (cxlr->mode =3D=3D CXL_PARTMODE_DYNAMIC_RAM) {
> +		struct cxl_dpa_partition *part =3D &cxlds->part[cxled->part];
> +
> +		if (!cxled_dcd_enabled(cxled)) {
> +			dev_dbg(&cxled->cxld.dev, "DCD not enabled\n");
> +			return -ENXIO;
> +		}
> +		if (part->shareable !=3D cxlr->shareable ||
> +		    part->read_only !=3D cxlr->read_only) {
> +			dev_dbg(&cxlr->dev, "%s: partition is %s, region is %s\n",
> +				dev_name(&cxled->cxld.dev),
> +				cxl_dc_mode_name(part->shareable, part->read_only),
> +				cxl_dc_mode_name(cxlr->shareable, cxlr->read_only));
> +			return -EINVAL;
> +		}
> +	}

[Severity: Medium]
Can cxled_dcd_enabled() here (and in construct_region()) run before
cxl_event_config() disables DCD, or race with it?

In cxl_pci_probe(), devm_cxl_add_classdev() publishes the memdev and
runs endpoint port probing before cxl_event_config() is called:

CPU0                                CPU1
cxl_pci_probe()
  devm_cxl_add_classdev()
    ... -> construct_region()
      cxled_dcd_enabled()  <-- runs before cxl_event_config()
                                    store_targetN() -> cxl_region_attach()
                                      cxled_dcd_enabled()  <-- data race
  cxl_event_config()
    cxl_disable_dcd(mds)

Autodiscovery checks cxled_dcd_enabled() before cxl_event_config() can
call cxl_disable_dcd(), and concurrent sysfs targetN writes read
mds->dcd_supported without locking or READ_ONCE()/WRITE_ONCE().  A DC
region can therefore be assembled and probed into a live DAX device even
when cxl_event_config() disables DCD and leaves no interrupt handler
servicing DC events.

[ ... ]

> @@ -4267,6 +4312,7 @@ static int cxl_region_probe(struct device *dev)
> =20
>  		return devm_cxl_add_pmem_region(cxlr);
>  	case CXL_PARTMODE_RAM:
> +	case CXL_PARTMODE_DYNAMIC_RAM:
>  		rc =3D devm_cxl_region_edac_register(cxlr);
>  		if (rc)
>  			dev_dbg(&cxlr->dev, "CXL EDAC registration for region_id=3D%d failed\=
n",

[Severity: Medium]
Should poison_efault_forgiven() and cxl_get_poison_by_memdev() also
forgive -EFAULT for CXL_PARTMODE_DYNAMIC_RAM?

Newly created DC regions start with no backed extents, and
cxl_dc_check() sizes the partition to decode_len * 256M, so
cxl_trigger_poison_list() querying the full decoder or partition DPA
range can receive CXL_MBOX_CMD_RC_PADDR (-EFAULT).  Because
poison_efault_forgiven() in drivers/cxl/core/region.c and
cxl_get_poison_by_memdev() in drivers/cxl/core/memdev.c only forgive
CXL_PARTMODE_RAM, poison_by_decoder() aborts the walk and fails
trigger_poison_list with -EFAULT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216014157.1795=
9-1-anisa.su887@gmail.com?part=3D3
