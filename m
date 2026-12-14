Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282565;
	b=pLzoho2j9h57N93tnz4PY9UwUEWBUp/n2hjVfqXrTdPmLRDjnF1HRhmt+b9GTPu9hOGQ
	 hxlmbwncfirkIATnDCOKMYKtAfHjLCr/GlSstptHR6hjjbpeIYX39s5wi8s3g0M0piz0c
	 zuyYPA4EeicKrhGbjbzH/KQsXmxZEcZDhz0u4v09Z7uHNDLk05Pmd1Ssyn23e6/kRjcuw
	 3M0lxxWtlkrN+5GQaPTYW/OQMZxrk8vJbB6xbFUoTkqSUATaGsgQ2IDNeU3v7eYyxnR3V
	 lm0gE2Z6MW5nhv4k3/HBAE/CpGrOj3MFGG40GXzPlTt5qF1uzDfsEDhHyctyVbZCBvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=d5Tl3TqtTNF5PqDYk8pnmppBaMmYrjGWpU0ItHSrkqo=;
	b=d+omwojK+lsQa+v7eTWhgBuEQf2X+6jwPmu3MPU8jWyIvslueHobsAm0Jstt49Ir80fw
	 jCaWnXi7y/SCRBtk1UvoWybIEiajMTvVIoV+lXsjF6y9rpXqRU/M99yMIA1Kru9zEYMdo
	 BfHyxR/tOwneBgJ5VAQvKObg9ht3DqhBkDvHqAwDBBS5M12NDeEXkWnzQfb5CuZvWaON3
	 AT9du/iBrf9BcN1FIFICfTW8YwaN/AozkotkyZCEKE3iEGlZnTCVFpkahU9/f7tn9jsoS
	 PkfUcSC+4IYe6RQxyc6c1ol47OJp0/bc90VSSF6HlGZnCvTKcuWANhUbT9uErweigQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oPcaAayJ;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31079606A321
	for <linux-cxl@vger.kernel.org>; Mon, 14 Dec 2026 21:09:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31079606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oPcaAayJ
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3874cf36e63so5935399eec.0
        for <linux-cxl@vger.kernel.org>; Mon, 14 Dec 2026 13:09:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797282564; x=1797887364; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d5Tl3TqtTNF5PqDYk8pnmppBaMmYrjGWpU0ItHSrkqo=;
        b=oPcaAayJu4Ka2loW53F1nu6TSwkm5+zre8fRo/kZARbZ1zO9MJDphBjuyKJlwirAey
         t9Yw4z9wLSose7TehzckNci0Avrv0xGfxMe/Lj4eNypdPB0qnOxM2mypy4hk8cxvMH6c
         m6ZwrgwNtHyzU6bRTrqvmEkt0GeJDYm+QJBNQQ814ZUrn56LR6zTPugkYPBV81J0oa3k
         neWTLYiKH+6QcJ0TWpMNnnGN/NE7773wb9Gt/fbvSr9/3Qni5boowKcwjExbUZ10U1cE
         AMsV3vbWSnNP5TaAPt0AeIRmaopxZu+SvWRVEV7Ml23/Gw2qwWB8m3X/KvWp1EuViCpO
         X2YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282564; x=1797887364;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d5Tl3TqtTNF5PqDYk8pnmppBaMmYrjGWpU0ItHSrkqo=;
        b=ce8zaCCS0h1PqFNg5TWYYwUNri1lSTBDPBbGkiRcFzdmmY0DG33l3SkKwshhyQuiTP
         b30lxlxr5FpJLN+6bKxVFqUsSYx1kISnn/hrB+IC2uJTldxWihB7jpPV8atTSXWkAn9E
         6XaIMFHLFBDGkcbkvygYFuHHIHBo9qzWAGpq7Q9yMcLp/3ofSH2HPjvtW9Ns6XDg5ixT
         6E5sdEU/8/Hl4Gmb30/CPNAx/W7MjF1mOECX9zE4Jm4vta/M6WlUS+BICiL4jDVTvxB6
         qz0tR5TNXow9IMPI4J3TSZuKlgdCa5WKgY7OxTKylqTJ0LLzjbqi1fOx8+LyU/0XMaDj
         LI+A==
