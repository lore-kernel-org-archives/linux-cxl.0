Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471465;
	b=hU4Xl1AdfAlZSUWm2yi0gpfFhhyPJWfaG3mfRVhD3d5vbOhxRc8CDXMsbWdXIO+/g3bz
	 FMBdJgM/F4PA5Md4GLF9r9SJ2Yh4ufuDKUZiZGAvboOrtxGgAyfQgBrzfBWaicHkp03f4
	 ZZ8FbTUbEago4ZYPZ1eqKfJIOBxo+Bw7tWLSCRrLG1OvBRkngPIUx8MoaYV6GwJJRxSk8
	 bZoxOXlK2+2bqPh+r0SnZClYWE+uZIrfdUAHwn2vdgqt8g+3Ox0r79ItHdIPaVu1DOvrx
	 wcX/28xnc7crpqG+AHBufSk79/wCb2eQmGqr1XuJcCYi4jUPO7ZniSq6il6deKktfqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aC9GlGEReCqCpK+244r0Bw4X8zT/d5F7QNTvEyv9kRk=;
	b=mycT23ZrkvCcIxJzgeI9fpW/enlDL3clmzofsn7gm/6AS9oph8hzLG/zSoeNdx/pf4a2
	 dl1T/dKMlfa1bphYanAxDYUhO4mzYtgCfsSNYd2roA0i+hT9+cJcPamYNq2KDM0S+hysT
	 TpX5gSqfvlM836h0IbFCy/pEe1bXAvy589e35nxQo7G8r+r3cwlMt2kYhqxCVSTiPZ+xD
	 3WMqvVvkh2vONRP7F/fiCOq8iESWS0xltwAold+vRrNa6YJz0wFglB+/+s96J5FcIYE05
	 rU+etO1Pjzwud+aU8DmlxtfKs/IXf5AB0GRVu8DaKQwRLCmmZFBR79UU10aK5o0k1sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W6HgNPMM;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78242606A326
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 01:37:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78242606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W6HgNPMM
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d60183f9so162955c88.1
        for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 17:37:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797471464; x=1798076264; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aC9GlGEReCqCpK+244r0Bw4X8zT/d5F7QNTvEyv9kRk=;
        b=W6HgNPMMfc/Xf1e9VZxPuK+ff6RqqYy5D3OXDfmiVENbdOdYZX39VQoyLFgF7E/nSk
         CqnVkUsJb9Th7S3PlLudvwNlZyjmGJj4OL0P5qxqOuhKehVFV1pGN4yk/lyZMnFgHY85
         84ALEmjE9KFeVMUX0YOYM2vMS6PrjZPUbE9hSZf6T8Vx0KX5nXVEcwV8+lyaD8irMMIQ
         e5XVru1qJkw0vGWVnaIzng5KFAM0EG+hUB7V6yUiyzq6AWQxwuUZIQN989tQ1i6HiMpU
         U07kodWAZznSYjr7hpo4KUkDPxmft7Rb1mCpQigEaq3iRMgIBJvjXuDf/iCF3SmzuboH
         2VOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797471464; x=1798076264;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aC9GlGEReCqCpK+244r0Bw4X8zT/d5F7QNTvEyv9kRk=;
        b=0m/iGSYbz9bBUK6XLHinqjFsbOACo/8Sf+Culw6KFwo/ev+76VZQi51mo3f1/iStMR
         hz+oiz2gOKjJJzU3eih6pXpNCvDjKDWjU65PKdYJVC0ZpdaAmS6uaUmS2SreFW1sBGhm
         z4t+LGSUyo5QdPLMzxuimQL4aAhou3rmNYMAra35HY8rjwDiP4YoTHB/bD3wd10zNP+z
         XIxwzVEJcC4UcF9z44l1r8Ez9xzgpVslvMeTnuE8cfB91RoLyJXzoSKjx/z7clxn2Nzh
         jp5/EXXBlQyQ0tEgJaI+3gLJeDljLBwIsfpocrDdY6vwc3MshsWgOW0fynD1h/BL4Ngt
         mm9Q==
