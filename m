Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295427;
	b=SUO934dTWyGsPirH5OJrTod7HW9GRxLlbN7fhgM7NSWXQMyzdcho3goOM6wWr66lexxD
	 4oGWnl2He6Df+DPZm+P3wRj+aW9tS3EE04aqYaIqJgefwvoCRonX+qqotTYix1gT94Ty2
	 avgJA0w2yuBBoApRtGDj1Dxqj/lm+tRCcuzuqhShIKsUvA7R6l6u561T5p6VXh7mbwocm
	 eSrMtSnEHtrBWqVmZRMiBd97LOol1tBao/Jp9EGZxXff0JUhAx/4fldnSTFI0zBfzuHRH
	 R8WoiWspHgArHF4/XQuqAtrMxP4HLRu+hVmBiZ1zYlJnKkEmRQhdFw3+5NJn51ml29A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UnxN1uTudNE9c05A/98ey1s1G4lquSIgNONzvXVb9vo=;
	b=fxNLpTWjihhD+YZgMwbBonxNs6bV3ehdVKG4lI/YeYh1GaX7+yxK2F41BH3rwgN2Q5p4
	 0Ab9OSmhqO3IXyf2+Jwa8xd5ZP/v4/yKtFOZJox9W2VLKy6xyxXm/MouMPqESfDIL2rZg
	 Qbi3c2rymolHJJLt54yAUH86gm3T0YzPkfTp1gBoJk+xsHBE7/MS1Q6Jg9yV4/8rl9KCW
	 xdMf2iJErbiGrGyEKTKdCnEEmGw0gBqijECUg51jRNiHO7M+1y0Pzyqzt3nYcdTpLZWPV
	 OcnxisdQ7qA4HAYkZ2yR2jThBhuoIHvRDLs0odsMSc8UcyHfww1KpLHIWXdsRZ2PMIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+NpPl4i;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C051606A32F
	for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 00:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C051606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+NpPl4i
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-385c497bf94so407888eec.1
        for <linux-cxl@vger.kernel.org>; Mon, 14 Dec 2026 16:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797295426; x=1797900226; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UnxN1uTudNE9c05A/98ey1s1G4lquSIgNONzvXVb9vo=;
        b=X+NpPl4ioV8giRyDzUhGSKW2yVhvrLAZKp9NUSBVXG9IG5dGDRIfBaGgsJhK/vVaJS
         +PWD7skLOw2mXmnhy4NiwAltHnOOUUyxAN34keu3ebOVEXq4sYxvyGVPaXNjUglpLFLY
         HZ+M9pAFIfyKp2Vyqk523itGGIr9BmZ1Y3EV6eDn51WtERlraQTBK7UlrwNHoyBe0mT+
         wZlz9UlJwL0aBNpZ10ISumknu3x3RqVQplPyPCjqo8+BaMFLDKS6mtZHQEuEsE4wBWXd
         FsgXjBkzuoRtkgIRfjq0IKuwcHauKKdFkSMOV2sGGCyY3CPi2pWS4D5E7qScO4OZ6PJk
         XLJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797295426; x=1797900226;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UnxN1uTudNE9c05A/98ey1s1G4lquSIgNONzvXVb9vo=;
        b=glJJybx9RSEab+RKeWVxlSWxWejrPHhdFR9TvmULi4/IqHYy/DeHz4/k8r09Yyu0AR
         /ZSLuuGBb9aXEmc+h1c7aCyzANmI66ogG/HB3MWLISB6wBRTu+rf3lfqHyH2fToUO8jk
         rimcmfrGQbZYxFS7XJKlTj9cjpOKp1X3SF1IQtG2QmtRZy0UIAsRQ4yivyuiohTvsXcz
         CY1FT7Wn83pR8xSTPIuN+3kiSaFWkLqPIw3xJ1jMBgWHwX2pXQVLDWrmCZWKGbdVnpdS
         uCr3YlytjpGJN8Koa4nDZWsmDvrYopdF6HKyM5tunTd6HOH/tgVC4B7O4LdNcj7YvPWL
         h/FQ==
X-Forwarded-Encrypted: i=1; AL+hErHgD/UpYzRMD3bmvd1W4VkWWpzku9ac73gzKNRuSS7G6dkH+FxvNFsgu2/uSDxqxwbu55oiGMkTu7o=@vger.kernel.org
X-Gm-Message-State: AB4q+uENs9soUa/LrRYpnU1zbXcJZwsNaIEDe0LkS0FHz4jpBaePx3nT
	x+R/+/eEgKUjhzLpZ9yRGdKDQDe1FrcU94cP/k5xXrHwuSpToZwLeq2o
