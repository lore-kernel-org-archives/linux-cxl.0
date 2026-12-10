Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796898598;
	b=hpMrmwTdDpkZHjGT2FsDNi2Wcso8r3zYIH4aLp1J0gvYy0OkG9oBH3p74DaldDKgTYGd
	 gLHBrxrQ0INXAQone518ZQKBT5UoJAyrAh1aXJ4jSJEjUfQlTpH1OD4a97+vgIcpDwlFq
	 UTtY9F+A13l3w0k8c/qvzHHAOb/g7Iivyq05QTbY/XgQA6L0Ru8F+tAaDX6J1FCphZtFq
	 pknXW830F988nUBGVETWQSPRW2JxOKNLcvjj+A9/MZ+45EicW1g4tBqZW6eZxLFYVqYef
	 PNs2yMsfALHN9XuYhOdc9MWSXFnJg6S0GL6zMJwVSjwyblqfna8KreZo+RB1lL3nsmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Tp4z/FBJL1jBI0bRGjBATp6D4ObAVVDRdJFNaTbqT30=;
	b=g0v/OYYpKl2Feuo7buBsWCm6w02q8j3Pj4yhXLcSesT4J59dbBV1BYbXmHsi6W/unLuz
	 1vEbTNW9QU2CVJy/m8SRds8HdxLn3r9YTPL8EoZ/GzBkD3/ZQk3RGr3cMC4wr4o8rLNtQ
	 gK/hbgQB9vSlgutqt7AzNiZ+U2lfsfgzdwX8B/J0VQjCk+esIcrVZYAiTo0m77PQXFnmT
	 LNfspIwc3B7Gjs+aCoCbLHEF+4n2TnfC1GLi5QjO0YGG5TxNTfbqwuCxAt2TxwIvz5xAB
	 gI7crNloAAoubW3u8VFRSwxRjAIVIApx0J81ozg2PtWFmKpSFAAiIckEpeBiqAhSEQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.52
