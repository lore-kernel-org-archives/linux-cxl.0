Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273726;
	b=TNKOz9ZIQtw3A3or4RRW8ZRqK1ykNwPI5D4MWf4KiNs+6qLn/jlnxpS6zPikYnDT8Hkg
	 lLgT8pgxuruDrOokqbPc0XWL3EFaoyGAttWZqb55k/9bF5X94tN4yK/FbkJI3bfMHArSF
	 p9n7OsTndsToHi6wHgs0C5wdEJs+aFvQTeOXQaz2c+accyXfQZp21DYDaCxtuOQh6BmGM
	 uYPFKPmpZl9O+ylYA+UhXV03fbQUSq9JZqovvxnGgcv6acnQ2rnFpFF7XnYvAqRMT6rJG
	 fFoQFjsJLTp9Of3gSQpVv2qgQ8/evbxOjQjtX0N+KSWnSa8KW7WymtrswmJO/xJhCag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=+Z4VZ/FSH/OoyLQrBVrLDnQeAyCbVmkY5swn3xvDCpw=;
	b=W9abV+wV9nGC1yDOUNqCWjvbxeGxYo0lLCF+9rzOdUYKcCu9gBZK2Rf2kmlMKCdzNmKE
	 T6I3gQGntaYNa4HiYW+PzSPmtZWnn0/B7vJ0k7mHlL2aEe7Y/ExGNR294MujA7PYEkVfu
	 2h2sjU2+sV2iogHjLkY+AV0HY8iEDQacH4Go8sZCod9ZIVJHrurPKv8QGJ17J0yogOjUR
	 umf+uyIIBo2WC62Z/Ed0buakvrweagmDhU7+S2SQBKUN+GEIYpjNHBPA2rNMhgViAXNL0
	 BrMju3Zgh6kqnD9rwkweMZKEf0sxyh1mzZh5wlcNSBOC5pHBel88pSW+G/lLyBWgiLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AP11Tr7J;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 074DF606A31D
	for <linux-cxl@vger.kernel.org>; Mon, 14 Dec 2026 18:42:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 074DF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AP11Tr7J
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so3208048c88.0
        for <linux-cxl@vger.kernel.org>; Mon, 14 Dec 2026 10:42:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797273725; x=1797878525; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+Z4VZ/FSH/OoyLQrBVrLDnQeAyCbVmkY5swn3xvDCpw=;
        b=AP11Tr7JNY/qg01S7b9YeYsOv9H+9wIC8p/LfitNKzKHUGBPgUK/T5eXos9AUuLjdR
         3gplRBZc+1CgSs3NVUKKpW23OVH9buJ6gZ2PoNU7QksHzK7s63hPIJ20hP5Xh8qQtdWT
         sgaBg7l89QM/IaMXSUYJNVz8l58RaIecU6oZO5wNBAy+GTUPEqrKykXpTE4AvfE7tKN0
         sD7klmgLeO7OCqC3z1WmYiQDrmsvZACnasm/YCQCUUohVzC6QutiuO6DG6NbWa/j/xpo
         3cKEK1ZEMVVYHxFZlafq5rOFHlLeIZtuEi3vZLZnb1ScBRh4KdbdHDTp45OJAwguVYM+
         hG8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273725; x=1797878525;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+Z4VZ/FSH/OoyLQrBVrLDnQeAyCbVmkY5swn3xvDCpw=;
        b=owOqIj0IlM5efe8+tXqN8wNnacCl3OdtI1YauHecPmCgAyyH9YKGoYBu4aHwI3AEpU
         xBgAxnoymVEa4P9xrak99gCJCtYJVY+broA6IfK5klcVI17upCYCgXzjLjnRUcPOJ2Aa
         btNcZWcqYbcU6SthHEur9zQSqf3m5wnFXIKYfsdQ7NJF1FDNuPhR/AR13K1oZiySGtYL
         naZMs3ZhPWD/sUgZNBOSM2AcfqL5bSYWFscCVe+azj6caFGG33nfnMw4ZhZR6hQB232c
         ZAH6D/t2EtY/V97PuT0jDYK815ailuXWMAkVIVrGo7Hz1+qPeXxmdKYbmJ/ceGWPeKYl
         76bw==
