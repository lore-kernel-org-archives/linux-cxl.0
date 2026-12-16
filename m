Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386297;
	b=DnCX+4Fb0mvlF4RKq2JUk42w2yfsvso8SO2Lh/ctGFmxbtdx204f0akgza1CSzoSASi4
	 o1CyUJ5bzhNQ8i+AS4sEbuxH5y4Izk10VuHHo4rzDEz9sdEOwMwB06h+LgR2pwJ+ueIQ/
	 2vhc60GGgkQ5b40UW8WRZeYbzQeEkms4uJpwovZ+1pSLgtgPoETF5r/wQs1O6Ohj4Np0l
	 HZf34DKe5GJBrt9TOjlV5MVy593M5t6PHWo+1iHqWFNUPsBsXcPFOznhYR39oCjuh+26/
	 fa7PYcdP1oQ1eBrYnXqp/zCVYFSAQg1izTB0UZbB0vg/WZhRz0pXd0dIlqtsXdjrpwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386297;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DRYEWhsisUEXFFcOn5OuzZLrWOpWyIsUUH57bS6DX0U=;
	b=ggWSymi4hY7iQ+aIszsHnUjMXZVxYd7J9APTRE3b4tEeI13cRXLsWIsvRIiB7i3h+mfs
	 Em4bzuAWvSdHNv9j5Uojg3Z+cDxJmCsZFGvmikB5D9Q8IA49RrYcRH9/d0dIfmHpv9jFq
	 bP9yIsqfxoOpWrFBLe9H4AHHYWAgsI3BWNLxRVitRVtP6UdQQcDWf0tSz6dtBtpkWuQKw
	 N6fpy1BHj8d4jYjX3FCdqclkzqDfteKqA5uUx+NFW+mMofUDRijZPKd0DHHLIjAOdu07k
	 K6bri0pXu7psvZQOzpBRIGBUtixLmj6hZ2oAMkLf5t3In4A7BWtIGLOHJLITc+JEY5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ls10Z6lF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8101606A31D
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 01:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ls10Z6lF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F9011F00936;
	Wed, 16 Dec 2026 01:58:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386297;
	bh=DRYEWhsisUEXFFcOn5OuzZLrWOpWyIsUUH57bS6DX0U=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Ls10Z6lFunLh9+QGTfqeUmx87K/2LaZYap89xQjhnFcvK43j0w0UzbTL+F+5wpnXe
	 l+7rLhJCNU1G79KUiU1WnDKmYh6taNk3FWDWY9Z29hIRYqn+j6KZmLd+1YAQOmZ9Wh
	 T1qHhYVDo624J1iEMy0i25G2MWI8h3JaLIWtU8d15IBZT13nBuWD7UxG1ektIPWcFd
	 JoDWMxOyFCJs6DHec8iV4Rk+MJDsSQerIe/4hTlI4fTFYtvxOlpaKX3SyUpSDqhwft
	 4vZAe3jvvZrzgBQAraVlK6L191Em7bjQ273erwY4EDCAudWpKNyuYe6OseNviSBQ22
	 zxybalofxniXQ==
Message-ID: <sashiko-outbox-271834@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/20] cxl/extent: Handle DC Release Capacity events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anisa Su" <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org
In-Reply-To: <20261216014157.17959-11-anisa.su887@gmail.com>
References: <20261216014157.17959-1-anisa.su887@gmail.com>
 <20261216014157.17959-11-anisa.su887@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 01:58:16 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] cxl: cxl_rm_pending() batches untracked extents with
  torn-down groups
- [Medium] cxl: cxl_resolve_extent() rejects coalesced multi-extent
  release records
- [Medium] cxl: signed int overflow and O(M^2) double-pass scan in
  count_release_acks()
- [Medium] cxl: cxl_rm_pending() uses contiguous kcalloc() for unbounded
  groups array
- [Medium] cxl/mbox: over-broad flush and redundant wbinvd in
  invalidate_group_regions()
- [Low] cxl: CONFIG_CXL_REGION=3Dn cxl_resolve_extent() stub accepts
  malformed extents
- [Low] cxl: cxl_rm_pending() logs underflowed range with %pra on
  invalid extent
--

commit efe7055e47b532f945f598b220a0d3b020f7f00e
Author: Ira Weiny <iweiny@kernel.org>

cxl/extent: Handle DC Release Capacity events

This commit replaces the ack-all stub for Dynamic Capacity Release
Capacity chains with tag-group lookup, region cache invalidation, group
teardown, and batched Release Dynamic Capacity mailbox responses.

> diff --git a/drivers/cxl/core/core.h b/drivers/cxl/core/core.h
> index 4a2242449475a..973ac622ae516 100644
> --- a/drivers/cxl/core/core.h
> +++ b/drivers/cxl/core/core.h

[ ... ]

> @@ -100,6 +107,14 @@ static inline int cxl_add_extent(struct cxl_memdev_s=
tate *mds,
>  	return -ENXIO;
>  }
> =20
> +static inline int cxl_resolve_extent(struct cxl_memdev_state *mds,
> +				     struct cxl_extent *extent,
> +				     struct cxl_dc_tag_group **groupp)
> +{
> +	*groupp =3D NULL;
> +	return -ENXIO;
> +}