X-Forwarded-Encrypted: i=1; AL+hErF8VaBMJgSyFNTGdqAOJyQNMTfXYI7TilxDCUVsQTfwX38b/qypnQKM09Y2aPq5R3cfWllNVD/25j0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHheAYtenEUIs8kFw86Xd1QZWq26JlkYN8NWphEgUc2eQkKGqUv
	6VctgNfg6+xX6oh/Q5XfC9Jy9+1xRiUue4tMCu454EO9kCKKhYAZCJZr
X-Gm-Gg: AZFdTZd2CMJrwXsCpt+DmvimF86AHyzY03dmLSpYmP1o1EjYH6TkWQcgwotbChnPSdx
	nwYhbuTQ7u3FCw7cliMaDZhGgTAsCS+YxHZKvHCZvR49Fdf/A/Jveu9etJZjpPVcocRhN4cMTno
	eURCbfqsELQSRHUV6/nBRCebGXPTGikzrd7MfkV0iLy5rpVPWntPkqTCXSq5VoPP8diAPM+3y8E
	uR7lJ0hOcHn8YvCDjLz6L0CgyaAqb4OxjN313E50VQgLTxwLEm+eyfJgyYcdmDl/OE1bHI+s3tf
	IJ/cswnryAMa2/rt1zxKozUQ+UjlYWx2iSr6XSIWSNymry1v2EKA3QfAOYkz24Q631qpVOVqw+s
	/sOICCxn0xPEWjjEj5BsdZxVbJEtxDdRNLo8cWCZtqpYx9DIdoW93S5EIuJ3iaTcbXu2QzfEKZI
	2uq47Gux9ORjTo8JToQgF250K18XL0Q2CEotbAVHNW02sBWKOC26WzY1FFPuV8ISXkf1SH/yoAR
	GxYxMiCniLPLn+WjDZSg46rAdZGk/t0QsakmjSnD+Tl09aG8zuTS98QwOfnV3Dzw9GmL91cM7f6
	GFSkDSGp0xDCBoEia9iAdzvtIYTknFvmZZGg9p+EWiMZZ69zN0t2BYTh+Pc=
X-Received: by 2002:a05:7300:3b1a:b0:386:b494:8642 with SMTP id 5a478bee46e88-389fc90a273mr8453389eec.13.1797282564026;
        Mon, 14 Dec 2026 13:09:24 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm46379300eec.14.2026.12.14.13.09.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:09:23 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Tue, 15 Dec 2026 06:11:01 +0900
To: sashiko-reviews@lists.linux.dev
Cc: Anisa Su <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org,
	nvdimm@lists.linux.dev
Subject: Re: [PATCH v1 11/14] cxl/extent: Handle DC Release Capacity events
Message-ID: <ayBbZakzCzDGGSAv@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-12-anisa.su@samsung.com>
 <sashiko-outbox-198297@kernel.org>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-198297@kernel.org>

On Wed, Nov 04, 2026 at 11:28:20PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential issue(s) to consider:
> - [High] cxl/extent: missing end < start range check in cxl_resolve_extent()
fixed

> - [High] cxl/extent: cxl_resolve_extent() misses overlaps across decoder boundaries
fixed

> - [High] cxl/extent: deferred xa_erase() and unpinned group in cxl_rm_pending()
teardown made synchronous

