Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617031;
	b=OAhTkMh5YuDyEh9bxpFvriP3CIdTjzfhF3UlIq73gxQa9oXbLkfubXromqIGT6ALvC2X
	 KFaRZ1UlfcoRIuDDg0cgcrYiT7t05ZsTIedIJAZe0bWAsOZgaswTkrjxh5n9IgbCQHNNJ
	 BQ7m5vrdknehn8YYktb3KYAfF/9emdMrByBpmnIlXX9W8D14yZVaW7qfkIYToSSkyzII4
	 WwuW+WdEo5cKq9GRWGHjW+QK5BQvBfykrh44Rf2hqZX7fb8kSA+HVbkDkfo2cTqfqLQxr
	 CPDcQlL0u4SLZH8Gg9dMloS5nOZ/oSaaYYqwtoSpR7Gdtwnh4lO8og/t+u2xO0Y723A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer;
	bh=FoVfyIV6MerONgKNI6Ixrb1l+FEGkQANG+A/zYR32EU=;
	b=3QxwJxaHLF14cz9rEwFomzaDsjyg846MELnvwWxKZ9WcZI92RqWzTy4Z5inQKcbyvyVq
	 8IbpjbJcjf1CBdnG7C0Rhda4N7LVVH5YCZNGRo17XLEFpLEhcQ038h4IRRlJU8ElODuRJ
	 fMA2ZtsO9ieUpfOQBvVP4/wfV38MmEHN77WCbRb7mtf17k85kr/l+slr35lriG+ZgGhQ7
	 Phd87yT1SIB1Aq8ePZaRFt3oewpQJ3UMIYDmWxoUfY1iuV+kHiTC3jQ1I1nQVumoC5ZOA
	 K5NSdv5I5EUwtQs2BjIthrUKT52Qc+GuQnPIFne7hW79Prl+BH2ZtXxV+dRfJ/WnsdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=NN05aenl;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C48BB606A32E
	for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 18:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C48BB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=NN05aenl
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-921d556c05dso10853056d6.0
        for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 10:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797617030; x=1798221830; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FoVfyIV6MerONgKNI6Ixrb1l+FEGkQANG+A/zYR32EU=;
        b=NN05aenl4nEaNGTkUH3+v3CPXvoaCpTzEgmYATaItZ8rPEWKJB6J5UKjjkeF9lo71r
         IW3RsFODqotidujB1sdVV29xCM7cegraC3NhM/H6oR5FxA7bFd4HW2jLiz20udbgxJEk
         zb9Dy3Z8b+19A4iNnI+BoI/Le3Cmt+TOuWKFi9jvF6PKRHNjp0BuLFyF8VqK9Dg2963c
         1j8jz3Ct3qaFFz8iBeDGL2Z+f+6LNsK7tPWJQhbt1SDO2nOtnefqvrH2VnBZhRnw1PfB
         7Mktz9tVVCkZwcoQHu4ogndgyezllwrdnNgFuWiq4x+4pUlrkk2l9ZPxrKWMV9sfyS6g
         iawQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617030; x=1798221830;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FoVfyIV6MerONgKNI6Ixrb1l+FEGkQANG+A/zYR32EU=;
        b=X8Kvl/uaFlB0dn7JjnTz1AdIoTf7/qwVRbgNmfIYgRVElQAxwXb6qsdBcBBDyKZrdm
         ILjCxMYouXFTyGekIkAOdBqrxSv4G6M6OVCaeibvMlKEj20aBY4OVxdijj1AIn9vYS4h
         4CyC0AWEGS0LF9Ia/f68PR4VxHdBa7jmivEIGnjXgzXjAj05yyucLdtik1k+MQ4gh0s3
         IRgGCmXJAXFA5spO9sF6+PhB9W0VbYa6w6rRb85FPb7JCaantckTGf84wN8Gt8mGUsPF
         RRbGsOzucqU+UsiSsmeZIEUucdW07iNCffZhw9EaTJ0gEuikDmX9IfsLnYvYTkuEvGBZ
         yp6Q==
