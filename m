Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796903404;
	b=SrBWl82ZNsT/e9BDHAVNGD0l1IMYPv+aCjJ9fq4RnJ3rDxkuxzCj0KcKWlvO0zV5AKcp
	 dhvlQKZx/21HqhRhRIOXzID942nUkjWWMWvRKeL4uaPCFjBspYaYP4cRUNxogQPjYB+Oj
	 4beMrCRAV26tDb7F/2rQ7RlWtu40CYOxTnAue0s0f+nbILi3olCF9DKY8RXTR93ThnSt5
	 cM0dIwXMhJAfmi2e6ihCY9HPrRqZzN4uRVColKqCneR7KH5hOQUs5wPbviS9bNQvSbW9v
	 4QPp9E6412l+tZxwiR5i4sP1BXw9oUeQSWdnLq1s4Ep4HHMzJm+gbdlpIH0CH4/ma/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=v+UL2VklzEdHIgLUQwOV/jOYsTM/QsS1rlBshp9qPqE=;
	b=WAenEwEOVa4Rh4w0jPIHHZxnML4dUPmaR0R6c83pxv/QbMNsrl8GioCKj9CsS34f1qmp
	 YUQA8sTrqg7UC939PCmNawhHlexgl8xgA+poKm4kNhGC1/4Yn5aUo5ziXfhWsuYWxC3Yy
	 YOoWNVJNUFs+oODK6/OmB2PtwtVM0mbm0aLSSZzDOIp+3/iEmwIsxI2DK31fFT7fjGpZq
	 xrKuC+Jpuk4GcYYrFFxpOI+7FcmtIhLu7+kIlutTi/PLLvmjevi9OqcwW4MBW9UkhPJUP
	 j135gbYbGxBjvBGaFB5F9ecsLeVSL9Gc6IFn2CEmnuAAUtegmGhayley7m4SMKQDu5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b="UHpIU/HP";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.49
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com [209.85.217.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CE89606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 10 Dec 2026 11:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CE89606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=UHpIU/HP
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7cc53938a8fso379766137.2
        for <linux-cxl@vger.kernel.org>; Thu, 10 Dec 2026 03:50:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796903403; cv=none;
        d=google.com; s=arc-20260327;
        b=qTZLl7haJOecuNItYWB+xMyL7LaKATx1jMEdg8q7/8yCDj7YBK7wux+nqofMgF6HI3
         gErn4anN49Thq3ueqwmK3Zl/leDM9xrqK66P72lftiOnH/quk7rbvSMk3lZZJYxUK+OE
         1UZTeXo/bNzj3NcfghLgC+RympX5KGNOR6Fz0tGH/uoiS3X5ivRuO8Q+0Gn2HAKBAbKN
         dB7EWgk0F2ASSQ3bAkhkJ9L0gmKNbb8jYk8MMI6vT1ObHoR58zJdVqo2B7qIS1gg98mD
         ZnUBD6e3jgr478zEmmgBF9Z0IZ3oXfd7zv3OSwMbzpYpR8O1og4fJ077gy841WAp/jM3
         Ks4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v+UL2VklzEdHIgLUQwOV/jOYsTM/QsS1rlBshp9qPqE=;
        fh=FRR8H1HH7iU0tDGjC70vEBHw2XSwqznA4azXNpXj3h8=;
        b=TOxyitH37Q7u+4E/NTUsiLKjbOxyaiaHgMuxduv+ZktJEkKwozAuaxC61m8Zk74JcM
         4/QTIlx46trMBkUrbDYJkpvpH0q0NA34/9hED/1eYThr8jNPUicGNWKRjHnLYO5I9Uw3
         UF2kIoNSBZaoCXEi+KbESRDmkhs7bCSSnolv16dM6kBA8Awwh5MkUs2Vz2RWA2jts2Bj
         CJansG44s59kMFUVQAXZmOVY2/QfafreI8+6hJE3SonwOg7KbaIsOph/Ok2i+jdjqPvN
         nn4mi/wJOcPR3twOYEnIfVZVQPen3qXmZkRYSN5HIAU3RXOF8o//ju+i4JJtkHVvrH0c
         2Neg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=scylladb.com; s=google; t=1796903403; x=1797508203; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v+UL2VklzEdHIgLUQwOV/jOYsTM/QsS1rlBshp9qPqE=;
        b=UHpIU/HPElO3DB1COrX4Aoj84UGW3umLNaByDadB5ROl99BZqy8ZqLs4Byy0UxF4Ot
         rAahvzO0GvqohHpKnY//M288HhEGhD21ISIIAKNK6BugMmCQGB4lDs19sb0xGyfT7G48
         cwSkuGEueGtWvfGV3ZV8JOA3v32SXohC1VdWofF+G/5tUHTa+HXIwdNlhEKoV7dvOEpC
         JNpI8xIINzfwPFxVBTn52xKbVrd21YfrsyJzvX0Dt9YNeuw9IpQXDVlCEsFWunKs48GR
         S8SZxiI3dy1yLpsUdF7y1LIs4YmMAzXm9hKxE7NtrGcK4JoAiQc5vIefDqQsRzRfz5Mx
         8BkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903403; x=1797508203;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v+UL2VklzEdHIgLUQwOV/jOYsTM/QsS1rlBshp9qPqE=;
        b=22MOdnyPDV5uh8z+q+uOBADCOjEA3mNm4c9RAARAwBlTxbR6gbFedAmjbcwm0vjkYp
         xHs3QS54ZLwPJU/hAOXNKTHGnCTQxWn3VYv9+7jTvrKJstpy7axwtZ44W4yw+kfR1gzr
         ISO/7GVBOg+Qm9xOKWmJJf5mVCfCxDMW7R2w/K3Qr8Nyw5MO7R2Tk5CXFE9FSqFMOndz
         WiX/RUr8ISH/GoN8njuSLD/Sz+BonqwFC8yZN5eiL+LVg0/zwLx28f7GrCoi9U4i0Aie
         dpDbZeq0FohWvUNI+RpjnSyTQD+j6DPwJwXIWKEVQEtP2+/HFab0S1QSpdwbWFhyObr6
         W0nA==
X-Forwarded-Encrypted: i=1; AL+hErFgGZ8qKjMqq1LfO0zHtPX4jUC/5q7K00Wgs2wyJEIbe1gqHncbrOaKB8NzHPl0wSlbG9DSE8gu2dc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8MDZLCSk7DXR7Qp6X0brssl5C89+5W6L1qvmbXk/u+Owq+3/e
	CkoBnqtDCeXvolzX0csoPTwWrGtiQr4QGzmB4CW/b+u05yH+8zkgG8e2/qMWzQQfqRd8Pz9gveO
	vBElo/h7B4SIIs+bfMNg1TcEtZugbZAvhLcK4EdVGSg==
X-Gm-Gg: AZFdTZfDgb9O0EdvCZGO4dQghYF760IubQa9fmHja6JGJ8PI33ex9jD/CpiTSnjbkCe
	ORH0pSsjqDhdwJbkunKffUwq8hpSQG7NI53vCFk3cc+SMu2it7Zc9Uh/kxvuN0MbKRjL7LGkKwU
	AQl0LHqKA18uMF43a+TQ5pbjUZz2VFiuzQhwXa/GnzoGOWMHjhG3568AosdeJ3NzABd3xi4OKaw
	Z/Qck5+QmJu5SK1nUIiGg7SGO7qA42SN7vor4yDwQPGmGEyJVIdEzSbKV2xCENy1Jc3w6jZrA5V
	olLGC7U+e/wbtYpYrQuw4nUkOt+RJZ8+basRsQuEMvTZ2iZW+FlXXygxMQpmXdib6zXYQK2Mq0O
	AuaPwG4o4caIsxz06mcsAIn46uPK/Uzxe8l02JNmslhOyMjQgcT3erQJ3nBSFpL+GI/By2E7bas
	sIl0mY6FrZZg==
X-Received: by 2002:a05:6102:32d2:b0:7db:2cf2:cf07 with SMTP id
 ada2fe7eead31-7db4902c82amr3247063137.37.1796903402488; Thu, 10 Dec 2026
 03:50:02 -0800 (PST)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com> <axqQpqETfz0db_qO@kernel.org>
In-Reply-To: <axqQpqETfz0db_qO@kernel.org>
From: Avi Kivity <avi@scylladb.com>
Date: Thu, 10 Dec 2026 13:49:51 +0200
X-Gm-Features: Aa3M54p3KWAdgkR2CjxDFp9rvkQ5NKV9iewijG3h6_mZkTNe9TB3fgXvq2_VbnI
Message-ID: <CAF950WJk0_qx8NOVmMzcGeP9K8Rtnhw03JOg=fJqaa-G4_1Nyw@mail.gmail.com>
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

On Thu, Dec 10, 2026 at 1:44=E2=80=AFPM Mike Rapoport <rppt@kernel.org> wro=
te:
>
> Hi Avi,
>
> On Thu, Dec 10, 2026 at 12:33:56PM +0200, Avi Kivity wrote:
> > KHO requires a bunch of memory to be migrateable. This conflicts with
> > applications that preallocate and mlock the majority of system memory;
> > they may start, but any reserve they leave for the kernel will be
> > shared with this reserved movable memory, and OOM will not be far away.
> >
> > Since distributions are moving to default KHO to enabled, add a way
> > to back off without resorting to a lengthy system restart.
>
> They really shouldn't.
> Which distros do that?

Ubuntu 26.04.

>
> > Best regards,
> > --
> > Avi Kivity <avi@scylladb.com>
>
> --
> Sincerely yours,
> Mike.
