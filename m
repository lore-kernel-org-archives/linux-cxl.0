Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797031905;
	b=zqrPmSgg8fSbIb6o05HNf6u/RVxw4BWdZC3SHQVfLbDCNSEbYmd1U5c5q1dgYQrF5dYw
	 U0mknNyyLU7Bo2v8RrVP5PQgyXOlw2FhffXLpqwh3bgddJRt3Ol9HefsFO2PzHK09nJOt
	 WjlNWNOqnr454ZWxypZwRhpChYZnnwh76uAMMWFXgjYxJ52ZWIjsOT5B1SSevkBBb13F0
	 xcoulG3u/9yJsoYJA25TNGXAf/F7epovdcL6sSHbt96+ad7TvAp3PYqpqrgMcIEYwQ2lq
	 SLE+sxk+Fo0Vl7+Q42ftkQewt7aJmI7kjEwP/0xLIEAw2cHq0Ycs784kW2pbyyuASPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797031905;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WZSfa36ptvXgBvbEV+gA+nFwiCA1UAmoV1qGxBnL3FY=;
	b=IVyf4Gu3TwFDHGsqSt/NgNV2sPvuJSZjASR6OaCEWhTja0S8Uu2UPxPFUNYgqQnHdLYz
	 WbqD/BerQs5iJlWPJvvoeBa0QlrNA6xv8QIL07A5evzj9vILCbX1dJeRsAD5xZg49rmvm
	 6dLMffgpN/7hlgKZXeMFS2oCa4GGXuGEAf3xvDH4o7ir5Pg5UixsZkdjAWbN4f20EAqBw
	 F2L4USRYhWAX+50X/DCGBaTX0RvjCvePAm4duVlOYnemxVPj7lUzn3DAh9IOSNJLoe950
	 rCsB873bsp0awFhOTCAUVEzNqXKyjdt0SBuxMJKZZk5piqeJEqmf+xRxCSGPYKiix5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U/rp9teU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25140606A31A
	for <linux-cxl@vger.kernel.org>; Fri, 11 Dec 2026 23:31:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U/rp9teU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 078CB1F01562;
	Fri, 11 Dec 2026 23:31:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797031904;
	bh=WZSfa36ptvXgBvbEV+gA+nFwiCA1UAmoV1qGxBnL3FY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=U/rp9teULZHsTmhClBdnCMEOWgPat7WlIyL/xrw95zUgs7MpNvCvEVnGeR8A48wdb
	 iWFJtfZPrqeMD7uHVjBab8cVH5zu2ws0bFn4LZwpI0+k2a+YmzvcVSAIGVxncXageX
	 7uxPydXiTIEbvZQE/eLEKB39Ahtwm6txBrxP6nHovntlQnaoy2wX1VkRLN6gph48ef
	 mqv4NUgENTrtsKXUWlDbqjrQrXV4r2KqQbXwp89j7jFhm63di0KvFjdkgpNfMlui+t
	 aJQLwz+3Mz0Eanw3dxagZbi2VF90F4lblGtB9SZipkYajLTcmZdFUVjaCFUl+E1KSa
	 RbPY36s7pvl+w==
Date: Fri, 11 Dec 2026 23:31:39 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Dave Jiang <dave.jiang@intel.com>
Cc: Alison Schofield <alison.schofield@intel.com>, Davidlohr Bueso
 <dave@stgolabs.net>, Vishal Verma <vishal.l.verma@intel.com>, Ira Weiny
 <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>, Richard Cheng
 <icheng@nvidia.com>, Ben Cheatham <benjamin.cheatham@amd.com>,
 linux-cxl@vger.kernel.org
Subject: Re: [PATCH] cxl/region: Remove the AUTO_STAGED endpoint decoder
 state
Message-ID: <20261211233139.6966e94f@jic23-hlaptop>
In-Reply-To: <0e0c4ec6-9fc4-4160-8d84-6d24fd7d161d@intel.com>
References: <20261201201413.505714-1-alison.schofield@intel.com>
	<0e0c4ec6-9fc4-4160-8d84-6d24fd7d161d@intel.com>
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

On Tue, 1 Dec 2026 13:52:34 -0700
Dave Jiang <dave.jiang@intel.com> wrote:

> On 12/1/26 1:14 PM, Alison Schofield wrote:
> > Dan added a new decoder state, AUTO_STAGED, to trigger cleanup when
> > an endpoint decoder was unregistered while waiting for its peers.
> > The cleanup used cxled->pos to find the target entry.
> > 
> > Since commit cbda6a2c2bec ("cxl/region: Fix out-of-bounds access in
> > cxl_cancel_auto_attach()"), the cleanup scans for the decoder pointer
> > and no longer depends on cxled->pos.
> > 
> > Dave Jiang [1] reported a use-after-free during region teardown
> > because AUTO_STAGED is lost when an upstream attach fails and unwinds.
> > That prompted another look at the state. The scan already determines
> > whether there is a target entry to remove, so AUTO_STAGED is redundant.
> > 
> > Drop the state and run the lookup when an AUTO decoder is unregistered
> > with no cxld->region. This covers both decoders waiting for peers
> > (Dan's case) and decoders left in the array after unwind (Dave's case).
> > 
> > [1] https://patch.msgid.link/20261120181228.1466310-1-dave.jiang@intel.com
> > 
> > Fixes: 87805c32e6ad ("cxl/region: Fix use-after-free from auto assembly failure")
> > Signed-off-by: Alison Schofield <alison.schofield@intel.com>  
> 
> Reviewed-by: Dave Jiang <dave.jiang@intel.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
