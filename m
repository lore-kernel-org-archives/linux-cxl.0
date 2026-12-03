Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796273828;
	b=kHV1nRZx1TQKMxkpqHaBnXRq3Q1t7mZgqXk8PaiZgIN61mz+NOmEqYN7f9T0yBb3wPl9
	 P2n8CnTRMuZFi/rYjqe2o44MuTEcIMBrkIKurI3Wf4rDuPQ6WD0kbKR0iGgAAqyYkY/IO
	 OFQTCw+eVPE2mfFxHNoAIk1obiQlwMbAafHzki02I2uV9TVenCkjZR+eTwDuQOGlN3Y/f
	 yAXGU9ImYhIIBXB7iOX8gol3ReZ6SNUH/AN+S50cKLSkduLQri+OVhEtYn4dD/EaCimp+
	 AVCx6JMbasTkB96Ei61S4arggkOMXODy6UVvpPhbGTpH8zj9vEqwbY1zXLE3D/+ok9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273828;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/ee0NbN0CyR8s8W4Z+2KW7K1YLcNWn1Su+XCsumkDJ0=;
	b=2TSIBEaXICGxkp5+IAj63Y0UZRbTNimte9AKww5aQwI8JJ6xsKmIC7Bl+JBUW2kOGluj
	 cufhljhqeaacpW0yAqSbvZq7W3cKvGvwBTRt4vxY7OU8flU9MvaNFoc+71PUGSBX4c4EX
	 ghE1dEWcajt65uDSbXZsTpCQhdoTf/v95+kptfK52oAmF2uG5A7I7vFI+LnIEDX7mFNM+
	 hxry7tJFSxtFnQ5+ATWYfYoDBljUPSGiLmBIkXk3oTKz6z/yS6nXmKu+GoiybX6RNX8HZ
	 ByFGGAIMqXSCi/wotLOF8SLRt892ZtO4k/mJjRpLblBWO6DQMhIlfJQd7o4DKZe/T1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=gX3QO62V;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=GTYtkF7K;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 005ED606A335
	for <linux-cxl@vger.kernel.org>; Thu,  3 Dec 2026 04:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 005ED606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=gX3QO62V;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=GTYtkF7K
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 16ED31400137
	for <linux-cxl@vger.kernel.org>; Wed,  2 Dec 2026 23:57:06 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Wed, 02 Dec 2026 23:57:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796273826;
	 x=1796360226; bh=/ee0NbN0CyR8s8W4Z+2KW7K1YLcNWn1Su+XCsumkDJ0=; b=
	gX3QO62Ve0SCZ1EfVm42HH1ib/vSNuw32MPDnEVjFk6eH+yvlYk6gw8lcNNI2v3R
	9JrMDhaSknRzPeX07a/j3RKGuvmDlACS07sEfQCjlRc1XBzvR9DZq3ckRAxNq705
	lDtv80D4a3HDJsXSgk0LSYHu25F+8Fp1w1RYD8JuIhCbyFcYgeN4BhZ9THDwyhMm
	3uDUQ85UWIBx0VOu7PmfEXBYYDVU7FoPhOKySUPTlZSb6WL2vrVKqHJGZMVD7p4K
	UV4X+DkZdqPbHG1ViLdSS+DnkTfYCd3SfGQ+fch6mBKshZWI+80YJUS8wFMji6Qa
	mRj7RVnxvKnqPifqd8BTSQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796273826; x=
	1796360226; bh=/ee0NbN0CyR8s8W4Z+2KW7K1YLcNWn1Su+XCsumkDJ0=; b=G
	TYtkF7KghTBfiiPDzAzfFuMvm+drcQzGh/YLzkzOX77P/fphWfi8NgQftQAnm572
	AsDvsUFYkHSFIK26lUkI76QpRAgSQ1/omL9nIK6m5SKhuIibzrrPUJKEUqxilGiX
	TPrt34BaL02dpXjzA+hwqeWFyaxfu97QwSxBbC/KNKJycfYczv0hZmax8/49xbjj
	lO4PXpc2IK7VnQ22b90nvYT26odzufmH2eph2fjv+vHK8FP/u9s5kiaNcmqkm3Um
	6rwFT5ahaGEOk4TLEhz4dr4mBiYx9GMhAMw+bdUc19P020kkHb6g1iwGiwFI/Ai4
	cHKWa3qucASbdVvd15y2A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796273826; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+;
	rt=PGxpbnV4LWN4bEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:fyqGIAzOT1iRfkuANuKb3PXliruiUEtP7USmghupxUqmWAN
	jY8hQMmZuaxIb35/p3JPlaVlsbctVFZLvTCcyur2wc80npm7PXT28uGlp9htB9QY
	JrSgBILABq8Y6ZztTqEQ4DmQlFN9CxP7HeTDUziSRCr0pVPGZ7Qb/Xd/wrhzfOOb
	1ASF/QyO3P85pBxs8v5IEVGBY7fRYDZiQJg0lg33LUmRNYUc0GWEHziBRdbE3aJD
	ZmGFNYzWzrCcV+PYSEWPRd8rFWrrTZw3kLIloP4GYGxEe91CypVZGcbftAlQEJgY
	977moGy5RA867BSVe61WPT0GRi98bLC2LEAhrrA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:QmdtRiHfuiN+RPaEOqP6Vl+xan/pX6S6QYZ/I5/s8es=:JMrxIaCvFmu8jgFr8Wytj6Ud7ftmMUiQF1Kk6Gw2mwg=;
