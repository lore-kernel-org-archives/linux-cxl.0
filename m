Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386037;
	b=t3Gw4JND7QPMzcoR/41CXGLQARlzpo2I9/Dc34Mc7gnG+9/5kVk5iJs3zbb0PrLYmq3K
	 29yuvYxY1PEQ0SEmHuUUWS9aw9jA0m0wh021HUd8RCKjwWBt/Ofoo/c/v+UfS2ZUj19q4
	 FOinHu2NZhM1DdxrBrI5kRaoWSKOeAA7PoMC0bspCVd5ORBKTRBIuYhAjhbda2O8Mx7aD
	 5jzhoJoyjfz5G5FioCn6gmvsbCjVWkCL2PghPZN+tXCAqYIsECVEvSSksP9JjADTfIg39
	 mrB+KA8XDvALHgHeHIku8bGNDkqjU7POVWg3LuKw2uE1emud8ckZkMgWnx1svLgSdVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386037;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F+8b2gyYRJcATk1OJCMBJyheHovhpgxWr5d86I6W8Ok=;
	b=UIPj+pqcbm7KNTxGxX/FlenzR4RFLzD0h5UaOVMxUyNrXiZbncmu6Cn70BTouSd+uBDR
	 r7vjQKP0B1yC2lQGRr9YNnVrZth6YhBmz/Nb9y8CyMKJOlWHdUbfd0nArxMSTG+YmfDz4
	 JlZbasllW7yIZviKYb701WB0WBwQYSc+oRgVt27BXkSmaMaM6pDwjyxJlQ1NW0hrybdwa
	 3hbW0xenjR7hwq9r2l87MClYZmjiQLQrvVUuSk3dk+3MbCNasjcAyTGMBiV6gBdI+tebw
	 xqG3OKe3s1nLIx+oQh9nUtUu6GXFthtJSKZL9famVy0VVgzXw1vrCXgomO3Nm1o9FKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQKbCvge;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CBF6606A31D
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 01:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQKbCvge
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 236471F00936;
	Wed, 16 Dec 2026 01:53:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386037;
	bh=F+8b2gyYRJcATk1OJCMBJyheHovhpgxWr5d86I6W8Ok=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=RQKbCvgeDxddxUn6cW6cPS1sH4nmZSR7ZV9aJO3L0WmJErTtvwMMybruqj3yjIuD9
	 8QRbBfQG0eq5UZ8Rp3dgWIxqcpPWlD3HN/NOKIBR+KKoMBvanW8vqKTcLb72C1n6Zs
	 0c7zKY+BCvoyF/uQxKVl4tTeySvm2fdeG0/Hj+10IZq27p1nzVcjq3uKOx0hdmPaoC
	 5bqGR2yA+CEuUxjjePeKCB9rb7dzD67xUgjBYxVaP5Foc4UanwetMo8uqkU1qABOIq
	 nP9hq9Q4sOpfcECCZnEiL9nauG+90IV5rXKST+r96X7WU2MTCwqlqWGxxvUuTNlF+m
	 VxFq++V2XHS1A==
Message-ID: <sashiko-outbox-271822@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 02/20] cxl/port: Add dynamic capacity options to
 endpoint decoder mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anisa Su" <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org
In-Reply-To: <20261216014157.17959-3-anisa.su887@gmail.com>
References: <20261216014157.17959-1-anisa.su887@gmail.com>
 <20261216014157.17959-3-anisa.su887@gmail.com>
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
Date: Wed, 16 Dec 2026 01:53:51 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] cxl/port: mode_show() and __cxl_dpa_alloc() ignore disabled
  DCD state
- [Medium] cxl/port: unsynchronized TOCTOU race on dcd_supported in
  mode_store()
--

commit 2a2126facde8ad08b1dae3a24b8da01fa0c9b561
Author: Anisa Su <anisa.su@samsung.com>

cxl/port: Add dynamic capacity options to endpoint decoder mode

This patch extends endpoint decoder mode reporting and selection to
support dynamic capacity partitions qualified by their shareable and
read-only properties, and rejects DC mode selection when DCD is disabled.

