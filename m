Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870216;
	b=Oh/pUuX8lDAQmCwiV44mW3XuH0yFD4tX1rBprTqBgsq5LZ0Y1q/AeRgKhoHrRllc3O95
	 8viEMc0ErsEPVNHVfm+PRWOaWVhL4Tn0SqR+235di8GsVjy3xjwm3L9yYwsZOL+Sy5kgV
	 5brvvuFDcdTSMIU/rI80Ue483ycyjffmvfUsVIACtu4Vqwzd5hc8cEuvpVe8yJZAteiCR
	 gcWmcoTz2Sz7c564xX9CwDO5jibiLTw5uvLFA3R6oiMYf10AFa/Q0NFGVJe6qiRyBWBWu
	 ia0iVZ2Ghx0jw6DCGNMrW7g8oKU97mPVBKZaQHL6EF81t0W6cbPrlHaYoWSQMpWPRJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=tEzMgrRd3lIxqGd+AlC0P6xbCwydBeUqFUuuybDcViA=;
	b=qJzfAY/qeZeZt34ZcvN2FESLugp/Mf0temcZXhPsbB1+KRQPLHytygaTWXyBn0FpYqWj
	 ivmV0sr5mCh4cQQNT9K4UuwLIHy+V+6gmeZHJqau3uiJPQ1ilbimbi8nELvnB9YeYI9K2
	 w/CKv2iy1f6ZypWpFee/bNLXxi63pJq3IqSu36CUv9Ly+zEJrnZ9kmAr/JOTuqE16p4bw
	 Di1BoSr5iWKN63zk9s+kCYT6C3A0IUntaWymwrLL41MkfrcbKibcBNHlNpbQbYIFMYTuS
	 hBcWTGN4gpaJD+bbIzOyUgDivuIcElAIyMSdBTHiEn5FoB73aIoZLGciqxIQpvibLnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WCApAAI0;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A497606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 10 Dec 2026 02:36:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A497606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WCApAAI0
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b6fc6923f7so22024617b3.3
        for <linux-cxl@vger.kernel.org>; Wed, 09 Dec 2026 18:36:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796870215; x=1797475015; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tEzMgrRd3lIxqGd+AlC0P6xbCwydBeUqFUuuybDcViA=;
        b=WCApAAI0tM1k6r88J5YDo7QvpguJyp2Eirls9qi9h4+NA1zOIHL65COwvVU9NIibNL
         Ufb7okqeCWK3m79I904CtvDSc7LN5nB8m6jB+b0sR1qjIheCipOXgH7dvMq6xbznXpU4
         VHbpXYAMqbjLx0btO61c68IsZ0HDwyqlqlJLU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796870215; x=1797475015;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tEzMgrRd3lIxqGd+AlC0P6xbCwydBeUqFUuuybDcViA=;
        b=s9/V+z4hZ3cDpXW6GUYOI4EVtBITrAPfbOsgiZG0KmP7cIvwI1R0BcCQfLoBMjnY98
         sD5Dao7Yvm93dnZEsyFltBqtyiRN2fB0GTGtaX3ZBcs0q4FTLXLeciWCkrsXcb+MKBkA
         tl9yHNB3FrMjt7yw3ERPvhPPeUgeTVWxhtuX/OPGLlNiFGLIeixVb+3Wha+tdqBz0B9A
         CGo1Ih8nEe9fsPCC13GLU9Cxi+nxtnoQqTGZ4O5cI/SNXNYcByU5pfrB2iKgRoE2iZ7J
         wGd2RZqSwVRFKHdsY3F669DjMyk9CrnAGxpiLSQfl8iKTAh63q/fS5Ci9hWuEbMsj0DE
         sfTg==
X-Forwarded-Encrypted: i=1; AL+hErGc6F4UyV6IyClTXEDmxf9YMa2ahJF162cCjV5QsABR1wMWHvOOOjbvvJ89ENAPsLrOnfEYv07rtVE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9lwVSIrhQPRuYluG8NNIGcL25xEYrzR/SAQ1soeVT8D2M4RRTj
	0HzI2CIVLnSs0IBaTmzX90JgQVHUN0wDJtEUq5rNoVZLlS5FpMjLfJ79qUOX+M/O0ls=
