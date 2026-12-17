Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466917;
	b=doPHQDvbUMiZ/52ArZgeoVayvngL06UugFEkfr2dJFgPTzotzbFQF8a1OcsOP5abTPEF
	 OA4Xp5uPmM597rh/pwF9XHFKx9QE7DST5sD4B9/TSeg3IPm1+A5NpS2ewG1qDytESB287
	 MxQ9P7zCAe1BuYGXxCssA9QCHEodCrQfT1oLv4DZjLAKRxggyhxWGoRnKcOqoTCvYy3kx
	 YQ15G2AAVyW044xbem+6cQs7Sxf4avBwdGBs/z1GPhWVWjAcWCkeqEcsuoAx00pLn+uBm
	 8YKfenxUvjcjkau1RjMTvrjzv8CLrrm03sXHUJ43Lp4JCvhg0jMIgQKJJ48zr8YWz8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ezc4dTXfvRCN74UmTy9Ur5/4NteitGQte4vxu+v8PgE=;
	b=hDUKcXWjmrGFh+EC4t+LG+zIM2VAN+3uQzaLJFFbN1EVFCbOsWxWRBp+ujZD5PVOelil
	 5ZGyIySbHlNPOIjX9GbY5DxlhfVDMeOG/jj2e9R4IWNHa5UO/YSzGoxub6TmqtIihyEr3
	 IWbgSitrHVMH9IeYNE/ajJc9p1uYaqwvydmtvj3c2pttjS9bpVf6hbiUISDk5t0hSlHfn
	 lMfZYpv2lJZ8y5HLDyTuGCRVq6W+C7ZJi2c7dcDRGWATseiO7B3q3rBZ4gESDP9Ugu6eY
	 Ficoa4k7V3nAZXavQSiw/WLTpMQWIaZDqDfKYr73hDDnjPKZbITZi+mO63kA0fYLLyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SzctS1QC;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B26C8606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 00:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B26C8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SzctS1QC
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-15ea896ddc8so197809c88.0
        for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 16:21:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466916; x=1798071716; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ezc4dTXfvRCN74UmTy9Ur5/4NteitGQte4vxu+v8PgE=;
        b=SzctS1QC55dvizi1bfIewtiP1cbccQ5FXyFjhkwt2OMYsGZtnmPRNxbXankDFcheHD
         puPbFUtdWNzGJzrtIH21vdrHYnQAwkZREUd0UaSor6srwipgXTM1oGvkGxgywsDdMR1o
         LqMItL/ik87byfIbSpot/8v+Gul3BB6xxFg3aoZ5UBhyOioSGPXxazbqZn2xWIadtwW2
         lCuvK8fdP7xfVZqBk/2GlEsqqTn+kdPAiLowoLsLv0A24Mezwd/mLWZK5jbZMMvb7RTO
         31oESMJVXEcinLF5VP/m4G+oKzRq6VVlG9AaybEYFKw68PBoNfvD8Iem+bzbCENPhuGR
         E99w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466916; x=1798071716;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ezc4dTXfvRCN74UmTy9Ur5/4NteitGQte4vxu+v8PgE=;
        b=XSibQuEmcuior5UiwtL28vJ8A8WolKYGGrl5WgzZ/MfHu0JunfUuiV0kmIM7ySNmo4
         O3PJ+uDvL7659RbE8neJITNchHLkTo+IyBhVzHiwnxHkTfRQOLL5cuNc6QriGj3grT66
         ReaFGR+77LWlsFiSAxnh+aVErnZuOxnkc6JjygrBqJzPtV/oaYPjuzZvMrynVvPcO011
         OKUIpxSgmXWcJxO7M9a+z5il+euy1WOIRImD4fNEFv8sXn34U9hUGZmyBuo+WL0dWmua
         i9XAgQSPjEJZw9DLa1voEv0BTOdA5HyOLeeBR0CbYAPRev/VcdjHurDqk8rl8TdOEVQ1
         BNuA==
