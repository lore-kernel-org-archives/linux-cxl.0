Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856163;
	b=auSqS7833EA3a4d287gQMVk9dx5LVyMvpyOgZrae67Ipm9SG3y6Cd9FdcYOmIGpcx1Np
	 9J9rFkIH4/LGVFLkWMQpzTK/jtQQgF3L30jFiPw8Pa2+YNt6Oz39y2Aca9if3p2wVTtx4
	 gyB8K0OVL2n/yEaytTyfU43H1LWVFS9trpe/M72s3biCTzosRHL5epNoHjbAi6avoI899
	 vXVy0EYAFehAc8O9oCXf5EXg9YlVDjUoyPDRXT0dwuc7wLNeaKPUt5DDXRpyf95izxO7X
	 Nm/IK/TW7f4ybArvYMMsh/vt0R4F0Oi+dUZ2SWiyDO27myRrGxQKN3dfDWj9lXpJZug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=0V0oLwX/J5Qi7WvtkKW5XZqZupiaI3cHxUJRQt1ORMg=;
	b=rluYVFHj0QiHn/9B5NyGWoKvZMvrih6rGSm1F0kZZjTPO4EI6+cgpYeL2RoyvIJUHTMs
	 syUf/s2UkWHiJmK0Y6TBBkzUcQAP8I7zpDgdXcU4KKMRwwEO+uPbSztaYrnqejmo1eBvh
	 NK2fLW67gaoYwyBSaw3B2hyTWcnLYzOBRyq+oOiAbrw+Z1xoyKwgMah32O47QBuuBH310
	 jt3ZtS/doi6KqNDNiGTKXxD0qnBuRZqiKQEUiqiRnwnYUMoKrhvS8+kBz/zCAJyuWNT1v
	 K8Qq6Mg4rXekIUCnuMxgRk8/aBAjda7UvvGuUBrw6NN1ruVno+YEO6zQsXQK9Rm40jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=KH9HsNiB;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1386606A31D
	for <linux-cxl@vger.kernel.org>; Wed,  9 Dec 2026 22:42:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1386606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=KH9HsNiB
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55e0e8bdd43so9185021cf.0
        for <linux-cxl@vger.kernel.org>; Wed, 09 Dec 2026 14:42:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796856161; x=1797460961; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0V0oLwX/J5Qi7WvtkKW5XZqZupiaI3cHxUJRQt1ORMg=;
        b=KH9HsNiBvXmyeCufMbgNjcPQOPsITTPbakcrpNynfgjUJFDrSpkd15bxlOjvecqwSW
         37MYeacNL2yZMCLv+f9Qy7wPcKBQOlRpV2fDBQTDsgLnVuNM+1GhCPTPpyQdT4hodq3s
         /UToRrrm/QWSxd6a6xKQul3lVHOdKpXaNmQYo8TiWoHrnDF4JnP7gnwwUfppetYgPakQ
         UTNUZNFRrmdMPGQlWaALjZbDBaKL0iFOaYPDd9c8E657Em6GXccgxNgJ6YbcIPd3VRwa
         qC5+oLRG+rQYDFpeXBAK93D0jPKtQY4lDnEwU8ffRslV8XFcGWalcPRilIzFN5bu4deD
         hKKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856161; x=1797460961;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0V0oLwX/J5Qi7WvtkKW5XZqZupiaI3cHxUJRQt1ORMg=;
        b=wO0SJdGKWUzvPOA7HsQvAhmaycScnvgp0M3upgeUrlGU5Sagyd/2te5sfS8a/dfu/3
         /0zq8zBT/Anm0WbeciztCKudqASrEuiwyNI7WCCh1AP5RuohsATcPKPGcZtAvzoqfdSz
         FO+IBNMwQON7z47XqNaKt2g53hof9dMpHuwQgTUVhD8wAJ3bhpJe2UL4gO90TLRcLBVc
         UPGdSa/2zYpPMXiLU0wgtNrSZgOQkGhTwsYcegRPYIZr1BxkmufOlpZExTXu67JqBUUn
         S27yWbOAlZtKmho6IlTcx6fOCWvijKVTaqNEww+C1Lo2Cvtut04a6gqeh4v+tdohNV+Z
         q6eA==
X-Forwarded-Encrypted: i=1; AL+hErGlAC16ZU5oOrVkEodt+OK1rsiOCEjJ6kmOsQagvCXX+PfOQUd8EMv2q4yWcZkAII6aOz4fMb4rCvs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BDJot9mAoz3J96fZtUdRKEqHVfZ84xCEyxyJVOKPIMQqhoJ+O
	ENat4imP/P4iBfTWhVxK4uP59fuR2jHtx6Ilx1o0lzLXrqL04XwtITwQYE17U9RkOm8=
