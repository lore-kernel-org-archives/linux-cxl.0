Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617786;
	b=np458DTW88l3JG8fKxNu5EQY8OvgOOXqoyN5azeCEp3EZAmI0LgycrfSoI7DM4IcGDCQ
	 nwOAca40WZx2dHrcIqjrcopk5oyhfFq1yFSCgavlYsxB8QgpxeGVSK9ocXFK/XOqpO6Ob
	 VctRQNW0YJm5AFS5c23TRSmvPyLTh0laZtGFpX0wQ4KMXPP2rLQRvs/iue1shkOHmhNtd
	 TAItaR4Q2Iqi1Yl+TXz1BgGKXtV8X7JONpaBnspIUE8H6szQEiBoVZtT3Jr+Gd6uiqn/k
	 85O/16HnwKyoRpkuE3xHhzlXmHKBHpa3kUD2Bk0aRleQXDHc9Xs8Ng3at6Gw4931WTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer;
	bh=CoRQ4VuullciaLLav9EeVkZzYcB7PEww8fetucnVYxk=;
	b=Ig/kOEFgt0+2B8LaGYy8fYilmZC1EhZkzOb0tA0I8SADAM8yQrRV0eAK0fsGleiLZkux
	 aA3t1kCmh8yrNEYxhzOPbmqAIZMs5XMgyr780yXh+En9Js43AE4lyrWzJLaFSLLW0vE8d
	 k3N/aT9Qdu2N/40byfPClxxTbjwI2DrPJ79a/Jfy3E7l9WVNtfKJzci56yetdxoA9MxpD
	 D/SXjGjWP7eDlN5qIEJGpaNEFEqw8Kwpec0u2s1BUhnx+shFxARy66oIrlXECgGa6wE2k
	 +70FMu1yhEjE1yVMlA7V7/rZ+nTlDbky//UWKQVCs++75D++DNjhHJIQn4Potjdl0zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Ac1d2foQ;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACAE2606A331
	for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 18:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACAE2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Ac1d2foQ
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-923f3cc84f5so15331306d6.2
        for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 10:16:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797617785; x=1798222585; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CoRQ4VuullciaLLav9EeVkZzYcB7PEww8fetucnVYxk=;
        b=Ac1d2foQFMprwkKxRNnkBnEgYd9VbpgNeJlNKsarpYHHP6e/R+f3/vm14dIYiew65u
         iIuf2iQ3SbMwk45I3vunmFV3T4r0kcr1qu9gYQIytV5dfwJNUQe8/Lh4n2fBoMgE8c8W
         qGL22FyX/ZNT69t/urUUd0Wr3SGGxcS5AViVChwNqZ+k5aRMvyjApvOqONtgmppioLzt
         MelLkDRwBUU881GBzmiMy+XnVjBgc5ocCkGcvSZTvIYEGJcuISg6z5IG8CMIgqnmMNzT
         FLKQTSD2INKKG5WVASBpP/f/izlu9xG6Km5+ICrl21pdAKQaTMN1nUBfvJe03AkcCTKK
         f8tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617785; x=1798222585;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CoRQ4VuullciaLLav9EeVkZzYcB7PEww8fetucnVYxk=;
        b=JRrg4OJ5+Ddeos41r2BTqBnTFD4qILmsRoSfjTRHW3nb3mEJbMDEsuAG2Oqc4b3tgi
         qRuhG4U5t9Vfi28FORYtTi/xfFIVaWq8a67qDy9M+E5OPZqHgWQoeI6oc7b2ORUD2lMs
         PJyBkmOcWUZuA77kTv8viuBYsJRJUUmAjz12LD5EKwZwgFowoTlxsKCFQCL5pey89G3s
         BR6jub5XDHTRwO7I7eBBUMNvuxV1M3Kf6kXOMIR6XOZyMGu1hKbTrTw5OpNm4RHOJe9v
         hSKdlKDAYNcsuDpBI0KCCIu65COjt/GAU3KwTsPAN3ePH9F0BBTe25s578wrMbWro3k6
         Vl+g==
X-Gm-Message-State: AB4q+uHDPUGnJhODB071vwRWIi+hBpDascp3pIl2FkeOz0LKz/90c8Wi
	6kCiPfKk8ePw5lcgpawiyB/e1JAHjSwwoypyTIMESPtOcUmx38yFBuWcq6Edl5aZhRs=
