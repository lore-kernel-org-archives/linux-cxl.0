Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616916;
	b=ama606K5jfr1gme77b2QiFiJyFcCTRb4kl0Otky9S4YPkvknJK5XPkdhdXh0oxz4nX8c
	 6vMtrnrYLrzpJwwUIJX3UE0FdZ22GsiObMSH60mi9Y9pAEIQnLHIn8G0QSmDUsph43tzT
	 l6YWeUzTi8erW5O9h+TkTDQui/42gYor/Yz6GdCNf3dHyJ5jmC6t06wGhJvc3IVgY/X5z
	 +bKWNwarKdkxtQJaOQvR0G/DtOcedtIuBK1JQGFOUEGT2fHx685hEewjO4/2CXx+RvOti
	 rF0QPaUHAzoY2Hx2nXLCAUyQeJqY9C3JC1pKnPEbXh4QN2eFVHi/TTnd4P5sqPbkmrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=E1gY6/h8pwgbxp9EG58ig5/7C6opIYPnAKk3L1CxxIw=;
	b=lHwo60jdLuCigy7y2Pf0b3HOn+xSuzB8Bpsyw/vxhB2cUzni1lw8aXOTsya22r3o2fFy
	 vChFDbmj/9fQuNatpq/wj2vi2oVuTuBZaghE+veOM5jFsTfu3t242AwICAT0Tw3Y4ouaA
	 uI3UIl/knsJsL809R6+D7TJNZ6yJZfI3QOAKtsZEXUJBVoQYiadroGxq34oEQh7DTBBFw
	 NwSS6NSOBY8bEqtsvXYA1NZsSv7Ps/D4umkqWn39X2mcWZekhl3tqbsgbDtBH9XAKfkzt
	 F4CEnRwGMMtJA0Ipf6BNDaDSFaHV1Oi0csn/trrHDwMJqVNrKppEJJtOrj5BwKroqKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PSsmwilw;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80315606A333
	for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 18:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80315606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PSsmwilw
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so1274841a91.1
        for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 10:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797616916; x=1798221716; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E1gY6/h8pwgbxp9EG58ig5/7C6opIYPnAKk3L1CxxIw=;
        b=PSsmwilwYk5A4oZfMYXh98Vb/WWdQBYLJ6r2gC0zeO76NO83Ldzy+fo/8BgxbDIGL5
         j8N9UWmyBIgoq0Qh48PYdui3q3zHiClI6AYGm9JI3GOIximmT0wRjfhOMdDUn2diyuMz
         XcJZCbzkPMYYoDfascdfaEdadYHRoh7DtPnW92mleNL/tcwkHyGJQgBG1nMCE191gTm/
         RoIf2LUDkcZLNeJ1VSWeENlokVG1jaY5ScAB5i+chn3anVE84aCXXcMKbfQs429/6v+S
         tK8wPb9czDCsIezhJfdBOCtgWtw6yexhv7UllR1s7VOIGiAT2NEoXMY99FZvs1HnwjV7
         6pxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616916; x=1798221716;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E1gY6/h8pwgbxp9EG58ig5/7C6opIYPnAKk3L1CxxIw=;
        b=BIA/NvMiZFItpSLC/uAsBM9eP5KG0nfXw4ys5VGMo1cKjJLJAYbCWUtSCZ4tRwCxSo
         81cgoEOTTWKKAMmq5TovDgZftEPkG5S3t26fWpeK0fpRQQKazhaa5U61zoW9bJ4Yrh8X
         98uVpcGTmwqlr+bTAYRtoZk+BzsYlg9LsDMwznrCupiHHDkZ723qyVpJSQBq0+3DdbD2
         ropQlDg64aiOjp2uGCbDteilraLSvcVyTGu0/VBSTZ1qY9nWBcIj1RepJJRZ2NzXw9M7
         PXYiW8dSmFGGN5oDaA0AzH40d2cRxRkLZA9VQ9U6TXKQqLfSnU6oUqbMNml9/wb1YGK3
         bLnQ==
X-Forwarded-Encrypted: i=1; AL+hErGNnpVDcoSXdxbBhq1j5YeLVp6pVcVdfQaaDWxSiOZsXR0gPBW7fKYS2RviA3oPLYJB3e9/Q7AWBaY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/EFWBN1DTqovPy6+865wgJtVKUTfc/4k9QrV+/gXrmii4xZ+c
	3sidlHrPeSn101iNYVQAv+pQBEdd66eU/tXmWozM03hcGuVGdUDkIJOtgjnz0Q==
