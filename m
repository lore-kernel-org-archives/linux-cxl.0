Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324677;
	b=Sg+OB/V2spvg4UKINT+MyXrvnBJ8PKlBsHYs6GJ1NjHC1k4gry8onJygQJRHy56nlUJK
	 5y2RZufMm7P0e8M7YuU4Zqlr/PbMGDMoRfIGum/qqZa1NcgzsjgqKOihJS9kA5yw/vWpz
	 5u8fzFo0+LS7BzEioWVPST6fTJ62gJJFPl49rz7KAyV711C+4movPi7DB4nAhUAw3+uKl
	 K5z2VrTtOt5n9ocL+T+nN5+EkzyFqIqJfCQFPm8gF5bC+DFMa3Lt3BxHdWViTb1LeWRaL
	 nnDJqNA2HnkMuyEO42adhHAvQEmlTh17G9xg0WzvFM/Vws5P9OLDpP7JWxKnWjg6BGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LmX7n893CHkMr451WipDkPZFa/Or/+SXYL23vfpjvlM=;
	b=pshS79SQa6VF4ZhjK4FK4ohi1KETghD7ruOR5IyeVzwwUAZNzJCEUFQgEyNlvE14FZIl
	 ZcWimauI4eWl6whR9AersrGoYHVHw+oFKgJnczeidA0w4j0NiB/cjilmri6fggVhENoR9
	 wI530igm7P1kwlkAUefU6iqz0TmDG0CeOH2IFmpGRX7OGDsa4PoHuMKoRmIUK94z3vLQl
	 tMFjLIBMB6pjsmPK325G4SLPGxYD7O4GqB7FTlthNntye4o5v7lYytYy+AmxxBkMcVTLv
	 Kw4eBvqTeV4P8caFuvAjWcPInRQtFZR9+qPTFTX/Ex6pgZjI5MwwbEHYF4aF87/iVzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bPzZAFfw;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E12606A32C
	for <linux-cxl@vger.kernel.org>; Thu,  3 Dec 2026 19:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17E12606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bPzZAFfw
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b5c3288e6cso77715b3a.3
        for <linux-cxl@vger.kernel.org>; Thu, 03 Dec 2026 11:04:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796324676; x=1796929476; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LmX7n893CHkMr451WipDkPZFa/Or/+SXYL23vfpjvlM=;
        b=bPzZAFfwCpUVvSkt7MclRFibV0lP1JXV+n56nqv8d9I2CvfX/ygtrJvs64nallEnM5
         DwEuyNSB5sp9gslvQVp43+Zi7byqOZIiUKCT4k0jzbmkA1FeVZyqHf06rbNfCC7KOe4j
         uXyRd3ObzfD0Lc9x4RuBIABx0GhpHyVu2QDAOi0pIIe34dQ5t7SoUkAcNT4xQNTUzkEB
         32q3Hxkf1mJMvDmLDxk6N9oO+tFwfrFcIdkYpif/ck6QO5TrRbEY5Ad7GST1B2n4Mug0
         n7rj6HXJVUnMP7SLdlFhEM4HA+DwLwVYvgC9EHFGcfz1PSRF9ypzTeavq1or1RQdd/9z
         7CAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324676; x=1796929476;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LmX7n893CHkMr451WipDkPZFa/Or/+SXYL23vfpjvlM=;
        b=EAgD3ipIQ40gOf8aAfOJT5kiDh91ozWhs3pCz60Aov9ZbLlTtQK3dxyAoAh4r8ehAC
         xFdlXP4/hRgH1YW5gSZi9qMLq02KSRop9T0mjvms9wo/DK71hZfdZgTOiiW72kb91/Ng
         4gp0QmuuPZmWhKg+YHO/GzxpT1sb0Q0uYo2RV10mFbJqnjIuTujC9zz+OiHA2dXeWw1I
         f78SFVGz7kMwMMnYUjq57QUr5tzOJI1ag8NZukRghbfrXDKXoRKmixDTRPY4weVKbnsd
         D8hHOi6hYFMHK03hodW3HUa4haezQ1C91veBP0Oivz0mgAuspBh+WsXf6rpl8Jer+2yF
         4d4Q==
