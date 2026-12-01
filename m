Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167402;
	b=TXIpIDLsVbplf+SR8Me3P/ufi30NgXgVfMcx14LnQIBat12LrVG6bcupiZvFSeAVmLk/
	 7qZAi3zdNW3+reJXVOQXk713FNjZ4sQ/fL09gX+rMF9GyXRmKQCbfuSOtSVM7m4FcLc1P
	 mx7jIF1HDiY/NMAYd/gTvyCueWGT8CtxmRKQ4iKhiZl0G2vKT/iJgXQ8gLZs9MtRk2iS6
	 zQ0KnhH+P6ld9ZdESOk/z/R3hVmMTipym6SLsYXxLJMYeT689yJ2cs0JjOZNSFI2RCzsZ
	 EA//XxHxqB5i2ePq4/tp4XcLhP1AzEpe3C4jHIJAFdbh3r4K7LGhWP/Hc3pYKhRHhwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vNHfWSic28m+MIjduYr0wGz2/qgt10BI8kGTPVw6pF8=;
	b=fHzvZ7hAoYIUS6n5e+gyItDFhYbC607ltbs7UwMwAYYsMBezxcfpLc0j1RwS+HrODeTR
	 yBkzHtlcQdN0p0zcAME/zrtxbu2s9E1pQte3+CL3pgn2flM/V1Attp2MqZFOZg3LW0A+t
	 bMKd4qMuqP6FV/TFeB/DvdOUDwT443U55HDsCxNcL/4Tia73bit0ZcfZvqJSYUCBLsIn2
	 +j7IkwNXX6dtPF7lhbeXQvcDaorNtqRgwPCmAKyU/DH68tsXH0z6eDdPkWeUOLNIjGG1w
	 Xa7C3eu5nWlNRI1NUKoO+WnUaXJxWUWEAWkkbGQM5tM9gWV0It55u+j3a9Ov0eyPwLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBx1C59j;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B030A606A31A
	for <linux-cxl@vger.kernel.org>; Tue,  1 Dec 2026 23:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B030A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBx1C59j
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso7503582eec.0
        for <linux-cxl@vger.kernel.org>; Tue, 01 Dec 2026 15:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796167401; x=1796772201; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vNHfWSic28m+MIjduYr0wGz2/qgt10BI8kGTPVw6pF8=;
        b=XBx1C59jNOBY+SRbb2h23QYbAkpXggnUAudwKho8EdI2/lNQntvpr60WILFQSbv91V
         +eeV8ivqxvRPf3EbXfKFBzynv5pGXDn7vvvTnt+eXRNG3adITsJaKPICP5yNKwCusKtC
         581FaEYhcdEmOFZy6/vstLxuyQynvEwv7kQ2mc3KZEqP4ILbrX+BFHTI1mAIg58IJL5M
         CtTwJGU2Y1eFyRaI2PAzeKnp4eKa2sHij5lEiioqYTlI918JTkwLV5lfKcw0jJNwHmb5
         AcQbcfu20dSGqwa9tEOeb4+zXasE6qE2oU7iWHfK/xjSSmP+Xn7Qbg7XTER+oB47N9J2
         nA3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796167401; x=1796772201;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vNHfWSic28m+MIjduYr0wGz2/qgt10BI8kGTPVw6pF8=;
        b=W3dhhW25ISIBlCB4r+k4Q7M8/n1uZEX5pnsTCQs+EXSBjqlb0coF0shASa10ECPrsn
         fRwu2b+mvbBxrve8Tzkrz4QsZKcsF2iXyamkInY0Wwkg4LeHB4f1vOVBe722BK+1Lt/G
         lxA8qcPBG6fusMjAc4WrHHtMQAmCxPHZhfXzX87jWeHJwaG8kJU3Jtsjc1hR5qZMpWlo
         ldBCOCnjlyKvmCPJZgXe14ZXEOt0Gd/zyMWAyRCiXj31L+81lAGs0/qIFKQV1166JHXR
         o2iZpVf1vGzmCvrNAeNhte7TkbJNV2+d3T+JUc7hgcG2BdGQwTbRGctcme2SKovuPzHp
         RnTQ==
X-Forwarded-Encrypted: i=1; AL+hErF9xk1v8Tg9UgftAhbdRvDKz+IjbXWqSTpdJ8pDrMQ6WTsdbxn4U6iX5Tdgb7ydohv59m+YgdDxaGo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Xqe9Lv1OwoJylPIEmmq1Zql+yy89rCuqCDExp2bM4vRpJTrJq
	fd8fhyrvSHSaU7Xetta2nFP64hNqVDs2z5r1NOBo4dtx0gNfNy5MnNYz
