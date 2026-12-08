Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768572;
	b=nQzJ+ayl9Bq4BwFGQGjrwzSI2jKYm7HtltMSt/VLEowqTwaFQ3g+yj8l86pMriSS9fB2
	 rX1lS0eGL1vNCh0+A9ePU2lq3xR+ZxuVTU1x9ANlsxdtvQBBX6jxxkUNYaJuKO0nNVjW/
	 SvK+Ho3e5T0ihQd8tQ94AFe8d1JLDH9fZ2d1nJkaPWQEeEq/c4vIWkGKK0dDhyrbFUoga
	 GPXKeh7zBEb3DzdycaiDISdfvgfVqxRuUC2kl6xBuKUu/Q5EzP8CoxVzTNyiwHvSD8X2w
	 4Ks1oF3WUEzT1rFbgjcGlUuNNC4pZnI9PVmTF+xknSYpN7nCAxDXJvFi0bRUDsO3/EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768572;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Vu+DSym93sYWfc9ZZOuM9bmy3AZ5qlNB0GpGkgTZeOM=;
	b=M5AI3uwxwhcKQmPLbb4uO5Ye25YlQZ18dz4JhCXNsMT6zmVSGaPyAR20fcznnH+GuPr6
	 eQsfvOo858cHTV2MWLxlV+TRtuuunMrIYFgg2dpGy/h2LFE2hZy0bWXkyyBaEHphc835C
	 srT3QQlV7y4pcbD1ViyOHVKT29G4g3sHM/CY5xP8nEjANz1wEZn3mVzVzWzZe9I3UIWgq
	 QV8cHpWnd97HxjN/o8YUlnuycgHPB0o2S6YT0w6v+odSmu0gmGY96uzsGV5rIwqDsT5gI
	 Y7Bl81Gh8KRuZSGebpzUfPBzSKja7LNEs7RSNuol7L/5q6mKy6/NLJJfN+ktDGF/qVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=VX9CHyj2;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TMaiaJNF;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E082D60A2611
	for <linux-cxl@vger.kernel.org>; Tue,  8 Dec 2026 22:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E082D60A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=VX9CHyj2;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TMaiaJNF
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfout.stl.internal (Postfix) with ESMTP id 710A31D0023D
	for <linux-cxl@vger.kernel.org>; Tue,  8 Dec 2026 17:22:51 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Tue, 08 Dec 2026 17:22:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796768570;
	 x=1796854970; bh=Vu+DSym93sYWfc9ZZOuM9bmy3AZ5qlNB0GpGkgTZeOM=; b=
	VX9CHyj27KOqC3jBbCTNFA+DtktWmSDFZAZ49hlAO/6vDIi2Xk24OmtJ4UNuGd26
	2RL3qZi6Q1YikFqFDlxshNULf3ly8o/Qop3clhTRL4rgGPeNqThycmjycaKEMQV6
	RHg/O/A8F0YnDA7utCvaIKR7JD1Z4puJy5dprC5zo4QFIIoSKIL+T+enE2u7Db91
	fmOpQQf36F0IqRXrTksNOFMi1Oeso1XjRsShn4/d0vh3M/iSchqUqajH87kYnOgR
	a8+AP4yAUZvuqD77bn9Sm/5x6TZZnvhwbnTaSDmD7Hmzt+oGJAsKuCkKtj6R9ChB
	8pc3HN0hvLK1sxqKy7xGUw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796768570; x=
	1796854970; bh=Vu+DSym93sYWfc9ZZOuM9bmy3AZ5qlNB0GpGkgTZeOM=; b=T
	MaiaJNFatcw8+FNisjyBKKa5L5fZYFCm+Xtywj4AAyrNIs7gLLrInbAz/csI1bhB
	R36e/8TKdib/IESeGhah1JM60T2+eNPIfvi8XM2vSJ/XwN/JJ74fEZmTDaN1QYYr
	JXtbJ4m7HGNqTZbrcpbYq54nTmnz2ooVF8WHlg5oo71O4RNL1MzitR/OJI++2xPZ
	XdQOSAHFsCG9mnSFK4vkmAx6rGQqGiEo4ab8x9az26pDjg6DLKZmS0Jd/aQaHSX4
	Cg+uXLOau7OyboE1pspIATanQGVAL/aOTlPZdfmOI2Nhx/2+C79DHNlvL6alTu6+
	OPE0d+zC9arvKqOZ9kmqg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796768570; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+;
	rt=PGxpbnV4LWN4bEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Yk5UcPrcb1bL534x2ybQg7EcZTDki7BH1Q/422UajH/QEtS
	bLhdkItxzggJ8W/QM8MMvFBE09uAxdEQGbY9nTmlDd5RP07ewN1lrrD0/zejMPMA
	VPY2qjJ0Mq+HNRFLVfWiLSkWcy0I1Z8pIg+M9i9ScIG/NafcK1w0TzJXAuNAQ0yu
	ClLgjL33Xd+N+Vp/LPFwUcy/+l09tJtD8iR5Qh4b0gQpXj5nkiPT08f8wrTFaZya
	Hj7ddrPqU0XwJXNGzZ/lSWUCJEKmNwzd6jn5uSZYw53vHhoJm/wM594ffv3i99is
	1t9jUGfLN037CDJilNlnMuIeDKP0Tc+BMfT4wJQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:anyZr1LhxXaaQnNo1qRzUuBy/MmD4PsiUauLocaOhUM=:iDiuPUMoKjGgdV/1xEHjFHYUJ1qfrlhyEu1dYw9I/qE=;
