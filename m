Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443820;
	b=vdOeksg3dAzm11ZBHgDOCGBkGXDsYj4jX4IM8pVNjaMvZSvJmjRP/uvvfGnG4kr9m4w1
	 30VT01ipMdlMYTRRMpF0UpRHz5ix5CY39/061aao+EtzVpNEKUjsH3COSXqWxX43BgUXh
	 Y/bX7k95tjLOojr2sPMedSbbdJf+DMbZAaAa+8+9BEKs6C86Qdv2Lsh7QQaiB9AqS1e9m
	 vToJyXcpCdUEoNaSkZz63ZsuItW77hRkYGLiI5o3fXlPIYyQRROUrObohZS5kAq8vha3k
	 V/betpLsOg1x5zx98HL9AvLRttzfY28Sul1DZSOkhWGnKfg58r6qse1CZkMeDJAi7bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=qNVv/a63yi/WXhtPAG1r6NdSGb/x/Bsf7kNTlbn2DF4=;
	b=nynl1Y/AK+LN4sV5RVZkpyYFwNfVS40nwRGzlkf+/Kyknc/2a5b2QJ65XIh/a/Eg6EDg
	 Mh3gt4aBW4PY6U7lk/KN/KX2m6S5sAVQ1c4Tl/QySX2euDPufZuIoYVbUtJUu+zFSDKMQ
	 MiXPauUvpjdmQbaie8HJEIIcFDIc0qmTF9YSxW9sQSv9WaVTathpTjwHop9/XyJUvjlfO
	 Nqw4sLtEZbeCFO3tL9yDqslSWrp0cmVla77dnXlFe1ckTg3hqg7wC6bnuLnWx4RpmvCKO
	 dE+fAFK2StfynUd4mW/TVmmgglVGR0pNzSObLnU1BhIad/9pxwMUkJskRt4VW/a1YyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=u90+xmNX;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9845A606A339
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 17:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9845A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=u90+xmNX
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-930c0f9c1b1so245883485a.1
        for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 09:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797443817; x=1798048617; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qNVv/a63yi/WXhtPAG1r6NdSGb/x/Bsf7kNTlbn2DF4=;
        b=u90+xmNX52R6I4LS6FNsF+DPVPkqk5d5N/coEWQzJOF57rHV4Ip9fTFZ7cRWp3C+FG
         kTe9OT9J8bFCRN37z673ybJrJBFbnhnQ4hC9oKG6cL5arpsIsrW+9INMJtx0bq/xEJJ1
         oxMJtE8V+QLm2k6KVUuo5sk3HByO2JgrHK4PrUhfVxBESJu/81H1U87jLqWuKPUFj09f
         f7BDkGDl1UupdG0Ac+FqCk5Hc88rrLD0deconjlWhsUUmDIyY6lb6iNRgRfP2UJ8I9wT
         4Ptk459qAsaTSxDIRs+EFwvJinXt0lhU0GVXfO10d+sMkZvIGEaMRryslS0qq7TEmC75
         q5vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443817; x=1798048617;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qNVv/a63yi/WXhtPAG1r6NdSGb/x/Bsf7kNTlbn2DF4=;
        b=sLeGqDqvP0AU26olkUM2HJPOffACv9AmHNMnrrFZowiCcFSa4Q+Z/922mRwDZGWgGD
         fAVqC1Wr3HSFcDGlPyngW7DxzHqCzDSTVIgdpwSrdWmxl3i0gl0hAzzQpQVciRq4AdSu
         PYRFe3IohMz9P1D4M1I9Nf0tDMp13epejcKrLV1n6JjWNoZMqDedM73mTyI3c7lT1lu3
         jp4j+1eV9l9CHaDgxxbkJHIbR80GJrCiRVcqlLSWcRrp33jjCupjavAi/ddCds2kjLnp
         OCOyOsci9kgyhigwyCowfhef/WCXoK5UsOMWXn0tZ9e1WG3596XWvSEWr/edChjs3lFM
         uHLQ==
X-Forwarded-Encrypted: i=1; AL+hErGvJ0OVe+mgTigBaqlsy9EFjNufbctNHcgltYD8Hk5+X837xNSP9olYRScdtJusUsluTOSi+z+zW+4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPUolhae6gDR9UjxmGpQgO8ZaI8nFAu+D0GAxJBYbZchJMR4HI
	Qk0FMV0od6KClLPCS7uzwML9bTZTdjC8kSq3bYi/vjFjcYS9XhWq8QlnMkZV8oP+x9I=
X-Gm-Gg: AZFdTZcVjR6+92cJww4RjdU7OCZR/YOScSBO5DCa5ZuivHDm2xknVOnf0gnz8JOB3iW
	EwUDC5sTGHCcGKt+93tD6K3UOn9J/efmqdtu9WhhCCmWW7IvFiajymhbB3w0ft31d8iekVZ9RnK
	LIlE6ZUyxV9p9ToByjd1SsRq2lfv4V9Btw5usvg/bAGlLt7Z89lCnDpAcomyc9jn0/IEs/R3hZb
	tmxo7I8BpFI2r8trG81/QcVDhzpCaNvE5HaQ2gxYTIiIEQ+NkxuLxRZid2RJ7v9TxoWaQnXMtM+
	doogYgZ6nEpAy3nLInqF+wZWjR6hn6fp8UEg/0yvmcOZ+ynl6Zf511hr9yItduHKYMDoH7R6YqB
	6Nmr6rSMq9elFWbgs6tMvXvDmbP5LwL+tjcKCl75YkylSyOtpOKVWuxILyn2v2J+qctSutzVTL6
	KpZ1s292BRGDsT8CnPucol3cG5K4O9O2gN/M/MNmGJCEXEdfepjuzrzs6fF+fyPmYuH3J096x9a
	wHO4Vl0SUKlQpgLBpoBaTAkEMOxw4VozibuTQRcWn+dL/6gAPwOiHfl+Vq5WutJh7BPrDXCQsoq
	Q3BpqxBxI0VBAwH9EVF7wJsomFF7eas5s3urFFNWq42heaLqnj2Ec5ZnGKfPda2hS6LuQyXSgsP
	8mKKgA6j9bu9tS3G7sqCUqJzJNG4=
