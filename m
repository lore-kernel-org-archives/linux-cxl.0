Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797627522;
	b=PfOLxpHC6V3E0uM33jRuiCAZJvOTsr8yL42KCvjIn+ZhD2vRao/hZ80j8kHSCUDju1Fw
	 PDTa51Un5uRJU8tHwDqiZaLxOFnVuMXlTiyvSdW1AQd73uP67WoA69IjMfp+KN0xNQ6Oe
	 gXUFDjuxhalHFq+ENaHfpkGjgxeVyvPaloWxuKSGqn3lla198SyND5O+sgP8PDjyt7Loq
	 iB7nM3opDcuBcxaOlY/y0suwclaEYubS2xmCH/byEZ8X/jPmY3oU06sAs5bFDj4CJ+RES
	 HkABfmaBFnUnriGXvMpILJJRLu57qG2GZaACN2T5V8S8Uu3+vH01gc/i9/BE/TzgvZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bLV9339OQ3djjdgvA3LbXbV+S8Mjl6eh8qovWRqWUZ8=;
	b=f4Kt2iW3W8WWF7y1lwXbNJueOpHpWHE6HcgoyuwFzureFDOMdu/ehrjvrCQh+94dtwAn
	 1NZyFhO/1OhTWxq4zyccr9/FcwLqQBfOTPcwORKRgfQbYqg2d/5/ExstChd+RaenEjHJY
	 FbzRxuPOiHKiMfzs184IpaIimdzwIOE5vA9lPCHdfi1Fkn7UdBbw90/QW9dYZePtiDOcF
	 JN+Gu4F9Rs7qLOXZbD6J/fmJnKnEnlDfgsTPYuUI1qExrbb48BV5eAEYGF6Ewrnw92W0O
	 +6NstpuTbrK6SK5WrODw7HgKa0+BqXqAdlrXPtk45e6kcBwxxBKcbMwT8+o8aD1ITsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y+Sw5Ocj;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35C66606A32D
	for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 20:58:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35C66606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y+Sw5Ocj
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so1624062a91.3
        for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 12:58:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797627521; x=1798232321; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bLV9339OQ3djjdgvA3LbXbV+S8Mjl6eh8qovWRqWUZ8=;
        b=y+Sw5OcjlGeODMJYna4P0NE3U27avSeRrjQWQM3t9ahfJWPC9cdd9cNeUQ2EPPQ16E
         3IQVEXNk1+X7U5VuAskDN9WhTWHqKFmqV3AqTpkxVD8TL/mCAbPuLuYLT9r3lmp7muEb
         tqtn2KDFA5kKxilWJjlydo5eNi74GiYWkynL+ypIQkHz7MfNl5gYrsB+xUobRsavI/hH
         +x7f1p+utExZ/9PsybxcbtMPJW19VD0quf2senjypuEM9GEUg1/I4R60YAWS0BIoobbz
         fL/D4p11w74/3DF6utpCJy5G3YPGEmodnvnuQ8v8JbaAr8hAdLBDpPkv4F1eQtOr4wpr
         OdMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797627521; x=1798232321;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bLV9339OQ3djjdgvA3LbXbV+S8Mjl6eh8qovWRqWUZ8=;
        b=CSAGRXFIIrTFC7l1SaEmNhrqFF7WeY+Ri83ht+odnp8LNee1DTXP0stBS1KKOAjilq
         HjBIyhXFno5qV93oeZgCxTUrh6mo2MHDNhfMf8zCPdC3OaTTbsBExD11MPf/svbdezq6
         fQ1ni7Vu3NrajR3Ab9j5WNCOKyzOrH5x2z0Hkn3i0xYYYhIw5pHkZIkB6VTNMihoGeae
         6oEnk1rJ7891ZXuS+bc7ZX8BKrCott/ETXfL3HW1rgQWXUSYWPkiEyz+hdtok025wibj
         NgGGgFySl9ziZhl4xnKzq1yG0ysXKUxs8N0vBZ022/frUSPmqi3oFF7UNXT6hsTkKjGB
         ju2A==
