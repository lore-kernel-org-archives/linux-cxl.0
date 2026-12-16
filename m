Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386765;
	b=a1W6kksxpBxwAZHvzcKRVVYB0PZ+RLKqMcEmRrs6G+kUJtyeJeGBv6UeOyp++SGeDi5t
	 D4lS70lAkJeN6HaE4aq5Vm9QFI/coZePsIf9TMOLiOHkhG42KuzPfib0On/EzlJUbAA6/
	 9k5JWufBuJfXEk5H6kEjX6A+p+1XbOiBzv/i5JiyPncVAjdFVyKed5mnkxZX71pyKMc+s
	 /ruyQpbwV4odvfLTAgB6Mkm+D4KST4tbE9L0LQNA92qjt4+HG04cUt1JsWoxLVHrtE1XH
	 OWFp3opuQsvIkVsGRbEyu22ACyK8uIrVHn1Jaf0JERq2V/ZA/BSlOBFbvRRLGD7aqzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386765;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PYTmk4dbB1YGwq+EPlNYzYwPZv6RNS2StU3T8aFOQEM=;
	b=Jg+sZ2Vcpi/AZS5qWJi7Tvf0yAYB/pVihdYchUopB6rBy0I4bhJ5ITyKx2ppgzbwHi7a
	 Y5Nc0csqFrP0DN8FvmyxgVnrtrCYnGEY3LF2QIMeNc+alXsjUgBDtbqSAgNDnhPPkyYoF
	 sG400ujdeeioT1zYO1TkUSEvk4VgnnF9svnaBbUmw5IaT52Ihxi6UOlK42tTERqtzE414
	 2BHO+tEO1pbhSlaxJaGu56pg7ETBcpTelb6vq1qMhe8s4PAAooxMlEry+3qAWFOKMFvyR
	 wlsdQSxWgvI///OrdSUy980264OGmwnB/uxF4pKSPu2dx+RCDdNo/Uvb5H0yA7xW/PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jnV8L8Ns;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A256606A31D
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 02:06:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jnV8L8Ns
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB8B01F00936;
	Wed, 16 Dec 2026 02:06:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386764;
	bh=PYTmk4dbB1YGwq+EPlNYzYwPZv6RNS2StU3T8aFOQEM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=jnV8L8NseqDLAa0IrPopfyKUXJcRCeMJGqYrPjy5bVGw8jiHk0/u4jEV8s9DiBGEG
	 8PNhOkni5iL7Dy4NZOUsVcmZiiiAj25Jh7G9+FoM8P/ZnHCGEApgnoVOS8otB49qqY
	 Hr0GjgNTbIqnqh4aacxIoamdy8yB4+7K3ZdRJJBTpbivU/C/DGGalMJTirQdU5MHDw
	 OFGrGmG6P55edAnSaKhNSB85Z5nTXhf85jW8tBHPmfg+7yG7hlC8jWbtRyhZ3zF7v/
	 H6zX9ONi3nbxvLZwk/5cRfvUCqUg1Z+RWuIgcFEG8+3x4HNdPVK30Wco3i2G2yGkBq
	 kcsjiIBEGKOXA==
Message-ID: <sashiko-outbox-271849@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 19/20] tools/testing/cxl: Make event logs dynamic
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anisa Su" <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org
In-Reply-To: <20261216014157.17959-20-anisa.su887@gmail.com>
References: <20261216014157.17959-1-anisa.su887@gmail.com>
 <20261216014157.17959-20-anisa.su887@gmail.com>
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
Date: Wed, 16 Dec 2026 02:06:04 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] cxl/test: off-by-one event log capacity and extra FAIL event
  alter test output
- [Medium] cxl/test: OOB log->events[] access and invalid free in
  mock_clear_event()
- [Medium] cxl/test: LIFO devres teardown causes UAF on runtime events
  in mock_get_event()
- [Low] cxl/test: undrained events and ev_status on OOM in
  cxl_mock_event_trigger()
- [Low] cxl/test: TOCTOU race in mock_clear_event() drops unreported
  log->nr_overflow
--

commit 0862e176c55ee2a1e1c2a9582b59512f4d8cce35
Author: Ira Weiny <iweiny@kernel.org>

tools/testing/cxl: Make event logs dynamic

This commit replaces the static mock event log arrays in cxl_mock_mem
with dynamically allocated circular buffers indexed by 1-based handles
and protected by an rwlock.