X-Gm-Gg: AZFdTZfNhSGw7xRWs1aHyQgPv+d6XaSERkFqz4SmhCAnwIqx8wFpeFy/l1IRwkfe2GF
	z8P7gqJ931kYSsdHny+gCVFXd4uqRjqwQKJgkbl697/k8Ab7Oh3h79nDMzT8ytBJlS4oM9aIsz3
	okjDj+/sMdJpoo9Ot2rAIzXEtkAR1IC92A7jtrnHXzkJJdqPJkpzdgQHmtlZyUluwXNYLkeaASe
	DFoOIYWcV9iuiJRoiLNNl21Fep85NndYFTzWCwn103oOG4WeD5yaMg60+KFcEfGmSDMeBtjtHiV
	Ol66tCZ5U/biVxezfvDost2v0SrXFBy8oz4nuVg8GosSDHu5f8fU24306CoWEIHZCy3KVIeN5/e
	uw5V0R0t/RRxzALeUAO5ApLW3vUrVthDVPmr1G1oMMYIFU/UBI1Fvpy6wE0VYaHzjjz2KmQlZ1g
	J8u7UVJK+qQMk7f+m45b2rkNCY1b6iaHR7QwR6aQa2zrYcHLfCmuGcs6x+Iy6bVAnK2e0TEdUn6
	gDQBqfLaEYxTnNETuQJreTJc1iWihCzKgLA7eY3bCW6uPFsBiFuHDS7KrCnTwzlfnchCHPiBr/z
	I5ttYqfDL6G/HjHgJRl5cQANFpG6HE4RLlQFUbiokGfS5FhQeJWEd7wpXA4+SxKmbHhRLijAFIn
	hAMcrnlE=
X-Received: by 2002:a05:622a:54c:b0:533:a4a:8826 with SMTP id d75a77b69052e-55e7d9bbb26mr65132281cf.19.1796856161296;
        Wed, 09 Dec 2026 14:42:41 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c43b6a0sm31774241cf.11.2026.12.09.14.42.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:42:41 -0800 (PST)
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
Subject: Re: [PATCH 1/4] mm: use release semantics in set_page_refcounted()
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Jan Kara <jack@suse.cz>, Kiryl Shutsemau <kas@kernel.org>, 
 John Hubbard <jhubbard@nvidia.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261209-set_page_refcounted-v1-1-9608eebc4f7d@kernel.org>
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
 <20261209-set_page_refcounted-v1-1-9608eebc4f7d@kernel.org>
Date: Wed, 09 Dec 2026 17:42:40 -0500
Message-Id: <179685616000.3270528.1659341105356365844.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-09 21:20 +0100, David Hildenbrand (Arm) wrote:
> When we hand out a refcounted page from the page allocator, we can get
> speculative references as soon as we set the refcount to 1
> ("unfrozen").
> 
> Users like GUP-fast expect the page to be fully initialized at that
> point. For example, they assume that a compound page is fully
> set up (especially _pincount initialized and can be modified).
> 
> However, set_page_refcounted() uses a plain atomic_set(). Consequently,
> on weakly-ordered architectures, we can get a speculative reference on
> a page before initialization finished; for example, GUP-fast can then
> corrupt the _pincount, or leak references on large folios.
> 
> Let's fix it by using page_ref_unfreeze(), which uses atomic_set_release(),
> just like we do when unfreezing frozen folios.
> 
> We'll now trigger the page_ref_unfreeze tracepoint instead of the
> page_ref_set tracepoint.
> 
> The release is free on x86 and costs a store-release instead of a plain
> store on arm64. Even when setting the refcount of many pages, for example,
> in alloc_contig_range(), this should not be relevant. If it ever is, we
> can optimize in set_pages_refcounted().
> 
> This has low urgency, as the race window is tiny. CC stable, as hitting
> it is rather unpleasant.
> 
> Before commit ee66e9c34fd3a ("mm/page_alloc: move set_page_refcounted()
> to callers of prep_new_page()"), the page allocator set the refcount even
> before prep_compound_page(), so kernels without that commit require a
> different fix.
> 
> Fixes: 47e29d32afba ("mm/gup: page->hpage_pinned_refcount: exact pin counts for huge pages")
> Cc: stable@vger.kernel.org # v6.14+
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Could not reproduce directly, but did confirm by inspection

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

