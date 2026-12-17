Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501929;
	b=L0kL+WP2YTo6OoUgJd6KGvCBYRCYyoefdB3lR4m0a91BkrSo/Z3EGOt2i+315jl3aBt8
	 plO0rRDL948EesrhwvHaYl60LwcoIlwbrPDzLou0BBZDtDEF4jpuCkvwyrX9faLsUhksu
	 ORPfhar++e8YPxhwkKmtocvTKAtFxH5gd/YzktlQOi4qEbKIUNoQlbBgFWmav5EY0zQMm
	 BOFZBUir8tTNdomUijOHcZBPgkAnKDlbTJatZ4smjkqfjJU14d0NPPjL1ziT/dBIUx/TE
	 cRelEHKKtsUjJVqDGldrS9i0iIc/g8hIyJB3cguN4sxMmB0S7T2wHVgo0ARu8wUIT7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
	b=jNhx56+hzi6NViXxctpSNZ+foSM/CuObNMskBmTctVqqt/bETyfIqKDl64H/VNtGUj59
	 63zJCeiiJ4AKAgpMpFms4/WE0VTWflfmKCyB/eSYpCuJzbEbktSb24bCEm8q+RcwQ9a6T
	 CwW5wiVmJl64xv4qMHgRjGLBM7GeiticHGOHuaD2XbvrsDP42cBHNTDqkl1n8hGwiyJ+8
	 I0QJkOhw0rAMMiT8DezP0GA7ph7iuQwqauMwdpTBkSxSVcx1V02PgdOlKwzQ/pQWVW916
	 fYLldIIGM/VbiZ5SvDb4Va7IiwYQeVd/cHJruhR5DUI1smf86ZJOUH/Xg3H1REhSb+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVpxd4i3;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB54606A32F
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 10:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DB54606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVpxd4i3
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso312138f8f.2
        for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 02:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501928; x=1798106728; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
        b=GVpxd4i3Zw9cf0XZeS15TCYj5ETymDSUlNXgmGbBbBaVwr9ccAqwk3jp7dn+RVtMOf
         F/c8p1o9vOXtUJ/2bLTXXqAaiI3ibCkB1bs3qY1pSlthXidfSjBrwaNuaFo/axRs8snI
         XWabtWwhN4/3YkoRhn2xw4s/IAD4ZbNdt/8f7oD+WQ4pQ0MZXvAbkQVo7HfTA0AUYI6L
         ibU2mMgOmpDOoQ3q8VDjJDNrW84AwPire/dDGx+hctehrwPfHY267KevSzl04Ay6t8vN
         VANKkryFFNxleRvTZJ2ZIyrogCBGZxmq94Pdn0bqgeBFiCf8Sn0Rck4bcoe+XTbt8Ihp
         yhHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501928; x=1798106728;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
        b=VTeUcO9duZGeYjHyzGGSsHKhgiAyQTMAHxw3EouDryJ1HoYqmA2oCRBTKua88wfgxN
         69plcFxvZj6zY5j8CdYMlsWfdvvgVlEfkpcNejpQD77beCfTCBEVoWcQF+vdedRENDxC
         hyCbBU6cHwx9aWHi8K4py4quclpXCEMkbip2RJvy4FjsDsvh6txbpf5rq1It3xbizq5K
         zW4sOfcKu3aayfwlL5dB0suTczP97Z1FSi4zRtbIeabu2osi6+/NT9IJMmL0DotiZJrX
         dQ2druPzdOvpYo/9UaC+vfWHrQIdMiFbFgQDerqK5ZIctdPu2xzcbOI6kgYl6jCliXGP
         KYCA==
X-Forwarded-Encrypted: i=1; AL+hErHHSdhD0ui2C+elGIHEqDNSH5fvjQtrlSSvxEV1IPzMK0wv61Ejagbz6Nw3V7t+hijQGPra1VYyupQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEPZE4KPm33U8ZHshAfk/JFK7sPCn2WPLLlMye3OTIdosWSAZo
	Fm7f2MGZZ8s6/dAzlmlw35DSz41b0LZ1bvoYPrAd0ipjYVkVTVsJeqNx
