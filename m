Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553491;
	b=Whw72n8N/PyabE3N/05ak9S+myqQ92t/v5Kh91IER8F38zc5idHx8pfLPdw3WWpUCSs5
	 EdKE894jy4V+/DLgh3Ei7eMFqa16e3utnYZ//4+8F+gXhndEYfakSleEI+ME5xa0HMijj
	 AGQBxvA2qFdIMSXqt2ZfYMuzTKGNbcz8LpVd4En2akvxmBFWklMSeudnAkiVSP/3NSWW7
	 WGJAucycYAAdhknZ11VOD1aPtf5VdLgj9futQS3kCA5Fk28vEviwWaW08yqolKEidtqmQ
	 z4qqCuWd6InlIROB+KyA/S6CheGeCfwBvzetNz2Awu8P4un822SXy9TleIP5W0oQCJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dMbJwsjtlI3OJTx2MrEIIMY866bDMVbEilz9/geFV18=;
	b=vfgjndONcTjjh2O8Xxn4trVwwj0U3ErlIv1hsWSi/Imfdd4W0eLciQiYrrKwA1DSzsfi
	 TUl4ZYoXB1pt/7bmXRo5IvOKoeaK9BdPy18jZGw229GA0tIVNRM4GJaRPGkrsEMxvqfzH
	 OVTu6lH1V25kbNxaxEtWRY4cti1oHdKU7gXiTYONSlVmsDViFtLpxDPzdDc2s1tUzMVCX
	 EIEAzFYNGD1MLK0uMo09r/aM0edSeLXEh4pB8OJlWOrf4wRWF+1N10DoMsX3SCqyfFiTE
	 z9GQu5hbQmrc9kLxEmUcVnyB0bzgFjLZ89MyJV8PzAu/tKPnGz10B9T4nmyoQymX6bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y7RDDMU0;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E76C606A323
	for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 00:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E76C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y7RDDMU0
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b589050416so1893465c88.0
        for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 16:24:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797553490; x=1798158290; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dMbJwsjtlI3OJTx2MrEIIMY866bDMVbEilz9/geFV18=;
        b=Y7RDDMU0VlKw03PxqYZJ5QKrvCe32CAQdZBW+/HkzGgocJHqf7+zmJNOOoJsXk3oSv
         sWdkHRCikMjNRVPg5prccG/YThhPcx7jrlEyMMjKPMN1DFnvugf/y+fat1A/YRxMEVV6
         fSn5MBlpMga9Zz/y/8Z+Z3IdedZ8rQGbrgrrNA3uuTqPI8F4RhGQ/Y6y2bMHe2B/xFnN
         DnlUKxJJ2g2BNbmTjuq1oqmvEidP5Py+ed1mz2YI/rWBepYdEZkYT+11KJ39HC0XdgXa
         ZPjoKsGkvTbqhxWQfNQYhK8RDyDQma56+ZSlDZhlysQQ3aO+yH8z5GY05SaLURJX6heB
         naFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797553490; x=1798158290;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dMbJwsjtlI3OJTx2MrEIIMY866bDMVbEilz9/geFV18=;
        b=zCMuvhSQYZG6WEmmvydb8PaRPIA39ImnS7uPl1vZltHkWeXLlEeyC+osJyRjALpt/w
         8fmpGBaOSnbm5G/T3fzx3/iAZhk+0l9aN/qbJGASX+qZlZkQWUYEJDqI0UKS0YNuWdzs
         1r8YrQlEBBNktL0i3Qw1ydvPWvgi9M7zDwEpjK/o1YQfO5lrBp8ER5SYs75LYYQ2dAPE
         rTAUYX+ZkaEno2mGoiaYDMz3AJHarutkt9jjLmcQ5aZOPZ6BTitR7Fo7+auBQAT8pvSl
         07rqSrCCfqkfQSfowhWs3j0DYppjZtkt8yuOqD+kAMdhtwxIDRabQDKjcsTScKDZcv1R
         v1qg==
X-Forwarded-Encrypted: i=1; AL+hErFY8tp572U3mVK2/7vA9ZTeH2KzekTwBRo9P6MYgcSCCtgP0PgRWr4DgkS5SPcDwmCbTqYBnfkX/4w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDCzZ111ZV4qbVW5gXfR4WYsO9b3S8AZsxgq9Z5KDHQdd4BgtX
	k+EYdgzeJSe8cM5V/swrMlm4ZRq/+2KlSmrwcf41lgY8IjoGfyW4YS7a
