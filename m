Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796904029;
	b=0F94jd1L1JvDzV89swwwTMkW3uC8RcFcBSB+/14oxuZ+heUV14WwDQ2Jyg91yDHg7Sho
	 I8lqSCDmywNWADCaTyCiqRw1BS133I27QH9aLGXA2PdJShstlHaWqYkcXVYC6pQI9FlNh
	 HmJNpqGXr/lWiXfhUgtXDsTihU1bfbVRTK9Ytnmi4hC6ulAM6XI/WfjPOiqdNEiCJo7Ks
	 QQla/f5zGl0i3KNs8rVrIy89NxGB5+F8XNCrCGlJ2UtAhKEUsdtCwt4HiR4ygTxrewYGa
	 8fs72vp6zj2jtR2gKm7jagzmkyeXN1+uYLHlikIcdI+y02ETMPp7hj5tmgsmdRsBVug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mQJ3slmuPnJvVQY6ABO6HgopDDKdRxb8KesBJzdPO6M=;
	b=H1+/p3XezTTQJJPkC78vbPwWo6JLwwOKeauAFmlQDFNSLYinllRA8YpiBbmbZX5bhbxs
	 TEh42mYNm4rY59nSe+vKZWEbwDv3/eCgceLHZ7rFgpFnDkcu6br17bbv9LFnfp6DDdC1W
	 WlE/BRGAdEIzqEIonsRlSqotW54Z9cS2xKHLn/9z8z4T+60MpXNpG8NEz/1aeUIfgITBz
	 hIbiPbppeWAwffFSX+wl621fOBP/zI8M15FAnHfIMXb6zrh5HMZ1V7K4b8RNWOdoUz1or
	 myk8qIsbFZGsdkIkMg/xGvLNUY9su9dCVJPMLlTlU93ysnKZc9K8sKaJj8PhSwwWTdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=bViFMNuU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF58606A329
	for <linux-cxl@vger.kernel.org>; Thu, 10 Dec 2026 12:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAF58606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=bViFMNuU
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f03b268ea7so214513e0c.1
        for <linux-cxl@vger.kernel.org>; Thu, 10 Dec 2026 04:00:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796904027; cv=none;
        d=google.com; s=arc-20260327;
        b=SnLT1VAID8aXbrHvbT+GJVJAxHmTr0xcx1Eyz0d1veNAE2UB5kbku6x/B0QkhwIh3x
         dUFRB3HYVVjrXuOC+siT9Nugb/e6++XSQvQeJ2917mHYABsLiuHpJ/0yFtApgRkO5nda
         Exq7gltkOpjaWtRV96W0gkZ66YQ919sJJV9sjL23kFAxOjhm71EV8coMYav0rrWBLdUh
         fVYiDtJX3uXgWdb34aAo5rWgsFwaV0j5X52muFXaMPVYI3NTH9xPkkMpa+G6619vUBUA
         SV0Htp9o0Dx2ljmrRfV8Lb23Mw8or/C09OqLiBy3/RjbqDGi1OE454KMhMEyIndP3XeN
         l+Lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mQJ3slmuPnJvVQY6ABO6HgopDDKdRxb8KesBJzdPO6M=;
        fh=W6NwvKZLOmr2Y6akb08e/MP+j9KuBenWFrJxbXUNRwM=;
        b=bVPjg+VgQfkBpgokZ4F4WWL1FVZWC7vIh7CVX/JLiGrtM+a+8RUMI8r+dtbJvC3JZV
         DPksP94IPCb6lAwEkK+gmMdprI3pShDz5uaLvkYHtB1xq//Utlq2FmubZTW5dnTDussD
         Fm5YFhnyyKlig+s1lAWGqwIAHps4FWJf/digcYykzNMGsAmPL/t/vu5QhIZHY3a1ICvV
         /TsS0/8rfJK8Ib7G3ofluE5lQo+jh8FHdTlp882RkYKBVBZ5Od95h7bvMr4zGej7YWrl
         VgHxi5QUzQ8tVnJ7JHkgIgTh2ke6T6g2N/cM8LgvXtcL/nLdmsYbKCx5t1RImh/MYk9N
         meog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=scylladb.com; s=google; t=1796904027; x=1797508827; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mQJ3slmuPnJvVQY6ABO6HgopDDKdRxb8KesBJzdPO6M=;
        b=bViFMNuUwlbsl6hGYhpMWlbV40h6cDiB/ciasIUnXsYPO1AtOaZeMCEqgxjnTH5c84
         NIiQLma0y3LZD+FuH7J/R85idcmAClYB+RlY8gtmTsxvEmMO6f0FS2KjEQnc1fqnf65M
         uF/Y6h6hNEgV/HtlANPyzuJ1/pRvwoEds7KPBOM13B0ioio4kEcipEOneZPTaL7ckY3z
         +XOd9W2T9PmPLGnMahc6FviMEnjOOrYlKIaIn/6EV8Ktzp17XB3LY7gAqTqD4nA2tziI
         OMSlKoz15sejbf2vNca3h5dICiVkqyc0FVlFLykoQHv0iLarqncvGAdcVfekCzczeOG7
         chnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904027; x=1797508827;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mQJ3slmuPnJvVQY6ABO6HgopDDKdRxb8KesBJzdPO6M=;
        b=NkJOd7NvRPiPOaP3Pu32QJWiGYNPsjjbo+NL6xoVWI4BrSqUw+kh8nGCptHMKDpEcT
         pHS3WznGectGUbjjwZpdvCMeeJ0/ejxMHC6MG7KxiRoRt+SOYYFcIqp1pF0KXzke8a3y
         DkmtUDI/aiwgvQTp2gFP2wxkI1jJbUrS6N3gh/4shpaCpcTif6jnI/2P5VIrbj9E+JYZ
         R20KeHchOJV5vfj9n76lTgOqjg64DI0RLYuABGiecn/WA5jOXoFAznL1Dzwbd5/KwW1D
         qMpajoaHnL+QlKGqnZOGY0mZt+SK9QnjYgtKpnJv90OkjCqHPG8z8zsjIV7KhywRVwsk
         P3aA==