X-Gm-Gg: AZFdTZc1fbZkaQAbtJfSiKFT0mQ/L6STv794/geuZmnOcKUjq9CfPvNnl/iutK0u6Zt
	+UiUz45gD9WV4IoiaQH0f7656CEqNL0V/OXkYEQwOrANNvCt6dw4mV1DreJPS2296RSo23ZvF7n
	bWR3A7AGjfAmsHd6czsd7R6ssGZG3xwJFnrBxSUMiGNZHKuv2FrKOhbzN6Rpw2sv0uPYucRooXW
	qOIu9RWLYgSN+ZLPShEui0RoRnySvGhaKxj72J4+60jMafetnu8sgOS9/FEmHfPXGfOawe7QY7K
	Q1MyL3qZiyH43OS2ohGcml5HWwFPj8OYJb2Xnu99W1IySaIqVzMhUm0r+epIwLsgN/OVtEYlr7M
	uNfFV7AjeeExgBrfkOP+LMtS9jz+3OK1Yj6hu+YRjqQEfSFC99c2VwVmhKj1sBe+LoY4g9A+4b9
	xOvHGZLs6VOXIh5jHftHqr+rEGyzz054JQ1f91b6qfasMSsWrLNLu/KvH0HiK63y86+s8yE0gqt
	8oFCgW8KUvxRnyQvNNRy3s1mkmFYqxRu6O8+C7+li5aTyaDzI+eRQcjLU2iDqIEFTutrYz2fAI4
	g/UIRZJyu7o26U8ldd3S4nWmwOjGJuHoNfHvmzRh33YXFfQQlrLS90Pkl4ckDBuPMK8l5/5vimT
	X/7qbF6NnD58CpfgN3GXsdeK7qpe0AGNQftwdmbsT+ai9/lFq3m+WJiGmBFg2qrkfBedP9IqPDO
	P8DAvNE6l0HFBeMw==
X-Received: by 2002:a05:6000:1445:b0:4eb:65e7:b4b6 with SMTP id ffacd0b85a97d-4ec1d987fd0mr2318245f8f.44.1797501927657;
        Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm11514839f8f.41.2026.12.17.02.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Date: Thu, 17 Dec 2026 13:05:23 +0300
From: Dan Carpenter <error27@gmail.com>
To: Richard Cheng <icheng@nvidia.com>
Cc: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org,
	dave.jiang@intel.com, alison.schofield@intel.com,
	vishal.l.verma@intel.com, djbw@kernel.org,
	karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org, yangxingui@huawei.com,
	James.Bottomley@hansenpartnership.com, mkp@kernel.org,
	jeff.hugo@oss.qualcomm.com, iweiny@kernel.org, ming.li@zohomail.com,
	carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
	mhi@lists.linux.dev, linux-crypto@vger.kernel.org,
	qat-linux@intel.com, dmaengine@vger.kernel.org,
	linux-media@vger.kernel.org, netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org,
	linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org,
	linux-staging@lists.linux.dev, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org,
	newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com,
	kobak@nvidia.com
Subject: Re: [PATCH v4 1/7] PCI: Report inaccessible devices during state
 restoration
Message-ID: <ayOz44xa6bs0y2mW@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-2-icheng@nvidia.com>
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
In-Reply-To: <20261217091617.24097-2-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:11PM +0800, Richard Cheng wrote:
> In pci_restore_state(), the origin assumption is that the device is
> accessible throughout restoration process and the caller doesn't know
> whether it fails or not.
> 
> A device can become inaccessible at anytime. Continu restoration can
> trigger additional errors in such case. Plus reset and state restoration
> can fail independently, they do not guarantee the success or fail of each
> other.
> 

What does this look like to the user?  This sounds like a bug fix but
there isn't a Fixes tag...

> Check config space accessibility before and after the restoration.
> Return -EIO if the check fails so the callers can decide how to handle
> restoration failure.
> 
> Signed-off-by: Richard Cheng <icheng@nvidia.com>

regards,
dan carpenter


