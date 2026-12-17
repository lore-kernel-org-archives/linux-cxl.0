Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548785;
	b=RUqJzhA1jjg4nyjE1m1T8kDHSQw9sZUqZDdwmeGYEu9Z/NtqiWcXolgNZMdWIWmbzKh0
	 mF3JL4s6M1CKV6w1K7NYGs4g4GO0cNIvBqQSRn0Hc5/YA9ow5qH+/j3Y6mN3dWTZjkC9Y
	 dRhq6oPLb/2l9ZRzYuoYmGAuGDFZVbys4ePoFiBMdcXkn0mNm+FtoUJrhJCWbyx416b4c
	 X/VFCyKQ4nkehyhvreXfABYu5eJLKuJrzcmuJ07lUTu7Xid1p6faIJYYDU/eHZpZn8Xi4
	 eHpyQZd7gBkmXlJ56halqt9BeCigxGCSQlrKSM4vF7uBtF57I2TO+vWKs4p0UgaAmpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FAUJTHSW6zYgDTtw6Y0j9e4YUs46WsSKdYZTrf3Gv/w=;
	b=JbXyC6LmEFTub9r43SGNhr5241mSpXQ131dk7JEXDlfGWfe7IfQEc3qBtTg6fMEz9j9p
	 ZGOBGIO9bm5HQSRXZ95fIDJVG2LRb001AMHyx7AkEB9uN5LiLPFzK6y1I8w0C+XwzUHsr
	 ZyzVyix/xDwqmXest7NI0O954/whNcN//wVN9p1/VXwvVdiMPA/69deLbfm5WtlcQlFBa
	 FvE7QM3gw1AlS5ObPRVpkvScClbRK1lzDR/YZDBh9FU1W2faLiZ5pmpyHm1yjJiZZWFyJ
	 4iq4cW0Uwen7BU4Yetxo1T/91jvNAu4bvjwnPBGPAxU0czSCcFyqrwY/s75cM3n3bwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=udvudCzM;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81130606A323
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 23:06:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81130606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=udvudCzM
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386d1859e1cso67552eec.0
        for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 15:06:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797548784; x=1798153584; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FAUJTHSW6zYgDTtw6Y0j9e4YUs46WsSKdYZTrf3Gv/w=;
        b=udvudCzMRvfWpUNI3ByFaQFhvLTXtdQnKLhkpP184fCiePnRaf3NTJuBjHSy13AR2+
         EOgZKGOP7YXl7qn8ldHwsQs2W0RBjq+YG3j+HiML6jZhWHzwMnenpJwPhSEF1VW321G+
         P03LCZ+3AsDZeU8dop3wV/G+j9MjvGAk/jeDmqV3HS2EVAJvsXihyphLuDaAurU4Bnhd
         X+7co8mJuYb7Zb7bW2YNSlbMYag6KzJFvDEHP/zjYWr4uo8XcKg/FR8KEVP2/OJNqsjh
         QHmEH4/WvIzzFr1GuQXiRZA+KN/DHtL/+4i0c9OhmqwRBGREO+8ygJEj+lgeIXxaw+f2
         0hZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548784; x=1798153584;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FAUJTHSW6zYgDTtw6Y0j9e4YUs46WsSKdYZTrf3Gv/w=;
        b=VVvUBjo1Fg0480Vjke4hEzyvB4XJNT0uARm35/P6zoL337/HRNmYezmza3LsFucw24
         6iyYe9z3gpQ0xMoUXBPRxI6Chm1eR2KDyodaeEex4eYAPSTR53uY+iNlXS1xa+OuwDGI
         s33mOlwN5y70kCCeL/oKUReE+YK1eBkyHztlz9U7eJD24kCwXpoYv6Bv6UZtNaBcRV80
         V5i3l+enI+3Z6ASZeh/0ahXkwjLbtRE07XzTH3Wqmais+9QS2PntZc+9hIWWa8PXEnkI
         kokj9Acqa8SnhSFLaa/BkEibBX5HmeDOrFesj+VUvDbb+FcClQ4wzq5CwKFWwphV23r7
         lhBQ==
