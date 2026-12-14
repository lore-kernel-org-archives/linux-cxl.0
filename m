Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283179;
	b=tgOg2I/h/bnF4KlzZ0MFd3SYZypnLIJWftGUBqAukU29Mdn0go9wEh4TKH1SCEHJ5fZJ
	 ZUx8Y5UDW4xYRpIz6oC56wDJ9uUfxEpdY4xkhnfsPQWBcR7D3vn1aHqoNPQVXLX210XqM
	 Ebu8T4a/vJCC+UJgxI54Co8DB99DBSc/qpR+kJdKDipuFrsQXDGlNFUaxaenbFW0O9h0I
	 SZJ/XYfNlqEkrneRl/4CaLHwIeaE4zZjKMG3Ap597i0a/HFJAL2l++fM7R7yQBS4rt+ha
	 PiDCIOtJicMeE99g44uZMjExCGOEGRkt+sKH30ij80uWFg++Pck1fnsS8fL5Cjo9BXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NFQCBRBnkge7rB96kevWvQRxuyT/jwFpftOULmoLfGo=;
	b=Ytqea8hx3ICJvYfD4cKcJpliTVGaU84oe4Hq6MNgZP9iTr8eQ51D9y6x84vm+qJvc5tG
	 w83OmRhXN23Vsmjso9agqhucTmSoxicyAyP4Go1MRWkKkcHUI4eL6HWt9ne42CHkZK+Me
	 LixE2gwVDAMP8hG/0C9jlEQXLwNcuYfdrRek37vHxX9eTxDRSVT704oQIsc0U4Smjazvw
	 m8ew4MZEgOiZ4FhmTJymLztzZCZPq+MEecCWO/Ht1h9tXchuOd2kNMm5h0uJSkh1clHXz
	 CQOmR7Wv0bQDo0ESRorWh6IdinDpqy/12GAzNYUFeAfFuObRCTrT+Ag9t5Zm4NyfwvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wlHEB8Na;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 223BF606A31D
	for <linux-cxl@vger.kernel.org>; Mon, 14 Dec 2026 21:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 223BF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wlHEB8Na
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-387486ad5abso7272757eec.0
        for <linux-cxl@vger.kernel.org>; Mon, 14 Dec 2026 13:19:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797283178; x=1797887978; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NFQCBRBnkge7rB96kevWvQRxuyT/jwFpftOULmoLfGo=;
        b=wlHEB8Na6ioc1QET07OFVIWWjUt0pKBghL4ds2mhvA8ysojZEe4cTG5yy0gHgSEC+k
         2W+Z6Di3+66Xtcvk3xZeGZwJsGah+O2AQlWtKiQVT5MjGc/Ef/1Y+igUKEJUkPwU2sGk
         xnv3ljqp0eGXfEMtFr3EQ5DniWplOtIj4AsOJB4kQYiTv5thT71lSmbDL5fwj0F2W5+t
         KdWXS6LZMfAosnqQtj5Bd4kBNOaDo1/rOESxSf0+FfQ4n13AvgZPDJmdmB6O+Xs6ejFc
         591EfVTQNFuEf9hpXVAw7mnTWDc/phd7vmsxRKM5v7McVA7EDe56OxVerrl8Ur14c0tP
         VbDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283178; x=1797887978;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NFQCBRBnkge7rB96kevWvQRxuyT/jwFpftOULmoLfGo=;
        b=qZq1zVicefcPGsrJMQoBFF82+WcDNAU80tFhUuZnDlfgaB/zt+3Q8xeg6uF/XG8rer
         Axkgz7HmNLMRTZTzCYo/PUrDuZMnk7+vLszlM+if5ZoSLvN1Gamad2T0z8iQK6CP3ptG
         rqHi88/gSIe2o0OpISIpi7cSlbXYSID8kj3BhPTVylFRBAvDf7fwVnG7fU6tEc5s1CfL
         QmH8jQMwrnu+TIyOr0+tfeUYV2KVWaL7J4vpRAXJV/gfVIgNEPiBj6LV+bDoiCdDNwzE
         sdyWn7fDm+jzvElfocvTlEzsvojBg+lWsEd2O66k5uySzabdSzo+K3cXQeyhyS1fICdZ
         t5JQ==
