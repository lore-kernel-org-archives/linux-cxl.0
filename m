Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102951;
	b=iw1MYpXTalFbHSu9QvlRYIbZGzxoARl1nVGpya+lbpw9HRQMoZ9xRQ5WZGIjoebBXRKP
	 2pKyJTxATkZbgz7XlXcmE7qZB3OMM/K8/kNzCY01Hso5qIhz5VpGv1JsFSe7QLFdqOQ6G
	 0n2rqeDu8RRJdgeSBt4G7G+M4rGkBthSmQAA/FWQjP2UR3aknFIFikQKeHximSWD2mZsu
	 g25+ONGEu7Yl/+9XeMXiX2655W/GyN2W2ljwtcwznbqdWgVMv6sib3lm5ImAYQBs1WqvT
	 MAHiyHmtiYkgGiP8LF8m0r5o30urUzkwXv3k8sudYNRNgZzzUcKRyPr1ga2N8j8RulA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102951;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Zid63ehtSl8Kide60XQ8tRPuvezBocLcKx1A+nlE/wc=;
	b=tYw1/jDN0Ed/Hn7mhWyND3XAukvcCMNkdFF2DVRnEvfPglLLlE1N+Gmn02J5svwYnygc
	 h0f8klq171vJBjf4LSu2IO4s05Vj3At+U4vCSCA8gXEjp+6oMmye+7vzhdZt86B6JCB8I
	 IN98LMTndM+3niOI7w4dDl/PHKPBnyvy6C/Nhz/gKyJKw9m+VSU/dIN6+moP8Sz5XQMxY
	 6XSfN9WcBKZ2Nn2tUBU0SepmIbGi2hCubAInLIzsGGY9c75gg8J6bXvnOljcM2CP8Ch8E
	 Q6rUXLBdBMzAHL3MUUMc/kQRpkHDi4GORFwdnD1PggvI7y9G0Mc3paokRUthcSlcZYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhjsIE5k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B15B606A320
	for <linux-cxl@vger.kernel.org>; Thu, 24 Dec 2026 09:02:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhjsIE5k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D07521F000D9;
	Thu, 24 Dec 2026 09:02:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798102950;
	bh=Zid63ehtSl8Kide60XQ8tRPuvezBocLcKx1A+nlE/wc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dhjsIE5k71X/I08cyfb6RbDPc94S1mYGoBtX5CVZAJ4trCL1DiGSRdYMTdRSoN/0b
	 gGml//CU+6EzgRhWet4xUEP+4cKUhHL+GF6PulOOsRp0I64LQVdc/ahHKy25BLQa3J
	 o5EGlpIODvYOCDSjCWTaMdyiuptliWrnb1brx+zuiy88xi/IyNOsHoDq/Ed5Kn10vS
	 mNOPJYVvgTQ7QTYCHXL4YtljSLmKBCl4mfB/nGNrmVl+OH0ZgAZo7PhXNT2Vg7W9w7
	 N1IMGUrXV8seMMOB7/mCiw/4V1DWzLPu4AUi3P24bobhOC124qciH8pkHexPUR7bM5
	 ohzNL003WoRDA==
Message-ID: <sashiko-outbox-287096@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] cxl/region: Don't read p->res after dropping the region
 lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Guo" <alexguo1023@gmail.com>
Cc: linux-cxl@vger.kernel.org
In-Reply-To: <179810228961.3858999.16809764537767677485@gmail.com>
References: <179810228961.3858999.16809764537767677485@gmail.com>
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
Date: Thu, 24 Dec 2026 09:02:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] cxl/region: data race on struct resource linkage pointers in
  cxl_add_to_region()
--

commit c300821478f566273c54205d48489564c3824624
Author: Alex Guo <alexguo1023@gmail.com>

cxl/region: Don't read p->res after dropping the region lock

This commit copies *p->res onto the stack while holding cxl_rwsem.region
in cxl_add_to_region() so dev_err() prints the local copy after the lock
is released.

> diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
> index b09646e0af193..19bbe3f8eddfb 100644
> --- a/drivers/cxl/core/region.c
> +++ b/drivers/cxl/core/region.c

[ ... ]

> @@ -4178,6 +4179,8 @@ int cxl_add_to_region(struct cxl_endpoint_decoder *=
cxled)
>  	scoped_guard(rwsem_read, &cxl_rwsem.region) {
>  		p =3D &cxlr->params;
>  		attach =3D p->state =3D=3D CXL_CONFIG_COMMIT;
> +		if (attach)
> +			res =3D *p->res;
>  	}

[Severity: Low]
Can this whole-struct copy race on the parent, sibling, and child pointers
of p->res?

p->res is a live node in the iomem_resource tree whose linkage pointers are
protected by resource_lock, not cxl_rwsem.region.  Once attach_target()
commits the region and drops cxl_rwsem.region, another thread binding the
region can update those pointers concurrently:

CPU0                              CPU1
cxl_add_to_region()
  attach_target()
    /* commits & drops lock */
                                  cxl_region_probe()
                                    ...
                                    cxl_pmem_region_probe()
                                      insert_resource(&iomem_resource, ...)
                                        write_lock(&resource_lock)
  down_read(&cxl_rwsem.region)          __insert_resource()
  res =3D *p->res; <-- data race            next->parent =3D new;

This triggers a CONFIG_KCSAN data race and copies stale tree pointers onto
the stack, even though %pr only reads start, end, and flags.  Copying only
those three fields instead of *p->res avoids reading the
resource_lock-protected pointers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179810228961.385899=
9.16809764537767677485@gmail.com?part=3D1