X-Forwarded-Encrypted: i=1; AL+hErEVUSkdlGioFzGf4UVFOEp2ESD4FxbPn3Lt5u0sb/biMPglgKyrC/zLPCZoyq1CUqTCmTrRuSrLlnU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZvirTtIIUr7TeRhJiuIve3fai8TOucWWSh0JF3/WCOSpANgMy
	P36jkD32PpDHDAM/RWpywnF4psbSBCe9Sym3qZcrcwKQFqiWWk3hhoNJ
X-Gm-Gg: AZFdTZdl1SbswI55I2IkWZpPdvL73PMgVavIbRxi2AnBcW94UH4oNM3MkCMCTDR/YyM
	p1MJ1UElTlwykSJ7eCgOPOWRKcKi0hBgyOB05uhMnxDzWoGl0y4A5oLJ4nwmnnwrXuOmYKQ6DKO
	H3dkT0ZB25wAw8r+UwJmibKMAnYg9XryYObhfJkIutcIjQhh/642K15yik08oWsOmi5GEjMex+f
	nOXY9k6FWDHNF6OaLDf7jeIRG/qTBi/RDKzRGnyuptvNfHBVQS7LDNo3udFxR+QLF9031TJMG4q
	Pj/METUjvlQapabxwD2jISLpID15dWdXYwp61jbQvN4dbZZHLQ/eKC4AO6KQDIaIWJTQUBakeCa
	kYuvKg/WZhuPjnJSJBzAswVWY63ISoPxQlCZKupLx9oqXUEcscI3X55srV6KRnayloeFc3GydEU
	vaMttZ98oepHmGMOBJRmTYXi40p8Ts6Ob3CfDBTSefRUO1gcFGh61MefqGpXF2OGgJL+a0MiYh7
	s+EpvlaTJm/WzpaQ1kYfdnmI8EBUORjL8H9dvFCdI8sxXuRk9RNc9uH36wSws1+5HA7Kl7am+B3
	ERiP96bW15lxQH5HO1fvKbksIce16Jn6iRZJSgbwNB0KgaKvraZKveo9sfoLIXvPCYPD01/fu/L
	94Nl/
X-Received: by 2002:a05:701a:cc88:20b0:1b6:2066:f506 with SMTP id a92af1059eb24-1bc09e44329mr195220c88.32.1797471464345;
        Wed, 16 Dec 2026 17:37:44 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b783dc76c5sm13910047c88.0.2026.12.16.17.37.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:37:44 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Thu, 17 Dec 2026 10:40:49 +0900
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Junjie Cao <junjie.cao@linux.dev>, linux-cxl@vger.kernel.org,
	"Michael S . Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
Subject: Re: [QEMU PATCH 04/13] hw/cxl: Check poison list command lengths +
 avoid pagination.
Message-ID: <ayM9oSRXgk724o62@cxlqual>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
 <20261203220123.3082009-5-jonathan.cameron@oss.qualcomm.com>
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
In-Reply-To: <20261203220123.3082009-5-jonathan.cameron@oss.qualcomm.com>

On Thu, Dec 03, 2026 at 02:01:14PM -0800, Jonathan Cameron wrote:
> Two aspects to this one but both concern poison lists that are longer than
> currently handled.  Firstly there is no support for 'more' in poison lists,
> so until that is added reduce the list length so what we have always fits
> in the in band mailbox.
> 
Maybe mention the original 256 limit was due to a miscalculation in how
many records could fit in the mailbox and this patch corrects that?
With the current wording, I thought the original 256 limit was defined
somewhere in the spec and the purpose of this patch is to limit to what fits in
the mailbox. Something like:

"Firstly, there is no support for "more" in poison lists, so the
returned list of records must fit in a single response. The 256 entry limit
was chosen for that reason, but miscalculates, allowing up to 4128B. Reduce
the limit to 32."

Also why 32? mailbox seems to allow up to 126

(2048 - 32) / 16?

