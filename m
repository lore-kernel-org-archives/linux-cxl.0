Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620977;
	b=CaGvRFratsui5X7nv9C7n4ZDanN94b8YlLYH2yzTrvW9ciWvgJTAhoznnv7G+WXdzVAv
	 3wHE1Ulf1s5nsqHVrG/Ab9vWhB9hjPkW4PqurYKDIHzrqq4l0noBAjKiOsf/s1da9hx6H
	 VP4D1d30U85laaIzY0UOM8D4pNh0ZecBknV10EOwzc5fhIaELIvqut/xu34dkfK0efmb2
	 Mgtrm9moCuATD7vN3MV2lkPA4yE6M3qDEA2+4rAPkPfEewt+XsHhSjtYbCyE+AhJ0iuLR
	 7/iNj/Fx77IZyjibMIGgrvR4ifJBrIKVzOTCGzEag2AXdnZVPlykXCHyZaN91F7w8ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0zbiks9wcKs4OduKMUjIYt2b96dF2+/L3R4p7UF0Q4s=;
	b=nDjBzZhntWiuVYy2oaA3XUYxvX1dTFZdzySCxsgBt3TLh1MBr52+QtPOyD2iLyz+4ZEQ
	 at775XS7LQbDYnu8/Hb5KIY7ZD9j9IVlspuNuGNjouaghYELVQG1xiB+18nFLyaEdXEaM
	 zIyDas90FNOq5s3RhykzoTGBzk0icYutNFYIFTlWm7RtwHk/8CLNqUC/VNBRIwZoKdbr7
	 08l0R0eM8Pr7Cdcv3h+TerDA36jeygTnCQTeFS6jDr3PdQkDmG7kiq/MM1CGXcnR1mm4a
	 wPp9+F0WtDsCWMsUC8IIGTrxu2Av23mD7k8z8E7lTuVkKumNrUZwrDjy9mpn9kup8NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=swM9s7u7;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69EC5606A32D
	for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 19:09:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69EC5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=swM9s7u7
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b51871c5c4so8560977b3.1
        for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 11:09:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797620976; x=1798225776; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0zbiks9wcKs4OduKMUjIYt2b96dF2+/L3R4p7UF0Q4s=;
        b=swM9s7u7q0x6ho2kcXXvYyfPvlZ3vNfqNl4LJRYVxtLSzYwaf4XD72UYKKrtSx6eU2
         1MRKcADSgah71tP+3F577XtqHA8PfhnIbzhDd56UhiborsVg2w4SCo0jo/+VoN5RZmU/
         I8D1PJu5/wgdnfY4z+diSLBnpPJbl4be6MydWn0uVtn7n5PeoujH+NY0GfJn2hoQg+BQ
         tCHzvRNp6DN6sosZmwDduVZIwEuqEXaChYTO+tg3dme1lOy2ZQlKVnwd5BU1o2UH6SEz
         dnaIVLYe0b0ddB0JnYuIKXYs3ud7uVvnplYnuhu98r+J5gXdwIjig7ri7vlJ/NxB2kQH
         3qvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620976; x=1798225776;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0zbiks9wcKs4OduKMUjIYt2b96dF2+/L3R4p7UF0Q4s=;
        b=Mz5KrSYJnte9NyGNcQItBQhg+yuSuvfsMDUJ9yllScI4F2vJCC71wbTySlU8BlQuIo
         0MghBQ8uys1xirhxnj0DQXfhql4IqbF1cI6eHdxr8J5ZXoQzy9p6V0LBgtzVkld6y6Rr
         pPAUNLqGVAmk1TmDGo57PJlCcqps7DJEVQd5deC2mU+JAyyey7FQGCqRa+tw6Vv7h6jI
         7YKI8pXwjOoloPVRksAx7uCZLBmvyUec5FOQ/xTQMrqGocnNhdlBrYe7ZYXA5/P6dqU/
         x0ixih4JZHl55R10QFLc31ch45iU8D9Fb2iQ8801lNsKAe712UPoWKglk2a0aCPSYvic
         /D7w==
X-Forwarded-Encrypted: i=1; AL+hErFGexUOtitGouPIktITK6VlTC1rqmxj93NTNeP1+14nSSdzXcHXVNiVJxHW+m6wWF1Qn5BG2P02ECQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGe45V5KptY+zIoyqXZs+BakZ0PF0S0rXbIzyLrqqpRd7zBQwbb
	Hk/4Hp30KWQqE3dibM0rFWyVVmDCLCYdbVodXpAEFKmN2W06s4S2HN/QaWsfs9r4
