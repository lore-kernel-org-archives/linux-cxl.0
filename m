Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181743;
	b=PHB0UYWVEd25p582Lp/GD/2g7WpkQWcWjgAAXmyTugIoj4qfk0lzmVOIXBvgNP9ks/di
	 bQD/HqrPwheZwNt0b72HfFamTmkUOtjv33L+uvlkfIROcd6btuILbyUgRr0J+HvqMSQUS
	 RKFStxI+2Me/qkB+MyQZc2yI1g37vhfhGLb2H3aV40e5phExcgN2TYzUI7OIosndnKRww
	 3PieCPz7QegbuvyMOifK5auXuZ9AuRdnBel5tUfC1y0Pyvmqwvi8LqDAb3chXmyZXZR4Z
	 tmrFli8ama/ufH5Ch0GahRUxF/NcwhkvdmCK9a6NU/pU9f1uvUzB2Rnn4MRKyyw2yJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181743;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=zgGBl3EodjUPuqb5hkfFchIutwvkDnDjpIAIKSBibBI=;
	b=bKvyHmpaog5hjRzfkMheGHc9ElNDDe/0n79sXW3Fpn7W7E0EYL9rkb0xD38a1FtfUPEj
	 bsUenaPjNfq44wC3gMTT9VMPdY46HbaQHDMApuC7nh9G9b5u2gVMyr8Geyfm4FxiBv9XN
	 tCE+qXutyed6WLCmW2jOSym/9k99C60aBn8mEXAmEbhnPQWvJ1O35/pAfcoeOQIr19oOD
	 Ro6dzGykmhBYEHk2bjn2UCHVRqgWP2NPl9xqkQ3Sj1ZceZJl5fdFnj1YSQc/ABcKQnGcP
	 ljnWqQzL6F/Lyf3owDiL77GaQhM8ay3y++gdjxA9A659S2uy658mMOFIQv9ItJwE7oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N67vyDFM;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C75D606A31D
	for <linux-cxl@vger.kernel.org>; Sun, 13 Dec 2026 17:09:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C75D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N67vyDFM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797181743; x=1828717743;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=zgGBl3EodjUPuqb5hkfFchIutwvkDnDjpIAIKSBibBI=;
  b=N67vyDFMucGPUB7r/ynlOZGO9BG6qCSOwluugihUZN0aCunOVhBKVE1m
   3rltp7Y4OmiKBoD/pxfNpkxWtJhUHcZOP9kPHXlOluYKp3C8FuF1jPyAN
   NH0HUDRsvMW+8urgYDt1uJ/Zwo5iKJJpWzZmYy7sS6QvZ5+NdUtBKV2nn
   ftKXrMxy1lmR+qpyQ2za9KAtGIw5xWvdG/zgmjt+5txbT2fY4IUaI5kUm
   x8GmYhPo+WL/hE7I5Dlo3IHuxfzP7VVzAnZXm91W2fi8NrklQsYH4Xyxx
   NmbTOb1RiUundSfrGraltMXFoP+tSJmgLXQlTd0SIa85rQTJmlJcqYhPG
   Q==;
X-CSE-ConnectionGUID: agnPgdLeRuSWVoSADBmpPg==
X-CSE-MsgGUID: QgO8Gio2QMKZ9gOZB4E6fA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6326785"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6326785"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 09:09:02 -0800
X-CSE-ConnectionGUID: 4thn+aiTQkGvpFgQJgiUTQ==
X-CSE-MsgGUID: kmqCK18lQDmfG7eArpLDHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="18124050"
Received: from jjgreens-desk24.amr.corp.intel.com (HELO [10.125.109.198]) ([10.125.109.198])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 09:09:00 -0800
Message-ID: <61f2c724-807f-4bde-a500-0c5bd65c25f7@intel.com>
Date: Sun, 13 Dec 2026 10:08:59 -0700
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] cxl/region: Remove the AUTO_STAGED endpoint decoder state
To: Alison Schofield <alison.schofield@intel.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Jonathan Cameron <jic23@kernel.org>,
 Vishal Verma <vishal.l.verma@intel.com>, Ira Weiny <iweiny@kernel.org>,
 Li Ming <ming.li@zohomail.com>, Richard Cheng <icheng@nvidia.com>,
 Ben Cheatham <benjamin.cheatham@amd.com>
