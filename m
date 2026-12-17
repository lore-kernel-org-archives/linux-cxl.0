Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797468857;
	b=TSdwzsRhh05BblgHRhg5OrtWvfeIFqO8CDsEUurZcnccHIeR3kKqMiPWQO1jP5prjFtr
	 nAx9KNMZrPWjHDcDFJ1N7Df7VBayze1nRG2Ky1LeImC6jvPN4JPwAMoghM03faCIGaIk1
	 IKmerUit1tFS3bVDz57CZ++gjwUl+Vh9CiQYT750sQIfQ9P73a/2WjPom8mP0N9kUhj8A
	 5sxX/s6qfHr8durZskbQgpDcQTuxgCDgt0mJrp9085z/v+XMawMvLF0tKOdpQnvJhVK+J
	 Fkq9la3vkcPz8p+ykjPdOL6a1opT1NNw3gPOTr7wfLmTHaP/P+nWKrzxsM2KP+AthDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=w082j+AcG4hWs6sbX6veWTuoRCRNBIDzW1wzETScvmM=;
	b=Yf7t2gu9BQL0hSZbVuPH4uG+ex7BReqiT2ZyFr3OG60ovO4Yf1MWTjJTvWJloRYnzcum
	 EwviqFnjFklK1v92/KzpbWFP9WqjLvfUGDzovIQKXm46Mas+1Z84cdoODX27K6dfwOhT5
	 ssqDpsVDfo/gEohK1/0z6dpAS1eBy9WpfjrrXFfCuTiYphfh8+JPynnI48pscxNq4SVW7
	 wMRcTR8svC3RtfxswAQeERuV8QgbfGbNRXZExwUzY6ARgfeqijo9darzputCSd7aqnF07
	 iHIEtcjA0jXZhAJJNAjV0ZTd1cfro1q0oMUi/nDmF5ZNEeb3mWDngt3HuUsxr/5uZGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DXAxBKJG;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A03606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 00:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20A03606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DXAxBKJG
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a4e434818so593778eec.0
        for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 16:54:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797468856; x=1798073656; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w082j+AcG4hWs6sbX6veWTuoRCRNBIDzW1wzETScvmM=;
        b=DXAxBKJGZp95oIEddvTqzRMe3Eqz5E7kQyfxedjMLIXf5sDOoa5mN4AsuE31rvdc2q
         gFy8uhrUzUrC865sjP0xmH8GaO/icKMzD6kKPszcmxlQ/KxJnWaZv9FFb0Hf8ZU5YXT1
         +WwghLlZb5dORnVV6ZY2dBokiQOiOB6WylckGNqCsh7c2w7ddNbdOGiHX01wiYiL/g7P
         ZuJFfiZQbXa0ESUJEyQLFKQ54CMWSCS+m6PXjNdUfk0qAeICIdFkxhvjnpw9RSzgucGe
         VToY7Z0VcNvaQBEj3Yf3/frqJBWk0r+CwVvKk5nnVWC8E9/FV8Wg694lj257aNDSfofJ
         /7fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797468856; x=1798073656;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w082j+AcG4hWs6sbX6veWTuoRCRNBIDzW1wzETScvmM=;
        b=ZK+ZF5t5p/JtVHXBWa2fMcqZqNq1uXgcCU2g98biaufAnYguqFninY6yGqIgF3xnQG
         yGlv7B98SgDrukwyORnsiBzJswgJsEJmmOQwO2gvQ82Is5jVSHujLkE2EH/N1fiieE1W
         eZXI1+A0PV+m3gvHa0cGK33wIMu1qWo+JYx4W+9WPWLeYwT5DrDYPRSmxH40YFe9m6oi
         PbSdd/7lEaglhyEmmgDXlc4SM79qghESP2TyqkKu+Afv4dN0DrJX6D36eOmEuB2OrPeM
         cPQgE3+aji5M31zmmXlqnexgjgkp+ilLnDDvFoKs0Pi0YX1w0q3AeP3ETi+Uteym+1eX
         xyVg==
X-Forwarded-Encrypted: i=1; AL+hErEJ4MPkA8Z27OLZq/aInA/hcObd22nrhExJBknZmjoC4H2EIdVuA3gUIVjUyJdfBpes83ioAXD/cCU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGo6fZbCGpI+f3j3UmK4oOo+Q0YFdWwMcBzFZ7DrXcJRrlaUDpp
	LQyyDSndGTwjNYNX9NzbCqDIqSjtymcIROY8yje9pY8B+vbbv2y/EJLf