> - [High] cxl/extent: premature capacity release in cxl_rm_pending() during teardown
fixed 
> --
> 
> commit d32b383472a7ac06793ed19dcde742a2c32c23c3
> Author: Ira Weiny <iweiny@kernel.org>
> 
> cxl/extent: Handle DC Release Capacity events
> 
> This commit replaces the Release Capacity ack-all stub with extent lookup and
> tag group teardown, matching released extents by DPA range and tag and
> acknowledging released capacity via CXL_MBOX_OP_RELEASE_DC.
> 
> > diff --git a/drivers/cxl/core/extent.c b/drivers/cxl/core/extent.c
> > index 4a59db823af4f..1873a3dfe8e0b 100644
> > --- a/drivers/cxl/core/extent.c
> > +++ b/drivers/cxl/core/extent.c
> > @@ -449,6 +449,109 @@ int cxl_add_extent(struct cxl_memdev_state *mds, struct cxl_extent *extent,
> >  	return cxlr_add_extent(mds, cxlr_dax, dc_extent);
> >  }
> >  
> > +/**
> > + * cxl_resolve_extent() - locate the tag group a released extent belongs to
> > + * @mds: memdev state
> > + * @extent: extent from a DC Release-Capacity record
> > + * @cxlrp: returns the region owning the group
> > + * @groupp: returns the matching tag group
> > + *
> > + * Pure lookup, no side effects.  A record names the dc_extent that contains
> > + * its range: the host cannot split an extent.
> > + *
> > + * Return: 0 when @extent matches an extent the host owns.  -ENXIO when the
> > + * extent doesn't match anything on the host (no region, no dax region, or a
> > + * range that has no overlap with host-owned extents), so the release can
> > + * simply be acknowledged.  -EINVAL when it overlaps owned capacity without
> > + * matching any single host-owned extent: it straddles multiple extents, or
> > + * the tag doesn't match.
> > + */
> > +int cxl_resolve_extent(struct cxl_memdev_state *mds, struct cxl_extent *extent,
> > +		       struct cxl_region **cxlrp,
> > +		       struct cxl_dc_tag_group **groupp)
> > +{
> > +	u64 start_dpa = le64_to_cpu(extent->start_dpa);
> > +	struct cxl_memdev *cxlmd = mds->cxlds.cxlmd;
> > +	struct cxl_endpoint_decoder *cxled;
> > +	struct cxl_dax_region *cxlr_dax;
> > +	struct dc_extent *dc_extent;
> > +	struct cxl_region *cxlr;
> > +	struct range dpa_range;
> > +	unsigned long idx;
> > +	uuid_t tag;
> > +
> > +	*cxlrp = NULL;
> > +	*groupp = NULL;
> > +
> > +	dpa_range = (struct range) {
> > +		.start = start_dpa,
> > +		.end = start_dpa + le64_to_cpu(extent->length) - 1,
> > +	};
> 
> [Severity: High]
> What happens in cxl_resolve_extent() if a DCD_RELEASE_CAPACITY event record
> has extent->length == 0, or if start_dpa + le64_to_cpu(extent->length) wraps
> around 64 bits so that dpa_range.end < dpa_range.start?
> 
> In cxl_extent_dc_partition(), this case is explicitly checked:
> 
> drivers/cxl/core/extent.c:cxl_extent_dc_partition() {
> 	if (ext_range->end < ext_range->start) {
> 		dev_err_ratelimited(dev,
> 				    "DC extent DPA %pra (%pU) has invalid length (firmware bug)\n",
> 				    ext_range, extent->uuid);
> 		return NULL;
> 	}
> }
> 
> Because range_overlaps() and range_contains() assume start <= end, an
> inverted dpa_range where both start and end fall inside a host-owned
> dc_extent->dpa_range satisfies both range_overlaps(&dc_extent->dpa_range,
> &dpa_range) and range_contains(&dc_extent->dpa_range, &dpa_range), tearing
> down a live tag group if the tag matches.
> 
> Conversely, if dpa_range.end wraps below dc_extent->dpa_range.start,
> range_overlaps() evaluates to false and cxl_resolve_extent() returns -ENXIO,
> causing cxl_rm_pending() to queue the malformed extent onto acks and send it
> in CXL_MBOX_OP_RELEASE_DC. Should cxl_resolve_extent() reject
> dpa_range.end < dpa_range.start before checking for overlaps?
> 
In v2 cxl_resolve_extent() refuses 0-length or wrapped around length
with -EINVAL. The caller, cxl_rm_pending(), leaves it out of the release
response, so it is up to the device to retry.

> > +
> > +	cxlr = cxl_dpa_to_region(cxlmd, start_dpa, &cxled);
> > +	if (!cxlr)
> > +		return -ENXIO;
> > +
> > +	cxlr_dax = cxlr->cxlr_dax;
> > +	if (!cxlr_dax)
> > +		return -ENXIO;
> 
> [Severity: High]
> Can a Release Capacity extent whose start_dpa lies outside a decoder (or in a
> preceding endpoint decoder) while dpa_range.end extends into a decoder and
> overlaps a host-owned dc_extent be misclassified as -ENXIO here?
> 
> cxl_dpa_to_region(cxlmd, start_dpa, &cxled) only checks which endpoint
> decoder contains the single address start_dpa, and the xarray walk below only
> inspects extents where dc_extent->cxled == cxled without verifying that
> dpa_range is contained within cxled->dpa_res.
> 
> If start_dpa is in an unmapped DPA gap before cxled->dpa_res->start (or in an
> earlier decoder on cxlmd) and dpa_range.end overlaps a live dc_extent in a
> subsequent decoder, cxl_resolve_extent() returns -ENXIO instead of -EINVAL.
> The first loop in cxl_rm_pending() then moves the extent onto acks and sends
> CXL_MBOX_OP_RELEASE_DC for the range while the host still owns the
> overlapping capacity.
> 
In v2, the lookup runs range_overlaps() over every group of the memdev,
so it gets -EINVAL and is dropped from the release response.

> > +
> > +	import_uuid(&tag, extent->uuid);
> > +
> > +	/* RCU keeps entries live during the walk; teardown happens later. */
> > +	scoped_guard(rcu) {
> > +		xa_for_each(&cxlr_dax->dc_extents, idx, dc_extent) {
> > +			if (dc_extent->cxled != cxled)
> > +				continue;
> > +			if (!range_overlaps(&dc_extent->dpa_range, &dpa_range))
> > +				continue;
> > +			if (!range_contains(&dc_extent->dpa_range, &dpa_range))
> > +				return -EINVAL;
> > +			if (!uuid_equal(&dc_extent->group->uuid, &tag))
> > +				return -EINVAL;
> > +			*cxlrp = cxlr;
> > +			*groupp = dc_extent->group;
> > +			return 0;
> > +		}
> > +	}
> > +	return -ENXIO;
> > +}
> 
> [Severity: High]
> Could a transient kobject/sysfs reference on a member dc_extent->dev cause
> cxl_resolve_extent() and cxl_rm_pending() to see already-unregistered
> siblings or trigger a use-after-free on struct cxl_dc_tag_group?
> 
> When a tag group is torn down via rm_tag_group() -> unregister_tag_group(),
> unregister_tag_group() calls device_unregister(&dc_extent->dev) on each
> member, while the xarray removals and group->nr_extents-- happen in the
> device release callback:
> 
> drivers/cxl/core/extent.c:dc_extent_release() {
> 	group = dc_extent->group;
> 	xa_erase(&group->cxlr_dax->dc_extents, dc_extent->dev.id);
> 	xa_erase(&group->dc_extents, dc_extent->seq_num);
> 	group->nr_extents--;
> 	if (!group->nr_extents)
> 		free_tag_group(group);
> 	kfree_rcu(dc_extent, rcu);
> }
> 
> If a sysfs reader or udev holds a temporary reference on a sibling
> dc_extent->dev when device_unregister() runs, dc_extent_release() is delayed:
> 
> 1. The sibling dc_extent remains in cxlr_dax->dc_extents, so when the second
>    loop in cxl_rm_pending() resolves the next sibling in the release chain,
>    cxl_resolve_extent() returns 0 instead of -ENXIO.
> 
> 2. When the external reference to dc_extent->dev is later dropped on another
>    CPU via put_device(), dc_extent_release() decrements the non-atomic
>    group->nr_extents without synchronization and frees group via
>    free_tag_group() -> put_device(&group->dev) -> dc_tag_group_release() ->
>    kfree(group) without RCU deferral, while cxl_resolve_extent() reads
>    dc_extent->group->uuid under RCU and returns an unpinned dc_extent->group
>    pointer.
> 
Teardown is made synchronous in v2. The lookup takes the
cxl_rwsem.region read lock and teardown takes the write lock.