X-Gm-Gg: AZFdTZdTC92wXP83bVpUv5nnSmcdEMDIT1+t2SzXkQKmNByInndka7pegBSM8g1KblE
	298rMWiHKyqbg7fchomLhqLfusUrTOIWDrr7n/vi0vuBtOfQDIngAGzeC2soCyb7A0Oy2KGmLWV
	uVXDyAd6ZIe/lzBfY+YLI0QdogI5mpX3i5PNYXR96M4K+HL3cRwW6nqXPnd5agJNiVWr7Rc4OWD
	cEUTIAcjoA1BO66wFmFsRTkShRV3g+oPDB17VMGLQTpTaL5/cw9PlZm3IIOu9o/uXbMsvQb7XXy
	5iufeEmtVyVQCQJ9aWcgi7HKW9VumU1gMgiJIg0YAubJ9X1EPLQZm4qb9Xyrp+/SIlFVjDX5gS4
	J5xWE2EENqwWtaDf5KsTVpqKRJ4hYf6qrfuTtrK+fKi1EJGvBsemSi4Cozst0iFvQpJOevQHNuI
	wgFwhAkwbPaTgjOxypVJ0JF0Vx5fwFb2fZgh0c+45artGkmiPsSCFXma7Tng+tzrZ5VLdYDETMR
	9PqImfbdmHtHlmxvccGN6N4A/jHCPpays9CZoovpkUNp0J3VE3aSjoNx+mrrfwpv8/onj/ZT1yr
	+v88L7CHCZLzaYZDt6EnN1yiQg==
X-Received: by 2002:a05:7300:c3aa:b0:385:c28b:a4d5 with SMTP id 5a478bee46e88-385c28baffbmr39066041eec.17.1796167400705;
        Tue, 01 Dec 2026 15:23:20 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm138344159eec.10.2026.12.01.15.23.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 15:23:20 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Wed, 2 Dec 2026 08:25:17 +0900
To: Davidlohr Bueso <dave@stgolabs.net>
Cc: mst@redhat.com, jic23@kernel.org, junjie.cao@linux.dev,
	qemu-devel@nongnu.org, linux-cxl@vger.kernel.org
Subject: Re: [PATCH 3/4] hw/cxl: Set CEL[11:10] Valid for the FM DCD commands
Message-ID: <aw9XXfR26uLdgQ4h@cxlqual>
References: <20261130154517.3480390-1-dave@stgolabs.net>
 <20261130154517.3480390-4-dave@stgolabs.net>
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
In-Reply-To: <20261130154517.3480390-4-dave@stgolabs.net>

On Mon, Nov 30, 2026 at 07:45:16AM -0800, Davidlohr Bueso wrote:
> Set DC Region Configuration, Initiate Dynamic Capacity Add and Initiate
> Dynamic Capacity Release report a configuration change after a
> Conventional and after a CXL Reset, bits 10 and 11 of their command
> effects. Per CXL r4.0 Table 8-254 (CEL Entry Structure) those two bits
> are only valid when bit 9, CEL[11:10] Valid, is set as well.
> 
> Fixes: 1befc7bde30d ("hw/cxl: mailbox-utils: 0x5602 - FMAPI Set DC Region Config")
> Fixes: 42cbc937d4f6 ("hw/cxl: mailbox-utils: 0x5604 - FMAPI Initiate DC Add")
> Fixes: fdd48ce20ce1 ("hw/cxl: mailbox-utils: 0x5605 - FMAPI Initiate DC Release")
> Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>

Thanks for fixing.
Reviewed-by: Anisa Su <anisa.su@samsung.com>
> ---
>  hw/cxl/cxl-mailbox-utils.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
> index cbd6ebf9fea2..5d225ff4dd28 100644
> --- a/hw/cxl/cxl-mailbox-utils.c
> +++ b/hw/cxl/cxl-mailbox-utils.c
> @@ -4571,6 +4571,7 @@ static const struct cxl_cmd cxl_cmd_set_fm_dcd[256][256] = {
>      [FMAPI_DCD_MGMT][SET_DC_REGION_CONFIG] = { "SET_DC_REGION_CONFIG",
>          cmd_fm_set_dc_region_config, 16,
>          (CXL_MBOX_CONFIG_CHANGE_COLD_RESET |
> +         CXL_MBOX_CEL_10_TO_11_VALID |
>           CXL_MBOX_CONFIG_CHANGE_CONV_RESET |
>           CXL_MBOX_CONFIG_CHANGE_CXL_RESET |
>           CXL_MBOX_IMMEDIATE_CONFIG_CHANGE |
> @@ -4580,6 +4581,7 @@ static const struct cxl_cmd cxl_cmd_set_fm_dcd[256][256] = {
>      [FMAPI_DCD_MGMT][INITIATE_DC_ADD] = { "INIT_DC_ADD",
>          cmd_fm_initiate_dc_add, ~0,
>          (CXL_MBOX_CONFIG_CHANGE_COLD_RESET |
> +        CXL_MBOX_CEL_10_TO_11_VALID |
>          CXL_MBOX_CONFIG_CHANGE_CONV_RESET |
>          CXL_MBOX_CONFIG_CHANGE_CXL_RESET |
>          CXL_MBOX_IMMEDIATE_CONFIG_CHANGE |
> @@ -4587,6 +4589,7 @@ static const struct cxl_cmd cxl_cmd_set_fm_dcd[256][256] = {
>      [FMAPI_DCD_MGMT][INITIATE_DC_RELEASE] = { "INIT_DC_RELEASE",
>          cmd_fm_initiate_dc_release, ~0,
>          (CXL_MBOX_CONFIG_CHANGE_COLD_RESET |
> +         CXL_MBOX_CEL_10_TO_11_VALID |
>           CXL_MBOX_CONFIG_CHANGE_CONV_RESET |
>           CXL_MBOX_CONFIG_CHANGE_CXL_RESET |
>           CXL_MBOX_IMMEDIATE_CONFIG_CHANGE |
> -- 
> 2.39.5
> 
