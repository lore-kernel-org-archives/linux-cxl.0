Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386360;
	b=HvlVaUE0TqYKRqD5bxuUHS6S2I3QG11RFp7ZblmNnJSG51c+BhQzuZpE38ZFC7g12LSZ
	 ChESf0peU0PVI+9t/DFHooB4GnmF6T91an6JvVDSLLe4SS/JdJtCCxJx5MrAfz767V9HV
	 nMxjRsgeQhDjJTUnotwRgYlHFh55YivkQpTXaB9rnFUF2PdTGQQzlR8zami2YaOI45oxL
	 tudlxsjuh3EFY7wNsnDdTRg0LNGHzpK7ISohKuiNf9r3KzhuiPib0tdXAzdy4sG0JgfuD
	 jWAWzWEwmXdPMNHrfozGoeLoYl+JqhnC1D9ZrL+0EUfjvedtav3WsKYXLQCRqHNDOfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386360;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZCExegB1d6j80Wt0fdtX6O80wA/NJveyPo1tGdjCYXw=;
	b=CLyzn72q1tNVIoIH6TWUfgysRVF62IdK20ohNXqJqasvwApBsF2XWKH+9LCfPfJmrgwO
	 aPxrMIGqC4/AztD5tn5QnrEL3Bloas8z4uZyV7Zkr6XpaSbfWJMXDIqt/SN62RXyFX9Wp
	 NFzoe1XKs3XwU/zxYpwN7jRt4Li/my2POyAt3+72PIGLbunIc1HLHXkdV3oKNxbYW+qmv
	 RTAEMFHH1nMY9Sc7dbCoIVKTwXiPPuHI2K/W4WrqxTcLpB38pwbHhD51dc5KbgP41XFgZ
	 aP0lfNMdWd4aUxmerKn1lywF0ZBzrLnWR4CslDGl2VGDc8ibfvd94j6X3zrVnzhXb1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqQ7sgtD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98CB6606A31D
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 01:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqQ7sgtD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57F021F00936;
	Wed, 16 Dec 2026 01:59:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386360;
	bh=ZCExegB1d6j80Wt0fdtX6O80wA/NJveyPo1tGdjCYXw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=CqQ7sgtDOroxdxBFrVaggZ6mjMSnAVfFEwtuiwSbCwI9rjXUoHi4IpnoL9zrw8Msl
	 QxoXOUwGxK8N/8DJcu9xdDEYmLLTw5QmfpOnhAWkZlxhERDTt+MwXztB/rlwrKY846
	 syY+giJ+4I1PUdQwJHRS9EWHRsW/BBwUXZZg6lwPmRI8vUflNnAps8bj7R0CzyZita
	 tymhDIhE9DycexIL5iX2em248L84ZmiyOMfmbsWbCFYuVOtUUGvHKWdHHsLzFqG4hq
	 HrEPR/oqD5w+zWaUdpVhQr7BoS639ansrfpfx2DCMDhGTFyisuKAMBxh7yn5yUpvB7
	 /kLZ2P/PtFSdg==
Message-ID: <sashiko-outbox-271839@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 11/20] cxl/region: Read existing extents on cxl_dax
 region probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anisa Su" <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org
In-Reply-To: <20261216014157.17959-12-anisa.su887@gmail.com>
References: <20261216014157.17959-1-anisa.su887@gmail.com>
 <20261216014157.17959-12-anisa.su887@gmail.com>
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
Date: Wed, 16 Dec 2026 01:59:19 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [Medium] cxl: __cxl_process_extent_list() misses cxlr->cxlr_dax check
  on unpublish
- [Medium] cxl: cxl_read_extent_list() skips length validation before
  range_overlaps()
- [Medium] cxl: cxl_read_extent_list() lacks nr_returned bound and u32
  overflow check
- [Medium] cxl: cxl_build_tag_group() may release live extents on
  non-conflict errors
- [Medium] cxl/mbox: quadratic tag scan and untagged staging in
  cxl_read_extent_list()
- [Medium] cxl/mbox: quadratic bulk extent recovery under global CXL
  locks
- [Medium] cxl/mbox: global CXL rwsems held across mailbox I/O and
  device_add()
- [Medium] cxl/mbox: missing cache invalidation before Release DC on
  recovered extents
- [Medium] dax/cxl: probe recovers extents before devm_create_dev_dax()
- [Low] cxl: cxl_build_tag_group() skips release on intra-group extent
  overlap
--

commit db29180a40cfb6da84a00399363b20ca880d07e0
Author: Ira Weiny <iweiny@kernel.org>

cxl/region: Read existing extents on cxl_dax region probe