> Secondly this is a variable input length command and necessary consistency
I don't think 'variable input length' is quite accurate? The spec has
Get, Inject, and Clear input fixed at 16, 8, and 72 bytes (r4.0 Table 8-320,
8-323, 8-324)

Instead this patch seems to be bounds-checking the DPA given by the
input.

> checks for sizing were missing or incorrect. The bottom bits are masked to
> 64bytes, so just change that test to not included the length of the poison
> entry (which is 64 bytes). Simplifies the test and avoids a bug due to
> wrong comparison.
> 
> Fixes: 9547754f40ee ("hw/cxl: QMP based poison injection support")
> Fixes: ff04b207a052 ("hw/cxl: Add poison injection via the mailbox.")
> Fixes: 6bda41a69bdc ("hw/cxl: Add clear poison mailbox command support.")
> AI-used-for: Test that found the bug
> Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> ---
>  hw/cxl/cxl-mailbox-utils.c  | 8 ++++++--
>  include/hw/cxl/cxl_device.h | 2 +-
>  2 files changed, 7 insertions(+), 3 deletions(-)
> 
> diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
> index 8bf4645762..9ec9d7e808 100644
> --- a/hw/cxl/cxl-mailbox-utils.c
> +++ b/hw/cxl/cxl-mailbox-utils.c
> @@ -2984,6 +2984,7 @@ static CXLRetCode cmd_media_inject_poison(const struct cxl_cmd *cmd,
>                                            CXLCCI *cci)
>  {
>      CXLType3Dev *ct3d = CXL_TYPE3(cci->d);
> +    CXLDeviceState *cxl_dstate = &ct3d->cxl_dstate;
>      CXLPoisonList *poison_list = &ct3d->poison_list;
>      CXLPoison *ent;
>      struct inject_poison_pl {
> @@ -2993,6 +2994,10 @@ static CXLRetCode cmd_media_inject_poison(const struct cxl_cmd *cmd,
>      uint64_t dpa = ldq_le_p(&in->dpa);
>      CXLPoison *p;
>  
> +    if (dpa > cxl_dstate->static_mem_size + ct3d->dc.total_capacity) {
> +        return CXL_MBOX_INVALID_PA;
> +    }
> +
>      QLIST_FOREACH(ent, poison_list, node) {
>          if (dpa >= ent->start &&
>              dpa + CXL_CACHE_LINE_SIZE <= ent->start + ent->length) {
> @@ -3052,8 +3057,7 @@ static CXLRetCode cmd_media_clear_poison(const struct cxl_cmd *cmd,
>      struct clear_poison_pl *in = (void *)payload_in;
>  
>      dpa = ldq_le_p(&in->dpa);
> -    if (dpa + CXL_CACHE_LINE_SIZE > cxl_dstate->static_mem_size +
> -        ct3d->dc.total_capacity) {
> +    if (dpa > cxl_dstate->static_mem_size + ct3d->dc.total_capacity) {
>          return CXL_MBOX_INVALID_PA;
>      }
>  
> diff --git a/include/hw/cxl/cxl_device.h b/include/hw/cxl/cxl_device.h
> index d961f06993..3483148d4e 100644
> --- a/include/hw/cxl/cxl_device.h
> +++ b/include/hw/cxl/cxl_device.h
> @@ -478,7 +478,7 @@ typedef struct CXLPoison {
>  } CXLPoison;
>  
>  typedef QLIST_HEAD(, CXLPoison) CXLPoisonList;
> -#define CXL_POISON_LIST_LIMIT 256
> +#define CXL_POISON_LIST_LIMIT 32
>  
Could be useful to have QEMU_BUILD_BUG_ON check in
cmd_media_get_poison_list() to make things safer?

    /* No More flag support yet: the whole list must fit in one response */
    QEMU_BUILD_BUG_ON(sizeof(*out) +
                      CXL_POISON_LIST_LIMIT * sizeof(out->records[0]) >
                      CXL_MAILBOX_MAX_PAYLOAD_SIZE);

- Anisa
>  /* CXL memory maintenance operation */
>  /*
> -- 
> 2.43.0
> 
