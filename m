Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796903980;
	b=o61orvwIA+VY4HEzr9xtzRD/sDKCimNerLDRr1mN9fueIyWl4swrM3wPywa7lyfOn05Q
	 ckxSNrBeb60jeRPaQc5J4uofsUAwGDntdvZxB4QyLmZnGprUljUYmV/g1RLorIXLv85ku
	 fevLKghu4o9KD0izjwUnnGKcp8dydDRSEgB3R+fw7P+Im3IZ80FpOzDm7N2gR/s5jHBG2
	 2sHljWCMochGySENU69smS/jgvVfzkHZBfluGMLmzwKK+DACJW+nAd3Mps4Q5xKFr92NA
	 UHUeBPnhbZ0O/0xwhezK1H13KKV7u7cp0KFBW54en/smvII2RGNCI3RGtC4zCM+1H1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ziRZRKVRwqNntLNOKQokvu6Z6Y4+EaAILMh4BUAbSb4=;
	b=U49VTW2pBHNnLj4+vlcLT5sxHWBNy7N6Ckbm/RsfxIDElNnWEeKrPJgJKIwhIv9VBgk0
	 XDU2pkRHiEuynt5wsz6axjVZSm7XKjWSD/E0N4opSZrSIiY57J0nXAea4hzf37m4Me4mU
	 2koucC5zNAhn0N95EoiUzMS9pZgvf/mktz9onfKK3U/ZW0aUsrn4xeG5W8fKm6O/16OvR
	 Jgq4GYlPcF8BcpfnbGLauayTnpSQWSPSPuCqTQFW+U+s1uOqtk8/Cm5uhmCiqB1yrOec1
	 Li+vJ/WumC41v7wWQiHfbrcH/NLoUGhQCUNUxD/ALeWoVMCC8DJ4tmqc5cNt6eGWNvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b="sWYuCT/f";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 067CB606A334
	for <linux-cxl@vger.kernel.org>; Thu, 10 Dec 2026 11:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 067CB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=sWYuCT/f
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-99e1b352df9so446343241.1
        for <linux-cxl@vger.kernel.org>; Thu, 10 Dec 2026 03:59:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796903979; cv=none;
        d=google.com; s=arc-20260327;
        b=s3roXvGCOXPcT/kUn4nijbv+5kM+9UW5qsSL7GfN+Ot3YUI57P+Xns3V/kEysFeOOF
         UYyc+MkNkgf0DoQ/GI6H3mVf63V0sf4ftBl8emjk9YSiAgHKd3mjjmZQ7byMiy7PgZPg
         RmE4LAZxVR3e7ZeCkRu6D8ofhn48QCR0i4TdHMowNq4anNky9W4W47aQcizIVq6n11yx
         hLTTR0BRzz6eJhDVtSz8sWtrhZeekNPkZMKZt3Xxrvmz+rghhvjz5IyNUqAupjMRKSc4
         HBHP3rOZdhZh2ks4Xr6GNwRYMlfnK1T6sG7sK/qzh4YD0JcPNkmIOayMKdeg44v3iAjG
         1Vtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ziRZRKVRwqNntLNOKQokvu6Z6Y4+EaAILMh4BUAbSb4=;
        fh=uxEUuHhBuL4PG7aXTXE6nfrvsTCO3awWcwr+tTGXMbQ=;
        b=OHZ4ieFuOt1a+20SPiMogljbo6OpOsJsYK17EcozsCB8Nqi10VeirUmLULVVAPsQzO
         aWbeQRwz6CRyviFgiG9skRQcICgzpahJ7aPiUhlujxg0c+E3MhmcFyZXs3YpjG0LkEf8
         wLiFxucjROPdrGVvrr27Ph53Cj+0QDa7+DdXhefdxAuyJ1FrL9zkLF86c4r0uzf+If5v
         blwGZ4LwgDDiUpSawm9tiCJaCxwpKSHI+Bd0vsNQGYQnwcw1WDKw9uUEQBF3qOejTmYc
         iJRD7u7qa3F/8TS3DHc9BQmWLTvp/iDVXAO64KFuLOZDkxLLhBjPaa7CdEr/nzwdwDhu
         prng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=scylladb.com; s=google; t=1796903979; x=1797508779; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ziRZRKVRwqNntLNOKQokvu6Z6Y4+EaAILMh4BUAbSb4=;
        b=sWYuCT/fNznitNgR8oZhVJpqFbFsE7rbfTtwXNPOJMOhdE9HImLZyGfs/omdGMKSp1
         9POaR3uIeYAKr8G/vDH0e2Fus9YKedbUtGSx/3LsivFK0FSokE1oUmgbEt0ZVBmuJngj
         wXZPj/Nl/Fd5wIbCfqDc1VOhoBvUZ0dV/PT4j/dGh9V5lGhB//I2BFiUZk0oQGiJVunC
         ISndtVl1j1l5JSTZ5ruSzO8s5oR04qsNRPOIPfNvrAXsTkfe9j5u+AD0aAo9B0HFWmi7
         nzVeZ00uOGe3DEl0xV0Gc8WrpMTvJPSy0BihmAO5+5D1BfDME6lCHNdXZxJWc9a/IhBV
         +/EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903979; x=1797508779;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ziRZRKVRwqNntLNOKQokvu6Z6Y4+EaAILMh4BUAbSb4=;
        b=KstxheVqfTxBr7EYxt9aholPJ+Uig5Bm1NkOE7Vj8V67gWkmRfmbl6QrLkJ0gVdE6x
         PkGgY2t8FDw2nKpjf26kT8N0Um3O2/yDQ+WrLkuP72ld3iMbmBzWk0nbRZ4/1QzBTEac
         eSdsw6WEy4kCNlVjS+GVPaGIkBag5I2UhZYjh/4Z+O8IHWlx8WDMjMvTLrV/AqA5iBLU
         l+2l6vlGd2P/rpoQBHqXAy8/SMxJeKSWC1uX7Hvj5uPwXgKLo9iFj+eJEx8kEnKd3b7z
         sO2lNn6VVV1TAemjvnIxqlhQKjGuwoPnRLZW8s4xlx23pUFQp++a65lrTpjFcRBmAFYL
         8GxQ==
