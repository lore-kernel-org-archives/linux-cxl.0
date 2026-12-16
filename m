Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386480;
	b=x7mIKLbpXDTQx0yQdmyomCIU0vgwC8/3pJ71Wd8rE8Df40XlTmvN46n61MkKPOZop5oQ
	 OzD111YfrdzV9w464Yygk62UYUxF5vVyfFKzIrwsr7MQXdXkm8Hov24O81RZ03PFhAxqc
	 aZgo4kDCSO2Kr06ECkS1uqVZyXrCJb8zldzp8NWlPMXkNHTmygMFDntXPbH0GIV9vG/KY
	 K8OB6Z5seBPyAEO942wIUGF0Wacidedb2y/EcTwSXnxj7CRhPBF6ti10aMw4VEfRnbKwU
	 pPrMcQc6WRGJu0gouRoQKYxCItUQN0ZKE0vw8twLFI2keyA0X9rGtS2qjc314bcg2+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386480;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0eQLnZgeGvcfxbIl99wKhx2e1QSt6wLzpm1l2z6tTW0=;
	b=Wvc9vaeRHAO2m6NMZ11AkeNC4OA4HOFFnAZxLcKnFUuyhY/MmzdcCWPcs9e0F4reWZx8
	 sed+7I83AJlqPIqt67Nf4wY8PEKHFZerf2AJLNGz1DGH/eo2UpXDmCIBhU4l5pnO8JQZy
	 5IMDGT86XjiNOemq19cU4Z43BcVykDDKm9whXAwztAM/L4bdiOIbUTd8U8GfnmzhNOYH/
	 oGkgKWTt1fbMxQd2MdGzYKniEX3gM7zk/zC5YWa3maPjtgcxewAGcqZLB1NOCiP7cy6b7
	 ekEiPbRac7qtxxqmmyZF5h0egzUyHy7ldO+7+sVQ1n+qdZ0/ceJP/hRhuSaNJToJOzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsOJYodB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CACA606A31F
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 02:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsOJYodB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 198041F00936;
	Wed, 16 Dec 2026 02:01:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386480;
	bh=0eQLnZgeGvcfxbIl99wKhx2e1QSt6wLzpm1l2z6tTW0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=EsOJYodBvu3k525brsJpjWMRRshZDzUzxoOhY0WJeUrlZfwrFh8OTaU4cjmj8qZVT
	 B+SLltBisFnjJWHdAvy3R5+5K8NHWbtIlX2Tw8E/y5GnX4yGuGOK8LfxUSeFKPwJhm
	 QWyQSS56ZqJfzKSYEm86nRJDNA8JlkFPP/GYYrRQDur2Fuv0drDYkPfUmXo/lP9Ss0
	 VVcXcNmiFUfma/ufCsBtYPWAngD4HjS7TZPMyWYn4/10hHX9NqXNOBjyJBbFIyGiQp
	 x39r3qmZyYhhB+qQjU5DNWq0WqKZToKQiYfFYB0nsX9TOOTN0LOCjlFc5yXeM1FHMw
	 JUr6u3TCJ1zTQ==
Message-ID: <sashiko-outbox-271842@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 04/20] cxl/mem: Introduce DC event handlers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anisa Su" <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org
In-Reply-To: <20261216014157.17959-5-anisa.su887@gmail.com>
References: <20261216014157.17959-1-anisa.su887@gmail.com>
 <20261216014157.17959-5-anisa.su887@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 02:01:19 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] cxl/pci: data race and livelock in cxl_event_thread() on
  mds->dcd_supported
- [Medium] cxl: open DC event chains survive AER reset recovery and SBR
- [Medium] cxl: DCD records processed before cxl_clear_event_record()
  replay on failure
- [Medium] cxl: per-record device_lock lets cxl_drop_dc_chain() split an
  active chain
- [Medium] cxl/mbox: holding log_lock across DCD handling blocks Fatal
  event logs
- [Medium] cxl/mbox: cxl_send_dc_response() does not serialize
  More-chained payloads
- [Medium] cxl: cxl_dcd_dsmas_missing() disables DCD while leaving DCD
  IRQ armed
- [Low] cxl: undisclosed RAW mailbox blocking of DCD response opcodes
- [Low] cxl: handle_dcd_chain_event() retains staged extents after
  ENOMEM discard
--

