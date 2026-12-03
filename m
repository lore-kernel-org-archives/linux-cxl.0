Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331915;
	b=ejZf5CVUWyP2EB6I2ujHPWNPRuNBG73pA0dkfpD/mBGG3RC4fQ9fKjxNDKibP8BUs8Tn
	 h7fFgO9ius8UtfJxxQ2FU0KyFiqZxft+AvHJcQ7mqTQ0ntn1FlEisoxF6UTiHwbW/EZop
	 1w0K/kDp5+drhjPhs0nusJrWvpOVy6eMo7xghZ3IEiLaBhU0L21Zs0WpsjpWssQN7Y+Au
	 JWKOvrEWIYW//b310Y+RECDAdbMaiZSQ8scncA4Vf2p0opJ3jkjCy7KCV5vTMM5dvdF7J
	 HDSqbrCzqCKvE/5fk4A6GO+ysf8Pg+LP0i5DYktkw1/L3vUs3W+VFYw4/5ceXEQ+wcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=5EdS1l8BlEqmR9X9YocggHe0V/2j4Mmf/ZoGXEANNhs=;
	b=h9qYUXTVXZrZGxJAvXEBiCEUqBQuPKh5aNfSBuRoT4E3YfsCwoiHjUi1DpgwJCuEz7uK
	 aJ/TxvbT6sIQhMM9oVycsAwC/bumQJN+pf+Ht6Oiw1IUqzeiS17So2O1qd+5PBBLC56uF
	 8s/Ge24ArDkVs0LpLsG5ORpChi4Fm77bg7vlr6O+kVnPCyDM/pvIjqOnJ0eQL4f9f6q2g
	 eiYcSE4WqfLXYFHdtRFk7d3HZK55GX6PR8Zw5AdK3c3DqBcibbPxL4kc8yF4Zfu76gCOL
	 EwiKB23t5tQF58V7cZxBJJs0yZXT5vRSghU/Na04QWSQs91FWwXCeHghnY/BRrKBKbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nQ0UHuOg;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B776C606A322
	for <linux-cxl@vger.kernel.org>; Thu,  3 Dec 2026 21:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B776C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nQ0UHuOg
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b40d23e1adso204107a91.0
        for <linux-cxl@vger.kernel.org>; Thu, 03 Dec 2026 13:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796331914; x=1796936714; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5EdS1l8BlEqmR9X9YocggHe0V/2j4Mmf/ZoGXEANNhs=;
        b=nQ0UHuOgXZyNJTvDHCGWicJbw7ar1CzIUCTR56TZBBbEcsyG20Lk9+2/23+04UvRL3
         6LH4MHbxFSvK7KaxCaWZCPyZoXzXp6NB8n9204X1Qzjb8xDKnr/Y0KVa6hlO4sjHOduH
         sMX731Zip1Ht0o3+tltnhKYaIenw+GFahWOFF0+COg7tzPW3Tfsg78e7ER5pEcyL1aA/
         xlGjhpgOpIBpQos19U458tbneoJq3JFhSCZlhj2vZO44vthms0ROp2OPm8GKTboO66C8
         XW3zoPskv0wRvh7z+iD61Mtn0Z7bKu7e5zdZCyKYqLxT79T+oQs0dr0W2bF4suxrPLbT
         7OyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796331914; x=1796936714;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5EdS1l8BlEqmR9X9YocggHe0V/2j4Mmf/ZoGXEANNhs=;
        b=d2Lwm1K7w6CyCjw/v67Nd/VVCbqOQk9FtvfIG5QvDae3s3BZOQMp67nWDSBf2bCSgK
         j5J0WgPMQLKxItTZBuocehDeZBnb+bDUI4wpuDl7SUrsjEbd/HviYCszwWvLHA8yHZYr
         RreQ+rAPgRL1AHZwcJaTbCNivpqNtDNsELH+nJvPa1NyyKJNtlh/d4X0oGKFfQ6B392H
         GpdWUSwgvl0Py5i0NvnHOecVcMagtZiF/5IJ+y6aKX4TmLueiFy9eayDxJQ/I/hXRzai
         9kpZ4UrhZ8/fJ54Df5Sh7ua6vvumvtY5+WAUmxSKXSUoBmkzydrA+nT5uOGBSKscSmke
         O8EA==
