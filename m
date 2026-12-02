Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247826;
	b=SSTKcpuqS5pgJ/yeUL/zBrT/2ogSQTVrFoyka3BX6v9JFKEbsk06ZDjCgEw2mFTE75P5
	 WKrGx5CHBX2WCUbOTrZxjSctLPDXRxiYdFk3ZYBoRjb8Q7K7Ab68o7NnYwxdexhAKLz5M
	 MtvQG8Lce/VvEi2ulxLA70ULZ9Sg8UlED4WUDuy4RpvnVkOhPXGCdiaRMkdMljyQigXFu
	 DM4L3A8LVQilyQY12KIAMaKJ4E+FkPfXmlPrP0g/JvEqiV/j55i4CfFGAoXFVgTz7hf+O
	 YcGa0t8PtCi2NOrr0HgZZ+CnB+Ga5q+JJcfd1PoZ0aDzsP3oQAQomQk/wt+GOk81ZWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NE50f6QG2D5f0q81T230b1z2+tRy/4P6BWc3/8XupLY=;
	b=3t/yWucUiQapbAlzC64Biev+KWrnRvv1HYDqqs+cY4NnI5LZzTK0MLvsUNz5nlnAgsXj
	 vr7iJzdtCio4KcLw43W/zxV9kmWs2Ki9ilxVAfc6vz76JaBGjqZC3hNdCG+R7Gn5F1znm
	 Mv7bhxKjDZzWYo0o7tPVJi7MXy51KFIRSfvro1FvC8J4JrDsW/hEox8HaUiCZw7L2AUHN
	 0Wuy/FKRFJiSV5MLSREQ5SafrDd92RN0qugL3tB1IZwOgaQmNlc77SrUzTFdRA1CR4Y+j
	 zSp7QV5GscT+urY20/3PclTY41r6TTvh0GExdwQcj6fWyjUgmnRdC0f+GTUfHLdW4Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBSeKInp;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C78C3606A322
	for <linux-cxl@vger.kernel.org>; Wed,  2 Dec 2026 21:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C78C3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBSeKInp
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386c336eab8so393628eec.0
        for <linux-cxl@vger.kernel.org>; Wed, 02 Dec 2026 13:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796247825; x=1796852625; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NE50f6QG2D5f0q81T230b1z2+tRy/4P6BWc3/8XupLY=;
        b=XBSeKInpotxqxOxqfTl8mVxtUQeJ0ETTDOs4Q2DCj6I4QNqQXU2hLTWBzlfb6OCuW2
         im78XGxufLCYrfbI+ZvcL64oD6a6ItSV/bXBPil25ZvQZcuiqGWD3WZEZFFsb1ged0w/
         fF4RDlBCHAhP+a0jr1IbJ7s84/3lG97OPLTqux7ujsS3YgydLWQtTkEXqKUJcC5q3sVp
         62tKsS/6WUFx21TF7DdqtniBaOihT1oU5G4SJj1bUz/kMG7cCfAWx6uE8SRxib0xMTX1
         AaNmUcT5DSSuqVL/wRPvsxxBtmOCAwAoPKqI/LjR5aXlP2SDkzSUjx49Ypl32G9GHe5+
         2WPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247825; x=1796852625;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NE50f6QG2D5f0q81T230b1z2+tRy/4P6BWc3/8XupLY=;
        b=WXr+JIcT17tQ9qT/khMb5fdBm60g4yBynsnMz2F3Rk9ySlaIWukdNJ/jqnOvYB7YW7
         1m5U0I4o6f9tFVrTI9V0gxuBilQPJV8QJaR6Mh/5OAzX7SyXwjjQqwgTbjqXpWlas3LB
         4b90CEsZOia/7D/3txR9IgmoZKBhimShvFKdm37hLn0auA+wsRJJ6Byx+CGHq2UAjY3b
         g0niwsY4wU4qwU2KhTkNQsbAou/GTIT9MQCb3wViYuoVffsM3Oag2nYik4tHzow3m2SX
         WiM2UlZf/nYDFZ3Sd2KFL2f8KfHXsVKTqXZoXT8zC4pLvnGsPAplsebTBAudNagoS7Rl
         a5pg==
X-Forwarded-Encrypted: i=1; AL+hErEd7aw04r/Kartw7nH3Vvr7zPfdMC0EycSJ1Eq7nrC6hDpyIynEGbSAuLPYh8QLSJDpT2kdgD1Mwog=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tD8shZzDm2yHyd61z0rLOIRiJVPQ/2vHrSrtsajXPglgP04Nk
	Log9RVbyShLk1Vwel8sPJUzDhhoLX5LEfh6gyr6KJUhTxNLzMvpKyKF9