X-Forwarded-Encrypted: i=1; AL+hErFUsXY8I7K1wsjYyIp8QokORdLKdjm/s9Y1L9T0RPhT6qhmAuNvBbV7UN90zwqCCj0KQlGBDOcicps=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBDgRFqSmn8fj27fRh+N+qLFFavHuNB4OGwqGWgRROxi2bFLhv
	AIhoApfOYNCtkeMt8A1OZ/1DeL8DL9IyuAylShzD707bXwMEOWq8xbBr
X-Gm-Gg: AZFdTZcAaIeZfLJ/op/HHuMY/n8PONPCv6LAaTQlaX9hbeJMENygDcXQzXywXz2PuSX
	rP3kWX2mgdYEhjs8b/a74K4YdADvdhXWJub2F2y0K7zujmzyGH+vChTUyC+1bERmnimWv7XIDV4
	MN0xZxD5TLzowpfseahmSdLF+5DvKAhmzNVumqg0CmQgmNQbTQWnbGYwSA4MjEli2du8dFYfEVq
	fUxbIJWKAm6hOnhu0ViOY1c6ispW3RudO4tsdjOTHlSxFq/LyBe6VhUD639Zk3nZynkXfenDA4+
	+k02lp6ekKs2XCgebr09/DNBADRLpiTishQ9EGZPpfnAZd9Lcabad9QqcTatWZzyLYV0pvb15td
	8CZXV5CD14WGQ3GCKr/33/5CFxBM15d1uXfyPmuyAkvJr06JK8qdMQa88TQULelLbQQkp8BO1UD
	6poB7OHjzzYW+07qPczBMUdFzbF5+gL1cBS6vVPwcKHDHU7UX32jqQWddfoF8Il3y721AMV3+Dk
	GIuW7CY92DMP40jlNp3JzGnS/n0Q7fBdbzloZ54o8xKqYR2ivGQtkfa+zDez1oiRLVDGDuzSyAb
	gOnpkNBawT08aiWRa5wRaLt7ONpo+nf0msl0Ej1ktG2SFmKWeuCBaY9IgFBvxUA5wr6ZWFLknjK
	5k9Bx5aRzTpvK46LwyjlzpnX3TQ==
X-Received: by 2002:a05:7300:ca7:b0:36a:2f6c:490e with SMTP id 5a478bee46e88-38a658d8b38mr7251563eec.6.1797548784316;
        Thu, 17 Dec 2026 15:06:24 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm16773896eec.2.2026.12.17.15.06.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 15:06:23 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Fri, 18 Dec 2026 08:09:28 +0900
To: Anisa Su <anisa.su887@gmail.com>
Cc: Mirae Lim <lovemirae94@gmail.com>, qemu-devel@nongnu.org,
	jic23@kernel.org, linux-cxl@vger.kernel.org, junjie.cao@linux.dev
Subject: Re: [PATCH] hw/cxl: reset the CXL Device DVSEC on Conventional Reset
Message-ID: <ayRrqEt4mRTuJzoN@cxlqual>
References: <20261201115128.597068-1-lovemirae94@gmail.com>
 <ayRqwlgNaIpQZ-dX@cxlqual>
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
In-Reply-To: <ayRqwlgNaIpQZ-dX@cxlqual>