X-Gm-Message-State: AB4q+uF5aut4+A3b+o3pBa8Gu5SXCAb4rJahlxLTZDX3k1cKzmoFbWJO
	BPq9x2D8l573BT2KUax8H0XsEBh2bYhUdng4SnPxiXgo9XjqlSS6Lc9zBzejpa8dyOk=
X-Gm-Gg: AZFdTZermXs0J420TgzXfA4ZkFZjeEqCfcgr3OxS9+xrvRf3KulZ0+qYuHED5Ofr69H
	eQk4S0X42hM9uPNcpOFfZAH/XDy9kEY8q90MdmqYJtqkPC2EicHSLqJYIMsDOm0QlVOdh58jtQs
	jooPK/CTq1pIEZ+rZKdtQ35YtklKCn9CoTcELZONhMsNkcGCUcfnU1nHvF51I4wiRS3Pbpv0GZs
	wNJtIZiUXyBRozvYmY85wc2fQdWQeHWGbK7KiLPOJ2q40VpLOSdDhOgC7N//uBH0+TQh5E3cQ2T
	ucg5g8maSs32TI1ei5cy6i1fS1vNJHomxj6p2McWh2uyxD2F6j/0XyaiN49uurGc5DsoTZWyC/W
	NxPGlSO1FypzB4CyMuuyzBeQMcgKaSXFfn7tpoNpFrXMLPQWqrxeLkrmEem4TCsFyRYcXM9mzRm
	OlXpzJgXlf0jIbWwsUMvBvzrOXqihNw6ooO+xEFMivXvtmuviWyjSmjTC85MKvX9X911F2VULnU
	HD7Tv5bF+ABsfvRszrSEiUvCqCbA4liXAIZU7D/HrAVWMRCXsbi3IlfYUwjtyrGM2h/yr6VraZZ
	dhDAYNRazvAKHPZk3+QV+GFb53VCHexQ5eCb9c5Lr/rkn7ImAF6eK4Bp599mLJ4gIDiRW8bGFBv
	Rj8z1P/UA2+KkP2qO1DwJ1VmxWCkqneRqMbsE6LjUux7bdf4Q