X-Gm-Gg: AZFdTZdm3Ss4okXMGstBB/n4fky2AGSRAfJJUXOL0+c3pfrKYEQ8LTi4hCSQHR3qMCf
	zEqccBB5rcuovOIEId4C0wK1j77UHaByj9YEJg8s+zLTOzRUwrdqFfJeexJ+cosHDrdYnwqp1/I
	53bcodC2ELeq74xsMdhT1w/Nd7dMWllO8GJOd71q50kyOMKxnwp2oRBHO6ui285jhzCx1I/qrj0
	NDNrQ0jwXbMU8P5dDDvxJYJoWhobOt97BLR0iIm7akd/rL8bWT/HdgBDMMfAmByuQX+s/dA1juW
	3APQa5zlxIXTH82UZDGxMlY/8EdG72lsir+pXshunEUoavTX+T1Nwzg4eAzDJ0/XoO2CpCjTU2N
	tpc6k/gNQOkjHotyGm2U9rGeypQhfHysE8U932rwptWgF/gYQ5Fx5b1zY3gLvrFI/o1m4S9PFiO
	VCBuNoOkUteISIpkE4gTfoVHuOsGfiSSrEn8ExXqeIvws2vMvvycQJzG0Vlos/svCV9TtOQchcg
	NwcdvBuoLRjCHujtpeQWD0qtACssM9Tn2PWyMpnvGHFBV3q5zyiLhy65AOqu9r6JaHFH8xBXkDY
	vPGL6sajcxMDgMreyNVDeKKsqAUQn6HFXDVU0AeggOGajCzfBWwmZ/3ufFm7U6y2XUhWvvTV44l
	ThELq
X-Received: by 2002:a05:7023:e46:10b0:1b6:15a2:1af4 with SMTP id a92af1059eb24-1bc0b0ae653mr3077883c88.22.1797553490365;
        Thu, 17 Dec 2026 16:24:50 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm20633497c88.3.2026.12.17.16.24.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:24:50 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Fri, 18 Dec 2026 09:27:54 +0900
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Junjie Cao <junjie.cao@linux.dev>, linux-cxl@vger.kernel.org,
	"Michael S . Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
Subject: Re: [QEMU PATCH 06/13] hw/cxl: Implement missing clear all events
 support.
Message-ID: <ayR-CjiSUDDDzTea@cxlqual>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
 <20261203220123.3082009-7-jonathan.cameron@oss.qualcomm.com>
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
In-Reply-To: <20261203220123.3082009-7-jonathan.cameron@oss.qualcomm.com>

On Thu, Dec 03, 2026 at 02:01:16PM -0800, Jonathan Cameron wrote:
> When clearing events either they are specified one by one or a flag is set
> that indicates they should all be cleared.
> 
> That flag is not optional and until now QEMU just ignored it.
> Add the rather trivial support for this.
> 
> Fixes: 22d7e3be0714 ("hw/cxl/events: Wire up get/clear event mailbox commands")
> AI-used-for: Tests that found the gap
> Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Reviewed-by: Anisa Su <anisa.su@samsung.com>
> ---
>  hw/cxl/cxl-events.c         | 12 ++++++++++++
>  include/hw/cxl/cxl_events.h |  1 +
>  2 files changed, 13 insertions(+)
> 
> diff --git a/hw/cxl/cxl-events.c b/hw/cxl/cxl-events.c
> index 9302d55321..1e1b230249 100644
> --- a/hw/cxl/cxl-events.c
> +++ b/hw/cxl/cxl-events.c
> @@ -208,6 +208,18 @@ CXLRetCode cxl_event_clear_records(CXLDeviceState *cxlds,
>      log = &cxlds->event_logs[log_type];
>  
>      QEMU_LOCK_GUARD(&log->lock);
> +
> +    if (pl->clear_flags & CXL_CLEAR_EVENT_FLAG_ALL) {
> +        if (!log->overflow_err_count) {
> +            return CXL_MBOX_INVALID_INPUT;
> +        }
> +        entry = cxl_event_get_head(log);
> +        for (nr = 0; entry; nr++) {
> +            cxl_event_delete_head(cxlds, log_type, log);
> +            entry = cxl_event_get_head(log);
> +        }
> +        return CXL_MBOX_SUCCESS;
> +    }
>      /*
>       * Must iterate the queue twice.
>       * "The device shall verify the event record handles specified in the input
> diff --git a/include/hw/cxl/cxl_events.h b/include/hw/cxl/cxl_events.h
> index 89f6aad531..784b7423ae 100644
> --- a/include/hw/cxl/cxl_events.h
> +++ b/include/hw/cxl/cxl_events.h
> @@ -81,6 +81,7 @@ typedef struct CXLGetEventPayload {
>   * Clear Event Records input payload
>   * CXL r3.1 section 8.2.9.2.3; Table 8-54
>   */
> +#define CXL_CLEAR_EVENT_FLAG_ALL BIT(0)
>  typedef struct CXLClearEventPayload {
>      uint8_t event_log;      /* CXLEventLogType */
>      uint8_t clear_flags;
> -- 
> 2.43.0
> 