commit 03e631f3e7f1313feaa22ba875eca0097af9d200
Author: Ira Weiny <iweiny@kernel.org>

cxl/mem: Introduce DC event handlers

This commit adds the handling skeleton for CXL Dynamic Capacity (DC) Add
and Release event chains, staging chained extents in mds->dc_chain until
the closing record arrives and responding with empty Add responses or
Release acknowledgements.  It also wires up DCD event log draining,
panics on Forced Capacity Release events, and blocks the DCD response
opcodes on the RAW mailbox path.

> diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
> index 13a68f5cef692..96d51a22a303d 100644
> --- a/drivers/cxl/core/mbox.c
> +++ b/drivers/cxl/core/mbox.c

[ ... ]

> @@ -108,6 +109,8 @@ static u16 cxl_disabled_raw_commands[] =3D {
>  	CXL_MBOX_OP_GET_SUPPORTED_FEATURES,
>  	CXL_MBOX_OP_GET_FEATURE,
>  	CXL_MBOX_OP_SET_FEATURE,
> +	CXL_MBOX_OP_ADD_DC_RESPONSE,
> +	CXL_MBOX_OP_RELEASE_DC,
>  };

[Severity: Low]
Blocking CXL_MBOX_OP_ADD_DC_RESPONSE and CXL_MBOX_OP_RELEASE_DC on the
RAW mailbox ioctl path is a userspace-visible policy change, but it is
only noted in the changelog below the --- separator and not in the
permanent commit message.  The rationale comment above
cxl_disabled_raw_commands[] also omits both opcodes.

[ ... ]

> +		rc =3D send_one_response(cxl_mbox, response, opcode, pl_index,
> +				       pl_index < cnt ? CXL_DCD_EVENT_MORE : 0);

[Severity: Medium]
As reported by Alison Schofield on v1 [1], can an unrelated mailbox
command interleave between More-chained DC response payloads here?

Each send_one_response() goes through cxl_internal_send_cmd() ->
cxl_pci_mbox_send(), which acquires and releases cxl_mbox->mbox_mutex
around a single command.  A concurrent caller such as
handle_mailbox_cmd_from_user() can submit another opcode between chunks,
violating the CXL r4.0 Table 8-352 requirement that grouped payloads be
submitted back-to-back with no unrelated commands in between and causing
the device to reject or abort the multi-payload DC operation.  Holding
cxl_mbox->mbox_mutex across the chained sequence would prevent this.

[ ... ]

> +	/*
> +	 * Hold the memdev's device lock so that an Add or Release chain
> +	 * cannot race the memdev driver's unbind, which tears down the
> +	 * endpoint the extents resolve through and drops the open chain
> +	 * (cxl_drop_dc_chain()).
> +	 */
> +	guard(device)(&mds->cxlds.cxlmd->dev);

[Severity: Medium]
Can an open DC event chain survive AER reset recovery or a Secondary Bus
Reset?

On an uncorrectable CXL RAS error, cxl_error_detected() detaches cxl_mem
via device_release_driver(&cxlmd->dev) (running cxl_drop_dc_chain()) and
returns PCI_ERS_RESULT_NEED_RESET before the slot reset, while cxl_pci
and cxl_event_thread() stay active.  Because handle_dcd_chain_event()
locks cxlmd->dev without checking cxlmd->dev.driver, any More=3D1 record
arriving before the slot reset is staged into mds->dc_chain, and
cxl_slot_reset() later reattaches cxl_mem without clearing it, splicing
stale pre-reset extents into the next post-reset chain of the same type.

Similarly, on a Secondary Bus Reset, cxl_reset_done() neither detaches
cxl_mem nor drops mds->dc_chain.