X-ME-Sender: <xms:OoMYa9jFKvVIzYApmAHOEjBM2dxxBjznZIkxaD2WXVlp7exRFLRzQg>
    <xme:OoMYayu7xRKjSEMUTUleIli1YPDt6be7XdOz6t_2LuO94_1W644hZtq35jKZPrJM3
    ZSirfQ5nrMsUKZu4PSRGyosiPJiFDWfJMeCPXtDsD8xWSBGKW2N2mo>
X-ME-Received: <xmr:OoMYa7QnssGSeY_9L2xjvoMx8Ic6y1UsftZ81bAua6AOvEBx0rxqvaZUAXKCow>
X-ME-Proxy-Cause: dmFkZTFK3UNM7o/E0gFq4uriUndCwv23c8qTcuHCPgHGK0a8dVCeHAuOyEZ0CRv+jRaL34
    O/ghVaeT9nzMXaohRho1/vATq9k3uhp6TElJ7cBoyuZxCf2BZnhQ5QlhOocLhqbyWzSBb1
    X8SPF5yuZ2jjFQHYigaDapX2ZinZF/kLBLrP+x7cE/TQ33C+eEpSl8kGLVJlmOKz3iSMFp
    Xl+dDDTO8lATyDPS4RizhduDOz1Pz7bb2gIovSYqYeH3ULTktrKIkHLzVmbkcButj8ssdK
    GUZBvclTdQbhASEdWDfgShU7tHme2ci64svYuOvpYpk9KVEEvES78EIH8qWVDXtS/w3qNJ
    x24sleEfMt2zf2K2vPEDnUHfNqYOorCWeR4ca5L4paPn85jE2Nvpu4VsaYFB5can2rLjWn
    Xxxwm0bhWUKONfCbu8Gf2qjT3T+E0oRmpeaDY251aliBMQsIYfsl4nSJiyta9dEWPIR1ZW
    gUjC4nEM9z+PPYNtzBl4f0+7+umB1NNxp33CSkm62447gpTyCv38yzeGfbPw1qKw5yRAEe
    ORL3V/baJjI0i/AeTZaEDrT2OUU+ae3//yvg5/v+5oPRtxq6s0FIRnwTnnEtpky4pdaSu5
    iO/lApBUCj64PdJ615AlqpxY+iB23FjFpA0SgNBvSuRTfr1ejA9aIUNJ/ZGA
