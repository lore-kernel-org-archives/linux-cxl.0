Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797627413;
	b=M44TsDqU9OuTVyGcsM4dk1CbWWm6m3FEyeNIGyN9Sf/SObKnsIRk7/j0mUR6N23QmP/4
	 6WSv192+FC9mYBDuG1w7/0x5gSlR8ernjdTWT9+LOM4yytmGQNe5nqhxc/9me3IdE5D/A
	 MwrUsX0guLpjKD1o7FZ+TgR2N4RcRaUNBvane39/HxKc7eSFIFrsvCX854VyEIbU8rArX
	 rnXXTcAHC2hlsFZasE3lRF2/P2z8wdAP/qq72mYvvAdR815hiRC8kKHVJ0mIrYiDfwVBI
	 +tjEscGGtpw10tysZ8sOKHWbQFajU35gvt52JolAHy8CuZBQ3CaM/o7N5EfIOa8juww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=M5v4LOPqcJ7FCsPUpWNeK3oYi6DDq1AXWapVVUZGRNM=;
	b=Y1lRSrn2tXjyM6CX7WsECb996Hk3SwVXWpj/pMGlFVzEzgpaS5vZBNCUzZ5D/yVPU7I2
	 lxh7/0mFYORUX5wmkZByITu7Hysb2LtQWSIhpe6aubKzROwCPiTvOuPp0QWqdXwKpfpRg
	 QohPhvuJ7wG22yDRRFYSUohVDZiq1SxI4sjFEOOOvJ+mFgGlR//EN4QfDwkEAUR9xkDP1
	 y4mwNOSIlYmDjT4zcgAR8VpRFz9dt3wxIgv5NsTwC5lln6wEDI000/fsgNjWCNt7oAJGP
	 XEZuFkImyVlNDMFmvXV/LulCpOTINH3HQQoZd7gxsqDFctDuI0chCeJu6qRx/DK7Oqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ghWaRkTh;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC5DB606A32D
	for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 20:56:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC5DB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ghWaRkTh
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b95ca1837dso1082699a91.3
        for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 12:56:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797627412; x=1798232212; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M5v4LOPqcJ7FCsPUpWNeK3oYi6DDq1AXWapVVUZGRNM=;
        b=ghWaRkTh6/ECZvHdQ1q5wlfCjrVNSqQDPCRL7NK2WBjmUC9Dx6qsrsA4ULWTgOiYcg
         ZbAk7vmy3E0yh+1mux3tFIQSuAo6AuJwRWQnmN8PuL1wNk0zV0XfTN44eKe+NxpSv0C7
         StuIwxRUGTdNOX4nPHmNCfrX8eDZ52j0hrvOQYhUfspgWocksCZdfNaO0LZhcEamCjbt
         vP+bLeYXnBjFrCddRKw6TRHgLWIzgQBNM5c+ZqIf9ZM2I7f3Ad5unNb/Gog4JDYVX7Q7
         pzYFrIV4Jr3IdtHdARnUxf7R/PVAS535l6H2nxFUU4Vsdom6+TkzFG2fJbu4m/cXk6y8
         44kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797627412; x=1798232212;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M5v4LOPqcJ7FCsPUpWNeK3oYi6DDq1AXWapVVUZGRNM=;
        b=vHduv2F6LOB/YyGla97XcG2d2X/tzZPz2PB8TM0Sm5A4wt3GiibwGDDkKBy0OydXt0
         mFkP6VYETVdtTjrWBN3tVuXazwPbH30lzWkX5nQ7AzbNo4SXhK7PUe97uaxsqYdlaPKu
         J6pYfXuDz1JpdJvreeNOUbfiXQSHHmxgkfH1Tu2a5aJyjojcTptKhbnCJqNrafq38imF
         FQ5tSRUTh5q68DqB7FbgOnSpaLRd4gw3nveAttHmsVGzZqlbypQZ0gLCCM2diSVA5i54
         CdJrO6j2M9d5Dg4TXf+cOp6hGADaTvuEor8+/IHxMIeWTxka+YC5So4YghztriQGJPc3
         6RZA==
X-Forwarded-Encrypted: i=1; AL+hErG3hygkBHLKeh2gtd4uKd53SQcmZzYws9SHlva/TL+8tbKai4/c8GnAaEOrRcy+8HNIymWbipSQ1vs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmtIJOde6KhfZZpaCGsn9TVhFkvbEAIBW32+8FEc/yjOFkGZLS
	8ZvpUKC8guOSVXU3c65QIKCvQlTWH/Lz9iMXNAlgjwgWakX2FiCBUGt9lh+S4iui