X-Gm-Gg: AZFdTZc5+I4AGmwnEDnAEJ+28azsLafcTRFQ5mX0q3ffeeGLx+Y6rZc9dllIvIs0b4l
	C9P+5POFvzx+5e4Crey5XhZ+4AKiNAW8hUN6dOACAcdVnZhI0ljStMkcNFim+PZ2zcvcHvSqALA
	j572pHFWdhhjzYSDU6Rx57j+rs+jhFPvUf5/J2emRXhw0NtAo7LyVUkKRX1ydKCWXXhkdfC/SWC
	mc6NRtg+gijAf9r7TP88LY4omcrSDcNHRsiUdt2NwUkK8lVTqIYXeEDFHZ5k0sxfTzXEWviYv5y
	xeKSbUoZyUH2635D2MhnfJM0XScS82FUoutDeNsa+yLZCK4BEdmIqRGnyuqBtGSY3gDuHyYDPEX
	h1hz8FDycHJUmBCe9iXQOfmufk9KE6dn06pc7fvLVYQ/HmLuwKGIqApyDxpW4JFdoSCX1ZiGvnw
	RE24TP9ixHdTGvijTtZOj0Q0mRLVyy0TNcOHtuYZ43i0zw9pSdpME4fwIuM5F2lDJ37F/Jfb9zV
	8DIc/nt1ovQfwsIOqcahTWxi3vpeYLxfakECrGqEm7JPN465IfqGg7LHth0+1un64qv0XEZBVYM
	IsUpCIuv0UiyuIm3WbNwnXiRCQC1RtCLQ3e6oVhuV09FimStckt+lX0B0SA=
X-Received: by 2002:a05:7300:8193:b0:389:b0dd:7f8e with SMTP id 5a478bee46e88-38a40b54f37mr496000eec.32.1797295425861;
        Mon, 14 Dec 2026 16:43:45 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9ee9sm613779eec.7.2026.12.14.16.43.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 16:43:45 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Tue, 15 Dec 2026 09:45:21 +0900
To: Alison Schofield <alison.schofield@intel.com>
Cc: Anisa Su <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org,
	nvdimm@lists.linux.dev, linux-kernel@vger.kernel.org,
	Dave Jiang <dave.jiang@intel.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Davidlohr Bueso <dave@stgolabs.net>, Ira Weiny <iweiny@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Fan Ni <nifan.cxl@gmail.com>, Li Ming <ming.li@zohomail.com>,
	Benjamin Cheatham <benjamin.cheatham@amd.com>,
	Gregory Price <gourry@gourry.net>,
	Richard Cheng <icheng@nvidia.com>
Subject: Re: [PATCH v1 14/14] Documentation/cxl: Document DCD extent handling
Message-ID: <ayCNoed9weUh-rZN@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-15-anisa.su@samsung.com>
 <aw3_wmEIKteDPJ5J@aschofie-mobl2.lan>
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
In-Reply-To: <aw3_wmEIKteDPJ5J@aschofie-mobl2.lan>

On Mon, Nov 30, 2026 at 02:59:14PM -0800, Alison Schofield wrote:
> On Thu, Nov 05, 2026 at 08:02:38AM +0900, Anisa Su wrote:
> > Add a "Dynamic Capacity Extents" section to cxl-driver.rst, describing
> > when CXL core accepts an offered extent and when a release request
> > is acknowledged.
> > 
> > Update maturity-map.rst to reflect initial support for "Extent add /
> > release event handling".  Overall DCD Support stays at [0] until the
> > DAX layer plumbing lands and extents become usable.
> > 
> > Signed-off-by: Anisa Su <anisa.su@samsung.com>
> > ---
> >  .../driver-api/cxl/linux/cxl-driver.rst       | 181 ++++++++++++++++++
> >  Documentation/driver-api/cxl/maturity-map.rst |   2 +-
> >  2 files changed, 182 insertions(+), 1 deletion(-)
> > 
> > diff --git a/Documentation/driver-api/cxl/linux/cxl-driver.rst b/Documentation/driver-api/cxl/linux/cxl-driver.rst
> > index 212df4fb8d63..28f6c0530c8a 100644
> > --- a/Documentation/driver-api/cxl/linux/cxl-driver.rst
> > +++ b/Documentation/driver-api/cxl/linux/cxl-driver.rst
> > @@ -654,6 +654,187 @@ from HPA to DPA.  This is why they must be aware of the entire interleave set.
> >  Linux does not support unbalanced interleave configurations.  As a result, all
> >  endpoints in an interleave set must have the same ways and granularity.
> >  
> > +Dynamic Capacity Extents
> > +========================
> > +
> > +A `Dynamic Capacity Device (DCD)` advertises capacity in `DC Regions`
> > +and surfaces individual chunks of that capacity to the host as
> > +`extents` (CXL r4.0 Section 9.13.3 "Dynamic Capacity Device (DCD)").
> > +Linux calls a DC Region a `DC partition` (see "DPA Partitions" above)
> > +so that "region" keeps its software meaning: a :code:`cxl_region` is
> > +the host-side object that maps DPA into a host physical address range,
> > +whereas a DC Region is a device-defined slice of DPA space.
> > +
> > +Accepting Extents
> > +-----------------
> > +Extents are made available to the host through DC Add events: the
> > +device sends one or more Dynamic Capacity Event Records (CXL r4.0
> > +Section 8.2.10.2.1.6, Table 8-229) to the host.  Each record carries
> > +one extent, which the host may accept or reject.  A device offering
> > +several extents sends one record per extent, chained with `More`: each
> > +record has the `More` flag set to announce another incoming record,
> > +until the last record, which carries `More=0` to mark the end of the
> > +chain.
> > +
> > +For each record received, the host stages the offered extent on a
> > +pending list.  When the chain closes the host knows that every extent
> > +of this add event has arrived, and the whole pending list is validated
> > +before anything is accepted.  A chain whose closing record does not
> 
> 
> The code validates and onlines one tag group at a time. Only the Add
> response waits for the whole list. Should the doc say that?
> 
v2 describes that validation is done per tag group. The 20 second
timeout is also dropped from documentation since its patch is dropped.

