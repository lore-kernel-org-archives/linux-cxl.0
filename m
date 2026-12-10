Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906889;
	b=YQCu1KhDdSBu3lqr7mYX4PTdN6zQfW/ZRLoS4ySEQn13AKtV5Q0B63uVR4MnGJR28DDJ
	 YFJNpUMW2l9/QENp2YeMTFjj4Kz3Ao3intC35fB1aBqHwODyH3l5/fB67l4R+k4EmX3l3
	 dyzJG1l6LTAr6jG7e32wBznboVM4NPKuQ+pajvTtxnKJuAQG+B5gmiJ4n1nyjh8sYj1RL
	 um90TWT0WAOMhqK+vO4kuWOMz6zl78XkDEuOvXagjFonT21hH2BEiUEEe9rV/K25yYECP
	 9nDTRZQJwSvNDTBcOmQ/O7vlSAg4liB88PoVRF96klLtHkoY+CwCBx2eN3F0V6EeOHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906889;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZAleNAgC2ECO2LFY2lwcFiebr/nm6mf0h/UBZYhdhpo=;
	b=ry0SvIXMjUAUdSUpp1DHCgyR/BqyTvIVR4t6PsVLv1/Nswg0+nd1CLkmQFG9Wc840tG0
	 JRn1w2AusdShx57vhhYtzrYA0ZMXaszWQ/ANq+XteueeS8r9EkZ/JZPEWAGYsfZEPvGZg
	 FyAvCvlrR4yffPjcwP3b6xiY7Lnkyr0F4NvrvA3g8KSC8hCfpSlnynXpUfEJ37FW1COTG
	 GuWafJOR2bTdNj8TRHs/qDzgkYql4SYcbnafQHZjPAleKfL16SXo8x2Z5kp9bRYU0wvkx
	 YBNLlFvV8M0RvHwZUwJCYqf+ts6k4SlgMbWweji1dNRdvE3HInVstMo5zxpfAi9hrOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgLGnQWe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D0A5606A329
	for <linux-cxl@vger.kernel.org>; Thu, 10 Dec 2026 12:48:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgLGnQWe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C6111F00936;
	Thu, 10 Dec 2026 12:48:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906889;
	bh=ZAleNAgC2ECO2LFY2lwcFiebr/nm6mf0h/UBZYhdhpo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=YgLGnQWe2rHvVwEB35oYWs/Bmvt5r11Kslpl4IG/+fh6vRvhj55bcHRvIEy7N0oK+
	 aGnAgDQrP1NMWFyyDcXUnGzvK7f6V3U8wPc4+ChFYeL1cQ0iIH+/a4EDUvvB+XBCko
	 09mTRbeY+euT+Ei0CnUszpdl5+CkljcwUVxmUTNEAWrb1qt8R9i+ZiFXsJrWBsyuDq
	 FqYfsz6GNWjnPJHtys14Ehis+ydYnF7gFq4mlEy0Hc1PsL8IOz4bA2qXUeWi2TG0G3
	 xIlJ4I+uC0I8LAqWPR4qzIuE33v2lZZ+oCnWomCUrlZjv961UzOuHyca3JdZEQH/OI
	 /XZyDFWCkv0Ww==
Message-ID: <sashiko-outbox-261086@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] cxl/memdev: Report a firmware upload timeout as such
Reply-To: sashiko-reviews@lists.linux.dev
To: "Unsung Lee" <unsung0317@gmail.com>, linux-cxl@vger.kernel.org
In-Reply-To: <20261210123920.55430-1-unsung0317@gmail.com>
References: <20261210123920.55430-1-unsung0317@gmail.com>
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
Date: Thu, 10 Dec 2026 12:48:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] cxl: missing Fixes trailer for Transfer FW timeout error code
  fix
--

commit 1081d29e9eac5566c7638072d6a24a964c29562b
Author: Unsung Lee <unsung0317@gmail.com>

> cxl/memdev: Report a firmware upload timeout as such
>
> When Transfer FW times out, the device may still complete it, yet the
> upload reports read-write-error. Report timeout instead.
>
> Reviewed-by: Davidlohr Bueso <dave@stgolabs.net>
> Signed-off-by: Unsung Lee <unsung0317@gmail.com>

[Severity: Low]
This fixes the error code returned by cxl_fw_write() on a mailbox
timeout.  Should this include:

  Fixes: 9521875bbe00 ("cxl: add a firmware update mechanism using the sysf=
s firmware loader")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210123920.5543=
0-1-unsung0317@gmail.com?part=3D1
