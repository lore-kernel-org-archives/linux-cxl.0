Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386470;
	b=ozkAjt6W4BcYofjUfzjqgpM7oZwxMVk2db0JLVVX8MoyIDKLNqG4abZDI/tB/5t1e55M
	 FujPvCEcCEWBeenjUcZafsX6H+Limun0TxtbOrfcSk8FsiLoYMeM9PG0mOKA1SuVdQTHn
	 OXM56pLAHBmR8BH1sBDDIqWqBs099IJdkUhOvWnMIEKHQtoCGcATyL0TPwbmnb43PAWui
	 juyjt0nAd3uMKq+Yx4HV098HEB7oxvyPm7EhUCNsU+rNgeMZ/heXIwVnDMlcZvXxBSevj
	 YcsIev4YVASRTcvqfXk9p+j4is4SY593hjX7fdqrJKpHlaxUaMUKbjpbXECmhl6EtGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386470;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jIcx3onBc4z0mClQWF5Kd3FztX7KiJxbbw+cJfoz3K0=;
	b=HHA3D3GTHBNw0+hY5wmsZyQ6yBbVg3/eOn3T0lOAVg8OcoIFQgHRfCW8vRuURuvHr7rP
	 tYS+HQzCmOMb9ERCU7tVsfxZ9pJMaDC5HRKz9VbH5If7K9GrPR2986ZOzbPBRjEHl61g6
	 nuLdEvCRqwxTOZ9f8itrljbHKdGPog9ykxOOb2zDuwC8xs3dVEgHXyaGIOh0xPgtNUfQJ
	 QO7Syj9P9N6Gu9PlxCRdIPUFVSZdSkZkxHRmzcozbOfY2cC4HZ5ZmlAgY0rt9Fxck8mog
	 dODRunFgg2JhilRbdxQejRo2tCyRL5cdIUSOUl+AjNTXAS+ZGh+jo8X0xpr/nBMCjDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GTCbfho2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 152CB606A31D
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 02:01:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GTCbfho2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 857611F00936;
	Wed, 16 Dec 2026 02:01:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386469;
	bh=jIcx3onBc4z0mClQWF5Kd3FztX7KiJxbbw+cJfoz3K0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=GTCbfho2+K7qR9/um6tnyDlHYZyLGLvg1DchQjsigsNRdJYizoMIg+OPgM6Uiuh3o
	 uhMOBYTpY1cscGupxhOswiuqtIIliORAABliDTFCK7OCdLX61CEPWd4WTSoH5rEi4x
	 y+ipr40j4lezBN7vnpMphI//vBdrOv7VtEitOwx6Y/TxLWXjVxUgvcxKjeQ5AXbRIX
	 5tQPCdBpQP6aq9aWpt9H53Ym4hsaZ4nTcdXrcGVaZIB4ypUAWmkxntt7ArYBOkkFJN
	 kqJBrkD/W+y/B8JLV1rx8z+u7J5AMgtK4q6zZ3EwilNoNl66FTZPPViZOmPvwoj8hx
	 6PFVexJKTc0EQ==
Message-ID: <sashiko-outbox-271841@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 05/20] cxl/extent: Handle DC Add Capacity events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anisa Su" <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org
In-Reply-To: <20261216014157.17959-6-anisa.su887@gmail.com>
References: <20261216014157.17959-1-anisa.su887@gmail.com>
 <20261216014157.17959-6-anisa.su887@gmail.com>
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
Date: Wed, 16 Dec 2026 02:01:09 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] cxl/extent: dc_extent_build() underflows hpa_range with
  Normalized Addressing
- [Medium] cxl/extent: cxl_dax_region_release_groups() invalidates
  mutable params.res
- [Medium] cxl/extent: quadratic extent scan and tag extraction under
  global locks
- [Medium] cxl/extent: O(N*M) rescans and unbatched Release DC under
  region write lock
- [Medium] cxl/extent: redundant wbinvd_on_all_cpus() IPI on DC region
  teardown
- [Medium] cxl: unterminated More=3D1 chain on mid-chain error in
  cxl_send_dc_response()