X-Forwarded-Encrypted: i=1; AL+hErEpRJNl3f0RmtJBiPNEXwNsiW2KxtBnxu9iXdLBwoW0wv232gYPTg1BR+9Mi3ARhrSMZs3fmAwrOBQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Q9JKvmkJuLsvjSGk1ajhUgyLkwbWNtm8dxtahxzeUe+6K6y0a
	72iVKlorZ7xtJuONXedvQ3Vy5JrszqWhfCTunimuE7kfWvzT16G+DByR
X-Gm-Gg: AZFdTZe/DgBofWFa8xbTA8EyFaV5ythuk0947JVPW4AZhmXJtFKx6cwMjYFsdcwit8A
	2/bk19+3rlv4f3Gk/wS1nQIzxhv7fcUrGCq08MGvVE1CcwQkFq9Lk2d2vEWgCcOKhnjoL6wUpVr
	+zo3JXoeiRdeS4B5PAlu4rE95BrnAz50I7uOOZGAqt6empkh+WPtPFE2Z02HaDeMu7pHH4zPrcj
	b2Zt3ZIn8NBu6OqjuRFlG18gJzExGzXHxH6GUHKrKRnMMZjyXG9oIjXGlxvJ/YgsIHHl7Ulx/3D
	vIBGSmecZZvawgTdPY7ESgk92BD/xV1NSYVZQNZGNboxkm0KM4tEpGvqlzptlwXE30hBdknwjkv
	TR6bNuIosYJQB0D5VdPkppRA2Zk5wTymkNNON0ZiSdzwEuJ4xcRtHVy2dYbpB3QtXDJeiJJYyaZ
	c7imn0FToCB/MPOjqFgs74fKHtD2TtnT+2/GJLUl/kQY5VpYUs4K0b3hWP8lKufONawYi6OiS4H
	MXDf0n22c4Y2yLlGtOdlhH2n1pkkO/j5a9sKQKVS6Y3dZclnBbDJCeks05rn5wXEq09LjcAaIZ1
	nW2zH+LSRk/Gc79spV0+Q/gNLg==
X-Received: by 2002:a17:90b:3810:b0:3b0:9a13:c5d5 with SMTP id 98e67ed59e1d1-3b41c8fed56mr48424849a91.16.1796331913760;
        Thu, 03 Dec 2026 13:05:13 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc54cc1sm479609a91.12.2026.12.03.13.05.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 13:05:13 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Fri, 4 Dec 2026 06:07:07 +0900
To: sashiko-reviews@lists.linux.dev
Cc: Anisa Su <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org,
	nvdimm@lists.linux.dev
Subject: Re: [PATCH v1 03/14] cxl/region: Add dynamic DAX region support
Message-ID: <axHZ-_CNLLmWYT8N@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-4-anisa.su@samsung.com>
 <sashiko-outbox-198290@kernel.org>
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
In-Reply-To: <sashiko-outbox-198290@kernel.org>

On Wed, Nov 04, 2026 at 11:21:39PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential issue(s) to consider:
> - [Medium] cxl/region: missing cxled_dcd_enabled() check in cxl_region_attach()
Fixed. See below.