X-Gm-Gg: AZFdTZelh8KP9WLfjN40IbLEpC7BlCdH82+YcnzWR/zhFle2aROU0Q1vwKQWdv7WGwZ
	AsNGXNeQyv/3+1xbBQw1Zq0zU0NojP4+3gHkkrEPvFnov0DLCkfoUSaXjHE/QCj/r1zOA26x31L
	Vu5ZV3zWUGinixCauiFSM7U/pOaWLh//uldtwBLJk1t+/fp/BIB7jPLbvaKddGPlCQ80j/O+o/j
	o8bErHuluhGA3HrXAGJ+N3dHFIJ9Ee4U0VtVwOIwXJ+tJXMT3S35f1xoQf4GhTiAZMnzQOsZ6sb
	8djlhfsEXwBsAngmqzvIh1/rLox6Ty6JXtnknV0RL8Hqg3vUiNt0XYy8A5A40t56J6b/WKcgqUm
	BaneZaz2/8SaSyfFdiSIcgN/tElNC7gYCePubwiuAjvApMLZHt1ORoQoOWcz8MESq20aLs9cNZE
	8+/yvh58qdzQJKDXjsKjnoPNOJj/xJX/W4F9cJK6b1c8XVfLyGIZeNRgqtmOTeT9RL9cJJDxUR5
	d0TDgmp8uxAB/G2fgz63Bxzl+H/1k9sAyPKTXBn4EZATqsJ84bhe6evTXtFAceooPYz+alpwYv2
	RrifbNzQrEn2Rg8OasY66oVX9Xv/IF/+kQCSRkXtx9+TchXPSK9sdjdXS+0pvWWdhHky/S0TF3n
	/p6YLDIV5xvSrJ1Dn5dqCxsQ/xPk=
X-Received: by 2002:ad4:5d46:0:b0:91e:8160:55b3 with SMTP id 6a1803df08f44-924533a7687mr122732976d6.53.1797617784622;
        Fri, 18 Dec 2026 10:16:24 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d3fafsm75950126d6.13.2026.12.18.10.16.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:16:24 -0800 (PST)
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
Subject: Re: [RFC PATCH 04/14] cxl/cram: use credits for private-node
 demotion admission
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Arun George <arun.george@samsung.com>
Cc: linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net, 
 jic23@kernel.org, dave@stgolabs.net, david@kernel.org, ljs@kernel.org, 
 arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com, 
 Vikash Kumar <vikash.k5@samsung.com>
In-Reply-To: <20261217175353.3734845-5-arun.george@samsung.com>
References: <20261217175353.3734845-1-arun.george@samsung.com>
 <CGME20261217100654epcas5p4671349c352cc2d1a14af755f04e2c595@epcas5p4.samsung.com>
 <20261217175353.3734845-5-arun.george@samsung.com>
Date: Fri, 18 Dec 2026 13:16:23 -0500
Message-Id: <179761778368.3888756.9272634709427174252.b4-reply@b4>
X-Mailer: b4 0.17-dev

> diff --git a/include/linux/node_private.h b/include/linux/node_private.h
> index 6f568bc0d46c..3b7b127fb27f 100644
> --- a/include/linux/node_private.h
> +++ b/include/linux/node_private.h
> @@ -6,6 +6,8 @@
>  #include <linux/nodemask.h>
>  
>  struct page;
> +struct list_head;
> +struct pglist_data;
>  
>  /*
>   * Per-node service opt-ins (node_private.caps).  A private node is isolated
> @@ -29,10 +31,17 @@ struct page;
>   * @owner: Opaque driver identifier
>   * @caps: NODE_PRIVATE_CAP_* service opt-ins for the node (zero by default;
>   *	  individual capabilities are defined and consumed by later changes)
> + * @allow_placement: optional batch admission for demotion
> + * @placement_done: optional completion hook for @allow_placement
>   */
>  struct node_private {
>  	void *owner;
>  	unsigned long caps;
> +	unsigned long (*allow_placement)(struct node_private *np,
> +					 unsigned long nr_pages);
> +	void (*placement_done)(struct node_private *np,
> +			       unsigned long nr_granted,
> +			       unsigned long nr_succeeded);
>  };

This hasn't been talked about more openly because feedback on the main
private nodes series has been limited to conceptual feedback rather
than specific feedback - callbacks on the pgdat / node_private struct
are not viable.

They create a massive driver lifetime issue for the entire system since
anything can touch pgdat.  They are potentially viable inside mm/cram.c
node-local context because it keeps what can access the callbacks
hyper-localized to just the compressed ram service.

One of the goals with the private node series in general has been to
aggressively limit the sprawl of warts like we've seen with ZONE_DEVICE
and these kinds of callbacks do not help.

Again something more to discuss in the new year.

If you want a more explicit example - see `struct cram_ops` in 
include/linux/cram.h here:

https://github.com/gourryinverse/linux/commit/caa42061601a1b867acfeb2aaa83f5f33bf90810#diff-972903af917c3adf2994ebe1f661504de6c8be852bccc2d1f4d98cb2b7962614R22

-- 
Gregory Price (Meta) <gourry@gourry.net>