X-Forwarded-Encrypted: i=1; AL+hErEA1Dp4OBNQ5LVnQqhCkJeZawaSazBeHt69lRUSYy8EGpiAs+reqVOsMsv9/x146E2FSbfo3ECQUGQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdtAASrE63o056WU9wq3tQwjgDxAa5Ia3N9CcSYhsroYlPKEQt
	V2O58qLLYALupxkZGlgxeV0UrnMuXKsSpDrT3XVXOqQAhLWtvuF63Q584Yj5u0DpUidOyPz/oFP
	5fHy4YE4Xe+X/wXL62r1D/2nu1R6JuH0HPqZmc4IQzA==
X-Gm-Gg: AZFdTZcXllYdCWtSKo+VUpIIQwBu5i3zlfKh3KMJZHlPF7RLHqWCal4/QVlmV1wvK0z
	5oUsiwZbZ1MbE3x9HCI/7CFxssY8S+QWCX9cnSjOetuiNEeSRPG/te5ZNmIgTj4NFPqc2kJ4KhJ
	czVx5hwDI7E3oyhhxvxOsKai6gJ4r6rUYbGnkHhXQa0yRcwzk3ElXlNomUARngcBdSvz9lSHx7f
	eQh1kkG2Vzi68BN6ZRB0p2wrDb+7eTHBxkCbJaqEPAmx0ISCUWLH6GwpT11G6Cxnp4Fjxt1F1ja
	yV31H8TGrLpIM7Jgfax7XAmUFHiDdPG/oRFrKhrzj0FDiRwajMRq5raY3xwCEziUdc0zaQIT7C4
	D5AuQo5TdRMv+dRyykc0yXSX5vE978fUGJQ7q+QnedjSyWNDcFQpCPFcvvOHY2ossn/lhKj41KO
	AxJqh29mvgI8DhjqT5YFBLIrAdPmXvyrw=
X-Received: by 2002:a05:6122:310c:b0:5ea:dbae:3cb1 with SMTP id
 71dfb90a1353d-5f053337368mr2716409e0c.19.1796904027606; Thu, 10 Dec 2026
 04:00:27 -0800 (PST)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com> <157a85c7-0742-4ac8-94aa-4d2ce64f4db1@kernel.org>
In-Reply-To: <157a85c7-0742-4ac8-94aa-4d2ce64f4db1@kernel.org>
From: Avi Kivity <avi@scylladb.com>
Date: Thu, 10 Dec 2026 14:00:15 +0200
X-Gm-Features: Aa3M54rT6CpOAfoDia5N-ifbC0tYgHowmFBV9-fGpX0NnvMNJvF_0Ng-d_fRcME
Message-ID: <CAF950WJ0BtwTFJxqKpz04Y+TxNGp8SormHiHzitntjN7TNfP5w@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] kho: allow disabling at runtime
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org, 
	Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>, 
	Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 1:35=E2=80=AFPM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> On 12/10/26 11:33, Avi Kivity wrote:
> > KHO requires a bunch of memory to be migrateable. This conflicts with
> > applications that preallocate and mlock the majority of system memory;
> > they may start, but any reserve they leave for the kernel will be
> > shared with this reserved movable memory, and OOM will not be far away.
> >
> > Since distributions are moving to default KHO to enabled, add a way
> > to back off without resorting to a lengthy system restart.
>
> Find a simple way that does not require any core-mm changes.
>
> Like using a cmdline parameter. I know it's nasty, but so is having kho a=
s
> default in distributions.

A command line parameter exists, I'm trying to avoid the associated reboot.


>
> We won't hack around kho problems in core-mm.

I'm trying to have initialization return a handle so teardown can just undo=
 it.

>
> --
> Cheers,
>
> David
