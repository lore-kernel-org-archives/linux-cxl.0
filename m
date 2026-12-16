Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435866;
	b=zInptgc07MC2Qy40pdoY03wn3XriOGbvGS6lSQ6a9GjRwBpbCilXbGdsBOHTItM31hOz
	 xk+n1rPu3F+XTevc3o9URFenhw2lFzQPZTdTRXA5AYEGIfHtIc55/qlKYXooVty2sEho4
	 v8Az+SxnWWdfs6SEfyYkSuXGrHVuXJPlrv0LCnqyhpU1j30gWVJYG+qi23dMu6AxFj+0y
	 NloLwCWD8Eu31rPnNvcF/sAFXJ6rBe6u/sw8Lm+R2ANtOmHIIiQczlklxRGBG5fVY6wLc
	 1BJRssBwAwphWZO1BKl2D20zLesr074eo/h3OvTPQccMtc5VU9wCuvHV2xrFwI1s3aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435866;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Sb6pcbBXMVsmzkjIdX9EJ9N0BPEwY3eYQ043UvjdxSo=;
	b=xwKHsv9ls4tDMxmLpzbVr/g6oGgzMdrCjT5RUhEzekl2/bz825fHRGzO0pHz+CGdsFAj
	 PmKer9vTBg0CYb0Mf4hqiahI2KB7wQZqDO9/d1iXdxvZpI53E6o9LYzEjmwJzhtpEfuWH
	 YsxY/vim7G32j78+Twa0Keg9lROMx/gy2CPON3QbPlw4JuKtoK/pWjFOOXETukfLR5nGD
	 4Pufbv4wg8xmUg4qS0zNByv4WGNpm9pOL2Z2AfPj4zsz8KpvVQ3Zg4aNh9G+cqM74EtLm
	 sHxKD4vd7Hd2pI/9yzsLCmwWyq38kIWtZyQYz3xZGrSYS/6dtN8Y5SkwGbonrwAbvyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b="ZSHG9cr/";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=U1VW8KzH;
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49FBE606A32C
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 15:44:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49FBE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=ZSHG9cr/;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=U1VW8KzH
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 70A3714001BF
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 10:44:24 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Wed, 16 Dec 2026 10:44:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797435864;
	 x=1797522264; bh=Sb6pcbBXMVsmzkjIdX9EJ9N0BPEwY3eYQ043UvjdxSo=; b=
	ZSHG9cr/koFWWbVgGMG3yJ7V/eTXwtpJpb49F9szhbjTYa0oO+bed8dmBEy/CYcd
	bm4E4N0n6KQ8lsT4TSq6/srG557rdHbsO4iK9Ufs+7HD0RaJo8Iq+1muVLiax9Hl
	b7QkMvm9CalqFkyHdCz+WzDfUVOXRHy1SLA7iAFhu0DBbV2tHAHmSYgsJCSIiYeL
	OhGORExLibhrHSPSP0rlp1dBU/CSbDOuTPvPJXC3d9bEr531s3d7Y7sJDMhxz6Jq
	DX4slZOgtbj2ZTLR94Mf89ic3H/lPoU/h6UxyaQaccNuwZEEuQ10F5xQMjuwym/A
	0qRXwrSFAlpUgOI9otmZgA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797435864; x=
	1797522264; bh=Sb6pcbBXMVsmzkjIdX9EJ9N0BPEwY3eYQ043UvjdxSo=; b=U
	1VW8KzHVZGyR+6g6woGoQGH3KzGzx4ITnwgX0Cdru+WD2mBULxRd2zj3RkG2bCZ9
	b1OHm5e6zFG0Ijj5hqNj88AG+rCgm+3pc7WyzXKldFJeIok3+RJXvhHNR3MOUZVv
	oTlp7AjXI9fI0FnUfRCgiBYo5kLCjXdjiUduJ7y/Fyy+wGtYJW7XIKy+1fsm3yOp
	aadrexDWXEbRkey9zRUGyxv49HbRxBm8znJnjzgcCfriowEw50CuTRXZOzBJ+Pyk
	kpEcxHz31kQquTOjew40TmFOa/LNc8e0gcXfRy+HUPmAxIMNGPFavXNl/mX/JMSi
	ETdFVkSxDs9wRmQhWXQQA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797435864; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+;
	rt=PGxpbnV4LWN4bEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:ASFN5vOf0nRGNUjfhD/zYGT27f97m5v6GV/eRMxVYQZkPQp
	u+acLxD8Z29TFloHNZ/AdTVJObwrF8awpwp2k3GdHAt5n4ynf8OPmUIGQSOtr9KW
	nBX/pJdy9SF9uQQb3jiNwwkCg1JPyIvp9V7+RQjZEHdWzXSs0Wda8PlzMzN/mpAS
	suksUJbrfS62LdlNIK0EeRWY5xMpSN3Q3VcbOlBuCC91tx3NUXFr9LaMbHaPRhq0
	UpWwkIOA2ohFlMXw7EuYXQMKWlkyyse3mk1z9WJ2Rua1Uix12OL0unatfRXYNDJz
	zEpBhfUnpbu7z4SFWkimNT8Srf41mlg0VsPpqeA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:lE8HkLMTvANFEC5gh6QCk+GDpaz71unIO5ZLumyDI0s=:woQUMml8Xken9heTj88qw5K2lNRkrId9Yec+Um7BZm8=;