> +	/* Chained records share one event type (CXL r4.0 Table 8-229) */
> +	if (list_empty(&chain->pending_extents) && !chain->discard) {
> +		chain->event_type =3D event->event_type;

[Severity: Medium]
Can a concurrent cxl_mem unbind run cxl_drop_dc_chain() between records
of an active chain and split it in two?

cxl_mem_get_records_log() holds only mds->event.log_lock across its loop
while handle_dcd_chain_event() acquires and releases
device_lock(&cxlmd->dev) per record:

CPU0 (cxl_event_thread)           CPU1 (cxl_mem unbind)
handle_dcd_chain_event(rec[0])
  device_lock(&cxlmd->dev)
  stage extent A (More=3D1)
  device_unlock(&cxlmd->dev)
                                  device_lock(&cxlmd->dev)
                                  cxl_drop_dc_chain()
                                    cxl_dc_chain_abort()
                                    clear_pending_extents()
                                  device_unlock(&cxlmd->dev)
handle_dcd_chain_event(rec[1])
  device_lock(&cxlmd->dev)
  list_empty && !discard          <-- treats rec[1] as a new chain

Because cxl_dc_chain_abort() empties pending_extents and clears discard,
the remaining records of the chain are processed as a standalone chain,
sending a duplicate CXL_MBOX_OP_ADD_DC_RESPONSE for Add or a partial
CXL_MBOX_OP_RELEASE_DC acknowledging only the tail extents for Release.

[ ... ]

> +	if (chain->discard ||
> +	    stage_pending_extent(&chain->pending_extents, &event->extent))
> +		chain->discard =3D true;
> +
> +	if (event->flags & CXL_DCD_EVENT_MORE) {
> +		dev_dbg(dev, "more bit set; delay processing of extent\n");
> +		return 0;
> +	}

[Severity: Low]
Should the already-staged nodes in chain->pending_extents be freed
immediately when stage_pending_extent() fails?

Once chain->discard is set, pending_extents is never used again, and
open-chain checks already test chain->discard independently.  Retaining
those dead nodes until More=3D0 works against reclaim under OOM and makes
the subsequent kvzalloc() in cxl_clear_event_record() more likely to
fail.

[ ... ]

> @@ -1136,9 +1395,12 @@ static void cxl_mem_get_records_log(struct cxl_mem=
dev_state *mds,
>  		if (!nr_rec)
>  			break;
> =20
> -		for (i =3D 0; i < nr_rec; i++)
> +		for (i =3D 0; i < nr_rec; i++) {
>  			__cxl_event_trace_record(cxlmd, type,
>  						 &payload->records[i]);
> +			if (type =3D=3D CXL_EVENT_TYPE_DCD)
> +				cxl_handle_dcd_event_records(mds, &payload->records[i]);
> +		}
> =20
>  		if (payload->flags & CXL_GET_EVENT_FLAG_OVERFLOW)
>  			trace_cxl_overflow(cxlmd, type, payload);

[Severity: Medium]
Can already-processed DCD records be replayed if cxl_clear_event_record()
fails?

cxl_handle_dcd_event_records() stages extents and sends Add or Release
mailbox responses before cxl_clear_event_record() clears the batch.  If
cxl_clear_event_record() fails (for example, kvzalloc() returns -ENOMEM
or the Clear Event Records command fails), the records stay in the
hardware log with CXLDEV_EVENT_STATUS_DCD asserted, so cxl_event_thread()
immediately re-fetches and replays them, duplicating staged extents in
pending_extents and resending DC responses.  Since
cxl_clear_event_record() does not modify payload, clearing the records
before calling cxl_handle_dcd_event_records() would avoid this replay.

[ ... ]

> @@ -1178,6 +1440,9 @@ void cxl_mem_get_event_records(struct cxl_memdev_st=
ate *mds, u32 status)
>  		cxl_mem_get_records_log(mds, CXL_EVENT_TYPE_WARN);
>  	if (status & CXLDEV_EVENT_STATUS_INFO)
>  		cxl_mem_get_records_log(mds, CXL_EVENT_TYPE_INFO);
> +	/* Last: the extents of a DC record take work, a fatal record cannot wa=
it */
> +	if (cxl_dcd_supported(mds) && (status & CXLDEV_EVENT_STATUS_DCD))
> +		cxl_mem_get_records_log(mds, CXL_EVENT_TYPE_DCD);
>  }

[Severity: Medium]
Does holding mds->event.log_lock across DCD handling still make Fatal
event logs wait for DC work?

cxl_mem_get_records_log() holds mds->event.log_lock across its entire
do-while loop, including cxl_handle_dcd_event_records(), which acquires
device_lock(&cxlmd->dev) (contending with probe, unbind, or
cxl_mem_sanitize()) and sends synchronous mailbox responses in
cxl_send_dc_response().  Any concurrent Fatal event arriving on another
MSI-X vector blocks on mds->event.log_lock until the entire DCD log
finishes draining, defeating the goal of not delaying fatal records.

> diff --git a/drivers/cxl/pci.c b/drivers/cxl/pci.c
> index 8ce58917c32d1..c2673f2f7923a 100644
> --- a/drivers/cxl/pci.c
> +++ b/drivers/cxl/pci.c
> @@ -510,12 +510,20 @@ static bool cxl_alloc_irq_vectors(struct pci_dev *p=
dev)
>  	return true;
>  }
> =20
> -/* Event logs the driver drains: standard logs when native_cxl */
> -static u32 cxl_event_drain_mask(struct pci_host_bridge *host_bridge)
> +/*
> + * Event logs the driver drains: standard logs when native_cxl, DCD when
> + * supported.
> + */
> +static u32 cxl_event_drain_mask(struct pci_host_bridge *host_bridge,
> +				struct cxl_memdev_state *mds)
>  {
> +	u32 mask =3D 0;
> +
>  	if (host_bridge->native_cxl_error)
> -		return CXLDEV_EVENT_STATUS_STANDARD_LOGS;
> -	return 0;
> +		mask |=3D CXLDEV_EVENT_STATUS_STANDARD_LOGS;
> +	if (cxl_dcd_supported(mds))
> +		mask |=3D CXLDEV_EVENT_STATUS_DCD;
> +	return mask;
>  }

