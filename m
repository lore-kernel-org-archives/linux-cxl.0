Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619012;
	b=hW0heqvtkaI4PMgT5BzJOkQ1AbNjTYXBMHYaFFO3rNOcXnY4cDJQqzABB7ldQvnrTzc/
	 cpjUh2mA2WfUMV4Zi0cKEbD8VplMRjSITTnmVcSBpHQCnSuLaYSovQhkeyPOHAgLQ3b7T
	 Kl/Jf/PAMnDla8AK2HOLplM9UCvU/RNv0R/TKX+byEkxYuav6ojgbiTgkoCgxqSmTk67u
	 tZF/3JAIZv1H4ccTPKLNSzQK4Jvs6/Hv+VdzQQlBktt6pRN/XdNVHi2wkgOoaYv7o9dCV
	 gDRRqSgYOz4XewyJ5PHVpquoz/9zUL04bh1pXchnhjDMkM3MmdSXkqxyx4PauVxy38A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mwTRlP/W9QEbbaHFnArlNZ4xlaVrFgkS1nID3wFSqgU=;
	b=0AX5x+N9dS8PGYjirinCF1DN4yZLZyKaSQYZaSVldO7dzpuvR4BAL7wkcpOrorxITjfe
	 SHTv2AK371pPwAxBDwPxyePFkXkOaDyIOQLG+aSnnjO2SQZs21/8mCW68hnn8RDOur96J
	 E6eJeT9x2CwvScO3GU5sAsGZ4vvDEo0XPGr5KCbxg9owK9VuTomEubEe3hBQFNeOj1XME
	 pnz8xKEzPq5ltXilAY2rW+Y30E25c23Y9eumCQej6R+g6QfeVJ8vBTCYlBtOosj4/N85+
	 ZfDeHwjibfCmTMZAdyBM7MLmFrVoWHbYHzfxr3zYbyDOm0SKcNuN52sbuzaXlSCjXuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LNAoVRIy;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F65C606A32D
	for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 18:36:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F65C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LNAoVRIy
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f53ed6a424so14984035ad.2
        for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 10:36:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797619011; x=1798223811; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mwTRlP/W9QEbbaHFnArlNZ4xlaVrFgkS1nID3wFSqgU=;
        b=LNAoVRIyWAgMogyYVMyXu2UOREVt9qdu5Jug5b6P7YnDfjRRmQRjP0QOS+DcomZfVw
         rKyK9RmOVUqeZEK0d3kXN7bTgxxEa4j6HEQbKWwwJTHCTsgd94gIStIrzHbixnoOBzGU
         CRq6OPF2cLOKy/noBpHNwvAZouRtYamV+b33KHRsfkCgWUmbJcxeTxWy7alCw02ccjeF
         5nutNokYOVpXFW6it2Wua2WEmBNPaPgKPkVLD9e9XmAB93tpkukxzYbWsMRzH8E7hhMs
         +tDnNsDEJl1JPwz3125UcQtVg/MEQPN1moExZEEGlr/nOQMDPtsVH63x9pXVWqBajiJn
         U1hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797619011; x=1798223811;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mwTRlP/W9QEbbaHFnArlNZ4xlaVrFgkS1nID3wFSqgU=;
        b=vyYq8cSeYHLGgG9U1I5ZkGoRv+yvYgjXU1J9yyOQqBk5kl5wCEdyIcSdrVTtd8fAAB
         C6FwSn4rwqxJK+ECbP7FfPY3eFg6Mojiv/UCjtpIwXzYiFPCEWNtpLxhEyWT0ms0wD/8
         x13SY7mNjcqdGDF/sCgHL4feLsMaSGMC47zb7522cWo5PpafDEpWbTWkiV0Ij1zBJlHv
         AfivLsBduZQlnLB036Zz/emBkHoySyXwY+vF73i2KWbGBfTHYXKu9PRtWWfdshEanumd
         sgvtauU69KkkQOFW05Bt0NSp35f2l/walWE1f2DP3K6W6VABO6Y9tbtGEuK18Ee4NrPq
         mcbg==