X-Received: by 2002:a05:6214:411e:b0:91e:9295:a94c with SMTP id 6a1803df08f44-924699956d0mr12343946d6.24.1797617029693;
        Fri, 18 Dec 2026 10:03:49 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9244087e2afsm60332476d6.19.2026.12.18.10.03.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:03:49 -0800 (PST)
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
Date: Fri, 18 Dec 2026 13:03:48 -0500
Message-Id: <179761702874.3888756.14979319184732783872.b4-reply@b4>
X-Mailer: b4 0.17-dev

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 57b6b1766dca..a3109f82fc17 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -43,6 +43,7 @@
>  #include <linux/delayacct.h>
>  #include <linux/sysctl.h>
>  #include <linux/memory-tiers.h>
> +#include <linux/node_private.h>
>  #include <linux/oom.h>
>  #include <linux/folio_batch.h>
>  #include <linux/prefetch.h>
> @@ -996,6 +997,99 @@ static struct folio *alloc_demote_folio(struct folio *src,
>  	return alloc_migration_target(src, (unsigned long)mtc);
>  }
>  
> +/*
> + * Demote to an owner-managed private target, based on what the owner
> + * admits.  allow_placement() grants the pages one attempt may place;
> + * a refusing owner falls back to another allowed target, the same way
> + * target selection skips nodes the caller does not allow.
> + * placement_done() retires the grant even when every migration failed;
> + * the owner reconciles unconsumed backing with its own capacity telemetry.
> + */
> +static unsigned int demote_folio_list_private(struct list_head *demote_folios,
> +					      struct pglist_data *pgdat,
> +					      int target_nid,
> +					      nodemask_t *allowed_mask)
> +{
> +	struct migration_target_control mtc = {
> +		/*
> +		 * Allocate from 'node', or fail quickly and quietly.
> +		 * When this happens, 'page' will likely just be discarded
> +		 * instead of migrated.
> +		 */
> +		.gfp_mask = (GFP_HIGHUSER_MOVABLE & ~__GFP_RECLAIM) |
> +			__GFP_NOMEMALLOC | GFP_NOWAIT,
> +		.nmask = allowed_mask,
> +		.reason = MR_DEMOTION,
> +	};
> +	unsigned int nr_succeeded = 0;
> +	unsigned long nr_pages = 0, nr_granted = 0, nr_batch = 0;
> +	nodemask_t tried = NODE_MASK_NONE;
> +	struct folio *folio, *next;
> +
> +	list_for_each_entry(folio, demote_folios, lru)
> +		nr_pages += folio_nr_pages(folio);
> +	if (!nr_pages)
> +		return 0;
> +
> +	rcu_read_lock();
> +	for (;;) {
> +		if (node_private_admit_demotion(target_nid, nr_pages,
> +						&nr_granted))
> +			break;
> +		/* The owner refused; try another allowed target. */
> +		node_set(target_nid, tried);
> +		node_clear(target_nid, *allowed_mask);
> +		target_nid = next_demotion_node(pgdat->node_id,
> +						allowed_mask);
> +		if (target_nid == NUMA_NO_NODE ||
> +		    node_isset(target_nid, tried)) {
> +			rcu_read_unlock();
> +			return 0;
> +		}
> +	}
> +	rcu_read_unlock();
> +
> +	if (WARN_ON_ONCE(nr_granted > nr_pages))
> +		nr_granted = nr_pages;
> +	if (!nr_granted)
> +		return 0;
> +
> +	mtc.nid = target_nid;
> +
> +	/* Demotion ignores all cpuset and mempolicy settings */
> +	if (nr_granted < nr_pages) {
> +		LIST_HEAD(batch);
> +
> +		list_for_each_entry_safe(folio, next, demote_folios, lru) {
> +			unsigned long pages = folio_nr_pages(folio);
> +
> +			if (pages > nr_granted - nr_batch)
> +				continue;
> +			list_move_tail(&folio->lru, &batch);
> +			nr_batch += pages;
> +			if (nr_batch == nr_granted)
> +				break;
> +		}
> +
> +		migrate_pages(&batch, alloc_demote_folio, NULL,
> +			      (unsigned long)&mtc, MIGRATE_ASYNC, MR_DEMOTION,
> +			      &nr_succeeded);
> +
> +		/* Failures stay on @batch; restore them before the
> +		 * unattempted tail.
> +		 */
> +		list_splice_init(&batch, demote_folios);
> +	} else {
> +		migrate_pages(demote_folios, alloc_demote_folio, NULL,
> +			      (unsigned long)&mtc, MIGRATE_ASYNC, MR_DEMOTION,
> +			      &nr_succeeded);
> +	}
> +
> +	node_private_placement_done(target_nid, nr_granted, nr_succeeded);
> +
> +	return nr_succeeded;
> +}
> +
>  /*
>   * Take folios on @demote_folios and attempt to demote them to another node.
>   * Folios which are not demoted are left on @demote_folios.
> @@ -1033,6 +1127,10 @@ static unsigned int demote_folio_list(struct list_head *demote_folios,
>  		/* No lower-tier nodes or nodes were hot-unplugged. */
>  		return 0;
>  
> +	if (node_is_private(target_nid))
> +		return demote_folio_list_private(demote_folios, pgdat,
> +						 target_nid, &allowed_mask);
> +
>  	mtc.nid = target_nid;
>  
>  	/* Demotion ignores all cpuset and mempolicy settings */
> 

I explored a general demotion interaction for cram for a bit, the
interactions between the fallback zonelist and this code are not great.

I eventually came to the conclusion that we likely need to just have an
additional tier of memory between normal demotion and swap (literally
something like migrate_to_cram provided by mm/cram.c) so that vmscan.c
doesn't need to know about private nodes specifically.

Another this we can discuss in the new year.

-- 
Gregory Price (Meta) <gourry@gourry.net>