X-Forwarded-Encrypted: i=1; AL+hErEOkdaJCPSeTajBAl/nz/qR2ycSOD0V2OXhsPJBVHkYqMzhLRShHeSXy9b4NYunqstVOAGWXyEIeAM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlXm1Z0J5YpfsPf+eLUh1eQ76QdAOEs/IY3VloeOTfzPGSqV1f
	3ktO81v2s7SSD5v7bOrepICNCp9j1BmHEy/U1/kVw6bcbYpFLFATuD2HO5Hd2bW9TPxwP71cRqe
	5B2oLH834MKkrVZllgcV6YYlstGkEBndWCuHAs2iSuw==
X-Gm-Gg: AZFdTZeNI3l0tOz8VJqwd7jWYGEuC3hr63VHKALHy4GYyknGSwKcmvbjBJUJXB8/zbo
	wKNalSn3hctqfGpgUvm414vB5p8jgl4uJF5w+o1PB4c7HUy2Z1KbLQVuPYXWdOKh3ZkaT/bEf6u
	Z4Pga9Fil+5pxD69uIfw55VVeX9J8ibLIJrF7yx4lFIVjgDcbCj9NFutYN6mKGfrGvW185E3vyp
	0ZizpxUc6NWjP43QtdiJcqBT301vMgshskVi40MtbXbDCpXLGhuscOStUjD30047bACWTnCcybY
	VYXhA2KBElMZLZWoYpL4A23WFmjGQpaal+2Bb2dlPi59Z2f/M/CU0jst1bIi78gIrDSqLpQoSQG
	aDyF8vw//8PMJSfgdIfAOwcq2pTgn/kcmJMrm3XGZcdkIVhkK528dkHb0ZrRlgi33GWFP3JM8FN
	sS018QPPH4jA==
X-Received: by 2002:a05:6122:e16c:b0:5f0:4596:8a1e with SMTP id
 71dfb90a1353d-5f0532f61e3mr2982556e0c.8.1796903979003; Thu, 10 Dec 2026
 03:59:39 -0800 (PST)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
 <axqQpqETfz0db_qO@kernel.org> <CAF950WJk0_qx8NOVmMzcGeP9K8Rtnhw03JOg=fJqaa-G4_1Nyw@mail.gmail.com>
 <axqS0Bl-G4h1fyn9@kernel.org> <CAF950WLGzeu0xws=AyGgYJb6VL2TUNmNPCrnnuCjZ04M-AfAjg@mail.gmail.com>
In-Reply-To: <CAF950WLGzeu0xws=AyGgYJb6VL2TUNmNPCrnnuCjZ04M-AfAjg@mail.gmail.com>
From: Avi Kivity <avi@scylladb.com>
Date: Thu, 10 Dec 2026 13:59:28 +0200
X-Gm-Features: Aa3M54rKECSThFLD5zpKh94qNbV7uJqwtYYM9-P1t_X9hLw3dyQgIO-xUOuoPmY
Message-ID: <CAF950W+kz_-OLRD1Q9UcJsK0LvPo5BAwDU-FO6zg8xjY0KBddw@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] kho: allow disabling at runtime
To: Mike Rapoport <rppt@kernel.org>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org, 
	Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 1:56=E2=80=AFPM Avi Kivity <avi@scylladb.com> wrote=
:
>
> On Thu, Dec 10, 2026 at 1:54=E2=80=AFPM Mike Rapoport <rppt@kernel.org> w=
rote:
> >
> > On Thu, Dec 10, 2026 at 01:49:51PM +0200, Avi Kivity wrote:
> > > On Thu, Dec 10, 2026 at 1:44=E2=80=AFPM Mike Rapoport <rppt@kernel.or=
g> wrote:
> > > >
> > > > Hi Avi,
> > > >
> > > > On Thu, Dec 10, 2026 at 12:33:56PM +0200, Avi Kivity wrote:
> > > > > KHO requires a bunch of memory to be migrateable. This conflicts =
with
> > > > > applications that preallocate and mlock the majority of system me=
mory;
> > > > > they may start, but any reserve they leave for the kernel will be
> > > > > shared with this reserved movable memory, and OOM will not be far=
 away.
> > > > >
> > > > > Since distributions are moving to default KHO to enabled, add a w=
ay
> > > > > to back off without resorting to a lengthy system restart.
> > > >
> > > > They really shouldn't.
> > > > Which distros do that?
> > >
> > > Ubuntu 26.04.
> >
> > It feels more like a launchpad bug to file.
> >
>
> Here I can get my patches rejected as too ugly. That's a much better
> experience than launchpad where I just get ignored.

And what will I write in my bug report? I don't know the reasons you
think distributions should disable KHO.