> > +arrive within 20 seconds is refused as a whole: the watchdog answers
> > +with an empty Add Dynamic Capacity Response so the device can reclaim
> > +the offer, and the staged extents are discarded.
> > +
> > +From the pending list, extents that share a (non-null) tag are
> > +extracted into a tag group so that each group can be validated as a
> > +unit; a group that is accepted becomes a :code:`struct
> > +cxl_dc_tag_group`.  A tag group is one logical allocation.  An untagged
> > +extent is an allocation of its own and becomes a single-member group.
> > +
> > +Group-level validation (:code:`cxl_validate_group()`,
> > +:code:`drivers/cxl/core/mbox.c`) drops the whole group if any check
> > +fails:
> > +
> > +* `Host-wide tag uniqueness`: a non-null tag must not already
> > +  correspond to a live :code:`cxl_dc_tag_group` anywhere on this host.
> > +  The orchestrator / Fabric Manager owns tag assignment (CXL r4.0
> > +  Section 9.13.3.1 "DCD Management by FM" and Section 7.6.7.6 "DCD
> > +  Management Command Set for LD-FAM"); the list in
> > +  :code:`drivers/cxl/core/extent.c` (:code:`cxl_tag_register()` /
> > +  :code:`cxl_tag_already_committed()`) catches firmware bugs and
> 
> 
> The section names a lot of static helpers and file paths that can go
> stale. The rules themselves stay valid. Maybe describe the rules and
> keep only the user-visible names, such as tag_groupX.Y, extentX.Y and
> untagged?
> 
Removed references to static helper names and file paths. Kept generic
terms and user-visible names (cxl_region, dax_region, tag_groupX.Y,
etc.)

> 
> snip
> > +* The extent's DPA range must lie within a DC partition of the memdev
> > +  (:code:`cxl_extent_dc_partition()`).  On a sharable partition the
> > +  extent must carry a tag; on a non-sharable one its shared extent
> > +  sequence must be 0.
> > +* The extent's DPA range must resolve to a CXL region via
> > +  :code:`cxl_dpa_to_region()`.  An extent with no owning region is
> > +  dropped, as is one whose :code:`dax_region` has not finished its
> > +  probe-time scan or has no driver bound (see Recovery below).
> 
> 
> There isn't a 'Recovery' section.
> 
Oopsie. Added "Recovery" section to v2 to describe the extent scan from
cxl_dax_region_probe()

> 
> snip
> > +Releasing Extents
> > +-----------------
> > +
> > +A release may be initiated by the device (a Release Capacity event) or
> > +by the host, for example when tearing down a region.  A host may also
> > +issue a Release Dynamic Capacity Response not associated with any
> > +event, an "unsolicited release", at any time (CXL r4.0 Section 9.13.3).
> 
> 
> The spec calls opcode 4803h "Release Dynamic Capacity" (8.2.10.9.9.4).
> This section says "Release Dynamic Capacity Response" four times.
> Suggest using the spec name.
> 
Now uses spec name

> 
> > +The host-initiated path runs :code:`dc_tag_group_teardown()` for each
> > +tag group of the region: it invalidates the region's cached lines,
> > +returns the group with its own Release Dynamic Capacity Response and
> > +unregisters its extents.  The device-initiated path goes through the
> > +release chain in :code:`drivers/cxl/core/mbox.c`.
> 
> 
> This says teardown always invalidates, but teardown releases even when
> the invalidation fails (raised on patch 6), while the device-initiated
> path below keeps the group when it fails (patch 11). Whichever policy
> is chosen, update the doc to state it for both paths.
> 
Docs updated for device-initiated release and host-initiated (region
teardown).

> snip
> 
> > +
> > +* The extent is resolved by :code:`cxl_resolve_extent()` to its CXL
> > +  region and :code:`cxl_dc_tag_group`.
> > +* An extent the host does not own is acknowledged so the device knows
> > +  the host is not using it: its DPA range resolves to no region, to a
> > +  region whose :code:`cxlr_dax` is not set up, or to a range that
> > +  overlaps nothing the host owns (for example, an extent left over
> > +  from a host crash that has not yet been re-claimed, or a duplicate
> 
> 
> s/re-claimed/reclaimed
> 
Applied.

Thanks,
Anisa
