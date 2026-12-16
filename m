Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386538;
	b=xA1QP6nADEyeenfUUJ7sGX2mQ0YCHXDAW4Y9Z39mjogw/xJ3IxhcCNthzbIySFF0+gbV
	 ZpR93bMeVmLSCUrtBH9suX7mVjV/ch+GzK9CNSdhoF2B0pUsgsuvgM8PoH5XaLVP6eMKR
	 TlhNAJHzpuu0RqOqplmo8riY0ZwMUcOveeCipDfpkRRlY9FT2RfzGK11aLdF3c2NX4b5P
	 XMfqUe/gvAjjHbDAwKToyzbbS+QgaeI/c1CbD2OKZUEutEkf+lTDKKmG6tPvLFppcjCfB
	 jiKq1ISZwjAh4DGt4HNknImczfXuhSlguJUoWK8WeDOs1f2okPZfcxHWk3a4TlOVaUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386538;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c1q8pjUI5M2TX2EM8xJ8O8duVH76bphkZxryCY2vM4g=;
	b=KJHO9BNOlmc90sj7/aw8oT0lFh8ahIesyq6i+YgZ1r3QnDRmw8zsP5brE0uz7FyvCXd1
	 aQ6f0XQ8LrxzYGI9p78F5N8/ZEPYVVkj53UdxWU/eKYtxtehccU94VMmrLtjRsxuqfPBY
	 mMljB2rigVnoTkxlIEGgZKxBRxFHWVOdB3+w5ArEVnnwgVQErjX8GRgFFE1K6V377Z6H3
	 f1cjG5i+PrhTVZeUTosxT58KEDo1NvU22zd1LjlBRA1DZUGxnbQ+BEvDURSAXTOTpG/vB
	 bFMggueGbRmGbgRa/FGkPUjvMjKJh5KJ0aTIejXqvjPBxOlcrI8RPMYObSCpMIVjWAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iw53/goM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA64606A31D
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 02:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iw53/goM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 166A91F00936;
	Wed, 16 Dec 2026 02:02:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386538;
	bh=c1q8pjUI5M2TX2EM8xJ8O8duVH76bphkZxryCY2vM4g=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=iw53/goMj2ppnct/tw+P7f3W55PAvyYvLhtos2wlKUlLQ51FysXqKbUasRpi4G8mM
	 tYzD3D41wYa21QYI7TIuSlieyIDzrYKXqVhn7Jz8kAFS7HJUMa7A0QEVsWYvTVU8rN
	 nje00Rd2nCGsgU5wWdhZqNg2JigFbktZ5Um6PQPzGtG49DnLzvlKPYb6I3iSIQQeM+
	 BeCbamN/VSfeQPi3p1DU4/zBxVnhjvVsGQ8PkJtE7V+7ZIHetky9p374PUwMwXWds+
	 XI2jfrkLcNXSNSOK2q3CIEgKnFtitEP6n5mqDC96qC8KYdcIVgxqoAufmCrYkpqEpK
	 QDTCTPmtGcZQQ==
Message-ID: <sashiko-outbox-271846@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 13/20] cxl/mem: Read the extent list when the DC
 event log overflows
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anisa Su" <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org
In-Reply-To: <20261216014157.17959-14-anisa.su887@gmail.com>
References: <20261216014157.17959-1-anisa.su887@gmail.com>
 <20261216014157.17959-14-anisa.su887@gmail.com>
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
Date: Wed, 16 Dec 2026 02:02:17 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] cxl: exact extent matching in cxl_unlisted_group() panics on
  coalesced extents
- [Medium] cxl: O(N * M) scan without cond_resched() in
  cxl_unlisted_group() under locks
- [Medium] cxl: cxl_dc_resync() silently skips forced-release check on
  extent read error
- [Medium] cxl: deferred chain abort in cxl_dc_resync() corrupts DCD
  event chains
- [Medium] cxl: log_lock dropped before cxl_dc_resync() races with DCD
  event handlers
- [Low] cxl/mem: unbounded extent count and u32 overflow in
  cxl_read_extent_list()
- [Low] cxl/mem: global region lock held across retry loop in
  cxl_dc_resync()
--

commit 2730bcf75d434e6cdc6901f3848efda4721bf434
Author: Anisa Su <anisa.su@samsung.com>

cxl/mem: Read the extent list when the DC event log overflows

This commit reads the device's Dynamic Capacity extent list after a DC
event log overflow and panics if any online host extent is missing from
the list.

