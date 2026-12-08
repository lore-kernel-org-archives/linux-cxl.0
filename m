Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693959;
	b=bmokdE1Sv/mEwQ3mWKfWOu+7gBBQvLCYv7v36/N0rKbzNXnHNlrylBltdO9DnRzRRip6
	 IFbi0FvLXWBvCrz/QRO92sQ2zTSncGhYVf/VgxQsxYKYWgN7M+nufqgEmwCnzBCwHl7L1
	 KunPlBbJm1NQ8yHjHgpmDB46PWyQRxzD59UasnsxpVjkCSvI3xVyLOEv8jm3FQMaMNsYg
	 nNoCeoh03JBbCY5f6XTxsuDQzJlRcWo9yF/4ifS2hyQtp35ppcx2ep/6e7SmNaAsS3RV6
	 UfWM8QjMLWva8nGb41vX62mnrDA3+Udi6oV/1z8snns7GZ9m25VEig2ltHm4eTIUCMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KTU1LxdeZDZpOvJ1HrvxlYevUP7E/Bj87GapRSq9w/8=;
	b=sUVKlmcv1dv+V4mkQKGBPOO87KOvWUDbZZ/V3gzcTrXtogd1X53a8nWaulVdTnQwRIoS
	 F8OkLXx497EjiZJD/M4yyUreJlla19qMqioIO/vZFS2SjM9hGCzC1QE8DeSSqPhLD+05y
	 O7rMYV4V6X3GY/X65rPLCemfcq07C9Kp/KAgqIhXjD1e3O4Q74gGnQSOcCl4+2H3L0p8a
	 nkpQRQX/C4yx8uGRBGVVW2gR+rtu2veudk/nNANA/g7a5Uqpsb/5Z1blqM8c/HhPoUqrh
	 V4Ksmj7AvGMkSUzgykkpGpGqErqur7WpfFSoL+ScH9MPKsgSIZaBtKL30gQq6VD1f1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PxZeNaFC;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8123E606A32D
	for <linux-cxl@vger.kernel.org>; Tue,  8 Dec 2026 01:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8123E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PxZeNaFC
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f037bc348dso29702655ad.0
        for <linux-cxl@vger.kernel.org>; Mon, 07 Dec 2026 17:39:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796693958; x=1797298758; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KTU1LxdeZDZpOvJ1HrvxlYevUP7E/Bj87GapRSq9w/8=;
        b=PxZeNaFC3abk8V1p2scdFx/21kyvOyPVTSn80T+VjvI5n19DaP2GhTlu3GVrsd5ZZ2
         bTW+Nvahw6RyDVcyhi9TkYsydvFRBzdI0AcwZRPrk8VBVmf//PwcdaeqWPesbBII5+Yf
         1rv8Jx/UQ/Ho9J6oGGlhKJJz70Muw2ag43nGZKiL2KzcLa52DkmOXCjOqMWenbxxWjpf
         Fv8KDKpMlO+wp8EJIJGGrn12OFJyIORycK9eodD3+C6lEVmAvtGKiKIeLUoXteLPsFev
         fG1jZ7in8uJIkIS9jkeUVbSuVA2VE4EfWh4KvZBPS4uUz4OoydPBZyUrHQcG0VYPC9+y
         ifAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796693958; x=1797298758;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KTU1LxdeZDZpOvJ1HrvxlYevUP7E/Bj87GapRSq9w/8=;
        b=ztw7MKPOsgfeAU2DJIqkTaOL8Ytlvv1wYYuMAEdkmZb1CfPmfwtggUZJq59DRbXE5a
         Qzg6KziejWbdVSyNH0B4q/Tlkp87eMXfUnDTayBOT0MRYxT+X+pKtRgf/op+JcTCH+jM
         5QH/VXnDXL1qxn3Qxi4c/4B6a4r3CGIdTHnjI68aID+WMm/g2n6WxiofZuJZBlTN14HJ
         gF4OM0qp6VrHPaPa6AVbkzNT7+OUNkZwJklVLscOBX9j65CaPyYfuEONRPOILhOrk81b
         4ZTSqJZ7tsbxM39EXmXAfMKz31J82R1NhnVJrm721+Sb1dkd+O1ULE021K+8UgJn2olS
         e4Fg==