X-Gm-Gg: AZFdTZdheOHNjDEe+MzWQ8SmeY221ZRCjIiYsF6qBuznRHvMjWDHT/VOjmLQGXhM3d7
	/K64mfFFS5zEhdipVpB/lwzJy48UxUUoZBah4i2xyKbfAtwrwQvQdk4AYgiAi117LG8cfil5it2
	4/H8rSZMPWGRvorgc9daEagQb5zB3oDXLqfDjHeXo+ZfUs9CzvqavOTEjt9LfCHXKBGceOaNcJ+
	WGpGnc/dtunzsmQB0fUpvVzURoOAq2Q59jScZO6PQHfSXy5C/WufLGpzMu9G3tkRAiWOTqnTV9x
	fyxVMLQEpFNXQ4x6gea6xZ7fVPai+yuUY1ZaeFjUPQG5xRI3cTb6UPb5+IDIpmMGgnGDyTcjqsL
	7PCuxhCt3YwIUr1+ieZeQMzvZTBIqIKpRjymeU+4LaYUvRagiGWqmTZY1lvU2sFY4F9qrMTRDFc
	lxMKLsfgFpbt0Nvo4AXV+TMHnChzUVdL35pjC56SmToNwHLZ1Q/MM3sP30xAkSf9m7/tl0PXkFA
	DFtDcueyrcwYY42b/g5KyGJgDU1tj0GgRaL7rEi5EkQQJyCITjRhMPrh7g6/6BYqsQ4vaFmFmHE
	qdVu6j6HH3ceELnw3m3A+PGN8FEj/L7+Feg6rWuBAZtVlkUZj9Tm8xV1CBlH4W1bmFEn4VwVPBn
	xHVvXDg==
X-Received: by 2002:a17:90b:4fd0:b0:3b9:48ed:e89e with SMTP id 98e67ed59e1d1-3b970259f56mr5024817a91.43.1797616915650;
        Fri, 18 Dec 2026 10:01:55 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703cd4sm11366881b3a.14.2026.12.18.10.01.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:01:55 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Sat, 19 Dec 2026 03:04:58 +0900
To: Mirae Lim <lovemirae94@gmail.com>
Cc: qemu-devel@nongnu.org, jic23@kernel.org, linux-cxl@vger.kernel.org,
	junjie.cao@linux.dev
Subject: Re: [PATCH v2] hw/cxl: reset the CXL Device DVSEC on Conventional
 Reset
Message-ID: <ayV1yuzgHYE3dR9J@cxlqual>
References: <20261218102433.262208-1-lovemirae94@gmail.com>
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
In-Reply-To: <20261218102433.262208-1-lovemirae94@gmail.com>

On Fri, Dec 18, 2026 at 07:24:33PM +0900, Mirae Lim wrote:
> The guest-writable fields of the CXL Device DVSEC (CXL r4.0 Section
> 8.1.3) keep the values written by the previous guest across a system
> reset or Secondary Bus Reset.
> 
> Linux writes only Mem_Enable in the DVSEC Control register.  On the
> first boot Mem_Enable is 0, so Linux enables HDM decoding and sets
> Mem_Enable to 1.  After a reboot Mem_Enable is still 1, so Linux takes
> the device to be already configured through the DVSEC Range registers
> and checks that those ranges fall inside a CFMWS.  Range Base is 0,
> which is outside every CFMWS, and the endpoint fails to probe:
> 
>   cxl_pci 0000:0d:00.0: Range register decodes outside platform defined CXL ranges.
>   cxl_mem mem0: endpoint2 failed probe
> 
> Restore Control to its initial value in ct3d_reset_hold(), which
> clears Mem_Enable.  Control2, Lock and the Range 1/2 Base registers
> are also guest-writable (cxl_component_create_dvsec() gives them a
> write mask), so reset them to 0 along with it.  The DVSEC location
> comes from the range recorded when the DVSEC was created
> (cxl_cstate.dvsecs[PCIE_CXL_DEVICE_DVSEC]) and the field offsets from
> CXLDVSECDevice, so nothing depends on the current config space layout.
> Only these fields are written; the DVSEC header and the capability
> chain are left intact.  Rebuilding the DVSEC instead, as Li Zhijian's
> 2024 patch for this problem did, rewrites the extended capability next
> pointer and drops the CDAT DOE capability that follows it.
> 
> The initial Control value is shared with build_dvsecs() through
> CXL_DEVICE_DVSEC_CTRL_RESET.
> 
> Lock is RWO (CXL r4.0 Table 8-1) and is cleared upon a Conventional
> Reset (Section 8.1.3.6), so the reset runs after the RESET_TYPE_WAKEUP
> early return.
> 
> Fixes: e1706ea83da0 ("hw/cxl/device: Add a memory device (8.2.8.5)")
> Signed-off-by: Mirae Lim <lovemirae94@gmail.com>
My tested-by and signoff from v1 can still be applied since no code
change.

