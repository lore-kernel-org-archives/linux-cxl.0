Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796433853;
	b=NT/geD7K3hCqczL8Oy8Ef16+MJ1+i1QaH46qgNf9PT7faHGqNph/UbhBPemZpF2gm+9A
	 QHGaTyC1kMJel9aoIlQ6XQgnbOONofipSqNd+ni8GLAlf1ZZHPo8NKG2Pb9VO+GcvzfLL
	 53CgpsGV21ChHlCCD0XAHfppnpWLoADbBC86v2yrLBkUG52qD3Rq3S+Qx83KNewN2KrRO
	 pAAC8q1V3i3LgVU44bGuZ44EdEgL+u0Cn5q4VhJk6YkruPxWj2wmwXUUubquFwGn1cujR
	 HGQD2/dYPAtzAlnYxIhEUlSV/ieg60wJJ37dbYgEbRywWHPpMmXgfK5YyaWqAs/D52g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=arVf8m3wRmFDuqilLwrgmqdP9IrRHWv8xAgzPrRr4hQ=;
	b=Ds58rSO2IWemcRDkHWOPZ7AuXsbnZoYRkbja/S9KmOo0Q8nAM06FQDvvbPPue0+S3J3a
	 TqANolhwhtHR4VWTKphneCXHxoNL3XoJkEOPk8PXx66ZqtHy8fXuBPYP5IZBWCO3sC4hR
	 da8ix9OmXsCa3JzmxXL2SZumwnyeR4wJHZAoUomuYKLrlvK2J0V1ddq/3uPsPgBRO7ap+
	 fBD/UDDNOvk+WnWFXHb+KKTXGhIOXbcTewTbJkUxVwt8TCL1HaSovyKCJfqh3pe1uCJxI
	 xQ7vf58PIfUmvu4p84k5nKNvbocnhv3ZzzkbQPnTwUZGY42I4x5S4PUU3/bQz3ebfAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DAWlGu+F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E363B606A32C
	for <linux-cxl@vger.kernel.org>; Sat,  5 Dec 2026 01:24:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E363B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DAWlGu+F
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cdba1bbde0bso657537a12.2
        for <linux-cxl@vger.kernel.org>; Fri, 04 Dec 2026 17:24:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796433852; cv=none;
        d=google.com; s=arc-20260327;
        b=AN42Wus+pq4Z2sLAmp6QG2tREBLlRrdWHuSUCLhT/MnWO9I6JkJq5o6P1BEremOuBz
         rAF1dD3TTTg5GRCFTdOFBvWnm5TgWWhCLW/u5EdgCL8xvEWUocCzdZOly24hzJSXvJPI
         069cF6IvEEHT0yFrsGm1wclrkgT6ADGICyhYUYzEoahVcMXkM+m/p59Oas8/T5docb4i
         Q4M0/wyMVT+huJ62REms7QL9LjwEDgArb5n6UkMuff61ObzIVlSeefv4NAqVcspBIF1G
         5WrYjVxsuWqRy3N0XgI273t/beV44BSkp8e2leV+urrO9ObB4cnffUb3j6Nd8r13x0Vq
         Yy7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=arVf8m3wRmFDuqilLwrgmqdP9IrRHWv8xAgzPrRr4hQ=;
        fh=ZMuQQ3HUcHgvC9cLJZT+qwvGiNvAOPa+WaIrME5l8t0=;
        b=pJmli1UqhzAsA3K9MA9GvGK2bZqxBAqj8MT8flmO9Z1t929ivkk8wAt5z6YVTpfZbT
         eM709ndOvhkeg0/7UIkuNw7RA0xMk7sWBK6RIaZ+uLo5xTrySGeOINXTaVHJAHPc223L
         ZrEeU0LdF/SAEKnElvbCSB3G9J5yFGo8htoQHXYRfNg5tmdECLaeaTrit40fQ9ipiTBY
         LGnU+T3BU4UwlE+HecwHFUyGGUhTT/67dWAlspb8L/49s0o0U2i0ZQZU4RzGAFAwWybQ
         IgoRT1mEud2EBWcRCgCXjAOgDLlu4Ptx1losud4AUvgN+F+NLBomTLb+mHBpCdQZnyzp
         Dnyg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796433852; x=1797038652; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=arVf8m3wRmFDuqilLwrgmqdP9IrRHWv8xAgzPrRr4hQ=;
        b=DAWlGu+Fw68iHtAZETxg6oAYYmvBxryS7aP4U+8bxNqUvJQTtHPYuVsEuKewOhmnPx
         o9QmdhlYyYjX7rEDaw7MrYxRvs6ghcg8pm7YMDc1+AUyo02/0E6xo82pM6byT18KXxa7
         lQjfTxvkQAVQQzMYEpf8T2gSULfEVQKVuzEmkmWoc0aSd7Wk0YGpP/VX/ppyvULJ+96u
         cnXgRQhBxwy+8pO7NVK1+MnyWjuV1a41klmFGJ+QytFul4wouNW85cWTwXothzdaYPEG
         SIuuXVTFrjY7nVRZzmzBwTzuXielOeDG68z4sejkDpN/RNx43PovGNASZbLXuuvIG0TW
         EQQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796433852; x=1797038652;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=arVf8m3wRmFDuqilLwrgmqdP9IrRHWv8xAgzPrRr4hQ=;
        b=je4N0STULZxfICK0O00GUAA5sBGtqtEbh96ubNA52rj8512VTX5bzEn5ACYAfy6H+x
         7ERypUkZGV2NZdVgF/f/2zf0hDCDDoOFF+Lb2KgQYdGV5UKg4eu5PF0FCaWWUahYm5P8
         pnIKmILpryvGcwtxrhXgFgVTD4Ih0bpYrLf+VCaHZVd1ul+5rIQ6OThVvDibe8JbR7Eh
         PLAHbLG4QzPpsJxnOvxcs/+x0m/uV90JY8cOF2ydGO18dO9YFOpDCQujOpAGsxJmxvdq
         YR3U2GUcQo8+6r5qg2h5mq7tVh3GGSU9Dq/pMf5xTNL1jJ88GGMP6y9gsD3I8JHpYRt2
         2qmg==
