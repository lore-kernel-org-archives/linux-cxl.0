Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294407;
	b=o94IK7NJ2J4Cv8jjoxABA8nN4SEny8v8plevzxbTpNzVUWlDk7Ly7j7wUp2V6QLbwYYZ
	 n6SuOVlh0fZVX/11LMGICAZInP5zdy1Nq19VnKtxIarhCLtJ/aTOmkfwHl/rzVvhlsgJ0
	 gCOq/HYdnVRijW6IGh/eirW0mz4SWVHCJuFgE3rb/2CtgyPsvmXKqFYGTOZC875BcBdu7
	 8NqjOGsjQ9mnpJRQCeRt3qZNoT9Nm8xBhjT78nDbCvQxEKLP2s1sVYuF89hFTPOGbtWcT
	 Ff/yWj+TaZ8aibP5u/W5CyIysXDLLKsVszzTWwGmqooAIYTi2lfPbvLJ8p/klYo6CCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Vv6YiN3JtQieUsMhoHSw/mYZDurOIztHYrxfv7cbQGw=;
	b=w56gRJ11vlALf81YpuPCDGtlNrU0bKB/9A7MtASHbfZTVfZk1FiV/nmMpX07HsxswDuH
	 24TTVH+LQV7fAxx0aI5GTFeaNzz54TcyHDqfw8qucpP3LM+CQIg9y74LnjqHPpiOldmlT
	 6Af1/tjxTII3TxBd4B1kjxbgCva9s8SbdKUZQg/IbKvfdifKWrM4M+aif/aoCoe7/W85I
	 /tBkgEod6hq31reQQnq/dwQK9rMBn6UfJkrP66ebgNLPeXGO52hCnLzqCqIFS1t87jazP
	 WSklJcTlz90QvzH1t1/SOoMVdhcwiywuTn4yALvXjqvORXK4Jm08PwzxgIPHy7rx1Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eJv9DfFm;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF2CE606A321
	for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 00:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF2CE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eJv9DfFm
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a2a394335so171776eec.1
        for <linux-cxl@vger.kernel.org>; Mon, 14 Dec 2026 16:26:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797294406; x=1797899206; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vv6YiN3JtQieUsMhoHSw/mYZDurOIztHYrxfv7cbQGw=;
        b=eJv9DfFmqYPTusicYoo/9RzBbt9BXGSSEbW1L8sbSgjdj5vKpmsjx8O29KcYLHjp6Y
         VShRERV7iZooozacnMHwbETEfnDXqL3vx1/Cck/wjf2oVy3MQkT7dVaaq4fY/YX5jt5Q
         f9oqr19/NZuuM19e1pK1AlZL3McJTdxvvwYt0G4JYMX2C8iinZ5cm8xGMqIrjOE1ZVR7
         zfyA0qAPxYAD5SItUguthq+2QU5ZfQADvYknFOThtByg+WuomB3bTrLxVyFTq8crYvqR
         0CFsGDWoogAY6jHVWke+zi5w8UODv3eHPcWltXlpMIzrfTNCC5q6N3O/oMYRpDRwOQds
         W1kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797294406; x=1797899206;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vv6YiN3JtQieUsMhoHSw/mYZDurOIztHYrxfv7cbQGw=;
        b=qCRGp8dU1X5Xaop5OJqkrpbKMTww5F3ZHJ4FteJtMWtHM9aS9SIhVV87tKxTrJFstk
         0uOd+ZxW7gI1Hn33uxfgg1HZHfnIShCO3Ah34ehK7Pr7RHLq/8x+i/PHUJUEdpuG3ESD
         N/8cocs1jEut2oHy9k7p1z0OZwPL+ccrLuzNt/kyKJfki4xQlcqim1XocdiWMZbkwXfx
         djCPrlOtzswIKOA3ZLsE2kTooTtQWFeoAgBNNT3E0SxsPoM54cuKJDwUpWvtcCvgcLYr
         vvFJsYzzTjm3lYeWoKESVtKfQC8AChHwSAEf+tagUJAPdqrFF2+5SF0O37CAplaQ4v29
         Wesg==
X-Forwarded-Encrypted: i=1; AL+hErGvQQHUHxKOqsmLiadG8PxixMVkVItqfKglLXNtMZTgno17J+2i34I2oYD1JQxHziQsW33OmXH0Cmk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ujwcnNh5KrhaZgu/UoUez+KfD3mvPE6e3tYi6hcO0tqpMbrjX
	zLOwMHnGqYu4BHJYLWd7u2Ki+XSQYYcNH0cfn6m+gqn7YQXMw7Cik1lM
