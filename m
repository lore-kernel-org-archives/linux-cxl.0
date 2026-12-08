Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747699;
	b=EOFbyWhY5xYysJgWMNGpCx08r7pEkAAcfWOkmy/RemnsNxcFY74ZFwsbqtXnZU52u9lG
	 VxtSoxU0eHRcj4b/CXL442JpfkMyQcgcS0ZXPSnVfPiFpsth0Hip0ZCBz8ds6p6rgiQzf
	 RzH7+qvPKyffFMk7jQObS9F7qC0tMJlBSXzHUreEAjeWkbmEU19+CpYWhiqlmsjAlPSds
	 bQBm8FOoPYcZUpwJsaka4Zs3PmzuleGXK5TUKQ0US28PqIlW6IVrAGm60tgFdV5M+ZwHT
	 EfI+wiMug9+0vr261LH/jwi8p40t5eIjdgUXwt1ycvngtVKzZsTnSiDXo3td8z4rw0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747699;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=u6Qp5+wXLDNsKxZNqlA0q5C85BFEujB/pk0sY6dPkKs=;
	b=HSaqTwGWI1cbB+rAzzuV9KJbXxixTLOO5E69ArZzUx1dlPq9mTTEB2akJfLmCiJxjCJG
	 VnwfeXeDuHr2QwZ1y3HZeTnV9OhsH8+Recbt1NBzrqqCRHuyTEuEzxw60aBuZa+WXpaPl
	 bt15iUEckxFZYbjIICIT/XKyideF7Gn2DBRPM+uBfywiFoFSsusdZC9xuYa+F0/pGnaEV
	 owtc6++X0PgHCmmtEhyTdKD81tk+U6cfIX4guBsZMjxRO0cUbrsI8jQhR1UzQb7LSkgs2
	 QPNhFK07e6NAU3uzwwVv/FfCbtJbF5AopYw1XU382FH0DPj93jJKFQJ48sbXELGJPqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZUjN6m2I;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30F28606A31D
	for <linux-cxl@vger.kernel.org>; Tue,  8 Dec 2026 16:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30F28606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZUjN6m2I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796747699; x=1828283699;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=db0XA3zqN5WgTB6mfSif94ZZ+xmFoLpjrQzv/UnaKzI=;
  b=ZUjN6m2I1AafkLhJ6ZfXEsqV9gQuFZoHuPKGo1mAvQJe7cZEo+RkZoyv
   L5kFnjMOLUo0P7UxpAkw+KLuQykG3AwBeWWdeCoPLttKc8+ZMMwaRhLIs
   lgrH8t4daAGhC3/aqw8caPEg4nS6mq2xd3xk2C07R5AtWdDrE5+r5pwm0
   LZ4MY2sU+5OUgyJJ/40bgqKHStUKJTCkjtovRC6cwJaMzl9HczaxGi/8L
   nzX0CVwsglAxRMxgKgnpwXR5XgC7NCGyH1IdYHDtpf+/4Cb4CPfSaR1HU
   xFo0Rj0lA9+qgJ7PsK6Vf7ANCyZyDONdxl4soeB0/HTYJQNgitfp5aAQy
   w==;
X-CSE-ConnectionGUID: 243p2OibRY+nrCRl7++yGQ==
X-CSE-MsgGUID: GthYANI6TQihrUzUS/zNqA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="66204"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="66204"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 08:34:59 -0800
X-CSE-ConnectionGUID: H8z90BMpRl+OpV30kTDzEQ==
X-CSE-MsgGUID: 4SoBXiCwSXyKUQZjqC/k1w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14814533"
Received: from rchatre-mobl4.amr.corp.intel.com (HELO [10.125.108.191]) ([10.125.108.191])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 08:34:54 -0800
Message-ID: <16b6270c-d568-47b3-9646-b5ca0e096784@intel.com>
Date: Tue, 8 Dec 2026 09:34:51 -0700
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
Subject: Re: [PATCH] cxl/hdm: Reject decoder mode changes while DPA is
 allocated
To: Alison Schofield <alison.schofield@intel.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Jonathan Cameron <jic23@kernel.org>,
 Vishal Verma <vishal.l.verma@intel.com>, Ira Weiny <iweiny@kernel.org>,
 Li Ming <ming.li@zohomail.com>, Richard Cheng <icheng@nvidia.com>,
 Ben Cheatham <benjamin.cheatham@amd.com>
Cc: linux-cxl@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
References: <20261207221547.669415-1-alison.schofield@intel.com>
From: Dave Jiang <dave.jiang@intel.com>
Content-Language: en-US
In-Reply-To: <20261207221547.669415-1-alison.schofield@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/7/26 3:15 PM, Alison Schofield wrote:
> Changing the mode of an uncommitted endpoint decoder leaves any DPA
> reservation in the original partition. This can leave a pmem region backed
> by volatile capacity, so data written to it can be lost on power loss.
> 
> Return -EBUSY when a mode write would change the partition while DPA is
> reserved. To change modes, first release the reservation by writing 0 to
> dpa_size. Clarify this in the ABI documentation.
> 
> Fixes: cf880423b6a0 ("cxl/hdm: Add support for allocating DPA to an endpoint decoder")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/linux-cxl/sashiko-outbox-253530@kernel.org/
> Signed-off-by: Alison Schofield <alison.schofield@intel.com>

Applied to cxl/next:
a2979489e9c6

> ---
>  Documentation/ABI/testing/sysfs-bus-cxl | 8 +++++---
>  drivers/cxl/core/hdm.c                  | 3 +++
>  2 files changed, 8 insertions(+), 3 deletions(-)
> 
> diff --git a/Documentation/ABI/testing/sysfs-bus-cxl b/Documentation/ABI/testing/sysfs-bus-cxl
> index 7352dbd70bc7..f0520075d6e7 100644
> --- a/Documentation/ABI/testing/sysfs-bus-cxl
> +++ b/Documentation/ABI/testing/sysfs-bus-cxl
> @@ -352,9 +352,11 @@ Description:
>  		not actively decoding, or no DPA allocation policy has been
>  		set.
>  
> -		'mode' can be written, when the decoder is in the 'disabled'
> -		state, with either 'ram' or 'pmem' to set the boundaries for the
> -		next allocation.
> +		When the decoder is disabled, write 'ram' or 'pmem' to 'mode'
> +		to select the partition for the next DPA allocation. Changing
> +		the mode while DPA is allocated fails with -EBUSY. To change
> +		the mode, first release the allocation by writing 0 to
> +		'dpa_size'.
>  
>  
>  What:		/sys/bus/cxl/devices/decoderX.Y/dpa_resource
> diff --git a/drivers/cxl/core/hdm.c b/drivers/cxl/core/hdm.c
> index 6329eb3b9214..ba3cf2170ff8 100644
> --- a/drivers/cxl/core/hdm.c
> +++ b/drivers/cxl/core/hdm.c
> @@ -645,6 +645,9 @@ int cxl_dpa_set_part(struct cxl_endpoint_decoder *cxled,
>  		return -ENXIO;
>  	}
>  
> +	if (cxled->dpa_res && part != cxled->part)
> +		return -EBUSY;
> +
>  	cxled->part = part;
>  	return 0;
>  }
> 
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364

