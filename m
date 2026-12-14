Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287596;
	b=qE3+8WyuflzHMXdcXW9oEqtpY0gCKZdWsvXHxJJwh4R3c2IOiRiMPqrje+GCQL83TH2B
	 aX9lKoH1+eTmWlTr13ZcZKoiH8El8PzTn+3zT+Xaw4PxdysY2EluMxqsEmMq1mgFSIK5q
	 SyHfG4xOfPCxSGkLrl32UNoJWbIJ2T5vfMhYAcnlroJNX2hgJXlwpbQ6D+ge4GGwQQIk1
	 tNXGkMNo9bd2qLJSJAAxHtb5Lc+dAG0thQ7MWC773v/scVjLgDNfgAS2onQhClTgDHm4+
	 KqRwwcLSuu1KY9X08r5mIrYoAzSkHhtqrJQXtMiz8ofrQ6T+vjfS8EUR0UfV+bVQ8uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287596;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=82zspi/0p8UZ9xWiWclHKR1zQBAy1eOZ1WJGjg1LM3E=;
	b=uWNZk/5OXRndFKZMSGXaeZgvlLpAwyi2/PDSDcRAkTKvf/m31MFGSCvkXFzVuK8L3U+1
	 Bc4eRClQsJcDmifsQs7iyeSyRAkk4MLR9HtWJo5Igxik6dKxcfwBCEfd+I73tuRR8Wgwo
	 OEbZN1Za2r4F2LLliCVjrd7ktjkAIzCJlU0SXSx+GSQpD3F4rDBrTwb9fM1tHlBp29i/K
	 SAWoJXZ01A1ZtYkRrVzzdAcFE4Zu/+4MIs3ih/zGmp6r+qbTpWevHDQDBtGosatJPvG5z
	 3FxCd2gQaCEXhq0Zi4etTfy1oJppBOFRc7CUeCEEcILPQTPwUooRcDv+udpPMh9eUuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=QArO4J2c;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=iZJ5365s;
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF37606A31F
	for <linux-cxl@vger.kernel.org>; Mon, 14 Dec 2026 22:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFF37606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=QArO4J2c;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=iZJ5365s
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 623217A04AD
	for <linux-cxl@vger.kernel.org>; Mon, 14 Dec 2026 17:33:14 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 17:33:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797287593;
	 x=1797373993; bh=82zspi/0p8UZ9xWiWclHKR1zQBAy1eOZ1WJGjg1LM3E=; b=
	QArO4J2cF9N2kaPdy1sb9yeYcXrW/TX+9jkYQjXkzBTk89NoBOYWVSaf4WiEa0KA
	ttewkK9vVVYD83mgt19a/ftRG9RuE1mL7uqm7WKjU9h6ppMmCjx4rvtcpgL2xIbi
	sFaYNqZH62eXRTjiC4KPNyGtmd3lLE4L95rCgmymF0cpOlkBQFHl1n1g591XWmTk
	wnrMilI3U0jQ/thHpm+GFV0opUlXNJBND1IvSrI7hlYmW4z+31eGkL13F1QKfKW8
	YUHAsWXwGkWv5LVtg5z64MEbDZ/0v4u7yCEgT9/yQ9Ebti70EC8imTKIa9OUXxIa
	UA4IqHkcT793NqDNRvqNww==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797287593; x=
	1797373993; bh=82zspi/0p8UZ9xWiWclHKR1zQBAy1eOZ1WJGjg1LM3E=; b=i
	ZJ5365sQa3xGPcIZQqDg6SRIM1Odqs0bbaAibfWPvvLspc5hEnn+HILmcWMr5//N
	7VIP9dFgCXok5+ZjDwCks5Ks6n/QN4sdHL7fc1YHLVsRouwpC4XueN8ymUUAodLx
	suEhzgwx/UvDAUAkNv2+7bUJIh8RlJ5gzZgTwDlabi532wood45jN+Sb+7EzawbB
	nK4flutNV4Y6C2lQPWXsERNpwzQLnIkGLJBIFe2MhkSjeQik+z9YXb5WcInzqeFJ
	NwjjUfYFM6M88EzbM/VH5f/QvO0Qn1rDF3G2unb4PWmWGhzhN+SK6Pv3AkIfp1d7
	vCdZ57NrxIE5DZnAaJ+qQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797287593; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+;
	rt=PGxpbnV4LWN4bEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:JKz3TdJGO5KxQMRqnS+m99OE6GoIpONH6wqY1nlq/+z3hsl
	J3SZPLZnok+28Ox33I5aXBgiNzK+N3F4GSfbuWwP1YR2xwkY4gYGAT9+/uMTaJrQ
	54LmEQ2qrRfUUWTAgR6yV+CVIBFqtvAMRIFuYsKFVD3FNPK0akHJud/VN41VSRek
	PofL5lmJg264UZvCMNMpHWr5nlgl35QJ3/h8EVGYfFva2iCphQxUN92hxtp4pYO5
	T/RKAhhe/POiC9eAJNC7QFEi/Dzna12R3/GQVHHMzgMGmSrvzBMcjQysK6eHiisB
	KWl9J+i29xzxfBaFIODpgOdYRf4IuhHzKxhwlhg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:BwlJJP3klatijqeRwa1VXg27k/qXb2BpzJoR85QUz3c=:F9zUr3XOtmcABlkMgX77PcE7a80QlFagNjRTRSfa9jw=;