X-Gm-Gg: AZFdTZd561uMQkKErVXutWxihlwu44RSnlC4I0BfFM+tUD6rEAX0So7jTsHNexbpSre
	GUGIdTO1AyF8vcKo4uw8trKdBLAtj9ua1d+Aem/3scccDBg/R7sIYt2jVD1Dht3GWjW2N8dC/B3
	V5kjTnbFT8QH9z+X1JKzenaoJDQMUiMKlIbtPfdu4G/8Wh+leiJRlkQV9oSo8FgRaj1vYB3JdbN
	bJUIyftOH00jMzg7/k89oGmlBLy7TuBT6zSysUCAQKdd9XTO44JFS748p8wxldfis2wpoT0p520
	CMiN9h1IwjOmZcy4leS2utVeNrWWB5YPMfuLRRy4LxsKhBgblvaAO/j7XX3Qd5gC5sZgCor5MP/
	ICNwMH+/HlqhwcdNQG5wEUfolyOrYtVIMmtsLL6HP1/ELAhXFz+ZJt5FlWi5K9dDtT60vFTJeiO
	GEoHm0x3pBS//yB3Vy+ys/4ZlYRvmWfNMs/PqNwyc5EAWEYSx5xX6f7ypfe5QLoa9+44+Zgpenc
	xpz0tgUBJ64cubEs0kK9P7yPba0pxxWLRFUzF+jdEMp6GLYeXjsRe+uhZoZaPlWez5IX9Jqxnt5
	ppDr1zTJPRS5yv925Dduis93wAa6Oi4qWf5m1Ag1fGICXXBIGEnaOAWs+1iGhY+BctVmtkdcjmC
	/VjHX
X-Received: by 2002:a05:693c:8801:10b0:386:a75c:4a78 with SMTP id 5a478bee46e88-38a65a458a6mr1736253eec.15.1797468856073;
        Wed, 16 Dec 2026 16:54:16 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ca5a3sm14968459eec.4.2026.12.16.16.54.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:54:15 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Thu, 17 Dec 2026 09:57:21 +0900
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Junjie Cao <junjie.cao@linux.dev>, linux-cxl@vger.kernel.org,
	"Michael S . Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
Subject: Re: [QEMU PATCH 03/13] hw/cxl: Reject undersized maintenance
 commands.
Message-ID: <ayMzcUCPTIndCf-2@cxlqual>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
 <20261203220123.3082009-4-jonathan.cameron@oss.qualcomm.com>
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
In-Reply-To: <20261203220123.3082009-4-jonathan.cameron@oss.qualcomm.com>

On Thu, Dec 03, 2026 at 02:01:13PM -0800, Jonathan Cameron wrote:
> These commands take variable length inputs so the handling code has to do
> the consistency checks wrt to length. Result is fairly benine, mostly a
s/benine/benign

Although I think Kevin mentioned in his reply that before this patch, an
empty request caused SIGSEGV, so not so benign?

> case of failing to return correct error code. Earlier fix prevented
> buffer overruns for all variable length input commands.
> 
> Fixes: 5e5a86bab830 ("hw/cxl: Add support for Maintenance command and Post Package Repair (PPR)")
> Fixes: da5cafdc4ddd ("hw/cxl: Add emulation for memory sparing control feature")
> AI-used-for: Test that found the bug
> Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
I don't know too much about this particular command but fwiw:

Reviewed-by: Anisa Su <anisa.su@samsung.com>
> ---
>  hw/cxl/cxl-mailbox-utils.c | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
> 
> diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
> index ff5cee5230..8bf4645762 100644
> --- a/hw/cxl/cxl-mailbox-utils.c
> +++ b/hw/cxl/cxl-mailbox-utils.c
> @@ -2117,7 +2117,7 @@ static CXLRetCode cmd_media_perform_maintenance(const struct cxl_cmd *cmd,
>          uint8_t class;
>          uint8_t subclass;
>          union {
> -            struct {
> +            struct CXLPPRMaintInPayload {
>                  uint8_t flags;
>                  uint64_t dpa;
>                  uint8_t nibble_mask[3];
> @@ -2127,6 +2127,10 @@ static CXLRetCode cmd_media_perform_maintenance(const struct cxl_cmd *cmd,
>      } QEMU_PACKED *maint_in = (void *)payload_in;
>      CXLType3Dev *ct3d = CXL_TYPE3(cci->d);
>  
> +    if (len_in < 2) { /* At least class and subclass */
> +        return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
> +    }
> +
>      if (maintenance_running(cci)) {
>          return CXL_MBOX_BUSY;
>      }
> @@ -2135,6 +2139,9 @@ static CXLRetCode cmd_media_perform_maintenance(const struct cxl_cmd *cmd,
>      case CXL_MEMDEV_MAINT_CLASS_NO_OP:
>          return CXL_MBOX_SUCCESS; /* nop */
>      case CXL_MEMDEV_MAINT_CLASS_PPR:
> +        if (len_in < 2 + sizeof(struct CXLPPRMaintInPayload)) {
why not use sizeof(maint_in->ppr)? Then no need to add the
CXLPPRMaintInPayload tag above

> +            return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
> +        }
>          if (maint_in->ppr.flags & MAINTENANCE_PPR_QUERY_RESOURCES) {
>              return CXL_MBOX_SUCCESS;
>          }
> @@ -2149,6 +2156,9 @@ static CXLRetCode cmd_media_perform_maintenance(const struct cxl_cmd *cmd,
>          }
>          break;
>      case CXL_MEMDEV_MAINT_CLASS_SPARING:
> +        if (len_in < 2 + sizeof(maint_in->mem_sparing_pi)) {
> +            return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
> +        }
>          if (maint_in->mem_sparing_pi.flags &
>              CXL_MEM_SPARING_FLAGS_QUERY_RESOURCES) {
>              /*
> -- 
> 2.43.0
> 
