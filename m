Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287604;
	b=ZTY1JnfzIUCgQWmpr7FuRtjV9juHsTe5eaDGR+yYzACfr2lySKx3I4SG7vKXEGbSOOfQ
	 p/LsPrMUIUP6zWho/RImltXe4gwmMxbUmy5p+SlmRQlZA7xpjGh0UOmU0TeLK9A5g3ffT
	 Y1D+RcwdEOjtRnkBgvjBi6qqJGEuSCcwiXcJoTvGGdeYQL3nTTSVAVRrNJjWZJZJor8hZ
	 T2hfFSe6VvYO8zUP4Ebs6ojo9hpHH1uQPSatVXUqgJ5IVhr5YJelTkoLv6Cs/pfiIaGs9
	 i6spC9zMp4QugXAeJBhwAAUQt+BIQIZsUWQPC4ndhRnbAGC27QOa+UdDBa9tRcJqK5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287604;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=s/c7n+SFMjnEu+PDDfqcumTZu0H3hFxgTOBRZ75VP+Y=;
	b=mX7B1cKB6cedbTBJWq/8tiZmnT+zkpuR0LQcd5rnz+jJg+oei475BOd/wnhOyfr3NfNL
	 ow33igZLnRa14fJiNG+YI0qBX/knaLTDEZX5cs6aAahPgVtP/+FD7tQBrjU2X0CiSzEYf
	 /uzSCSLVNuNa0dO0rXd6QUBeutCm7GKxs81Oze1pI1qo7oqQKlf1BZV/sP94UWN0Dw41+
	 CjI0p48mZWSZKx1nWniHS3nqqS1ZZeBOklJ6HyPA9SRR5jzntvWkUnj0nk+T8P09YchMD
	 RInInTaSD/OkliUmeGv85zAQhP7pKv7OYlHHqg3xzx2Q+bs/LzItTLQIXI3Ra2qNlTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=G1Iaq9ea;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=yRWlkuPe;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2BD4606A337
	for <linux-cxl@vger.kernel.org>; Mon, 14 Dec 2026 22:33:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2BD4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=G1Iaq9ea;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=yRWlkuPe
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id 39F4E1D00133
	for <linux-cxl@vger.kernel.org>; Mon, 14 Dec 2026 17:33:23 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Mon, 14 Dec 2026 17:33:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797287602;
	 x=1797374002; bh=s/c7n+SFMjnEu+PDDfqcumTZu0H3hFxgTOBRZ75VP+Y=; b=
	G1Iaq9eaRHeQ2z17q9r+Gwh3mSeeOTmfo2GpwJqdjPx3/2XD2nhF0COYo7X7NMha
	wPHBT2Hfeh/1wajPHvJOLfEm/xW4eI1tXQDHxkDRVwpiz0cj2CWSf6sjnVT+RdGC
	ZtNtS+7D0VJtVtqfU9Ox6OOOJsDNNII5IorjpGNifxJh9P8AHRuoohD/9EbIL8U+
	NM5pIBXUEzhn6AN96dFLptVE2gb+tVA3d7BWNsP/TAz5xKqX3lDfLf8mfOCKtAUJ
	4styYGHz1W2c12tKz/yVBm2NEJiGznRhtMt7YA0oYEk5VuqbydatRfy5zQa5HoG8
	1T2x3Gc0Tp0pA8RyOuqp9w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797287602; x=
	1797374002; bh=s/c7n+SFMjnEu+PDDfqcumTZu0H3hFxgTOBRZ75VP+Y=; b=y
	RWlkuPe+kZnAK0EkTzyulFdKbF5/9EnlAvn4IsaEvTcSHiqesE2pzmPc86Co6kla
	v1JVDS7DbkulU0/ZlQlUId2/E4j7z1Prl/3ZRP1gjwdhO565XEALRODcOxCc3e9H
	ozdV007KJ5Yf6RbQrDFjGfSfJB0QiLzXoHMDdKcdnWmOqK4AJuCLMdGriBPSRydJ
	gGWfyA8PWGJEPTVjUSKQ0qiddImn10v9afdUP8tRNSiWN4K258MyE49h+5sWa55d
	57/4Ay7oXN8aP7A2zilESzDZVmk/Wj9vgHfc7tngkTgNkVXHZVVQrrOwuTvO+WID
	keyFewFlMsy3Ra2/zufzQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797287602; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+;
	rt=PGxpbnV4LWN4bEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:CX/RnfTJeufH3Kmnsaoh1J0cZkGfZWrtZQj3YA6wE0t7RaK
	7x5ilGZxBmkDcbtvN+XY2/wpG+vHk8DH70XTosKzya0C3cHG6/WHU0Qx2UU6RQLR
	3YRfXgv1L+aoswRHin7SXeYm3jqvzdu2+q9XOmNPJt7EGNyKl3o2vx7fdXUsrMzk
	F/nVlG8hwdwtDV39xZNlKSAly8Ovu12bSR4/HXZdMohCBQQSaB+T1AKo7HDQdL0L
	gtAXzo2U3gYJtGBTyUYYpnRgJM91UjLh12l0eGrDZnrwxGh6+JFmE7n6hA3GoUUu
	3On1uKJRR5XOBWq/vOThVdVPJcaOtFEKTHqf87Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:P3jh/GkvB99zTiR1NKaCZdB27YDOfcPyfnoFZG6ONuo=:YI+rL8elp/hORMhw2kZYo0zJJesd25yxSf/e4PXJy6Y=;