X-ME-Sender: <xms:ofYQa29TIXNGdT54ayzv3lZlgQxX7yKP_4WCTqXMZfjEt3cgBHPupg>
    <xme:ofYQa3auKbHb4grguQFIQxuSB5K5bs_XZlt1nPLHN-AgWYBUKDG34-w8XCPJGLnUv
    TcQ0PFJNbJj6azkejwoTkJ1lk0IXqwoWmNtx01MyymmjzowSc-xuA>
X-ME-Received: <xmr:ofYQa6Mg-lEcxZWHcMSb8lhCPcvqzPtTRjQNSnO8XZnU3qn8FeJL9zRaAT5gOg>
X-ME-Proxy-Cause: dmFkZTGqlOccz0niDn3sCDPxEeiaIFHoIGnseGoo8rsQPm+hrBpExZ+N+89iw3jJqISkRu
    Fi4mWfsodoG60bmEI+hhcq7up3mF5L8Lb/M2XcPA/mgvUetNPinQIdG6CRqQ4Isl9mrHW4
    tjiqEaWH7VRDJH5qgFW37is7JMwSYUulgGT/6HuriudXyh1U1dQycw5b2XPMh6LpkkwXGc
    kY5s7CBF1d+D6mL61cc0IpRTQTvN+Vx/dP/icgf8mKQsfDQKWyfoYOOLSXYRIh5OC4ELR1
    I73UNaMZb4w2hUq8MEm1o4VU2AG1c+NJpr8G/pYnC4/MVlWtHieqQPD8BzAn9ZgNdPGWVN
    ds6ZoO/YGYW/0v1HVIfRjaT3c/HCf/yAEMShv8iWM0ElKkcfoQrCnNC/anrHA2hc+tOX0x
    ffYXUnJOmBH8oVmQ/qPe1rkrrAG/w1vN8IcN6I8GnOaHdlGS7PT5G2oXtGVF8thc9bvStZ
    7xjlu0od4oUzfK2fqbETRFy+RQJnDEU80nnEwlMu6m3wSbPmFjrbm1OAL7Z1t/f+SXKRGD
    aujMJO+aTEXQFy1JQhRe7dqP5stvGki5NOqWiW0aprLTk8fSR4S028cXp9EpyjQL3TNEj0
    InTt+Yq+yN3nUhkn0SEVZSBA3nvM9cGZLRDVpBZz9Y3owHgD9CLIZHqgAxJw
X-ME-Proxy: <xmx:ofYQazC3Y2OTIBbxhRr1vOD8xH2Vr21ftorIL6GXEdaQQHnlc5Bn2w>
    <xmx:ofYQaxJ7JNwATIBZ28g6yVoCpIQmDVDxrZm3UpMJx94kty8fv2IpfQ>
    <xmx:ofYQa8ONGyFxm2X8JEAICBnFaqYVsgqMVZFwz4E5rCd4ZGk66YA5dg>
    <xmx:ofYQa_5LaTezQGpqdt7XKQoGk11fwBbhihSwVqLjwVXS36MZNbWVpw>
    <xmx:ovYQawd76b6jgNm-zECK_ehQANEUnvogrl5kjx4gqInFAgEfGpi89AWv>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 23:57:05 -0500 (EST)
Date: Wed, 2 Dec 2026 21:57:03 -0700
From: Alex Williamson <alex@shazbot.org>
To: <mhonap@nvidia.com>
Cc: <ankita@nvidia.com>, <icheng@nvidia.com>, <kjaju@nvidia.com>,
 <kvm@vger.kernel.org>, <linux-cxl@vger.kernel.org>, alex@shazbot.org
Subject: Re: [PATCH 1/1] vfio/pci: Refuse peer-to-peer mapping of dma-bufs
 that are not BAR memory