X-ME-Sender: <xms:2LEia5f5YM9EL6Fb5-d4B8s_r0PGpXLUx1H5abqtnNRsa8_yRazkRQ>
    <xme:2LEiaxMNperRGPbPGlbDtk7aOdq8zxRpws4PQ_kYf_BDBmzVTNZxM5AyACFB5evoy
    F04Ilv-dqYfHKSo_CF6v0jjAvBES29lWcb8UrapC-iLGWy7zAIE6js>
X-ME-Received: <xmr:2LEia5IxyOHlkhk7Jrr9fdEyCjO-vGT0R7vJUWAJeDqjrkn-EGPxp36E3ZGKNA>
X-ME-Proxy-Cause: dmFkZTEPzkAiGF1xwXWvpIURGezX8SxherIk88c8HtFzJCYBLTpoY5GqMyOVl64iz2hTcu
    Tdn2CpLDXwACJoF76Moip0EEFH5PtG9ZewhmAt5s//cq0FZW1K1v0uVolX7dVYzckmGvyH
    TZOncpUhbOkF1miZq1/OvcH5BAz3vPHNhG1pnatIQ80EaSx6aNQvBR3oS08SQacH3xvB8k
    1CuSS8vZZMMsqluHoxEOHOlervOLI1+LMmfLu+6ldlZl5MP3xrIQ9hG55K3FGvuBoolDw1
    Jk23JJZOL6Ysd7dDnyrYpliu/pPtTJvWF3dMviv0+x9JXHA4IZpARn2nFRtj95qW45ZZN2
    RGVlYWyL9CFDfPK3sR62Tlmb0s45CvAzCWzT/CU0GMjdeX1hpAVK7JBpR3EXQ7rfe30Rx+
    sGfUt4zMtvsng4xCOse6Aixwn+usrfgTrZXWwBFDxLmWlWJ0/l9KRLNJSZM8GGsVFcX+1d
    Utpi57QkPU0ic+LTSrgrp3CH50F2AxlJYB/ZU4IQt9zOIiGlZ5rQOyjRJ+9nKyGEMYRUT6
    cCKu4J2iXAnMVTuIlH5ccJ3ubIY67iCW14s4PgpOYPmBzD+1fTQ2dJEEfwosGfg/tmiFwd
    yXFoJWURHGDUDiNxWXbPtXtvIbHE0S0o5xijvAIh9tlHOcxjsoJe+J0NDJbw
X-ME-Proxy: <xmx:2LEiaxJFFi6qh3l_Xl56h9_c7qjrPXz0Pd0vNTJDS2gvRqAbzWhvpQ>
    <xmx:2LEiaz7l5GxJU0cmdA6F-AD_YPWr9i-SnYuc0ZifNQPJQuefefyRHQ>
    <xmx:2LEia7cvR0_eZr-MrOVxd2D8DUJOZw5VqulypDTCCqQt8exEZjIqJg>
    <xmx:2LEia-GP_-v_9Hd66lW6TSSLyxqbyFoQc6IFNO4UthyYykYCRlh5jA>
    <xmx:2LEia5QJ4aWMH1q87dmOl0LkUa2q_0-Ym_N-BBUW_zWgpgYTWmfiS_DN>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 10:44:23 -0500 (EST)
