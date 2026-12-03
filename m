Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796259530;
	b=sS097V6qHO3Pi+4XJFDQHsBW9OAlxXV7Z/KF5JJcQHoFh13klCJugLKdseWfFRqIzlIu
	 JzQ4j9m/J0XD+L7J+hXYFua90yYjwQSaEjpYWqtlt8J7PzsHKkuJvyD3nruo0QHat9bM/
	 HdxPw/eUCJDu+OhzWKxLcf9RyLWwU7Lk/VcZuCS56BwH/HFVzA4nZpmJ7AxbMSMyDMgQl
	 FqOU981uBr48i3iLhZsn4QI/LfuywK1DOwt4DCi9sk4ykQnpdmb56BnkglPkoZq6oh7/0
	 cyeuGTcKP2SXGmLy3uRI03q7ypHtesx+OLChu6O3zmHkuCGy8r0UHl6IvPV8zScePEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259530;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+WRb14fOIaidQoPaZ/pHXIzOS1pKpVJL/6lhNGX0ZbY=;
	b=o3OfcNaV9LclkvJI/3JLSOmwxYd47FVSCnMRYz77MxV0pZpey6Tkx5PeiFAzr3GF+U9u
	 E3Sgmy7dZ/PzjnMhBjHKIQeKCOG+dV2ovJwC6alcEtBUg63Kv8qUwOTev5V88Tq5Xv1mp
	 1tGKPJGAsq+usbJjTSrf7COKj63OJhGqrE05+Df03kEIBk72kKCxuTUVxjDhJXdiYme0P
	 uMRjwweeVbOMLS6DgcoNSZ0yyUhBetcgELtqIHmSNKod1TaauMBlwqGIdoqUw9Gl5fC7X
	 Tql20EW3HUadGBtY5NZog3IeqxQVZo2BL7CkPjGhYFakuStdj3iXzZVFg9Ooy+ODVJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n15fu+RI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E95606A322
	for <linux-cxl@vger.kernel.org>; Thu,  3 Dec 2026 00:58:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n15fu+RI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C95371F00893;
	Thu,  3 Dec 2026 00:58:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796259529;
	bh=+WRb14fOIaidQoPaZ/pHXIzOS1pKpVJL/6lhNGX0ZbY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=n15fu+RI7TO6r+pvjV0ix4ZMHgQ0NaNBK+MMIaWqZJr6h2nLqe4Cij3CY7CP+/S6J
	 HnpfIK2BbV8dpw597jdk6sIMfg/Vk5GHKZsbX/o+BjdxYjqOt84KiXVmni6dNaeOyJ
	 +/Mhk/ur1wDs2Q1BPFcBb4HdpuJ4I4AG68bwx1zn0Nbxh1KY5gEQKkhsze9/WFBHQs
	 KGXeLoRBB5r3AWLLpQuj53TP7PhZKnl1oHK+I6lCP/kQWfpVyVJPfiUDUp0l86oLWe
	 fxQnNNVas48QKIRYsLZhD8NOuYJIgxd7ROraS1sS5ut/YYhXFCjrOAAvgHMyTXpJMv
	 fOQHQeEsXFHxA==
Date: Thu, 3 Dec 2026 00:58:44 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Anisa Su <anisa.su887@gmail.com>
Cc: Davidlohr Bueso <dave@stgolabs.net>, mst@redhat.com,
 junjie.cao@linux.dev, qemu-devel@nongnu.org, linux-cxl@vger.kernel.org
Subject: Re: [PATCH 2/4] hw/cxl: Fix CEL command effect bit positions
Message-ID: <20261203005844.75b085ee@jic23-hlaptop>
In-Reply-To: <aw9NvUlRNIfs21rM@cxlqual>
References: <20261130154517.3480390-1-dave@stgolabs.net>
	<20261130154517.3480390-3-dave@stgolabs.net>
	<aw9NvUlRNIfs21rM@cxlqual>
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

On Wed, 2 Dec 2026 07:44:13 +0900
Anisa Su <anisa.su887@gmail.com> wrote:

> On Mon, Nov 30, 2026 at 07:45:15AM -0800, Davidlohr Bueso wrote:
> > The command effects from bit 7 onwards are off by one, and one of them
> > is there twice. Per CXL r4.0 Table 8-254 (CEL Entry Structure), bit 7
> > is Secondary Mailbox Supported, bit 8 Request Abort Background
> > Operation Supported, bit 9 CEL[11:10] Valid, and bits 10 and 11 the
> > configuration changes after a Conventional and after a CXL Reset.
> > 
> > As a result every abortable background command advertised Secondary
> > Mailbox Supported instead, so software could not find out that Request
> > Abort Background Operation applies to it, and the FM DCD commands set
> > the reserved bit 12.
> > 
> > Fixes: 98cbac128f1c ("hw/cxl: Support aborting background commands")
> > Fixes: 1befc7bde30d ("hw/cxl: mailbox-utils: 0x5602 - FMAPI Set DC Region Config")
> > Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>  
> 
> Thanks for fixing.
> Reviewed-by: Anisa Su <anisa.su@samsung.com>

FWIW I've been messing with a large LLM test harness and I told it
to poke the CEL.  Found this one and then verified your patch fixed it.

So
Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

The testing found a bunch more bugs but not in this area of the code.
I'll post fixes in next few days for those.


> > ---
> >  include/hw/cxl/cxl_mailbox.h | 11 +++++------
> >  1 file changed, 5 insertions(+), 6 deletions(-)
> > 
> > diff --git a/include/hw/cxl/cxl_mailbox.h b/include/hw/cxl/cxl_mailbox.h
> > index a05d7cb5b7d1..752758219792 100644
> > --- a/include/hw/cxl/cxl_mailbox.h
> > +++ b/include/hw/cxl/cxl_mailbox.h
> > @@ -15,11 +15,10 @@
> >  #define CXL_MBOX_IMMEDIATE_LOG_CHANGE (1 << 4)
> >  #define CXL_MBOX_SECURITY_STATE_CHANGE (1 << 5)
> >  #define CXL_MBOX_BACKGROUND_OPERATION (1 << 6)
> > -#define CXL_MBOX_BACKGROUND_OPERATION_ABORT (1 << 7)
> > -#define CXL_MBOX_SECONDARY_MBOX_SUPPORTED (1 << 8)
> > -#define CXL_MBOX_REQUEST_ABORT_BACKGROUND_OP_SUPPORTED (1 << 9)
> > -#define CXL_MBOX_CEL_10_TO_11_VALID (1 << 10)
> > -#define CXL_MBOX_CONFIG_CHANGE_CONV_RESET (1 << 11)
> > -#define CXL_MBOX_CONFIG_CHANGE_CXL_RESET (1 << 12)
> > +#define CXL_MBOX_SECONDARY_MBOX_SUPPORTED (1 << 7)
> > +#define CXL_MBOX_BACKGROUND_OPERATION_ABORT (1 << 8)
> > +#define CXL_MBOX_CEL_10_TO_11_VALID (1 << 9)
> > +#define CXL_MBOX_CONFIG_CHANGE_CONV_RESET (1 << 10)
> > +#define CXL_MBOX_CONFIG_CHANGE_CXL_RESET (1 << 11)
> >  
> >  #endif
> > -- 
> > 2.39.5
> >   
> 

