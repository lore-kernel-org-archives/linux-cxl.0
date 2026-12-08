Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718920;
	b=C2YS68pZhvQ+u5p0KHONq1T1eEkaLEFtGC+qpxNnYPlbta/Yn+8MYtJp9U6ynOBU3FVd
	 QXQjabp8tEkKQ6LFffCOeRU4IFQeQGbmIV3IQn4F8ewTRgO/yEZpoKsveNHcC2S2lHO0A
	 M08VKzl+JtiZBQ69T/pB7hmxf4VQ1iW8N5Xn7ZvSyYcEKZ9x6S5QGQfIXVd7WQ69gqTsR
	 yDxvPi1obJsMTVWK8ZIKrJTI9Sh3LdyFhsLDoI9w0rd7rSJMws6QwVK6IEC7+Tc1JySdh
	 zhduk5Uen5Z6tC281FaELwXNUadoGa15ccbMslvVxIWbgKmc5OKc6NVNgnNkxwNi7kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718920;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4YvbZnG5BQdvyz1F9nW0f2fEUOAPaR71vmqhUzmNLkA=;
	b=WwyvEQuyvU+3ylQgstKw/vZOIVi0AVNe5Fo/JwTexlciddYMpJCBc+cjaDiSOUYhlalb
	 WSN51i7UJ7CKRklYZYk7gitIxFuzfJSGk+Cs77mSOxyswg/WYwXo9o51ziJu/IpFz7jzz
	 GTEqpNE1zbjhftz6nv0R58danix1YZDt+Me9b6i+gVzmQEHh2mrcwjAT5JT6IYk1+3V8k
	 FZwkTlLYKd1/jbIkhUqM5jODWv0Ist1bMKGr5T/Fi7UxBDZ6IvgJV5DNeCEUHMmnqeUuq
	 GWLg6MYo6Tm/aEm4+1zy+IfOhWvK/9y187fXncj9e46YdWmLZvMe81atP4fcSlbVQIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="he/dIQMQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A6A7606A69C
	for <linux-cxl@vger.kernel.org>; Tue,  8 Dec 2026 08:35:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=he/dIQMQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EA131F0092B;
	Tue,  8 Dec 2026 08:35:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796718920;
	bh=4YvbZnG5BQdvyz1F9nW0f2fEUOAPaR71vmqhUzmNLkA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=he/dIQMQvVKqSQz5XunOuB8YCL4gYZQvwdjKh0S6fsHh8Wo5mbT78wth2TZ4UoNzE
	 +CuADp82L7rbALnE1l55M8wafEdiWwl3Pg94PTm2VPMFeOKKeUwd/68MrnSDKNe67B
	 VYIB8bal8dBODJVw0QfS3tLfyEruEZ5ZiMtzY7VHk9vogIZM0Gdag434+xthteaBkE
	 MhCcv4laBwi9EkqOQZ91REnw2wE8n5jgHI4orQwWxFejun8zB8jT7T/BXMuVpQpZsa
	 onXCJsP+Ehl2Hyhc2cx84rdbyo/etrwzH1Le6OLXWsZk5gtR2TjJF+mvIgJdZw2WXq
	 R2/t91jCk3Yjw==
Message-ID: <sashiko-outbox-255985@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] cxl/memdev: Report a firmware upload timeout as such
Reply-To: sashiko-reviews@lists.linux.dev
To: "Unsung Lee" <unsung0317@gmail.com>, linux-cxl@vger.kernel.org
In-Reply-To: <20261208081927.11259-1-unsung0317@gmail.com>
References: <20261208081927.11259-1-unsung0317@gmail.com>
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
Date: Tue, 08 Dec 2026 08:35:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] cxl: missing Fixes trailer for firmware upload timeout error
  mapping
--

commit 0df791ead1f0eec01ef63c0c927e319ae0d48d7b
Author: Unsung Lee <unsung0317@gmail.com>

> cxl/memdev: Report a firmware upload timeout as such
>
> When Transfer FW times out, the device may still complete it, yet the
> upload reports read-write-error. Report timeout instead.
>
> Reviewed-by: Davidlohr Bueso <dave@stgolabs.net>
> Signed-off-by: Unsung Lee <unsung0317@gmail.com>

[Severity: Low]
This looks like a bug fix for the timeout error mapping in cxl_fw_write().
Should this include:

  Fixes: 9521875bbe00 ("cxl: add a firmware update mechanism using the sysf=
s firmware loader")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208081927.1125=
9-1-unsung0317@gmail.com?part=3D1
