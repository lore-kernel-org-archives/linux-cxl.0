Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917895;
	b=QLZ7mq1elkaqV1rp1q1i6+KkH0au2LXqPTw6tigmeeDWp3ZmLsmu1hAp2crxFgEhg6wF
	 T9wg8HilzcbKoNuA02f2uuBzWqXtI3qFFvrtBg1JgGcVI5k7iQLGU6xnruI5Lbwi+pCTF
	 bl8Kxyg0+0FApRd1ZuNYit6edg7szSO5C5w7Dglc0+NkNKiUR9mPtFckrc6S9yj97GCPa
	 Ju+EUwQ9AlfB9oaNiZPT7iO8QQapstzcKKtU1YTM67GmEO+FahPw0oI8fKcd5AUrriSal
	 ZfBBSRoSwlmM3PO7wWfHatPMQ9/i8ksDBFJyKphs9555LRilgySGUQexEtvW8+JdlhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917895;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bIcpizdrM2HRIZZUOmhRBUDrRvhlUMtm83M/a6DBNEQ=;
	b=0zYfrRIEPpX9w7pusJprW/n1bWjnFsUTGODv5joZR05vF1VHNxU9RUENgRvPafZ4OPg6
	 sQWuGhElbzra7K/Pq2KNH70MO7PFrUFWLhg2wemF74lMigU5pgrfpMveP5Ix/QwJy8/FR
	 LCyuh+vHSMsW54TStL+pi3skJ/gmSuFhcz5LycBu/Ugwq93QLymQmTCq3Ras9EUaW4Xyi
	 RTNo7fn1vodltVRSymnHEA8E5Vt4c30UolFhYH8ryQgpMabhdtlkSDNgoelDjeRU6q64N
	 W9i1oXOL/qfLFqsLEtQqoQyYFN4G1IdYBiGzEitaVyUFkWLIbtc2hgnj/cpr9RfajYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b="dnws/2+J";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hk2uMkBb;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F784606A33E
	for <linux-cxl@vger.kernel.org>; Thu, 10 Dec 2026 15:51:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F784606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=dnws/2+J;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hk2uMkBb
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.stl.internal (Postfix) with ESMTP id A49DE7A02CE
	for <linux-cxl@vger.kernel.org>; Thu, 10 Dec 2026 10:51:33 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-09.internal (MEProxy); Thu, 10 Dec 2026 10:51:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796917892;
	 x=1797004292; bh=bIcpizdrM2HRIZZUOmhRBUDrRvhlUMtm83M/a6DBNEQ=; b=
	dnws/2+J7tuk57FZbBw1tV2y40bwMVmdY2VUjtq4Ko30S2Kta9b+FA4SV9UqsTJ1
	nzytldIqn9ec5l/XYRgfq68ygXdlbDnxUWXgpQx93s4tGFFTHal2BaTEWw4ssODt
	zfAMQdF2u5kPkwJ0tS7pq+CzdwQIe51+IBEudJs4Z0bNVRwneEqD7XhGTcmvhRa4
	e9f9k1R30FfWJdTgd9KkkGiW0DGHV+pAWQMUFxDpnZuO7Y3RMe/qSQt0hMSsAx8j
	Vb4ByEr49glKZ9PxFQNBn1SNg2oMtHpYAboKWBVfVUL9ulyxJZLtdi34pwAl6wST
	BS48HXv3KrdFoRbj7E4olw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796917892; x=
	1797004292; bh=bIcpizdrM2HRIZZUOmhRBUDrRvhlUMtm83M/a6DBNEQ=; b=h
	k2uMkBbRD5jU6qZSAluVsCfiL63/TTiGSl4QvEDKKFN4UmOh3p7uImfdbzXvM/YI
	Gek1xC4JmLCpG5779THQMb2yjVmC5/VOn7yCJEncCRQVpgloUvyX/v/NQ47YJyZh
	d1ArCzIiVJSUkB5fxVkwh0Cpai9bivuilWC4U5d+nseC9DzqEpIdKu/wpBz8ckVG
	4sxrCvE39cLZJjnI+lZBmWsHh+uO1iD+Iuaz9dY4MnW5A3sn2s/zibEdTiSLcD83
	MgUqjhu72ikuvnRvz6gB0eDe1FIuChtKnwbYB0nCnOmyxx65KxkIPaU01EgpmYWv
	ZvzDuvzuXN+o++Fl1Xiyg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796917892; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+;
	rt=PGxpbnV4LWN4bEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:djFG0h8vHy7F/TgbrQ11xXhYdDRFF3PMpIkWHPf/dGtw0Fr
	chO/uiJ3yW1q89LZFFrtLSCv4v+olDe1AqkTZGsJhWfsA4Za5S2Jf1O8F5c/mUHN
	jaoe2cduVAfNVrHTGWMc+0pDbb2wswYNYRuK3P1vCwk2Bmmdkdu5zseroSGof/3i
	al21gawdnP3bPMZZoKMQ/Pe4A0oQ8ir9TJVEIb6YoYOKgkAGaI6ryQnaqG6bpHH9
	qp7qCpGhzUtwX8fbFSLbhKQEhZ0Ka6Drg5ryLG+5T0CQXDwt4c+d4AGHoLuj6paQ
	wNgYITVASYRBWuBVs4MvGCfH/sfu5891+CcpIKw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:w8v9dSDc3uKJPPDXZ/tfoLBaVoZltUpjTLKgTt+cVSs=:G1KUcziwGZAN6GiaEAeVxpEbeQZ8V/AoowQBrUBoF5w=;