X-Gm-Gg: AZFdTZdWLqiNBJ0wDW7ZXeuTPPMCu++YCcWOgwCEboV5ZzSjYu4mVdcSSpc+HqNkkoA
	Rf6OttzBpM1/euOeOa771xE8S+QS99y63EQk6Fgk6pym3yuYMW32eZJssSG4XQkhM8CarSC8O1X
	S4wmD38hQbc1O/TJ7r1kE7tCynYa1tJb5MVKwmXVvfBr7tjnhTphyo0TIuYkD1KppQOrORfV9+2
	SvH/VDz51efZtRUhfI2SOHIoQfFwMJ2evtaxlrBIPVtD8PF4VBZXoIbyBj+hDUL4yz6AO8Rm2zK
	hLzpQmz96foAtjTMPaLPoPVpioLVGcnyUrzCPmhCfS16d00DHSERoCRY7ffS1Ona0B1Uv863hql
	J5Mr/rW6fzm4vCUoH8FA58FqN/zhoFRW/rNrI71xkDUt+MtxbMo4AmM935Q42qPGXrSZULhzCA2
	NO/Jw/V63mNUOvvKTq8Uk8utH4ukkLzpEIIsB+H4dq4/4xXb8tHGezF2z5IDzGDW6dNQ+vyAqpc
	qF7PsksCqjSV5aQP2DZlArilugu9qh7X4pQryvaixEUWxbO8O4M5nFiaUHMSiQQIwTegnww7Kc0
	mMPxaIqgnBovhNigy0JsqIPVh7uDPOJebCTphYPMZfAcngkgM2353S8Qix0=
X-Received: by 2002:a05:7300:7304:b0:383:1bfc:f1c0 with SMTP id 5a478bee46e88-389fc98423fmr8821292eec.32.1797294405857;
        Mon, 14 Dec 2026 16:26:45 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b783dc76c5sm486546c88.0.2026.12.14.16.26.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 16:26:45 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Tue, 15 Dec 2026 09:28:21 +0900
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
Subject: Re: [PATCH v1 13/14] cxl/mem: Trace Dynamic capacity Event Record
Message-ID: <ayCJpf6meayotYjQ@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-14-anisa.su@samsung.com>
 <aw340jP4CUdEWisT@aschofie-mobl2.lan>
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
In-Reply-To: <aw340jP4CUdEWisT@aschofie-mobl2.lan>

On Mon, Nov 30, 2026 at 02:29:38PM -0800, Alison Schofield wrote:
> On Thu, Nov 05, 2026 at 08:02:37AM +0900, Anisa Su wrote:
> > From: Ira Weiny <iweiny@kernel.org>
> > 
> > CXL r4.0 section 8.2.10.2.1.6 defines the Dynamic Capacity Event Record.
> > User space can use trace events for debugging of DC capacity changes.
> 
> 'DC capacity' expands to 'Dynamic Capacity capacity', just write
> dynamic capacity changes.
> 
oopsie, changed to "dynamic capacity changes"

> snip
> 
> 
> > 
> > Add DC trace points to the trace log.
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
> >  drivers/cxl/core/mbox.c  |  4 +++
> >  drivers/cxl/core/trace.h | 76 ++++++++++++++++++++++++++++++++++++++++
> >  2 files changed, 80 insertions(+)
> > 
> > diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
> > index a18b41ff5d23..c60c10d7bd31 100644
> > --- a/drivers/cxl/core/mbox.c
> > +++ b/drivers/cxl/core/mbox.c
> > @@ -1041,6 +1041,10 @@ static void __cxl_event_trace_record(struct cxl_memdev *cxlmd,
> >  		ev_type = CXL_CPER_EVENT_MEM_MODULE;
> >  	else if (uuid_equal(uuid, &CXL_EVENT_MEM_SPARING_UUID))
> >  		ev_type = CXL_CPER_EVENT_MEM_SPARING;
> > +	else if (uuid_equal(uuid, &CXL_EVENT_DC_EVENT_UUID)) {
> > +		trace_cxl_dynamic_capacity(cxlmd, type, &record->event.dcd);
> > +		return;
> > +	}
> >  
> >  	cxl_event_trace_record(cxlmd, type, ev_type, uuid, &record->event);
> >  }
> > diff --git a/drivers/cxl/core/trace.h b/drivers/cxl/core/trace.h
> > index 64c6ce0878e2..d7b237203bb5 100644
> > --- a/drivers/cxl/core/trace.h
> > +++ b/drivers/cxl/core/trace.h
> > @@ -1108,6 +1108,82 @@ TRACE_EVENT(cxl_poison,
> >  	)
> >  );
> >  
> > +/*
> > + * Dynamic Capacity Event Record - DER
> 
> 
> "DER" in this comment is the DRAM Event Record's acronym; the other
> records use their own initials (GMER, MMER, MSER).  DCER?
> 
Applied "DCER"

> 
> > + *
> > + * CXL r4.0 section 8.2.10.2.1.6 Table 8-229
> > + */
> > +
> > +TRACE_DEFINE_ENUM(DCD_ADD_CAPACITY);
> > +TRACE_DEFINE_ENUM(DCD_RELEASE_CAPACITY);
> > +TRACE_DEFINE_ENUM(DCD_FORCED_CAPACITY_RELEASE);
> > +TRACE_DEFINE_ENUM(DCD_REGION_CONFIGURATION_UPDATED);
> > +
> > +#define show_dc_evt_type(type)	__print_symbolic(type,				\
> > +	{ DCD_ADD_CAPACITY,			"Add capacity" },		\
> > +	{ DCD_RELEASE_CAPACITY,			"Release capacity" },		\
> > +	{ DCD_FORCED_CAPACITY_RELEASE,		"Forced capacity release" },	\
> > +	{ DCD_REGION_CONFIGURATION_UPDATED,	"Region Configuration Updated" } \
> > +)
> 
> Inconsistent strings, suggest
> s/Region Configuration Updated/Region configuration updated
> 
Changed to "Region configuration updated"