X-Forwarded-Encrypted: i=1; AL+hErGxoYrQWX7Kez8eKG+T2xPjmORXRqxl25+4K8fR5PMHEdob6x5cVaG2CvxJjw1wFK1TYI9O4NIuB08=@vger.kernel.org
X-Gm-Message-State: AB4q+uElvO6fgXk0Gl4D2O/O8zTrUM7F7OQNeAuYidN2PPXu0XPwfxN7
	I9ZD7uzvrCp2/8VlNcOdT0KrotcT0PMfpUzoZ+PGU0dEMDHY8pyDtyNB
X-Gm-Gg: AZFdTZdXWNLH7sXjGMxlqs/8ONcrZIGd+/iy8Ax23g9Y9dELk5tcWhGxymMPrQeTQGG
	UJhVkmBAo6Fh40LTUNH+tWu2fvWSzR2F0t+Yjv7o/qvNd2hsaFobDu/cuUHzCODR3OPJ2sZkvKJ
	EWfVfpzDTowMSA76JUMgqarEn6YtaXgafvR3t1rC4Sr+W0c84yJ+J96/Jihx53WQ7WCoMVxwZrK
	/J2zo4LzmKVT0PGDJgsdwysL1Oe210LP9sW/7s8pugVjFxDHA5IvF1lR2A8OeSAxNokHOhBCPa8
	Ufr6DLf9ZZvva2Ct0uvVNhQD8GtmnM19HPBNDiM6lMcq6NlWvYt/NoMC8h0ToeN5AoiTOJjm5bS
	ikhC4wE8dXLtAgzTGDqShin0A6nPgn6w7PrcoAAczcJKEEKLGAQPHqwKlkrRSRr0nv/I4bfUNXU
	7YssstsA2V/gsTRM7r833tUZbI4+FHK0hDo0nPd9B7M0/+FjPbgCr1aJwZj8vj/f1sK2yyVN2IZ
	ClzmAGxIw9a5vVAOLRPX8UKV8G3XTTn28flcoYptWhdYqvFIFrk7brny2DwwiYX9Jo7kfj7u3gP
	Wsj01XRtXLVIHpmp3BDZ/qI23PklHGaZBJA/IVEuNIV96ka0s+QH5lGPD6I=
X-Received: by 2002:a05:7301:5f16:b0:389:a95f:28ed with SMTP id 5a478bee46e88-389f6393dbdmr10206163eec.11.1797283178008;
        Mon, 14 Dec 2026 13:19:38 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm46424749eec.14.2026.12.14.13.19.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:19:37 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Tue, 15 Dec 2026 06:21:14 +0900
To: Richard Cheng <icheng@nvidia.com>
Cc: Anisa Su <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org,
	nvdimm@lists.linux.dev, linux-kernel@vger.kernel.org,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Davidlohr Bueso <dave@stgolabs.net>, Ira Weiny <iweiny@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Fan Ni <nifan.cxl@gmail.com>, Li Ming <ming.li@zohomail.com>,
	Benjamin Cheatham <benjamin.cheatham@amd.com>,
	Gregory Price <gourry@gourry.net>
Subject: Re: [PATCH v1 11/14] cxl/extent: Handle DC Release Capacity events
Message-ID: <ayBdyrsWH4VDWq1N@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-12-anisa.su@samsung.com>
 <avVq11dobEgbxaC_@MWDK4CY14F>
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
In-Reply-To: <avVq11dobEgbxaC_@MWDK4CY14F>