Date: Wed, 16 Dec 2026 08:44:21 -0700
From: Alex Williamson <alex@shazbot.org>
To: <mhonap@nvidia.com>
Cc: <ankita@nvidia.com>, <icheng@nvidia.com>,
 <satyanarayana.k.v.p@intel.com>, <kjaju@nvidia.com>, <kvm@vger.kernel.org>,
 <linux-cxl@vger.kernel.org>, alex@shazbot.org
Subject: Re: [PATCH v4 1/4] vfio/pci: Fix capabilities extending past config
 space
Message-ID: <20261216084421.1c8050ef@shazbot.org>
In-Reply-To: <20261216031739.2510285-2-mhonap@nvidia.com>
References: <20261216031739.2510285-1-mhonap@nvidia.com>
	<20261216031739.2510285-2-mhonap@nvidia.com>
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

On Wed, 16 Dec 2026 08:47:35 +0530
<mhonap@nvidia.com> wrote:

> From: Manish Honap <mhonap@nvidia.com>
> 
> vfio_cap_init() and vfio_ecap_init() take the length of a capability
> from pci_cap_length/pci_ext_cap_length or from the device. They do not
> check it against the size of config space. pci_config_map and vconfig
> are pdev->cfg_size bytes long. For a capability that runs past the
> end, the memset() of the map and vfio_fill_vconfig_bytes() write past
> the end of both. quirk_citrine() and quirk_nfp6000() set cfg_size below
> the offsets that capability pointers can reach.
> 
> Truncate the length at the end of config space. For the standard list
> the end is at most PCI_CFG_SPACE_SIZE. A capability that starts at or
> past the end gets length 0, and vfio hides it like any other
> capability without a length.
> 
> Fixes: 89e1f7d4c66d ("vfio: Add PCI device driver")
> Signed-off-by: Manish Honap <mhonap@nvidia.com>
> ---
>  drivers/vfio/pci/vfio_pci_config.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/vfio/pci/vfio_pci_config.c b/drivers/vfio/pci/vfio_pci_config.c
> index 9914f3ac69ae..34d8d617e0cc 100644
> --- a/drivers/vfio/pci/vfio_pci_config.c
> +++ b/drivers/vfio/pci/vfio_pci_config.c
> @@ -1538,6 +1538,7 @@ static int vfio_cap_init(struct vfio_pci_core_device *vdev)
>  {
>  	struct pci_dev *pdev = vdev->pdev;
>  	u8 *map = vdev->pci_config_map;
> +	int end = min_t(int, pdev->cfg_size, PCI_CFG_SPACE_SIZE);
>  	u16 status;
>  	u8 pos, *prev, cap;
>  	int loops, ret, caps = 0;
> @@ -1586,6 +1587,9 @@ static int vfio_cap_init(struct vfio_pci_core_device *vdev)
>  			}
>  		}
>  
> +		if (pos + len > end)
> +			len = max(end - pos, 0);
> +

It's too late in the cycle for patches with the number of sashiko
issues reported on this series.  Additionally this usage of max() is
absurd, it's testing exactly the condition max() is meant to encompass
and then effectively negates one of the operands with zero.

This is now 7.6 material.  Thanks,

Alex

>  		if (!len) {
>  			pci_dbg(pdev, "%s: hiding cap %#x@%#x\n", __func__,
>  				cap, pos);
> @@ -1663,6 +1667,9 @@ static int vfio_ecap_init(struct vfio_pci_core_device *vdev)
>  			}
>  		}
>  
> +		if (epos + len > pdev->cfg_size)
> +			len = max(pdev->cfg_size - epos, 0);
> +
>  		if (!len) {
>  			pci_dbg(pdev, "%s: hiding ecap %#x@%#x\n",
>  				__func__, ecap, epos);

