Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796259587;
	b=nTox5Z17P7is1lLY65D0tOOuMq1+ScbzeY/pWAF96xBGPtbgKs0li8nuZtcRmIHlrdhs
	 Cg9H2ma2ibKt0CUPY1ZyRNz7NmBZukO/Ma++5ga26q5vTwl0lRyfg/yuzwBLteEOlka2z
	 //R7+MPnC8dEJ2DYNSBPJduftBh6+5dkNATLfeCAMvZSCgXF6atCYPORXRTQ7TlmuAct2
	 8giazRQLSILVP4NRNa+8UeQUZMNpsjRPGLWBtXjkNHpyIMCJAD5JXMmmmOshsWQlXELso
	 N1KPA5AzHesfVNOLhz9eXl1lxmA3z/mlZ3ojdvgk3/yMOpCuiI96z927T7DmVqiiEPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259587;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JMhBw141ttNKr9T30EoUfY5tZKozottvzR5HK7ADKVw=;
	b=5StBCThq+P7Kb9/mNVFSXorWt3QRiXacR/gApCNiQ7y4+6sqIkU34H/h1IEyHgQnaUWz
	 WYBOVIjl0O1AU9eWTXKLayRTETq/plpmgTXUoneKnGe6oynxpTdngTBtnjRLa+5iGet82
	 1KyPvnTvEoNnBeUOEbmfbilAgMPNiry0Qmh4i/k1EHbTOsMMGczZjklWV67i4qbL4RcM0
	 Rda65gX+dmkYyNtP/+sJpefPoSw94vRysj2wJ5dD7V8ywkZRYMFkWYgbIz1ujkWqzZFN2
	 GyVnowIv6+HLM/SsKNpdbx+qJZqBuDdmO9lSgFeTfiQ4svPa/xWRPQ/EhZvIVCHjrSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jLrqIGQ+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B7C6606A32C
	for <linux-cxl@vger.kernel.org>; Thu,  3 Dec 2026 00:59:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jLrqIGQ+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F27E11F000C1;
	Thu,  3 Dec 2026 00:59:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796259587;
	bh=JMhBw141ttNKr9T30EoUfY5tZKozottvzR5HK7ADKVw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jLrqIGQ+w0FD342X4kQpv4LxSxF8qaQN3eGMIEFN14qjlEgR3CObC9YeNbfyeIk+D
	 bLoQnRBHr20Y5w/MjkePDdRWVB5pX6rda0bLE4hv+SiayEOIIiNEFEl1yv3cP1bsHU
	 R3k49G71VrI4cP17V2JYjcS28Gu9dl9VBbDHAFB59Wf4iwnR1wPLMOH9ciJS7+cW6I
	 SMuT8cgMY0/6wRijX9iw3sGpbIuW8aY8b+ZyZJI3JpobEKYT4YYDRFbhfJDbEczT3M
	 YP8/alhBMsozSgiH8xkNvcrUjbdQxIscFEiYXNBRR91z45HwJoRZ8UhPGg6mWwBodf
	 3STGfgf2B47BQ==
Date: Thu, 3 Dec 2026 00:59:42 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Anisa Su <anisa.su887@gmail.com>
Cc: Davidlohr Bueso <dave@stgolabs.net>, mst@redhat.com,
 junjie.cao@linux.dev, qemu-devel@nongnu.org, linux-cxl@vger.kernel.org
Subject: Re: [PATCH 3/4] hw/cxl: Set CEL[11:10] Valid for the FM DCD
 commands
Message-ID: <20261203005942.46b52f79@jic23-hlaptop>
In-Reply-To: <aw9XXfR26uLdgQ4h@cxlqual>
References: <20261130154517.3480390-1-dave@stgolabs.net>
	<20261130154517.3480390-4-dave@stgolabs.net>
	<aw9XXfR26uLdgQ4h@cxlqual>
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

