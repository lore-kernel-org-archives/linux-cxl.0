Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272737;
	b=WSvmM97Ihm2DUG8qe+zYQ+n2zH2EDfa8FQzyGDmin1Ox7ONVrqr2LaxrfTegAICgozH7
	 CdA4FkxarIVfdD83OIPvI6oyPtKA/qnCg9lydD9C6dMDTUQ8QJi/5jWt+n+7KJoX1UQzN
	 V2F1rg7Sj5n6BzV059QlzN2MoqQWgCC1PjUuV5MTZtYTkLSylotqDRasHexlwoSJr6NMP
	 wilJEykOFnAMBvURRenYy6uBcUgPLsGP6rQhdjWUFr9Y0jMNA0vOJghY8OArkmRgfgdxF
	 bvvgrQM8ipzpkdDw8/1q+KCts37jLH6cTwjSP+sK88+Ku391BDjEkUtsmyBaaKxX2Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=GmISz21ARu7lzjY/oAf6LhSJXCnZ26Me1hw3jQRhZEQ=;
	b=oBi7/2sR2tS2d7w1VW0SQW16p4/qukMkW7/BXJEqus6uXO9RlUcMdbZbgirvVqeWvEUz
	 tsQ/XoQOuwGbVvYqMML9Rzv1cxkwP0RQJOKmZ9NT20GYAyaaBoffYenCfsnuvRi9N10vQ
	 TtNti9qfg2VngcUjCcmsJosD8YnOrnBG7Y5QNZBZuotzNhtDaykwFZQoFxtHSOwqxlfb9
	 mjjczXFOE0qe2HqS5Pb1iWn4hCzqU73qVaTHR/G6T3Mi+PTe33Q7iPfjqATTnuxl/ZXMC
	 2J9c/0yN9p8Zneeb8OrEP2j6k9NMSbQ18uonLV7U8EDtP5NcbdanaugtNyJiixsfajw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sVd/OKqg";
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A207606A31D
	for <linux-cxl@vger.kernel.org>; Mon, 14 Dec 2026 18:25:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A207606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sVd/OKqg
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2efe591a1f6so13629185ad.2
        for <linux-cxl@vger.kernel.org>; Mon, 14 Dec 2026 10:25:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272737; x=1797877537; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GmISz21ARu7lzjY/oAf6LhSJXCnZ26Me1hw3jQRhZEQ=;
        b=sVd/OKqgl0GjNX3chKPU8v7+U80+yRY2Eg2q6W6+/X9lSu4bveHLvqL1OANGYqCxib
         7AUcOtTrDVFDVU8G21Yf/5CxQim1tvsW7CrjBs3Q0G1YKqs35Jf2IpbbJemxrc92Vry6
         izIt//8cexASjxxya8lIOPhrmNyPC6AL3WDi/Cd0tSgIitwzHv2SDpc5xWcyzuT/MJnN
         BD7Bifteh8miJAZfm370uOX+ZbBREDbMopenD9yNyuYNe929Bcgud9KaDxRHwFw1SI9h
         bbM+N+QXECxUzdn2vNxVqqfZaw6dfs/mV+zwpdRUJYo1w8Mtvm3P1XSwPTRX9GC8+0hW
         zk1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272737; x=1797877537;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GmISz21ARu7lzjY/oAf6LhSJXCnZ26Me1hw3jQRhZEQ=;
        b=SpTklP7EB+EE/0f4ZMahpJamCYUXOHYZnL0XpgI7juJq5GAD+PoW3u56Y+sPIl5RQv
         xZO/sCcIPnZYQY2tnaQeQKncHmzlQmcRZ2wJCLfbSTHPU87IRgZzFXeZthSEJKP5MWvS
         1wAPflFJYgSjPbXY+cxuGI2P3f2uSxD6KR/jVe3UKvcgQtY5yIzMPHloPAtKNSbsqoAe
         ckmudRnP0RiQP6o8EdRPPIjdbgawhxh99RWtXlAI0sP8gWakAU2BKJ1R7TcYfH83kzs6
         uGZ9mQyuTG6gKf/Qtt5t6xAUcifqJyS06vcILi4PqFmRKZKjUSODsLg2Kh1B1ubKVXhB
         OmtQ==
X-Forwarded-Encrypted: i=1; AL+hErGGZSfnFpaI43Gw2MGU7X3VlvjPU32xmNfeCNt2VGUrEXOsV7MJHJgCDK0gnqwRK1IyEIDVURSRPz8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUzeZJSFEIF4jlDFlkNBk+GMCXvfRC+bekhpj1PweRtX7oT1hY
	6tdlLe1eUU0n+hpnpgQ+XSemO0jKMMtkLw0P8ZX9YajURZvLIhaVDHNF