- [Medium] cxl/region: async probe races cxl_dax_region_release_groups()
  on teardown
--

commit fa0826c157a9f396250cdfa21d622ac788dfbaf7
Author: Ira Weiny <iweiny@kernel.org>

cxl/extent: Handle DC Add Capacity events

This patch replaces the refuse-all stub for Dynamic Capacity Add Capacity
event chains with extent validation, tag group assembly, device model
registration under cxl_dax_region, and region teardown release handling.

> diff --git a/drivers/cxl/core/extent.c b/drivers/cxl/core/extent.c
> new file mode 100644
> index 0000000000000..ab234e61de45a
> --- /dev/null
> +++ b/drivers/cxl/core/extent.c

[ ... ]

> +static enum cxl_extent_class
> +cxlr_dax_classify_extent(struct cxl_memdev_state *mds,
> +			 struct cxl_dax_region *cxlr_dax,
> +			 const struct range *ext_range)
> +{
> +	struct cxl_dc_event_chain *chain =3D &mds->dc_chain;
> +	enum cxl_extent_class class;
> +	struct cxl_dc_tag_group *group;
> +
> +	if (chain->group) {
> +		class =3D tag_group_classify_extent(chain->group, ext_range);
> +		if (class !=3D CXL_EXT_NEW)
> +			return class;
> +	}
> +
> +	list_for_each_entry(group, &chain->tag_groups, pending_online) {
> +		if (group->cxlr_dax !=3D cxlr_dax)
> +			continue;
> +		class =3D tag_group_classify_extent(group, ext_range);
> +		if (class !=3D CXL_EXT_NEW)
> +			return class;
> +	}
> +
> +	guard(mutex)(&cxl_dc_group_lock);
> +	list_for_each_entry(group, &cxl_dc_groups, node) {
> +		if (group->cxlr_dax !=3D cxlr_dax)
> +			continue;
> +		class =3D tag_group_classify_extent(group, ext_range);
> +		if (class !=3D CXL_EXT_NEW)
> +			return class;
> +	}
> +	return CXL_EXT_NEW;
> +}

[Severity: Medium]
Can this quadratic extent scan stall unrelated CXL operations and event
handling on large dynamic-capacity pools?

For every incoming extent, cxlr_dax_classify_extent() linearly walks
chain->group->dc_extents, earlier groups on chain->tag_groups, and the
host-wide cxl_dc_groups list under cxl_dc_group_lock.  Because
cxl_build_tag_group() allows up to 65,536 extents per group (and each
untagged extent creates its own group), this scales as O(n^2);
extract_tag_group() also rescans the remaining pending list per distinct
non-null tag.

All of this runs inside the event IRQ thread while holding
mds->event.log_lock, device_lock(&cxlmd->dev), and host-wide
cxl_rwsem.region and cxl_rwsem.dpa, blocking unrelated CXL region writers,
DPA allocations, and other event log draining on the memdev.  Tracking
extents per region in an interval tree or maple tree would avoid both the
quadratic scan and the global list lock.

[ ... ]

> +static struct cxl_dc_extent *
> +dc_extent_build(struct cxl_endpoint_decoder *cxled,
> +		struct cxl_dax_region *cxlr_dax,
> +		struct cxl_extent *extent,
> +		const struct range *ext_range, u16 seq_num)
> +{
> +	resource_size_t dpa_offset =3D ext_range->start - cxled->dpa_res->start;
> +	resource_size_t hpa =3D cxled->cxld.hpa_range.start + dpa_offset;
> +	struct cxl_dc_extent *dc_extent;
> +
> +	dc_extent =3D kzalloc_obj(*dc_extent);
> +	if (!dc_extent)
> +		return ERR_PTR(-ENOMEM);
> +
> +	dc_extent->dpa_range =3D *ext_range;
> +	dc_extent->hpa_range.start =3D hpa - cxlr_dax->hpa_range.start;
> +	dc_extent->hpa_range.end =3D dc_extent->hpa_range.start +
> +				   range_len(ext_range) - 1;
> +	dc_extent->seq_num =3D seq_num;
> +	import_uuid(&dc_extent->uuid, extent->uuid);
> +	return dc_extent;
> +}