X-Forwarded-Encrypted: i=1; AL+hErEgBkJxlELbse1PPZHl8s3T+QNVm2ZJm38sRKLZbYJ/ajhagn3BisajL3FKr0MBsZpmNX4o6nxg1Bw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9yrNjQKoqaXzuxY0D/t7OMmQHfF6A0IUVMBqZ0Oowyura5/a6n
	nT9B8aJ+nBgb24FGRk+PdWmk5IvJttjcR54VyN650594M5CJkdj2vG1k
X-Gm-Gg: AZFdTZd2ci4m156ZNBFANgAR/i3566aphp7FiHAaCGdYQFq6cOUv1lQZCcBnDGktAyM
	mm+ePEKZFMoHxwZmecOeLwLbg0jQRErXOEFIjU71W45nIFuCjKWMoa99Vdbpj1w7hCcZ5CYVuKt
	XZbRdU1jYJJ9z60OGk/ZDWV1zsjKBZUWyZYOU3F2xmET7K8SzIke9dCyDF2Z9VyrxvNJt1V+gS1
	Dqe78GGPI0eiUt1nRyaCWYiaw+BQu6jt/UrwnczqBlm7NhV/bWQrrn6iGaLQEn5XbGCbWXba2it
	xdGRRtvXSQ2bf2Cc+I22neERYMcc4zTMICFgfBbgpcOXQKhWK3Ef+/b70RxYBk5Mx70BTZFN+l7
	BhMfQ31E+nJOsWPv5IPYTg2a8BYJY+EXugta8zIyyhQn2BTAwH5e+Zad388VOdRVWBRKsyFguuM
	yP4/3uZtMEx0l0RvK0yAGkosg6J2VRz1vkds/tCUJhHO6ge3TYhy4YEeKsXzBSy1Rd22mXBCDd7
	Sic+XkAtZqV4dcgUxkJL2avE9W/8QjXymuMO42p5IjVqYkA8MM8CqDZR634fSvTijax5IdScrGl
	sbAWK4iyXrQbHgHYyJ04FX0eFA==
X-Received: by 2002:a05:6a00:4fcf:b0:8a0:5d6f:8a5b with SMTP id d2e1a72fcca58-8c87d70b055mr45082483b3a.50.1796324676191;
        Thu, 03 Dec 2026 11:04:36 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de122e996csm45923b3a.17.2026.12.03.11.04.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:04:35 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Fri, 4 Dec 2026 04:06:27 +0900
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
Subject: Re: [PATCH v1 01/14] cxl/core: Return endpoint decoder information
 from region search
Message-ID: <axG9sxqq19ZvihPw@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-2-anisa.su@samsung.com>
 <awXX5vNLxf2cef24@aschofie-mobl2.lan>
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
In-Reply-To: <awXX5vNLxf2cef24@aschofie-mobl2.lan>

On Tue, Nov 24, 2026 at 10:31:02AM -0800, Alison Schofield wrote:
> On Thu, Nov 05, 2026 at 08:02:25AM +0900, Anisa Su wrote:
> > From: Ira Weiny <iweiny@kernel.org>
> > 
> > cxl_dpa_to_region() finds the region from a <DPA, device> tuple.
> > The search involves finding the device endpoint decoder as well.
> > 
> > Dynamic capacity extent processing uses the endpoint decoder HPA
> > information to calculate the HPA offset.  In addition, well behaved
> > extents should be contained within an endpoint decoder.
> > 
> > Return the endpoint decoder found to be used in subsequent DCD code.
> > 
> 
> "subsequent DCD code" reads like a pointer to later patches. The previous
> paragraph already names the user, perhaps just -
> "Return the endpoint decoder so that DC extent processing can use it."
> 
> (already tagged)
> 
Reworded to your suggestion.

Thanks,
Anisa
