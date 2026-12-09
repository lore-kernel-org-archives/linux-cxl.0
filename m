Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856428;
	b=u8zWaVdYgwzUp2D2lGBa5mv4x6VmVZ+9+JIXhNSsKqE0yZHOWWMdH/I0MLNw/StBtpxf
	 jwSVRXOkt/3fms4PrWf4QlrNNMr9swebowT/yc9Jkcf7nW+yK+7QxDc16TlDD8u4Geodr
	 VJXTEcNB+YtmoHlTTJhyi4GuNQby78ztnvVLboRpP51wONbggDyvI8UHSrLU/FCroRte6
	 4Hn/RpgVE7uOI6diYEZsO227xOJZdte+K8S4W76pB7LCd+bfdWIY7Qm8rYQ0lGrZfSSem
	 YeRwfgIPjAv2eHRmG7BkB0AME4HppEEkrTQgzQgdDWvxwYf+i/XSJ5cYpPSzWaB7asg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=AVXrm4BYHmPCTtgAc5gH9M8i3tyzjYHXrOXXUlN0rGg=;
	b=yAlqjbF+orVi8vXx7hcQt3AqYWpj9pIMxuQDNDHEZsS/tSK8EW928xqam1d6LZGwme3W
	 oQFlKG4jFZWTaq1bEI6rwmaPw+w84smajkZFjSrChGHs+EqmNKO8+jTyMSHDn7SQ4COiU
	 ilWI+SoXnZ4WSv63YLtLU1VOFfIpCkipScO3Otyxuq/976Y01hWze6fh/8U5RnKIT3JJJ
	 c0WTPMUjk6xfILCzDNVEpbSvjfS8O9LngVTZQdGJMGjkKDC7cxVQ7iswlCA/ajtnF8JwD
	 A/UrTC3fm+uGjK+9OXGRd9isv7taFFV45hP4TA2N6cj+cVEUOVyqM7VTs0ixtYzDuug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Z0tzoelh;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D76CF606A31A
	for <linux-cxl@vger.kernel.org>; Wed,  9 Dec 2026 22:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D76CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Z0tzoelh
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-9215934a14cso214706d6.0
        for <linux-cxl@vger.kernel.org>; Wed, 09 Dec 2026 14:47:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796856427; x=1797461227; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AVXrm4BYHmPCTtgAc5gH9M8i3tyzjYHXrOXXUlN0rGg=;
        b=Z0tzoelhzeem6VNhaEbz7xlG1aM9kNtsJephgR4vcRXgrh4h7+SBmQh3lEYKGuw5Xc
         e7tPn0+Zh/jndS2L6fKO9IcTGj6kpXr13Vfi09TSPCKHCbPlItenXM/4kNpcx6A30aSN
         WoIk2UD3M8p40LbZsBEu1QX/pJL/UGrLWKOWMJrR3JDTpQEKOxVSCOTdcrLI6PvfCvzF
         3oYDwVnXX2hniM7HEXKEOaC4gnWlzEQBGqffEKwQk5f+p8GuUD1eUf4KO4UNAZNmQ6cC
         EKf3OjEkbkspVXGHVNgPlazQ54jn50CBcP8SENG89LcfN6MM7quRtG4Z9ohOweUYVF+f
         o7Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856427; x=1797461227;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AVXrm4BYHmPCTtgAc5gH9M8i3tyzjYHXrOXXUlN0rGg=;
        b=AHteqNoTCJ46vYVw6V29HZ72XTieC3DzH5IRlsw9NoSCEkGStSuckMas/jYWIQPs7g
         P0dw/sA1yGxowhYAN6r8HxzgeFl/JxgwOlopP0llghv5b1KPiz53NDAOa6aC4kEcp0LV
         bYkhaG9ukPggxUA4v8vtbnuxV9JJWU35fGoDQeZTI8lxAKh4l9lFbmRf9xT3X/tjv9Gl
         ztZwdiQDmuIL3CtFvJLh7xw9AGpk1SpMzFsMdH1l1eN0bBN4EbiOR/ZRMeNKBV2pniE2
         53b85dOC0xjAh6O3dd9xeFJ1d4Z/VLKQHW0avkRDnPE6hVyyxDtJ25Xmjx2ekDD+4a5U
         rbXA==
X-Forwarded-Encrypted: i=1; AL+hErE9j2YUjFPoCxVghU93yAmNDyuRP1nuJq7/MjXJX65fgJWYA1kfo5kKBqPoi7I5tj5JDQT5Q34Vmgk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0BtvJpxeM9kXITC/bjPljBmw5hYTYnNsni7b1CbZYEtwqlURw
	XnPEKbVYeGWj8BMwpVzaxtMmI70rqWeAfsEpZ0iuoaAGAvc2/s0SOTXdNHG42pYxShI=
X-Gm-Gg: AZFdTZe3gzGpoV2+zK7NL7By8XN7BYDd905ILt1RfB9H9bzU0bdYVgBxjf3wf2No5fG
	ogs0qgJPuQ4a7HqPq585vpXEb9ELfmjI3etyJQ/Pvfe5gzpfOSdKFNs0hS2CIxvcU7GWdIA3A8S
	lYFFDLHBnw9ZCYN+jiPXdTy0hDYPm4W4GEg9FAcI84UKyRc58ExJRpuS1PYbABUdYQ+7UpE7VRE
	YEGtyfhr4CtTYv9Kda1ri5M3xNwCSKtKwQpJEXLUHhujs6VP0qEaeP/USf+oabXpQbjBNcTPOcP
	MV2qYUD1fas8YH5+mcsi7BG9+oxUKP67He4O7PNxG1y+DICA4FfjcacOilZ+SLdOSqBr0yrfWdF
	tGH/m4aHVy7B/zuCtVgmpXacfY4peJmbEyDe06K/6ty9UeIaxF2QzLqHal27BAC5RYuyZ0vr0bV
	sje4L5jdG51kJ7zCOwlvySlVRyPVVA9ZMSkE/atiFdmGpFFXylZMAvOdnD3HpTkKyNXdDz7F/je
	NfGWsgFMb3x/v2JFMXIrnk772EDnCfGfMFQb4xbejnooIY4XaUj/7mgQZUhXQVLkhIdnzZqeJjt
	fAxUg06JiBB1zwaJs0L/uM/hFodzlE3U0dzTti4QNkHYpY8SC3zOY2RY0CzpdTUtF0Io3XqUJRc
	/SQPpqiA=
X-Received: by 2002:a05:6214:e85:b0:91e:b488:5e30 with SMTP id 6a1803df08f44-923c372c17bmr65199096d6.58.1796856426858;
        Wed, 09 Dec 2026 14:47:06 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c30284e0sm28358026d6.2.2026.12.09.14.47.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:47:06 -0800 (PST)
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
Subject: Re: [PATCH 4/4] mm/memremap: call set_page_refcounted() after
 preparing the new page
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
 linux-cxl@vger.kernel.org
In-Reply-To: <20261209-set_page_refcounted-v1-4-9608eebc4f7d@kernel.org>
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
 <20261209-set_page_refcounted-v1-4-9608eebc4f7d@kernel.org>
Date: Wed, 09 Dec 2026 17:47:05 -0500
Message-Id: <179685642577.3270528.12627206932626352559.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-09 21:20 +0100, David Hildenbrand (Arm) wrote:
> Let's just be consistent and prepare the pages before exposing them
> to speculative refcount users like GUP-fast. Nothing should be
> broken right now, so this is not a fix.
> 
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