> [ ... ]
> 
> > diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
> > index 0fa501f5800c9..c3236fe9e7c5e 100644
> > --- a/drivers/cxl/core/mbox.c
> > +++ b/drivers/cxl/core/mbox.c
> 
> [ ... ]
> 
> > +static int cxl_rm_pending(struct cxl_memdev_state *mds)
> > +{
> > +	struct list_head *pending = &mds->dc_chain.pending_extents;
> > +	struct device *dev = mds->cxlds.dev;
> > +	struct cxl_extent_list_node *pos, *tmp;
> > +	LIST_HEAD(acks);
> > +	int cnt = 0, rc;
> > +
> > +	/* cxl_resolve_extent() -> cxl_dpa_to_region() walks every decoder's dpa_res */
> > +	guard(rwsem_read)(&cxl_rwsem.region);
> > +	guard(rwsem_read)(&cxl_rwsem.dpa);
> > +
> > +	/* Untracked first, before a teardown below makes a sibling look untracked */
> > +	list_for_each_entry_safe(pos, tmp, pending, list) {
> > +		struct cxl_dc_tag_group *group;
> > +		struct cxl_region *cxlr;
> > +
> > +		if (cxl_resolve_extent(mds, pos->extent, &cxlr, &group) != -ENXIO)
> > +			continue;
> > +		list_move_tail(&pos->list, &acks);
> > +		cnt++;
> > +	}
> 
> [Severity: High]
> If cxl_rm_pending() runs concurrently with region teardown, can this first
> pass prematurely acknowledge a release before DAX teardown and CPU cache
> invalidation complete?
> 
> During region teardown, cxlr_dax_unregister() clears cxlr->cxlr_dax and drops
> cxl_rwsem.region before unbinding the DAX region driver:
> 
> drivers/cxl/core/region_dax.c:cxlr_dax_unregister() {
> 	cxlr_dax_unpublish(cxlr_dax);
> 	/* Unbind first: the driver's teardown empties untagged and the groups */
> 	device_release_driver(&cxlr_dax->dev);
> 	...
> }
> 
> If cxl_rm_pending() acquires cxl_rwsem.region after cxlr_dax_unpublish() sets
> cxlr->cxlr_dax = NULL (or after __cxl_decoder_detach() clears
> cxled->cxld.region = NULL) but before device_release_driver(&cxlr_dax->dev)
> finishes running dc_tag_group_teardown(), cxl_resolve_extent() sees
> !cxlr_dax (or !cxlr) and returns -ENXIO.
> 
> Because this loop treats -ENXIO as untracked capacity, cxl_rm_pending()
> queues the extent onto acks and sends CXL_MBOX_OP_RELEASE_DC immediately
> (bypassing the !rm_tag_group(group) check in cxl_release_tag_group()), before
> child DAX devices are torn down and before cxl_region_invalidate_memregion()
> flushes CPU caches, and dc_tag_group_teardown() will then send a second
> CXL_MBOX_OP_RELEASE_DC for the same group.
> 
In v2, the lookup no longer needs to walk from the endpoint decoder to its
cxld.region to cxlr->cxlr_dax then to cxlr_dax->dc_extents.

Instead, v2 keeps all tag groups and their extents in one place
(host-wide cxl_dc_groups list)). cxl_rm_pending() gets
cxl_rwsem.region's read lock and cxl_dax_region_release_group() gets the
region write lock. So neither can interleave.

> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261104230445.66625-1-anisa.su@samsung.com?part=11