> diff --git a/drivers/cxl/core/extent.c b/drivers/cxl/core/extent.c
> index da21db7c49369..1a722e3c2d16d 100644
> --- a/drivers/cxl/core/extent.c
> +++ b/drivers/cxl/core/extent.c
> @@ -537,6 +537,38 @@ int cxl_resolve_extent(struct cxl_memdev_state *mds,=
 struct cxl_extent *extent,
>  	return -ENXIO;
>  }
> =20
> +/*
> + * First online group of @mds with an extent missing from @listed, the
> + * device's extent list, or NULL.
> + */
> +struct cxl_dc_tag_group *cxl_unlisted_group(struct cxl_memdev_state *mds,
> +					    struct list_head *listed)
> +{

[ ... ]

> +	lockdep_assert_held(&cxl_rwsem.region);
> +
> +	guard(mutex)(&cxl_dc_group_lock);
> +	list_for_each_entry(group, &cxl_dc_groups, node) {
> +		if (group->cxlr_dax->cxlmd !=3D mds->cxlds.cxlmd)
> +			continue;
> +		xa_for_each(&group->dc_extents, idx, dc_extent) {
> +			struct range *r =3D &dc_extent->dpa_range;
> +
> +			list_for_each_entry(pos, listed, list)
> +				if (le64_to_cpu(pos->extent.start_dpa) =3D=3D r->start &&
> +				    le64_to_cpu(pos->extent.length) =3D=3D range_len(r))
> +					break;
> +			if (list_entry_is_head(pos, listed, list))
> +				return group;

[Severity: Medium]
Will this strict equality check panic on coalesced or split extents?

The host stores each Add Capacity extent individually in group->dc_extents,
while a spec-compliant DCD device may coalesce contiguous DC blocks or
report them split at DC block boundaries in Get Dynamic Capacity Extent
List.  When that happens, cxl_unlisted_group() returns a non-NULL group and
cxl_dc_resync() calls panic() on a healthy host.

Unlike cxl_resolve_extent() above, this also skips comparing
pos->extent.uuid against group->uuid, so an extent at the same DPA with a
different tag UUID would go unnoticed.  Checking full range coverage
(rejecting zero-length or wrapped ranges) along with the tag UUID would
handle both.

> +		}
> +	}

[Severity: Medium]
Can this O(N * M) scan stall the CPU and block CXL operations host-wide?

cxl_unlisted_group() walks the linked list of kmalloc-allocated nodes in
listed for every online extent in group->dc_extents without cond_resched(),
while holding device_lock(&cxlmd->dev), mds->dc_chain.lock, host-wide
cxl_rwsem.region, and host-wide cxl_dc_group_lock.  It runs synchronously
from cxl_event_thread() (registered with IRQF_SHARED | IRQF_ONESHOT).

With extent lengths down to PMD_SIZE (2 MiB), a large DCD device can hold
tens of thousands of extents, causing long CPU stalls (risking soft lockups
on non-preemptible kernels), blocking CXL region writers and DCD handling
across unrelated devices, and delaying other event logs sharing the IRQ.
Sorting the listed extents or indexing them by DPA would avoid the
quadratic scan.

> diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
> index 08e741a27aa98..56a891233a358 100644
> --- a/drivers/cxl/core/mbox.c
> +++ b/drivers/cxl/core/mbox.c

[ ... ]

> @@ -1937,8 +1940,10 @@ static void cxl_mem_get_records_log(struct cxl_mem=
dev_state *mds,
>  				cxl_handle_dcd_event_records(mds, &payload->records[i]);
>  		}
> =20
> -		if (payload->flags & CXL_GET_EVENT_FLAG_OVERFLOW)
> +		if (payload->flags & CXL_GET_EVENT_FLAG_OVERFLOW) {
>  			trace_cxl_overflow(cxlmd, type, payload);
> +			resync |=3D type =3D=3D CXL_EVENT_TYPE_DCD;
> +		}
> =20
>  		rc =3D cxl_clear_event_record(mds, type, payload);

[Severity: Medium]
Can deferring cxl_dc_chain_abort() until after the drain loop corrupt DCD
event chains?

When a batch sets CXL_GET_EVENT_FLAG_OVERFLOW, cxl_clear_event_record()
immediately frees log slots while the do-while loop keeps draining.  If the
overflow truncated an open More-chain and the device enqueues a new DCD
record of the same event_type into the freed slots, handle_dcd_chain_event()
only checks chain->event_type !=3D event->event_type, so it splices the
post-overflow record onto the truncated pending_extents and commits it
before cxl_dc_resync() runs.

Conversely, if a valid new More-chain opens (MORE=3D1) in a later drain-loop
iteration, cxl_dc_resync() aborts it once the loop ends, causing its later
MORE=3D0 closing record to be accepted alone as a partial tag group.  If an
open chain already had mds->dc_chain.discard set and its closing MORE=3D0
record arrives after draining, cxl_dc_chain_abort() clears discard
prematurely so that trailing record is processed as a standalone chain.

[ ... ]

> @@ -1950,6 +1955,8 @@ static void cxl_mem_get_records_log(struct cxl_memd=
ev_state *mds,
>  	} while (nr_rec);
> =20
>  	mutex_unlock(&mds->event.log_lock);
> +	if (resync)
> +		cxl_dc_resync(mds);
>  }

