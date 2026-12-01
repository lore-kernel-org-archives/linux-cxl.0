Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158362;
	b=ajcmCyigTbj59ewnv3SY4cSv7gpeXIGIrsicpC5tvS3T4cEfgULb6QCxL3mzoz8JM5oh
	 bK37mp11qLbrfEbeBXHUeeovJVpR4fId9tyee3t0MlCn4naY5rACww85umNdpScz52xMe
	 1fWOSY6waAVDYrlc5hsuJugRito5+23e5d23cCXJ+gW5WCvB9xIMqr5m62y9nZL+S3Bqc
	 WoNd5ckFTypnHukr2+q3zAp5OskB1T0SPdx92ED9ztC3Iy3B3LyWh10H5LULZddXxp+V1
	 AFRBt42IDevt2WMdykcWYTMyThnqUxX4ClvUhJaXwKeLIigktOYPihapQZkDi6SIsZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158362;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=9jjwfZoGAdgyWAqplk5naBzo8Ork/xgjJBc4vbWZXPM=;
	b=Yl58aZsDiQI8xR58dSLOuN4FXa+LPkAHW5e5O6duD2rMTO9snRJOfVcs26UQaRclY/vL
	 ygsv2dUBuH+cDfaU3LqkkUoD6unw+fNur8ADrIDdj6doHu+JUxi16SMUuoB2DbyQHT1OP
	 MYTIxQKAeTU6xRCjeZQ3QQsFewn8VbBrH5NlUZS58fXBdHLka5fcCzW8T3THPbDMsofnl
	 ZJsMqjvGexVjFC5UobtETEOOcePQ9oAwuPUfWEHaI0y8jads1IGFVEtIbVKb1kc89iQlh
	 NJA1pp6Z+klZUs9dDxS5cytjSrUuTEgwWrCr+mMIqbWUapAxqaejM2F6SFRYUdjbsUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BEb58H3P;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF120606A31A
	for <linux-cxl@vger.kernel.org>; Tue,  1 Dec 2026 20:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF120606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BEb58H3P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796158361; x=1827694361;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=9jjwfZoGAdgyWAqplk5naBzo8Ork/xgjJBc4vbWZXPM=;
  b=BEb58H3PvSNqL0RCnh1lvHYL7qzPZHsFTzCikcFYX/KbRN2BS+2SF+mb
   tWnAF/n6Z1wMeqR1xP9yAi2bLC4mFUVQaIB5RmG1KaZnWh8yQ5STWR0+z
   WRFay2ApdyeFRMRE+WUN9jXvZ1Xp6xXWFT1qf4o61KwlzPKYxc0A5MysH
   pxuEanhznUqglISkxt7asgmHWl/9GhzgKoVqXnlUT6Mtz6y7w5B5c5P30
   VK96LnK5sOkeFfcK7M9JeP4YWEc7+xFhS55taNg4vAHm9g4kAfGESTO+B
   hDHWbh22b3RhGMN3qrqKPbpqmX01ye+7KP1vTV2c1NhaKX+1wfZK0TWev
   w==;
X-CSE-ConnectionGUID: yyYW6LCMRfSZ153EOSasHw==
X-CSE-MsgGUID: g4hsXkHnSWCmu1d3xkn0cg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4942620"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4942620"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 12:52:35 -0800
X-CSE-ConnectionGUID: TL6uAX1xSJG4osKKKAs2iw==
X-CSE-MsgGUID: 5DH5PZCHT0ud3PATHbzkQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13163767"
Received: from gmitchel-mobl2.amr.corp.intel.com (HELO [10.125.111.29]) ([10.125.111.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 12:52:35 -0800
Message-ID: <0e0c4ec6-9fc4-4160-8d84-6d24fd7d161d@intel.com>
Date: Tue, 1 Dec 2026 13:52:34 -0700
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

Reviewed-by: Dave Jiang <dave.jiang@intel.com>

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