X-Gm-Gg: AZFdTZeZ9POEnpxLPgEhGKrqMEChzccnetRAF0L9wabwXHO+dpl2Lf9oKcxHccQj/iQ
	5mGl6yMEI29GmHLdHX7TbyvefoktiC5ymbAwP+vkXoniwQORO+teFf6piWr8Lu5Uhg6DK6Tb8BR
	vsaD5HLCTyI4gCvb/hNYAUEkFuN1x3hsXW2O4WjH/svae2lgK/1xJmaB7MzZpCZI+v47daceyDc
	v+gbqhcqzREu128sNNcVVsgvgMBcaZVNMeydZyUlJ/Nl5VC+55rB9dqtri+g9AHz0R2OERxGRem
	mukBoG933035ZHs+1bMi98RW72DHIP1I+/I6Ke9Cg4al9M9H4vNlhxKmy7a5i7N8VSfPBz9lBmI
	GaoGyTSRM9/j6ksXIj3/lnRXhx5kGa8Qfl7ZL6K5vBX3BGx71eIIhRmZvk2RzTY+vWTHNlIMr2t
	QpKJocTDRua5nMx5Wyea2x+IudMqz1xkOfAe4i2uCyJjW8eS/OLsCoqJajTK7oZHEIp7q0ZAHVa
	2y8MIgzs4aGcn7Q4y1QZZ8Ci9x9rrWwObnvmaz4oPTjWQM7x9Kdu8tG4WNGNKVFE1wDsrlvKnc1
	picY6rjR76IUlntR3AtwLu74Z/VLcWCzK2X7O+QY8+1BXp1+NY9fe5YfNV4ozSqZ0cDADFmbgaB
	PmzTaJWNomP2IsMVoOyfJeKIsDEzyD3FysQQR7Ww6k86vcuc8UO4/IcHcrQl7IqmwUNmaIbmiuX
	q/fnu7R/P4vj1SwxIegxqc9+Fa8VzGnw7tTaIAJAPCkE0I3ipmkQSVURCoZqpztLhouEF0yKRYo
	IpK5yUPa3Mfs38yzes=
X-Received: by 2002:a05:690c:92:b0:8b4:f787:a127 with SMTP id 00721157ae682-8b735bacbecmr22805297b3.69.1796870215534;
        Wed, 09 Dec 2026 18:36:55 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366ea58asm18644637b3.37.2026.12.09.18.36.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:36:54 -0800 (PST)
Date: Wed, 09 Dec 2026 21:36:52 -0500
From: Chris Down <chris@chrisdown.name>
To: Avi Kivity <avi@lists.scylladb.com>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org,
 Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, David Hildenbrand <david@kernel.org>,
 Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 Avi Kivity <avi@scylladb.com>
Subject: Re: [PATCH v2 2/2] kho: allow disabling KHO at runtime
In-Reply-To: <20261207-kho-runtime-disable-v2-2-6cd810c34767@scylladb.com>
References: <20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com>
 <20261207-kho-runtime-disable-v2-2-6cd810c34767@scylladb.com>
Message-ID: <axoQRC56lORtFIO3@chrisdown.name>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Avi,

This doesn't apply to the liveupdate tree, since 19640f652acd ("kho: use
acronym for KHO .c files") renamed kexec_handover.c to kho_core.c there.
Could you rebase for v3?

Avi Kivity writes:
>+	for (i = 0; i < cnt; i++) {
>+		unsigned long start = PHYS_PFN(kho_bootmem[i].addr);
>+		unsigned long end = start + PHYS_PFN(kho_bootmem[i].size);
>+
>+		release_cma_pageblocks(start, end);
>+	}

13bc8f5913b1 ("kho: count bootmem in CmaTotal") in that tree adds bootmem
to totalcma_pages, so this needs to take it back out.

>+	if (is_kho_boot()) {
>+		err = -EOPNOTSUPP;
>+		goto out_unlock;
>+	}

While KHO is on, kho_fill_kimage() gives every kexec_file_load() image
the KHO FDT, and kexec-tools uses kexec_file_load() by default. So after
any kexec reboot, this always fails.

d5c7c18635fc ("kho: count bootmem in zoneinfo's cma after a KHO kexec")
already fixes the zone->cma_pages part. It looks like skipping the chunks
that intersect a CMA area would cover the rest, no?

Thanks,

Chris
