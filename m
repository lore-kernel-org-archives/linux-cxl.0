Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796774274;
	b=aksU1lhykuU3gZoDWittJYNMkYqIuDfjDtBN875PyAJmqzUxw0T8+ABRzxYgbwR/ibLW
	 b3aZ3CqRo8vQYZXxQYoQ5KWgUyUGIzSpBYyuTlgt5t7Bm/+3gcb+UhZRolTpUqH3zwXab
	 Mo9oLaR4iXV+DGWa8Wt3wI2aMu8HoskRbe7GM0AP7Ce7B09hcbEpQtbZPnydqZ/BJl+5c
	 CkYhOpVnhZXdgCaGWwW1LfhTXVMnFYG42ZjVCB9qpOeAyo4t8V5Fdcv3cclNuixFCv/Fi
	 yXYfsXHtvlRT8jrPGSfzLxCVdhP0iFwRrCPu9l4E4sHKNj6jEQZS7pKuzlBnCFPZbIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774274;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=khlIM/MefyN2hlF/irA9pfcYB30S3BgzmTzRZpkKWT0=;
	b=UNb+iX0gxydjA0xLvgXiKJQSW8l32K2yUzUnSqHE1av0xWrcTlHRXay1ZbcoW9PI4quO
	 Y17gYA99H5KKVi4KibpI0H3jss4HvWcMu+L7xEDpbPvxbyXPxv24vGoRE4l1OTzEcbI0W
	 L9zvWErHRgDXqlr1vaPXZm98EZwDqLZvVP5enkc/exZ6WfZRx+Q+OpzBVS2dh30+9hJ6s
	 vDHnd8SX/Rua7DyP5VbPnDlUrfHZQyPI/5S10vcmYZpRPS5jPPwvhuSpvlnepDJuTg8ex
	 p9Sb4vBztDm2Nmixj/f2nPWZUj8zeAo6y3phPVkg2aqks/Tleiv0lLbwwVxRzq9IRNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ClAskD4a;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F8F606A330
	for <linux-cxl@vger.kernel.org>; Tue,  8 Dec 2026 23:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39F8F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ClAskD4a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796774276; x=1828310276;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=khlIM/MefyN2hlF/irA9pfcYB30S3BgzmTzRZpkKWT0=;
  b=ClAskD4a6QPE1YwAsbZFwyRQXqAv05Ki/PUVP8Jekmj9We1v/6KX69O5
   P8utlFwDqTg8PZ1CKIumwPjlXThS9+fjhcb6Ka/rd2X7LVlmxNxyI2w8C
   /QN37YQ0MnIAaLUncWkbvHhdAJQPMi5YvwIB+gzpjgonr4VMp7zPJCRQO
   jhTayu5M2qrk2pDfXog09tvzLUdjRxAnV2NlmoeqdSulYq6OOyTz6UCob
   hR0CZv06UbGLuSLu7Q6TSUEFYoHu0gplLmhoJZHrlwzTvOghoQBpTv/2v
   1vQvVZ/VVHXkvv/ibPblHhDGyUQSmQkripgljFBmMnHfaKmYF1FL42GvK
   w==;
X-CSE-ConnectionGUID: XzIkZUYGQhS+CWxhKeEt2g==
X-CSE-MsgGUID: +jLJtZGLQ7O6F9Jqql6FWg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5623035"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5623035"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 15:57:55 -0800
X-CSE-ConnectionGUID: f0A2Mj18SmyIwmzDsdgEjw==
X-CSE-MsgGUID: KA/bigKgRCCTqYtoWx8aFg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15025920"
Received: from gmitchel-mobl2.amr.corp.intel.com (HELO [10.125.108.214]) ([10.125.108.214])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 15:57:52 -0800
Message-ID: <a0e929e8-8870-42d3-a1a4-be2c9ac49f5f@intel.com>
Date: Tue, 8 Dec 2026 16:57:50 -0700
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

straight forward enough
Reviewed-by: Dave Jiang <dave.jiang@intel.com>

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

