Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041951;
	b=OFEapJwTIi/D5eTS3czZdinPFj8V8jgPnx2tYXGwQXXCQpshnmivwWXI2iHL1Wh5Gvs5
	 XXdRK67ExdCeopzyivhITQJJiycE8N/GbnUjhAi2wSuJQPyZQEGi0gmt22M4ES7NLIjQy
	 LvhEIHigJhDJa3US9T7Ki63Ol8unRjHZ4tlmsTql2m7mLctkhdwaUDFEvixVXjSO9PU0A
	 j3UHCG6FND5TtTGRti8K04xW8O7Bc3pWduOFXAxBCJPMS95HCXt6p1r7uVCmBBMFu7VGf
	 fWXFEo+KnCMhOHewK9f1osTG2QKlXmUfmfw6Rzyxtz+u94tgjPi5IcAuNV6izi4Skyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041951;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=TONCLkMqekS3ibBagociSARlTfiTTImcepffGh/bfCg=;
	b=hjKY1UCKEkOGN888NL6iT2KRUrzOCR1zVDjFJSIWdLjP8V2pEDCqVkrSSE+zRRcX0n7N
	 ki1T0AsDFek/Qaj0C7ZtiKSB8b/yvkaMef0X7ly7k+AbN2NcRXwvp6EOKY7UXRI1PsF20
	 I1ZXPVs2o+NlmIn5vILN1LZtdpaWu0zIjEXZefQr0GJ8RxoSuVH2rkIuIss78WzzWfpMh
	 QJGR5OidaJtOaM9jhGCzt3xiKo/hxUO5USniUK7ZS/4JT5qkTpSd2v5tFx3wAhqF93fvU
	 RQ0HDXgIptDbTC7fBn+Q1BvAkHd6v1dqp/sDb0uIWHj9l2jeEnqmSKp2wv33wTL4gHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ETydKzdd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD5A8606A336;
	Mon, 30 Nov 2026 12:32:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ETydKzdd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 966011F00896;
	Mon, 30 Nov 2026 12:32:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796041950;
	bh=TONCLkMqekS3ibBagociSARlTfiTTImcepffGh/bfCg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ETydKzdd1ZobI++uUJ+CRB+J9SMsyQMwsxwcFVfXrmSXUKV574AMZNQvLUsSS0Dl2
	 vwcQxza7G05yeI7MO7ZLYqB34uLqhNttI97FgalO2Z1XId1RRQXpTCl8X8RCYGlIdq
	 3fo9Bv+z1TLZgcun0rlpEUFXQEFzUkmB+XPbQzeUi38v74Rh9fStDpbm6th/kV2wb4
	 1R9VqTQV7wMjj4e1yA+vzhHJSp9bEZ3cmK730v2tu4HtrNElZ/evaWt825/LoNqmzl
	 kMz+wvKt0J2JVVjSAGh8GVAvL8mr80/1weoM++Hc+NHj3SPd5lfjITIEML9Ptp1n0h
	 fKr8KQZ1EhbLg==
From: David Hildenbrand <david@kernel.org>
To: Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org, 
 TAKANO Mitsuhiro <takano32@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
 Dan Williams <djbw@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 linux-mm@kvack.org, linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261127201428.293257-1-takano32@gmail.com>
References: <20261127201428.293257-1-takano32@gmail.com>
Subject: Re: [PATCH v3] docs: Name the memory hotplug online type configs
 that exist
Message-Id: <179604194730.6897.7628449729486143673.b4-ty@b4>
Date: Mon, 30 Nov 2026 13:32:27 +0100
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0

On Fri, 27 Nov 2026 20:14:28 +0000, TAKANO Mitsuhiro wrote:
> The default online type is a Kconfig choice, so the symbols it defines are
> CONFIG_MHP_DEFAULT_ONLINE_TYPE_OFFLINE, _ONLINE_AUTO, _ONLINE_KERNEL and
> _ONLINE_MOVABLE.  There is no CONFIG_MHP_DEFAULT_ONLINE_TYPE symbol, but
> five files name one.
> 
> Where a file lists the config, name the family with a trailing _*.  Where
> it names a choice value, spell the whole symbol out: early-boot.rst gave
> the zone choices as _NORMAL and _MOVABLE, which are not suffixes, and it
> left _ONLINE_AUTO out of the list of values.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: memhp-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/1] docs: Name the memory hotplug online type configs that exist
      https://git.kernel.org/mm/core/c/4d77b7e1

-- 
Cheers,

David