[Severity: Medium]
Can hpa - cxlr_dax->hpa_range.start underflow on platforms with Normalized
Addressing?

In cxl_prm_setup_root(), ctx->hpa_range (propagated to cxlr->params.res and
cxlr_dax->hpa_range) is translated to host SPA, while cxled->cxld.hpa_range
stays in normalized endpoint address space and CXL_REGION_F_NORMALIZED_ADDR=
ESSING
is set.  Unlike cxl_dpa_to_hpa(), neither cxl_validate_extent() nor
dc_extent_build() rejects CXL_REGION_F_NORMALIZED_ADDRESSING or checks
hpa >=3D cxlr_dax->hpa_range.start, so subtracting the two incompatible add=
ress
spaces wraps dc_extent->hpa_range.start near ULLONG_MAX and corrupts the
recorded region-relative HPA range.

Separately, dpa_offset and hpa are declared as resource_size_t rather than
u64, which can truncate 64-bit struct range addresses on 32-bit builds with
CONFIG_PHYS_ADDR_T_64BIT=3Dn.

[ ... ]

> +void cxl_dax_region_release_groups(struct cxl_dax_region *cxlr_dax)
> +{
> +	struct cxl_memdev *cxlmd =3D cxlr_dax->cxlmd;
> +	struct cxl_memdev_state *mds =3D NULL;
> +	struct cxl_dc_tag_group *group;
> +
> +	/* Lock order: cxl_memdev_rwsem, then cxl_rwsem.region; the scan does t=
he same */
> +	guard(rwsem_read)(&cxl_memdev_rwsem);
> +	guard(rwsem_write)(&cxl_rwsem.region);
> +	group =3D cxlr_dax_first_group(cxlr_dax);
> +	if (!group)
> +		return;
> +	if (cxlmd->cxlds)
> +		mds =3D to_cxl_memdev_state(cxlmd->cxlds);
> +	if (!mds)
> +		dev_dbg(&cxlr_dax->dev, "%s gone; dropping its groups unreleased\n",
> +			dev_name(&cxlmd->dev));
> +	cxl_region_invalidate_memregion(cxlr_dax->cxlr);

[Severity: Medium]
Can a concurrent size_store() cause cxl_region_invalidate_memregion() to
skip cache invalidation or flush the wrong HPA range?

CPU0                                  CPU1
cxl_decoder_detach()
  __cxl_decoder_detach()
    p->state =3D INTERLEAVE_ACTIVE
  up_write(&cxl_rwsem.region)
                                      size_store(0) -> free_hpa()
                                        down_write(&cxl_rwsem.region)
                                        cxlr->params.res =3D NULL
                                        up_write(&cxl_rwsem.region)
  device_release_driver(&cxlr->dev)
    cxlr_dax_unregister()
      cxl_dax_region_release_groups()
        cxl_region_invalidate_memregion()
          !cxlr->params.res           <-- returns -ENXIO, no flush

Because cxl_region_invalidate_memregion() reads mutable cxlr->params.res
instead of immutable cxlr_dax->hpa_range, a concurrent size_store(0) makes
it return -ENXIO silently (or a subsequent size_store() causes it to flush
a newly allocated range), and the return value is ignored here.  Stale
cached lines can then be written back after the device reassigns the
released capacity.  Invalidating cxlr_dax->hpa_range directly avoids
relying on cxlr->params.res.

[Severity: Medium]
Does calling cxl_region_invalidate_memregion() here trigger a redundant
all-CPU wbinvd_on_all_cpus() IPI on DC region teardown?

On commit_store(0), device_release_driver(&cxlr->dev) runs this cache
invalidation while holding cxl_rwsem.region for write and cxl_memdev_rwsem
for read, and commit_store() then immediately calls
cxl_region_decode_reset() -> cxl_region_invalidate_memregion() for a second
back-to-back broadcast WBINVD even though the DAX driver is already
unbound.  When !mds (the memdev is already gone and no Release DC will be
sent), this also runs an unnecessary cache invalidation.

> +	do {
> +		if (mds)
> +			cxl_send_group_release(mds, group);
> +		cxl_rm_tag_group(group);
> +	} while ((group =3D cxlr_dax_first_group(cxlr_dax)));
> +}