X-Gm-Gg: AZFdTZfPyF6m80thS0DkcS2XJtDmEgE3T7K2vfrERM3RQB3cPseMdJa7kydVaQDEzrX
	6xaSwl6SbsFDipin3T9x0lp78AT8yBcEcjx2Lh5o5EdwJndIS3ysZhDMyEdBc/wWan3LzPnBHZ2
	oqNihEt8Kqde3ptiLVTYs3cxxzsFisk3PKVz5igD93zH0jomOkP+jxACnQxE6WemOaJvA9PB+AB
	bWZiRM6FFNfy4ZqI2ziUA0Z2M96tJc56IPaZZLtXBopMg2512NeG5ysbkNWdXERyR5uqfIrp8JY
	xcClkJreaAXfAnxiiVdTaRf+dZb+KkFTUjBVhi6RaGfNGCenZGVRmkNBKBuF9XOK3tvIkgFISj0
	uksxnnSjXZFQ3VJdFHLJJT7XEMl9/OcCGW9ywv0lxZJH9wxd8vxmv6h7DuVTlnlgKVGT2WT9Rfp
	r7Qo/VkyKcOik0dHXUXVgNCYOWE/vTIbjxu9hgEIaIXZHdkJm2CChzvBoIM3yDdeg3dOSoFqbtG
	S+qTz7Uc8gpK9kFUxks19fxpxB3XMXyNHZi0w92D27MSmkXjTphHlomTjpaehoQkdGA3lTJWv7f
	tstEn1uIkq7c9tc7SWkuHV0vWD0G0ovANvmIwFBfvWJ1EafmYPMEdeJNY8itj68aJXpvXC729Co
	Tvq79
X-Received: by 2002:a17:90b:35c2:b0:3b7:e55b:c4cc with SMTP id 98e67ed59e1d1-3b96fe842e7mr5038053a91.3.1797627411345;
        Fri, 18 Dec 2026 12:56:51 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c514764sm2890878a91.3.2026.12.18.12.56.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:56:50 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Sat, 19 Dec 2026 05:59:53 +0900
To: Anisa Su <anisa.su887@gmail.com>
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Junjie Cao <junjie.cao@linux.dev>, linux-cxl@vger.kernel.org,
	"Michael S . Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
Subject: Re: [QEMU PATCH 11/13] hw/cxl: For features check size that would be
 returned not what is requested.
Message-ID: <ayWeyWyVrg6sYPZI@cxlqual>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
 <20261203220123.3082009-12-jonathan.cameron@oss.qualcomm.com>
 <ayWI_LwzUeVZ3jNA@cxlqual>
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
In-Reply-To: <ayWI_LwzUeVZ3jNA@cxlqual>