X-Forwarded-Encrypted: i=1; AL+hErENDYjNRG4g/LWr1oSXqCwKKox5aYJ3MyvxySYqRVegzSTd6W2qUIUmp5LH4PA6V7QSVBkv3EeVKbQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwGIUT3CPvJH0NznVy64OYdwzc9hbO05xODkjQ4165/BFB+kbT
	3IVETby8h9hLH9g5VqQygLStMEc6XF99Wg67wi55GZ3e3idBzIL5Ovlf
X-Gm-Gg: AZFdTZebNdEChAezISdsaXL//LFvPoDpb9wWqm6n2yavgxf0p1rxFql9QvbnHCuB4VA
	xnU39zbp8I7F3/dKTwpXy6CNF2YozbsEqqUaHK824PMWwtavI8sHOE7UNT9XQtNRzhgNVdk1F29
	VhXVvhccjrJGhfFfHdA26dy2VQttv66GbfOmIPrrm39pifrJiNyUNBImNfMM5ur7x/axyRdfcuY
	RVTaZzuiKF/ZsGY93QsUBe7oxpwQGdTAnE8ah6FXX1jAHkoQMX9diW9AZAnzLxuPS2p1Rf4gQol
	6H3qe/ZGyxSdVWx9MfF55IGzQ/t9H396s1J+psOTyG92KYlCsux5jUVDwIUW2byRzzzqD3Ua95S
	65xycMDNyR6bJUx8c+Xkobo9oaobs67jnqV2jYPgwC0w6+LXuaW5pkWuS8YbqNMRNEGzsp6JHMJ
	PS77aoOb+ozauZu00IwbLGmWpjUNPGw/9Mtvx4dZrDR//g626qP2NnMbxYRr69xCW+Wh5fEr8yt
	OLsdbn41FIJkawdQ4R2B9hjbgwab8tu8kqSoPVltnFRdzyVmtzsQTN2u12w63xTTJ2LVUqMo/rc
	oM3YAMT1AWYOEXUVjQ1HvhDi57C0Kpu/+yzGcOBWU6zhQmc=
X-Received: by 2002:a17:903:4b24:b0:2f0:8799:415f with SMTP id d9443c01a7336-2f1ba1ced32mr117511415ad.44.1796693957619;
        Mon, 07 Dec 2026 17:39:17 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79427c8sm58609195ad.56.2026.12.07.17.39.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:39:17 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Tue, 8 Dec 2026 10:41:03 +0900
To: Alison Schofield <alison.schofield@intel.com>
Cc: Anisa Su <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org,
	nvdimm@lists.linux.dev, linux-kernel@vger.kernel.org,
	Dave Jiang <dave.jiang@intel.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Davidlohr Bueso <dave@stgolabs.net>, Ira Weiny <iweiny@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Fan Ni <nifan.cxl@gmail.com>, Li Ming <ming.li@zohomail.com>,
	Benjamin Cheatham <benjamin.cheatham@amd.com>,
	Gregory Price <gourry@gourry.net>,
	Richard Cheng <icheng@nvidia.com>
Subject: Re: [PATCH v1 04/14] cxl/mem: Introduce DC event handlers
Message-ID: <axdgLwkI6JT-yMPe@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-5-anisa.su@samsung.com>
 <awXli-IrNpWrDC0t@aschofie-mobl2.lan>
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
In-Reply-To: <awXli-IrNpWrDC0t@aschofie-mobl2.lan>

On Tue, Nov 24, 2026 at 11:29:15AM -0800, Alison Schofield wrote:
> On Thu, Nov 05, 2026 at 08:02:28AM +0900, Anisa Su wrote:
> > From: Ira Weiny <iweiny@kernel.org>
> > 
> > Add the handling skeleton for DC Add and DC Release events. Per CXL
> > r4.0 Section 8.2.10.9.9.3, the host is expected to respond to one or
> > more Add Capacity Event Record(s) with an Add Dynamic Capacity Response
> > (Opcode 4802h) to acknowledge which extents the host accepts for use.
> > Similarly, per CXL r4.0 Section 8.2.10.9.9.4, the host is expected to
> > respond to Release Capacity Event Record(s) with a Release Dynamic
> > Capacity command (Opcode 4803h), or to issue one that is not
> > associated with any event to release capacity on its own.
> > 
> > The records of one operation can be chained by the More flag. Chained
> > records are contiguous in the event log and share one event type (CXL
> > r4.0 Table 8-229), so a single staging context, mds->dc_chain, holds
> > the records of the open chain until the closing record (More=0)
> > arrives and the chain is processed and responded to as a whole. A
> > record that fails to stage, or one of the other type arriving inside an
> > open chain, drops the chain: an add is refused with an empty response,
> > a release is left for the device to retry.
> > 
> > This commit refuses all extents from Add Capacity chains and acks all
> > Release Capacity chains. Subsequent commits implement accepting and
> > releasing extents.
> 
> 'This commit' and 'Subsequent commits' is awkward and not imperative
> mood per submitting-patches.rst. Perhaps:
> "Until the host tracks accepted extents, refuse all extents from Add
> Capacity chains and acknowledge all Release Capacity chains."
> 
Thanks, reworded to your suggestion.

