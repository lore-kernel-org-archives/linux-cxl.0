Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618534;
	b=jqGUwYlrrhZ+cqD95YqeBqoGNscdni7pruz9Autv77eFtcFqaEfBru3on9EAUiuWbStt
	 kJBJmDP+kyfhTVXlXPf4scMs3aFU7QNAG9UFriClETHBKIJOrmyiPdX5RHICbpVTnIZOw
	 avY9wmoCFHx1pk1AtIwkAj8q4ysnz3SMiN8X+EdvOFpllm6NhPXoKnYefTzdZLF9BYDws
	 CUVmmXbi20EJ420quCy/cTF5B9J+SpuQ4am5lToX3FgfIBNKsABSf7QRXEhAzSdHAlKCb
	 YMhkv3FSPddox1LpTldiKbv0KenCv2sGFdSRWxvbWjofl/DkI5qWI+AILIQvWsY+8hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618534;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UUt8Smlb16rA6bCMLVmp3jdpLNIcpiQNJx40pH+CcEE=;
	b=qybMzvOuc6zDWQIbbZKinFXsMg3079g6SGGYNutXoHTQgF96gAmiY4uw0yNsTzq5IxSv
	 oWrkYo4twiRtEJIeBvPl7bXsnqrNMN+W2BNUEsmzbL1eQ5p5aPzBBpwCq6/JthvzjCy6p
	 zAWBOPegv8KLMpTdCsKdyaVif2YSsrB67+WqFPTnqtkQdBlKocQfCxgJEy3ZZZDDd+PtH
	 YAFm/4+V5BbB4NM9uX6zPg+wbDzOZ8aVFp4WqUjM7UeH6GWs/MzQWea+XM/8sXi+hKD60
	 iy6wXWCr7UY47Od+DaFCBa4g1feusKe7hveSoWMD+IzWeCdae+1QS9lihhAAVMOqxww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OsAQk3cq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 042EB606A686
	for <linux-cxl@vger.kernel.org>; Wed, 30 Dec 2026 08:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OsAQk3cq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A38E41F000DA;
	Wed, 30 Dec 2026 08:15:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798618533;
	bh=UUt8Smlb16rA6bCMLVmp3jdpLNIcpiQNJx40pH+CcEE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OsAQk3cqKi2pYFwmNJZzUzopKAlKppQh7ZkqMrGMekJueQYuFjCc5fE1pwpJpFh0S
	 dtaYw4lBvfKuRDHRl/Ym1E6Hc/cvLW7B40Ndjl3Ji5HuFcji9qlg/nDJAX+pQz8nl9
	 zkrnvT/D1HqsbX3+BCKEQ5Hy1rXVYCX5L+ktWiIDPQcK4ArHKfnvH91QVs100+JdlY
	 USF6qAPwrCha6MdMApf3w20NgGvvfqhUVhFvz1F503LgLto9YAxvjeOEuTWbg5HvOS
	 DWpwKF4hAItMV49WUyQaOvJfGsDieDLUPZ1nWP14fkNJ+Na7rdM2uTUcoz40K5wLmS
	 v4iJQrUebWJ3Q==
Message-ID: <sashiko-outbox-292463@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] cxl/test: Add 2-level switch topology
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Ming" <ming.li@zohomail.com>
Cc: linux-cxl@vger.kernel.org
In-Reply-To: <20261230-cxl_test_supports_l2_switches-v1-2-2e4dcc811b55@zohomail.com>
References: <20261230-cxl_test_supports_l2_switches-v1-0-2e4dcc811b55@zohomail.com>
 <20261230-cxl_test_supports_l2_switches-v1-2-2e4dcc811b55@zohomail.com>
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
Date: Wed, 30 Dec 2026 08:15:33 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] cxl/test: cxl_type3_mem_init() attaches memdev to L2 switch
  parent dport
- [Low] cxl/test: is_mock_port() omits cxl_l2_swd_single downstream port
  array
- [Low] cxl/test: 2-level switch shifts existing bridge, decoder, and
  memdev IDs
--

commit 80cf2aaf851c107d3d0a93ce966d6049d9f0cf96
Author: Li Ming <ming.li@zohomail.com>

cxl/test: Add 2-level switch topology

This commit adds a second single-host bridge with a two-level cascaded
switch hierarchy and a corresponding CFMWS window to the cxl_test mock
topology.

> diff --git a/tools/testing/cxl/test/cxl.c b/tools/testing/cxl/test/cxl.c
> index fb9b81f5b0f45..af8f9b8297d0d 100644
> --- a/tools/testing/cxl/test/cxl.c
> +++ b/tools/testing/cxl/test/cxl.c

[ ... ]

> @@ -304,17 +326,17 @@ static struct {
>  			.length =3D sizeof(mock_cedt.chbs[0]),
>  		},
>  		.uid =3D 3,
> -		.cxl_version =3D ACPI_CEDT_CHBS_VERSION_CXL11,
> +		.cxl_version =3D ACPI_CEDT_CHBS_VERSION_CXL20,
>  	},
> -	/* Dedicated finer-than-root granularity topology */
>  	.chbs[4] =3D {
>  		.header =3D {
>  			.type =3D ACPI_CEDT_TYPE_CHBS,
>  			.length =3D sizeof(mock_cedt.chbs[0]),
>  		},
>  		.uid =3D 4,
> -		.cxl_version =3D ACPI_CEDT_CHBS_VERSION_CXL20,
> +		.cxl_version =3D ACPI_CEDT_CHBS_VERSION_CXL11,
>  	},
> +	/* Dedicated finer-than-root granularity topology */