This commit reads pre-existing dynamic capacity extents via the Get Dynamic
Capacity Extent List mailbox command during cxl_dax_region_probe() and
surfaces them as tag groups before allowing new Add Capacity events.

> diff --git a/drivers/cxl/core/extent.c b/drivers/cxl/core/extent.c
> index a9be1586922ad..da21db7c49369 100644
> --- a/drivers/cxl/core/extent.c
> +++ b/drivers/cxl/core/extent.c

[ ... ]

> @@ -447,7 +460,7 @@ int cxl_add_extent(struct cxl_memdev_state *mds, stru=
ct cxl_extent *extent,
>  				     &ext_range);
>  		return -EEXIST;
>  	case CXL_EXT_OVERLAP:
> -		return -ENXIO;
> +		return -EEXIST;
>  	case CXL_EXT_NEW:
>  		break;
>  	}

[Severity: Low]
Can returning -EEXIST for CXL_EXT_OVERLAP cause cxl_build_tag_group() to
leak a malformed recovered group on the device?

cxlr_dax_classify_extent() checks chain->group first and returns
CXL_EXT_DUPLICATE or CXL_EXT_OVERLAP for self-overlapping extents within
the group currently being built.  On error, cxl_build_tag_group() tears
down chain->group, so none of those extents are held by the host, but then
treats -EEXIST as a conflict with host-held capacity and skips
cxl_release_recovered().

> diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
> index f6a452f9c8b54..07cb04bf43502 100644
> --- a/drivers/cxl/core/mbox.c
> +++ b/drivers/cxl/core/mbox.c

[ ... ]

> @@ -1421,6 +1422,21 @@ static void extract_tag_group(struct list_head *pe=
nding,
>  	}
>  }
> =20
> +/*
> + * Recovered extents are already the host's: a group the host will not k=
eep
> + * goes back to the device rather than leaking there.
> + */
> +static void cxl_release_recovered(struct cxl_memdev_state *mds,
> +				  const uuid_t *tag, struct list_head *group)
> +{
> +	int rc =3D cxl_send_dc_response(mds, CXL_MBOX_OP_RELEASE_DC, group);
> +
> +	if (rc)
> +		dev_err(mds->cxlds.dev,
> +			"Tag %pUb: failed to release recovered extents (%d); capacity stays a=
ssigned to the host\n",
> +			tag, rc);
> +}

[Severity: Medium]
Should cxl_release_recovered() invalidate CPU caches before sending
CXL_MBOX_OP_RELEASE_DC?

Auto-discovered regions (CXL_REGION_F_AUTO) transition straight to
CXL_CONFIG_COMMIT in cxl_region_attach() without calling __commit() or
cxl_region_invalidate_memregion(), and a recovered tag group can also pull
extents from another active region via extract_tag_group().  Releasing
already-accepted capacity here (or in cxl_online_group() if onlining a
recovered group fails) without invalidating caches first risks dirty
cache-line writebacks after the device reassigns the DPA.

[ ... ]

> @@ -1488,6 +1504,16 @@ static int cxl_build_tag_group(struct cxl_memdev_s=
tate *mds, const uuid_t *tag,
>  	mds->dc_chain.group =3D NULL;
>  	if (tag_group)
>  		cxl_rm_tag_group(tag_group);
> +	/* A fresh group is simply left out of the Add response */
> +	if (!existing)
> +		return rc;
> +	/* A Release DC for what the host holds would free capacity in use */
> +	if (rc =3D=3D -EEXIST || rc =3D=3D -EBUSY)
> +		dev_err(dev,
> +			"Tag %pUb: recovered group repeats a tag or range the host holds; dro=
pping it\n",
> +			tag);
> +	else
> +		cxl_release_recovered(mds, tag, group);
>  	return rc;
>  }

[Severity: Medium]
As reported by Alison Schofield on v1 [1], can cxl_build_tag_group() still
send Release DC for capacity the host holds when a non-conflict error
happens first?

If an earlier extent in the group fails validation with -EINVAL or -ENXIO
(or list_count_nodes(group) > U16_MAX + 1 returns -E2BIG before
cxl_tag_online() is checked), cxl_build_tag_group() jumps to err_discard
before classifying the rest of the group.  Because rc is neither -EEXIST
nor -EBUSY, cxl_release_recovered() sends CXL_MBOX_OP_RELEASE_DC for the
whole group even if a later extent overlaps live host memory or the tag is
already online.

[ ... ]

> +		nr_returned =3D le32_to_cpu(extents->returned_extent_count);
> +		if (nr_returned > max_extent_count ||
> +		    struct_size(extents, extent, nr_returned) > mbox_cmd.size_out) {
> +			dev_err(dev, "Extent list returned %u extents, asked for %u in %zu by=
tes\n",
> +				nr_returned, max_extent_count, mbox_cmd.size_out);
> +			return -EIO;
> +		}
> +		total_read +=3D nr_returned;