X-ME-Sender: <xms:hMoaa4PMkJ1yOkUL1IKAU7r6jVPuCPViNfZo20zS_IG5kvsO2m4pKg>
    <xme:hMoaa4_jEcahHskKHZCqT-AWlEXEQYcK-JeNPR8qBDc3uFyWqDYkIgQFCXVfm2if5
    uhnjvVmcfpO1sZNyZ3GcGuf1D-qiwfrfnpOhlLa0Lm89tgFlGnJZ2c>
X-ME-Received: <xmr:hMoaa17sIlqsmo47rgx1KqxWyG_IT7EQdQxcIpA-91Eh_Vu9NpqbbTcvYVQ24g>
X-ME-Proxy-Cause: dmFkZTFdSKnukNXkmYu8t8Aq8TUl3l7dSnz75lRscdiLKumLAdVj2bM+sRAS88VtVTGd1I
    Kn+GP9GczPQU+2cR0pqatbj9m0za+YVlZYYzqEfl5Mhqn49D4TizoaeQyiRN4JoWxY8KXY
    yf+aXLP9s4oG9IOlkRRhYAD9DEGvtR/vpXby2qDIVpjVK0KkFj9H2giUhMBP7tZz+N+0Iq
    cWmj1fvHIj0PBz//irble94iNxJXKuIaALcx8pOTi70NqQnykVsWzqG/+r0O2qk+VOQi2c
    laHIXZ7XyLbYx0oLUpiHm2Z7ME8IAORR0t2yMN1l4YNUVMTJKIAvvzZtEQIGMSW3zsBirR
    pV3ignG25kzRzA3vSjeFIo4lLAb1drD/m5cBStgEMn5G/T7ZwMCsBAwyrXe/ZM5+b3J8tv
    nc2VZG1sUmxa+KNOUI0hnGMPTYbI+hVKePPaWm7WYdKcf6UC0B9v7+sWceI0iHwcvdWQYF
    tSLpDn2mX/YR3HwQuflSq1QwRV9Cl3uyub4EtSsrZtYYfMafrYIbb8s8mlnYFjqBWf2ZUO
    S+11fzFtVJ0V2JzXJJOICZdLsXxJq4ZBdUSc8cmwJ2wpXkkQpGxYn5mlNpPQbybzLVgrfY
    ZH4/rOwfZtY27wdQ0/Lh1/lP0MmS56KoRJ0ipBJNr+L7vvu6QFIrMw1/1GsA