X-Gm-Gg: AZFdTZccGRUBh2G2OQ7p7UtC2FhjY3cgnScpAHlB6Hx95KbPM3/hAuTSk3BAeFVyjLz
	RJfI/LA1FBCpm74IV7aCdj1INR49gMGjjY+FhmFr5Nb0L6GmDn4qX9tlOMsBdt6ZFu7WOosabsd
	7ONQcuqa/Av0QeMhgS8jGeCLWdiBDUaKIHUr5GIGF3AdO7z3CtZ16uYVBqE2kZBaR2FpNOP7k3l
	EjPB6pCr0wPaWOGXbmT7TrQbqpOdvqbSAz44mxxh2UG38tCvbwXL8EXVjf9sj8WuXSRfmzJVgxD
	2y9jb73UY/VzB7iKrLG5hFOzeppTr38GEy9JwxiQnM76Jh4wgmOV3+UMEjcJSi4I6QkEW0vLgu6
	AWiHzDW7uYFINtbF/N3ZzP/Eyg1NEe3WVXhREuCB7+8GPwhT9o8VcNXpswLz/whJvCZo14C2/xO
	zq9w/kcLX+wciba0+x50CEhW2qo7X3/xD5qqnD9Xntl8ryUplHhCN0NjHMRxTua0YLUgdCjyyia
	Gt411QNdFCXpWFM3EGVBEfpBXlOtTWZp+bB6C4OBNpuvNE7kOslUMWdwy1G1c1w3FkmT04pG7so
	rGCQ2uRyf0BwCEMyTkZhkF5ibpFXX+Mo9jKCZFiCx2BZEAjlh9pF9g2xTs48nV6nL1q6Yrx76XR
	SQxrkG+xizqmiUfpRNbA7QomMLqw=
X-Received: by 2002:a05:690c:6a08:b0:8b5:5f32:d40c with SMTP id 00721157ae682-8b8dcb19cfemr3504817b3.14.1797620976295;
        Fri, 18 Dec 2026 11:09:36 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8482b4esm57968877b3.39.2026.12.18.11.09.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:09:36 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Sat, 19 Dec 2026 04:12:38 +0900
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Junjie Cao <junjie.cao@linux.dev>, linux-cxl@vger.kernel.org,
	"Michael S . Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
Subject: Re: [QEMU PATCH 10/13] hw/cxl: For features don't claim ability to
 report default value.
Message-ID: <ayWFptQTKPQXQ2EG@cxlqual>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
 <20261203220123.3082009-11-jonathan.cameron@oss.qualcomm.com>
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
In-Reply-To: <20261203220123.3082009-11-jonathan.cameron@oss.qualcomm.com>

On Thu, Dec 03, 2026 at 02:01:20PM -0800, Jonathan Cameron wrote:
> Each feature can return various information beyond simply current feature
> value.  The emulation was claiming support for requesting default values
> but it has never been implemented.  As a minimal fix stop claiming that
> support.
> 
Per r4.0, default selection is 1 for these features:

  Table 8-294, sPPR:           "Bit[5]: 1 (Default Selection Supported)"
  Table 8-297, hPPR:           "Bit[5]: 1 (Default Selection Supported)"
  Table 8-300, Memory Sparing: "Bit[5]: 1 (Default Selection Supported)"
  Table 8-388, Patrol Scrub:   "Bit[5]: 1 (Default Selection Supported)"
  Table 8-391, DDR5 ECS:       "Bit[5]: 1 (Default Selection Supported)"

Given default selection is mandatory, maybe mention in commit message that
this is a known deviation. Or I can spend some tokens to add default
selection?