Message-ID: <20261202215703.116ce5b4@shazbot.org>
In-Reply-To: <20261202091834.1677881-1-mhonap@nvidia.com>
References: <20261202091834.1677881-1-mhonap@nvidia.com>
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

On Wed, 2 Dec 2026 14:48:34 +0530
<mhonap@nvidia.com> wrote:

> From: Manish Honap <mhonap@nvidia.com>
> 
> vfio-cxl will export the HDM memory of a CXL device as a dma-buf. That
> memory is not inside a BAR, but each dma-buf carries a struct
> p2pdma_provider, and these exist only per BAR. vfio-cxl uses the one of
> BAR0, as nvgrace-gpu already does for its device memory.
> 
> The bus_offset of a p2pdmap_provider is valid only for addresses
> inside its BAR. When an importer maps such a dma-buf on the
> PCI_P2PDMA_MAP_BUS_ADDR path, pci_p2pdma_bus_addr_map() adds the
> bus_offset of BAR0 to the physical address of the memory. The peer gets
> a bus address that does not fall into BAR decode range.
> 
> Mark a dma-buf whose p2pdma_provider is not the one of its region index,
> and fail vfio_pci_dma_buf_map() for it with -EOPNOTSUPP. The host bridge
> path does not use bus_offset, but vfio-pci cannot tell which path an
> importer will take, since pci_p2pdma_map_type() is not exported. So
> refuse both.

So we're misappropriating a PCI BAR for the coherent memory range so we
can invent a p2pdma provider that then fails because the BAR bus_offset
is irrelevant and the coherent memory doesn't fall within the decoder
anyway.  And we want to fix this by adding another layer that detects
whether the provider is bogus.  Ugly.

How about just letting .get_dmabuf_phys set provider to NULL and fail
in vfio_pci_dma_buf_map(), before hitting the WARN_ON in
dma_buf_phys_vec_to_sgt()?

This patch is also not being very forthcoming that it's actually fixing
the same bug in nvgrace-gpu.  We don't need vfio-cxl to justify this,
it's already broken for nvgrace-gpu.

Skip the misappropriated BAR0 provider in nvgrace-gpu, add the
'if (!priv->provider)' test in vfio_pci_dma_buf_map(), and add a Fixes:
tag.

> Testing:
>  - Series applies cleanly to v7.4-rc4 (b6a9fa34ce41)
>  - Tested with a passthrough guest on VR-NVL72 system with running
>    CUDA/UVM workloads in guest.
>  - Ran a host function profile of above run to confirm dma-buf
>    exports through vfio_pci_core_feature_dma_buf()
>  - No vfio selftests, kmemleak or sparse were run.

This belongs below the --- separator.  Thanks,

Alex

> Reported-by: Richard Cheng <icheng@nvidia.com>
> Link: https://lore.kernel.org/all/aquaxVHh2O8SUCvj@MWDK4CY14F/
> Signed-off-by: Manish Honap <mhonap@nvidia.com>
> ---
>  drivers/vfio/pci/vfio_pci_dmabuf.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/vfio/pci/vfio_pci_dmabuf.c b/drivers/vfio/pci/vfio_pci_dmabuf.c
> index c16f460c01d6..7d1d34029b95 100644
> --- a/drivers/vfio/pci/vfio_pci_dmabuf.c
> +++ b/drivers/vfio/pci/vfio_pci_dmabuf.c
> @@ -20,6 +20,7 @@ struct vfio_pci_dma_buf {
>  	struct kref kref;
>  	struct completion comp;
>  	u8 revoked : 1;
> +	u8 no_peer2peer : 1;
>  };
>  
>  static int vfio_pci_dma_buf_attach(struct dma_buf *dmabuf,
> @@ -59,6 +60,9 @@ vfio_pci_dma_buf_map(struct dma_buf_attachment *attachment,
>  	if (priv->revoked)
>  		return ERR_PTR(-ENODEV);
>  
> +	if (priv->no_peer2peer)
> +		return ERR_PTR(-EOPNOTSUPP);
> +
>  	ret = dma_buf_phys_vec_to_sgt(attachment, priv->provider,
>  				      priv->phys_vec, priv->nr_ranges,
>  				      priv->size, dir);
> @@ -281,6 +285,9 @@ int vfio_pci_core_feature_dma_buf(struct vfio_pci_core_device *vdev, u32 flags,
>  	if (ret)
>  		goto err_free_phys;
>  
> +	priv->no_peer2peer = priv->provider !=
> +		pcim_p2pdma_provider(vdev->pdev, get_dma_buf.region_index);
> +
>  	kfree(dma_ranges);
>  	dma_ranges = NULL;
>  