X-Forwarded-Encrypted: i=1; AL+hErEcdhYx+otUNX90HNQtGP1eXZFDGPcJ33IiAilg88lm/YFtOOThAqxCJHsNPU25XqBjYBFkXf8gn5w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/cRzSyM9gZno9feeLZ8CVpbnj74ZLDT6N+r9v8xfAKdxx5AcOs
	AmAOjv2XFiAPR/uvyLRGJxYWH+QIES1awlWqoKd0siZ0HiUSxfBN3spUv+mZklvQsk7H4WqJ5tH
	MdWirg8c4g/0nVKKbl2oEU5/lPwRHG0A=
X-Gm-Gg: AZFdTZedmLU2uLMHWbEDeMGd8N+XikOuwaQvC0pFnAcUBeX14qqGQ4yF4tmSzMOKq1I
	yemfWDka/WsDe2T5hVUG/tirY0wmHXbBknHw9t7LvMF6f8HP28KrCE2zVVrsWsNmb3+IHpoJXbK
	k4KeijZRf95Xxc65a2feuyNFwnT51NfrcNQs4kWdzJIOfg2JneUkYQ/gB49NanF67F0+IbpV9XU
	+08S/tc2YhutZMl9392HEe6TH/RdEM0OaAIny0PLDeYpzuDTg1Kxqd02finaI516cTJvakQw7aV
	k2PDJeFq6+nHwVH4z0vZ/DPs9xei5Qne4iQmIBzbehndihGBBt1jQPYuaYchuHkFKKgY3bHZ6Vn
	pf+JJDyKSavs9Y9Fqu62h/Far2U81b5nZk4yf2lY=
X-Received: by 2002:a05:6a21:483:b0:3f9:e322:ff2d with SMTP id
 adf61e73a8af0-41560b2520emr4074778637.21.1796433852093; Fri, 04 Dec 2026
 17:24:12 -0800 (PST)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202154404.4016305-1-dave@stgolabs.net> <20261202154404.4016305-4-dave@stgolabs.net>
 <axNirsa5HHppNbm_@aschofie-mobl2.lan>
In-Reply-To: <axNirsa5HHppNbm_@aschofie-mobl2.lan>
From: us l <unsung0317@gmail.com>
Date: Sat, 5 Dec 2026 10:24:01 +0900
X-Gm-Features: Aa3M54rBESBpe22dafrgQEz65pZKeRd-Rp6cAs2reAx7dvJA4EEbM7V2JSsUFpo
Message-ID: <CAKKLb647MQXSEtHdV-gHR1XP+HsNq=vc_zfayFQgqU-_e2_7hQ@mail.gmail.com>
Subject: Re: [PATCH v2 03/10] cxl/mbox: Track background commands from CEL
To: Alison Schofield <alison.schofield@intel.com>
Cc: Davidlohr Bueso <dave@stgolabs.net>, dave.jiang@intel.com, jic23@kernel.org, 
	ming.li@zohomail.com, icheng@nvidia.com, benjamin.cheatham@amd.com, 
	linux-cxl@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alison,

Alison Schofield wrote:
> Can we reuse CXL_CMD_BACKGROUND from include/uapi/cxl/features.h?

Reusing CXL_CMD_BACKGROUND sounds good. I just wanted to mention one
thing in that header in case it gets reused as is:
CXL_CMD_BGCMD_ABORT_SUPPORTED is BIT(7), while r3.2 Table 8-87 (r4.0
Table 8-254) has Request Abort Background Operation Supported at bit 8,
as patch 8 has it.

Thanks,
Unsung