X-ME-Sender: <xms:qG4ga853wwINoUEnj_seKHU5WhGV45dJMOnOdBIf9iOxKxJVnjY3zw>
    <xme:qG4ga340rlUQKCQ0AQpjDCUGurg7XBdZ-WJoesv4Gb1CVuha1It0CG-Bv-ZIULDyD
    SJe-2ETez1m9E1r9B6ayY29Kq01tGUV_U94MmoxC_pB7XHK2odUB4tI>
X-ME-Received: <xmr:qG4gayEcvM6LnQ6elAcv0lWpG7LQ3NDXAIF2-CnG8-QjZfwdb_-Rf3X4Db4AYg>
X-ME-Proxy-Cause: dmFkZTFCo1qpiQ70GRCi3dlm0syDjblDXX6+fNG4fg4jIMXleQVAfkjcyEBAoh/smpKEzV
    UpQL5y9IoXCRwm3hgb43UskMP+q/T0PWtEEPSNbIJ3SfxzTYCVb4ih8UqnrhNVEjQ5Sqh2
    w30tmMG1S/am7FRPk77bbm+0m3t0Rm9WY/9OcPieLk+RZRCD62Rp4GrdUNE/k3ue+XzEDs
    jTR2zIuhAXNjk/xtNrTlmD4JFXncOQmGSlLXDLOSEN/0zmAl469ChMdWLf1VBE7DY8pGZm
    vfZocRMML/Dl7ikzy5BqoJ960JA5PeRBcbaCq77pynEuzeEJdD/OyNU4Qe5fqWInyHvcKW
    2qgBqGLyrpF/RtWWOkTQzVaBhn93kvEP/rDeMy3boGFUByElbZl0PC9GiVy/uPvnRqvMHZ
    E52hiby0LmDcjAL0V7Y91gfysRtL6X62o5BPTzAWi/VE1eW+fRIOVEC3IVo6AbIYflMUUl
    UsySeQovaCQcYiKnVDgqkYdPI+0QV9wzYSGcJj9BXuPg+uj7ROI+Z9uKQErBG0KCv77p1H
    p/EAYaVXVuqXLJJYpKM5Jih9F8JKvw7K5MIvWAQ8OL/gzLnG60RJk/5jRDAglrM5yndLJK
    /SgNnJbsoR2h9JTg378lD2OvpEsZrAwynEe/XCLWFyRKiG7e1KFwNK+BhEsw
