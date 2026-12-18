Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621830;
	b=n2UsDhRw07hz5oxmyrDyN0Y11eIImS5Do1nEEq5+d5kl7kwF6xYGkCvzjRYO6S9WCa7K
	 Odd/l5UDlwwZcUNZyaOXayppfiCrOCbEd0eVP65u4fneD1SYaVOX9ERfRNvRdtI1EJzcD
	 4WCd15n18j44u2a+e0bHBS+7/HXFgEgD0cpdUp3KRZgY8cGNXUcCDRhVNk9gHDd2I+xGr
	 Tzxik/oL4a3JZh99Bq+zJMBTRfWKYJYJud44LjK+m3JNmzTRE2XAMLLPWkt3QwKQy9Ft3
	 jsLaxX5NViiHn3X2URMvMcJSAfnMiUydFm7aFk7OvkyvAW0nSZNbivVl56+jBk2ryiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Zu0Hkq1DJyNtQmPsxiO29QO2TvohGIMMDQXwi5wqpvo=;
	b=GgHHbRSdc3DjA4vrooEkAoe3vXyKrczYLXFJBLfB5rclYQN+zWNurTIdOxH7Cl81+Z9n
	 8e3m3rpu8k1bHWjtbZXTZTZckZLvTU3Jsdp1YIbcK7lgWr8NOYMFn21D0NihMyZR/B+mX
	 O4TZEZLONEDLWpWCxun3+JZOkZYmRtYKfg9ysbzi4V7s+ZpRk8peoARoCNIvyMg9dcWBm
	 LsCUV2U7mW5pjfcOUiuIriziSEAA9iQ7djkQYwMTLo+bYu+eCIAlb1IG1tk7H2wNhpHBO
	 kUYKwZMoGb607uKo5WqrI3g4jnu535+nlE9zPGYTwsNLMjM/V840lHgLSbg53PPE5IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QAGCbA45;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ADCC607D1EB
	for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 19:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ADCC607D1EB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QAGCbA45
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a3a7cb097so3899823eec.0
        for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 11:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797621829; x=1798226629; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Zu0Hkq1DJyNtQmPsxiO29QO2TvohGIMMDQXwi5wqpvo=;
        b=QAGCbA45mATlhtAK1lL62SiH87TZsHjObQssPzKJqqj5Yk+FyatHqIRqkjY1Kcm0Rf
         X1rpGuOglfupndcNcfQsTRDrr6mXN5OP0ySh57G4AiKzq5kynWe8a8NhTHTXwHL7qd03
         ox/PTWtEJxO9QZffLvWMQ9R/FZUanHGbuWlfuCFj8znTTUZM+NkkNi5LN7wF0qdr3XXI
         YZaIE5tDqJpC05xJpBZXkBJeqvduDFGHowv0MeqqvLB+OapyzEaHZ+RqivZZVjqg7OQ2
         ul5h2gvoPKkkwMy40MnHcOZW8dDvc4deUvJOwt8asz9XZu6T32kdBVYvuZ6449TCH5sP
         /gYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621829; x=1798226629;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zu0Hkq1DJyNtQmPsxiO29QO2TvohGIMMDQXwi5wqpvo=;
        b=Vhrq22oSwpq2NUUooaX/5wdq43E2SdDl3qmy0BbOalEn0I+XmrfKvCHjicRlLDKVHe
         NrF5InRud44IGMXW9dDpMmU2FixuYvY54TaVdoWwodgSG2kyS7RmgchVudJq3e4jfZFr
         YF78iNO4tXfHOyefpA5uQtk9USewu7XAyWqEmbgO2AVswtRkzgbrxP36a+fk2k+bj1T0
         mlBM23iLQr0gwOiE1VTd+mEXjc8XGgmdSGEJlrrEXYvzG8osramUq86nB90q9ONWEle4
         27mqRI69Q+GAuXIcPJ2ASsFdJ80hxaprAYUAmI7fQN0q+P3W8elt+xDxn+8dM52acqMv
         UbAQ==
