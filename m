Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858505;
	b=KYIwmo0wFnwd9MbQWijFoVVAs17LwcqKnehqFaW5nuqgOXwmAG/tt1KdiaWYJuun+FI9
	 EF0OnVBmckHQMyfeGIDS3Y4c9+a16FIt6smjbDtBvTVKhhlCvVism4x6M2wmmERUBqXtU
	 2+8T7LwEDELke5Bp3GeZ2yMbFEynLmhdmIcRyOcW/6gs/+IBZ3De4IYOeZWswawqczBl5
	 3ftJJgJKfGSZPEPx0AS2qVwh9DGpJQfOk0MeRrIoDpuj3hDJpxATcNuT7v97ChtVYOESQ
	 nRYdKLNg+4sgp2rBLK65kPZkMvsismRh1xCI8PGrv41n279xu2Eq/snv6qvz8OAxRKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858505;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=aEXo7gMRe+iXz6HpjI1L8mICq1391bVKiBbFENWYsq4=;
	b=cE1vnfI8le/NWBQPQ41AiZ34E0fNYQB0HXneiBOXEliy2AO/6XDfizTJZtxPahXnLK6s
	 WPvR9T3a9WYhN3U0n+EAQJxNLnNyQY4BE1n7IrF8PGs5PP48q7DXTCElUDuGmSoIHci7T
	 VRlhxPvFaWrWkN92fKX+BKfdqnWzuTWBp4HQolick6RczimJTyiFglnnIWrHxcRrbdeJC
	 i72Bviz9zS1jV/QR5xgvFwoFeWP3hTLGSkjQpyhODIKXbUt1cXdGtMmfzHAX+20EFDQFR
	 Ot2CK7OyRnQdttT/8HzYtWbXZkHpfxIBTJPZnDDryha/IONqVN2LRz5AkhJtXrlZxzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="D3/uEPoO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF201606A31D
	for <linux-cxl@vger.kernel.org>; Wed,  9 Dec 2026 23:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D3/uEPoO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EFAE1F00A04;
	Wed,  9 Dec 2026 23:21:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796858505;
	bh=aEXo7gMRe+iXz6HpjI1L8mICq1391bVKiBbFENWYsq4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=D3/uEPoO5Tg6S0MDKS2i6Ivpx7ATACr7Ps4zQyGxh/7VgKCjAOZmDdegk/10gDLNF
	 So7QXu31c1GCtZfX4OuLvlzTy6C73/ldpoS6kJzZmOYvmD2AvyCqjZ7qqL6YEPzWSS
	 iNGDjIkbukpXaXKOmRDW+wbhXSSoUp6l16dbKkJf00uWH4odxIVPM0BsM5JPKLzWal
	 yysLW5TaV/fSFv5fpw+0ohE6D8udA1a0PBnSV73wypAGN2a09R4Uu9lxv1h3Nd+1Ac
	 jBdubwfM+J66tQA2ytPBKPrbB+yCaycQxiNTe97DMpmFSzf0hzsUnSWJy2L6uBKw3y
	 GgYXbacZKpGxg==
Date: Wed, 9 Dec 2026 23:21:38 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Alison Schofield <alison.schofield@intel.com>
Cc: Davidlohr Bueso <dave@stgolabs.net>, Dave Jiang <dave.jiang@intel.com>,
 Vishal Verma <vishal.l.verma@intel.com>, Ira Weiny <iweiny@kernel.org>, Li
 Ming <ming.li@zohomail.com>, Richard Cheng <icheng@nvidia.com>, Ben
 Cheatham <benjamin.cheatham@amd.com>, linux-cxl@vger.kernel.org, Sashiko
 <sashiko-bot@kernel.org>
Subject: Re: [PATCH] cxl/memdev: Avoid divide-by-zero in cxl_fw_write()
Message-ID: <20261209232138.604cd29d@jic23-hlaptop>
In-Reply-To: <20261208232600.710265-1-alison.schofield@intel.com>
References: <20261208232600.710265-1-alison.schofield@intel.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue,  8 Dec 2026 15:25:48 -0800
Alison Schofield <alison.schofield@intel.com> wrote:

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

I don't mind defence against bad firmware but generally I'd consider that hardening
not a fix.  The spec clearly states the minimum shall be 2.

So false positive report, though clearly no way sashiko could know that without
access to the spec.

Jonathan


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