[Severity: Medium]
Can this teardown loop stall host-wide CXL operations under
cxl_rwsem.region write lock?

Each iteration calls cxlr_dax_first_group(), restarting from the head of
host-wide cxl_dc_groups and rescanning groups belonging to other regions
O(N * M) times.  While holding host-wide cxl_rwsem.region for write and
cxl_memdev_rwsem for read, it also issues one synchronous
CXL_MBOX_OP_RELEASE_DC round-trip per tag group (including each 1-extent
untagged group) instead of batching, and runs device_unregister() per
extent, stalling unrelated CXL regions and memdev shutdowns.

In addition, cxlr_dax_unregister() calls cxl_dax_region_release_groups()
unconditionally on non-DC RAM regions where cxlr_dax->cxlmd is NULL,
acquiring both global locks just to scan cxl_dc_groups.

> diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
> index 96d51a22a303d..c99a880491513 100644
> --- a/drivers/cxl/core/mbox.c
> +++ b/drivers/cxl/core/mbox.c

[ ... ]

> +	rc =3D cxl_send_dc_response(mds, CXL_MBOX_OP_ADD_DC_RESPONSE, pending);
> +	if (rc) {
> +		discard_chain_groups(chain);
> +		return rc;
> +	}

[Severity: Medium]
If a multi-chunk Add DC Response fails on a later chunk after an earlier
More=3D1 chunk succeeded, does this leave the device DCD state machine
unterminated and strand accepted capacity?

In cxl_send_dc_response(), when the extent list exceeds
cxl_mbox->payload_size, earlier chunks are sent with CXL_DCD_EVENT_MORE.
If a subsequent send_one_response() fails, cxl_send_dc_response() returns
immediately without sending a terminating More=3D0 response, stalling or
corrupting later DCD handshakes.  cxl_add_pending() then calls
discard_chain_groups(), dropping all built groups including extents the
device already accepted in earlier chunks without releasing them or logging
that the capacity remains assigned to the host.

> diff --git a/drivers/cxl/core/region_dax.c b/drivers/cxl/core/region_dax.c
> index de04f78f6ad86..8c8cb332e0aef 100644
> --- a/drivers/cxl/core/region_dax.c
> +++ b/drivers/cxl/core/region_dax.c

[ ... ]

>  static void cxlr_dax_unregister(void *_cxlr_dax)
>  {
>  	struct cxl_dax_region *cxlr_dax =3D _cxlr_dax;
> =20
> +	cxlr_dax_unpublish(cxlr_dax);
> +	/* Unbind first: the DAX devices over the groups go with the driver */
> +	device_release_driver(&cxlr_dax->dev);
> +	cxl_dax_region_release_groups(cxlr_dax);
>  	device_unregister(&cxlr_dax->dev);
>  }

[Severity: Medium]
Can an asynchronous probe of cxl_dax_region_driver bind concurrently with
cxl_dax_region_release_groups()?

CPU0                                  CPU1 (async probe)
cxlr_dax_unregister()
  cxlr_dax_unpublish()
  device_release_driver(&cxlr_dax->dev)
    dev->driver =3D=3D NULL, returns
                                      __device_attach_async_helper()
                                        device_lock(&cxlr_dax->dev)
                                        !dev->p->dead && !dev->driver
                                        cxl_dax_region_probe()
  cxl_dax_region_release_groups()     <-- races active probe/DAX dev
  device_unregister(&cxlr_dax->dev)
    kill_device()

cxl_dax_region_driver sets PROBE_PREFER_ASYNCHRONOUS and registers
asynchronously on system_long_wq.  device_release_driver() only unbinds an
already-attached driver and does not flush pending async probes or set
dev->p->dead (which happens later in device_unregister() -> device_del() ->
kill_device()).  A racing probe can therefore create an active DAX device
while cxl_dax_region_release_groups() is invalidating caches, issuing
Release DC, and deleting tag groups, breaking the unbind-before-release
invariant.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216014157.1795=
9-1-anisa.su887@gmail.com?part=3D5