Received: from mail-vs1-f52.google.com (mail-vs1-f52.google.com [209.85.217.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAEA0606A31A
	for <linux-cxl@vger.kernel.org>; Thu, 10 Dec 2026 10:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAEA0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Received: by mail-vs1-f52.google.com with SMTP id ada2fe7eead31-7db1113ab5eso299019137.1
        for <linux-cxl@vger.kernel.org>; Thu, 10 Dec 2026 02:29:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796898591; cv=none;
        d=google.com; s=arc-20260327;
        b=V8/Krj/jU+lH9O1UgMaqh8pVGPiX8PUhy2tdSYRbNgy7Fdcn247MYOsL3VAM56tS2z
         vxV7n6Z27+yjQgIujrye6qULZrUFXGECI6ihmcD+mbR2zwMyl5RNsLUE94zYhX4gqhcY
         muNe9Ygm7PBfQ/SY4g8hUxd5iaRv1iDMIvXcAK1Q/IWYZib9CuUsTxqNiCHXGDxUOBcj
         0RztFExYAWh/RQsYJEPZd72txC+KpDJPNucot9e4Du7JT3k3q0jvU/YziyIVO5Z5kU/m
         Q67PUVPWiPcqPy4Udz7bEDDjwuJstxFcPybaqG1Qe3Aiosi+zGo+jQMK/Xe3d9tuzAOz
         oiGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Tp4z/FBJL1jBI0bRGjBATp6D4ObAVVDRdJFNaTbqT30=;
        fh=uuhlNfxJvU/DKYe9qlpA1DUQWwNhTWTB7sE43902d4w=;
        b=I33nUXantlAaZSpmuwOlTdd8/II7AhJfAstf3z4vWQ/lmVXAhJlFzMz4Lc5mG0mvgh
         wGw3CpD836nFXeNsMzozdBe0dumQKINCWprqVVO8XtzKKxB17PLm+vvJOwCMtFJuAaUj
         Qa/f/mbM4uj2xoFpiHDLvUxqKUAKXkwj5jUG+Hn+vPBih9XbKP/rk7wFctlSweEYVRrM
         1F9a8qeO1t1NnSnQyYM7PVOVedVJMm99uWvKZizk/z9eiCO2M8T3LP2F7YiBSc29EQyl
         n7GAnQEtVGrCrF48zjMhZ0yIhaFuIs87WKC7zIEmNRqrAkqy2axR7AAQ2E9kLjwTd0bb
         WWBg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=scylladb.com; s=google; t=1796898591; x=1797503391; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Tp4z/FBJL1jBI0bRGjBATp6D4ObAVVDRdJFNaTbqT30=;
        b=x3pP77o4rp6nATuPJQdrj9Z70r2F/ViYu9sKzGYTelPcV5zS5+mwVpN++oDeFo83Ir
         lWYn0f1J+68UeUX10aPLBfOcPjzhnovtBpgAFH85bfMql0lEzef4QmvRn5b5Is4VW/JK
         LmIjZhm5Hjb3T6fwN187utEPgZTamMysidfVA5hsZBMrcjsLncxj3mHgdHTNFIS4FmpL
         zw5LzQTN7zx96+SRVLNnx7XiRvLcLn9hqqo6Hu3uFwWcf+GoHhc9I08N52sm2OrTD5hQ
         xR146W2xYI6uq+kDT5AaiVumOynVXnxyNoyhoP+SXN0Bv+fzz+C49Yasku4K4nUv3AJX
         I7Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898591; x=1797503391;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tp4z/FBJL1jBI0bRGjBATp6D4ObAVVDRdJFNaTbqT30=;
        b=SFwx34KMDd0h2j+9ZAQO1knZ/pX/qGhJ7wteNKkt4P5gP1cVY/j+G0ckLwyLqQYh3I
         qlJ6isxdBmjQyGQ/NmcBceZd51lF6sqDx73OMliJcxoyJyM4tNBgmo9didbX3TdmjUHl
         Ff9l9eLd7TljPsYp5wPhVs/DREMPIz10wiBxAthDm53YEgL/SDn57pEdqV7UGaL3vOjb
         8dngGFP+CLR77wF9dE3v4smRsPNx7UzOlwqut551vutiq7CvVNhvuEVEEv9uL1SA+Yii
         rzKQ0cFYYt3pvFtFaWTd3/A2/acv0m8KDGpU400VhIxXIb+oSbVpTh+opu36fwYoZNm+
         6lHQ==
X-Forwarded-Encrypted: i=1; AL+hErGMCmrhXzA5kqQz5BJsP9mMVY/dwqxnNzIQNtiSkSqOwjuDp1P6BRg9k8QAcaYZiwrjZPaNaVCK2Mo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQzLe3xUUX6cnk1kkHSUzXE9m1aezl2Y3SkMW7yM76m0XlUwDN
	IwryPPewfU0s8F+gmcOAENHXYmSrP4BhVTR/k7Wa1AAnbgsoA+PSunlNOZfZ/WUvrYVZayKIUhA
	gR18eTdhmPFGP0z8lGpu4540/q5Ty4V+yW3ZAeWcvRw==
X-Gm-Gg: AZFdTZeP51wNuohnkPZ5BWst6h9O6lR66oavH2DhnIqOirZdXCXXUiOJh1B1QpNTP5W
	+PBMAQXqKPqCnxxLHbaGzLjF2DtKCAi03HX/I4Nj/mVxvfcGn9e3Y5lS9hlIi1I1VXoDQyC8SAz
	PPVyVxqYlxCCX94NIHljB/jpnu0fJs/Z1ef5OkCuxgQXvqdvf6a+iZka2t5oqVzJ7QVVqkacPcm
	Kh79BCr+dt/KjUpQQoAs7uJc95Il+RR0m1b1SYYaisAZo+Nd8J1UUmq1D2ODbvCnIPKuI5fB9BO
	vy1yvxup3XqotuHk25SCb7/FFM3L4t1x+lVIkIqFi1aQmCYI1UUqEy1b0Q/IgX3cxNfJ4ArP3EI
	u5itBcxSKcxiNz7bh37qnGGitdi2JCxYl4e41gswtIQKArCRCEQF9C7bCPg6zQ7Wb8vqofwInBe
	GmPD06tr2Sdw==
X-Received: by 2002:a05:6102:604c:b0:79e:373e:8216 with SMTP id
 ada2fe7eead31-7db488720cdmr2713409137.0.1796898591662; Thu, 10 Dec 2026
 02:29:51 -0800 (PST)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com>
 <20261207-kho-runtime-disable-v2-2-6cd810c34767@scylladb.com> <axoQRC56lORtFIO3@chrisdown.name>
In-Reply-To: <axoQRC56lORtFIO3@chrisdown.name>
From: Avi Kivity <avi@scylladb.com>
Date: Thu, 10 Dec 2026 12:29:40 +0200
X-Gm-Features: Aa3M54qN3Tstp3qRunNy1hl6Ou61XqeUkKQNvxdJGbYF_NbjylcLgylRjAhf9Zc
Message-ID: <CAF950WKMTpNP7avSL5atBUHw5civm0erp=viMsQCAzRkpXMX0A@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] kho: allow disabling KHO at runtime
To: Chris Down <chris@chrisdown.name>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org, 
	Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, David Hildenbrand <david@kernel.org>, 
	Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 4:36=E2=80=AFAM Chris Down <chris@chrisdown.name> w=
rote:
>
> Hi Avi,
>
> This doesn't apply to the liveupdate tree, since 19640f652acd ("kho: use
> acronym for KHO .c files") renamed kexec_handover.c to kho_core.c there.
> Could you rebase for v3?
>

Rebased.

> Avi Kivity writes:
> >+      for (i =3D 0; i < cnt; i++) {
> >+              unsigned long start =3D PHYS_PFN(kho_bootmem[i].addr);
> >+              unsigned long end =3D start + PHYS_PFN(kho_bootmem[i].siz=
e);
> >+
> >+              release_cma_pageblocks(start, end);
> >+      }
>
> 13bc8f5913b1 ("kho: count bootmem in CmaTotal") in that tree adds bootmem
> to totalcma_pages, so this needs to take it back out.



>
> >+      if (is_kho_boot()) {
> >+              err =3D -EOPNOTSUPP;
> >+              goto out_unlock;
> >+      }
>
> While KHO is on, kho_fill_kimage() gives every kexec_file_load() image
> the KHO FDT, and kexec-tools uses kexec_file_load() by default. So after
> any kexec reboot, this always fails.
>
> d5c7c18635fc ("kho: count bootmem in zoneinfo's cma after a KHO kexec")
> already fixes the zone->cma_pages part. It looks like skipping the chunks
> that intersect a CMA area would cover the rest, no?


Will be in v3.

>
> Thanks,
>
> Chris