> 
> > +
> > +TRACE_EVENT(cxl_dynamic_capacity,
> > +
> > +	TP_PROTO(const struct cxl_memdev *cxlmd, enum cxl_event_log_type log,
> > +		 struct cxl_event_dcd *rec),
> > +
> > +	TP_ARGS(cxlmd, log, rec),
> > +
> > +	TP_STRUCT__entry(
> > +		CXL_EVT_TP_entry
> > +
> > +		/* Dynamic capacity Event */
> > +		__field(u8, event_type)
> > +		__field(u16, hostid)
> 
> Is Host ID ever valid in any record the host receives. Table 8-229
> defines it only for Add Capacity Response and Capacity Released, and
> those are reported only to the FM. Drop field?
> 
Thanks for catching. Those 2 bytes are now reserved_1 in struct
cxl_event_dcd:

struct cxl_event_dcd {
	struct cxl_event_record_hdr hdr;
	u8 event_type;
	u8 validity_flags;
	__le16 host_id;
	u8 updated_region_index;
	u8 flags;
	u8 reserved1[0x2];
	struct cxl_extent extent;
	u8 reserved2[0x18];
	__le32 num_avail_extents;
	__le32 num_avail_tags;
} __packed;

And not copied by trace

> > +		__field(u8, updated_region_index)
> > +		__field(u64, dpa_start)
> > +		__field(u64, length)
> > +		__array(u8, uuid, UUID_SIZE)
> > +		__field(u16, sh_extent_seq)
> > +	),
> 
> 
> flags byte is missing above. That's where MORE bit is.
> Other record tracepoints in this file record validity_flags.
> 
Oopsie. Flag added to trace
> 
> > +
> > +	TP_fast_assign(
> > +		CXL_EVT_TP_fast_assign(cxlmd, log, rec->hdr);
> > +		__entry->hdr_uuid = CXL_EVENT_DC_EVENT_UUID;
> > +
> > +		/* Dynamic_capacity Event */
> > +		__entry->event_type = rec->event_type;
> > +
> > +		/* DCD event record data */
> > +		__entry->hostid = le16_to_cpu(rec->host_id);
> > +		/*
> > +		 * The Updated Region Index is only defined for Region
> > +		 * Configuration Updated events (Table 8-229); report U8_MAX
> > +		 * (not a valid index) for other event types where the field
> > +		 * is reserved.
> > +		 */
> > +		if (rec->event_type == DCD_REGION_CONFIGURATION_UPDATED)
> > +			__entry->updated_region_index = rec->updated_region_index;
> > +		else
> > +			__entry->updated_region_index = U8_MAX;
> > +		__entry->dpa_start = le64_to_cpu(rec->extent.start_dpa);
> > +		__entry->length = le64_to_cpu(rec->extent.length);
> > +		memcpy(__entry->uuid, &rec->extent.uuid, UUID_SIZE);
> > +		__entry->sh_extent_seq = le16_to_cpu(rec->extent.shared_extn_seq);
> > +	),
> > +
> > +	CXL_EVT_TP_printk("event_type='%s' host_id='%d' updated_region_index='%d' " \
> > +		"starting_dpa=%llx length=%llx tag=%pU " \
> > +		"shared_extent_sequence=%d",
> > +		show_dc_evt_type(__entry->event_type),
> > +		__entry->hostid,
> > +		__entry->updated_region_index,
> > +		__entry->dpa_start,
> > +		__entry->length,
> > +		__entry->uuid,
> > +		__entry->sh_extent_seq
> > +	)
> 
> Tidy up namings...
> sh_extent_seq in the entry, shared_extent_sequence in the output and
> shared_extn_seq in struct cxl_extent. Make the entry fields match the
> record fields?
> 
It should say "shared_extn_seq" everywhere now

Thanks,
Anisa
> 
> > +);
> > +
> >  #endif /* _CXL_EVENTS_H */
> >  
> >  #define TRACE_INCLUDE_FILE trace
> > -- 
> > 2.43.0
> > 