X-ME-Proxy: <xmx:OoMYa23_w4zIeI1MWYG3PKHjou3gqFkfAr5ataVEXBSk9pbP3IvXOA>
    <xmx:OoMYawsLRnk9uNPtz1hSmjsQV5v6pBlrX1cGin-CMb3CUMrKdrrPSA>
    <xmx:OoMYa8iQS9fwHQPQF42DVc9XDtjCrRBTt4geKakHVNjV_IYSwnJP5Q>
    <xmx:OoMYax8TLQuZKY0C_tqp2HicQlEalUxv7DMT9cXS1x1ua6QP-aZRfA>
    <xmx:OoMYa_lYWiovK-rbCdTDnpm-8T4VGRtJb9AF2JBbaG6vPH3KVKaXyR86>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 17:22:49 -0500 (EST)
Date: Tue, 8 Dec 2026 15:22:48 -0700
From: Alex Williamson <alex@shazbot.org>
To: <mhonap@nvidia.com>
Cc: <ankita@nvidia.com>, <satyanarayana.k.v.p@intel.com>,
 <kjaju@nvidia.com>, <kvm@vger.kernel.org>, <linux-cxl@vger.kernel.org>,
 alex@shazbot.org
Subject: Re: [PATCH v2 1/2] vfio/pci: Find the start of abutting
 capabilities with the same ID
Message-ID: <20261208152248.6b148970@shazbot.org>
In-Reply-To: <20261206123637.1726947-2-mhonap@nvidia.com>
References: <20261206123637.1726947-1-mhonap@nvidia.com>
	<20261206123637.1726947-2-mhonap@nvidia.com>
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

On Sun, 6 Dec 2026 18:06:36 +0530
<mhonap@nvidia.com> wrote:

> From: Manish Honap <mhonap@nvidia.com>
> 
> vfio_find_cap_start() walks back through pci_config_map while the bytes
> hold the same capability ID. For two capabilities with the same ID back
> to back, such as two DVSECs or two Vendor-Specific capabilities
> (PCI_CAP_ID_VNDR), it returns the start of the first one for an offset
> in the second. The header of the second one is then at a non-zero
> offset, and vfio_direct_config_read() returns its ID and Next pointer
> from the device instead of vconfig. The user leaves the virtualized
> capability chain there and follows the physical one, which includes the
> capabilities vfio hides.
> 
> Take the start from the capability chains in vconfig, which skip hidden
> capabilities as pci_config_map does. Map at least a full header for a
> capability that reports a shorter length, so that the chain in vconfig
> is complete.
> 
> Fixes: 89e1f7d4c66d ("vfio: Add PCI device driver")
> Signed-off-by: Manish Honap <mhonap@nvidia.com>
> ---
>  drivers/vfio/pci/vfio_pci_config.c | 48 +++++++++++++++++++++++-------
>  1 file changed, 37 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/vfio/pci/vfio_pci_config.c b/drivers/vfio/pci/vfio_pci_config.c
> index 9914f3ac69ae..7eb174b6d5fc 100644
> --- a/drivers/vfio/pci/vfio_pci_config.c
> +++ b/drivers/vfio/pci/vfio_pci_config.c
> @@ -1129,21 +1129,42 @@ int __init vfio_pci_init_perm_bits(void)
>  	return ret;
>  }
>  
> +/* Abutting capabilities with the same ID cannot be told apart in the map */
>  static int vfio_find_cap_start(struct vfio_pci_core_device *vdev, int pos)
>  {
> -	u8 cap;
> -	int base = (pos >= PCI_CFG_SPACE_SIZE) ? PCI_CFG_SPACE_SIZE :
> -						 PCI_STD_HEADER_SIZEOF;
> -	cap = vdev->pci_config_map[pos];
> +	int loops = (PCI_CFG_SPACE_SIZE - PCI_STD_HEADER_SIZEOF) / PCI_CAP_SIZEOF;
> +	u8 *map = vdev->pci_config_map;
> +	u8 cpos = vdev->vconfig[PCI_CAPABILITY_LIST];
> +	int start = 0;
>  
> -	if (cap == PCI_CAP_ID_BASIC)
> -		return 0;
> +	WARN_ON_ONCE(map[pos] >= PCI_CAP_ID_INVALID_VIRT);
> +
> +	while (cpos && loops--) {
> +		if (cpos <= pos && cpos > start && map[cpos] == map[pos])
> +			start = cpos;
> +		cpos = vdev->vconfig[cpos + PCI_CAP_LIST_NEXT];
> +	}
> +
> +	return start;
> +}
> +
> +static int vfio_find_ecap_start(struct vfio_pci_core_device *vdev, int pos)
> +{
> +	int loops = (vdev->pdev->cfg_size - PCI_CFG_SPACE_SIZE) / PCI_CAP_SIZEOF;
> +	int epos = PCI_CFG_SPACE_SIZE, start = 0;
> +	u8 *map = vdev->pci_config_map;
> +
> +	WARN_ON_ONCE(map[pos] >= PCI_CAP_ID_INVALID_VIRT);
> +
> +	while (loops-- && epos >= PCI_CFG_SPACE_SIZE) {
> +		u32 header = le32_to_cpu(*(__le32 *)&vdev->vconfig[epos]);
>  
> -	/* XXX Can we have to abutting capabilities of the same type? */
> -	while (pos - 1 >= base && vdev->pci_config_map[pos - 1] == cap)
> -		pos--;
> +		if (epos <= pos && epos > start && map[epos] == map[pos])
> +			start = epos;
> +		epos = PCI_EXT_CAP_NEXT(header);
> +	}
>  
> -	return pos;
> +	return start;
>  }
>  
>  static int vfio_msi_config_read(struct vfio_pci_core_device *vdev, int pos,
> @@ -1594,6 +1615,9 @@ static int vfio_cap_init(struct vfio_pci_core_device *vdev)
>  			continue;
>  		}
>  
> +		/* vfio_find_cap_start() reads the header from vconfig */
> +		len = max(len, PCI_CAP_SIZEOF);
> +