> diff --git a/tools/testing/cxl/test/mem.c b/tools/testing/cxl/test/mem.c
> index c740372bdaaa5..b6147fa3c441b 100644
> --- a/tools/testing/cxl/test/mem.c
> +++ b/tools/testing/cxl/test/mem.c
> @@ -141,18 +141,26 @@ static struct {
> =20
>  #define PASS_TRY_LIMIT 3
> =20
> -#define CXL_TEST_EVENT_CNT_MAX 15
> +#define CXL_TEST_EVENT_CNT_MAX 16
> +/* 1 extra slot to accommodate that handles can't be 0 */
> +#define CXL_TEST_EVENT_ARRAY_SIZE (CXL_TEST_EVENT_CNT_MAX + 1)

[Severity: Medium]
Does CXL_TEST_EVENT_ARRAY_SIZE still leave the circular buffer with a
usable capacity of 15 rather than 16?

Index 0 is unused because handles cannot be 0, leaving 16 slots (1..16).
mes_add_event() reserves one of those slots as the full/empty sentinel
via event_inc_handle(log->last_handle) =3D=3D log->current_handle, so the
16th insertion overflows.

In cxl_mock_add_event_logs(), an extra mem_module event is also added to
CXL_EVENT_TYPE_FAIL, bringing total FAIL insertions from 17 to 18.
Against the 15-entry capacity, that displaces a hardware_replace record
into overflow and changes emitted totals from 13 generic / 2 mem_module
with overflow_err_count 2 to 12 generic / 3 mem_module with
overflow_err_count 3, breaking existing event tests despite the commit
message claiming to preserve their expected output.

[ ... ]

> @@ -329,23 +358,19 @@ static int mock_clear_event(struct device *dev, str=
uct cxl_mbox_cmd *cmd)
>  	if (!log)
>  		return 0; /* No mock data in this log */
> =20
> -	/*
> -	 * This check is technically not invalid per the specification AFAICS.
> -	 * (The host could 'guess' handles and clear them in order).
> -	 * However, this is not good behavior for the host so test it.
> -	 */
> -	if (log->clear_idx + pl->nr_recs > log->cur_idx) {
> -		dev_err(dev,
> -			"Attempting to clear more events than returned!\n");
> -		return -EINVAL;
> -	}
> +	guard(write_lock)(&log->lock);
> =20
>  	/* Check handle order prior to clearing events */
> -	for (nr =3D 0, handle =3D event_get_clear_handle(log);
> -	     nr < pl->nr_recs;
> -	     nr++, handle++) {
> +	handle =3D log->current_handle;
> +	for (nr =3D 0; nr < pl->nr_recs && handle !=3D log->last_handle;
> +	     nr++, handle =3D event_inc_handle(handle)) {
> +		dev_dbg(dev, "Checking clear of %d handle %u plhandle %u\n",
> +			log_type, handle,
> +			le16_to_cpu(pl->handles[nr]));
> +
>  		if (handle !=3D le16_to_cpu(pl->handles[nr])) {
> -			dev_err(dev, "Clearing events out of order\n");
> +			dev_err(dev, "Clearing events out of order %u %u\n",
> +				handle, le16_to_cpu(pl->handles[nr]));
>  			return -EINVAL;
>  		}
>  	}
> @@ -354,25 +379,12 @@ static int mock_clear_event(struct device *dev, str=
uct cxl_mbox_cmd *cmd)
>  		log->nr_overflow =3D 0;

[Severity: Low]
Can mock_clear_event() discard an overflow that mock_get_event() never
reported?

cxl_mem_get_records_log() issues Get Event and Clear Event as separate
mailbox commands, and mes_add_event() can increment log->nr_overflow
between them without holding mds->event.log_lock:

CPU0                              CPU1
cxl_mem_get_records_log()
  mock_get_event()
    read_lock(&log->lock)
    log->nr_overflow =3D=3D 0
    read_unlock(&log->lock)
                                  event_trigger_store()
                                    ...
                                      mes_add_event()
                                        write_lock(&log->lock)
                                        log->nr_overflow++
                                        write_unlock(&log->lock)
  mock_clear_event()
    write_lock(&log->lock)
    log->nr_overflow =3D 0          <-- unreported overflow dropped

Because the overflow was never returned with CXL_GET_EVENT_FLAG_OVERFLOW,
cxl_mem_get_records_log() misses trace_cxl_overflow() and skips DCD
resync.  Tracking whether the overflow was reported before clearing it
would avoid losing concurrent overflows.

>  	/* Clear events */
[ ... ]
> +	for (nr =3D 0; nr < pl->nr_recs; nr++)
> +		mes_del_event(dev, log, le16_to_cpu(pl->handles[nr]));

[Severity: Medium]
Can mock_clear_event() index out of bounds in log->events[] when
pl->nr_recs exceeds the number of pending events?

The validation loop above stops early when handle =3D=3D log->last_handle
without checking whether nr =3D=3D pl->nr_recs.  The clear loop then passes
all pl->nr_recs unvalidated 16-bit handles into mes_del_event(), which
indexes log->events[handle] without checking handle against
CXL_TEST_EVENT_ARRAY_SIZE.

A raw CXL_MBOX_OP_CLEAR_EVENT_RECORD ioctl on an empty or partially full
log can read and zero out-of-bounds memory past log->events[], pass an
arbitrary pointer to devm_kfree(), and advance log->current_handle past
log->last_handle, causing a NULL pointer dereference on the next
mock_get_event().  Returning -EINVAL when nr !=3D pl->nr_recs after the
validation loop would close this.

[ ... ]

> @@ -513,8 +525,30 @@ static int mock_set_timestamp(struct cxl_dev_state *=
cxlds,
>  	return 0;
>  }
> =20
> -static void cxl_mock_add_event_logs(struct mock_event_store *mes)
> +/* Create a dynamically allocated event out of a statically defined even=
t. */
> +static int add_event_from_static(struct cxl_mockmem_data *mdata,
> +				 enum cxl_event_log_type log_type,
> +				 struct cxl_event_record_raw *raw)
> +{
> +	struct device *dev =3D mdata->mds->cxlds.dev;
> +	struct cxl_event_record_raw *rec;
> +
> +	rec =3D devm_kmemdup(dev, raw, sizeof(*rec), GFP_KERNEL);
> +	if (!rec) {
> +		dev_err(dev, "Failed to alloc event for log\n");
> +		return -ENOMEM;
> +	}
> +	mes_add_event(mdata, log_type, rec);
> +
> +	return 0;
> +}

[Severity: Medium]
Can allocating runtime events with devm_kmemdup() cause a use-after-free
in mock_get_event() during device unbind?

Events added via event_trigger_store() are registered on dev after
devm_cxl_add_classdev(), so devres_release_all() frees them in LIFO order
before cxl_memdev_unregister() shuts down userspace mailbox ioctls,
leaving dangling pointers in log->events[]:

CPU0                            CPU1
device_release_driver()
  devres_release_all()
    remove_nodes(dev, ...)
    release_nodes()
      kfree(rec)
                                cxl_memdev_ioctl()
                                  mock_get_event()
                                    cur =3D log->events[handle]
                                    memcpy(..., cur, ...)  <-- use-after-fr=
ee
      cxl_memdev_unregister()

A concurrent mock_clear_event() in the same window also hits WARN_ON(rc)
in devm_kfree() because remove_nodes() has already emptied
dev->devres_head.  Allocating events with kmemdup()/kfree() and freeing
any remaining entries from a devm action registered before
devm_cxl_add_classdev() would keep the teardown order safe.

[ ... ]

> +	rc =3D rc ?: add_event_from_static(mdata, CXL_EVENT_TYPE_INFO, &maint_n=
eeded);
> +	rc =3D rc ?: add_event_from_static(mdata, CXL_EVENT_TYPE_INFO,
>  		      (struct cxl_event_record_raw *)&gen_media);
> -	mes_add_event(mes, CXL_EVENT_TYPE_INFO,
> +	rc =3D rc ?: add_event_from_static(mdata, CXL_EVENT_TYPE_INFO,
>  		      (struct cxl_event_record_raw *)&mem_module);
>  	mes->ev_status |=3D CXLDEV_EVENT_STATUS_INFO;
[ ... ]
> +	rc =3D rc ?: add_event_from_static(mdata, CXL_EVENT_TYPE_FATAL, &hardwa=
re_replace);
> +	rc =3D rc ?: add_event_from_static(mdata, CXL_EVENT_TYPE_FATAL,
>  		      (struct cxl_event_record_raw *)&dram);
>  	mes->ev_status |=3D CXLDEV_EVENT_STATUS_FATAL;
> +
> +	return rc;
> +}
> +
> +static int cxl_mock_event_trigger(struct device *dev)
> +{
> +	struct cxl_mockmem_data *mdata =3D dev_get_drvdata(dev);
> +	struct mock_event_store *mes =3D &mdata->mes;
> +	int rc;
> +
> +	rc =3D cxl_mock_add_event_logs(mdata);
> +	if (rc)
> +		return rc;
> +	cxl_mem_get_event_records(mdata->mds, mes->ev_status);
> +
> +	return 0;
>  }

[Severity: Low]
Does a partial allocation failure in cxl_mock_add_event_logs() leave
already-queued events undrained in mock_logs[] when called from
cxl_mock_event_trigger()?

When devm_kmemdup() returns -ENOMEM partway through, cxl_mock_event_trigger=
()
returns without draining the records that were already enqueued, so they
stay in mock_logs[] and mix into the next event_trigger run.  In
addition, mes->ev_status is updated unconditionally even after rc becomes
non-zero, setting status bits for logs that received no events.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216014157.1795=
9-1-anisa.su887@gmail.com?part=3D19