[Severity: Medium]
Does releasing mds->event.log_lock before cxl_dc_resync() race with
concurrent DCD event handlers?

handle_dcd_chain_event() drops device_lock and mds->dc_chain.lock after
each MORE=3D1 record, so mds->event.log_lock is the only lock serializing
multi-record chains across concurrent callers (such as multiple
cxl_event_thread() IRQ handlers or cxl_event_config() during probe):

CPU0 (cxl_event_thread)           CPU1 (cxl_event_thread)
cxl_mem_get_records_log()
  mutex_unlock(&event.log_lock)
                                  cxl_mem_get_records_log()
                                    mutex_lock(&event.log_lock)
                                    handle_dcd_chain_event() (MORE=3D1)
                                      lock(cxlmd, dc_chain)
                                      stage record 0
                                      unlock(dc_chain, cxlmd)
cxl_dc_resync()
  lock(cxlmd, dc_chain)
  cxl_dc_chain_abort()  <-- aborts CPU1's active chain
  unlock(dc_chain, cxlmd)
                                    handle_dcd_chain_event() (MORE=3D0)
                                      accepts record 1 standalone

This sends a spurious empty Add response (or drops a Release prefix) and
then accepts record 1 as a standalone partial tag group; in the opposite
order, CPU1 can splice new records onto CPU0's stale pre-overflow chain
before cxl_dc_chain_abort() runs.  Calling cxl_dc_resync() while still
holding mds->event.log_lock keeps the same lock order already used by
handle_dcd_chain_event().

[ ... ]

> @@ -2604,6 +2611,43 @@ int cxl_process_extent_list(struct cxl_dax_region =
*cxlr_dax)
>  	return rc;
>  }
> =20
> +/*
> + * Records were lost to a DC event log overflow (CXL r4.0 9.13.3).  A lo=
st
> + * add is still pending on the device and a lost release is still listed=
, so
> + * only a forced removal changes what the host may use: capacity the host
> + * holds that the device no longer lists.
> + */
> +static void cxl_dc_resync(struct cxl_memdev_state *mds)
> +{

[ ... ]

> +	guard(device)(&mds->cxlds.cxlmd->dev);
> +	guard(mutex)(&mds->dc_chain.lock);
> +
> +	/* The lost records may be the rest of an open chain: drop it too */
> +	if (!list_empty(&mds->dc_chain.pending_extents) ||
> +	    mds->dc_chain.discard)
> +		cxl_dc_chain_abort(mds);
> +
> +	guard(rwsem_read)(&cxl_rwsem.region);
> +
> +	do {
> +		drop_extent_group(&listed);
> +		rc =3D cxl_read_extent_list(mds, &all, &listed, &unused);

[Severity: Low]
Can a buggy device cause unbounded slab allocation or a u32 wraparound in
cxl_read_extent_list()?

drivers/cxl/core/mbox.c:cxl_read_extent_list() {
    ...
			total_expected =3D le32_to_cpu(extents->total_extent_count);
    ...
		total_read +=3D nr_returned;
    ...
		current_index +=3D nr_returned;
	} while (total_expected > total_read);
}

cxl_read_extent_list() places no upper bound on total_expected and
kmallocs a struct cxl_extent_list_node for every extent while holding
cxl_rwsem.region, mds->dc_chain.lock, and device_lock(&cxlmd->dev).  A
device reporting total_expected near U32_MAX can drive unbounded slab
allocation until OOM or wrap total_read and current_index past U32_MAX so
the loop never terminates.

> +	} while (rc =3D=3D -EAGAIN && --retry);

[Severity: Low]
Should cxl_dc_resync() drop cxl_rwsem.region, mds->dc_chain.lock, and
device_lock between -EAGAIN retries?

Holding all three locks across up to CXL_READ_EXTENT_LIST_RETRY full
multi-command mailbox reads starves concurrent CXL region writers
host-wide as well as device operations on cxlmd, whereas
cxl_process_extent_list() above releases the locks on every -EAGAIN
attempt in __cxl_process_extent_list().

> +
> +	if (rc)
> +		dev_err(dev, "DC extent list not read after log overflow: %d\n", rc);
> +	else if (cxl_unlisted_group(mds, &listed))
> +		panic("%s: DC capacity forcibly released\n", dev_name(dev));

[Severity: Medium]
Is it safe to skip the forced-release check when cxl_read_extent_list()
fails?

cxl_mem_get_records_log() has already called cxl_clear_event_record() on
the overflowed batch, so the device will not re-notify the host.  During
the extent-churn burst that caused the overflow, ten immediate retries with
no delay can easily exhaust -EAGAIN (or hit -ENOMEM), leaving online DC
extents mapped without scheduling a retry or fencing capacity that the
Fabric Manager may have forcibly released and reassigned to another host.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216014157.1795=
9-1-anisa.su887@gmail.com?part=3D13