X-ME-Proxy: <xmx:qG4ga_WdgXQBG8DWG_mJjD4VlZSzAc4JY_QtTXNDNdKXKbofs6AFPg>
    <xmx:qG4ga-WvuaVJiFwSjghgX20u1iQnoLW8Q_uygig1rZlm4b73JVlvLA>
    <xmx:qG4ga9KC51P1aMYgZYfJeH8NCKSYpP4JceiJjSMuKBv_xQxmD585WA>
    <xmx:qG4ga2A00fVj2dB2Rw-bjqxBNI0jqrcvfBhlJYx_dP9IwjeDA_XqnQ>
    <xmx:qW4ga-vizgcNbeuggncXOEl3QixbXZvao3w7jt4go_QLPTIG8BDjO-QM>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 17:33:12 -0500 (EST)
Date: Mon, 14 Dec 2026 15:33:10 -0700
From: Alex Williamson <alex@shazbot.org>
To: <mhonap@nvidia.com>
Cc: <ankita@nvidia.com>, <icheng@nvidia.com>,
 <satyanarayana.k.v.p@intel.com>, <kjaju@nvidia.com>, <kvm@vger.kernel.org>,
 <linux-cxl@vger.kernel.org>, alex@shazbot.org
Subject: Re: [PATCH v3 1/2] vfio/pci: Find the start of abutting
 capabilities with the same ID
Message-ID: <20261214153310.5e08dec3@shazbot.org>
In-Reply-To: <20261213130236.3683937-2-mhonap@nvidia.com>
References: <20261213130236.3683937-1-mhonap@nvidia.com>
	<20261213130236.3683937-2-mhonap@nvidia.com>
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

On Sun, 13 Dec 2026 18:32:34 +0530
<mhonap@nvidia.com> wrote:

> From: Manish Honap <mhonap@nvidia.com>
> 
> vfio_find_cap_start() walks back through pci_config_map to
> determine the start of a capability. For two capabilities with the
> same ID back to back such as two DVSECs or two Vendor-Specific
> capabilities (PCI_CAP_ID_VNDR), it returns the start of the first one
> for an offset in the second. The header of the second one is then at a
> non-zero offset, and vfio_direct_config_read() returns its Next pointer
> from the device instead of vconfig. The user then follows the physical
> capability chain, which can include the capabilities vfio hides.
> 
> Mark each capability start in a bitmap while vfio_[cap|ecap]_init fill
> the map. The start of an offset is then the last mark at or below it.
> A Next pointer with bits 1:0 set can put two of these capabilities in
> one dword, so vfio_pci_cap_remaining_dword() also ends an access at a
> mark.
> 
> A capability that overlaps an earlier one clears the marks it covers.
> The bytes of the earlier capability past the end of the later one
> would then take the later start and index the permission table of
> their own ID past its end. Map them as PCI_CAP_ID_INVALID_VIRT, so
> that vfio serves them from vconfig.

I don't like this bitmap idea at all.  The cover letter says it
protects against a malformed list or user write.  We have protections
against a malformed list.  We have a loop counter and we have bounds
checks.  Besides, we're walking the capability lists in PCI-core and
building the capability lists, so we need robustness regardless.  If
we're missing a check, add the check.

As for the user writing into the list, we have protections against
that.  The ID is read from the device and the register is defined as
read-only.  The next pointer is virtualized in software.  If there's a
gap in that, fix the gap, don't invent a parallel mechanism to track
capability start markers.

A bitmap of config space is another 512 bytes of bloat, for maybe a
couple handfuls of bits set, on an access that's not a performance path.

> vfio_direct_config_read returns the ID and next bytes for a capability
> from vconfig. vconfig holds these bytes only where the map covers them.
> Three capability lengths come from the device with no minimum. Map at
> least:
> - a word for the Vendor-Specific Capability,
> - a dword for the Vendor-Specific Extended Capability,
> - the header up to Header 2 for a DVSEC.
> 
> Sashiko review and code analysis show that with these minimums, a
> capability at the end of config space can run past pci_config_map and
> vconfig. Hide a capability that runs past config space.