X-ME-Proxy: <xmx:hMoaa-4VmwxBBhS9SaqYULwXW8RyevYfPNmqoINEtrDJJf5KDtJtSg>
    <xmx:hMoaa-p659FD5-z5uKNh3b9b68av3ZLto7vNed7ZIZETenQ1mUvHpw>
    <xmx:hMoaa_NxacY6d4Gmau-y0NgMo5S6yyfEgNhkVZYilZh2p7hFrNiW4g>
    <xmx:hMoaa22rZ4QA6kAigq8i8-qtCG1LLhqY5xsvm4TkeqcBNv-QBzRkRA>
    <xmx:hMoaawDn_Ss70TVhiCNwuW0KCRtC0uZ5fF1gocqcrsfDWTD9lAw8TWh->
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 10:51:31 -0500 (EST)
Date: Thu, 10 Dec 2026 08:51:30 -0700
From: Alex Williamson <alex@shazbot.org>
To: Manish Honap <mhonap@nvidia.com>
Cc: Richard Cheng <icheng@nvidia.com>, Ankit Agrawal <ankita@nvidia.com>,
 "satyanarayana.k.v.p@intel.com" <satyanarayana.k.v.p@intel.com>,
 Krishnakant Jaju <kjaju@nvidia.com>, "kvm@vger.kernel.org"
 <kvm@vger.kernel.org>, "linux-cxl@vger.kernel.org"
 <linux-cxl@vger.kernel.org>, alex@shazbot.org
Subject: Re: [PATCH v2 2/2] vfio/pci: Make the CXL DVSECs read-only
Message-ID: <20261210085130.70ea639c@shazbot.org>
In-Reply-To: <IA1PR12MB9030874C67FD0697B768F8C5BD542@IA1PR12MB9030.namprd12.prod.outlook.com>
References: <20261206123637.1726947-1-mhonap@nvidia.com>
	<20261206123637.1726947-3-mhonap@nvidia.com>
	<axka5ROm-WPxLe2x@MWDK4CY14F>
	<IA1PR12MB9030874C67FD0697B768F8C5BD542@IA1PR12MB9030.namprd12.prod.outlook.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 10 Dec 2026 14:11:50 +0000
Manish Honap <mhonap@nvidia.com> wrote:

> > -----Original Message-----
> > From: Richard Cheng <icheng@nvidia.com>
> > Sent: Wednesday, December 9, 2026 2:47 PM
> > To: Manish Honap <mhonap@nvidia.com>
> > Cc: alex@shazbot.org; Ankit Agrawal <ankita@nvidia.com>;
> > satyanarayana.k.v.p@intel.com; Krishnakant Jaju <kjaju@nvidia.com>;
> > kvm@vger.kernel.org; linux-cxl@vger.kernel.org
> > Subject: Re: [PATCH v2 2/2] vfio/pci: Make the CXL DVSECs read-only
> > 
> > On Sun, Dec 06, 2026 at 06:06:37PM +0800, mhonap@nvidia.com wrote:  
> > > From: Manish Honap <mhonap@nvidia.com>
> > >
> > > Since commit 6467d0740a2b ("vfio/pci: Add DVSEC PCI Extended Config
> > > Capability to user visible list."), user writes to every DVSEC reach
> > > the device. Every CXL device has the PCIe DVSEC for CXL Devices (CXL
> > > r4.0 Table 8-2), whether it supports CXL.cache, CXL.mem or both.
> > >
> > > In it the user can:
> > > - clear Cache_Enable or Mem_Enable (sec 8.1.3.2),
> > > - start a CXL Reset
> > > - cache write back and invalidation the host does not know about
> > >   (sec 8.1.3.4)
> > > - set CONFIG_LOCK, which only a Conventional Reset clears (sec
> > > 8.1.3.6)
> > > - optional Test Capability DVSEC has writable fields too (sec 14.16.1)
> > >
> > > vfio-pci gives the user no CXL.cache or CXL.mem resources. Drop writes
> > > to every DVSEC with the CXL vendor ID in the DVSEC writefn. Map at
> > > least up to the vendor ID of a DVSEC that reports a shorter length, so
> > > that the vendor ID is in vconfig. Reads still return the device values.
> > >
> > > Fixes: 6467d0740a2b ("vfio/pci: Add DVSEC PCI Extended Config
> > > Capability to user visible list.")
> > > Cc: Ankit Agrawal <ankita@nvidia.com>
> > > Signed-off-by: Manish Honap <mhonap@nvidia.com>
> > > ---
> > >  drivers/vfio/pci/vfio_pci_config.c | 24 +++++++++++++++++++++++-
> > >  1 file changed, 23 insertions(+), 1 deletion(-)
> > >
> > > diff --git a/drivers/vfio/pci/vfio_pci_config.c
> > > b/drivers/vfio/pci/vfio_pci_config.c
> > > index 7eb174b6d5fc..44494b33ebab 100644
> > > --- a/drivers/vfio/pci/vfio_pci_config.c
> > > +++ b/drivers/vfio/pci/vfio_pci_config.c
> > > @@ -283,6 +283,24 @@ static int vfio_raw_config_write(struct  
> > vfio_pci_core_device *vdev, int pos,  
> > >  	return count;
> > >  }
> > >
> > > +static int vfio_dvsec_config_write(struct vfio_pci_core_device *vdev, int  
> > pos,  
> > > +				   int count, struct perm_bits *perm,
> > > +				   int offset, __le32 val)
> > > +{
> > > +	int start = pos - offset;
> > > +
> > > +	/*
> > > +	 * Writes to CXL DVSECs can disable CXL.mem or CXL.cache, start a CXL
> > > +	 * Reset or set CONFIG_LOCK (CXL r4.0 sec 8.1.3); vfio-pci does not
> > > +	 * track this.
> > > +	 */
> > > +	if (le16_to_cpu(*(__le16 *)&vdev->vconfig[start +  
> > PCI_DVSEC_HEADER1]) ==  
> > > +	    PCI_VENDOR_ID_CXL)
> > > +		return count;
> > > +
> > > +	return vfio_raw_config_write(vdev, pos, count, perm, offset, val); }
> > > +
> > >  static int vfio_raw_config_read(struct vfio_pci_core_device *vdev, int pos,
> > >  				int count, struct perm_bits *perm,
> > >  				int offset, __le32 *val)
> > > @@ -1121,7 +1139,7 @@ int __init vfio_pci_init_perm_bits(void)
> > >  	ret |=  
> > init_pci_ext_cap_err_perm(&ecap_perms[PCI_EXT_CAP_ID_ERR]);  
> > >  	ret |=  
> > init_pci_ext_cap_pwr_perm(&ecap_perms[PCI_EXT_CAP_ID_PWR]);  
> > >  	ecap_perms[PCI_EXT_CAP_ID_VNDR].writefn = vfio_raw_config_write;
> > > -	ecap_perms[PCI_EXT_CAP_ID_DVSEC].writefn =  
> > vfio_raw_config_write;  
> > > +	ecap_perms[PCI_EXT_CAP_ID_DVSEC].writefn =  
> > vfio_dvsec_config_write;  
> > >
> > >  	if (ret)
> > >  		vfio_pci_uninit_perm_bits();
> > > @@ -1709,6 +1727,10 @@ static int vfio_ecap_init(struct
> > > vfio_pci_core_device *vdev)
> > >
> > >  		len = max(len, PCI_CAP_SIZEOF);
> > >
> > > +		/* vfio_dvsec_config_write() reads the vendor ID from vconfig  
> > */  
> > > +		if ((u8)ecap == PCI_EXT_CAP_ID_DVSEC)
> > > +			len = max(len, PCI_DVSEC_HEADER1 + 2);
> > > +
> > >  		for (i = 0; i < len; i++) {
> > >  			if (likely(map[epos + i] == PCI_CAP_ID_INVALID))
> > >  				continue;
> > > --
> > > 2.53.0
> > >
> > >  
> > 
> > No objection to this, just wonder if silently drop is what we expect ?
> > If the write operation is explicitly raise shouldn't it get warning message ?  
> 
> I would like to keep it silent. vfio-pci drops writes to read-only and
> virtualized config bits without a message in other parts of the vfio code.
> 
> Also, I think, adding a log in this path will require a rate-limit. If there is no
> issue from Alex, I think we can add a pci_info_once() in writefn.

As you note, we don't currently log every dropped write and any logging
would require rate limiting since they're otherwise governed by the
user.  Once we rate limit the logging, we lose much of the diagnostic
that the logging would have provided.

I'm also inclined to leave this silent.  Thanks,

Alex