On Wed, 2 Dec 2026 08:25:17 +0900
Anisa Su <anisa.su887@gmail.com> wrote:

> On Mon, Nov 30, 2026 at 07:45:16AM -0800, Davidlohr Bueso wrote:
> > Set DC Region Configuration, Initiate Dynamic Capacity Add and Initiate
> > Dynamic Capacity Release report a configuration change after a
> > Conventional and after a CXL Reset, bits 10 and 11 of their command
> > effects. Per CXL r4.0 Table 8-254 (CEL Entry Structure) those two bits
> > are only valid when bit 9, CEL[11:10] Valid, is set as well.
> > 
> > Fixes: 1befc7bde30d ("hw/cxl: mailbox-utils: 0x5602 - FMAPI Set DC Region Config")
> > Fixes: 42cbc937d4f6 ("hw/cxl: mailbox-utils: 0x5604 - FMAPI Initiate DC Add")
> > Fixes: fdd48ce20ce1 ("hw/cxl: mailbox-utils: 0x5605 - FMAPI Initiate DC Release")
> > Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>  
> 
> Thanks for fixing.
> Reviewed-by: Anisa Su <anisa.su@samsung.com>
This one I don't yet have a test harness around but it's on the todo list.
In meantime indeed obviously correct!

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> > ---
> >  hw/cxl/cxl-mailbox-utils.c | 3 +++
> >  1 file changed, 3 insertions(+)
> > 
> > diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
> > index cbd6ebf9fea2..5d225ff4dd28 100644
> > --- a/hw/cxl/cxl-mailbox-utils.c
> > +++ b/hw/cxl/cxl-mailbox-utils.c
> > @@ -4571,6 +4571,7 @@ static const struct cxl_cmd cxl_cmd_set_fm_dcd[256][256] = {
> >      [FMAPI_DCD_MGMT][SET_DC_REGION_CONFIG] = { "SET_DC_REGION_CONFIG",
> >          cmd_fm_set_dc_region_config, 16,
> >          (CXL_MBOX_CONFIG_CHANGE_COLD_RESET |
> > +         CXL_MBOX_CEL_10_TO_11_VALID |
> >           CXL_MBOX_CONFIG_CHANGE_CONV_RESET |
> >           CXL_MBOX_CONFIG_CHANGE_CXL_RESET |
> >           CXL_MBOX_IMMEDIATE_CONFIG_CHANGE |
> > @@ -4580,6 +4581,7 @@ static const struct cxl_cmd cxl_cmd_set_fm_dcd[256][256] = {
> >      [FMAPI_DCD_MGMT][INITIATE_DC_ADD] = { "INIT_DC_ADD",
> >          cmd_fm_initiate_dc_add, ~0,
> >          (CXL_MBOX_CONFIG_CHANGE_COLD_RESET |
> > +        CXL_MBOX_CEL_10_TO_11_VALID |
> >          CXL_MBOX_CONFIG_CHANGE_CONV_RESET |
> >          CXL_MBOX_CONFIG_CHANGE_CXL_RESET |
> >          CXL_MBOX_IMMEDIATE_CONFIG_CHANGE |
> > @@ -4587,6 +4589,7 @@ static const struct cxl_cmd cxl_cmd_set_fm_dcd[256][256] = {
> >      [FMAPI_DCD_MGMT][INITIATE_DC_RELEASE] = { "INIT_DC_RELEASE",
> >          cmd_fm_initiate_dc_release, ~0,
> >          (CXL_MBOX_CONFIG_CHANGE_COLD_RESET |
> > +         CXL_MBOX_CEL_10_TO_11_VALID |
> >           CXL_MBOX_CONFIG_CHANGE_CONV_RESET |
> >           CXL_MBOX_CONFIG_CHANGE_CXL_RESET |
> >           CXL_MBOX_IMMEDIATE_CONFIG_CHANGE |
> > -- 
> > 2.39.5
> >   
> 

