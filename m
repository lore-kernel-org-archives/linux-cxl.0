Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427336;
	b=OEJXfPm69F5T+wFNo9GAE548mS+Z6TJZlTtcydji7jz4E77thCQWw9cezgktlCWWFgEY
	 c8V6p0wvCpgs7YQlipSNp7Zmm/3U9HFD84QlP2oQdu1+UCtppgdwRKzzEqt02YsOqdki8
	 IP7UftPdnFlWe/ZVkqYbrLz0LgLTGXnKfCWaTNc+MTML+J3mpq1rYoNF4T4NFXOmXZ8j6
	 EC31x/P3PT1TaQHrErBZJWoZQtWc1PfPkXmarNOiXrMy59MTwLbEFHTg2ytF/5rdmorzw
	 DWnjD1IZMOpwLBFKQP6JXNLuoH6oWEw7WeV7Q4NQoBkExLlRp4NUiiPrakA8Eld2QZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427336;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iz6lpXL08J47mlnwINDKiKIIye5co+42Rh/ue0S1TIA=;
	b=116b1I3gv7lJ1uWrHG/NCFSvSWf4CzIPJVQT1jZUgPKJA/aX+c5cLeB5547UIn863RFW
	 9GCnmkaCBkzYumN2WVAwrrNbYRs8aAh2KISQ3LBvTdqQ6DU9BfG29RCEffo2m+IGX3EBs
	 7DUSo67RKOZUOztNjLzHvFrG6+4ViyfGYiXp2ZGJ78tH/V+Arb7e9M8BO3zZ1INf/G8Ob
	 S3GIaja5aBvgutASoAK1MyHUbmMFad8VoK7u6WzAGzQpM1qCadtDGylH6CHCEsBlQUG4a
	 YvmoPNGHy1s5/4bgSXjTSAFBhABJ4cApP2EgpN0czaI9K5+ds5aUI16n9Q6aow42LNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S88Gp37E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31E67606A31D
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 13:22:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S88Gp37E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF8FF1F01562;
	Wed, 16 Dec 2026 13:22:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797427336;
	bh=iz6lpXL08J47mlnwINDKiKIIye5co+42Rh/ue0S1TIA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=S88Gp37EYzyBqAmyMBtbLq5HdnXVAC2J5OKieXCzXAzCzfKcTvwBmRR9KLv1Mh7Rs
	 eTjMxIRJYcRdOIcJeSPhjvJkr/dlpsk8iOpDQrP6uAk3ui/YTlzjxSoXDPsxVu0ZaH
	 YJLDh4/sz4c+X7mL+DVNmdjNkj/vsYBfdhod72sMvPbqbD/QxGK8vT4ljyZ2kbNM0a
	 UCOvIGx9Qjrqe09w0LLqYt1zuIb4RcqM3Evt2K5v8wp2ZpRgZRZrpo95/THZhHuPbh
	 cQ9gB2BDDW2pCVIgYPUV5xNwhvDr1S0kbSXL9opxHMzQnRWHecEPV7pbRNFIzMbsfd
	 ro8/fonHAerAA==
Message-ID: <sashiko-outbox-273065@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] cxl/memdev: Report a firmware upload timeout as such
Reply-To: sashiko-reviews@lists.linux.dev
To: "Unsung Lee" <unsung0317@gmail.com>, linux-cxl@vger.kernel.org
In-Reply-To: <20261216131446.2837-1-unsung0317@gmail.com>
References: <20261216131446.2837-1-unsung0317@gmail.com>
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
Date: Wed, 16 Dec 2026 13:22:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] cxl/memdev: missing Fixes trailer for Transfer FW timeout error
  fix
--

commit 887c98fb444b60e2eb36e43bdb652fb41036246e
Author: Unsung Lee <unsung0317@gmail.com>

> cxl/memdev: Report a firmware upload timeout as such
>
> When Transfer FW times out, the device may still complete it, yet the
> upload reports read-write-error. Report timeout instead.
>
> Also list -ETIMEDOUT among the return values documented for
> cxl_internal_send_cmd(), which is where it comes from.
>
> Reviewed-by: Davidlohr Bueso <dave@stgolabs.net>
> Reviewed-by: Alison Schofield <alison.schofield@intel.com>
> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> Reviewed-by: Richard Cheng <icheng@nvidia.com>
> Signed-off-by: Unsung Lee <unsung0317@gmail.com>

[Severity: Low]
This fixes Transfer FW timeout error reporting in cxl_fw_write().  Should
this include:

  Fixes: 9521875bbe00 ("cxl: add a firmware update mechanism using the sysf=
s firmware loader")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216131446.2837=
-1-unsung0317@gmail.com?part=3D1