X-ME-Sender: <xms:sm4ga6pgrw4nDfIzeOVX8ZEih10q2orDORPm3_Fe76DwtR7nF7FlpQ>
    <xme:sm4gayoCJs_p-PXnfxF8nWr_61WjH-xguISZbuexHdDx--OFa8iqSclgAh5h5KKEr
    h-ED97c53uwCDg3yOvfqtmNIU8jbdgP_JmuWI8eGvqrZhqZhzQDA5k>
X-ME-Received: <xmr:sm4ga102F-xCa0iyWJoxfqu-6lzqsF74KbCNt5GCgo0iZexuC2waFokUd2vUNg>
X-ME-Proxy-Cause: dmFkZTF6PQamzIeXMXzCBWALvqZYoijdSBvUegTelKjEjvViupr1pWPT8EXotxoZwkGVew
    HfqyU+pl8GU7IXufWIXyGLhfolkHgvHNpemivuI5JdgANgY8KqBRvz+vgvEu4scmftuprs
    aRtqh9wSfCGzI6U98esU8WdnGlKKl3CJ4q/kruNXsFAmn1Bxv5Rjd4vdGSI1CBkxF+j+WX
    q5Z4fJ3Lz7hDgkkEt2+z5ewWWXIgQ1INzdKMswswAZZC36HT4e+3efyDWDGOAxk8SGNuGb
    lm9cKgIr12OWg1yTfwtH7mCEDftlYFOlzA075YnJqP1lAkHcenR+5l3lyvVHgO1PKC9fhK
    4LxAe0iVngtFpUK7ZeE4kqs3ZmZkWpkWrSqqQs2tlIdXaKmR69kdbG7egILzoM/OVTeLBm
    9G6g99DlLop8DLXv5CGzFJaUvHEdAWGh8M7lwBXj+nLm3Q+yz2ntFcjOx3ukPYr83WDNkv
    qv9YTNTaXMjZXjMjTWV5BXH0M0ybpexvR3BeRNd8UBVqdrYwHMDeEZJ61my9mx9VPY2jkC
    7+FAHFzH/Hgxf6SL/iOuEY7sIYcvVNSjdBVKKnjrIXvVGjks8v+PNaA5RuNkezCvJd4cXI
    sTHsYGQyYsQAdrId2l+OhfU3c1u9uvsd+Uk0pUsj+CWL8gbXSbWCbqTp7RRA
X-ME-Proxy: <xmx:sm4ga4GxLQVIjESD0L1W8RzpWL02VuTdZF14y9zq17ZonQunIj8fSg>
    <xmx:sm4ga4HKnUUy0BqpE8qLsRRql_DhXg5Cfg_ZU2ovPcRWa7hM1acqPg>
    <xmx:sm4gaz7_vidGE0I984VmuEU-Q1LtqnrBuHzaAmCoNegoJ8raq0rTyw>
    <xmx:sm4ga1w26h1BE2JypSHesvsgPrDWYhuqe-NK_ILXswF-otdSOy0H9w>
    <xmx:sm4ga0c4yk7dF-IoHZewdNetIhQDjiJtnCPpRWTY30874R-Uvvcaj-9d>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 17:33:21 -0500 (EST)
