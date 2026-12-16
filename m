Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427621;
	b=0XLS5q4861na95fo5/YlWisBY13urIv77pLIRWJKmyG0h1AcTOObtNlsVr8+K9qRuX2M
	 /5E3VeHn/kyr2Ov3/WFUprv49RrbcmUNHTvi5v8AxyM9DtCri3Jmd97IM2LoxzfjFuPAW
	 6RrM/28Wqzmf22pt6P/DuSFXyBQLww9B7BwQbB2IUw4k/ex7LldPQxfrPu2+ZIjLnpnWy
	 FEVQY6MA1VtzpJ3fOLP0/Klf6i89W19rdyUzg1Qw6vruSGnJSPIJIIC9NAaif7avTKC0/
	 /Cz5XyEMOY6lSdL6Kffit9zL6yiwHvuVQYla1i9EK93evICi0nnzLBkjNs9578nRUsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427621;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pZYunW3K+1NbUjfr+7A/a7KVZMCqB7oJ8f9Kj+rzXOw=;
	b=YYkxyakn1D8PXXqQaCTX2MqbBSIxEsrLwaCOvsvq1Q1Wa9auuursUxORc1oszmrGJz7b
	 yhdP1d6/Vj/646sedMYlSDS1IaRRvh4Pyk1LaCZA8DYMXxb962hLscKZW6U54RDxFFr3n
	 dm7K6ub63pXcUr1/8lz+SV7TekrMWuBagYjoHBSEYsbSBxPVtYvS6wyDa93u8SKIVKTqn
	 EgqMJ2xyV+KS/pSh58zpx4I+Jpyp1sMoJ0sKEXKZF96kPXwkzXA+lginPHpyDP9MuBA58
	 cD+v6zUFCkoVxXI2qupZ/gEXB1LhoUxXFCxI86I2kI0C0IfAl5Rs9Xqg2u/qAfZuVSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVOSwqI+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A7F606A31D
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 13:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVOSwqI+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE5811F01566;
	Wed, 16 Dec 2026 13:27:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797427621;
	bh=pZYunW3K+1NbUjfr+7A/a7KVZMCqB7oJ8f9Kj+rzXOw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=iVOSwqI+fn7Rmi0BnAYfmpL7MEo7YUtBa6tzbe2Ant7yUUIuO3EaIFNK1JJ4lznOp
	 uOcVn+SOL2bQjSrmNE8cR+LmIWgc0jRQqrYOKobUey4xHNUVNIewyrWUhmxX7yfcnQ
	 SUoef15TfJyLDXBVyI8W9rGTPZ/DxaFoxZ+150FYOyrutLHs/KMKsqVSlAWSHgYaH+
	 89snbvcTe7BqOj/1fV8hC6ItkfUUy01iZjNfGDaaIXzHPercv9kZ7QDcCLxVrxdzTL
	 YpnkVb24TJ8E6zAdICkzdRheRSI3FMV9BEMiZWRk5cWL4p+cvDmGnwfUTZEjZMIZlX
	 XNG89cYSgQyjQ==
Message-ID: <sashiko-outbox-273068@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] cxl/region: Fail region creation for a root decoder
 without a CXL window
Reply-To: sashiko-reviews@lists.linux.dev
To: "Unsung Lee" <unsung0317@gmail.com>, linux-cxl@vger.kernel.org
In-Reply-To: <20261216132004.4185-1-unsung0317@gmail.com>
References: <20261216132004.4185-1-unsung0317@gmail.com>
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
Date: Wed, 16 Dec 2026 13:27:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] cxl: data race on cxlrd->res between pair_cxl_resource() and
  __create_region()
--

commit 2e65e1cea13695ed01edd317164afaae85577479
Author: Unsung Lee <unsung0317@gmail.com>

cxl/region: Fail region creation for a root decoder without a CXL window

This commit rejects region creation in __create_region() with -ENXIO when
a root decoder has no paired CXL window resource, logs unpaired root
decoders in pair_cxl_resource(), and updates the add_cxl_resources()
kernel-doc.

> diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
> index f8c88113de357..e7600f18e7224 100644
> --- a/drivers/cxl/core/region.c
> +++ b/drivers/cxl/core/region.c
> @@ -2812,7 +2812,7 @@ static struct cxl_region *__create_region(struct cx=
l_root_decoder *cxlrd,
>  {
>  	int rc;
> =20
> -	if (cxlrd->dead)
> +	if (cxlrd->dead || !cxlrd->res)
>  		return ERR_PTR(-ENXIO);

[Severity: Medium]
Can this read of cxlrd->res race with pair_cxl_resource()?

During cxl_acpi_probe(), __cxl_parse_cfmws() publishes the root decoder via
cxl_decoder_add() before add_cxl_resources() and pair_cxl_resource() run.
Because create_pmem_region and create_ram_region are immediately visible in
sysfs, a userspace write can enter create_region_store() concurrently with
pair_cxl_resource():

CPU0                              CPU1
cxl_acpi_probe()
  acpi_table_parse_cedt(...)
    __cxl_parse_cfmws()
      cxl_decoder_add(cxld)
                                  create_region_store()
                                    lock(&cxlrd->regions_lock)
                                    __create_region()
  device_for_each_child(...)
    pair_cxl_resource()
      cxlrd->res =3D ...                if (!cxlrd->res)  <-- data race

pair_cxl_resource() writes cxlrd->res with a plain store without holding
cxlrd->regions_lock, while create_region_store() holds only
cxlrd->regions_lock when __create_region() reads it.  This is a data race
on cxlrd->res and can cause a transient -ENXIO on a valid root decoder.

Taking cxlrd->regions_lock around the cxlrd->res assignment in
pair_cxl_resource() would fix the data race, and deferring
cxl_decoder_add() until after resource pairing would also close the
transient -ENXIO window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216132004.4185=
-1-unsung0317@gmail.com?part=3D1