X-Gm-Gg: AZFdTZeYR7YXDZa/wERLzVV8SGTL+7PEixtBkQkuHAhGcaah0yG/6/68qNOsQhNARC6
	C07UluJpxjajUGYvsjUNnGTncKIUCiePFfIHmA/o2DOUT52wvdb7NwfsrpVfsf+xgHS/1SRQzsT
	T9VUN4Cc+Ol+l1J65wjjI39Odb7g3HXi1AVlydG2mTWcc8Gl/KNPm1+hKEYiljWCPKYGrSGw09/
	rG+n/+nVhf0DZb79WRVazg6h5ZmFhu6H6atif5GvVliRtrGylXpK+aukfRdE9cg2/Ok5kwN7/Ri
	BISGS99C+IoD6MmdSxEB7f/zDM3DCOMVJNLUIoumSIPWmbWfhJ9p+kCJ4rNd457nqbsAD9PeGd4
	Av1CggeN/sQcCXp9ddWTbKdPWBGuLGEBLNlZQl14KroiFHj/CkXIOCHy9LuPYw2FrXY9vaGsXyT
	XRwYF8ZJ4V7ovktGWyESKwpbmwADtaK0P6C3YsTEaZ5BS7ruYECWhj6l/Qdg8LVKulZCnIqwDdf
	nUybY0a3ms7/gMcEFjmXSB/oUH7VbdbHAJykAKzucisI/jx0ZDhyh3NkksarUDZ4qfPG7lMK49s
	h7mYq+tGZ7WA1acaRN3sG+inV91E7Pt3HnNDvEmNsMu6WftkAYWl8/Wtr2c=
X-Received: by 2002:a17:902:db09:b0:2e5:4604:c375 with SMTP id d9443c01a7336-2f4a93df0d9mr57072615ad.48.1797272736636;
        Mon, 14 Dec 2026 10:25:36 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f501c5c546sm1693015ad.76.2026.12.14.10.25.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:25:35 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Tue, 15 Dec 2026 03:27:12 +0900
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
Subject: Re: [PATCH v1 08/14] cxl/extent: Validate DC extent partition
Message-ID: <ayA1APN-FIxUohMr@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-9-anisa.su@samsung.com>
 <aw3Y1zVAP3Ay_ucb@aschofie-mobl2.lan>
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
In-Reply-To: <aw3Y1zVAP3Ay_ucb@aschofie-mobl2.lan>

On Mon, Nov 30, 2026 at 12:13:11PM -0800, Alison Schofield wrote:
> On Thu, Nov 05, 2026 at 08:02:32AM +0900, Anisa Su wrote:
> > From: Ira Weiny <iweiny@kernel.org>
> > 
> > Extend cxl_validate_extent() — the per-extent check of the add pipeline
> > to check partition membership.
> > 
> > Resolves an extent's DPA to its containing DC partition.  Sharability is
> > a property of the partition (part->shareable), taken from its CDAT DSMAS
> > entry.
> > 
> > An extent from a sharable partition must carry a non-null tag, since hosts
> > sharing the allocation key on that tag.  A null tag there is a device
> > firmware bug; reject the extent.
> > 
> > A non-sharable extent must carry 0 in shared_extn_seq (CXL r4.0 Table
> > 8-230); a non-zero value is rejected the same way.  The dense 0..n-1
> > check for sharable groups follows in the next commit, once the whole
> > tag group is collected.
> 
> "follows in the next commit" loses meaning after merged. Maybe: "The
> dense 0..n-1 check for shareable groups needs the whole tag group, so it
> is done at the group level."
> 
Reworded to your suggestion.