[Severity: Medium]
As reported by Alison Schofield on v1 [1], what drains the DCD event log
once cxl_dcd_dsmas_missing() disables DCD at endpoint port probe after
cxl_event_config() has already armed the DCD interrupt?

cxl_dcd_dsmas_missing() calls cxl_disable_dcd(mds) without clearing
policy->dcd_settings to CXL_INT_NONE in hardware (unlike cxl_irqsetup()).
Once mds->dcd_supported is false, cxl_event_drain_mask() and
cxl_mem_get_event_records() stop servicing CXLDEV_EVENT_STATUS_DCD, so
subsequent DCD interrupts cause cxl_event_thread() to return IRQ_NONE
while leaving the DCD log undrained and Fabric Manager offers unanswered.
Either disarm policy->dcd_settings (and abort any open dc_chain) when
disabling DCD, or keep draining the DCD log and refusing adds while the
interrupt stays armed.

>  static irqreturn_t cxl_event_thread(int irq, void *id)
>  {
> @@ -525,7 +533,7 @@ static irqreturn_t cxl_event_thread(int irq, void *id)
>  	struct cxl_memdev_state *mds =3D to_cxl_memdev_state(cxlds);
>  	struct pci_host_bridge *host_bridge =3D
>  		pci_find_host_bridge(to_pci_dev(cxlds->dev)->bus);
> -	u32 mask =3D cxl_event_drain_mask(host_bridge);
> +	u32 mask =3D cxl_event_drain_mask(host_bridge, mds);
>  	bool handled =3D false;
>  	u32 status;

[Severity: High]
Can caching mask before the loop in cxl_event_thread() cause a data race
and infinite livelock when mds->dcd_supported is cleared concurrently?

cxl_event_drain_mask() and cxl_mem_get_event_records() read
mds->dcd_supported without locking or READ_ONCE(), while
cxl_disable_dcd(mds) can clear it asynchronously from
cxl_dcd_dsmas_missing() during cxl_endpoint_port_probe() (or from
cxl_irqsetup() if DCD IRQ setup fails after standard IRQs are enabled):

CPU0 (endpoint probe)             CPU1 (cxl_event_thread)
                                  mask =3D cxl_event_drain_mask(...)
                                    /* includes CXLDEV_EVENT_STATUS_DCD */
cxl_dcd_dsmas_missing()
  cxl_disable_dcd(mds)
    mds->dcd_supported =3D false
                                  do {
                                    status =3D readl(...) & mask
                                    cxl_mem_get_event_records(mds, status)
                                      /* dcd_supported is false: skips DCD =
*/
                                  } while (status)  <-- spins forever

Because CXLDEV_EVENT_STATUS_DCD remains asserted in hardware and mask is
never refreshed inside the loop, cxl_event_thread() livelocks forever and
permanently hangs devm_free_irq() on PCI device unbind or removal.

[1] https://lore.kernel.org/r/awXli-IrNpWrDC0t@aschofie-mobl2.lan

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216014157.1795=
9-1-anisa.su887@gmail.com?part=3D4
