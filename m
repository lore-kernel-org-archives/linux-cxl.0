Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548556;
	b=HrZMbBxbkt4TZLFNpyaD1zJbJbbB1hLFg/DowdJIelO0SDUF9nYCQLT6dCSmTnPOUBBa
	 hvw8FGC9an6b1Wus+MaCaBhxUfR53Js4sMY8/71yyhW7JKWi1byB6vNeDXVLRnrCs3EAS
	 D7w6bDj5jve99KEf9dNgExvtc1RFE6GysVa9Sgm8AW/iFV9i0mmZR/hF0Ts7Fwsy2rTn6
	 SvrqyzoVunCXwDR0eW7uAYZfaCUGyXFXKzJckXyFjkB+CjQhg75TvCV8grg9dd5ejUL8F
	 LIOa3dXhvFrtcVe7ANLOr8yG0RI7VU7JyHWzUwGUo09sM/eoeJz3mPKuksUDh5FdWjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5ubSM+ipSELhe/YpdS7A2FEQhRQu6N6jenesx3uVpuk=;
	b=ypdxm3v7/5YIiNtYA3+3OvgiXOiJtmFwBwU5x/2QmjaHhs1SlfEOeHCLwsue4vZX6gQg
	 l2E2IlVQx/534G9MfBdZwWZNdKTI1HzNO7rR3dZDyLgjxIkq6sw0w96Nddogxloqu9S9z
	 8Dza3wbBudaQGPxauCNtVvdTv0Vn6wZNKwRb7zHoLiXtDhqfHjaqqGB7Kd8oNNJSE7g4V
	 DjR5RhQoWU11ar/EDZ6E8Drx6YARod5XniVPLuaW5Gw+FM+RRxjrvZrkmDStOIrDPiwp2
	 IBlb37Phq+bytkmefDVmWzUGUo7mT8HC3+hBJf5WxaiFXRilwtcTxDxfAGFxIUM8WGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0SyO2vQa;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E10606A33B
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 23:02:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19E10606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0SyO2vQa
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b955c296b6so655918a91.1
        for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 15:02:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797548555; x=1798153355; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5ubSM+ipSELhe/YpdS7A2FEQhRQu6N6jenesx3uVpuk=;
        b=0SyO2vQavKTPHgaym1npz9BMGQ3LH0JdUzLVdXt7fmC1XEJUbD2Rxe13Kg8NJ4Xnn8
         p1J0hlvwj0036aJo+kxe6dYvv3fZ/U53ybh4akgeHeLZZ+ILC4wJsVOhlXo9ZXfafd5q
         kVL7rW0if1hN3MYqRwnWpTXaxu5koi5fBT3BtN1VcFhkuNnbPTB/pF6JhM+CTpnycjKi
         jHYqXsZuTIdXLDQdx0uSfLxv54/JIiCZNF4K4fO2rIjRRyRw6Y2oWptEqY2aaral6FHS
         pt2qHbgJ0yoi9hzQyVNc2ls/uQU7P1il6MKKvwkDapATzWfuSXYgdvSnuMpACo/+JJ7+
         1huA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548555; x=1798153355;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ubSM+ipSELhe/YpdS7A2FEQhRQu6N6jenesx3uVpuk=;
        b=xP+J22Y737xldrKN+xQ3cHTNPFOCs7zWU4CLIPp88TXvA+8wnY0vnwpIoR//JlKOuX
         +cvtvYMeOoJiO85AWIVaeNAxTGcAnQP3MiAtHRdsssMfUxiTyi9sGnmDfAiW+/dohrFy
         USausO2i55MbWQKFP9kGSOyOj2YFaiXPG8/TWBd5kSr50JOT/2HK2skXxs7aNSZ8yIQW
         IKER8Rmj1wDUfm5/OMcFodvVv0mBiWcywweXPw6Ja2p0Xk5iToG0H/oxKABC/7qCchQZ
         YG+IHSjLXAd2Dr3uVjZy4KdsrVzSodP5lnPlfGolx05SZZK7k1omMViL4s4M00tIY27L
         Fesg==
X-Forwarded-Encrypted: i=1; AL+hErF2dcZWnnPbmT+UbkvDxCJUAsQqRuGx0x6UJOF+RxHBoE9JEu4R2+bFqpeEx9KFMjVnhhc+Jvxo3pE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGu0x5gI346e4A2zbqKkXYw2yyufESEtJ1kfNXhWtFYcwRRNDBy
	cjw1fHJEhe82D41DUahHLYB+UP0/NO5gCb3tm13R/jyIOa8RZV0bNO+7