On Thu, Nov 12, 2026 at 03:34:03PM +0800, Richard Cheng wrote:
> On Thu, Nov 05, 2026 at 08:02:35AM +0800, Anisa Su wrote:
> > From: Ira Weiny <iweiny@kernel.org>
> > 
> > Replace the ack-all stub for Release Capacity chains with the real
> > teardown.
> > 
> > Similar to add capacity events, Release Capacity records arrive as a
> > More-chain and are staged in mds->dc_chain until the chain closes;
> > a chain whose closing record never arrives is dropped by the 20s
> > watchdog without a response.
> > 
> > A tag group is one logical allocation, so a well-behaved fabric manager
> > is expected to release all members of a tag group together.  However,
> > CXL r4.0 Section 8.2.10.9.9.4 permits the host to issue an "unsolicited
> > release" of extents not corresponding to any event.  So as a generous
> > policy, the kernel releases all members of a tag group upon receiving a
> > Release Capacity record containing any member of the group.
> > 
> > Extents are matched to what the host owns by DPA range and tag.  An
> > extent not matching any host-owned extent is acknowledged for release
> > so the device knows the host is not using it.  An extent that overlaps
> > owned capacity without matching any host-owned extent by tag and DPA is
> > left out of the response so the device keeps the capacity for the host
> > and must retry.
> > 
> > Extents are not usable until exposed through DAX.  The DAX series that
> > adds that capability also adds the check that an extent is not in use
> > before it is released.
> > 
> > Everything a chain releases is acknowledged in the Release Dynamic
> > Capacity response (opcode 4803h), split across several commands chained
> > with the More flag when the extent list outgrows the mailbox payload.
> > 
> > Based on an original patch by Navneet Singh.
> > 
> > Signed-off-by: Ira Weiny <iweiny@kernel.org>
> > Co-developed-by: John Groves <John@Groves.net>
> > Signed-off-by: John Groves <John@Groves.net>
> > Co-developed-by: Anisa Su <anisa.su@samsung.com>
> > Signed-off-by: Anisa Su <anisa.su@samsung.com>
> > Tested-by: Wonjae Lee <wj28.lee@samsung.com>
> > Tested-by: Junhee Park <jh9934.park@samsung.com>
> > Tested-by: Heesoo Kim <habil.kim@samsung.com>
> > ---
> >  drivers/cxl/core/core.h   |  21 ++++++++
> >  drivers/cxl/core/extent.c | 103 +++++++++++++++++++++++++++++++++++
> >  drivers/cxl/core/mbox.c   | 109 ++++++++++++++++++++++++++++++++++++--
> >  3 files changed, 229 insertions(+), 4 deletions(-)
> > 
> > diff --git a/drivers/cxl/core/core.h b/drivers/cxl/core/core.h
> > index b7f8886db498..f0edd0100c72 100644
> > --- a/drivers/cxl/core/core.h
> > +++ b/drivers/cxl/core/core.h
> > @@ -79,6 +79,11 @@ void kill_regions(struct cxl_root_decoder *cxlrd);
> >  
> >  int cxl_add_extent(struct cxl_memdev_state *mds, struct cxl_extent *extent,
> >  		   u16 seq_num);
> > +int cxl_resolve_extent(struct cxl_memdev_state *mds, struct cxl_extent *extent,
> > +		       struct cxl_region **cxlrp,
> > +		       struct cxl_dc_tag_group **groupp);
> > +int cxl_release_tag_group(struct cxl_region *cxlr,
> > +			  struct cxl_dc_tag_group *group);
> >  bool cxl_tag_already_committed(const uuid_t *tag);
> >  int online_tag_group(struct cxl_dc_tag_group *group);
> >  bool rm_tag_group(struct cxl_dc_tag_group *group);
> > @@ -101,6 +106,22 @@ static inline int cxl_add_extent(struct cxl_memdev_state *mds,
> >  	return -ENXIO;
> >  }
> >  
> > +static inline int cxl_resolve_extent(struct cxl_memdev_state *mds,
> > +				     struct cxl_extent *extent,
> > +				     struct cxl_region **cxlrp,
> > +				     struct cxl_dc_tag_group **groupp)
> > +{
> > +	*cxlrp = NULL;
> > +	*groupp = NULL;
> > +	return -ENXIO;
> > +}
> 
> Hi Anisa, Ira,
> 
> Release lookup should be able to distinguish "no owned capacity" from
> "teardown ist still in progress".
> 
> In patch 6, it clears "cxlr->cxlr_dax" before driver cleanup finishes.
> During that window, cxl_resolve_extent() returns -ENXIO, and cxl_rm_pending()
> treats the extent as untracked and ack its release. The missing pointer
> doesn't establish that DAX has finished stopping access to the memory.
> 
Sorry for the delay. This is fixed in v2 as follows:

The release lookup no longer goes through cxlr->cxlr_dax, so the pointer
being cleared during teardown can no longer make an onlined extent look
like it is untracked. Instead, tag groups are moved to a single
host-wide list, instead of having both a list of tag groups and the
per-cxl_dax_region xarray (cxlr_dax->dc_extents xarray).

v2 has teardown and device-initiated release serialized with cxl_rwsem.region,
so they cannot be interleaved. Teardown unbinds the dax driver, then
cxl_dax_region_release_groups() takes the write lock, invalidates cached
lines and sends Release DC response.
cxl_rm_pending() grabs the read lock, so either teardown or
device-initiated release must complete atomically before the other.

> CXL should remain responsible for the capacity until it's safely returned.
> DAX should stop new claims and finish stopping existing access.
> 
> The release path needs to recognize that teardown is in progress and leave
> the release to the teardown owner. Removing the lookup entry alone must
> not authorize returning the capacity.
> 
> Best regards,
> Richard Cheng.
> 
Thanks,
Anisa

> 
> 
> > +
> > +static inline int cxl_release_tag_group(struct cxl_region *cxlr,
> > +					struct cxl_dc_tag_group *group)
> > +{
> > +	return -ENXIO;
> > +}
> > +
> >  static inline int online_tag_group(struct cxl_dc_tag_group *group)
> >  {
> >  	return 0;
> > diff --git a/drivers/cxl/core/extent.c b/drivers/cxl/core/extent.c
> > index 4a59db823af4..1873a3dfe8e0 100644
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
> > +
> > +	cxlr = cxl_dpa_to_region(cxlmd, start_dpa, &cxled);
> > +	if (!cxlr)
> > +		return -ENXIO;
> > +
> > +	cxlr_dax = cxlr->cxlr_dax;
> > +	if (!cxlr_dax)
> > +		return -ENXIO;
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
> > +
> > +/**
> > + * cxl_release_tag_group() - tear a tag group down for a device release
> > + * @cxlr: region owning the group
> > + * @group: the group to release
> > + *
> > + * The caller acknowledges the group to the device as a whole; the group is
> > + * dropped without a Release DC of its own.
> > + *
> > + * Return: 0 when the group is gone, negative when the caller must leave it
> > + * intact and let the device retry.
> > + */
> > +int cxl_release_tag_group(struct cxl_region *cxlr,
> > +			  struct cxl_dc_tag_group *group)
> > +{
> > +	int rc;
> > +
> > +	/*
> > +	 * Invalidate CPU caches for the region before releasing the capacity
> > +	 * back to the device so it cannot reassign the range while stale
> > +	 * cached data lingers.  On failure do not release: leave the tag
> > +	 * group intact and let the device retry.
> > +	 */
> > +	rc = cxl_region_invalidate_memregion(cxlr);
> > +	if (rc)
> > +		return rc;
> > +
> > +	/*
> > +	 * An unbinding dax region has already collected the group's devres
> > +	 * teardown; let that finish the release rather than race it.
> > +	 */
> > +	if (!rm_tag_group(group))
> > +		return -EBUSY;
> > +	return 0;
> > +}
> > +
> >  /* The group's device may already be visible: readers walk the xarray under RCU */
> >  static void cleanup_pending_dc_extent(struct dc_extent *dc_extent)
> >  {
> > diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
> > index 0fa501f5800c..c3236fe9e7c5 100644
> > --- a/drivers/cxl/core/mbox.c
> > +++ b/drivers/cxl/core/mbox.c
> > @@ -1747,6 +1747,109 @@ static int cxl_add_pending(struct cxl_memdev_state *mds,
> >  				    pending, total_accepted);
> >  }
> >  
> > +/*
> > + * Tear @group down and queue every member on @acks.  Members are queued
> > + * before rm_tag_group() frees them; on failure nothing is queued and the
> > + * group stays intact for the device to retry.  Returns the number queued.
> > + */
> > +static int cxl_release_group(struct cxl_region *cxlr,
> > +			     struct cxl_dc_tag_group *group,
> > +			     struct list_head *acks)
> > +{
> > +	LIST_HEAD(members);
> > +	int cnt, rc;
> > +
> > +	cnt = stage_group_release(group, &members);
> > +	if (cnt < 0)
> > +		return cnt;
> > +
> > +	rc = cxl_release_tag_group(cxlr, group);
> > +	if (rc) {
> > +		drop_extent_group(&members);
> > +		return rc;
> > +	}
> > +
> > +	list_splice_tail(&members, acks);
> > +	return cnt;
> > +}
> > +
> > +/*
> > + * Flush a staged Release chain.
> > + *
> > + * A tag group is one logical allocation: naming any extent of a group
> > + * releases the whole group, and members the chain did not name go back as
> > + * an unsolicited release (CXL r4.0 9.13.3).  Each extent is decided on its
> > + * own, so a group that refuses teardown, or an extent that overlaps owned
> > + * capacity without naming an owned extent, is held for the device to retry
> > + * while the rest proceed.  Extents the host is not tracking at all (no
> > + * region, no dax region, or nothing owned in range) hold no capacity here
> > + * and are acknowledged as named.
> > + *
> > + * Everything released is acknowledged together in the Release DC response
> > + * once the chain is flushed (split across More-chained commands when the
> > + * list outgrows the mailbox payload), so a sharable tag is always returned
> > + * whole (CXL r4.0 8.2.10.9.9.4).
> > + */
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
> > +
> > +	list_for_each_entry(pos, pending, list) {
> > +		struct cxl_dc_tag_group *group;
> > +		struct cxl_region *cxlr;
> > +		struct range r;
> > +
> > +		rc = cxl_resolve_extent(mds, pos->extent, &cxlr, &group);
> > +		if (rc == -ENXIO)	/* sibling of a group released above */
> > +			continue;
> > +		if (rc) {
> > +			r.start = le64_to_cpu(pos->extent->start_dpa);
> > +			r.end = r.start + le64_to_cpu(pos->extent->length) - 1;
> > +			dev_warn_ratelimited(dev,
> > +					     "DC release %pra (%pUb) names no owned extent; holding for retry\n",
> > +					     &r, pos->extent->uuid);
> > +			continue;
> > +		}
> > +
> > +		rc = cxl_release_group(cxlr, group, &acks);
> > +		if (rc < 0) {
> > +			dev_dbg(dev, "DC release of tag %pUb deferred: %d\n",
> > +				&group->uuid, rc);
> > +			continue;
> > +		}
> > +		cnt += rc;
> > +	}
> > +
> > +	/* Updated Extent List Size shall be > 0 (CXL r4.0 Table 8-352) */
> > +	rc = 0;
> > +	if (cnt)
> > +		rc = cxl_send_dc_response(mds, CXL_MBOX_OP_RELEASE_DC, &acks,
> > +					  cnt);
> > +
> > +	/* The caller frees @pending; hand the acknowledged entries back */
> > +	list_splice(&acks, pending);
> > +	return rc;
> > +}
> > +
> >  static int handle_dcd_chain_event(struct cxl_memdev_state *mds,
> >  				  struct cxl_event_dcd *event)
> >  {
> > @@ -1793,10 +1896,8 @@ static int handle_dcd_chain_event(struct cxl_memdev_state *mds,
> >  
> >  	if (event->event_type == DCD_ADD_CAPACITY)
> >  		rc = cxl_add_pending(mds, &chain->pending_extents);
> > -	else	/* Nothing is tracked yet: acknowledge every release */
> > -		rc = cxl_send_dc_response(mds, CXL_MBOX_OP_RELEASE_DC,
> > -					  &chain->pending_extents,
> > -					  list_count_nodes(&chain->pending_extents));
> > +	else
> > +		rc = cxl_rm_pending(mds);
> >  	clear_pending_extents(mds);
> >  	return rc;
> >  }
> > -- 
> > 2.43.0
> > 