[Severity: Low]
Should this CONFIG_CXL_REGION=3Dn stub still reject zero-length or wrapped
extents with -EINVAL?

mbox.o is built even when CONFIG_CXL_REGION is disabled, so
cxl_rm_pending() treats -ENXIO here as a valid untracked extent and
acknowledges malformed release records in CXL_MBOX_OP_RELEASE_DC instead
of holding them with a warning.

> diff --git a/drivers/cxl/core/extent.c b/drivers/cxl/core/extent.c
> index abee9fdb229f6..a9be1586922ad 100644
> --- a/drivers/cxl/core/extent.c
> +++ b/drivers/cxl/core/extent.c
> @@ -463,6 +463,67 @@ int cxl_add_extent(struct cxl_memdev_state *mds, str=
uct cxl_extent *extent,
>  	return tag_group_insert_extent(mds, cxlr_dax, dc_extent);
>  }

[ ... ]

> +	list_for_each_entry(group, &cxl_dc_groups, node) {
> +		if (group->cxlr_dax->cxlmd !=3D cxlmd)
> +			continue;
> +		xa_for_each(&group->dc_extents, idx, dc_extent) {
> +			if (!range_overlaps(&dc_extent->dpa_range, &dpa_range))
> +				continue;
> +			if (!range_contains(&dc_extent->dpa_range, &dpa_range))
> +				return -EINVAL;
> +			if (!uuid_equal(&group->uuid, &tag))
> +				return -EINVAL;
> +			*groupp =3D group;
> +			return 0;
> +		}
> +	}

[Severity: Medium]
Can this reject spec-compliant coalesced Release Capacity records?

Per CXL r4.0 Section 9.13.3, a device may coalesce contiguous extents with
matching tags in a non-shareable dynamic capacity region and later request
release using the combined DPA range.  Because cxl_add_extent() stores
each offered extent as a separate dc_extent entry (and untagged extents
get their own single-extent groups), range_contains() fails on the first
overlapping dc_extent and returns -EINVAL.

cxl_rm_pending() then drops the record and holds the capacity for retry,
so release of coalesced extents stays permanently stalled until region
teardown or a forced release.

> diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
> index 1687bfe5aa2bc..f6a452f9c8b54 100644
> --- a/drivers/cxl/core/mbox.c
> +++ b/drivers/cxl/core/mbox.c

[ ... ]

> @@ -1558,6 +1586,174 @@ static int cxl_add_pending(struct cxl_memdev_stat=
e *mds,
>  	return 0;
>  }
> =20
> +/*
> + * Upper bound on the entries a Release DC for @pending carries: every
> + * untracked extent, and every member of each group an extent names.  A
> + * group named twice counts twice; the mailbox payload caps the size.
> + */
> +static int count_release_acks(struct cxl_memdev_state *mds,
> +			      struct list_head *pending)
> +{
> +	struct cxl_extent_list_node *pos;
> +	int cnt =3D 0;
> +
> +	list_for_each_entry(pos, pending, list) {
> +		struct cxl_dc_tag_group *group;
> +		struct cxl_dc_extent *dc_extent;
> +		unsigned long idx;
> +		int rc;
> +
> +		rc =3D cxl_resolve_extent(mds, &pos->extent, &group);
> +		if (rc =3D=3D -ENXIO) {
> +			cnt++;
> +		} else if (!rc) {
> +			xa_for_each(&group->dc_extents, idx, dc_extent)
> +				cnt++;
> +		}
> +	}
> +
> +	return cnt;
> +}

[Severity: Medium]
Can count_release_acks() overflow signed int cnt and perform O(M^2) work
when releasing a large tag group?

When a fabric manager releases all M members of a tag group together (up
to 65,536 extents per group in cxl_build_tag_group()), this walks
group->dc_extents on every record without deduplicating groups, computing
cnt =3D M^2.  For M >=3D 46,341, signed int cnt overflows to <=3D 0, causing
dc_response_size() to clamp max_extents to 1 via max(cnt, 1) and forcing
send_dc_response() into tens of thousands of single-extent mailbox
commands under cxl_rwsem.region and device_lock(&cxlmd->dev).

Even below overflow, this resolves every pending extent twice via
cxl_resolve_extent() and over-allocates the response buffer (for M =3D 200,
kvzalloc() allocates ~960 KiB instead of ~4.8 KiB).  Resolving groups[]
first and summing group->nr_extents into a size_t avoids the double scan,
quadratic walk, and overflow.

[ ... ]