My best guess is that this comment is trying to describe that the
capability ID and next field need to be filled in vconfig in order to
have a valid capability chain to walk in vconfig.  However, it's
conflating the dword alignment requirement of the capability with the
minimum size of a capability.  It's entirely possible that the
capability is only word length and the second word should be accessed
as unassigned config space rather than fall within the capability
mapping.

I don't think we have any examples where that could be a regression,
but that's in part due to the virtue that capabilities that describe
their own length happen to have writefns that allow full access, the
same as an unassigned offset would.

The more accurate map representation is to make sure the length is at
least a word, but I think that's probably better done by auditing the
sources where length is read from the device to enforce a minimum size,
rather than a blanket catch-all here.

>  		/* Sanity check, do we overlap other capabilities? */
>  		for (i = 0; i < len; i++) {
>  			if (likely(map[pos + i] == PCI_CAP_ID_INVALID))
> @@ -1683,6 +1707,8 @@ static int vfio_ecap_init(struct vfio_pci_core_device *vdev)
>  			hidden = true;
>  		}
>  
> +		len = max(len, PCI_CAP_SIZEOF);
> +

For the same reason, we should audit where we read the length from the
device and enforce a minimum rather than apply a catch-all.  Extended
capabilities do of course have a dword minimum.  Thanks,

Alex

>  		for (i = 0; i < len; i++) {
>  			if (likely(map[epos + i] == PCI_CAP_ID_INVALID))
>  				continue;
> @@ -1931,7 +1957,7 @@ ssize_t vfio_pci_config_rw_single(struct vfio_pci_core_device *vdev,
>  			else
>  				perm = &ecap_perms[cap_id];
>  
> -			cap_start = vfio_find_cap_start(vdev, *ppos);
> +			cap_start = vfio_find_ecap_start(vdev, *ppos);
>  		} else {
>  			WARN_ON(cap_id > PCI_CAP_ID_MAX);
>  