Tested-by: Anisa Su <anisa.su@samsung.com>
Reviewed-by: Anisa Su <anisa.su@samsung.com>
> ---
> 
> Notes:
>     v2:
>     - Cite CXL r4.0 instead of r3.1 in the commit message and code
>       comments.
>     - Rebase onto master fed0d8d56b.  No code changes.
>     
>     v1: https://lore.kernel.org/qemu-devel/20261201115128.597068-1-lovemirae94@gmail.com/
>     
>     Earlier attempt by Li Zhijian (2024).  v2 was dropped from the CXL tree
>     because it broke the CDAT DOE:
>       v1: https://www.mail-archive.com/qemu-devel@nongnu.org/msg1034316.html
>       v2: https://www.mail-archive.com/qemu-devel@nongnu.org/msg1035281.html
>       dropped from tree: https://www.mail-archive.com/qemu-devel@nongnu.org/msg1059233.html
>     
>     Testing:
>     - Reproduced the endpoint2 probe failure on v11.2.0-rc2 without this
>       patch.
>     - With this patch, 3 guest reboots and a system_reset all pass.
>     - Checked the five reset fields directly with setpci.
>     - Also checked with sn= set, where the CXL Device DVSEC is at 0x10c.
>     - Setting Secondary Bus Reset in the root port's Bridge Control
>       register restores the five fields as well.
>     - cxl-test passes.
>     
>     Not covered:
>     - Root port, USP and DSP DVSECs are not handled.
>     - RWL behaviour (fields becoming read-only once Lock is set) is not
>       implemented.
> 
>  hw/mem/cxl_type3.c | 30 +++++++++++++++++++++++++++++-
>  1 file changed, 29 insertions(+), 1 deletion(-)
> 
> diff --git a/hw/mem/cxl_type3.c b/hw/mem/cxl_type3.c
> index 1ff01121f8..eebab91e73 100644
> --- a/hw/mem/cxl_type3.c
> +++ b/hw/mem/cxl_type3.c
> @@ -334,6 +334,13 @@ static void ct3d_config_write(PCIDevice *pci_dev, uint32_t addr, uint32_t val,
>   */
>  #define UI64_NULL ~(0ULL)
>  
> +/*
> + * Initial value of the CXL Device DVSEC Control register (CXL r4.0 Section
> + * 8.1.3.2), used both when the DVSEC is built and when it is reset.
> + * Only IO_Enable is set.
> + */
> +#define CXL_DEVICE_DVSEC_CTRL_RESET 0x2
> +
>  static void build_dvsecs(CXLType3Dev *ct3d)
>  {
>      CXLComponentState *cxl_cstate = &ct3d->cxl_cstate;
> @@ -371,7 +378,7 @@ static void build_dvsecs(CXLType3Dev *ct3d)
>  
>      dvsec = (uint8_t *)&(CXLDVSECDevice){
>          .cap = 0x1e,
> -        .ctrl = 0x2,
> +        .ctrl = CXL_DEVICE_DVSEC_CTRL_RESET,
>          .status2 = 0x2,
>          .range1_size_hi = range1_size_hi,
>          .range1_size_lo = range1_size_lo,
> @@ -1343,6 +1350,7 @@ static void ct3d_reset_hold(Object *obj, ResetType type)
>      CXLType3Class *cvc = CXL_TYPE3_GET_CLASS(obj);
>      uint32_t *reg_state = ct3d->cxl_cstate.crb.cache_mem_registers;
>      uint32_t *write_msk = ct3d->cxl_cstate.crb.cache_mem_regs_write_mask;
> +    uint8_t *dvsec;
>  
>      if (cvc->parent_phases.hold) {
>          cvc->parent_phases.hold(obj, type);
> @@ -1382,6 +1390,26 @@ static void ct3d_reset_hold(Object *obj, ResetType type)
>          return;
>      }
>  
> +    /*
> +     * Restore the guest-writable fields of the CXL Device DVSEC (CXL r4.0
> +     * Section 8.1.3) to their initial values, so that a guest booting after
> +     * the reset does not find the Control, Lock and Range Base values left
> +     * by the previous one.  Lock is RWO and must only be cleared by a
> +     * Conventional Reset, hence this placement after the wakeup check.
> +     * The header, Capability, Status and Range Size fields are read-only
> +     * or device-defined and are left as they are.
> +     */
> +    dvsec = PCI_DEVICE(obj)->config +
> +            range_lob(&ct3d->cxl_cstate.dvsecs[PCIE_CXL_DEVICE_DVSEC]);
> +    pci_set_word(dvsec + offsetof(CXLDVSECDevice, ctrl),
> +                 CXL_DEVICE_DVSEC_CTRL_RESET);
> +    pci_set_word(dvsec + offsetof(CXLDVSECDevice, ctrl2), 0);
> +    pci_set_word(dvsec + offsetof(CXLDVSECDevice, lock), 0);
> +    pci_set_long(dvsec + offsetof(CXLDVSECDevice, range1_base_hi), 0);
> +    pci_set_long(dvsec + offsetof(CXLDVSECDevice, range1_base_lo), 0);
> +    pci_set_long(dvsec + offsetof(CXLDVSECDevice, range2_base_hi), 0);
> +    pci_set_long(dvsec + offsetof(CXLDVSECDevice, range2_base_lo), 0);
> +
>      cxl_discard_all_event_records(&ct3d->cxl_dstate);
>      for (int i = 0; i < CXL_EVENT_TYPE_MAX; i++) {
>          ct3d->cxl_dstate.event_logs[i].irq_enabled = false;
> 
> base-commit: fed0d8d56bfb507efe66c757cd0b8e41dac3e61f
> -- 
> 2.34.1
> 