> --
> 
> commit fbb76db124dfcb143d519163ab21665f41cdcfa6
> Author: Ira Weiny <iweiny@kernel.org>
> 
> cxl/region: Add dynamic DAX region support
> 
> This commit introduces dynamic DAX region support for CXL dynamic capacity
> devices (DCD), tracking shareable and read-only partition properties on
> CXL_PARTMODE_DYNAMIC_RAM regions and creating DAX regions with
> IORESOURCE_DAX_DCD and a zero-sized seed device.
> 
> > diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
> > index f4a9839c73d2e..fc9139ce358fe 100644
> > --- a/drivers/cxl/core/region.c
> > +++ b/drivers/cxl/core/region.c
> 
> [ ... ]
> 
> > @@ -2080,6 +2087,20 @@ static int cxl_region_attach(struct cxl_region *cxlr,
> >  		return -EINVAL;
> >  	}
> >  
> > +	/* A DC region's flavor is fixed; every member partition must match */
> > +	if (cxlr->mode == CXL_PARTMODE_DYNAMIC_RAM) {
> > +		struct cxl_dpa_partition *part = &cxlds->part[cxled->part];
> > +
> > +		if (part->shareable != cxlr->shareable ||
> > +		    part->read_only != cxlr->read_only) {
> > +			dev_dbg(&cxlr->dev, "%s: partition is %s, region is %s\n",
> > +				dev_name(&cxled->cxld.dev),
> > +				cxl_dc_mode_name(part->shareable, part->read_only),
> > +				cxl_dc_mode_name(cxlr->shareable, cxlr->read_only));
> > +			return -EINVAL;
> > +		}
> > +	}
> > +
> >  	/* all full of members, or interleave config not established? */
> >  	if (p->state > CXL_CONFIG_INTERLEAVE_ACTIVE) {
> >  		dev_dbg(&cxlr->dev, "region already active\n");
> > @@ -2411,6 +2432,7 @@ static size_t store_targetN(struct cxl_region *cxlr, const char *buf, int pos,
> >  	if (sysfs_streq(buf, "\n"))
> >  		rc = detach_target(cxlr, pos);
> >  	else {
> > +		struct cxl_endpoint_decoder *cxled;
> >  		struct device *dev;
> >  
> >  		dev = bus_find_device_by_name(&cxl_bus_type, NULL, buf);
> > @@ -2422,8 +2444,14 @@ static size_t store_targetN(struct cxl_region *cxlr, const char *buf, int pos,
> >  			goto out;
> >  		}
> >  
> > -		rc = attach_target(cxlr, to_cxl_endpoint_decoder(dev), pos,
> > -				   TASK_INTERRUPTIBLE);
> > +		cxled = to_cxl_endpoint_decoder(dev);
> > +		if (cxlr->mode == CXL_PARTMODE_DYNAMIC_RAM &&
> > +		    !cxled_dcd_enabled(cxled)) {
> > +			dev_dbg(dev, "DCD not enabled\n");
> > +			rc = -ENXIO;
> > +			goto out;
> > +		}
> > +		rc = attach_target(cxlr, cxled, pos, TASK_INTERRUPTIBLE);
> >  out:
> >  		put_device(dev);
> >  	}
> 
> [Severity: Medium]
> Should the cxled_dcd_enabled(cxled) check live inside the
> cxlr->mode == CXL_PARTMODE_DYNAMIC_RAM block in cxl_region_attach() instead of
> store_targetN()?
> 
Yes, although not a reachable issue today because interleave is unsupported
on DC regions, so each region can only have 1 endpoint decoder.
construct_region() checks cxled_dcd_enabled(), preventing firmware
committed decoders to be attached when dcd is disabled. However, that
only works while DC regions are not interleaved.

So for v2, the cxled_dcd_enabled() check is moved to cxl_region_attach().
The check in construct_region() remains, even though it eventually calls
cxl_region_attach(), so we refuse before creating a region if dcd is
disabled.

- Anisa
> In the auto-discovery path, cxl_add_to_region() looks up an existing region
> before calling construct_region():
> 
> drivers/cxl/core/region.c:cxl_add_to_region() {
> 	...
> 	struct cxl_region *cxlr __free(put_cxl_region) =
> 		cxl_find_region_by_range(cxlrd, &ctx.hpa_range);
> 	if (!cxlr)
> 		cxlr = construct_region(cxlrd, &ctx);
> 
> 	rc = PTR_ERR_OR_ZERO(cxlr);
> 	if (rc)
> 		return rc;
> 
> 	attach_target(cxlr, cxled, -1, TASK_UNINTERRUPTIBLE);
> 	...
> }
> 
> When cxl_find_region_by_range() returns an existing region, construct_region()
> is skipped and cxl_add_to_region() calls
> attach_target() -> __attach_target() -> cxl_region_attach() directly.
> 
> For example, if an auto-discovered DC region has its endpoint detached (where
> __cxl_decoder_detach() lowers p->state to CXL_CONFIG_INTERLEAVE_ACTIVE while
> leaving cxlr registered under cxlrd) and DCD is not enabled when the endpoint
> port rebinds, or if a second endpoint with DCD disabled matches a region
> created by an earlier endpoint during multi-way auto-discovery,
> cxl_add_to_region() will find the existing cxlr and attach and commit cxled
> without checking cxled_dcd_enabled(cxled).
> 
> Checking !cxled_dcd_enabled(cxled) in cxl_region_attach() (alongside
> construct_region()) would cover all target attachment paths under
> cxl_rwsem.region and cxl_rwsem.dpa and avoid duplicating the check in
> store_targetN().
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261104230445.66625-1-anisa.su@samsung.com?part=3
