Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796774336;
	b=wLHfMzSMRyeUHr5hHq7FLG31Qx4VWpKo/UPXXYj19uI5h772xic0XoECnPwXvEpMiBoq
	 6Dwib89CU3z5eqDjGp1fJLFF3ROvqLjrQi/DoE3F5VX4cgQ4YGEZc/ep3atPX/s4Pj3gC
	 QmECM2fUlKDFboSc3V0X71DSWjkbipFh62Z5HtZzN6HnXUy3nMH066pdVAVkO4h727QBG
	 GqR97W31SEmQFuz+6brfcFHyIH/6DJB/ZSVOYC/folpfZVt6v//dycDbH6RW1R4f/p9Cv
	 emxVMWX3nKFf9NrEOtrP0Ga5I3U+xfb4mB8jfw5aSyZR8sTnh1TcS+QIKf5Hrifl/5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774336;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=MxWOSkuthGtWJBud7TT5Eo3oYE2GyLJaZSxrHg/9UnE=;
	b=Sk99xaHvr8T7nDDvSa3fX9bWf6QCvFH0IeVuXJlRWD2ktRPmmsVGXiw7yh6Xx/R4moAi
	 v5wHY7BeGnFVR44FeIIeFqRgPFYX+0JSfNezjy8VJy13tgHU13ukRZyhii2CGpDWrJ3eL
	 7SO55dbR0xox9sQSDK/vaZPAKDrJK1iFo1qWe+GX/imsbaVGtKfKuvennKpfd0PSDFq5M
	 9LrcbBg6QuoqOXeFfMi0Gm6gXUoVSN9UjGb068zyahyMiaEu5DmBD/rIGiGB11adFZKk0
	 wtRTaR2WcChdbU6HS3xK2Pm7oPV4G2gg3k4RckJKvMrsEWUgQRCIX5LUpgnXnuA4MjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W1K0MK18;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A32606A333;
	Tue,  8 Dec 2026 23:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08A32606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W1K0MK18
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796774339; x=1828310339;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=MxWOSkuthGtWJBud7TT5Eo3oYE2GyLJaZSxrHg/9UnE=;
  b=W1K0MK183nftCy1XnDBOEnfTd3jES8+DVez0/ebg3SSsWl+OdyAn4Z1y
   JZKj4E3KFIDneR+t22WLynjRkPbyCQccgMOGLtNnpX5jGBjiigF9eMhio
   2Ie6NWC6U+Be5Y+8ew1Dv4tBaxdxnx5xmq5A6mGibJyWeldZqOdkvUXyH
   E2JIYPRWmHIRvw42H6Drm5EfgCJ8Tv4xaw4jnFIPc859QdvTGtoLYoxfo
   vCEkLCD/Gn5BWctRBfVL3+ADeaV3Q+hiMYtEg91RllgLxTeOUcYhaA9hI
   hGyTFn9k7Hck1/IQNRWkDRmFhCNuG6UJl2sUdk/1Ur2OpKEMd35/5BqZe
   w==;
X-CSE-ConnectionGUID: TJ2z+ivDQwKtrAU1otvV9A==
X-CSE-MsgGUID: JEzUI1EYQgS1tG/WiG5GKA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5623084"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5623084"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 15:58:58 -0800
X-CSE-ConnectionGUID: GBNgv13XTLmhJhFaCX6+SQ==
X-CSE-MsgGUID: +sAkqA+AQBqolmND4KPgHQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15026411"
Received: from gmitchel-mobl2.amr.corp.intel.com (HELO [10.125.108.214]) ([10.125.108.214])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 15:58:55 -0800
Message-ID: <af6e7982-e4e6-4aa8-9f37-269741f586c0@intel.com>
Date: Tue, 8 Dec 2026 16:58:53 -0700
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
Subject: Re: [PATCH 0/2] Update Vishal Verma's maintainer entries and email
To: Vishal Verma <vishal.l.verma@intel.com>, nvdimm@lists.linux.dev
Cc: linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org,
 Alison Schofield <alison.schofield@intel.com>,
 Vishal Verma <vishal@kernel.org>
References: <20261208-b4-vishal_maint_update-v1-0-0ec55310424b@intel.com>
From: Dave Jiang <dave.jiang@intel.com>
Content-Language: en-US
In-Reply-To: <20261208-b4-vishal_maint_update-v1-0-0ec55310424b@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/8/26 2:28 PM, Vishal Verma wrote:
> My Intel email will stop working soon.
> 
> Update .mailmap to point at my kernel.org address. Move myself from M:
> to R: roles for NVDIMM, DAX, and CXL.
> 
> I expect this can go in via the NVDIMM tree with acks from CXL.
> 
> Signed-off-by: Vishal Verma <vishal.l.verma@intel.com>
> ---
> Vishal Verma (2):
>       mailmap: Update Vishal Verma's email address
>       MAINTAINERS: Move Vishal Verma to reviewer for CXL, DAX and LIBNVDIMM
> 
>  .mailmap    |  2 ++
>  MAINTAINERS | 10 +++++-----
>  2 files changed, 7 insertions(+), 5 deletions(-)
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261208-b4-vishal_maint_update-c08da63badbf
> 
> Best regards,
> --  
> Vishal Verma <vishal.l.verma@intel.com>

For the series,
Acked-by: Dave Jiang <dave.jiang@intel.com>
