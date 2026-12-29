Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798568613;
	b=NFSJ2S8E4h+ogNbVJ/82qH6DCm3OEo2QyckPzxQVosKNaNukWi19erdcExPjNeD64DfQ
	 /3A3bv2tf0oWD0p4rXSSbbp5BCqhf7ckZSwYhty+vMBHE4oE4LGU7Rb/eF32AyTJZbG8d
	 bi5HR7yylRwh11ZdAre9O5tVMb3N1RHUpO427tUqb6wkh2V415GFNi5vTtHBV5ei9KVfk
	 5o8eBG8IJa5sRC2mWj2QECXcVwfOF0nZywWnkM+x05iM8VYGiuYPZfQk88gM2ht6oTP8B
	 52GQb30bDApz1UPzA/tNddVdOziIGH0YqYW7U8xmZVm2XQAtRxj7Vib9bZofKoEvN0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798568613;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XWIPrNfIVCJrwh6ZbLcP0kxdcpn2KkH5SpKCVTdU/PQ=;
	b=Fcwelg9+hHaWaZImHw0JBwzdQzrUDYHk8jtasOpY0ufLvJDcYccywvTGrKUfdDUI19Yj
	 hcaQE7DqPCMOlB4aL1zsf2jRh16rHBVQcJxpyA2xPJ/wG1EkrMzbxj+7VP9JPW1+omD1w
	 7JKvQxoRqzhf2RqR0olpCvx1L1bsT67wnGtlhzIRyW6ULPAdbpnwl5XHYgzioMTQFB1o6
	 3x57wTdSKFb/J4yqF4E+r2sxVqH+xfEAlzBdDhOvfMmGl2jbhaKraBNgL0InILV0YUgef
	 hBs2DXEoq5hLDHncF3GSIjIPFcRHdrFUS1fe5Pg214R6ryyr2N6dqvWI1UlBk9QJ50A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P7Cqd+ce;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 328B5606A31F
	for <linux-cxl@vger.kernel.org>; Tue, 29 Dec 2026 18:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P7Cqd+ce
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A84C01F000D9;
	Tue, 29 Dec 2026 18:23:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798568612;
	bh=XWIPrNfIVCJrwh6ZbLcP0kxdcpn2KkH5SpKCVTdU/PQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P7Cqd+ceqIAsJU5UxRQC36zZxZKyfSDSHvq1U3Uv19qCry707VsMpBC2IaAG1byEq
	 VID5iExWUpwc3SGJsuo6COSrSlT/RHlt5c6Ao/Oc3fPVouhvUcDW9MY+fKzvYzCi4l
	 yiFXbtFq9PSG2PvLy+CE78PH2YyND7e+2g7qwHjNumnQ+c0Nf76DE0blMTozWZrpPU
	 MfuNJBMxBAlWhMnZUQcgehdKJixB21ez+ODPxfakrqHmlD/Z5eiojIUhS9SxnrunrZ
	 ztHAfo95H3imV3xYiLY+hqt3b1OFZzcmx8IgTKqSuzOi9i6nCtldzqKSkwkUOhM+zl
	 /IDr5H6XheFcw==
Message-ID: <sashiko-outbox-291943@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/5] cxl/memdev: Unbind the parent only while the memdev
 is registered
Reply-To: sashiko-reviews@lists.linux.dev
To: mhonap@nvidia.com
Cc: linux-cxl@vger.kernel.org
In-Reply-To: <20261229181217.1604355-2-mhonap@nvidia.com>
References: <20261229181217.1604355-1-mhonap@nvidia.com>
 <20261229181217.1604355-2-mhonap@nvidia.com>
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
Date: Tue, 29 Dec 2026 18:23:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] cxl/memdev: TOCTOU race in detach_memdev() can unbind new
  parent driver
--

commit c2c9a189e9ea1c5c18e295e6485385a92b32efa6
Author: Manish Honap <mhonap@nvidia.com>

cxl/memdev: Unbind the parent only while the memdev is registered

This commit checks whether the memdev is still registered under the
parent's device lock before detach_memdev() unbinds the parent driver.

> diff --git a/drivers/cxl/core/memdev.c b/drivers/cxl/core/memdev.c
> index 787988e92965a..2f77e6016b914 100644
> --- a/drivers/cxl/core/memdev.c
> +++ b/drivers/cxl/core/memdev.c
> @@ -757,6 +757,12 @@ static void cxl_memdev_unregister(void *_cxlmd)
>  	put_device(dev);
>  }
> =20
> +static bool cxl_memdev_registered(struct cxl_memdev *cxlmd)
> +{
> +	guard(device)(cxlmd->dev.parent);
> +	return cxlmd->cxlds;
> +}
> +
>  static void detach_memdev(struct work_struct *work)
>  {
>  	struct cxl_memdev *cxlmd;
> @@ -766,12 +772,12 @@ static void detach_memdev(struct work_struct *work)
>  	/*
>  	 * When the creator of @cxlmd sets ->attach it indicates CXL operation
>  	 * is required. In that case, @cxlmd detach escalates to parent device
> -	 * detach.
> +	 * detach, unless the creator already removed @cxlmd.
>  	 */
> -	if (cxlmd->attach)
> -		device_release_driver(cxlmd->dev.parent);
> -	else
> +	if (!cxlmd->attach)
>  		device_release_driver(&cxlmd->dev);
> +	else if (cxl_memdev_registered(cxlmd))
> +		device_release_driver(cxlmd->dev.parent);

[Severity: Medium]
Can this lock drop between cxl_memdev_registered() and
device_release_driver() still unbind a newly bound parent driver?

cxl_memdev_registered() releases device_lock(cxlmd->dev.parent) before
returning, and device_release_driver() reacquires it with drv =3D=3D NULL,
unconditionally unbinding whatever driver is currently attached:

CPU0                              CPU1
detach_memdev()
  cxl_memdev_registered()
    device_lock(parent)
    cxlmd->cxlds !=3D NULL
    device_unlock(parent)
                                  device_release_driver(parent)
                                    ...
                                    cxl_memdev_shutdown()
                                      cxlmd->cxlds =3D NULL
                                  device_driver_attach(new_drv, parent)
  device_release_driver(parent)
    device_lock(parent)
    __device_release_driver()     <-- unbinds new_drv

If the parent is unbound and rebound (for example to vfio-pci) in that
window, detach_memdev() detaches the new driver instead of skipping the
unbind.

Checking cxlmd->cxlds and releasing the parent driver under the same
device_lock(cxlmd->dev.parent) critical section would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229181217.1604=
355-1-mhonap@nvidia.com?part=3D1