Nak, it should only be truncated.

> Fixes: 89e1f7d4c66d ("vfio: Add PCI device driver")

The patch title doesn't suggest a fix and it's rather hard to pick them
out from the commit log.  I think we're fixing:

 - Back-to-back capabilities with the same ID - though I'd prefer the
   chain walk mechanism.

 - Setting minimums for capabilities where the length is read from
   config space.

 - Truncating (not hiding) capabilities that extend the capability range.

Those clearly map to three separate patches.

> Signed-off-by: Manish Honap <mhonap@nvidia.com>
> ---
>  drivers/vfio/pci/vfio_pci_config.c | 78 +++++++++++++++++++++++-------
>  include/linux/vfio_pci_core.h      |  1 +
>  2 files changed, 61 insertions(+), 18 deletions(-)
> 
> diff --git a/drivers/vfio/pci/vfio_pci_config.c b/drivers/vfio/pci/vfio_pci_config.c
> index 9914f3ac69ae..3cdcf3c9f516 100644
> --- a/drivers/vfio/pci/vfio_pci_config.c
> +++ b/drivers/vfio/pci/vfio_pci_config.c
> @@ -20,6 +20,7 @@
>   * must be negotiated with the underlying OS.
>   */
>  
> +#include <linux/bitmap.h>
>  #include <linux/fs.h>
>  #include <linux/pci.h>
>  #include <linux/uaccess.h>
> @@ -1131,19 +1132,10 @@ int __init vfio_pci_init_perm_bits(void)
>  
>  static int vfio_find_cap_start(struct vfio_pci_core_device *vdev, int pos)
>  {
> -	u8 cap;
> -	int base = (pos >= PCI_CFG_SPACE_SIZE) ? PCI_CFG_SPACE_SIZE :
> -						 PCI_STD_HEADER_SIZEOF;
> -	cap = vdev->pci_config_map[pos];
> -
> -	if (cap == PCI_CAP_ID_BASIC)
> +	if (vdev->pci_config_map[pos] == PCI_CAP_ID_BASIC)
>  		return 0;
>  
> -	/* XXX Can we have to abutting capabilities of the same type? */
> -	while (pos - 1 >= base && vdev->pci_config_map[pos - 1] == cap)
> -		pos--;
> -
> -	return pos;
> +	return find_last_bit(vdev->pci_config_cap_starts, pos + 1);
>  }
>  
>  static int vfio_msi_config_read(struct vfio_pci_core_device *vdev, int pos,
> @@ -1353,7 +1345,7 @@ static int vfio_cap_len(struct vfio_pci_core_device *vdev, u8 cap, u8 pos)
>  		if (ret)
>  			return pcibios_err_to_errno(ret);
>  
> -		return byte;

		/* enforce minimum cap length for sizes read from device */

> +		return max_t(int, byte, PCI_CAP_FLAGS);
>  	case PCI_CAP_ID_EXP:
>  		if (pdev->cfg_size > PCI_CFG_SPACE_SIZE) {
>  			/* Test for extended capabilities */
> @@ -1410,7 +1402,7 @@ static int vfio_ext_cap_len(struct vfio_pci_core_device *vdev, u16 ecap, u16 epo
>  		if (ret)
>  			return pcibios_err_to_errno(ret);
>  
> -		return PCI_VNDR_HEADER_LEN(dword);

		ditto

> +		return max_t(int, PCI_VNDR_HEADER_LEN(dword), PCI_CAP_SIZEOF);
>  	case PCI_EXT_CAP_ID_VC:
>  	case PCI_EXT_CAP_ID_VC9:
>  	case PCI_EXT_CAP_ID_MFVC:
> @@ -1467,7 +1459,8 @@ static int vfio_ext_cap_len(struct vfio_pci_core_device *vdev, u16 ecap, u16 epo
>  		ret = pci_read_config_dword(pdev, epos + PCI_DVSEC_HEADER1, &dword);
>  		if (ret)
>  			return pcibios_err_to_errno(ret);
> -		return PCI_DVSEC_HEADER1_LEN(dword);

		ditto

> +		return max_t(int, PCI_DVSEC_HEADER1_LEN(dword),
> +			     PCI_DVSEC_HEADER2 + 2);
>  	default:
>  		pci_warn(pdev, "%s: unknown length for PCI ecap %#x@%#x\n",
>  			 __func__, ecap, epos);
> @@ -1534,10 +1527,31 @@ static int vfio_fill_vconfig_bytes(struct vfio_pci_core_device *vdev,
>  	return ret;
>  }
>  
> +static void vfio_fill_cap_map(struct vfio_pci_core_device *vdev, int pos,
> +			      int len, u8 id)
> +{
> +	u8 *map = vdev->pci_config_map;
> +	u8 old = map[pos + len - 1];
> +	int i;
> +
> +	bitmap_clear(vdev->pci_config_cap_starts, pos, len);
> +	__set_bit(pos, vdev->pci_config_cap_starts);
> +	memset(map + pos, id, len);
> +
> +	if (old == PCI_CAP_ID_BASIC || old >= PCI_CAP_ID_INVALID_VIRT)
> +		return;
> +
> +	/* Serve the rest of a capability overlapped here from vconfig */
> +	for (i = pos + len; i < vdev->pdev->cfg_size && map[i] == old &&
> +	     !test_bit(i, vdev->pci_config_cap_starts); i++)
> +		map[i] = PCI_CAP_ID_INVALID_VIRT;
> +}
> +
>  static int vfio_cap_init(struct vfio_pci_core_device *vdev)
>  {
>  	struct pci_dev *pdev = vdev->pdev;
>  	u8 *map = vdev->pci_config_map;
> +	int end = min_t(int, pdev->cfg_size, PCI_CFG_SPACE_SIZE);
>  	u16 status;
>  	u8 pos, *prev, cap;
>  	int loops, ret, caps = 0;
> @@ -1586,6 +1600,12 @@ static int vfio_cap_init(struct vfio_pci_core_device *vdev)
>  			}
>  		}
>  
> +		if (pos + len > end) {
> +			pci_warn(pdev, "%s: cap %#x@%#x runs past config space\n",
> +				 __func__, cap, pos);
> +			len = 0;
> +		}

This can cause visible changes to existing devices, len = end - pos.  No warning.

> +
>  		if (!len) {
>  			pci_dbg(pdev, "%s: hiding cap %#x@%#x\n", __func__,
>  				cap, pos);
> @@ -1605,7 +1625,7 @@ static int vfio_cap_init(struct vfio_pci_core_device *vdev)
>  
>  		BUILD_BUG_ON(PCI_CAP_ID_MAX >= PCI_CAP_ID_INVALID_VIRT);
>  
> -		memset(map + pos, cap, len);
> +		vfio_fill_cap_map(vdev, pos, len, cap);

I prefer the walk solution.

>  		ret = vfio_fill_vconfig_bytes(vdev, pos, len);
>  		if (ret)
>  			return ret;
> @@ -1663,6 +1683,12 @@ static int vfio_ecap_init(struct vfio_pci_core_device *vdev)
>  			}
>  		}
>  
> +		if (epos + len > pdev->cfg_size) {
> +			pci_warn(pdev, "%s: ecap %#x@%#x runs past config space\n",
> +				 __func__, ecap, epos);
> +			len = 0;
> +		}

Ditto

> +
>  		if (!len) {
>  			pci_dbg(pdev, "%s: hiding ecap %#x@%#x\n",
>  				__func__, ecap, epos);
> @@ -1698,7 +1724,7 @@ static int vfio_ecap_init(struct vfio_pci_core_device *vdev)
>  		 */
>  		BUILD_BUG_ON(PCI_EXT_CAP_ID_MAX >= PCI_CAP_ID_INVALID_VIRT);
>  
> -		memset(map + epos, ecap, len);
> +		vfio_fill_cap_map(vdev, epos, len, ecap);
>  		ret = vfio_fill_vconfig_bytes(vdev, epos, len);
>  		if (ret)
>  			return ret;
> @@ -1750,6 +1776,7 @@ static const struct pci_device_id known_bogus_vf_intx_pin[] = {
>  int vfio_config_init(struct vfio_pci_core_device *vdev)
>  {
>  	struct pci_dev *pdev = vdev->pdev;
> +	unsigned long *cap_starts;
>  	u8 *map, *vconfig;
>  	int ret;
>  
> @@ -1769,8 +1796,16 @@ int vfio_config_init(struct vfio_pci_core_device *vdev)
>  		return -ENOMEM;
>  	}
>  
> +	cap_starts = bitmap_zalloc(pdev->cfg_size, GFP_KERNEL_ACCOUNT);
> +	if (!cap_starts) {
> +		kfree(vconfig);
> +		kfree(map);
> +		return -ENOMEM;
> +	}

I'd prefer we not.  Thanks,

Alex

> +
>  	vdev->pci_config_map = map;
>  	vdev->vconfig = vconfig;
> +	vdev->pci_config_cap_starts = cap_starts;
>  
>  	memset(map, PCI_CAP_ID_BASIC, PCI_STD_HEADER_SIZEOF);
>  	memset(map + PCI_STD_HEADER_SIZEOF, PCI_CAP_ID_INVALID,
> @@ -1849,6 +1884,8 @@ int vfio_config_init(struct vfio_pci_core_device *vdev)
>  	vdev->pci_config_map = NULL;
>  	kfree(vconfig);
>  	vdev->vconfig = NULL;
> +	bitmap_free(cap_starts);
> +	vdev->pci_config_cap_starts = NULL;
>  	return pcibios_err_to_errno(ret);
>  }
>  
> @@ -1858,6 +1895,8 @@ void vfio_config_free(struct vfio_pci_core_device *vdev)
>  	vdev->vconfig = NULL;
>  	kfree(vdev->pci_config_map);
>  	vdev->pci_config_map = NULL;
> +	bitmap_free(vdev->pci_config_cap_starts);
> +	vdev->pci_config_cap_starts = NULL;
>  	if (vdev->msi_perm) {
>  		free_perm_bits(vdev->msi_perm);
>  		kfree(vdev->msi_perm);
> @@ -1875,8 +1914,11 @@ static size_t vfio_pci_cap_remaining_dword(struct vfio_pci_core_device *vdev,
>  	u8 cap = vdev->pci_config_map[pos];
>  	size_t i;
>  
> -	for (i = 1; (pos + i) % 4 && vdev->pci_config_map[pos + i] == cap; i++)
> -		/* nop */;
> +	for (i = 1; (pos + i) % 4; i++) {
> +		if (vdev->pci_config_map[pos + i] != cap ||
> +		    test_bit(pos + i, vdev->pci_config_cap_starts))
> +			break;
> +	}
>  
>  	return i;
>  }
> diff --git a/include/linux/vfio_pci_core.h b/include/linux/vfio_pci_core.h
> index 2f3fa2787737..3f7ab61050c6 100644
> --- a/include/linux/vfio_pci_core.h
> +++ b/include/linux/vfio_pci_core.h
> @@ -107,6 +107,7 @@ struct vfio_pci_core_device {
>  	bool			virq_disabled;
>  	bool			bardirty;
>  	u8			*pci_config_map;
> +	unsigned long		*pci_config_cap_starts;
>  	u8			*vconfig;
>  	struct perm_bits	*msi_perm;
>  	spinlock_t		irqlock;