X-Received: by 2002:a05:620a:408c:b0:94b:5b51:c346 with SMTP id af79cd13be357-94d487a122cmr652929985a.24.1797443817397;
        Wed, 16 Dec 2026 09:56:57 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f174353sm226176385a.41.2026.12.16.09.56.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:56:56 -0800 (PST)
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
Subject: Re: [RFC PATCH 1/2] mm/migrate: allow migration target allocation
 to be capped at a zone
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Georgi Djakov <georgi.djakov@oss.qualcomm.com>
Cc: sj@kernel.org, akpm@linux-foundation.org, damon@lists.linux.dev, 
 linux-mm@kvack.org, david@kernel.org, jgg@ziepe.ca, jhubbard@nvidia.com, 
 peterx@redhat.com, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, 
 mhocko@suse.com, tatashin@kernel.org, pratyush@kernel.org, 
 linmiaohe@huawei.com, nao.horiguchi@gmail.com, osalvador@suse.de, 
 gourry@gourry.net, ziy@nvidia.com, joshua.hahnjy@gmail.com, 
 rakie.kim@sk.com, ying.huang@linux.alibaba.com, matthew.brost@intel.com, 
 byungchul@sk.com, apopple@nvidia.com, hannes@cmpxchg.org, surenb@google.com, 
 brendan.jackman@linux.dev, harry@kernel.org, kasong@tencent.com, 
 baohua@kernel.org, qi.zheng@linux.dev, shakeel.butt@linux.dev, 
 axelrasmussen@google.com, yuanchu@google.com, weixugc@google.com, 
 baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, 
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-cxl@vger.kernel.org, sudaraja@quicinc.com, sukadev@quicinc.com, 
 pdaly@quicinc.com, obabatun@quicinc.com, djakov@kernel.org
In-Reply-To: <20261215113757.1239042-2-georgi.djakov@oss.qualcomm.com>
References: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
 <20261215113757.1239042-2-georgi.djakov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:56:55 -0500
Message-Id: <179744381594.1830275.737200575510357968.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-15 03:37 -0800, Georgi Djakov wrote:
> diff --git a/mm/migrate.c b/mm/migrate.c
> index ba7732389a84..64f515bcc00c 100644
> --- a/mm/migrate.c
> +++ b/mm/migrate.c
> @@ -2336,9 +2336,35 @@ struct folio *alloc_migration_target(struct folio *src, unsigned long private)
>  		gfp_mask |= GFP_TRANSHUGE;
>  		order = folio_order(src);
>  	}
> -	zidx = folio_zonenum(src);
> -	if (is_highmem_idx(zidx) || zidx == ZONE_MOVABLE)
> -		gfp_mask |= __GFP_HIGHMEM;
> +
> +	if (mtc->zone_idx != MTC_NO_ZONE_CONSTRAINT) {
> +		/*
> +		 * The caller requested a specific destination zone ceiling.
> +		 * Reselect the gfp zone bits so that gfp_zone() yields that
> +		 * zone; the allocator still falls back to lower zones if the
> +		 * ceiling zone is full.
> +		 */
> +		gfp_mask &= ~GFP_ZONEMASK;
> +		if (mtc->zone_idx >= ZONE_MOVABLE)
> +			gfp_mask |= __GFP_HIGHMEM | __GFP_MOVABLE;
> +#ifdef CONFIG_HIGHMEM
> +		else if (mtc->zone_idx == ZONE_HIGHMEM)
> +			gfp_mask |= __GFP_HIGHMEM;
> +#endif
> +#ifdef CONFIG_ZONE_DMA32
> +		else if (mtc->zone_idx == ZONE_DMA32)
> +			gfp_mask |= __GFP_DMA32;
> +#endif
> +#ifdef CONFIG_ZONE_DMA
> +		else if (mtc->zone_idx == ZONE_DMA)
> +			gfp_mask |= __GFP_DMA;
> +#endif
> +		/* else: ZONE_NORMAL ceiling, no zone bits needed */
> +	} else {
> +		zidx = folio_zonenum(src);
> +		if (is_highmem_idx(zidx) || zidx == ZONE_MOVABLE)
> +			gfp_mask |= __GFP_HIGHMEM;
> +	}
>  
>  	return __folio_alloc(gfp_mask, order, nid, mtc->nmask);
>  }

Maybe i'm missing something, but i fail to see how this isn't solved by
the caller just passing these gfp flags directly in the mtc rather than
having the extra field which then just selects these gfp flags anyway.

If the issue is that core migration overrides certain values
unexpectedly, we should fix that shouldn't we?

-- 
Gregory Price (Meta) <gourry@gourry.net>