On Sat, Dec 19, 2026 at 04:26:52AM +0900, Anisa Su wrote:
> On Thu, Dec 03, 2026 at 02:01:21PM -0800, Jonathan Cameron wrote:
> > Subtle spec point that it is acceptable to issue a request that could not
> > be satisfied within the response size, as long as the actual smaller amount
> > of data to satisfy the request is available.  E.g. can request such that size
> > X is needed for x elements. But there are only y elements, so the device will
> > only return size Y which does fit.
> > 
> > End result is move the check to after the response size is known and only
> > fail if that does not fit in the buffer.
> > 
> > In practice Linux doesn't request more than will fit, but maybe other OS
> > does.
> > 
> Since the same check is in all if/else if branches, I think you can just
> add it once at bottom of function? See below
> 
> > Fixes: d80378943a6b ("hw/cxl/cxl-mailbox-utils: Add support for feature commands (8.2.9.6)")
> > AI-used-for: Test generation + spec references to understand the bug
> > Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> > ---
> >  hw/cxl/cxl-mailbox-utils.c | 35 ++++++++++++++++++++++++++++++++---
> >  1 file changed, 32 insertions(+), 3 deletions(-)
> > 
> > diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
> > index d443ebb0da..b35113d8b1 100644
> > --- a/hw/cxl/cxl-mailbox-utils.c
> > +++ b/hw/cxl/cxl-mailbox-utils.c
> > @@ -1609,9 +1609,6 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
> >      if (get_feature->selection != CXL_GET_FEATURE_SEL_CURRENT_VALUE) {
> >          return CXL_MBOX_UNSUPPORTED;
> >      }
> > -    if (get_feature->offset + get_feature->count > cci->response_payload_max) {
> > -        return CXL_MBOX_INVALID_INPUT;
> > -    }
> >  
> >      if (qemu_uuid_is_equal(&get_feature->uuid, &patrol_scrub_uuid)) {
> >          if (get_feature->offset >= sizeof(CXLMemPatrolScrubReadAttrs)) {
> > @@ -1620,6 +1617,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
> >          bytes_to_copy = sizeof(CXLMemPatrolScrubReadAttrs) -
> >                                               get_feature->offset;
> >          bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
> > +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
> > +            return CXL_MBOX_INVALID_INPUT;
> > +        }
> > +
> >          memcpy(payload_out,
> >                 (uint8_t *)&ct3d->patrol_scrub_attrs + get_feature->offset,
> >                 bytes_to_copy);
> > @@ -1629,6 +1630,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
> >          }
> >          bytes_to_copy = sizeof(CXLMemECSReadAttrs) - get_feature->offset;
> >          bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
> > +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
> > +            return CXL_MBOX_INVALID_INPUT;
> > +        }
> > +
> >          memcpy(payload_out,
> >                 (uint8_t *)&ct3d->ecs_attrs + get_feature->offset,
> >                 bytes_to_copy);
> > @@ -1639,6 +1644,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
> >          bytes_to_copy = sizeof(CXLMemSoftPPRReadAttrs) -
> >                          get_feature->offset;
> >          bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
> > +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
> > +            return CXL_MBOX_INVALID_INPUT;
> > +        }
> > +
> >          memcpy(payload_out,
> >                 (uint8_t *)&ct3d->soft_ppr_attrs + get_feature->offset,
> >                 bytes_to_copy);
> > @@ -1649,6 +1658,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
> >          bytes_to_copy = sizeof(CXLMemHardPPRReadAttrs) -
> >                          get_feature->offset;
> >          bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
> > +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
> > +            return CXL_MBOX_INVALID_INPUT;
> > +        }
> > +
> >          memcpy(payload_out,
> >                 (uint8_t *)&ct3d->hard_ppr_attrs + get_feature->offset,
> >                 bytes_to_copy);
> > @@ -1660,6 +1673,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
> >          bytes_to_copy = sizeof(CXLMemSparingReadAttrs) -
> >                                               get_feature->offset;
> >          bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
> > +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
> > +            return CXL_MBOX_INVALID_INPUT;
> > +        }
> > +
> >          memcpy(payload_out,
> >                 (uint8_t *)&ct3d->cacheline_sparing_attrs + get_feature->offset,
> >                 bytes_to_copy);
> > @@ -1670,6 +1687,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
> >          bytes_to_copy = sizeof(CXLMemSparingReadAttrs) -
> >                                               get_feature->offset;
> >          bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
> > +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
> > +            return CXL_MBOX_INVALID_INPUT;
> > +        }
> > +
> >          memcpy(payload_out,
> >                 (uint8_t *)&ct3d->row_sparing_attrs + get_feature->offset,
> >                 bytes_to_copy);
> > @@ -1680,6 +1701,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
> >          bytes_to_copy = sizeof(CXLMemSparingReadAttrs) -
> >                                               get_feature->offset;
> >          bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
> > +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
> > +            return CXL_MBOX_INVALID_INPUT;
> > +        }
> > +
> >          memcpy(payload_out,
> >                 (uint8_t *)&ct3d->bank_sparing_attrs + get_feature->offset,
> >                 bytes_to_copy);
> > @@ -1690,6 +1715,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
> >          bytes_to_copy = sizeof(CXLMemSparingReadAttrs) -
> >                                               get_feature->offset;
> >          bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
> > +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
> > +            return CXL_MBOX_INVALID_INPUT;
> > +        }
> > +
> >          memcpy(payload_out,
> >                 (uint8_t *)&ct3d->rank_sparing_attrs + get_feature->offset,
> >                 bytes_to_copy);
> ....
>  } else {
>         return CXL_MBOX_UNSUPPORTED;
>     }
> 
>  +        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
>  +            return CXL_MBOX_INVALID_INPUT;
>  +        }
> 
>     *len_out = bytes_to_copy;
> 
>     return CXL_MBOX_SUCCESS;
> }
> 
> ^ instead of same check in multiple places.
Also, should the check just be if (bytes_to_copy >
cci->response_payload_max)?

instead of offset + bytes_to_copy
> 
> Thanks,
> Anisa
> > -- 
> > 2.43.0
> > 
