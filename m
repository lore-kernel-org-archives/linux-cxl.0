Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796096836;
	b=sEiuL3EXRXMIuyE0El2IjKlaDjb8DSmvvzVBFgtViB7qRLGB1OTSwghfwCYpg9L0ptAb
	 IdHQSJjtn5o2RJQ2SSP+/p9K1IuN+X+qUdEvzpWguPDi9HZYp3D7dGDA72wUe6vfCfeoD
	 7xK8rH0v4u9pMjF7cLv+76SN/skkGUi1JgyJNw6+fqJQQkjaGQ8OcYfZXGi45/d7kem61
	 aWSbJGb8BMYkTgOZWzmGMtFkvUn8tJ0kV1ZvolxD+0uOnNaERyAT3xUU8rk01ZEt2uJTi
	 juSC69bUJRcRBLy5xf2JH4OQW49bYPamNeQeKB/HPMuZAZGrQ5bKyyGAQO4cMiVvkcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796096836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eJMAAYgzDUmAZ+8J7p1rBHNUqdCh6jeOg2RzPwWm8u0=;
	b=wj1fN+bm5FYkM5BPQXMN/LZva1JFtdTdQCTNhm71xVEWCGUbpf1SEvLvwqZSuxc2VIja
	 qAOcVXZVKdoKZdajp3UcpHIC+gwi5Yi5oU//MsNQnH82QnjCR4qi/XjwAV/3g3xLEg+El
	 3xzlNbRqVZqWdqoTmL6Mv9MKcD6vO4yAVtjb20v16k4mu4zDpHkjAVt5gDkZ0T0i7l+fQ
	 TUmLnMi88cmdfB9yyV4FzoxYKBRRByDx6w7wH1fOhWYYYxhLOZZ0Soa4sF9qX0qzPGIw3
	 LR3BuBVieW+fk1yGyPcwVGydV+WpgFDzHQqGn0zFVtZ3NSusmr7mCJfO9bjJYiKnZpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TCZBU28v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A5C3606A31A
	for <linux-cxl@vger.kernel.org>; Tue,  1 Dec 2026 03:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A5C3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TCZBU28v
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4e2fcc300so100029027b3.2
        for <linux-cxl@vger.kernel.org>; Mon, 30 Nov 2026 19:47:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796096835; cv=none;
        d=google.com; s=arc-20260327;
        b=m/S4hRlgfk+Jd7LLS8Dknx0S6xYliDpBvjwW5QkLqXKoPHUvI6ToeXkeXmTtkCXyCl
         C1bp/h0rtW0g8Kwnhch4JCvfpy8khMmb0MYbLZN2ZpeVcCLfcHbZxuAaA6IVcmB6YbEy
         6lTD4OVxQgWfLHCdhx9eizHdmCbnB7osJ7tCpFt9ZN8f0/XkSyhLQMS70T90SRLD1Z73
         cJ7+DSH4ikgj2Kt9XdiCvrgfZsGyoacI42zo3mlBTxSSbCAYruEsH35Y0HcmtxIJLbq3
         S8dRirVUezcPbbEj9ZBTpaBdd4hNZj3vKjVE+W7KqxXnoovp3Wm0pyJENcyr25g/1CZP
         zWKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eJMAAYgzDUmAZ+8J7p1rBHNUqdCh6jeOg2RzPwWm8u0=;
        fh=PBmQ8Ly/HSelV+QkZy5T+68SDIpQHjzjH7MJd9DK4Pc=;
        b=jfNPojzY0vWUxcgN/fc37n4M7o6WS3Yex4HQUpGRA8JTjAkvm5C9QVDgg3jnBEd1QY
         iMfqoFZzADPhTdJlMKqIJofSbiMQonXlDbD6gKEbASq1R/tillehLyaf4fBa20894ir/
         XfMAr/FMrONfHbXV+2apUKTJ0VcgNZ4XZrmgtz4egL+hRuyMRyvGblKGPzUnANPsr3ul
         Lickj4Y7bvTpmWTdfnSdBdTPr5xXXZweO5Wnt1iVR7x1t007+umpUlHSADe+wFTWgPhV
         PZbWgFzTU4K6MrlviLeKeRbol4YBebz2hstSDKc/pH64/yQaF8Y/Jjm7PqAhJ8sYJRHh
         qcgw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796096835; x=1796701635; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eJMAAYgzDUmAZ+8J7p1rBHNUqdCh6jeOg2RzPwWm8u0=;
        b=TCZBU28vfG+0udvADgOgWQJxvBHNDq1eMFWBDZp8M0ULzw4+/oO1FoGEglI9xk/cVH
         /GfHPsFIPGZ8QE5YcWvS5k4NfDtR5QffYSRlduzs1Yxy9oM5XDHlcsy6AF5WEpYRX0i7
         SydLWK6Fa/K78WJLbYzNgkapSQEe/u5U72CZoFGWanVDjepnMuz6uXMzIe8AWeeev2Nw
         vc/B6nydHQ8FUEEv1iDpP9AwGuEDCnw8IXRX3+C5WxwApDq/JDFE5iMVSO1uHoAfj8dJ
         5losK3R0nouEm5MprTJ/tS31c2dRrRqjIMABLBPaTIgpTouFxj1vun3O1sMhwceo58fw
         FGDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796096835; x=1796701635;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eJMAAYgzDUmAZ+8J7p1rBHNUqdCh6jeOg2RzPwWm8u0=;
        b=irJLB6mGrzkbaZ2T48neDf5Ncd5WnhzLueZ5Pcq46JWgDOGj1K1ufxhePrwR89avyO
         QsByyUqL0Y3N7d5K1aCoD0V1hKgHTNYnYn0Vzozjx8CHwPdI9Z2NHmQ0tbakExrvp/kA
         jVGHClaZUfeXPD//sfE482Q+GAC+MZjXgkfHNXlo2nY2iTSd7EpsG5y9OlYcPqsAO2t6
         kGZtAE22dF0RX+gPzwl2+05QPdFqXUw7Axd/Io5zhZt2GZVCMGhwpsG3oPzAXkpJP8x6
         NVgf3rV0N6yRBm9lAendHOJfcKGKJQ8o4nc7cbpH+zJUDrTHppVbJKiOItgQnje5oQza
         UL/A==
