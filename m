Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691244;
	b=xXVKQg1WqpRBfHDqdzeJCLMB337k7NujiH235ztdTETCWkGM/+m2KRdUJWYwSd3ukkSh
	 DP8xeAyokm8gBcGsFzQ+51Pf+ZK8FNv8ALiKWEgzYGyjKPlO4KOQxht5x1068IzZjXDI7
	 Pegw8K9quLFxEwOKUNnd9IeE4Hq0kbGDtwwj14XuxxjrGlqh5wiv02qvzoEWALPFhfBE6
	 rbyQszFrJ4D/xpRrAqGmc96vvYhal9A1sxBhMtW0d8abIgFHl6YPiH0ssvPW2/D21p/xO
	 UJBc22cEA+fM86SDKI/q70ps7d1zZzNubZKCdotC4ZnGqhma6OhaEiU9/TVryqAEoJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691244;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Xzx4hBLZPXkrplie64TDf2EsBdXKWKc5Lr0Gr+G/TkI=;
	b=hQGcN4kjLQ3A6iyc79YLbOnwHvHirQRX3N8ykSW+gjNdebn/Vbx7f4/mZoLdn2iUxbvQ
	 s9oEISj7A071yG2Mw/YuR2/Sr5mmfqCn/d3Mne0O4v8JySZ4opkS+AvYdVs5tH5cBI8qS
	 Itsrt3irKwOJXLH06zYBwOugGhmawIFlDG+1pI5amtdWGr9l0y4SonGFlUguFg/Wdo+1L
	 RVahgmwxeTJGcVemOGIi7usKRZlPta1/9Gn5s4pl3eMGtm4sp5f6NIEe4pCYufWQfm4iW
	 APdsb/KbBo8nidXyD31JxLwbXLxo5n3UOuCD2H+8BJdZMTbGajPrQIbVcoyDmg5nF3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hm4dNPef;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD0C4606A31D;
	Tue,  8 Dec 2026 00:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD0C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hm4dNPef
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796691244; x=1828227244;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=Xzx4hBLZPXkrplie64TDf2EsBdXKWKc5Lr0Gr+G/TkI=;
  b=hm4dNPef6gZHFnMOisrx6BPiCsc3DIkAhpXXwo6n2Q1YXELmFqSuN60/
   ILQGkgxhkIi/IEZtHkeLLHiXsmzWw2MGTyb0ljFoecE4C8gtHN7YECXrz
   T8LPwltxWr5ym/PzmFsqIifD1yILI2XbsriZy72AbWwhQjoRbD1q27QWI
   bujL/x+EsLgwW9ZjgYoqkb+H2NhhavoIJ+sOEFkNdsZjsCchv5ir/9etu
   IFEKhlG1PS8+Pkr4WQT31wQd1oeAqOmCngkwbkLdTGLDuJo21ARZNKb0H
   ahLFtp04oq1NndJDFfkD/ax/ZzCBkKOvAveTh8xJ+2YJwvjRt+2qFh9i0
   Q==;
X-CSE-ConnectionGUID: a1p93DBbTfOnQjOO5M1uXQ==
X-CSE-MsgGUID: kviamqXFS52Xm/zmDfeJqQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5537328"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5537328"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 16:54:04 -0800
X-CSE-ConnectionGUID: 7Y0sT6g7STK+8wTiB/Sy4Q==
X-CSE-MsgGUID: lfRZ7x4+TTeJm12KIg9LMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15088699"
Received: from gmitchel-mobl2.amr.corp.intel.com (HELO [10.125.108.159]) ([10.125.108.159])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 16:54:03 -0800
Message-ID: <d476095c-35e4-44e2-9075-32cefd1fa0e9@intel.com>
Date: Mon, 7 Dec 2026 17:54:01 -0700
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
Subject: Re: [PATCH v11 0/4] cxl: Repair poison enumeration regressions
To: Richard Cheng <icheng@nvidia.com>, dave@stgolabs.net, jic23@kernel.org,
 alison.schofield@intel.com, vishal.l.verma@intel.com
Cc: iweiny@kernel.org, ming.li@zohomail.com, linux-cxl@vger.kernel.org,
 linux-kernel@vger.kernel.org, kaihengf@nvidia.com, kobak@nvidia.com,
 newtonl@nvidia.com, kristinc@nvidia.com
References: <20261207073519.66191-1-icheng@nvidia.com>
From: Dave Jiang <dave.jiang@intel.com>
Content-Language: en-US
In-Reply-To: <20261207073519.66191-1-icheng@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/7/26 12:35 AM, Richard Cheng wrote:
> This series repairs four poison enumeration regressions introduced by
> commit be5cbd084027 ("cxl: Kill enum cxl_decoder_mode").
> 
> Patch 1: cxl_get_poison_unmapped() ends the partition walk when it
> encounters a fully mapped partition. Continue to the next partition
> instead, so unmapped poison in later partitions is still collected.
> 
> Patch 2: the unmapped scan tolerates -EFAULT for RAM partitions but
> leaves the error in rc. If no later query overwrites rc, enumeration
> incorrectly reports failure. Clear rc before continuing past the
> tolerated error.
> 
> Patch 3: use the ctx->offset handoff from the committed-decoder walk
> as the starting point for the unmapped scan. Starting after the highest
> DPA allocation leaves ranges allocated to uncommitted decoders
> unqueried. Resume at the committed boundary and scan later partitions
> from their beginning. Record the handoff each time a decoder is
> queried, so a decoder that is not contained by a partition, and is
> therefore not queried, cannot overwrite it.
> 
> Patch 4: cxl_get_poison_by_memdev() can overwrite an earlier partition
> query failure with a later success. Stop on the first error that is
> not already tolerated as a RAM -EFAULT, preserving the failure. Move
> poison_efault_forgiven() from region.c to core.h so the memdev path
> can share it, as suggested by Davidlohr.
> 
> Changelog:
> v10 -> v11:
> - Patch 3: Update the poison context each time a decoder is queried
>   instead of only at commit_end, which fixes the issue Sashiko reported
>   against v9 patch 3 [2]. The ctx.offset reset added in v9 and the
>   ctx->part < 0 check in cxl_get_poison_unmapped() are no longer needed
>   and are removed.
> - Patches 1, 2 and 4: No change
> 
> 
> Best regards,
> Richard Cheng.
> 
> Richard Cheng (4):
>   cxl/region: Scan all partitions for unmapped poison
>   cxl/region: Don't leak tolerated RAM -EFAULT from unmapped poison scan
>   cxl/region: Start unmapped poison scan at the committed decoder
>     boundary
>   cxl/memdev: Don't overwrite the error from an earlier partition poison
>     query
> 
>  drivers/cxl/core/core.h   |  9 +++++++++
>  drivers/cxl/core/memdev.c |  8 +++-----
>  drivers/cxl/core/region.c | 34 ++++++++++------------------------
>  3 files changed, 22 insertions(+), 29 deletions(-)
> 
> 
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364

Applied to cxl/next
d2281515182a cxl/memdev: Don't overwrite the error from an earlier partition poison query
62810d7b83b1 cxl/region: Start unmapped poison scan at the committed decoder boundary
f939513848c4 cxl/region: Don't leak tolerated RAM -EFAULT from unmapped poison scan
51caa582459e cxl/region: Scan all partitions for unmapped poison
