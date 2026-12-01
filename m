Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156736;
	b=rVXb5CcXBMP+WOv1aDistRpIjNkNcASeJK2mY2jtwUWD3yeUgT5SuCC/QUDmvPCIb+nL
	 NDLAdVcTAi5tLMyaWdTlMeBMBKK+v7/xQMvXN712gf0UPHsptJF5PeHYeDV1AxxN9K2kl
	 SnJRhnUn4vYpellzG+V2Nzj0CbX28+WYIhVQf35Kxdj3TgcAUX3SC2qtcP7/ySbr3Z6SV
	 TEXEoDDJHU0Q5Pst+x7/RZK4kvOdQwKcpzLrpei7+p34oxHVLmm3QAOCz+K6CLuEfzt13
	 HAKU7dzs61vOKCwfddRvyrlBxQfknaXwWCHqu9DXGIAKUF6nWeigRs6GS02wdM/TjwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=9A0Klk7t2EuSAK4UGe2wb4L5Nlj5s/3QVBdM7Mdgyvk=;
	b=awG4tXp/cOGgirYZ4v/iQXHkavv263Edp3RN6jNt9PV9MSut+7nZjF6yN6ZUvCv6htE0
	 wpv2NmGSDncY2vpBXXQgRcpS+W6Sr0EX/vhzVgC+Kj6ANqUCvPr3OZO1WR30z7cfgCTf5
	 JmsTxMa3rrPuAMHwiHunOjqJtNm1djcWzS9CNRLWI+OEML8E4AbEjGmnFy35yrpiMCXzI
	 XEvI7mst1wvBWi31gxFwhxipJ4Qk0zw+FCGcXwjkQOAM6xdcywpR317agR9sn7CFMCm91
	 YdMQw/xvLGhRe9yi6rTfC+QCzv9scxspUzSkZkY/5IVP7m9i9e1suSgYZ5Lof3hojOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=onCHVpHN;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD96606A31A
	for <linux-cxl@vger.kernel.org>; Tue,  1 Dec 2026 20:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DD96606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=onCHVpHN
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3869f03af6aso11542695eec.1
        for <linux-cxl@vger.kernel.org>; Tue, 01 Dec 2026 12:25:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796156735; x=1796761535; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9A0Klk7t2EuSAK4UGe2wb4L5Nlj5s/3QVBdM7Mdgyvk=;
        b=onCHVpHN/lHoTSfKwYdWMvz1yWVmHzZwoziqQY6SGj8Mml6CkJPxDOseSDC0plNECg
         VIciPrwO0x0BUB4GlHRnaGPO7xgnUhEX6vmoSIfC4/0/FlN/or2ibtQBBg/wn2wtmyDw
         N45yiObP5ZjKTfgAiXSAdlkZ7fucvhx4jalYcBo6giDmB2PKvQvSITor5bVt5fHNR8Ng
         ZZGVgA29xh5iph0swrkrc6a0rkpHADw27CqYXL3QA5k2cBT8M6i9oHMyl+XnjlgQvngT
         jAPR5Z1Ir53LvfaiuO+T5XfM8JVA+C3QD8zaBJUTyAPn94aswyPlXswtFnFt//yQcwGc
         vX5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796156735; x=1796761535;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9A0Klk7t2EuSAK4UGe2wb4L5Nlj5s/3QVBdM7Mdgyvk=;
        b=0dlM7PJUy/Al6g7Sq4heIzS4BHJ1lmfOXtwN2JyqMKopQyrXNtQ2ShaxzeJb51Opmw
         yMc04DbWtN+lqNOez9tt++xKGCUkpNcVlNQSvR7cP2+YKtVh7+kx/VKaOMCLpzqItdj2
         E2/c+KHBan2CEfH7l5Oax6ecrKaVgUaCaUNf31MBH1Hrm4EN488N2xDfth6w6VUcoLDM
         mWverR3ymMGZLvyV2rqDSPGPkHG7FkQHWBBkzmUD1pPMIb3LaEPZPT2g2PUBO6oMX2D6
         wcudFtBumptd81NInkX1Q5Fu86o844Qdo3F4ws+k78xEgI/uh2cbNPZgOgXUF3Rgsbkq
         cJcA==
X-Forwarded-Encrypted: i=1; AL+hErEz0LOOSeYnaW+cs6lmzefvXZ9hoqhzsHpF35gG1IX0M4MlpN0X0xD4lnizlvmlrteNjIG0kLyeQFc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vQrA3eZ1pmnZVJR78IPv8EMo518BaY7dTLlZk749UWcIHks9L
	YOg2WLNx6MVMthdcFCO/b1DkeZtrFwlIm6+4Hgyu7e1PnBe81caxBiOt