On Fri, Dec 18, 2026 at 08:05:38AM +0900, Anisa Su wrote:
> On Tue, Dec 01, 2026 at 08:51:28PM +0900, Mirae Lim wrote:
> > The guest-writable fields of the CXL Device DVSEC (CXL r3.1 Section
> > 8.1.3) keep the values written by the previous guest across a system
> > reset or Secondary Bus Reset.
> > 
> > Linux writes only Mem_Enable in the DVSEC Control register.  On the
> > first boot Mem_Enable is 0, so Linux enables HDM decoding and sets
> > Mem_Enable to 1.  After a reboot Mem_Enable is still 1, so Linux takes
> > the device to be already configured through the DVSEC Range registers
> > and checks that those ranges fall inside a CFMWS.  Range Base is 0,
> > which is outside every CFMWS, and the endpoint fails to probe:
> > 
> >   cxl_pci 0000:0d:00.0: Range register decodes outside platform defined CXL ranges.
> >   cxl_mem mem0: endpoint2 failed probe
> > 
> > Restore Control to its initial value in ct3d_reset_hold(), which
> > clears Mem_Enable.  Control2, Lock and the Range 1/2 Base registers
> > are also guest-writable (cxl_component_create_dvsec() gives them a
> > write mask), so reset them to 0 along with it.  The DVSEC location
> > comes from the range recorded when the DVSEC was created
> > (cxl_cstate.dvsecs[PCIE_CXL_DEVICE_DVSEC]) and the field offsets from
> > CXLDVSECDevice, so nothing depends on the current config space layout.
> > Only these fields are written; the DVSEC header and the capability
> > chain are left intact.  Rebuilding the DVSEC instead, as Li Zhijian's
> > 2024 patch for this problem did, rewrites the extended capability next
> > pointer and drops the CDAT DOE capability that follows it.
> > 
> > The initial Control value is shared with build_dvsecs() through
> > CXL_DEVICE_DVSEC_CTRL_RESET.
> > 
> > Lock is RWO (CXL r3.1 Table 8-1) and is cleared upon a Conventional
> > Reset (Section 8.1.3.6), so the reset runs after the RESET_TYPE_WAKEUP
> > early return.
> > 
> > Fixes: e1706ea83da0 ("hw/cxl/device: Add a memory device (8.2.8.5)")
> > Signed-off-by: Mirae Lim <lovemirae94@gmail.com>
> Hi Mirae,
> 
> This patch looks good to me. I was able to reproduce the failure and
> confirm this patch fixes it with this patch applied on current master
> (e2374801a) and kernel = v7.4-rc7 with topo=single cxl-type3 under
> pxb-cxl/cxl-rp and tracing enabled for pci_cfg_write via:
> 	-trace enable=pci_cfg_write,file=$OUT/trace.log
> 
> Without the patch, the kernel sets the control register to 0x6 only on
> the first boot, which seen in trace.log. The following appears once in the file,
> across multiple reboots:
> 
> pci_cfg_write cxl-type3 0d:00.0 @0x10c <- 0x6
> 
> Where 0x100 is the start of CXL Device DVSEC, so with the control
> register offset of 0Ch, the control register is at 0x10c.
> 
> With the patch applied, the endpoint2 probe succeeds on reboot because the
> kernel sees the Mem_Enable is clear and sets it, so the
> trace file has "pci_cfg_write cxl-type3 0d:00.0 @0x10c <- 0x6" multiple
> times.
> 
> Tested-by: Anisa Su <anisa.su@samsung.com>
> Reviewed-by: Anisa Su <anisa.su@samsung.com>
> 
Oh one thing I forgot: I think it's preferred to use the latest released
spec for the references (r4.0). I think the section and table numbers
haven't changed, so you should just be able to find/replace r3.1 with
r4.0

