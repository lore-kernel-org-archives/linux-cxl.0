Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618610;
	b=lCxDwKzfCLSfWcnJf4kuaFr3PsKqlcOj3IQsl9j6VrWqtI2Hi7z41byZRgVLqn/ZLEyC
	 0Go6YMIigrwCyb63qsoxTP90PtziMZzmhCyzShX4/+ALb7Yozjfc2MQrZugpZKIJmSc1H
	 G4zCpxc1xi6L4FUuVKSMAAxNbnIOZUy/mNWLoIlKTM1C1fGxQYXH8oEa19Aa0CAGauPFv
	 HddNOOmG1goWAXJaDHFT1+jeWRIhLHtoxeo7kGeVegO9y18BoknRrEq0aIWxqY9bcfEJB
	 Df/UrS4ExnDFBukZMd72jYEPHiOr9me++nVxJY3WVWpeRWrGbnxJBhugwl0xoX4ceTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618610;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rqEC3Cj4XYMg7OsMbZgeowXb+/E7ZUQ4DwOG6u/XktU=;
	b=oXe55hP+GX4uxJqv1ToIMLhIwvu6+wsTXAQcRJMw3nNh+NBJ11BIN2sI6Od5HRKZu1hS
	 Kc53lhz6wF+scBss/y4eotjd5Cy49y4e1cFpyoDtokUInBBJH8ZyEGhDwhwutLubQ8bA9
	 tVMLhO8BDdi1kK9bgaOBgX77CjeY7Jw0QzX0fWoIjRin8bKXu66aEYX62Tj08vNwrXgRi
	 1aTR7tIbYIv+UQ5k3d6PeQZK5P6hLDue+//wZ++rlbOF4lt0DKunZyhHl/HBiKnUg3DLj
	 3ixPC6bWp34GIKeVrZFQqOUZAGz+33gNRmXGy5avJWh7IF9ZwvqlKFDUnlh9E5QFB9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=blEa3iHU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFFD2606A31F
	for <linux-cxl@vger.kernel.org>; Wed, 30 Dec 2026 08:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=blEa3iHU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FA4A1F000D9;
	Wed, 30 Dec 2026 08:16:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798618610;
	bh=rqEC3Cj4XYMg7OsMbZgeowXb+/E7ZUQ4DwOG6u/XktU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=blEa3iHU/DDfaRFS/gq221X7bP33CndxX1q0+v9ecGgCv0gTTH15BFCUX2em+fOJd
	 5XPqbF4eorZPK1Rro3iEHoEnVgfaod24q/5c+pGEP0RrGmq93m/WgnzwSfZ2EakdGB
	 EPSZo8S6quz6+rtbD5I5FJisz1U/kKttk6Y0Vv5hSbaVoUatTT5poxvX5MlKElu5ZF
	 /Ae8xs8zoBAR2OerZvjEutWTtaOf9+r/wCxijHzCKruake1NiSvY1w3LyyNmHSMzuZ
	 Mq/2LsJx4g5G5SgXpnk1+5CoJfFJ+yHot1WGxA8o0nk6BaxImKqjrqR0H3NZZhNEeB
	 cyIx592MADVdw==
Message-ID: <sashiko-outbox-292466@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] cxl/port: Fix missing parent port lock during dport
 probing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Ming" <ming.li@zohomail.com>
Cc: linux-cxl@vger.kernel.org
In-Reply-To: <20261230-cxl_test_supports_l2_switches-v1-1-2e4dcc811b55@zohomail.com>
References: <20261230-cxl_test_supports_l2_switches-v1-0-2e4dcc811b55@zohomail.com>
 <20261230-cxl_test_supports_l2_switches-v1-1-2e4dcc811b55@zohomail.com>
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
Date: Wed, 30 Dec 2026 08:16:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] cxl/port: UAF locking unpinned cxl_root uport_dev in
  add_port_attach_ep()
- [Medium] cxl/port: port_to_host() lock scope serializes async CXL
  switch probing
--

commit 84b108f425fedb87437fe27192d0098cc0b31368
Author: Li Ming <ming.li@zohomail.com>

cxl/port: Fix missing parent port lock during dport probing

This commit acquires the grandparent device lock via port_to_host() in
add_port_attach_ep() around probing parent_dport and creating the child
port, so dport probing is serialized with parent_port driver binding.

> diff --git a/drivers/cxl/core/port.c b/drivers/cxl/core/port.c
> index fffcb9954dde5..a5650c16f0480 100644
> --- a/drivers/cxl/core/port.c
> +++ b/drivers/cxl/core/port.c
> @@ -1841,7 +1841,14 @@ static int add_port_attach_ep(struct cxl_memdev *c=
xlmd,
>  		return -EAGAIN;
>  	}
> =20
> -	scoped_guard(device, &parent_port->dev) {
> +	/*
> +	 * Hold grandparent port lock to ensure the parent port
> +	 * probing has been done before adding the parent dport
> +	 * of the parent port.
> +	 */
> +	scoped_guard(device, port_to_host(parent_port)) {
> +		guard(device)(&parent_port->dev);
> +
>  		parent_dport =3D cxl_find_dport_by_dev(parent_port, dparent);
>  		if (!parent_dport) {
>  			parent_dport =3D probe_dport(parent_port, dparent);

[Severity: Medium]
Can port_to_host(parent_port) return a freed uport_dev here?

For a depth-1 host-bridge port, port_to_host() returns
cxl_root->port.uport_dev.  Unlike non-root ports, cxl_port_alloc() does
not pin dev->parent for cxl_root, so its only references on uport_dev are
dropped during device_del(&cxl_root->port.dev).

CPU0                                  CPU1
add_port_attach_ep()
  find_cxl_port_by_uport()
    /* pins &parent_port->dev */
                                      platform_device_unregister(pdev)
                                        device_del(&pdev->dev)
                                          device_del(&cxl_root->port.dev)
                                            /* drops uport_dev refs */
                                        platform_device_put(pdev)
                                          /* frees uport_dev */
  scoped_guard(device,
               port_to_host(...))     <-- use-after-free

Even though parent_port keeps cxl_root allocated, a concurrent ACPI0017
unregistration can free uport_dev before device_lock() runs, causing a
use-after-free.  Pinning dev->parent for cxl_root in cxl_port_alloc() and
releasing it in cxl_port_release() would close this lifetime gap.

[Severity: Medium]
Does holding port_to_host(parent_port) across devm_cxl_create_port()
serialize asynchronous CXL switch probing across host bridges?

cxl_pci_driver probes asynchronously, and for depth-1 host-bridge ports
port_to_host() returns the single global cxl_root->uport_dev device.
devm_cxl_create_port() synchronously runs cxl_switch_port_probe() ->
read_cdat_data() -> pci_doe(), sleeping on DOE responses under that lock.

port_to_host(parent_port) is only needed around probe_dport() to serialize
with parent_port binding, as devm_cxl_create_port() only requires
&parent_port->dev.  Restricting the lock to the missing parent_dport probe
avoids serializing switch creation during boot and hotplug.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-cxl_test_s=
upports_l2_switches-v1-0-2e4dcc811b55@zohomail.com?part=3D1