X-Forwarded-Encrypted: i=1; AL+hErGX/cLkQb9DJUzs+tx6gV9EnvgXlpguswptYM5M5yFQpNwukg34jPrsebvFiJ4U8W+LN/L/Zf4g45k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+dEmUCL4HB1EplloqJ5h3q8o5C2Podt4DoI8m5v5lf5SXJOMUM
	D7NDeG3yH1FBbltY3jz50YFGDJH047wGyQ84Vw3spgRcJJ3Aexr4FQeZ
X-Gm-Gg: AZFdTZdrIstI2FDiMNDemGc//gRvQRvdxDT17gypZGZVsQCvJQJrZ7NAaxvXDXBPFN3
	YWOLXfQsAsoWFNvnBCHvnFJgaGukGKtqPr7PpCMFyLGUdfmp5BrPB1ivjmR0EH34WCf239vEODN
	d/Vai70WMvg0sa864ahNP2MyCCQNJ6L+h7CQqFxQzUpYqEe0pLVv5eYkWVZ9lxYBkBB38IWat8W
	8g1Z8d7dqinf22/9FLgFC2msjJ7qlTU2WAUJbv3A97cUls8oGymngWDR30M5uCxxwoBLjm6fL7y
	wzoTLzLKm2Yy5J0YW76bmjMwCcGjckiXTh823/HciDdD0JebLOQ4FeOFcu7pL/jk3g3+c4DKyH1
	cUNKXyn/xrg53Z7iQKn9W2fqhJSbUIQM56d8vuUa7hRJQ1yEowh9z1c3yPH57dfveyQKHcUkSAl
	Q6HWaQlL6m5azMBNCCQWlNRSEMiFdBBdEmsPCM8+X08rnt15sgZd3GibPgT3TmJVkBP9tBBJ3NB
	54+lo0ya1xlsysR0e1Qs60KEpnlWyCU0jCNf05waeBYP+5xSGsRSauyAHsq3s5eyixKpbPwi/nm
	QqoHBbGfVQaKCD8Rtdqm0ObtCBBPpZ/I6sLZGO58jDkMGGyEBAN0qCh8vFg=
X-Received: by 2002:a05:7022:b193:10b0:191:444:425 with SMTP id a92af1059eb24-1b6250e1e39mr4826012c88.2.1797273724762;
        Mon, 14 Dec 2026 10:42:04 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b77c3f5e17sm2639788c88.1.2026.12.14.10.42.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:42:04 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Tue, 15 Dec 2026 03:43:42 +0900
To: sashiko-reviews@lists.linux.dev
Cc: Anisa Su <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org,
	nvdimm@lists.linux.dev
Subject: Re: [PATCH v1 10/14] cxl/extent: Enforce cross-region tag uniqueness
Message-ID: <ayA43gmLERGHjxN1@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-11-anisa.su@samsung.com>
 <sashiko-outbox-198287@kernel.org>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-198287@kernel.org>