X-Gm-Gg: AZFdTZeI818o/AxbD8wi+dNaE0y3lAzOUQPOI+2JoSFC+E0NhqmlYzMb4qQkJgBtoJx
	KV+K36XEbygFNOhgmC4HSPuH3Z5jMGHlGJ29EdHlOICYQsi4Psw8nIQUwcC4Or6JXd5KvUsNoAZ
	4qXFfm2qpLSGwXq7+120y+4/fLQc53ILqZ9CRxX7HjaMziW0FE73CYzXzYcz+Q/FVw/gAMPWyna
	96kgDlH3HynH07G1i7xppNOgWnw4M5m4keY+KSygglOjxCGD55raUuMCZvJc9BKpVmKPzIRdqT4
	Lwo3Ezk1dNA74DgQos3gNhPut0AunN/2LP+Rz30yyPNKJXm3/47gRKgfMLyqUVOpsUvZ9XsPCwu
	QpslhiNC5pLoGZVOHl79CjGuaMPE4W6+JgFYIOHzKCOy/wc1Bs9qEfjBoMvrUSy8FUcMRBVbQ/w
	JxfFR+YbqmiHhTwPzStdbhm4MHMZB9EfHx4E8JtVc+L25EiTc2UDYSWidsp08kmtytevIl2iWhI
	t1jeUezJ6y7S2Ba0DgtOAoJ1lcSTongkD2VC0qSkCFGQYuShHdEjSQb8jr6z221Kg8U0uuCZ682
	IgzGjzya7AOBPoJXVCVs++9ByA==
X-Received: by 2002:a05:693c:20ce:20b0:381:761b:f335 with SMTP id 5a478bee46e88-3856f94eda0mr37163144eec.6.1796156734813;
        Tue, 01 Dec 2026 12:25:34 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm52530712eec.2.2026.12.01.12.25.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:25:34 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Wed, 2 Dec 2026 05:27:31 +0900
To: Oscar Alejandro =?iso-8859-1?Q?S=E1nchez?= Lucero <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Jonathan Cameron <jic23@kernel.org>,
	Junjie Cao <junjie.cao@linux.dev>, linux-cxl@vger.kernel.org
Subject: Re: [PATCH] hw/cxl/switch-mailbox-cci: Convert to Resettable
 interface
Message-ID: <aw8tswjByQrWO_CC@cxlqual>
References: <20261129-cxl-resettable-v1-1-590dac4d72fa@gmail.com>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261129-cxl-resettable-v1-1-590dac4d72fa@gmail.com>

On Sun, Nov 29, 2026 at 07:54:24AM +0000, Oscar Alejandro Sánchez Lucero wrote:
> Replace the deprecated device_class_set_legacy_reset() with the three-phase ResettableClass interface by setting phases.hold directly, as TYPE_PCI_DEVICE does not implement a parent reset method.
> 
Wrap commit message at 80 please.

And one nit below. Otherwise:
Reviewed-by: Anisa Su <anisa.su@samsung.com>
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> ---
>  hw/cxl/switch-mailbox-cci.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/hw/cxl/switch-mailbox-cci.c b/hw/cxl/switch-mailbox-cci.c
> index 5ba587b..9f99c23 100644
> --- a/hw/cxl/switch-mailbox-cci.c
> +++ b/hw/cxl/switch-mailbox-cci.c
> @@ -19,9 +19,9 @@
>  
>  #define CXL_SWCCI_MSIX_MBOX 3
>  
> -static void cswmbcci_reset(DeviceState *dev)
> +static void cswmbcci_reset_hold(Object *obj, ResetType type)
>  {
> -    CSWMBCCIDev *cswmb = CXL_SWITCH_MAILBOX_CCI(dev);
> +    CSWMBCCIDev *cswmb = CXL_SWITCH_MAILBOX_CCI(obj);
>      cxl_device_register_init_swcci(cswmb, CXL_SWCCI_MSIX_MBOX);
>  }
>  
> @@ -76,6 +76,7 @@ static void cswmbcci_class_init(ObjectClass *oc, const void *data)
>  {
>      DeviceClass *dc = DEVICE_CLASS(oc);
>      PCIDeviceClass *pc = PCI_DEVICE_CLASS(oc);
> +    ResettableClass *rc = RESETTABLE_CLASS(oc);
>  
>      pc->realize = cswbcci_realize;
>      pc->exit = cswmbcci_exit;
> @@ -90,7 +91,7 @@ static void cswmbcci_class_init(ObjectClass *oc, const void *data)
>      pc->device_id = 0xa123;
>      pc->revision = 0;
>      dc->desc = "CXL Switch Mailbox CCI";
> -    device_class_set_legacy_reset(dc, cswmbcci_reset);
> +    rc->phases.hold = cswmbcci_reset_hold;

I don't see anything wrong with setting phases.hold directly but in Junjie's commit
(ce8cae) which replaces the deprecated legacy_reset in cxl_type3.c, he calls:
    resettable_class_set_parent_phases(rc, NULL, ct3d_reset_hold, NULL,
                                       &cvc->parent_phases);

which is consistent with what's done for cxl_rp. From his commit
message: "The
    parent hold phase is chained for correctness: TYPE_PCI_DEVICE installs
    no hold phase today, so parent_phases.hold is currently NULL and the
    chained call is a no-op, but capturing and invoking it is the correct
    forward-compatible pattern and mirrors cxl_rp_reset_hold()."

So for consistency within hw/cxl, maybe refer to ce8cae.

Thanks,
Anisa
>      device_class_set_props(dc, cxl_switch_cci_props);
>  }
>  
> 
> ---
> base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
> change-id: 20261129-cxl-resettable-c40b4642695e
> 
> Best regards,
> --  
> Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> 
