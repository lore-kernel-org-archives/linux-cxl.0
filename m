Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691383;
	b=3ACyR9jNOTu/wFCf26hXaGoiYfIQKDBHMaQVHJFSxROpX1wX+oD+Ja3GSNiGhJnu+SSg
	 ivvhb3f0KGjje2rItmY2UHHwngHsrxO5ZhIIKD3wBz2Uy7s2VNUCn7E7C568d8C9jbQ6P
	 4Bq13LA9CXRfOyvQRbuq4TBprCbfJgpZlCfbAKqg9mO6zf4g0WgYB6J+donY1TiGttPHq
	 HEAAj0pw/V5TpN8lCFiPsysmJZRVLeL+eK45VcNHOmGjyP9MXzq79JM2F7dCzBTnhkT3e
	 zb2VC/nagg/awTNPz4xbR+D9dGRUoQWVrSyS7v6HvvCiGDvqh7P9XP+cgJcHkrf+7ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691383;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=pT2HP42PI3nx91GOJohkuoC38ZK7BrPDrJO/txGNQgA=;
	b=0DDNPE89MnAXV0UdyPRGP1HbaHcXZHo05pTxg29SuHhl89608uv7flbqrdUHKCUaRByf
	 uQPdoH+ZK0cw6Yas+QhuvNn/1YfrSVaDI3vJxnCN9HJ0bnBFdus+TcyxT4hwxr8jfDmRi
	 AQP9T2+wigEVxsCGZYedWnhtIYET1iHQZJWgn/5A9Z8LVvgAb/odYsK3r3gR0Q7L9m3rn
	 H4jnSReeSOS3XqyRloXLZT9t2NA4824wEXdCc6SeXiUoa/ERqrIc8KiKj14M2OvZa6O1L
	 7R1pSXBpc7kGpAiJeLcRXYKrW3ADo/1riMXyAgaHD7pV0Nb29K5GEHMum1n1zT1BVFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U2V7p9aI;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 081EB606A31D;
	Tue,  8 Dec 2026 00:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 081EB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U2V7p9aI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796691383; x=1828227383;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=pT2HP42PI3nx91GOJohkuoC38ZK7BrPDrJO/txGNQgA=;
  b=U2V7p9aI6QRvHO4+HMXB9ut5dhymlN/lBImZh4EYV+/TpejJmIayucvl
   woIT3Agm9gmt5ApPV5Hvt2wkBgj0Y7pLu7FbVv4sWSzYmPXGwxlL7Yv/F
   lb8pyBH2/KG72B0uX6svliJFKS8cDpjInSqmRPQCbuqjL9b0I8XiTaK8o
   UcPM9CsN9TEoq3kLscJsdaHa671hTnL80AGgKgvKDlc/RikFrj5lHqkng
   Tk5tQj7qMpV24FPK4l9YpAsNR0WYrtyqZ80upXwkHqyJmWePMVysV8G0O
   fm33+DgGASdvIYhrofoWVQgqyNqqeMB8TcQJNoD0qj82HaqaNqs4a9AkH
   Q==;
X-CSE-ConnectionGUID: JSGEOXTMTWKDZfDyaSow+A==
X-CSE-MsgGUID: Qj69qW+0QHSW4m9k+cb9Og==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5667975"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5667975"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 16:56:22 -0800
X-CSE-ConnectionGUID: e1gMMqmWSGCgs71ogT1E/Q==
X-CSE-MsgGUID: baCGXZlQS26th5TAdO/uiA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15362981"
Received: from gmitchel-mobl2.amr.corp.intel.com (HELO [10.125.108.159]) ([10.125.108.159])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 16:56:21 -0800
Message-ID: <aa2ad102-6e57-4450-8755-1ccc84336a50@intel.com>
Date: Mon, 7 Dec 2026 17:56:20 -0700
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
Subject: Re: [PATCH v2] cxl/region: Reject freeing the HPA of a region with
 attached targets
To: junho.cha@xcena.com, linux-cxl@vger.kernel.org
Cc: Ira Weiny <iweiny@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>,
 Jonathan Cameron <jic23@kernel.org>, Davidlohr Bueso <dave@stgolabs.net>,
 linux-kernel@vger.kernel.org, Ben Cheatham <benjamin.cheatham@amd.com>,
 Alison Schofield <alison.schofield@intel.com>, Li Ming
 <ming.li@zohomail.com>, Richard Cheng <icheng@nvidia.com>
References: <20261203-junhomax-fix-cxl-region-free-hpa-targets-v2-1-a2d3f70ceed8@xcena.com>
From: Dave Jiang <dave.jiang@intel.com>
Content-Language: en-US
In-Reply-To: <20261203-junhomax-fix-cxl-region-free-hpa-targets-v2-1-a2d3f70ceed8@xcena.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/3/26 1:31 AM, Junho Cha via B4 Relay wrote:
> From: Junho Cha <junho.cha@xcena.com>
> 
> free_hpa() only refuses once the region is CXL_CONFIG_ACTIVE. With
> some targets attached, root can write 0 to size, which returns the
> region to CXL_CONFIG_IDLE and lets interleave_ways,
> interleave_granularity and size change while the attached endpoint
> decoders keep their old settings.
> 
> The region can then be committed with endpoint decoders that do not
> match it. If interleave_ways shrinks so that an attached target's
> position is out of range, attaching targets until nr_targets reaches
> the new interleave_ways can lead to a NULL dereference in
> cxl_region_setup_targets(). Deleting the region and later unbinding
> that target's memdev can lead to a use-after-free in
> __cxl_decoder_detach(). All three were reproduced with cxl_test.
> 
> Refuse to free the HPA while any target is attached, and drop the
> CXL_CONFIG_ACTIVE check, since a region reaches that state only once
> all of its targets are attached. libcxl never writes 0 to size, so
> cxl-cli is not affected.
> 
> Fixes: 384e624bb211 ("cxl/region: Attach endpoint decoders")
> Cc: stable@vger.kernel.org
> Signed-off-by: Junho Cha <junho.cha@xcena.com>

Applied to cxl/next:
09c6c4741dc1
> ---
> Tested with cxl_test on cxl/next. Writing 0 to size after detaching all
> targets still works. Before commit b3a88225519c ("cxl/region: Consolidate
> cxl_decoder_kill_region() and cxl_region_detach()"), the use-after-free
> case only triggers a warning.
> ---
> Changes in v2:
> - Drop the CXL_CONFIG_ACTIVE check, which the new check makes dead code
>   (Alison).
> - Link to v1: https://patch.msgid.link/20261124-junhomax-fix-cxl-region-free-hpa-targets-v1-1-9229ae407595@xcena.com
> ---
>  drivers/cxl/core/region.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
> index 237172b33f55..8b5a69490c7a 100644
> --- a/drivers/cxl/core/region.c
> +++ b/drivers/cxl/core/region.c
> @@ -772,7 +772,8 @@ static int free_hpa(struct cxl_region *cxlr)
>  	if (!p->res)
>  		return 0;
>  
> -	if (p->state >= CXL_CONFIG_ACTIVE)
> +	/* Attached targets hold the current geometry, detach them first */
> +	if (p->nr_targets)
>  		return -EBUSY;
>  
>  	cxlr->hpa_range = DEFINE_RANGE(0, -1);
> 
> ---
> base-commit: 32af7819352bae9c690ebe277a44eceb501d5c68
> change-id: 20261124-junhomax-fix-cxl-region-free-hpa-targets-0838a7a4e93d
> 
> Best regards,
> --  
> Junho Cha <junho.cha@xcena.com>