On Wed, Nov 04, 2026 at 11:17:31PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential issue(s) to consider:
> - [High] cxl/extent: same-chain tag group can span multiple regions in cxlr_add_extent()
Fixed in v2
> --
> 
> commit dccf3410f0df24895d72657ec87c46291cc4a6bc
> Author: Anisa Su <anisa.su887@gmail.com>
> 
> cxl/extent: Enforce cross-region tag uniqueness
> 
> This commit adds a host-wide registry of live non-null tag groups protected
> by cxl_tag_lock to enforce tag UUID uniqueness across regions and memdevs.
> During group validation, cxl_tag_already_committed() rejects groups whose tag
> UUID is already registered with -EEXIST.
> 
> > diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
> > index a1d3e04a1e1b4..0fa501f5800c9 100644
> > --- a/drivers/cxl/core/mbox.c
> > +++ b/drivers/cxl/core/mbox.c
> > @@ -1640,6 +1640,22 @@ static int cxl_validate_group(struct cxl_memdev_state *mds, const uuid_t *tag,
> >  	struct device *dev = mds->cxlds.dev;
> >  	struct cxl_extent_list_node *pos;
> >  
> > +	/*
> > +	 * Cross-More-chain uniqueness.  A non-null tag seen in this group must
> > +	 * not already correspond to a committed tag group anywhere on this
> > +	 * host.  More=0 was supposed to close that allocation, and tag uuids
> > +	 * must be unique across all regions and memdevs (the orchestrator owns
> > +	 * assignment per spec).  Either constraint failing — same chain
> > +	 * redelivered, or two distinct allocations colliding on the same uuid —
> > +	 * is a firmware/orchestrator bug; reject the whole group.
> > +	 */
> > +	if (cxl_tag_already_committed(tag)) {
> > +		dev_warn_ratelimited(dev,
> > +				     "Tag %pUb: dropping group, tag already committed (firmware/orchestrator bug)\n",
> > +				     tag);
> > +		return -EEXIST;
> > +	}
> 
> [Severity: High]
> Can a single More-chain still create a tag group that spans multiple regions?
> 
> A single DC partition on a memdev can be decoded by multiple endpoint
> decoders attached to different regions (for example cxlr_dax0 and cxlr_dax1)
> by selecting the same DC partition mode via cxl_dpa_set_part() and allocating
> disjoint DPA ranges from the partition resource via cxl_dpa_alloc().
> 
> If a DCD Add Capacity More-chain arrives with two extents sharing the same
> non-null tag UUID whose DPAs fall into cxled0 (in cxlr_dax0) and cxled1 (in
> cxlr_dax1) on that same DC partition:
> 
> 1. In cxl_add_pending(), extract_tag_group() groups both extents together.
> 
> 2. In cxl_validate_group(), cxl_tag_already_committed(tag) returns false
> because the group has not been allocated or registered in cxl_tag_groups yet,
> and cxl_check_group_partition() returns 0 because both extents resolve to the
> same struct cxl_dpa_partition.
> 
> 3. In cxl_realize_group() -> cxl_add_extent() -> cxlr_add_extent(), the first
> extent allocates the tag group on cxlr_dax0 and registers the UUID, while the
> second extent resolves to cxlr_dax1 and dc_extent_build() computes
> dc_extent->hpa_range relative to cxlr_dax1->hpa_range.start.
> 
> 4. When cxlr_add_extent() is called for the second extent, it only checks
> uuid_equal() and does not check whether (*group)->cxlr_dax matches cxlr_dax:
> 
> drivers/cxl/core/extent.c:cxlr_add_extent() {
> 	if (*group && !uuid_equal(&(*group)->uuid, &dc_extent->uuid)) {
> 		kfree(dc_extent);
> 		return -EINVAL;
> 	}
> 
> 	if (!*group) {
> 		dev_dbg(&cxlr_dax->dev, "Alloc new tag group\n");
> 		*group = alloc_tag_group(cxlr_dax, &dc_extent->uuid);
> 		...
> 	} else {
> 		dev_dbg(&cxlr_dax->dev, "Append dc_extent to tag group\n");
> 	}
> }
> 
> As a result, online_tag_group() inserts the second extent into
> cxlr_dax0->dc_extents with an HPA offset computed from cxlr_dax1, and only
> pins and registers dc_tag_group_teardown on cxlr_dax0->dev. If cxlr_dax1 and
> cxled1 are later torn down while cxlr_dax0 remains active, the second
> dc_extent is not torn down and retains a dangling dc_extent->cxled pointer.
> 
> Should cxlr_add_extent() (or cxl_validate_group()) also verify that all
> extents in the group resolve to the same cxlr_dax region?
> 
Fixed in v2: cxlr_add_extent(), now tag_group_insert_extent(), refuses an
extent whose region differs from the group's

> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261104230445.66625-1-anisa.su@samsung.com?part=10