[Severity: Medium]
Should cxl_read_extent_list() reject nr_returned > total_expected -
total_read before updating total_read?

Without that bound, a device returning more extents than remaining
total_expected stages excess entries, and if total_expected is near
U32_MAX, total_read and current_index wrap around u32 so the do-while loop
runs indefinitely while allocating list nodes under the global CXL locks.

[ ... ]

> +		for (int i =3D 0; i < nr_returned; i++) {
> +			struct cxl_extent *extent =3D &extents->extent[i];
> +			struct range ext_range;
> +
> +			ext_range.start =3D le64_to_cpu(extent->start_dpa);
> +			ext_range.end =3D ext_range.start +
> +					le64_to_cpu(extent->length) - 1;

[Severity: Medium]
Can a zero-length or wrapping extent underflow ext_range.end before
range_overlaps() runs?

When start_dpa is 0 and length is 0, ext_range becomes [0, U64_MAX] and
matches every decoder's dpa_range.  The tag-group completion loop then
pulls valid extents with the same UUID out of outside into recovered, where
cxl_validate_extent() rejects the zero-length entry with -EINVAL and
cxl_release_recovered() releases those other regions' extents.

> +			dev_dbg(dev, "Processing extent %u/%u %pra (%pUb) seq %u\n",
> +				current_index + i, total_expected, &ext_range,
> +				extent->uuid,
> +				le16_to_cpu(extent->shared_extn_seq));
> +			/*
> +			 * Track extents outside the current decoder's range in
> +			 * order to release its tag group as a whole.
> +			 */
> +			rc =3D stage_pending_extent(range_overlaps(dpa_range, &ext_range) ?
> +						  recovered : outside, extent);
> +			if (rc)
> +				return rc;
> +		}
> +
> +		current_index +=3D nr_returned;
> +	} while (total_expected > total_read);
> +
> +	/* A tag group is recovered whole or released whole: complete each one =
*/
> +	list_for_each_entry(pos, recovered, list) {
> +		import_uuid(&tag, pos->extent.uuid);
> +		if (!uuid_is_null(&tag))
> +			extract_tag_group(outside, &tag, recovered);
> +	}

[Severity: Medium]
Does this completion loop scale quadratically while holding global CXL
locks?

Untagged (null UUID) extents outside dpa_range can never match a tag group,
yet they are still allocated and appended to outside.  The completion loop
then linearly walks outside for every tagged node in recovered without
deduplicating tags, and because extract_tag_group() appends moved nodes to
the tail of recovered, the loop rescans outside for those moved nodes too,
giving O(R * O) work under cxl_memdev_rwsem, mds->dc_chain.lock,
cxl_rwsem.region, and cxl_rwsem.dpa.

[ ... ]

> +	guard(rwsem_read)(&cxl_memdev_rwsem);
> +	if (cxlmd->cxlds)
> +		mds =3D to_cxl_memdev_state(cxlmd->cxlds);
> +	if (!mds)
> +		return -ENXIO;
> +
> +	/*
> +	 * Building a group goes through mds->dc_chain.group, shared with the
> +	 * event path, so hold its lock.  Stage into a private list so an event
> +	 * chain the device left open is not consumed as existing extents.
> +	 */
> +	guard(mutex)(&mds->dc_chain.lock);
> +	/* Held from the list read on: the decoder cannot change region mid-sca=
n */
> +	guard(rwsem_read)(&cxl_rwsem.region);
> +	guard(rwsem_read)(&cxl_rwsem.dpa);

[Severity: Medium]
Can holding global cxl_memdev_rwsem, cxl_rwsem.region, and cxl_rwsem.dpa
across the mailbox pagination and device_add() loops stall concurrent CXL
probing and operations?

cxl_read_extent_list() issues synchronous firmware mailbox round-trips in a
loop, followed by synchronous Release DC responses and device_add() calls
for every recovered group and extent.  Any concurrent writer=E2=80=94such a=
s a
second asynchronously probing region taking cxl_rwsem.region for write in
cxl_dax_region_alloc()=E2=80=94blocks behind this I/O, and rwsem writer fai=
rness
then stalls subsequent readers across unrelated CXL devices.

> +	if (cxled->cxld.region !=3D cxlr_dax->cxlr || !cxled->dpa_res)
> +		return -ENXIO;

[Severity: Medium]
Does __cxl_process_extent_list() also need to check
cxlr_dax->cxlr->cxlr_dax =3D=3D cxlr_dax under cxl_rwsem.region?