X-Forwarded-Encrypted: i=1; AL+hErFwc8onBCIRAxFZU4ZQgm9Ryumsftf2kuoAHlJPwj5B1lR+92KfdIQ6xyCgopPEd6MEo3yCikBgq4s=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0Rpa3GBk/edkWFGStQs18qqn6AQymHbNQ21NdHmo70UnMyCCs
	DIjR18xd7AQkE3SflQl7HTSdzwuXltz5QODQvWEIU22xDq+GTSsoPU2Lc66IH+0d
X-Gm-Gg: AZFdTZcKFB5KCz478pCYbtaW9EvoYK1TpaJUV6zv59p7uUb6sSNKd6YBpju2zOsdr/D
	IJ86ig/cqTWXgappKmM1sq2rsxVqq/UZDWkJp2oUfG/BYcHF7+wgsNSFezlrCAcSyrJpsXgjh4k
	V2QfRML4Fr9aQaOtboh6/D15hbEqAyYvF9nSDqEMwXR3tndP55f4ZY6LwGhG3qlxLA8F1XWeItQ
	3wP2/EkmSobr+pcn0lfZsoQvWnE5dvc09gtMQHiE+0Lzl2fI1xQFlXmIv4r3Dw1pMIVvTYAfW1m
	I2ucbVCRPPA4LS3io9+JEVupztN2GWu1TFR6OaWlRgCn0aAOSLItYqW4o6G1U1KBPCkuc+tUkku
	F4iLy/yRE1FVjR7ldda3BZUFEmw6dZ3FFe1KscqQ44ocWsYqGuo56RgQLuWj6pDDVNVoGDqO/qi
	lhUJw4JfHhdXGZhTHvp+DatT/g7zgZjC7YKatti3ME6VmhPHBv+sPVYSfDTkqp6OwPoOT5ETjJJ
	IwInz3DjdXi6NBNpDoFlPtk10FQTCYLzbGeTznK7YJ/Osnn5CJwF7bSSLvAm/NChM7+BOf1ct+v
	BwWoqtM+fXUFBCH0fDCmJly81PCXfvhx+K3ZGtVScDJGSWkTSbjdgc7CRxrkL5/iwNr5ApTCd3U
	7nVzVySpkavL2CbVOY/fffQ4NVQ==
X-Received: by 2002:a05:693c:4512:20b0:387:4916:5f2c with SMTP id 5a478bee46e88-38a726d3865mr5958209eec.31.1797621829239;
        Fri, 18 Dec 2026 11:23:49 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm30954355eec.2.2026.12.18.11.23.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:23:48 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Sat, 19 Dec 2026 04:26:52 +0900
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Junjie Cao <junjie.cao@linux.dev>, linux-cxl@vger.kernel.org,
	"Michael S . Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
Subject: Re: [QEMU PATCH 11/13] hw/cxl: For features check size that would be
 returned not what is requested.
Message-ID: <ayWI_LwzUeVZ3jNA@cxlqual>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
 <20261203220123.3082009-12-jonathan.cameron@oss.qualcomm.com>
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
In-Reply-To: <20261203220123.3082009-12-jonathan.cameron@oss.qualcomm.com>

On Thu, Dec 03, 2026 at 02:01:21PM -0800, Jonathan Cameron wrote:
> Subtle spec point that it is acceptable to issue a request that could not
> be satisfied within the response size, as long as the actual smaller amount
> of data to satisfy the request is available.  E.g. can request such that size
> X is needed for x elements. But there are only y elements, so the device will
> only return size Y which does fit.
> 
> End result is move the check to after the response size is known and only
> fail if that does not fit in the buffer.
> 
> In practice Linux doesn't request more than will fit, but maybe other OS
> does.
> 
Since the same check is in all if/else if branches, I think you can just
add it once at bottom of function? See below