Date: Mon, 14 Dec 2026 15:33:20 -0700
From: Alex Williamson <alex@shazbot.org>
To: <mhonap@nvidia.com>
Cc: <ankita@nvidia.com>, <icheng@nvidia.com>,
 <satyanarayana.k.v.p@intel.com>, <kjaju@nvidia.com>, <kvm@vger.kernel.org>,
 <linux-cxl@vger.kernel.org>, alex@shazbot.org
Subject: Re: [PATCH v3 2/2] vfio/pci: Make the CXL DVSECs read-only
Message-ID: <20261214153320.1227075d@shazbot.org>
In-Reply-To: <20261213130236.3683937-3-mhonap@nvidia.com>
References: <20261213130236.3683937-1-mhonap@nvidia.com>
	<20261213130236.3683937-3-mhonap@nvidia.com>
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

On Sun, 13 Dec 2026 18:32:35 +0530
<mhonap@nvidia.com> wrote:

> From: Manish Honap <mhonap@nvidia.com>
> 
> Since commit 6467d0740a2b ("vfio/pci: Add DVSEC PCI Extended Config
> Capability to user visible list."), user writes to every DVSEC reach
> the device. Every CXL device has the PCIe DVSEC for CXL Devices (CXL
> r4.0 Table 8-2), whether it supports CXL.cache, CXL.mem or both.
> 
> In it the user can:
> - clear Cache_Enable or Mem_Enable (sec 8.1.3.2),
> - start a CXL Reset
> - cache write back and invalidation the host does not know about
>   (sec 8.1.3.4)
> - set CONFIG_LOCK, which only a Conventional Reset clears (sec 8.1.3.6)
> - optional Test Capability DVSEC has writable fields too (sec 14.16.1)
> 
> vfio-pci does not give the user CXL.cache or CXL.mem resources. Drop writes
> to every DVSEC with the CXL vendor ID (0x1E98) in the DVSEC writefn.
> Reads still return the device values.
> 
> Sashiko review and code analysis show that the placeholder
> vfio_ecap_init() keeps for a hidden first extended capability can
> get the DVSEC writefn. The placeholder is mapped with the low byte
> of the hidden ID, and that byte can equal PCI_EXT_CAP_ID_DVSEC.
> The writefn then reads the vendor ID from vconfig bytes that the
> placeholder does not cover. (e.g. a hidden first capability with
> the unknown ID 0x0123 was mapped as 0x23, and a write to 0x100 read
> the DVSEC vendor ID from vconfig at 0x104)
> 
> Map the placeholder with PCI_EXT_CAP_ID_HIDDEN, a fake ID above
> PCI_EXT_CAP_ID_MAX. vfio_pci_config_rw_single() gives such an ID
> read-only access that returns the header from vconfig. Every hidden
> first capability now takes that branch, whether its ID is known or
> not, so drop "unknown" from its comment.

Again, we're solving multiple things:

 - Prevent write access to CXL DVSEC

 - Prevent an aliased, hidden capability from using the wrong perms

> Fixes: 6467d0740a2b ("vfio/pci: Add DVSEC PCI Extended Config Capability to user visible list.")
> Cc: Ankit Agrawal <ankita@nvidia.com>
> Signed-off-by: Manish Honap <mhonap@nvidia.com>
> ---
>  drivers/vfio/pci/vfio_pci_config.c | 34 +++++++++++++++++++++++++-----
>  1 file changed, 29 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/vfio/pci/vfio_pci_config.c b/drivers/vfio/pci/vfio_pci_config.c
> index 3cdcf3c9f516..2b405906cb3c 100644
> --- a/drivers/vfio/pci/vfio_pci_config.c
> +++ b/drivers/vfio/pci/vfio_pci_config.c
> @@ -32,6 +32,9 @@
>  /* Fake capability ID for standard config space */
>  #define PCI_CAP_ID_BASIC	0
>  
> +/* Fake capability ID for the placeholder of a hidden first ecap */
> +#define PCI_EXT_CAP_ID_HIDDEN	0xFD

Try to be consistent!  This is following the definitions of:

/* Special capability IDs predefined access */
#define PCI_CAP_ID_INVALID              0xFF    /* default raw access */
#define PCI_CAP_ID_INVALID_VIRT         0xFE    /* default virt access */

These live in vfio_pci_priv.h, not vfio_pci_config.c.  They're not
named to be exclusive for standard or extended capabilities.  They're
named (more or less) for the perms they use, unassigned and virt.
They're explicitly tested rather than subtly catching that they fall
outside ID_MAX.

> +
>  #define is_bar(offset)	\
>  	((offset >= PCI_BASE_ADDRESS_0 && offset < PCI_BASE_ADDRESS_5 + 4) || \
>  	 (offset >= PCI_ROM_ADDRESS && offset < PCI_ROM_ADDRESS + 4))
> @@ -284,6 +287,26 @@ static int vfio_raw_config_write(struct vfio_pci_core_device *vdev, int pos,
>  	return count;
>  }
>  
> +static int vfio_dvsec_config_write(struct vfio_pci_core_device *vdev, int pos,
> +				   int count, struct perm_bits *perm,
> +				   int offset, __le32 val)
> +{
> +	int start = pos - offset;
> +
> +	/*
> +	 * Writes to a CXL DVSEC can disable CXL.mem or CXL.cache, start a
> +	 * CXL Reset or set CONFIG_LOCK (CXL r4.0 sec 8.1.3).  vfio-pci does
> +	 * not track any of this, so drop all writes to DVSECs with the CXL
> +	 * vendor ID.  vfio_ext_cap_len() includes the whole DVSEC header, so
> +	 * the vendor ID is in vconfig.
> +	 */
> +	if (le16_to_cpu(*(__le16 *)&vdev->vconfig[start + PCI_DVSEC_HEADER1]) ==
> +	    PCI_VENDOR_ID_CXL)
> +		return count;
> +
> +	return vfio_raw_config_write(vdev, pos, count, perm, offset, val);
> +}
> +
>  static int vfio_raw_config_read(struct vfio_pci_core_device *vdev, int pos,
>  				int count, struct perm_bits *perm,
>  				int offset, __le32 *val)
> @@ -1122,7 +1145,7 @@ int __init vfio_pci_init_perm_bits(void)
>  	ret |= init_pci_ext_cap_err_perm(&ecap_perms[PCI_EXT_CAP_ID_ERR]);
>  	ret |= init_pci_ext_cap_pwr_perm(&ecap_perms[PCI_EXT_CAP_ID_PWR]);
>  	ecap_perms[PCI_EXT_CAP_ID_VNDR].writefn = vfio_raw_config_write;
> -	ecap_perms[PCI_EXT_CAP_ID_DVSEC].writefn = vfio_raw_config_write;
> +	ecap_perms[PCI_EXT_CAP_ID_DVSEC].writefn = vfio_dvsec_config_write;
>  
>  	if (ret)
>  		vfio_pci_uninit_perm_bits();

Above here is the entirety of the CXL DVSEC protection.  Below here is
something different.

> @@ -1720,11 +1743,12 @@ static int vfio_ecap_init(struct vfio_pci_core_device *vdev)
>  		/*
>  		 * Even though ecap is 2 bytes, we're currently a long way
>  		 * from exceeding 1 byte capabilities.  If we ever make it
> -		 * up to 0xFE we'll need to up this to a two-byte, byte map.
> +		 * up to 0xFD we'll need to up this to a two-byte, byte map.
>  		 */
> -		BUILD_BUG_ON(PCI_EXT_CAP_ID_MAX >= PCI_CAP_ID_INVALID_VIRT);
> +		BUILD_BUG_ON(PCI_EXT_CAP_ID_MAX >= PCI_EXT_CAP_ID_HIDDEN);
>  
> -		vfio_fill_cap_map(vdev, epos, len, ecap);
> +		vfio_fill_cap_map(vdev, epos, len,
> +				  hidden ? PCI_EXT_CAP_ID_HIDDEN : ecap);

IMO, it would be far more clear what this is doing if we overrode the
ecap where we set hidden to true.  It would also be more useful if this
were PCI_CAP_ID_INVALID_RO and vfio_pci_config_rw_single() explicitly
handled it among the other invalid IDs with direct_ro_perms.

>  		ret = vfio_fill_vconfig_bytes(vdev, epos, len);
>  		if (ret)
>  			return ret;
> @@ -1964,7 +1988,7 @@ ssize_t vfio_pci_config_rw_single(struct vfio_pci_core_device *vdev,
>  		if (*ppos >= PCI_CFG_SPACE_SIZE) {
>  			/*
>  			 * We can get a cap_id that exceeds PCI_EXT_CAP_ID_MAX
> -			 * if we're hiding an unknown capability at the start
> +			 * if we're hiding a capability at the start
>  			 * of the extended capability list.  Use default, ro
>  			 * access, which will virtualize the id and next values.
>  			 */

Re-wrap the whole thing.  Thanks,

Alex