X-Forwarded-Encrypted: i=1; AL+hErFdZq9WUfOqdzXjrkw8HQtw7OdOde05BV3rERFHGWwI26u1/JLrHv87gWnG1WLajsM4rZoHGrDIwNw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGR5WHApoAEGfkdxkqpRRWjsMicJY5kKX3A48GWi2T4zQVO6Phj
	1Qrmf2q2TFwhjQ5cUwWJatc4boCjJqYpxwuA+nU+NZKvB6RZ6+In+mcp
X-Gm-Gg: AZFdTZe0FsBflKh7d2caFP9V4LLSd3Md9gOCClv4CA2DFTcOvzkbv+1BnIeRYII6No4
	zKTsLlvfhIPGBS8Rv9YRwJToJPvb/FlmD7Yw8AoxL0PjduBzDpCoEb3qmmSkZgQpfSiWNsjVxx8
	lxb7XlcT3p5oE45DDhg8Uf4rrbD+3NykCOO/TtlivoUTijelmemBtAgNUa0rM6m8n9La181HdpK
	Ncl0A9XAb+BgTyaQOMopACiQ5z0n3kqpPSAs3DpNdgrcaqwxzmUd3OPfiIppYR2wEb7b8hIzU6Z
	uwDCRv6nzrC70hTHh4RQgOsGHb/J85sRQQPnWBQzuaKh+w63meJZmrmEyCNn1+OsV8GYJcXqIxF
	zPAlbrow8kEZND2HQk20QNgVF2jtf4zGzFaoYQDxJDghXupXqAN96MNf0XGozYNGB6JtuTiRVVb
	ZtV9Ds1hKtZpDlQToBr24SWfVVt1w2mzYWNjoyh4xZJ/vIGm77fPwU+W25l7kavmaCO9btC9Z26
	WRhPnZgpelHYqeWXknRVQRIHUShcw5TJCMzo9bXuGFu11iS8qfM41X/zeBbu3WBrzUFo2MjiIkk
	x1qwJFi4zO74UJb41QcOtMpitijgbMbIhPh7tzBKjeRDtETc7pyPyGCBO6TZOLw2tl5TlpiDR3x
	RlT3M
X-Received: by 2002:a17:90a:c09:b0:3b9:9dff:b5e8 with SMTP id 98e67ed59e1d1-3b99dffb703mr1038662a91.48.1797619011387;
        Fri, 18 Dec 2026 10:36:51 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4e290bsm2935917a91.2.2026.12.18.10.36.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:36:51 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Sat, 19 Dec 2026 03:39:54 +0900
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Junjie Cao <junjie.cao@linux.dev>, linux-cxl@vger.kernel.org,
	"Michael S . Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
Subject: Re: [QEMU PATCH 08/13] hw/cxl: Make media status check use correct
 state.
Message-ID: <ayV9-uHjyRwY-Vde@cxlqual>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
 <20261203220123.3082009-9-jonathan.cameron@oss.qualcomm.com>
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
In-Reply-To: <20261203220123.3082009-9-jonathan.cameron@oss.qualcomm.com>

On Thu, Dec 03, 2026 at 02:01:18PM -0800, Jonathan Cameron wrote:
> The check on media status that is used to decide if a mailbox command
> can currently be run was not checking the state that we use to build
> the equivalent register. Make it do that.
> 
> Fixes: 75b800dd3bd8 ("hw/cxl/mbox: replace sanitize_running() with cxl_dev_media_disabled()")
> AI-used-for: Test that found the bug, understanding problem.
> Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Reviewed-by: Anisa Su <anisa.su@samsung.com>

> ---
>  include/hw/cxl/cxl_device.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/include/hw/cxl/cxl_device.h b/include/hw/cxl/cxl_device.h
> index 3483148d4e..9cee352459 100644
> --- a/include/hw/cxl/cxl_device.h
> +++ b/include/hw/cxl/cxl_device.h
> @@ -429,7 +429,7 @@ static inline void __toggle_media(CXLDeviceState *cxl_dstate, int val)
>  
>  static inline bool cxl_dev_media_disabled(CXLDeviceState *cxl_dstate)
>  {
> -    uint64_t dev_status_reg = cxl_dstate->mbox_reg_state64[R_CXL_MEM_DEV_STS];
> +    uint64_t dev_status_reg = cxl_dstate->memdev_status;
>      return FIELD_EX64(dev_status_reg, CXL_MEM_DEV_STS, MEDIA_STATUS) == 0x3;
>  }
>  
> -- 
> 2.43.0
> 
