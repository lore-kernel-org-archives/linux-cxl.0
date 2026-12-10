Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869827;
	b=5R7Lr/tmegJZtWjrkdrUZU0xv1Mp/LgXXv4YAyjRSQGewcpceRagswl2+oteV78KEEqS
	 dgOPRLhDTOsFRTiRI29GWyY7o3SJJ7XHBK4WFOnGPMSfzMWhCLQfg9lP/PMkWlB4hVjAv
	 WI/i9Atm7sMtxCcE9+hUBcpkf5COZsDWnbJdEAlDdb0RRvzh4u94A9p9rE0Av7ci7t5zA
	 wgp07POVKska0/gAcx1OXoK+F0XGYZKgW9oI+5Bvjk6NdSkLADmJRMWqHLHHgMREomE20
	 n+0I1C53fgk9RfXfB4mmMwLFjgtx1s/UNCexRVH0MQo5otKIIl0NLt5VvfiAyW3/8cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869827;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2xoH/5fuCz//2+KQt5MG7ea4mb9bn+Abm36TIXr/y70=;
	b=EndKeyfAEyrkj3ScQBS6d94ueZEPwmgzmNW0SFyJFaVb7hnu8eamXXadb+3AWKgAUjMz
	 HfdixXw3FtdwP1x+3oIBBri+UcJb80p0OmOdu++bzRkCJXK1SfBpPuUMaZBDmuKUeDZ65
	 usJTbNbRH64LwJohU+z1gDa3HRln587k8b8ynyJBDhqAfd5hDsnFsflL2thjHZnw7xGfC
	 i+1uvHZuhhHDO/Cq9j7zHssZF/I2Iwyi4MyukAiL79JqaXFikPa708k55iZFYx/upY79L
	 7+c99/LbTPMG0idFlW/VX9wfyhuveiJLRUqY89rKPrplxvqoDtjOSqY/JMTkznIJgNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DJI31O1l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 692A3606A335
	for <linux-cxl@vger.kernel.org>; Thu, 10 Dec 2026 02:30:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DJI31O1l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3306C1F00A21;
	Thu, 10 Dec 2026 02:30:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796869827;
	bh=2xoH/5fuCz//2+KQt5MG7ea4mb9bn+Abm36TIXr/y70=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DJI31O1l3H4VIw9ZdDqNgMozhfMKZiuXhUdeI4/ucxHbzN4TuqNMpHcNEtMTh+AJU
	 g4j+QbwScUgV038aRpeFoU6coEy5a58O3n9WNdlrw0lqngeuiU14v5Ju0NyYB6veIx
	 pI7qmZPKPefD+ubQ/H5blVQny5X7Wd41qNucTnIy91U8ycpyRcNdrXFndFi+1ycacg
	 kv2JK+jmxx20At6q/cjKgSR0aA/J4uPKpqValNQiWtnWRyW/hcOmFApmRbrrS8pr5D
	 QfKKm/AjO7McbRrzif46ak1hgWNK3cWEFIp2/jDVYV/Q5qQkOoZVuemfZgyx+DsoPh
	 gRtZUMfRi18cQ==
Message-ID: <sashiko-outbox-259993@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] cxl/memdev: Reject firmware slot counts below the spec
 minimum
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alison Schofield" <alison.schofield@intel.com>
Cc: linux-cxl@vger.kernel.org
In-Reply-To: <20261210022135.742357-1-alison.schofield@intel.com>
References: <20261210022135.742357-1-alison.schofield@intel.com>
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
Date: Thu, 10 Dec 2026 02:30:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] cxl/memdev: missing Fixes trailer for firmware slot count fix
--

commit 4c2f10e583baaebf566b43210c67969d89763a53
Author: Alison Schofield <alison.schofield@intel.com>

> cxl/memdev: Reject firmware slot counts below the spec minimum
>
> The CXL 4.0 specification (section 8.2.10.3) requires at least two firmwa=
re
> slots. A slot count of zero causes a divide-by-zero in cxl_fw_write(). A
> slot count of one causes the driver to send the entire image before the
> device rejects the transfer because the target slot is active.
>
> Reject slot counts below two so that the upload fails during preparation,
> before sending any firmware data.
>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-12d8d0ce-1cfd-4890-a5da-6f902e768=
a83
> Signed-off-by: Alison Schofield <alison.schofield@intel.com>

[Severity: Low]
This fixes a divide-by-zero in cxl_fw_write() when a device reports zero
firmware slots.  Should this include a Fixes tag for stable tracking?

  Fixes: 9521875bbe00 ("cxl: add a firmware update mechanism using the sysf=
s firmware loader")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210022135.7423=
57-1-alison.schofield@intel.com?part=3D1