X-Forwarded-Encrypted: i=1; AL+hErHe0iSJOGtHHUeqmJkcSm88/UBazCvZGuqAleF2efqsqS8s/4sA2nxz6/xTS1Sw2s2DEh005wkNP5I=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3hCvJsNyI9dz9m+RNdHCx/uP0Ce+11FBdG7SKKPYBb6RqcYUn
	thZq54kzwVuyYcuzJNiIZDNwnKPwkgALXd1UOxNpjCXEdfoydIFGoq5nnV8l+2vk
X-Gm-Gg: AZFdTZc6PIGUMsYMgO4rEURDi0HirGSmJHR6BdcqyT9+HajXKODDi9hgVy0eKwYKT1Q
	dk8EZ5ZuQOylbE3HyviQUWRHo3Qxr1UQ+0Yx5LI5ceYqoWJqLd5tAmL/x9105Ks6rnjTW0g/xUw
	zyx/6hn3tGm01mwznjSUTBk/NEhFXZHxM1b0jfPa1XrEaroglQ/4wAgZ7VKskcC2Aoic1QWo6gF
	Agt/+WWwi8y94c79nr/FLero/6A5k5m9Er8itt6FGuUeCEd0lLLS7x/Iv5CztUDgIw/v2Q3l6lw
	X9fMUQxf8X2ft5tTCBSeEctnkmEYOm1McIOlnd7b7826K3BwzHauhKl16qiC6yK28F1x/ki9Uqr
	8RV63iz1UCmVJvDC0zbIPhBx5e7CXMOSYppQNIwX05K/Oxsvdi2w7Xwld5MurxdUNMzrnEJPI/c
	j873IPSEMCfmecaPqHlUcumpdpJ213g0dJ4WVxxIUt3lW5lBRT8XlmVFfq/MoDon25fNyMS9tb6
	FxbwFx8d0owmwFKw73Lx/n4HXYzKXit3rUVJ2PWdPfbE4RuPu9klaDIm2g6g136WBnwswdncPiy
	8OTnFfE/LO5rPg1xOSE8Lryc6dpWkS5qGtXUimG9O2k3tq3g9AKvlNvcK0t2yhDwKmijerD+2fs
	0jPCR
X-Received: by 2002:a17:90b:1c04:b0:3b4:f457:9e5d with SMTP id 98e67ed59e1d1-3b96fe6880fmr6075201a91.9.1797627521425;
        Fri, 18 Dec 2026 12:58:41 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6a30c3fsm1025050a91.1.2026.12.18.12.58.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:58:41 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Sat, 19 Dec 2026 06:01:44 +0900
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Junjie Cao <junjie.cao@linux.dev>, linux-cxl@vger.kernel.org,
	"Michael S . Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
Subject: Re: [QEMU PATCH 12/13] hw/cxl: Fix return code for unsupported
 features selection value.
Message-ID: <ayWfOMUe1bHP97cV@cxlqual>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
 <20261203220123.3082009-13-jonathan.cameron@oss.qualcomm.com>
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
In-Reply-To: <20261203220123.3082009-13-jonathan.cameron@oss.qualcomm.com>

On Thu, Dec 03, 2026 at 02:01:22PM -0800, Jonathan Cameron wrote:
> Turns out there is a specific return code for this corner case. Only the
> current value of the feature is supported by QEMU today. So for any other
> value, return CXL_MBOX_UNSUPPORTED_FEATURE_SELECTION_VALUE.
> 
> Impact of this one is minor: wrong return code.
> 
> Fixes: d80378943a6b ("hw/cxl/cxl-mailbox-utils: Add support for feature commands (8.2.9.6)")
> AI-used-for: Test that found the bug
> Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Reviewed-by: Anisa Su <anisa.su@samsung.com>

> ---
>  hw/cxl/cxl-mailbox-utils.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
> index b35113d8b1..3187adc311 100644
> --- a/hw/cxl/cxl-mailbox-utils.c
> +++ b/hw/cxl/cxl-mailbox-utils.c
> @@ -1607,7 +1607,7 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
>      }
>  
>      if (get_feature->selection != CXL_GET_FEATURE_SEL_CURRENT_VALUE) {
> -        return CXL_MBOX_UNSUPPORTED;
> +        return CXL_MBOX_UNSUPPORTED_FEATURE_SELECTION_VALUE;
>      }
>  
>      if (qemu_uuid_is_equal(&get_feature->uuid, &patrol_scrub_uuid)) {
> -- 
> 2.43.0
> 
