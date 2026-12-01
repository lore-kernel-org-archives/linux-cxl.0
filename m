Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164938;
	b=p5ZmtrUipweUMZF55cPIxD3jYMygJCmsvekVWy67GcnZbtlqzOIyLHCcLluhXJO/x4CA
	 zbutnuFiHYCliiPlfmS3k8eNBjZ9mVOLKdqAfu3iuiFT9xl0wMxFTSPPoscpQnAv/I/9T
	 3yTJG1sPZCnO1BIuvoGcEDqmNQaYKx4LIOZwjqAqCAq+irARboXRvatQXYjliM075lnVy
	 TU4t4Yvsa2HLPqdazkT44i5DZBrgit40t8s/Gu2UKmLC0AQLuubs1BJoEENJbwSg0llYJ
	 KhwTZiVuxacOLGImpnWwDLlskhx3JAJY7yfBOxNeoeyL1529DJ63zhzYeZxLmUPmsZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xSlHA7/DmSXqehcBffrMPCHWsxmyK69H64BYh7R0yFY=;
	b=AHpi4V0mQtoR3Ot8gEJeC68mewbw+NsuzYf7nDyas4d1rW8vW0mpbxJvRGGLzu07KCRA
	 5WWPAmR/6PQuFxzjRLlxP66S07KkYnb0c/5KDKljHy+uxPs3t3c2GMV10//CYZmXMgEeW
	 XA0g9q07TcjNtFSCNz2In6rTYHGqzcKkT1Xr8XEL6e1JWA0Pycek1LXAmGNchWFmEw7oz
	 7kessAzkg/Sn9ixCJZkFwUKvCRnN6wnotdbsIn934LbzFObSRC1Sa4NQtu5reACbFD9s9
	 X46CkBygLcrG7tzZa4/zAoKYAixyBovboqKUjFoKp6PrOI0UYD7jrg8EIbb06zHw3uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qP78+IL3;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B32606A31A
	for <linux-cxl@vger.kernel.org>; Tue,  1 Dec 2026 22:42:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14B32606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qP78+IL3
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-14394530ec6so8078787c88.1
        for <linux-cxl@vger.kernel.org>; Tue, 01 Dec 2026 14:42:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796164937; x=1796769737; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xSlHA7/DmSXqehcBffrMPCHWsxmyK69H64BYh7R0yFY=;
        b=qP78+IL3aawbpDRJoj9BAwuwTOWnqBVvI1nFzIOSFQj88zKLQn6TODrxJXMC8gJY7k
         wnB7AF4mFaM3czavosIcXFwkkbQ4SuzvTThu+X0GO0XyV+Wz63A+F9bdTGuWG69gQ841
         yYkRbIUSrW64orFv94rtMg+RA209BypeHoa1KNBCQzhRGzjIYj+4HY6xWaa68JNXw8aV
         vLGGGd1K/pKwQmKqyNoqdMkOMPDvNd+nMUpRJ0CMPVlNEVdN0/avUwqEWz5s8NqL55DN
         zzAu7cDBkewU7Ma1UYZbOHlJwhHiW8GB2Ej391/s64lQLwXXxNYwi6I7R7Kp/IWqmLhm
         sg/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796164937; x=1796769737;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xSlHA7/DmSXqehcBffrMPCHWsxmyK69H64BYh7R0yFY=;
        b=K4S8B/ZmF26WaAPGvaChz2TqeFx+gbHRcjOoDbbo3j6JM6NcgxtVxknxuQDEbnGClQ
         CGzPDHte6btm12I3sM/ak4v1ys1O+eSnb6LEqg7nQNy3aGgSWUQfhLJpK84d/3rI3/S7
         anNt/QM54CDRS6wu/zuMwMwMKClIGPbPSZJmxvRL+oA3WZSRVFdJlqP5m7rSnNUTruhr
         grkhTOXHogYxCw899xN7oGxZQk/8R8Lmp28kVpUpW9+YKnlGdZuDZndF5/bDx2qGbEjl
         Jiq3NPm4wbEqdfZMEpKwkWjgQSiNMY9Rm0bZcVew3gux93rDk+prl2JFoRLbFaMjBCRw
         qZRQ==
X-Forwarded-Encrypted: i=1; AL+hErHwFAT4pACBOhBVpie86jGf7ySyWD98JL3tOq3jKlN6LnvC3LH0wav6QMvm6jJ5rD9YmjL2YuLE8q0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8uzcjAnk92oN3JjlHbCT1Zkz59LC4qMgJhdr3HY1nUiJFUMjDK
	fljsYtkAZqRutyUuGvouBeZyBZ7U5uaDIm3+MHcsDXfKhQN/widoCuqV