X-Gm-Gg: AZFdTZdXBOAvdY5owKdCS+wo/QQcEzGDRmsxV+KTJcrGa+PU1Dzvmvgej40YKnzc1wv
	1yIu8HneFTTEV+RAv3gUD4gSG2QaYx7owD7GG46va/2hN0hxGnEEXZ9fPtImwBc/k1XvvSlugwh
	de8UtrM+UtHZp56QpX5+T84EKVVxWhbVIRYCYWhuEqxnM2sX7hXLlhXoiJcNQMF0+YTL2GJT19U
	siwgAPr0a1gAlXG52LwO0FsYr27lFuVwMlpYh3GtmaMVl4LM4695THiDdhlVb/sQ7JjVCrJell8
	otP1rUtoATMuikfI/kNEMclJ53o9PCDBrhEVjxRR3NafIK9d9Db2uOF+V0rYD4S/O1gq1fAw8S5
	aJu2VOAaSd10AgwKa0L8Q11fCk1DSVWuJ+jX96y5rPaWdMHCPme0dQfkRht94odNHpEu9YMB/Qq
	MX+hFaZqjhYNDt4upZa1zVGlAxcBokWX7VVzUlmNyHiD0gWQxfBTRCp1DpKTvZDBc+Q0Cq/e8of
	/qzS3coHizGSR71ItQDc7PUQBf90jqNbFP2kbdGlnEkjx7LDTIeBtGdFaEfcqNt8mUdwhvIGgsn
	7ufhRxgQNXJG5HK0+Tq6RRh4XCh5FEFQnkN92xVOb1Q2tA7zGUcM6MatbHqrrz3cF+YzC0pEKLu
	zzp+l
X-Received: by 2002:a17:90b:3987:b0:3b5:a3:442c with SMTP id 98e67ed59e1d1-3b98f6b6b0amr167228a91.48.1797548554811;
        Thu, 17 Dec 2026 15:02:34 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db284b3sm342501a91.2.2026.12.17.15.02.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 15:02:34 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Fri, 18 Dec 2026 08:05:38 +0900
To: Mirae Lim <lovemirae94@gmail.com>
Cc: qemu-devel@nongnu.org, jic23@kernel.org, linux-cxl@vger.kernel.org,
	junjie.cao@linux.dev
Subject: Re: [PATCH] hw/cxl: reset the CXL Device DVSEC on Conventional Reset
Message-ID: <ayRqwlgNaIpQZ-dX@cxlqual>
References: <20261201115128.597068-1-lovemirae94@gmail.com>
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
In-Reply-To: <20261201115128.597068-1-lovemirae94@gmail.com>

On Tue, Dec 01, 2026 at 08:51:28PM +0900, Mirae Lim wrote:
> The guest-writable fields of the CXL Device DVSEC (CXL r3.1 Section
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
> Lock is RWO (CXL r3.1 Table 8-1) and is cleared upon a Conventional
> Reset (Section 8.1.3.6), so the reset runs after the RESET_TYPE_WAKEUP
> early return.
> 
> Fixes: e1706ea83da0 ("hw/cxl/device: Add a memory device (8.2.8.5)")
> Signed-off-by: Mirae Lim <lovemirae94@gmail.com>
Hi Mirae,

This patch looks good to me. I was able to reproduce the failure and
confirm this patch fixes it with this patch applied on current master
(e2374801a) and kernel = v7.4-rc7 with topo=single cxl-type3 under
pxb-cxl/cxl-rp and tracing enabled for pci_cfg_write via:
	-trace enable=pci_cfg_write,file=$OUT/trace.log

Without the patch, the kernel sets the control register to 0x6 only on
the first boot, which seen in trace.log. The following appears once in the file,
across multiple reboots:

pci_cfg_write cxl-type3 0d:00.0 @0x10c <- 0x6

Where 0x100 is the start of CXL Device DVSEC, so with the control
register offset of 0Ch, the control register is at 0x10c.

With the patch applied, the endpoint2 probe succeeds on reboot because the
kernel sees the Mem_Enable is clear and sets it, so the
trace file has "pci_cfg_write cxl-type3 0d:00.0 @0x10c <- 0x6" multiple
times.

Tested-by: Anisa Su <anisa.su@samsung.com>
Reviewed-by: Anisa Su <anisa.su@samsung.com>

> ---
> 
> Notes:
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
> index 1ff01121f8..82a7a72d6e 100644
> --- a/hw/mem/cxl_type3.c
> +++ b/hw/mem/cxl_type3.c
> @@ -334,6 +334,13 @@ static void ct3d_config_write(PCIDevice *pci_dev, uint32_t addr, uint32_t val,
>   */
>  #define UI64_NULL ~(0ULL)
>  
> +/*
> + * Initial value of the CXL Device DVSEC Control register (CXL r3.1 Section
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
> +     * Restore the guest-writable fields of the CXL Device DVSEC (CXL r3.1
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
> base-commit: fae886567b48c672977acde6b775dd7e2d2121c1
> -- 
> 2.34.1
> 