> > 
> > Based on patches by John Groves.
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
> >  drivers/cxl/core/core.h   | 12 +++++++
> >  drivers/cxl/core/extent.c | 70 +++++++++++++++++++++++++++++++++++++++
> >  2 files changed, 82 insertions(+)
> > 
> 
> snip
> 
> > diff --git a/drivers/cxl/core/extent.c b/drivers/cxl/core/extent.c
> snip
> 
> > +const struct cxl_dpa_partition *
> > +cxl_extent_dc_partition(struct cxl_memdev_state *mds,
> > +			struct cxl_extent *extent,
> > +			struct range *ext_range)
> > +{
> > +	struct cxl_dev_state *cxlds = &mds->cxlds;
> > +	struct device *dev = mds->cxlds.dev;
> 
> 
> Since cxlds is right above, perhaps "struct device *dev = cxlds->dev;"
> 
cxl_extent_dc_partition() was consolidated to cxl_validate_extent(), so
this no longer applies :(

> 
> > +
> > +	/*
> > +	 * A device-side error could cause end < start, which range_contains()
> > +	 * would treat as contained in any partition.
> > +	 */
> > +	if (ext_range->end < ext_range->start) {
> > +		dev_err_ratelimited(dev,
> > +				    "DC extent DPA %pra (%pU) has invalid length (firmware bug)\n",
> > +				    ext_range, extent->uuid);
> > +		return NULL;
> 
> 
> start_dpa of 0 survives above length check and is rejected below.
> Should it be rejected above as not a valid length?
> 
Yes, since this function is consolidated to cxl_validate_extent(), the 0
length/wraparound checks live there.

> 
> > +	}
> > +
> > +	for (int i = 0; i < cxlds->nr_partitions; i++) {
> > +		struct cxl_dpa_partition *part = &cxlds->part[i];
> > +		struct range partition_range = {
> > +			.start = part->res.start,
> > +			.end = part->res.end,
> > +		};
> > +
> > +		if (part->mode != CXL_PARTMODE_DYNAMIC_RAM)
> > +			continue;
> > +
> > +		if (range_contains(&partition_range, ext_range))
> > +			return part;
> > +	}
> > +
> > +	dev_err_ratelimited(dev,
> > +			    "DC extent DPA %pra (%pU) is not in a valid DC partition\n",
> > +			    ext_range, extent->uuid);
> > +	return NULL;
> > +}
> > +
> >  /*
> >   * Stage 1 of the add pipeline: pure, no allocation.  Resolve the extent
> >   * to its region/endpoint decoder and ext_range, and verify the range
> > @@ -133,6 +178,8 @@ static int cxl_validate_extent(struct cxl_memdev_state *mds,
> >  {
> >  	u64 start_dpa = le64_to_cpu(extent->start_dpa);
> >  	struct cxl_memdev *cxlmd = mds->cxlds.cxlmd;
> > +	struct device *dev = mds->cxlds.dev;
> > +	const struct cxl_dpa_partition *part;
> >  	struct cxl_endpoint_decoder *cxled;
> >  	struct cxl_region *cxlr;
> >  	struct range ext_range = (struct range) {
> > @@ -140,6 +187,29 @@ static int cxl_validate_extent(struct cxl_memdev_state *mds,
> >  		.end = start_dpa + le64_to_cpu(extent->length) - 1,
> >  	};
> >  	struct range ed_range;
> > +	uuid_t uuid;
> > +
> > +	import_uuid(&uuid, extent->uuid);
> > +
> > +	part = cxl_extent_dc_partition(mds, extent, &ext_range);
> > +	if (!part)
> > +		return -ENXIO;
> > +	dev_dbg(dev, "DC extent DPA %pra (DCR:%pR)(%pU)\n", &ext_range,
> > +		&part->res, &uuid);
> > +
> > +	if (part->shareable) {
> > +		if (uuid_is_null(&uuid)) {
> 
> 
> Is the partition lookup needed here?  The decoder containment check
> below already implies it, since a region's decoder sits inside its
> partition, and cxlds->part[cxled->part] gives the same part.
> 
Yeah the extra partition lookup isn't needed. v2 drops
cxl_extent_dc_partition() and uses cxlds->part[cxled->part] directly.

Thanks,
Anisa
> 
> > +			dev_err_ratelimited(dev,
> > +					    "DC extent DPA %pra: sharable-partition extent has null tag (firmware bug)\n",
> > +					    &ext_range);
> > +			return -ENXIO;
> > +		}
> > +	} else if (le16_to_cpu(extent->shared_extn_seq)) {
> > +		dev_err_ratelimited(dev,
> > +				    "DC extent DPA %pra (%pU): non-sharable partition but shared_extn_seq=%u (firmware bug)\n",
> > +				    &ext_range, &uuid, le16_to_cpu(extent->shared_extn_seq));
> > +		return -ENXIO;
> > +	}
> >  
> >  	cxlr = cxl_dpa_to_region(cxlmd, start_dpa, &cxled);
> >  	if (!cxlr || !cxlr->cxlr_dax)
> > -- 
> > 2.43.0
> > 
