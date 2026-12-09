Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829614;
	b=DNK3TSWprHtFowwgQmuU5mcBq8jIL8a158CSM5V28UOKEq7iv6wyWhmCud6S5HXib+k7
	 xrZuXdMlH3gK+Y83zOQiSYLy2q3M53C5EfWxG7jNke2r70fePrwsVWyQ9a4iJwoVkPrad
	 AwIWurdv4jQS4GEmUqTUGXd9fs21gkdVjb6TVaTEgFEl8dLo11xvFOf8R2/Gn9Edaj9Hq
	 tpt8dSbiCQeH4ECXMqPoXtIUAzGWt+3JSQTz7MXQNgekxDwpPEiDer/g/blQJ9oh6RC4B
	 4abwxO6i6eXGIiuevxteYoa9UiJEAxm+BHzcv4yq+C6qdatrcIfHWCL7oG/yn3/jkrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829614;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=3pf9fWFIHJjDpoCcN4oFUEuDrYkOLob9O9ZpL6AdX8c=;
	b=BlKDwGGpqYCBlZF0grn1WVRALtOxER+uLdqSod+TPsgTVRvz0qnbH/9I7OQ5FIAM245p
	 8o6AYkBr4X78s6PbWk1KMiVlfU1prqtFuGMnWK0Ns90gmhUzuZGjikBc3T2XuDyN82rq1
	 9yISEZtVakXTTw78iugtWFYb51NU3/HoFWjlaJN0Y+EQf8X4Njoc9uD91aQf+SMWETDJL
	 cG8DaFv/Fs5LPImei+A7lBW7eScq/rZEpKYBXt4l1/njnaxYEDYVHW4weZBgWoGA5QuJw
	 eVKFWUyzn1adfBKcGo/L00lOPNqVpp5yR4o65lTBeebbk9rFSmwrt1PKxpmfoXuUyRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Aomrmx1s;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CEC7606A32D
	for <linux-cxl@vger.kernel.org>; Wed,  9 Dec 2026 15:20:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CEC7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Aomrmx1s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796829614; x=1828365614;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=3pf9fWFIHJjDpoCcN4oFUEuDrYkOLob9O9ZpL6AdX8c=;
  b=Aomrmx1sqcAJefPWfqqZiNbnmC6Yz8ec9DOKY2HwRmiHkHid2HeSmvo9
   Ebt0Awh39D0Fr9x/P655Cp00VpU3fpZ+lqGqA8CLte3p0o81vAeOSfnG2
   Ez7phhDzuo7t26Vp7gWIUc2XniiNriHamfHioBbYjp55b2pR9v6tu9yKe
   ZmatTwKSftaZoCXXkVdvZfjf9rRwo9EkfJWVVjvM0mQTI0NvIaHGKJkYd
   vLAhsitfJN+SknqfDBha70qJzFGbZ4X2RUFudV3By/40D5VRBe9iv98NS
   5coIQzOrIBpZO7KNZgwPut0Qc7xRYK1Cs+qH9RkiBW9slgzYV3yjWX4bb
   Q==;
X-CSE-ConnectionGUID: KRvDri+vQnWtDCXlPqSPGw==
X-CSE-MsgGUID: tQa+WNsAT2mZnw7ndQLB1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5727007"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5727007"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 07:20:13 -0800
X-CSE-ConnectionGUID: Ofz53MyITOKJva0dUHy1Ew==
X-CSE-MsgGUID: nl7sv1qiQ52AMVdF7eHtjA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15102026"
Received: from ssimmeri-mobl2.amr.corp.intel.com (HELO [10.125.108.244]) ([10.125.108.244])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 07:20:13 -0800
Message-ID: <339ed1cd-924b-4643-ae2f-ff5e3fee1cff@intel.com>
Date: Wed, 9 Dec 2026 08:20:12 -0700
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
Subject: Re: [PATCH] cxl/memdev: Avoid divide-by-zero in cxl_fw_write()
To: Alison Schofield <alison.schofield@intel.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Jonathan Cameron <jic23@kernel.org>,
 Vishal Verma <vishal.l.verma@intel.com>, Ira Weiny <iweiny@kernel.org>,
 Li Ming <ming.li@zohomail.com>, Richard Cheng <icheng@nvidia.com>,
 Ben Cheatham <benjamin.cheatham@amd.com>
Cc: linux-cxl@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
References: <20261208232600.710265-1-alison.schofield@intel.com>
From: Dave Jiang <dave.jiang@intel.com>
Content-Language: en-US
In-Reply-To: <20261208232600.710265-1-alison.schofield@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/8/26 4:25 PM, Alison Schofield wrote:
> Firmware upload uses the slot count from Get FW Info as the divisor when
> selecting the next firmware slot. If the device reports zero slots,
> cxl_fw_write() divides by zero in the upload worker, causing a kernel oops
> or, if panic_on_oops is set, a panic.
> 
> Reject a zero slot count in cxl_mem_get_fw_info() so the upload fails
> during preparation with "preparing:hw-error" before any firmware data is
> sent.
> 
> Fixes: 9521875bbe00 ("cxl: add a firmware update mechanism using the sysfs firmware loader")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-12d8d0ce-1cfd-4890-a5da-6f902e768a83
> Signed-off-by: Alison Schofield <alison.schofield@intel.com>

Applied to cxl/next:
bf260c02213f

> ---
>  drivers/cxl/core/memdev.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/cxl/core/memdev.c b/drivers/cxl/core/memdev.c
> index 787988e92965..b9947fcf3f45 100644
> --- a/drivers/cxl/core/memdev.c
> +++ b/drivers/cxl/core/memdev.c
> @@ -901,7 +901,8 @@ static int cxl_memdev_release_file(struct inode *inode, struct file *file)
>   *
>   * Retrieve firmware info for the device specified.
>   *
> - * Return: 0 if no error: or the result of the mailbox command.
> + * Return: 0 if no error: or the result of the mailbox command, or -ENXIO if
> + * the device reports no FW slots.
>   *
>   * See CXL-3.0 8.2.9.3.1 Get FW Info
>   */
> @@ -922,6 +923,11 @@ static int cxl_mem_get_fw_info(struct cxl_memdev_state *mds)
>  	if (rc < 0)
>  		return rc;
>  
> +	if (!info.num_slots) {
> +		dev_err(&mds->cxlds.cxlmd->dev, "device reports no FW slots\n");
> +		return -ENXIO;
> +	}
> +
>  	mds->fw.num_slots = info.num_slots;
>  	mds->fw.cur_slot = FIELD_GET(CXL_FW_INFO_SLOT_INFO_CUR_MASK,
>  				       info.slot_info);
> 
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364