When a region is uncommitted or unbound while cxl_dax_region_probe() runs
asynchronously, cxlr_dax_unregister() clears cxlr->cxlr_dax before
cxled->cxld.region or cxled->dpa_res is cleared:

CPU0                              CPU1
commit_store()
  device_release_driver(&cxlr->dev)
    cxlr_dax_unregister()
      cxlr_dax_unpublish()
        cxlr->cxlr_dax =3D NULL
      device_release_driver(&cxlr_dax->dev)
        (waits for probe)         cxl_dax_region_probe()
                                    __cxl_process_extent_list()
                                      cxled->cxld.region =3D=3D cxlr (passe=
s)
                                      cxl_add_pending(..., true)
                                        cxl_validate_extent()
                                          !cxlr->cxlr_dax -> -ENXIO
                                        cxl_build_tag_group()
                                          cxl_release_recovered()
                                            <-- Release DC without flush

Because cxl_add_pending() skips failing groups and returns 0,
__cxl_process_extent_list() also sets extents_scanned =3D true and lets pro=
be
proceed to devm_create_dev_dax() on an already-unpublished cxlr_dax.

[ ... ]

> +	if (!rc && !list_empty(&recovered))
> +		rc =3D cxl_add_pending(mds, &recovered, true);

[Severity: Medium]
Can passing the full region's recovered extent list into a single
cxl_add_pending() call cause O(N^2) recovery stalls under global CXL locks?

With N recovered extents across G tag groups, cxl_add_pending() linearly
scans pending in extract_tag_group() for each group,
cxlr_dax_classify_extent() linearly walks chain->tag_groups and
cxl_dc_groups for every extent, and register_tag_group() linearly scans
cxl_dc_groups for every group=E2=80=94all inside one critical section holdi=
ng
cxl_memdev_rwsem, mds->dc_chain.lock, cxl_rwsem.region, and cxl_rwsem.dpa.

> diff --git a/drivers/dax/cxl.c b/drivers/dax/cxl.c
> index 43eb18c8a035f..ce919113ea1b8 100644
> --- a/drivers/dax/cxl.c
> +++ b/drivers/dax/cxl.c

[ ... ]

> @@ -29,11 +41,23 @@ static int cxl_dax_region_probe(struct device *dev)
>  	if (!dax_region)
>  		return -ENOMEM;
> =20
> -	if (cxlr->mode =3D=3D CXL_PARTMODE_DYNAMIC_RAM)
> +	if (cxlr->mode =3D=3D CXL_PARTMODE_DYNAMIC_RAM) {
> +		/* Unbind returns the groups after the DAX devices, before dax_region =
*/
> +		rc =3D devm_add_action_or_reset(dev, cxl_dax_region_release_extents,
> +					      cxlr_dax);
> +		if (rc)
> +			goto err_remove;
> +
> +		/* Recover extents the device still holds for this region */
> +		rc =3D cxl_region_add_existing_extents(cxlr_dax);
> +		if (rc)
> +			goto err_remove;
> +
>  		/* Add empty seed dax device */
>  		dev_size =3D 0;
> -	else
> +	} else {
>  		dev_size =3D range_len(&cxlr_dax->hpa_range);
> +	}
> =20
>  	data =3D (struct dev_dax_data) {
>  		.dax_region =3D dax_region,
> @@ -42,12 +66,20 @@ static int cxl_dax_region_probe(struct device *dev)
>  		.memmap_on_memory =3D true,
>  	};
> =20
> -	return PTR_ERR_OR_ZERO(devm_create_dev_dax(&data));
> +	rc =3D PTR_ERR_OR_ZERO(devm_create_dev_dax(&data));
> +	if (rc)
> +		goto err_remove;
> +	return 0;
> +
> +err_remove:
> +	cxl_dax_region_remove(dev);
> +	return rc;
>  }

[Severity: Medium]
If devm_create_dev_dax() fails here, won't devres unwind destroy the
pre-existing extents that were just recovered?

cxl_region_add_existing_extents() onlines recovered extents and sets
extents_scanned =3D true before devm_create_dev_dax() runs.  If creating the
seed dev_dax fails, devres invokes cxl_dax_region_release_extents() ->
cxl_dax_region_release_groups(), sending CXL_MBOX_OP_RELEASE_DC for all
recovered extents (and any concurrent add accepted in that window) instead
of leaving post-crash capacity intact.  Keeping devm_add_action_or_reset()
before devm_create_dev_dax() for unbind order but calling
cxl_region_add_existing_extents() after devm_create_dev_dax() succeeds
avoids both the destructive release and premature opening of
extents_scanned.

[1] https://lore.kernel.org/r/aw3zpwoNIvKDl9K_@aschofie-mobl2.lan

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216014157.1795=
9-1-anisa.su887@gmail.com?part=3D11