X-Forwarded-Encrypted: i=1; AL+hErHCS9GrUl1hFlb2jzwJXqS7bMN2UI7W1czoEB7pap4yIokiWUlG2RlcnkAhKDJxQrcknJXB0GHzflc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/5oEbBsvVeKlxjS2YHIE8rMMUjAFbDr5SGYtM5fh8nSLhG/Kj
	/Qz3/XenWX7Zad9ctO7yoW63f0QoY53JvWF7ZR/rKz86oLYJhB5mewPA
X-Gm-Gg: AZFdTZd0hp20DHEVatmrtdxhsCYAZHoEjvqU5q3CjcyfqNoS2NXfNE8BxfyzPryhui+
	SEccvga2OZEdRD+KOKReJHczBMSYuMP4XfVNbZ0OEDKp5+SbM5/eUyBZB3O4XrNwhJiOKEMrfoe
	92rWsmTIADas2ipGnby1nvwouBSTv1SqKjj/k5KGqjXmrR36J7i1ZQBOSB4awIFi7DdbiYgKVPZ
	zCZBME4trNNpwH1kehdyfwafT2gXNu0t/EUpiZ2PNFfllUw3qhap6XY4jJWP8m4nmivpQohREN1
	tPK7s8nFAoZufT4jxanAEvfq/PEj244PnFBsDuPzPTzjO/VnpSxMn1zrLLM63J6rHtNEY06hW79
	UIw9z6soReR3XBbcMISc09vj+Zq7hdMo9ffyrYJolZwEjzZdnfit+0XVdwPMnk5EuYdheuSnbxv
	o+J/5uop8Evq4AQIlUz4DgN3OzpqjRMgw9HpTxueLqoPUmkxNmdM0l5ECG57+/4koTF/klNM+ib
	RkNR9mJ0EnQcK6dvp2Deh8nAmle1Y7aShozhFY+HxBJVI/BT6wbqiX09TRhlVcdiHyLPjV5zRnh
	m1Qo1G++PJEgwERoHtrQ/nSX2lq7j+wOyErXaKYMZc6cMxHkoNU67T9tpqDiDWwOSMloaG/R/Ln
	zjKsieaJIN2TzmJQpQY75oVTRwQ==
X-Received: by 2002:a05:7300:aca6:b0:386:acf5:b4b5 with SMTP id 5a478bee46e88-38a577bd3e8mr4662995eec.23.1797466915573;
        Wed, 16 Dec 2026 16:21:55 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3cf81sm15021625eec.20.2026.12.16.16.21.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:21:55 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Thu, 17 Dec 2026 09:25:01 +0900
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Junjie Cao <junjie.cao@linux.dev>, linux-cxl@vger.kernel.org,
	"Michael S . Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
Subject: Re: [QEMU PATCH 02/13] hw/cxl: Allow request for Get Supported
 Features starting at index == size.
Message-ID: <ayMr3Xn9C3itzd8y@cxlqual>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
 <20261203220123.3082009-3-jonathan.cameron@oss.qualcomm.com>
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
In-Reply-To: <20261203220123.3082009-3-jonathan.cameron@oss.qualcomm.com>

On Thu, Dec 03, 2026 at 02:01:12PM -0800, Jonathan Cameron wrote:
> The specification specifically rules out greater than size, but not
> equal to it. Today Linux won't hit this as it requests the lot in one
> go.
> 
> Fixes: d88f66741410 ("hw/cxl/cxl-mailbox-utils: Add device patrol scrub control feature")
> AI-used-for: Test that found the bug
> Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Reviewed-by: Anisa Su <anisa.su@samsung.com>
> ---
>  hw/cxl/cxl-mailbox-utils.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
> index 1bc3c6757a..ff5cee5230 100644
> --- a/hw/cxl/cxl-mailbox-utils.c
> +++ b/hw/cxl/cxl-mailbox-utils.c
> @@ -1431,7 +1431,7 @@ static CXLRetCode cmd_features_get_supported(const struct cxl_cmd *cmd,
>          return CXL_MBOX_UNSUPPORTED;
>      }
>      if (get_feats_in->count < sizeof(CXLSupportedFeatureHeader) ||
> -        get_feats_in->start_index >= CXL_FEATURE_MAX) {
> +        get_feats_in->start_index > CXL_FEATURE_MAX) {
>          return CXL_MBOX_INVALID_INPUT;
>      }
>  
> -- 
> 2.43.0
> 