> diff --git a/drivers/cxl/core/port.c b/drivers/cxl/core/port.c
> index f3705ea44db77..4d0cefb412856 100644
> --- a/drivers/cxl/core/port.c
> +++ b/drivers/cxl/core/port.c

[ ... ]

> @@ -215,6 +249,9 @@ static ssize_t mode_show(struct device *dev, struct d=
evice_attribute *attr,
> =20
>  	if (part < 0)
>  		desc =3D "none";
> +	else if (cxlds->part[part].mode =3D=3D CXL_PARTMODE_DYNAMIC_RAM)
> +		desc =3D cxl_dc_mode_name(cxlds->part[part].shareable,
> +					cxlds->part[part].read_only);
>  	else
>  		desc =3D cxlds->part[part].res.name;

[Severity: Medium]
Should mode_show() check cxled_dcd_enabled(cxled) before emitting a
dynamic capacity selector?

If CDAT DSMAS validation fails in cxl_endpoint_parse_cdat(),
cxl_dcd_dsmas_missing() disables DCD while leaving the DC partition in
cxlds->part[] with shareable and read_only still false.

A pre-programmed committed decoder covering that range is still bound to
the partition by __cxl_dpa_reserve(), so mode_show() emits dynamic_ram
for a partition whose attributes are unknown and that mode_store()
rejects with -ENXIO.

Similarly, __cxl_dpa_alloc() does not check cxled_dcd_enabled(cxled), so
writing dpa_size can still allocate DPA from a DC partition if
cxled->part was assigned before cxl_event_config() disabled DCD.

> @@ -225,17 +262,25 @@ static ssize_t mode_store(struct device *dev, struc=
t device_attribute *attr,
>  			  const char *buf, size_t len)
>  {
>  	struct cxl_endpoint_decoder *cxled =3D to_cxl_endpoint_decoder(dev);
> +	bool shareable =3D false, read_only =3D false;
>  	enum cxl_partition_mode mode;
>  	ssize_t rc;
> =20
> -	if (sysfs_streq(buf, "pmem"))
> +	if (sysfs_streq(buf, "pmem")) {
>  		mode =3D CXL_PARTMODE_PMEM;
> -	else if (sysfs_streq(buf, "ram"))
> +	} else if (sysfs_streq(buf, "ram")) {
>  		mode =3D CXL_PARTMODE_RAM;
> -	else
> -		return -EINVAL;
> +	} else {
> +		if (cxl_dc_mode_parse(buf, &shareable, &read_only))
> +			return -EINVAL;
> +		mode =3D CXL_PARTMODE_DYNAMIC_RAM;
> +	}
> +
> +	/* The DC partition may outlive DCD support; refuse it when disabled */
> +	if (mode =3D=3D CXL_PARTMODE_DYNAMIC_RAM && !cxled_dcd_enabled(cxled))
> +		return -ENXIO;
> =20
> -	rc =3D cxl_dpa_set_part(cxled, mode);
> +	rc =3D cxl_dpa_set_part(cxled, mode, shareable, read_only);

[Severity: Medium]
Can cxled_dcd_enabled(cxled) race with cxl_event_config() disabling DCD
during cxl_pci_probe()?

cxl_pci_probe() calls devm_cxl_add_classdev() before cxl_event_config().
Because cxl_mem and cxl_port probe synchronously, decoderX.Y/mode is
published in sysfs before cxl_event_config() finishes:

CPU0                              CPU1
cxl_pci_probe()
  devm_cxl_add_classdev()
    ...
      devm_cxl_endpoint_decoders_setup()
                                  mode_store()
                                    cxled_dcd_enabled()  /* reads true */
  cxl_event_config()
    cxl_disable_dcd()  <-- data race on dcd_supported
                                    cxl_dpa_set_part()  <-- binds DC part

mode_store() reads mds->dcd_supported without locking outside
cxl_rwsem.dpa, while cxl_disable_dcd() clears it with a plain write.
This is a data race on mds->dcd_supported and lets mode_store() bind a
decoder to a DC partition even after DCD is disabled without an IRQ.

Checking cxled_dcd_enabled() inside cxl_dpa_set_part() under
cxl_rwsem.dpa and synchronizing cxl_disable_dcd() with the same lock
would close the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216014157.1795=
9-1-anisa.su887@gmail.com?part=3D2