> Fixes: d80378943a6b ("hw/cxl/cxl-mailbox-utils: Add support for feature commands (8.2.9.6)")
> AI-used-for: Test generation + spec references to understand the bug
> Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> ---
>  hw/cxl/cxl-mailbox-utils.c | 35 ++++++++++++++++++++++++++++++++---
>  1 file changed, 32 insertions(+), 3 deletions(-)
> 
> diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
> index d443ebb0da..b35113d8b1 100644
> --- a/hw/cxl/cxl-mailbox-utils.c
> +++ b/hw/cxl/cxl-mailbox-utils.c
> @@ -1609,9 +1609,6 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
>      if (get_feature->selection != CXL_GET_FEATURE_SEL_CURRENT_VALUE) {
>          return CXL_MBOX_UNSUPPORTED;
>      }
> -    if (get_feature->offset + get_feature->count > cci->response_payload_max) {
> -        return CXL_MBOX_INVALID_INPUT;
> -    }
>  
>      if (qemu_uuid_is_equal(&get_feature->uuid, &patrol_scrub_uuid)) {
>          if (get_feature->offset >= sizeof(CXLMemPatrolScrubReadAttrs)) {
> @@ -1620,6 +1617,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
>          bytes_to_copy = sizeof(CXLMemPatrolScrubReadAttrs) -
>                                               get_feature->offset;
>          bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
> +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
> +            return CXL_MBOX_INVALID_INPUT;
> +        }
> +
>          memcpy(payload_out,
>                 (uint8_t *)&ct3d->patrol_scrub_attrs + get_feature->offset,
>                 bytes_to_copy);
> @@ -1629,6 +1630,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
>          }
>          bytes_to_copy = sizeof(CXLMemECSReadAttrs) - get_feature->offset;
>          bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
> +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
> +            return CXL_MBOX_INVALID_INPUT;
> +        }
> +
>          memcpy(payload_out,
>                 (uint8_t *)&ct3d->ecs_attrs + get_feature->offset,
>                 bytes_to_copy);
> @@ -1639,6 +1644,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
>          bytes_to_copy = sizeof(CXLMemSoftPPRReadAttrs) -
>                          get_feature->offset;
>          bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
> +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
> +            return CXL_MBOX_INVALID_INPUT;
> +        }
> +
>          memcpy(payload_out,
>                 (uint8_t *)&ct3d->soft_ppr_attrs + get_feature->offset,
>                 bytes_to_copy);
> @@ -1649,6 +1658,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
>          bytes_to_copy = sizeof(CXLMemHardPPRReadAttrs) -
>                          get_feature->offset;
>          bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
> +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
> +            return CXL_MBOX_INVALID_INPUT;
> +        }
> +
>          memcpy(payload_out,
>                 (uint8_t *)&ct3d->hard_ppr_attrs + get_feature->offset,
>                 bytes_to_copy);
> @@ -1660,6 +1673,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
>          bytes_to_copy = sizeof(CXLMemSparingReadAttrs) -
>                                               get_feature->offset;
>          bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
> +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
> +            return CXL_MBOX_INVALID_INPUT;
> +        }
> +
>          memcpy(payload_out,
>                 (uint8_t *)&ct3d->cacheline_sparing_attrs + get_feature->offset,
>                 bytes_to_copy);
> @@ -1670,6 +1687,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
>          bytes_to_copy = sizeof(CXLMemSparingReadAttrs) -
>                                               get_feature->offset;
>          bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
> +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
> +            return CXL_MBOX_INVALID_INPUT;
> +        }
> +
>          memcpy(payload_out,
>                 (uint8_t *)&ct3d->row_sparing_attrs + get_feature->offset,
>                 bytes_to_copy);
> @@ -1680,6 +1701,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
>          bytes_to_copy = sizeof(CXLMemSparingReadAttrs) -
>                                               get_feature->offset;
>          bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
> +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
> +            return CXL_MBOX_INVALID_INPUT;
> +        }
> +
>          memcpy(payload_out,
>                 (uint8_t *)&ct3d->bank_sparing_attrs + get_feature->offset,
>                 bytes_to_copy);
> @@ -1690,6 +1715,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
>          bytes_to_copy = sizeof(CXLMemSparingReadAttrs) -
>                                               get_feature->offset;
>          bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
> +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
> +            return CXL_MBOX_INVALID_INPUT;
> +        }
> +
>          memcpy(payload_out,
>                 (uint8_t *)&ct3d->rank_sparing_attrs + get_feature->offset,
>                 bytes_to_copy);
....
 } else {
        return CXL_MBOX_UNSUPPORTED;
    }

 +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
 +            return CXL_MBOX_INVALID_INPUT;
 +        }

    *len_out = bytes_to_copy;

    return CXL_MBOX_SUCCESS;
}

^ instead of same check in multiple places.

Thanks,
Anisa
> -- 
> 2.43.0
> 
