Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796259717;
	b=fKoqrVm13/WMo+P1rKsWcBmoCKC/1Xz2uNulLcY6DIbGv5tVRBzUd0d/9cvYtB9nh7YR
	 aDLytY9WXG8eaqsT+MpEDeyCHslRtEUsKXHbIWrYS2Fsw50w0TZeJeXmx/k7rcPgagkIS
	 +MbQNpldGnfHRoNRu4fCHln9eQ78N2S0ooiCuVrMROyIOdoBJys6crLnPc4gb8kA9DVzq
	 onGwB+0AxICvAbhadUOp9FQ/jRRCgG4Mn9MIqScEd/P+Gl1Yq1rWwXFhhKgDZt41+vhDu
	 0pDr5QQqab2JwvmhviRhTkgwvku2quXMZrlDMlmxVkwguMSRlh1NIH16PBZ31RHGoVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259717;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nvd4uG0lDcyEfLjM0kk945k91lIRSMDiALt2y/Gwuok=;
	b=OUDa86+tNT1hWTvvch+Gs5Gnk9/uNYf30c95G7VdX6yaxQCjLnPq2WtUdmp9cc+bcv0P
	 IXML0OwPsApRR6gGTXifxqGwDj3DwtHhqigJEkRG2FnH3pa8jgUTTj4oDQ66fOgnOJ4n5
	 mCHQ336kDaTV/DXilUT0m7jaz7oUH6qEKX5uJsjz03jB94qLzwlbnIRn2pk+g9QARpOIA
	 upl8Plivzjg6B17OA6rLlI31/c9G5sqx0yKgF34lK6Bg7tMhj0+eHUo42IBLu1DJwxVu2
	 QIkV25SLQcLRdOAOUziGzbg+O3v4EO3YtrDrSNq2/aV+GQPCbwupx/HqAmhSORHFQjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z5uMfuLv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E833606A322
	for <linux-cxl@vger.kernel.org>; Thu,  3 Dec 2026 01:01:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z5uMfuLv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32CD01F000C1;
	Thu,  3 Dec 2026 01:01:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796259717;
	bh=nvd4uG0lDcyEfLjM0kk945k91lIRSMDiALt2y/Gwuok=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Z5uMfuLvaYRJX+v+S09UUupOQRVocq9tlIpNC4q7eqUqxfVELML78T9+vDc/tRe+v
	 titlVn31JNATK3rOFu+1qvlFUH/PMHA5kFz65qYi9jeDzAQHdjSBwRigHcKhyRs0OS
	 Zx0ZgVL2W28n3It+XBMiEE/Zs73XEaAFs1kmGws3qr4WKp3/eOlNVbqKbu0JxQoE7y
	 j6IZvk0UiHHnIBokKO3aTwvEp+/4LhAyMV3tu0EIIA4FSKD8NnuEIJWKRa6kLEm+zV
	 Gnpi1kjH5v8Xu4/x/SQyXKmg2Sf7KDCNEBPKJfkLlkVpoPFHhwqHTFYzc6ah/7GJDQ
	 gQrikuwH0NyZQ==
Date: Thu, 3 Dec 2026 01:01:51 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Anisa Su <anisa.su887@gmail.com>
Cc: Davidlohr Bueso <dave@stgolabs.net>, mst@redhat.com,
 junjie.cao@linux.dev, qemu-devel@nongnu.org, linux-cxl@vger.kernel.org
Subject: Re: [PATCH 4/4] hw/cxl: Fix out of bounds read of the CEL in Get
 Log
Message-ID: <20261203010151.5ff94d0a@jic23-hlaptop>
In-Reply-To: <axCRgxV6Mc1Zuxop@cxlqual>
References: <20261130154517.3480390-1-dave@stgolabs.net>
	<20261130154517.3480390-5-dave@stgolabs.net>
	<axCRgxV6Mc1Zuxop@cxlqual>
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

On Thu, 3 Dec 2026 06:45:39 +0900
Anisa Su <anisa.su887@gmail.com> wrote:

> On Mon, Nov 30, 2026 at 07:45:17AM -0800, Davidlohr Bueso wrote:
> > Get Log treats the Offset of a Command Effects Log request as a number
> > of entries, not of bytes: it is added to a pointer to the four byte
> > entries. It is then checked, as bytes, against the size of the whole
> > cel_log array, when the log is only as large as the entries built for
> > the CCI, which is what Get Supported Logs reports.
> >   
> I was somewhat thrown off by "It is then checked, as bytes..." since
> that check comes before the offset calculation. If there is a v2, the 2 issues
> can be distinguished more clearly:
> 
> Two issues in Get Log currently return the wrong entries and permit out of
> bounds reads.
> 
> First, CXL r4.0 Section 8.2.10.5.2 requires returning invalid input "if
> the offset or length fields attempt to access beyond the size of the log
> as reported by Get Supported Logs". Currently, the check compares offset +
> length against the whole cel_log array instead of the log actually built for
> this CCI, which permits reads past the end of the log.
> 
> Second, the log is copied incorrectly to the return payload. Offset is a
> byte count, but gets added to cci->cel_log, a pointer to four
> byte entries without a cast to uint8_t*, resulting in the offset being treated
> as a number of entries. This returns the wrong data for any offset but zero
> and the guest can read up to four times the cel_log array.
> 
> Check the actual size of the log and calculate the offset in bytes.
> 
> > So a read at any Offset but zero returns the wrong data, one beyond the
> > log succeeds when the spec asks for Invalid Input, and the guest can
> > read up to four times the size of the array, most of it past its end.
> > 
> > Use the Offset in bytes, and check it against the size of the log.
> > 
> > Fixes: 056172691bbf ("hw/cxl/device: Add log commands (8.2.9.4) + CEL")
> > Fixes: a3de73c2a835 ("hw/cxl: Avoid accesses beyond the end of cel_log.")
> > Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>  
> 
> Reviewed-by: Anisa Su <anisa.su@samsung.com>

One of these I'd already caught with the harness and it got the other
when I told it to sniff around CEL a bit more.
So
Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

I think it is perhaps worth a v2 for Anisa's commit text rewrite.
With that, Michael if you an pick these up directly that would be great!

Thanks,

Jonathan
> > ---
> >  hw/cxl/cxl-mailbox-utils.c | 11 ++++++-----
> >  1 file changed, 6 insertions(+), 5 deletions(-)
> > 
> > diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
> > index 5d225ff4dd28..f2dfdb9ca4eb 100644
> > --- a/hw/cxl/cxl-mailbox-utils.c
> > +++ b/hw/cxl/cxl-mailbox-utils.c
> > @@ -1206,18 +1206,19 @@ static CXLRetCode cmd_logs_get_log(const struct cxl_cmd *cmd,
> >       *   fields attempt to access beyond the size of the log as reported by Get
> >       *   Supported Log.
> >       *
> > -     * Only valid for there to be one entry per opcode, but the length + offset
> > -     * may still be greater than that if the inputs are not valid and so access
> > -     * beyond the end of cci->cel_log.
> > +     * The log is as large as the entries built for this CCI, which is what
> > +     * Get Supported Logs reports, not the cel_log array that holds them.
> >       */
> > -    if ((uint64_t)get_log->offset + get_log->length >= sizeof(cci->cel_log)) {
> > +    if ((uint64_t)get_log->offset + get_log->length >
> > +        sizeof(cci->cel_log[0]) * cci->cel_size) {
> >          return CXL_MBOX_INVALID_INPUT;
> >      }
> >  
> >      /* Store off everything to local variables so we can wipe out the payload */
> >      *len_out = get_log->length;
> >  
> > -    memmove(payload_out, cci->cel_log + get_log->offset, get_log->length);
> > +    memmove(payload_out, (uint8_t *)cci->cel_log + get_log->offset,
> > +            get_log->length);
> >  
> >      return CXL_MBOX_SUCCESS;
> >  }
> > -- 
> > 2.39.5
> >   
> 