- Anisa
> > ---
> > 
> > Notes:
> >     Earlier attempt by Li Zhijian (2024).  v2 was dropped from the CXL tree
> >     because it broke the CDAT DOE:
> >       v1: https://www.mail-archive.com/qemu-devel@nongnu.org/msg1034316.html
> >       v2: https://www.mail-archive.com/qemu-devel@nongnu.org/msg1035281.html
> >       dropped from tree: https://www.mail-archive.com/qemu-devel@nongnu.org/msg1059233.html
> >     
> >     Testing:
> >     - Reproduced the endpoint2 probe failure on v11.2.0-rc2 without this
> >       patch.
> >     - With this patch, 3 guest reboots and a system_reset all pass.
> >     - Checked the five reset fields directly with setpci.
> >     - Also checked with sn= set, where the CXL Device DVSEC is at 0x10c.
> >     - Setting Secondary Bus Reset in the root port's Bridge Control
> >       register restores the five fields as well.
> >     - cxl-test passes.
> >     
> >     Not covered:
> >     - Root port, USP and DSP DVSECs are not handled.
> >     - RWL behaviour (fields becoming read-only once Lock is set) is not
> >       implemented.
> > 
> >  hw/mem/cxl_type3.c | 30 +++++++++++++++++++++++++++++-
> >  1 file changed, 29 insertions(+), 1 deletion(-)
> > 
> > diff --git a/hw/mem/cxl_type3.c b/hw/mem/cxl_type3.c
> > index 1ff01121f8..82a7a72d6e 100644
> > --- a/hw/mem/cxl_type3.c
> > +++ b/hw/mem/cxl_type3.c
> > @@ -334,6 +334,13 @@ static void ct3d_config_write(PCIDevice *pci_dev, uint32_t addr, uint32_t val,
> >   */
> >  #define UI64_NULL ~(0ULL)
> >  
> > +/*
> > + * Initial value of the CXL Device DVSEC Control register (CXL r3.1 Section
> > + * 8.1.3.2), used both when the DVSEC is built and when it is reset.
> > + * Only IO_Enable is set.
> > + */
> > +#define CXL_DEVICE_DVSEC_CTRL_RESET 0x2
> > +
> >  static void build_dvsecs(CXLType3Dev *ct3d)
> >  {
> >      CXLComponentState *cxl_cstate = &ct3d->cxl_cstate;
> > @@ -371,7 +378,7 @@ static void build_dvsecs(CXLType3Dev *ct3d)
> >  
> >      dvsec = (uint8_t *)&(CXLDVSECDevice){
> >          .cap = 0x1e,
> > -        .ctrl = 0x2,
> > +        .ctrl = CXL_DEVICE_DVSEC_CTRL_RESET,
> >          .status2 = 0x2,
> >          .range1_size_hi = range1_size_hi,
> >          .range1_size_lo = range1_size_lo,
> > @@ -1343,6 +1350,7 @@ static void ct3d_reset_hold(Object *obj, ResetType type)
> >      CXLType3Class *cvc = CXL_TYPE3_GET_CLASS(obj);
> >      uint32_t *reg_state = ct3d->cxl_cstate.crb.cache_mem_registers;
> >      uint32_t *write_msk = ct3d->cxl_cstate.crb.cache_mem_regs_write_mask;
> > +    uint8_t *dvsec;
> >  
> >      if (cvc->parent_phases.hold) {
> >          cvc->parent_phases.hold(obj, type);
> > @@ -1382,6 +1390,26 @@ static void ct3d_reset_hold(Object *obj, ResetType type)
> >          return;
> >      }
> >  
> > +    /*
> > +     * Restore the guest-writable fields of the CXL Device DVSEC (CXL r3.1
> > +     * Section 8.1.3) to their initial values, so that a guest booting after
> > +     * the reset does not find the Control, Lock and Range Base values left
> > +     * by the previous one.  Lock is RWO and must only be cleared by a
> > +     * Conventional Reset, hence this placement after the wakeup check.
> > +     * The header, Capability, Status and Range Size fields are read-only
> > +     * or device-defined and are left as they are.
> > +     */
> > +    dvsec = PCI_DEVICE(obj)->config +
> > +            range_lob(&ct3d->cxl_cstate.dvsecs[PCIE_CXL_DEVICE_DVSEC]);
> > +    pci_set_word(dvsec + offsetof(CXLDVSECDevice, ctrl),
> > +                 CXL_DEVICE_DVSEC_CTRL_RESET);
> > +    pci_set_word(dvsec + offsetof(CXLDVSECDevice, ctrl2), 0);
> > +    pci_set_word(dvsec + offsetof(CXLDVSECDevice, lock), 0);
> > +    pci_set_long(dvsec + offsetof(CXLDVSECDevice, range1_base_hi), 0);
> > +    pci_set_long(dvsec + offsetof(CXLDVSECDevice, range1_base_lo), 0);
> > +    pci_set_long(dvsec + offsetof(CXLDVSECDevice, range2_base_hi), 0);
> > +    pci_set_long(dvsec + offsetof(CXLDVSECDevice, range2_base_lo), 0);
> > +
> >      cxl_discard_all_event_records(&ct3d->cxl_dstate);
> >      for (int i = 0; i < CXL_EVENT_TYPE_MAX; i++) {
> >          ct3d->cxl_dstate.event_logs[i].irq_enabled = false;
> > 
> > base-commit: fae886567b48c672977acde6b775dd7e2d2121c1
> > -- 
> > 2.34.1
> > 