> > 
> > Forced Capacity Release and Region Configuration Updated events are
> > logged and ignored.
> > 
> > Based on an original patch by Navneet Singh.
> > 
> > Signed-off-by: Ira Weiny <iweiny@kernel.org>
> > Co-developed-by: Anisa Su <anisa.su@samsung.com>
> > Signed-off-by: Anisa Su <anisa.su@samsung.com>
> > Tested-by: Wonjae Lee <wj28.lee@samsung.com>
> > Tested-by: Junhee Park <jh9934.park@samsung.com>
> > Tested-by: Heesoo Kim <habil.kim@samsung.com>
> > ---
> >  drivers/cxl/core/mbox.c  | 246 ++++++++++++++++++++++++++++++++++++++-
> >  drivers/cxl/core/trace.h |   3 +-
> >  drivers/cxl/cxl.h        |   9 ++
> >  drivers/cxl/cxlmem.h     |  46 ++++++++
> >  drivers/cxl/pci.c        |  20 +++-
> >  include/cxl/event.h      |  37 ++++++
> >  6 files changed, 353 insertions(+), 8 deletions(-)
> > 
> > diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
> > index 13a68f5cef69..3acf5ace48db 100644
> > --- a/drivers/cxl/core/mbox.c
> > +++ b/drivers/cxl/core/mbox.c
> > @@ -5,6 +5,7 @@
> >  #include <linux/ktime.h>
> >  #include <linux/mutex.h>
> >  #include <linux/unaligned.h>
> > +#include <linux/list.h>
> >  #include <cxlpci.h>
> >  #include <cxlmem.h>
> >  #include <cxl.h>
> > @@ -1100,6 +1101,237 @@ static int cxl_clear_event_record(struct cxl_memdev_state *mds,
> >  	return rc;
> >  }
> >  
> > +static int send_one_response(struct cxl_mailbox *cxl_mbox,
> > +			     struct cxl_mbox_dc_response *response,
> > +			     int opcode, u32 extent_list_size, u8 flags)
> > +{
> > +	struct cxl_mbox_cmd mbox_cmd = (struct cxl_mbox_cmd) {
> 
> Is that cast needed in the initializer?
> 
Nope... deleted in v2.

> snip
> 
> > +static int cxl_send_dc_response(struct cxl_memdev_state *mds, int opcode,
> > +				struct list_head *extent_list, int cnt)
> > +{
> > +	struct cxl_mailbox *cxl_mbox = &mds->cxlds.cxl_mbox;
> > +	struct cxl_mbox_dc_response *p;
> > +	struct cxl_extent_list_node *pos, *tmp;
> > +	struct cxl_extent *extent;
> > +	u32 pl_index;
> > +
> > +	size_t pl_size = struct_size(p, extent_list, cnt);
> > +	u32 max_extents = cnt;
> > +
> > +	/* May have to use more bit on response. */
> 
> Huh?
> Is this trying to say: "A list larger than the mailbox payload is split
> across responses chained with the More flag"
> 
Yes, v2 uses your wording.

> 
> > +	if (pl_size > cxl_mbox->payload_size) {
> > +		max_extents = (cxl_mbox->payload_size - sizeof(*p)) /
> > +			      sizeof(struct updated_extent_list);
> > +		pl_size = struct_size(p, extent_list, max_extents);
> > +	}
> > +
> > +	struct cxl_mbox_dc_response *response __free(kfree) =
> > +						kzalloc(pl_size, GFP_KERNEL);
> > +	if (!response) {
> > +		struct cxl_mbox_dc_response empty = { };
> > +
> > +		/* An empty Release DC is invalid (CXL r4.0 Table 8-352) */
> > +		if (opcode == CXL_MBOX_OP_RELEASE_DC)
> > +			return -ENOMEM;
> > +		/* Refuse all extents rather than stall the device. */
> > +		return send_one_response(cxl_mbox, &empty, opcode, 0, 0);
> > +	}
> 
> Should this fallback report the failure to the caller?  When the empty
> Add response goes out, the function returns 0, so caller can't tell
> that the extents it asked to accept were refused.
> 
> Sashiko raised seemingly valid questions here also.
> 
Yes, v2 returns -ENOMEM or rc of send_one_response():

	/* Refuse all extents rather than stall the device. */
	rc = send_one_response(cxl_mbox, &empty, opcode, 0, 0);
	return rc ?: -ENOMEM;

> > +
> > +	/* Set __counted_by to capacity before populating; reset per response. */
> > +	response->extent_list_size = cpu_to_le32(max_extents);
> > +
> > +	if (cnt == 0)
> > +		return send_one_response(cxl_mbox, response, opcode, 0, 0);
> 
> 
> Should this refuse an empty Release DC, like the -ENOMEM branch above does?
> 
Yes, v2 checks once at the top of the function

> Could the helper count extent_list itself, rather than trust cnt to match
> it?  A short cnt would let the loop below write past max_extents
> 
v2 now initializes 
int cnt = list_count_nodes(extent_list);

and drops the cnt arg.
> 
> > +
> > +	pl_index = 0;
> > +	list_for_each_entry_safe(pos, tmp, extent_list, list) {
> 
> 
> Nothing is removed from the list inside the loop, so a plain
> list_for_each_entry() is OK.  
> 
Thanks, changed to list_for_each_entry()

> 
> > +		extent = pos->extent;
> > +		response->extent_list[pl_index].dpa_start = extent->start_dpa;
> > +		response->extent_list[pl_index].length = extent->length;
> > +		pl_index++;
> > +
> > +		if (pl_index == max_extents) {
> > +			u8 flags = 0;
> > +			int rc;
> > +
> > +			if (pl_index < cnt)
> > +				flags |= CXL_DCD_EVENT_MORE;
> > +			rc = send_one_response(cxl_mbox, response, opcode,
> > +					       pl_index, flags);
> 
> I think another mailbox command can land between the More-chained payloads?
> Each send_one_response() goes through cxl_internal_send_cmd(), which takes
> the mailbox mutex for that one command only.
> 
> Asking because of this in the spec -
> For Release Dynamic Capacity, Table 8-352 says "Payloads grouped this way
> shall be submitted with no unrelated records between them and shall
> contain the same mailbox opcode", and 8.2.10.9.9.3 calls the Add response
> payloads "back-to-back".  This only matters once the list is longer than
> one payload, which is about ten extents with a 256 byte mailbox.
> 
> And, that makes me wonder if that was required in other command where
> we are chaining multiple payloads. Making a note to take a look!
> 
I took "no unrelated records" and "same mailbox opcode" to mean response(s)
from an add event can't be interleaved with response(s) from a release event
or a separate add event, rather than prohibiting other commands
entirely.

Neither Transfer FW nor Set Feature prohibit other mailbox commands from
being sent in between afaict. They just require the payloads are sent in
the right order.

For Add Dynamic Capacity, the spec does not have the sentence about
"unrelated records" or containing "the same mailbox opcode."
Table 8-350 says "The next Add Dynamic Capacity Response
Input Payload is also associated with this operation, providing additional
extents. Payloads can be grouped this way to overcome limits due to maximum
mailbox payload sizes."

I'll verify with John. If he just means DC event response payloads must
not be interleaved among each other, then the current code is
sufficient because of the DC chain lock and region lock.

> 
> > +			if (rc)
> > +				return rc;
> > +			cnt -= pl_index;
> > +			if (cnt < max_extents)
> > +				max_extents = cnt;
> > +			pl_index = 0;
> > +		}
> > +	}
> > +
> > +	if (!pl_index) /* nothing more to do */
> > +		return 0;
> 
> "nothing more to do is" leftover narration. Drop that comment.
> 
Dropped.

> snip
> 
> > +static int handle_dcd_chain_event(struct cxl_memdev_state *mds,
> > +				  struct cxl_event_dcd *event)
> > +{
> > +	struct cxl_dc_event_chain *chain = &mds->dc_chain;
> > +	struct device *dev = mds->cxlds.dev;
> > +	int rc;
> > +
> > +	/* Chained records share one event type (CXL r4.0 Table 8-229) */
> > +	if (list_empty(&chain->pending_extents)) {
> > +		chain->event_type = event->event_type;
> > +	} else if (chain->event_type != event->event_type) {
> > +		dev_warn_ratelimited(dev, "DC %s record inside an open %s chain; dropping the chain\n",
> > +				     cxl_dcd_evt_type_str(event->event_type),
> > +				     cxl_dcd_evt_type_str(chain->event_type));
> > +		cxl_dc_chain_abort(mds);
> > +		chain->event_type = event->event_type;
> > +	}
> > +
> > +	rc = stage_pending_extent(&chain->pending_extents, &event->extent);
> > +	if (rc) {
> > +		cxl_dc_chain_abort(mds);
> > +		return rc;
> > +	}
> 
> Same as Sashiko and Jonathan here.  The abort on a record of the other
> type above can leave a tail the same way.
> 
Fixed in v2: a flag is added to struct cxl_dc_event_chain{} and set if
an extent staging. Rather than abort immediately, we continue until the
closing record then refuse all.

> snip
> 
> > +static void cxl_handle_dcd_event_records(struct cxl_memdev_state *mds,
> > +					 struct cxl_event_record_raw *raw_rec)
> > +{
> > +	struct cxl_event_dcd *event = &raw_rec->event.dcd;
> > +	struct cxl_extent *extent = &event->extent;
> > +	struct device *dev = mds->cxlds.dev;
> > +	uuid_t *id = &raw_rec->id;
> > +	int rc;
> > +
> > +	if (!uuid_equal(id, &CXL_EVENT_DC_EVENT_UUID))
> > +		return;
> > +
> > +	dev_dbg(dev, "DCD event %s : DPA:%#llx LEN:%#llx\n",
> > +		cxl_dcd_evt_type_str(event->event_type),
> > +		le64_to_cpu(extent->start_dpa), le64_to_cpu(extent->length));
> > +
> > +	switch (event->event_type) {
> > +	case DCD_ADD_CAPACITY:
> > +	case DCD_RELEASE_CAPACITY:
> > +		rc = handle_dcd_chain_event(mds, event);
> > +		break;
> > +	case DCD_FORCED_CAPACITY_RELEASE:
> > +		dev_err_ratelimited(dev, "Forced release event ignored.\n");
> > +		rc = 0;
> > +		break;
> 
> Same as Jonathan here. Once "cxl/extent: Handle DC Add Capacity events"
> tracks extents, the host also keeps tracking a forcibly released one.
> 
> Should forced release at least drop the host's tracking of the named
> extents?
> 
Yes, v2 calls panic() on force release. Since this series can't tell
whether it's in use, the DAX half checks if the dax_resource is in use
before panic()ing. If not in use, it can follow the normal release path.

> snip
> 
> 
> > @@ -1136,9 +1368,13 @@ static void cxl_mem_get_records_log(struct cxl_memdev_state *mds,
> >  		if (!nr_rec)
> >  			break;
> >  
> > -		for (i = 0; i < nr_rec; i++)
> > +		for (i = 0; i < nr_rec; i++) {
> >  			__cxl_event_trace_record(cxlmd, type,
> >  						 &payload->records[i]);
> > +			if (type == CXL_EVENT_TYPE_DCD)
> > +				cxl_handle_dcd_event_records(mds,
> > +							     &payload->records[i]);
> > +		}
> >  
> >  		if (payload->flags & CXL_GET_EVENT_FLAG_OVERFLOW)
> >  			trace_cxl_overflow(cxlmd, type, payload);
> 
> 
> Spec 9.13.3 says "If the Dynamic Capacity Event Log overflows at any point,
> the host shall utilize Get Dynamic Capacity Extent List to retrieve the
> current list of host accessible DC blocks." 
> Here the overflow is only traced. Is that OK?
> 
Thanks for catching. v2 adds a new patch: on overflow, read the log until empty,
then issue Get Extent List and re-sync with what we currently track.

If there is a mismatch (host tracks more extents than the number
reported by the device), it's treated as forced release and panic()s if
that capacity was in use.

> snip
> 
> 
> > @@ -1781,6 +2020,11 @@ struct cxl_memdev_state *cxl_memdev_state_create(struct device *dev, u64 serial,
> >  	}
> >  
> >  	mutex_init(&mds->event.log_lock);
> > +	INIT_LIST_HEAD(&mds->dc_chain.pending_extents);
> > +
> > +	rc = devm_add_action_or_reset(dev, clear_pending_extents, mds);
> > +	if (rc)
> > +		return ERR_PTR(rc);
> 
> 
> Does unbind leave an open add chain without its response? ie device 
> doens't get expected response (Table 8-229). Maybe an open add chain
> can be refused before teardown instead of just freed.
> 
Fixed. v2 refuses an open chain when the memdev driver detaches. Add
events get an empty response; release events are n'acked.

> snip
> 
> > diff --git a/drivers/cxl/cxlmem.h b/drivers/cxl/cxlmem.h
> > index 35268d1c387c..c88de7cb65d1 100644
> > --- a/drivers/cxl/cxlmem.h
> > +++ b/drivers/cxl/cxlmem.h
> 
> snip
> 
> >  		  0x40, 0x3d, 0x86)
> >  
> > +/*
> > + * Add Dynamic Capacity Response
> > + * CXL r4.0 Section 8.2.10.9.9.3; Table 8-350 & Table 8-351
> > + */
> 
> also used for Release Dynamic Capacity, maybe add to above comment
> 
Added ref to Release Dynamic Capacity

> snip
> 
> >  
> > +/*
> > + * Dynamic Capacity Event Record
> > + * CXL r4.0 section 8.2.10.2.1; Table 8-221
> > + */
> 
> check that spec reference above
> 
Oops. Fixed to 8.2.10.2.1.6, Table 8-229.

> snip
> 
> 
> > diff --git a/drivers/cxl/pci.c b/drivers/cxl/pci.c
> > index 3ed7c3e70042..29541b8f79f2 100644
> > --- a/drivers/cxl/pci.c
> > +++ b/drivers/cxl/pci.c
> > @@ -510,12 +510,20 @@ static bool cxl_alloc_irq_vectors(struct pci_dev *pdev)
> >  	return true;
> >  }
> >  
> > -/* Event logs the driver drains: standard logs when native_cxl */
> > -static u32 cxl_event_drain_mask(struct pci_host_bridge *host_bridge)
> > +/*
> > + * Event logs the driver drains: standard logs when native_cxl, DCD when
> > + * supported.
> > + */
> > +static u32 cxl_event_drain_mask(struct pci_host_bridge *host_bridge,
> > +				struct cxl_memdev_state *mds)
> >  {
> > +	u32 mask = 0;
> > +
> >  	if (host_bridge->native_cxl_error)
> > -		return CXLDEV_EVENT_STATUS_STANDARD_LOGS;
> > -	return 0;
> > +		mask |= CXLDEV_EVENT_STATUS_STANDARD_LOGS;
> > +	if (cxl_dcd_supported(mds))
> > +		mask |= CXLDEV_EVENT_STATUS_DCD;
> > +	return mask;
> >  }
> 
> Who drains the Dynamic Capacity log once cxl_dcd_dsmas_missing() disables
> DCD at endpoint probe? Should the log keep being drained, refusing adds,
> or should the DCD interrupt be disarmed when DCD is disabled?
> 
IMO, it's harmless enough to leave the log undrained in this scenario
since an interrupt is fired "when the Dynamic Capacity Event Log
transitions from having no entries to having one or more entries." (r4.0
Section 8.2.10.2.5). So it shouldn't cause an interrupt storm if no logs
are drained.

To disarm the interrupt when cxl_dcd_dsmas_missing() disables DCD would
require a lot of churn in core/cdat.c

cxl_endpoint_parse_cdat() would need to send Get Event Interrupt Policy,
then send Set Event Interrupt Policy with dcd_settings = 0
	- this means moving the helpers in pci.c to core.c or exporoting
It would also need handle Set/Get failing, which dups a lot of code from
the interrupt config path.

Or option 2: keep draining and refusing requires a new status that means
"interrupt armed but dcd disabled" which also doesn't seem quite worth
it to me.

The main problem I see would be if the FM keeps issuing FMAPI Add
commands and the device's pending list keeps growing. But the device
already breaks the spec by having a DC partition with no DSMAS entry.

Thanks,
Anisa

> snip to end
> 
> -- Alison
> 