X-Gm-Gg: AZFdTZfy7GVnrHgC2QM4lyyIdfiE0RzTZNOVDEbxpMWBimsJBrF+sNStUvOxajssqoh
	IxG3dR0rllACYtEC8VkBb8Hcixk6mCGpA3WQeHAZ3tm8glj8Sw0AeS5IKW+Yv0u2FDhvQrW5Ml3
	PbNJl9eD0hhZ+Sszj98K5lN9Q3kQjuzawZ+u32ANqp0UhSPEhqkkZUYhfYhGvaA66VYsmpfLYuf
	+nUBOHprKg9MFN6WLvOUZJBzMT1BhNXlpOMrHaqsRBwxaUfLncFgzc58gwKQqyRzGK6ZOgxeDk6
	7Fjd5EHiyfAK/MauySGvf4a7QfXCun+3R2nItMcgmV3GuxcUUN8wvLVHCsWbc2Xa6eVrRlt3Q4P
	T4wYjTseIDBnRvSBkhHXu+WTk1alxbLG8hemXFrzNsiiILriiyN7XLK5hSBDUe3wsnw7qqIPDix
	HEPyA/g/cQq3br3MMV0r0T2Aojn/y+hNbiUIPT3jyF5qMSXi4CQC4RU1/lWyOmnbq8XwwCTxhEM
	01mG7jElywGMeize2un31WGuM1URt4zunOakWKsx4Ae5kVOTnlqer7XbEtvdCRbhZeC8/oWAgM3
	0A2V16J+V/W0SPdoLvVdMfw4+A==
X-Received: by 2002:a05:7022:1187:b0:1b5:31e4:9970 with SMTP id a92af1059eb24-1b55689ee2dmr38169790c88.8.1796164936940;
        Tue, 01 Dec 2026 14:42:16 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55ff0e4e6sm80182261c88.11.2026.12.01.14.42.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:42:16 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Wed, 2 Dec 2026 07:44:13 +0900
To: Davidlohr Bueso <dave@stgolabs.net>
Cc: mst@redhat.com, jic23@kernel.org, junjie.cao@linux.dev,
	qemu-devel@nongnu.org, linux-cxl@vger.kernel.org
Subject: Re: [PATCH 2/4] hw/cxl: Fix CEL command effect bit positions
Message-ID: <aw9NvUlRNIfs21rM@cxlqual>
References: <20261130154517.3480390-1-dave@stgolabs.net>
 <20261130154517.3480390-3-dave@stgolabs.net>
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
In-Reply-To: <20261130154517.3480390-3-dave@stgolabs.net>

On Mon, Nov 30, 2026 at 07:45:15AM -0800, Davidlohr Bueso wrote:
> The command effects from bit 7 onwards are off by one, and one of them
> is there twice. Per CXL r4.0 Table 8-254 (CEL Entry Structure), bit 7
> is Secondary Mailbox Supported, bit 8 Request Abort Background
> Operation Supported, bit 9 CEL[11:10] Valid, and bits 10 and 11 the
> configuration changes after a Conventional and after a CXL Reset.
> 
> As a result every abortable background command advertised Secondary
> Mailbox Supported instead, so software could not find out that Request
> Abort Background Operation applies to it, and the FM DCD commands set
> the reserved bit 12.
> 
> Fixes: 98cbac128f1c ("hw/cxl: Support aborting background commands")
> Fixes: 1befc7bde30d ("hw/cxl: mailbox-utils: 0x5602 - FMAPI Set DC Region Config")
> Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>

Thanks for fixing.
Reviewed-by: Anisa Su <anisa.su@samsung.com>
> ---
>  include/hw/cxl/cxl_mailbox.h | 11 +++++------
>  1 file changed, 5 insertions(+), 6 deletions(-)
> 
> diff --git a/include/hw/cxl/cxl_mailbox.h b/include/hw/cxl/cxl_mailbox.h
> index a05d7cb5b7d1..752758219792 100644
> --- a/include/hw/cxl/cxl_mailbox.h
> +++ b/include/hw/cxl/cxl_mailbox.h
> @@ -15,11 +15,10 @@
>  #define CXL_MBOX_IMMEDIATE_LOG_CHANGE (1 << 4)
>  #define CXL_MBOX_SECURITY_STATE_CHANGE (1 << 5)
>  #define CXL_MBOX_BACKGROUND_OPERATION (1 << 6)
> -#define CXL_MBOX_BACKGROUND_OPERATION_ABORT (1 << 7)
> -#define CXL_MBOX_SECONDARY_MBOX_SUPPORTED (1 << 8)
> -#define CXL_MBOX_REQUEST_ABORT_BACKGROUND_OP_SUPPORTED (1 << 9)
> -#define CXL_MBOX_CEL_10_TO_11_VALID (1 << 10)
> -#define CXL_MBOX_CONFIG_CHANGE_CONV_RESET (1 << 11)
> -#define CXL_MBOX_CONFIG_CHANGE_CXL_RESET (1 << 12)
> +#define CXL_MBOX_SECONDARY_MBOX_SUPPORTED (1 << 7)
> +#define CXL_MBOX_BACKGROUND_OPERATION_ABORT (1 << 8)
> +#define CXL_MBOX_CEL_10_TO_11_VALID (1 << 9)
> +#define CXL_MBOX_CONFIG_CHANGE_CONV_RESET (1 << 10)
> +#define CXL_MBOX_CONFIG_CHANGE_CXL_RESET (1 << 11)
>  
>  #endif
> -- 
> 2.39.5
> 