X-Forwarded-Encrypted: i=1; AL+hErEbdH+6DgNhXRzY/6H+y8RX4wUVm3ybFR37RFsmOF+d3hgXlr0IFWeXirIY+CKDCewYUPPRCat+uTY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+uikZvDgKr1KoYmRfCFqWIfed3XoyVAqjUPYIZz4g0tShhWlUD
	nyav7UNhIpxfrMYEmiyDHUjXaljgo5tjmeNF4KBTjvuDePll5JRIAJnI51dTkKKR+ogTcbufGiO
	KX4+ULk2RoJZTDqt8oc4LgafebXu5qlI=
X-Gm-Gg: AZFdTZdZ4EZobKCe0yu9F1Of/On+byCHiWKO93bcdAnhgVFAvbE5qWGsyGXLqffxef8
	Rhm6yn18qeVrxD6BcNLO5mHzczJVWPvXSGB1A4XGBH6YRf6h2sHwYmlVL+Y1LR/Bh5OBU3REUJF
	aA3pwg4p52l9iHJJc2MBi2X5db9n323nPfeTVNJHFuubQFwrHfT+9QYZTWr9Tq97UqGwqYlR/YR
	onkVVV9VOOvwl5mMjcETP/i7YA5AtFOVmHvyfDYFXu7u4i/gBS3qnpYT9ggZM7O4hsUAAc1YbJh
	+9TW6/cdfMAFGigSfrP0IGYS9GdHyZCOaT9gB8os1p5wEF+S17HGFf7R3D9nDQMMbXEXoUfnOlq
	4jwyZfttv/SwmWwdd7/O38FObMwN2A9b5MqPbnHE7l5nV4+jKbQWgbC30Vl6MwvKeGHA=
X-Received: by 2002:a05:690c:6e8c:b0:8b3:2d9f:e5e4 with SMTP id
 00721157ae682-8b52043b9f2mr137576027b3.23.1796096834968; Mon, 30 Nov 2026
 19:47:14 -0800 (PST)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129-cxl-resettable-v1-1-590dac4d72fa@gmail.com>
In-Reply-To: <20261129-cxl-resettable-v1-1-590dac4d72fa@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 11:47:04 +0800
X-Gm-Features: Aa3M54p7HOnFjsjremSeelX5VSbLAX9B3cwwzD8xaKECjEStsPy0eDZpWOTrHp4
Message-ID: <CAEUhbmV-HQOG3AeeTPL9n7grU=Nk4o1=MzAQyy7x8gshxvzM3Q@mail.gmail.com>
Subject: Re: [PATCH] hw/cxl/switch-mailbox-cci: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Jonathan Cameron <jic23@kernel.org>, 
	Junjie Cao <junjie.cao@linux.dev>, Anisa Su <anisa.su@samsung.com>, linux-cxl@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 3:55=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the three-pha=
se ResettableClass interface by setting phases.hold directly, as TYPE_PCI_D=
EVICE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/cxl/switch-mailbox-cci.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>