[ ... ]

> @@ -597,24 +642,25 @@ struct acpi_cedt_cfmws *mock_cfmws[] =3D {
>  	[5] =3D &mock_cedt.cfmws5.cfmws,
>  	[6] =3D &mock_cedt.cfmws6.cfmws,
>  	[7] =3D &mock_cedt.cfmws7.cfmws,
> +	[8] =3D &mock_cedt.cfmws14.cfmws,
>  	/* Modulo Math above, XOR Math below */
> -	[8] =3D &mock_cedt.cfmws8.cfmws,
> -	[9] =3D &mock_cedt.cfmws9.cfmws,
> -	[10] =3D &mock_cedt.cfmws10.cfmws,
> +	[9] =3D &mock_cedt.cfmws8.cfmws,
> +	[10] =3D &mock_cedt.cfmws9.cfmws,
> +	[11] =3D &mock_cedt.cfmws10.cfmws,
>  	/* Dedicated finer-than-root granularity topology */
> -	[11] =3D &mock_cedt.cfmws11.cfmws,
> -	[12] =3D &mock_cedt.cfmws12.cfmws,
> -	[13] =3D &mock_cedt.cfmws13.cfmws,
> +	[12] =3D &mock_cedt.cfmws11.cfmws,
> +	[13] =3D &mock_cedt.cfmws12.cfmws,
> +	[14] =3D &mock_cedt.cfmws13.cfmws,
>  };

[Severity: Low]
Is it intentional that inserting the second single-host bridge and cfmws14
shifts existing mock device and decoder IDs?

Increasing NR_CXL_SINGLE_HOST and NR_MEM_SINGLE moves RCH from
cxl_host_bridge.3 / cxl_rcd.10 to cxl_host_bridge.4 / cxl_rcd.14, and
shifts finer_gran_regions host bridges and memdevs.  Adding cfmws14 inside
the modulo range before cfmws_bi also shifts the BI root decoder from
decoder0.8 to decoder0.9, which can break ndctl cxl_test scripts that rely
on stable mock IDs and is not mentioned in the commit message.

FINER_GRAN_USP_ID_BASE and FINER_GRAN_DSP_ID_BASE were also left out of
sync with the default topology's 8 switch uports and 16 switch dports.

[ ... ]

> @@ -873,12 +919,16 @@ static bool is_mock_port(struct device *dev)
>  		if (cxl_root_single[i] && dev =3D=3D &cxl_root_single[i]->dev)
>  			return true;
> =20
> -	for (i =3D 0; i < ARRAY_SIZE(cxl_swu_single); i++)
> -		if (cxl_swu_single[i] && dev =3D=3D &cxl_swu_single[i]->dev)
> +	for (i =3D 0; i < ARRAY_SIZE(cxl_l1_swu_single); i++)
> +		if (cxl_l1_swu_single[i] && dev =3D=3D &cxl_l1_swu_single[i]->dev)
>  			return true;
> =20
> -	for (i =3D 0; i < ARRAY_SIZE(cxl_swd_single); i++)
> -		if (cxl_swd_single[i] && dev =3D=3D &cxl_swd_single[i]->dev)
> +	for (i =3D 0; i < ARRAY_SIZE(cxl_l1_swd_single); i++)
> +		if (cxl_l1_swd_single[i] && dev =3D=3D &cxl_l1_swd_single[i]->dev)
> +			return true;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(cxl_l2_swu_single); i++)
> +		if (cxl_l2_swu_single[i] && dev =3D=3D &cxl_l2_swu_single[i]->dev)
>  			return true;

[Severity: Low]
Should is_mock_port() also check cxl_l2_swd_single?

Every other mock switch downstream port array (cxl_switch_dport,
cxl_l1_swd_single, and cxl_finer_gran_dport) is checked here, so omitting
cxl_l2_swd_single makes is_mock_port() return false for L2 downstream
ports.

[ ... ]

> @@ -2635,9 +2737,13 @@ static int cxl_type3_mem_init(void)
>  	}
> =20
>  	for (i =3D 0; i < ARRAY_SIZE(cxl_mem_single); i++) {
> -		struct platform_device *dport =3D cxl_swd_single[i];
> +		struct platform_device *dport;
>  		struct platform_device *pdev;
> =20
> +		if (i < NR_CXL_SWITCH_DPORTS)
> +			dport =3D cxl_l1_swd_single[i];
> +		else
> +			dport =3D cxl_l2_swd_single[i - NR_CXL_SWITCH_DPORTS];
>  		pdev =3D platform_device_alloc("cxl_mem", NR_MEM_MULTI + i);

[Severity: Medium]
Does this attach cxl_mem_single[1] to the same L1 downstream port that
already parents an L2 switch?

In cxl_single_topo_init(), cxl_l1_swd_single[] is assigned round-robin
across cxl_l1_swu_single[], so host bridge 0 owns even indices (0, 2) and
host bridge 1 owns odd indices (1, 3), which also parent
cxl_l2_swu_single[].  Indexing cxl_l1_swd_single[i] for i =3D 0, 1 therefore
attaches cxl_mem_single[1] to cxl_l1_swd_single[1] alongside
cxl_l2_swu_single[0] under host bridge 1, leaving cxl_l1_swd_single[2]
under host bridge 0 without a memdev.

Using cxl_l1_swd_single[i * NR_CXL_SINGLE_HOST] would place both L1
memdevs under host bridge 0 as described in the topology comment.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-cxl_test_s=
upports_l2_switches-v1-0-2e4dcc811b55@zohomail.com?part=3D2