> +static void invalidate_group_regions(struct device *dev,
> +				     struct cxl_dc_tag_group **groups,
> +				     unsigned int n)
> +{
> +	for (unsigned int i =3D 0; i < n; i++) {
> +		struct cxl_region *cxlr;
> +		int rc;
> +
> +		if (!groups[i] || region_invalidated(groups, i))
> +			continue;
> +		cxlr =3D groups[i]->cxlr_dax->cxlr;
> +		rc =3D cxl_region_invalidate_memregion(cxlr);

[Severity: Medium]
Is invalidating each full region here too broad on range-based hardware
and redundant on x86?

cxl_region_invalidate_memregion() passes the entire cxlr->params.res range
to cpu_cache_invalidate_memregion().  On range-based cache maintenance
hardware (such as drivers/cache/hisi_soc_hha.c), that sweeps the full DC
region and evicts live cached lines of unrelated active tag groups sharing
the region, even though each cxl_dc_extent already tracks its own
hpa_range.

On x86, cpu_cache_invalidate_memregion() ignores the range and runs
wbinvd_on_all_cpus(), so a release chain spanning multiple regions on one
memdev executes back-to-back full-system wbinvd broadcast IPIs while
holding cxl_rwsem.region and device_lock(&cxlmd->dev).

[ ... ]

> +	/* The distinct groups the chain names: at most one per record */
> +	struct cxl_dc_tag_group **groups __free(kfree) =3D
> +		kcalloc(list_count_nodes(pending), sizeof(*groups), GFP_KERNEL);
> +	if (!groups)
> +		return -ENOMEM;

[Severity: Medium]
Should groups use kvcalloc() with __free(kvfree) instead of kcalloc()?

pending_extents has no upper bound on chain length, and a single
65,536-extent tag group already requires a 512 KiB (order-7) physically
contiguous allocation on 64-bit, which can stall direct reclaim under
cxl_rwsem.region or fail with -ENOMEM under fragmentation.  A chain over
524,288 records also exceeds KMALLOC_MAX_SIZE without __GFP_NOWARN and
triggers an allocator warning.

[ ... ]

> +		rc =3D cxl_resolve_extent(mds, &pos->extent, &group);
> +		if (rc =3D=3D -ENXIO) {	/* nothing owned in range */
> +			list_move_tail(&pos->list, &acks);
> +			continue;
> +		}
> +		if (rc) {
> +			r.start =3D le64_to_cpu(pos->extent.start_dpa);
> +			r.end =3D r.start + le64_to_cpu(pos->extent.length) - 1;
> +			dev_warn_ratelimited(dev,
> +					     "DC release %pra (%pUb) names no owned extent; holding for ret=
ry\n",
> +					     &r, pos->extent.uuid);
> +			continue;
> +		}

[Severity: Low]
Will r.end underflow or wrap in this warning when cxl_resolve_extent()
rejects a zero-length or wrapped extent?

When length is 0 (for example start_dpa =3D 0), subtracting 1 logs
[range 0x0000000000000000-0xffffffffffffffff] with %pra instead of the raw
start_dpa and length as cxl_validate_extent() does.

[ ... ]

> +	/* Members are queued before cxl_rm_tag_group() frees them */
> +	for (i =3D 0; i < ngroups; i++) {
> +		if (!groups[i])
> +			continue;
> +		rc =3D stage_group_release(groups[i], &acks);
> +		if (rc < 0) {
> +			dev_dbg(dev, "DC release of tag %pUb deferred: %d\n",
> +				&groups[i]->uuid, rc);
> +			continue;
> +		}
> +		cxl_rm_tag_group(groups[i]);
> +	}
> +
> +	rc =3D send_dc_response(cxl_mbox, CXL_MBOX_OP_RELEASE_DC, &acks, respon=
se,
> +			      max_extents);

[Severity: Medium]
As reported by Alison Schofield on v1 [1], can batching untracked (-ENXIO)
extents with torn-down owned groups in one Release DC command strand
healthy capacity on the device?

Consider a memdev with two DC regions R1 (group G1, extent E1) and R2
(group G2, extent E2) when a release chain [E1, E2] races R1 teardown:

CPU0 (R1 teardown)                CPU1 (release chain [E1, E2])
cxlr_dax_unregister(R1)
  cxl_dax_region_release_groups()
    down_write(&cxl_rwsem.region)
    cxl_send_group_release(G1)
    cxl_rm_tag_group(G1)
    up_write(&cxl_rwsem.region)
                                  cxl_rm_pending()
                                    down_read(&cxl_rwsem.region)
                                    cxl_resolve_extent(E1) -> -ENXIO
                                    list_move_tail(E1, &acks)
                                    cxl_resolve_extent(E2) -> G2
                                    cxl_rm_tag_group(G2)
                                    send_dc_response([E1, E2])
                                      <-- rejected; G2 stranded

Per CXL r4.0 Section 8.2.10.9.9.4, a Release Dynamic Capacity command
containing any extent no longer in accepted state fails as a whole, so the
already-released E1 causes the device to reject G2 even though
cxl_rm_tag_group(G2) has already torn G2 down on the host.  Sending owned
groups in their own Release DC command isolates them from rejected
untracked entries.

[1] https://lore.kernel.org/r/aw3rLA_9Edd97CxL@aschofie-mobl2.lan

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216014157.1795=
9-1-anisa.su887@gmail.com?part=3D10