Cc: linux-cxl@vger.kernel.org
References: <20261201201413.505714-1-alison.schofield@intel.com>
From: Dave Jiang <dave.jiang@intel.com>
Content-Language: en-US
In-Reply-To: <20261201201413.505714-1-alison.schofield@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/1/26 1:14 PM, Alison Schofield wrote:
> Dan added a new decoder state, AUTO_STAGED, to trigger cleanup when
> an endpoint decoder was unregistered while waiting for its peers.
> The cleanup used cxled->pos to find the target entry.
> 
> Since commit cbda6a2c2bec ("cxl/region: Fix out-of-bounds access in
> cxl_cancel_auto_attach()"), the cleanup scans for the decoder pointer
> and no longer depends on cxled->pos.
> 
> Dave Jiang [1] reported a use-after-free during region teardown
> because AUTO_STAGED is lost when an upstream attach fails and unwinds.
> That prompted another look at the state. The scan already determines
> whether there is a target entry to remove, so AUTO_STAGED is redundant.
> 
> Drop the state and run the lookup when an AUTO decoder is unregistered
> with no cxld->region. This covers both decoders waiting for peers
> (Dan's case) and decoders left in the array after unwind (Dave's case).
> 
> [1] https://patch.msgid.link/20261120181228.1466310-1-dave.jiang@intel.com
> 
> Fixes: 87805c32e6ad ("cxl/region: Fix use-after-free from auto assembly failure")
> Signed-off-by: Alison Schofield <alison.schofield@intel.com>

Applied to cxl/next:
c5659019a06f

> ---
>  drivers/cxl/core/region.c | 12 +-----------
>  drivers/cxl/cxl.h         |  6 ++----
>  2 files changed, 3 insertions(+), 15 deletions(-)
> 
> diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
> index f8c88113de35..b30d9705fb00 100644
> --- a/drivers/cxl/core/region.c
> +++ b/drivers/cxl/core/region.c
> @@ -1105,14 +1105,6 @@ static int cxl_rr_ep_add(struct cxl_region_ref *cxl_rr,
>  
>  	if (!cxld->region) {
>  		cxld->region = cxlr;
> -
> -		/*
> -		 * Now that cxld->region is set the intermediate staging state
> -		 * can be cleared.
> -		 */
> -		if (cxld == &cxled->cxld &&
> -		    cxled->state == CXL_DECODER_STATE_AUTO_STAGED)
> -			cxled->state = CXL_DECODER_STATE_AUTO;
>  		get_device(&cxlr->dev);
>  	}
>  
> @@ -1876,7 +1868,6 @@ static int cxl_region_attach_auto(struct cxl_region *cxlr,
>  
>  	p->targets[pos] = cxled;
>  	cxled->pos = pos;
> -	cxled->state = CXL_DECODER_STATE_AUTO_STAGED;
>  	p->nr_targets++;
>  
>  	return 0;
> @@ -2247,7 +2238,6 @@ static int cxl_region_remove_target(struct device *dev, void *data)
>  	for (i = 0; i < p->interleave_ways; i++) {
>  		if (p->targets[i] == cxled) {
>  			p->nr_targets--;
> -			cxled->state = CXL_DECODER_STATE_AUTO;
>  			cxled->pos = -1;
>  			p->targets[i] = NULL;
>  
> @@ -2264,7 +2254,7 @@ static int cxl_region_remove_target(struct device *dev, void *data)
>   */
>  static void cxl_cancel_auto_attach(struct cxl_endpoint_decoder *cxled)
>  {
> -	if (cxled->state != CXL_DECODER_STATE_AUTO_STAGED)
> +	if (cxled->state != CXL_DECODER_STATE_AUTO)
>  		return;
>  
>  	bus_for_each_dev(&cxl_bus_type, NULL, cxled, cxl_region_remove_target);
> diff --git a/drivers/cxl/cxl.h b/drivers/cxl/cxl.h
> index baa6df2d362a..ceabc9dfba47 100644
> --- a/drivers/cxl/cxl.h
> +++ b/drivers/cxl/cxl.h
> @@ -314,14 +314,12 @@ struct cxl_decoder {
>  };
>  
>  /*
> - * Track whether this decoder is free for userspace provisioning, reserved for
> - * region autodiscovery, whether it is started connecting (awaiting other
> - * peers), or has completed auto assembly.
> + * Track whether this decoder is reserved for region autodiscovery, or
> + * free for userspace provisioning.
>   */
>  enum cxl_decoder_state {
>  	CXL_DECODER_STATE_MANUAL,
>  	CXL_DECODER_STATE_AUTO,
> -	CXL_DECODER_STATE_AUTO_STAGED,
>  };
>  
>  /**
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