Thanks,
Anisa
> Fixes: 5e5a86bab830 ("hw/cxl: Add support for Maintenance command and Post Package Repair (PPR)")
> Fixes: da5cafdc4ddd ("hw/cxl: Add emulation for memory sparing control feature")
> AI-used-for: Test that found the bug
> Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> ---
>  hw/cxl/cxl-mailbox-utils.c | 18 ++++++------------
>  1 file changed, 6 insertions(+), 12 deletions(-)
> 
> diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
> index 49e25ee1f0..d443ebb0da 100644
> --- a/hw/cxl/cxl-mailbox-utils.c
> +++ b/hw/cxl/cxl-mailbox-utils.c
> @@ -1452,8 +1452,7 @@ static CXLRetCode cmd_features_get_supported(const struct cxl_cmd *cmd,
>                  .feat_index = index,
>                  .get_feat_size = sizeof(CXLMemSoftPPRReadAttrs),
>                  .set_feat_size = sizeof(CXLMemSoftPPRWriteAttrs),
> -                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE |
> -                              CXL_FEAT_ENTRY_ATTR_FLAG_SUPPORT_DEFAULT_SEL,
> +                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE,
>                  .get_feat_version = CXL_MEMDEV_SPPR_GET_FEATURE_VERSION,
>                  .set_feat_version = CXL_MEMDEV_SPPR_SET_FEATURE_VERSION,
>                  .set_feat_effects = CXL_FEAT_ENTRY_SFE_IMMEDIATE_CONFIG_CHANGE |
> @@ -1468,8 +1467,7 @@ static CXLRetCode cmd_features_get_supported(const struct cxl_cmd *cmd,
>                  .feat_index = index,
>                  .get_feat_size = sizeof(CXLMemHardPPRReadAttrs),
>                  .set_feat_size = sizeof(CXLMemHardPPRWriteAttrs),
> -                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE |
> -                              CXL_FEAT_ENTRY_ATTR_FLAG_SUPPORT_DEFAULT_SEL,
> +                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE,
>                  .get_feat_version = CXL_MEMDEV_HPPR_GET_FEATURE_VERSION,
>                  .set_feat_version = CXL_MEMDEV_HPPR_SET_FEATURE_VERSION,
>                  .set_feat_effects = CXL_FEAT_ENTRY_SFE_IMMEDIATE_CONFIG_CHANGE |
> @@ -1514,8 +1512,7 @@ static CXLRetCode cmd_features_get_supported(const struct cxl_cmd *cmd,
>                  .feat_index = index,
>                  .get_feat_size = sizeof(CXLMemSparingReadAttrs),
>                  .set_feat_size = sizeof(CXLMemSparingWriteAttrs),
> -                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE |
> -                            CXL_FEAT_ENTRY_ATTR_FLAG_SUPPORT_DEFAULT_SEL,
> +                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE,
>                  .get_feat_version = CXL_MEMDEV_SPARING_GET_FEATURE_VERSION,
>                  .set_feat_version = CXL_MEMDEV_SPARING_SET_FEATURE_VERSION,
>                  .set_feat_effects = CXL_FEAT_ENTRY_SFE_IMMEDIATE_CONFIG_CHANGE |
> @@ -1530,8 +1527,7 @@ static CXLRetCode cmd_features_get_supported(const struct cxl_cmd *cmd,
>                  .feat_index = index,
>                  .get_feat_size = sizeof(CXLMemSparingReadAttrs),
>                  .set_feat_size = sizeof(CXLMemSparingWriteAttrs),
> -                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE |
> -                            CXL_FEAT_ENTRY_ATTR_FLAG_SUPPORT_DEFAULT_SEL,
> +                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE,
>                  .get_feat_version = CXL_MEMDEV_SPARING_GET_FEATURE_VERSION,
>                  .set_feat_version = CXL_MEMDEV_SPARING_SET_FEATURE_VERSION,
>                  .set_feat_effects = CXL_FEAT_ENTRY_SFE_IMMEDIATE_CONFIG_CHANGE |
> @@ -1546,8 +1542,7 @@ static CXLRetCode cmd_features_get_supported(const struct cxl_cmd *cmd,
>                  .feat_index = index,
>                  .get_feat_size = sizeof(CXLMemSparingReadAttrs),
>                  .set_feat_size = sizeof(CXLMemSparingWriteAttrs),
> -                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE |
> -                            CXL_FEAT_ENTRY_ATTR_FLAG_SUPPORT_DEFAULT_SEL,
> +                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE,
>                  .get_feat_version = CXL_MEMDEV_SPARING_GET_FEATURE_VERSION,
>                  .set_feat_version = CXL_MEMDEV_SPARING_SET_FEATURE_VERSION,
>                  .set_feat_effects = CXL_FEAT_ENTRY_SFE_IMMEDIATE_CONFIG_CHANGE |
> @@ -1562,8 +1557,7 @@ static CXLRetCode cmd_features_get_supported(const struct cxl_cmd *cmd,
>                  .feat_index = index,
>                  .get_feat_size = sizeof(CXLMemSparingReadAttrs),
>                  .set_feat_size = sizeof(CXLMemSparingWriteAttrs),
> -                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE |
> -                            CXL_FEAT_ENTRY_ATTR_FLAG_SUPPORT_DEFAULT_SEL,
> +                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE,
>                  .get_feat_version = CXL_MEMDEV_SPARING_GET_FEATURE_VERSION,
>                  .set_feat_version = CXL_MEMDEV_SPARING_SET_FEATURE_VERSION,
>                  .set_feat_effects = CXL_FEAT_ENTRY_SFE_IMMEDIATE_CONFIG_CHANGE |
> -- 
> 2.43.0
> 