X-Gm-Gg: AZFdTZc7kBVXhv65yeA1KtLn2ELL6Xbt1+sBTQAas9Po5hWSy5tpcNBWCuEWjBBvyZZ
	lbCiBx3STBRpa9v5t465FCB34r+MEG2wwfoJtyYhQ/ZHHXPvXPlyhDTZm0i/RM8HMDbYcB+SPJV
	43ZZDLi/lxpkLMbXsKlHxy0WheizJ43+dV+4rtIP5LiFFYmU7vURBO1r/978nKgSGRRBkhhaMtB
	H/pCAFVLZJNOUyIR2WHDSCh7Q8m4cQ/x2wnktcQV3+bFL8xy3ju4LqeN9EBG2Ds5lNIySd4ztnt
	gptLyPcqzCXCLtn3GxtxgY88B8uYB6rvDXiiUOzD2v1IKJ+G8sdLx2D/jkhjfSUtzGmIGXfoFfk
	GoS+DDgtAenxIy823W9EXuwIDHOU9DQA9ur38Dt2gnjZnlygFBx7ENR0/JNOYeNU1dtImIP0ud/
	VZMh56rV6hl2X9IegcG6CuOnCYRK7GFeTmGlrC0oUo3j2h1kJSoKoD+llHSejF50FrcV4ct/3Ge
	h+KF2mlt+XgFSDZ5BL6P7Z/4nGw/W7MsdVbJQB4fOD5WTl4EGBAjZT9PaApU+wNwjkfg1VAkbxd
	vIDBgoMOhOakThrrmiNMw5IGxg==
X-Received: by 2002:a05:7301:1526:b0:36a:79cd:12df with SMTP id 5a478bee46e88-38742bee19emr91085eec.9.1796247824634;
        Wed, 02 Dec 2026 13:43:44 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm135912221eec.21.2026.12.02.13.43.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:43:44 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Thu, 3 Dec 2026 06:45:39 +0900
To: Davidlohr Bueso <dave@stgolabs.net>
Cc: mst@redhat.com, jic23@kernel.org, junjie.cao@linux.dev,
	qemu-devel@nongnu.org, linux-cxl@vger.kernel.org
Subject: Re: [PATCH 4/4] hw/cxl: Fix out of bounds read of the CEL in Get Log
Message-ID: <axCRgxV6Mc1Zuxop@cxlqual>
References: <20261130154517.3480390-1-dave@stgolabs.net>
 <20261130154517.3480390-5-dave@stgolabs.net>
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
In-Reply-To: <20261130154517.3480390-5-dave@stgolabs.net>

On Mon, Nov 30, 2026 at 07:45:17AM -0800, Davidlohr Bueso wrote:
> Get Log treats the Offset of a Command Effects Log request as a number
> of entries, not of bytes: it is added to a pointer to the four byte
> entries. It is then checked, as bytes, against the size of the whole
> cel_log array, when the log is only as large as the entries built for
> the CCI, which is what Get Supported Logs reports.
> 
I was somewhat thrown off by "It is then checked, as bytes..." since
that check comes before the offset calculation. If there is a v2, the 2 issues
can be distinguished more clearly:

Two issues in Get Log currently return the wrong entries and permit out of
bounds reads.

First, CXL r4.0 Section 8.2.10.5.2 requires returning invalid input "if
the offset or length fields attempt to access beyond the size of the log
as reported by Get Supported Logs". Currently, the check compares offset +
length against the whole cel_log array instead of the log actually built for
this CCI, which permits reads past the end of the log.

Second, the log is copied incorrectly to the return payload. Offset is a
byte count, but gets added to cci->cel_log, a pointer to four
byte entries without a cast to uint8_t*, resulting in the offset being treated
as a number of entries. This returns the wrong data for any offset but zero
and the guest can read up to four times the cel_log array.

Check the actual size of the log and calculate the offset in bytes.

> So a read at any Offset but zero returns the wrong data, one beyond the
> log succeeds when the spec asks for Invalid Input, and the guest can
> read up to four times the size of the array, most of it past its end.
> 
> Use the Offset in bytes, and check it against the size of the log.
> 
> Fixes: 056172691bbf ("hw/cxl/device: Add log commands (8.2.9.4) + CEL")
> Fixes: a3de73c2a835 ("hw/cxl: Avoid accesses beyond the end of cel_log.")
> Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>

Reviewed-by: Anisa Su <anisa.su@samsung.com>
> ---
>  hw/cxl/cxl-mailbox-utils.c | 11 ++++++-----
>  1 file changed, 6 insertions(+), 5 deletions(-)
> 
> diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
> index 5d225ff4dd28..f2dfdb9ca4eb 100644
> --- a/hw/cxl/cxl-mailbox-utils.c
> +++ b/hw/cxl/cxl-mailbox-utils.c
> @@ -1206,18 +1206,19 @@ static CXLRetCode cmd_logs_get_log(const struct cxl_cmd *cmd,
>       *   fields attempt to access beyond the size of the log as reported by Get
>       *   Supported Log.
>       *
> -     * Only valid for there to be one entry per opcode, but the length + offset
> -     * may still be greater than that if the inputs are not valid and so access
> -     * beyond the end of cci->cel_log.
> +     * The log is as large as the entries built for this CCI, which is what
> +     * Get Supported Logs reports, not the cel_log array that holds them.
>       */
> -    if ((uint64_t)get_log->offset + get_log->length >= sizeof(cci->cel_log)) {
> +    if ((uint64_t)get_log->offset + get_log->length >
> +        sizeof(cci->cel_log[0]) * cci->cel_size) {
>          return CXL_MBOX_INVALID_INPUT;
>      }
>  
>      /* Store off everything to local variables so we can wipe out the payload */
>      *len_out = get_log->length;
>  
> -    memmove(payload_out, cci->cel_log + get_log->offset, get_log->length);
> +    memmove(payload_out, (uint8_t *)cci->cel_log + get_log->offset,
> +            get_log->length);
>  
>      return CXL_MBOX_SUCCESS;
>  }
> -- 
> 2.39.5
> 
