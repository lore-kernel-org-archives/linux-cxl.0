Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387041;
	b=TVUsqmZl3hvpDmAavledDSi4vapFxAhYrQSOalOireNqtyRs4AqypJ10dWbj1nqxav8S
	 jOtMwhQo31mvgDwamArFWaEqX3uchiYXBB9Cg7K6xXcbsdpqQdjk2PzaxrwAWkgiUzWKY
	 CM10XkE1JjUt/afuePR3mB6P7b8gBh1ykC/F+az0YAdxcg7ZM7gzSp7vPy9J82P2O9I5I
	 uISQzFC/ykWzuImTTl4MfULW3SNlNu7r4WgXNNCUKB67ia+EVFGRAjLeEWkYX9lXF5+mi
	 FXiEmXU9eoAWkiIfbS9pnE5+JIosh7MvYKOJWa1KBveFRWPb/sp9R5b4oBgiEpSxApg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387041;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vvCJGCgIZxvZbgnQrXMWwIoxFeEoW/hShgBldCT/eow=;
	b=Fvtjgj26CtqLaeBTtQPk/rqfLQC7/oGUXKZvE9MvNsa29kLuNcx0K9ZHQDxhXcP6vF1N
	 xjpmLxzVfXPYRDyFmlnfNBtpAr1J4nF9YpwvZJosL7gCZ10C92AHja6LtkcFXnC3Bp/VD
	 tDGunB+ZxVAoaYlVYjTxG+hXVYfOTz3a8idSrbNlyeESf1CQzqaU9X56jVRGK39DFJYnJ
	 p3PggDGLRtogxFIZqFUcxqcxus+aXbWl9Xp4/MWjdv0EuYdyHcyU/moyhGdREOm8cJWDY
	 S0GF/Niv+PTqwGbqR+lf0TucupD/WzN8YRVaNN+X0HGoe3CjVv4DhShc48Nrw3JT8fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CT6LW/Hf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 812C7606A31D
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 02:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CT6LW/Hf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BD8C1F00936;
	Wed, 16 Dec 2026 02:10:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797387041;
	bh=vvCJGCgIZxvZbgnQrXMWwIoxFeEoW/hShgBldCT/eow=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=CT6LW/HfbJlaTHr4/+5nOCKRIeVnbwO9wJkqMJm64QIJPSzqq+1gOo3INEunk17xx
	 2/NKJ9A0NFNzdXZzMmNQxnJ4MmdjyM9MIx2gv3UhkEImsXbOUDKsfroE+9Aa4tvGii
	 7jQrD1g0EsQi9qN0sBElhu3oeS22aY7OOG6NJIRuv31nw1C+jjWJ1G1/bUzN02QSHq
	 cfXl0yK3syfIoLV56oiZV6AWZtQpKdAS6ZoFwRoJc6XmCmcZmko5/AxrmtuQYqTW2u
	 CyremaaZpbuAWDsnmRlx0Jsjbm+NN663MXjkrkbz4TRuJ94WXQ1uPEFtAHdt64uJlI
	 /P9NanTCyLJfg==
Message-ID: <sashiko-outbox-271851@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 20/20] tools/testing/cxl: Add DC Regions to mock mem
 data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anisa Su" <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org
In-Reply-To: <20261216014157.17959-21-anisa.su887@gmail.com>
References: <20261216014157.17959-1-anisa.su887@gmail.com>
 <20261216014157.17959-21-anisa.su887@gmail.com>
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
Date: Wed, 16 Dec 2026 02:10:40 +0000

Thank you for your contribution! Sashiko AI review found 17 potential
issues to consider:
- [Medium] cxl/test: dc_response_out_of_order() rejects sorted shared
  tag groups
- [Medium] cxl/test: mock_add_dc_response() mutates state without
  rollback on error
- [Medium] cxl/test: static UUID in pre_ext_info[] collides across mock
  regions
- [Medium] cxl/test: missing cmd->size_in and extent_list_size checks in
  DC mbox handlers
- [Medium] cxl/test: post-probe devm_kmemdup() in log_dc_event() causes
  teardown UAF
- [Medium] cxl/test: TOCTOU and lock-splitting races in DC extent
  injection and clear
- [Low] cxl/test: unused shared field and duplicate
  dc_inject_shared_extent
- [Low] cxl/test: dc_accept_extent() returns -ENOMEM for missing extents
- [Low] cxl/test: __dc_del_extent_store() deletes extents before tag
  validation
- [Low] cxl/test: zero-length deletes erase containing extents in mock
  mem
- [Low] cxl/test: format specifier mismatch for ARRAY_SIZE() in
  inject_prev_extents()
- [Low] cxl/test: unchecked u64 start + length overflow in DC extent
  overlap checks
- [Low] cxl/test: cxl_mock_mem_probe() enables DCD on CXL 1.1 cxl_rcd
  devices
- [Low] cxl/test: broken error handling in mark_extent_sent() and
  __dc_inject_extent_store()
- [Low] cxl/test: dc_lose_extent_store() mutates state before fallible
  log_dc_event()
- [Low] cxl/test: race in dc_lose_extent_store() can drop overflow flag
  before resync
- [Low] cxl/test: mock_get_dc_config() omits tail and mischecks size_out
--

commit 5755a7b677bd5c388ddb0c81ccaf5e9953e26642
Author: Ira Weiny <iweiny@kernel.org>

tools/testing/cxl: Add DC Regions to mock mem data

This commit adds Dynamic Capacity (DC) partition support, extent
tracking, mailbox command handlers, and sysfs injection and deletion
attributes to the cxl_test mock memory driver.

> diff --git a/tools/testing/cxl/test/mem.c b/tools/testing/cxl/test/mem.c
> index b6147fa3c441b..472bc9fb304e3 100644
> --- a/tools/testing/cxl/test/mem.c
> +++ b/tools/testing/cxl/test/mem.c

[ ... ]

> @@ -622,6 +666,247 @@ static int cxl_mock_event_trigger(struct device *de=
v)
>  	return 0;
>  }

[ ... ]

> +	/* Only an offered extent may be accepted (CXL r4.0 8.2.10.9.9.3) */
> +	ext =3D xa_load(&mdata->dc_sent_extents, start);
> +	if (!ext || ext->length !=3D length) {
> +		dev_err(dev, "Extent %#llx-%#llx not found\n",
> +			start, start + length);
> +		return -ENOMEM;
> +	}

[Severity: Low]
Should dc_accept_extent() return -EINVAL here instead of -ENOMEM?  An
unoffered or length-mismatched extent is a protocol error, not an
allocation failure (matching the overlap check below and
mock_dc_release()).  Unlike sibling handlers such as
mock_get_supported_features(), the new DC mailbox handlers also leave
cmd->return_code unset on protocol errors.

[ ... ]

> +/* Pretend to have some previous accepted extents */
> +static struct pre_ext_info {
> +	u64 offset;
> +	u64 length;
> +	const char *tag;
> +} pre_ext_info[] =3D {
> +	{
> +		.offset =3D SZ_128M,
> +		.length =3D SZ_64M,
> +		.tag =3D "",
> +	},
> +	{
> +		.offset =3D SZ_256M,
> +		.length =3D SZ_64M,
> +		.tag =3D "deadbeef-cafe-baad-f00d-fedcba987654",
> +	},
> +};

[Severity: Medium]
Does reusing the same static UUID across every mock memdev cause
recovery of the pre-injected tagged extent to fail when more than one
non-shareable mock dynamic_ram region is active?

cxl_mock_dc_partition_setup() injects pre_ext_info[] on every device
with pdev->id !=3D 0, while cxl_build_tag_group() enforces host-wide tag
uniqueness via cxl_tag_online().  When a second region probes, recovery
rejects the duplicate tag with -EBUSY and drops it without releasing it
back to the device, leaving that range stuck in dc_accepted_exts on the
second mock memdev.  Deriving a per-device UUID (for instance, folding
in pdev->id) would avoid the collision.

[ ... ]

> +	dev_dbg(dev, "Adding %ld pre-extents for testing\n",
> +		ARRAY_SIZE(pre_ext_info));

[Severity: Low]
Should this format specifier be %zu instead of %ld?  ARRAY_SIZE() has
type size_t, which causes a signedness mismatch on 64-bit builds and a
-Wformat mismatch on 32-bit builds.

[ ... ]

> @@ -1613,6 +1898,265 @@ static int mock_get_supported_features(struct cxl=
_mockmem_data *mdata,
>  	return 0;
>  }
> =20
> +static int mock_get_dc_config(struct device *dev,
> +			      struct cxl_mbox_cmd *cmd)
> +{
> +	struct cxl_mbox_get_dc_config_in *dc_config =3D cmd->payload_in;
> +	struct cxl_mockmem_data *mdata =3D dev_get_drvdata(dev);
> +	u8 partition_requested, partition_start_idx, partition_ret_cnt;
> +	struct cxl_mbox_get_dc_config_out *resp;
> +	int i;
> +
> +	partition_requested =3D min(dc_config->partition_count, NUM_MOCK_DC_REG=
IONS);
> +
> +	if (cmd->size_out < struct_size(resp, partition, partition_requested))
> +		return -EINVAL;

[Severity: Medium]
Can a short or empty raw mailbox command cause a NULL pointer
dereference or out-of-bounds read in the four new DC mailbox handlers?

Under CONFIG_CXL_MEM_RAW_COMMANDS, cxl_mem_raw_command_allowed() permits
CXL_MBOX_OP_GET_DC_CONFIG and CXL_MBOX_OP_GET_DC_EXTENT_LIST directly
(and ADD_DC_RESPONSE and RELEASE_DC when raw_allow_all is set).
cxl_mbox_cmd_ctor() leaves cmd->payload_in NULL when in_size is 0 and
allocates only in_size bytes otherwise, yet none of mock_get_dc_config(),
mock_get_dc_extent_list(), mock_add_dc_response(), or mock_dc_release()
check cmd->size_in against their input struct size.  In addition,
mock_add_dc_response() and mock_dc_release() iterate over
req->extent_list[i] without verifying
cmd->size_in >=3D struct_size(req, extent_list, list_size), and compare a
signed int i against u32 list_size.

> +	partition_start_idx =3D dc_config->start_partition_index;
> +	partition_ret_cnt =3D 0;
> +	if (partition_start_idx < NUM_MOCK_DC_REGIONS)
> +		partition_ret_cnt =3D min(partition_requested,
> +					NUM_MOCK_DC_REGIONS - partition_start_idx);
> +	/* partition[] is counted by partitions_returned: set it first */
> +	resp->partitions_returned =3D partition_ret_cnt;
> +	for (i =3D 0; i < partition_ret_cnt; i++)
> +		memcpy(&resp->partition[i],
> +		       &mdata->dc_partitions[partition_start_idx + i],
> +		       sizeof(resp->partition[i]));
> +	resp->avail_partition_count =3D NUM_MOCK_DC_REGIONS;
> +	cmd->size_out =3D struct_size(resp, partition, partition_ret_cnt);

[Severity: Low]
Does mock_get_dc_config() truncate the output payload by omitting
struct cxl_mbox_get_dc_config_tail from cmd->size_out?

CXL r4.0 Table 8-346 (and cxl_dev_dc_identify()) includes the 16-byte
tail after the returned partition descriptors, so returning
struct_size(resp, partition, partition_ret_cnt) reports a short payload
to spec-compliant callers.  Checking cmd->size_out against
partition_requested before clamping with start_partition_index also
rejects valid queries with start_partition_index >=3D NUM_MOCK_DC_REGIONS
and a zero-partition buffer.

[ ... ]

> +/*
> + * CXL r4.0 8.2.10.9.9.3: the host lists extents in the order the device
> + * offered them (Add Capacity events).  The host answers a chain one tag
> + * group at a time, so the order is checked among the entries of one tag.
> + */
> +static bool dc_response_out_of_order(struct cxl_mockmem_data *mdata,
> +				     struct cxl_mbox_dc_response *req, int i,
> +				     struct cxl_extent_data *ext)
> +{
> +	while (i-- > 0) {
> +		struct cxl_extent_data *prev =3D dc_response_extent(mdata, req, i);
> +
> +		if (prev && uuid_equal(&prev->uuid, &ext->uuid))
> +			return prev->offer_seq > ext->offer_seq;
> +	}
> +	return false;
> +}

[Severity: Medium]
Does dc_response_out_of_order() reject valid responses from
cxl_add_pending() when a shareable tag group is offered out of
shared_extn_seq order?

In drivers/cxl/core/mbox.c:cxl_add_pending(), each tag group is sorted
in place by shared_extn_seq before sending the response:

drivers/cxl/core/mbox.c:cxl_add_pending() {
	...
		list_sort(NULL, &group, extent_seq_compare);
	...
		list_splice_tail_init(&group, &accepted);
	}

	list_splice(&accepted, pending);

	if (!existing) {
		rc =3D cxl_send_dc_response(mds, CXL_MBOX_OP_ADD_DC_RESPONSE,
					  pending);
	...
}

If seq=3D1 is offered first (offer_seq=3DN) and seq=3D0 second
(offer_seq=3DN+1), the host replies with [seq=3D0, seq=3D1].
dc_response_out_of_order() then sees prev->offer_seq > ext->offer_seq
and fails the command with -EINVAL, causing cxl_add_pending() to drop
the entire chain while the first entry stays accepted on the mock
device.

> +static int mock_add_dc_response(struct device *dev,
> +				struct cxl_mbox_cmd *cmd)
> +{
> +	struct cxl_mbox_dc_response *req =3D cmd->payload_in;
> +	u32 list_size =3D le32_to_cpu(req->extent_list_size);
> +	struct cxl_mockmem_data *mdata =3D dev_get_drvdata(dev);
> +
> +	guard(mutex)(&mdata->ext_lock);
> +	for (int i =3D 0; i < list_size; i++) {
> +		u64 start =3D le64_to_cpu(req->extent_list[i].dpa_start);
> +		u64 length =3D le64_to_cpu(req->extent_list[i].length);
> +		struct cxl_extent_data *ext;
> +		int rc;
> +
> +		/* An out-of-order response is refused as Invalid Input */
> +		ext =3D dc_response_extent(mdata, req, i);
> +		if (ext && dc_response_out_of_order(mdata, req, i, ext)) {
> +			dev_err(dev, "Add-DC-Response out of order at extent %#llx\n",
> +				start);
> +			return -EINVAL;
> +		}
> +
> +		rc =3D dc_accept_extent(dev, start, length);
> +		if (rc)
> +			return rc;
> +	}
> +
> +	/* A More-chained response names the rest of the offer in its next part=
 */
> +	if (!(req->flags & CXL_DCD_EVENT_MORE))
> +		dc_clear_sent(dev);
> +	return 0;
> +}

[Severity: Medium]
Can an error on entry i > 0 in mock_add_dc_response() leave the mock
device permanently desynchronized from the host?

dc_accept_extent() immediately inserts each extent into
dc_accepted_exts, erases it from dc_sent_extents, and increments
dc_ext_generation.  If a later entry fails, earlier entries are never
rolled back and dc_clear_sent() is skipped, while cxl_add_pending()
calls discard_chain_groups() and drops the whole chain on any error.
Validating all entries before mutating state (as mock_dc_release() does)
would keep the command atomic.

[ ... ]

> +		if (start < extent_end && ext->dpa_start < end)
> +			kfree(xa_erase(&mdata->dc_fm_extents, ext->dpa_start));
> +	}
> +
> +	/*
> +	 * If the extent was accepted let it be for the host to drop
> +	 * later.
> +	 */
> +}
> +
> +/* A forced release takes the capacity back whether the host holds it or=
 not */
> +static void dc_drop_accepted(struct device *dev, u64 start, u64 length)
> +{
> +	struct cxl_mockmem_data *mdata =3D dev_get_drvdata(dev);
> +	struct cxl_extent_data *ext;
> +	unsigned long index;
> +
> +	guard(mutex)(&mdata->ext_lock);
> +	xa_for_each(&mdata->dc_accepted_exts, index, ext) {
> +		if (start >=3D ext->dpa_start + ext->length ||
> +		    ext->dpa_start >=3D start + length)
> +			continue;
> +		dev_dbg(dev, "Forcing release of accepted extent %#llx\n",
> +			ext->dpa_start);
> +		kfree(xa_erase(&mdata->dc_accepted_exts, ext->dpa_start));
> +		mdata->dc_ext_generation++;
> +	}
> +}

[Severity: Low]
Can a zero-length delete in dc_delete_extent() or dc_drop_accepted()
erase an extent that strictly contains start?

__dc_del_extent_store() accepts length =3D=3D 0, which makes end =3D=3D sta=
rt.
In that case (start < extent_end && ext->dpa_start < end) is true for
any extent with ext->dpa_start < start < extent_end, and
dc_drop_accepted() hits the same bug, erasing the containing extent and
bumping dc_ext_generation.  Returning early when !length would prevent
matching empty ranges.

[ ... ]

> @@ -1859,6 +2429,18 @@ static int cxl_mock_mem_probe(struct platform_devi=
ce *pdev)
>  	if (rc)
>  		return rc;
> =20
> +	/*
> +	 * cxl_walk_cel() forces DCD off until the dax plumbing lands; the
> +	 * mock devices are the one place the extent handling can be
> +	 * exercised before then, so enable it for them here.
> +	 */
> +	mds->dcd_supported =3D true;
> +	if (cxl_dcd_supported(mds)) {
> +		rc =3D cxl_configure_dcd(mds, &range_info);
> +		if (rc)
> +			cxl_disable_dcd(mds);
> +	}

[Severity: Low]
Should DCD setup be skipped when cxlds->rcd is true?
cxl_mock_mem_probe() also binds to CXL 1.1 cxl_rcd platform devices, so
enabling DCD unconditionally attaches a 512M dynamic_ram_1 partition and
pre-injected DC extents to mock RCDs that do not support Dynamic
Capacity.

[ ... ]

> @@ -1968,11 +2550,392 @@ static ssize_t sanitize_timeout_store(struct dev=
ice *dev,
> =20
>  static DEVICE_ATTR_RW(sanitize_timeout);
> =20
> +/* Return if the proposed extent would break the test code */
> +static bool new_extent_valid(struct device *dev, size_t new_start,
> +			     size_t new_len)
> +{
> +	struct cxl_mockmem_data *mdata =3D dev_get_drvdata(dev);
> +	struct cxl_extent_data *extent;
> +	size_t new_end, i;
> +
> +	if (!new_len)
> +		return false;
> +
> +	new_end =3D new_start + new_len;

[Severity: Low]
Can a wrapping start + length value bypass extent overlap checks?

new_extent_valid() computes new_start + new_len without
check_add_overflow(), and dc_accept_extent(), dc_delete_extent(), and
dc_drop_accepted() all use unchecked start + length additions.  If a
negative test writes a range that wraps u64, dc_accept_extent() can
accept an overlapping extent and dc_delete_extent() / dc_drop_accepted()
can miss overlapping entries.

[ ... ]

> +static int log_dc_event(struct cxl_mockmem_data *mdata, enum dc_event ty=
pe,
> +			u64 start, u64 length, const char *tag_str,
> +			u16 shared_extn_seq, bool more)
> +{
> +	struct device *dev =3D mdata->mds->cxlds.dev;
> +	struct cxl_test_dcd *dcd_event;
> +	uuid_t tag;
> +	int rc;
> +
> +	dev_dbg(dev, "mock device log event %d\n", type);
> +
> +	dcd_event =3D devm_kmemdup(dev, &dcd_event_rec_template,
> +				 sizeof(*dcd_event), GFP_KERNEL);

[Severity: Medium]
Can allocating dcd_event with devm_kmemdup() post-probe cause a
use-after-free in mock_get_event() during driver unbind?

Because log_dc_event() runs from sysfs after cxl_mock_mem_probe() has
already called devm_cxl_add_classdev(), its devres entry is freed ahead
of cxl_memdev_unregister() in LIFO teardown order, without locking
log->lock or clearing log->events[handle]:

CPU0                            CPU1
driver unbind
  devres_release_all()
    devm_kfree(dcd_event)
                                /dev/cxl/memX RAW ioctl
                                  mock_get_event()
                                    cur =3D log->events[handle]
                                    memcpy(..., cur, ...)  <-- use-after-fr=
ee
    cxl_memdev_unregister()
      cxl_memdev_shutdown()

A concurrent mock_clear_event() -> mes_del_event() -> devm_kfree() in
the same window also hits WARN_ON(rc) on the already-released devres
entry.  Using kmemdup()/kfree() and draining the log in a devres action
registered before devm_cxl_add_classdev() would avoid this.

[ ... ]

> +static void mark_extent_sent(struct device *dev, unsigned long long star=
t)
> +{
> +	struct cxl_mockmem_data *mdata =3D dev_get_drvdata(dev);
> +	struct cxl_extent_data *ext;
> +
> +	guard(mutex)(&mdata->ext_lock);
> +	ext =3D xa_erase(&mdata->dc_fm_extents, start);
> +	/* A concurrent delete may have removed it. */
> +	if (!ext)
> +		return;
> +	/* Record the order extents are offered to the host (event order). */
> +	ext->offer_seq =3D mdata->dc_offer_seq++;
> +	if (xa_insert(&mdata->dc_sent_extents, ext->dpa_start, ext, GFP_KERNEL)=
) {
> +		dev_err(dev, "Failed to mark extent %#llx sent\n", ext->dpa_start);
> +		kfree(ext);
> +	}
> +}

[Severity: Low]
Should mark_extent_sent() return an error instead of void?  If a
concurrent delete removes the extent or xa_insert() fails and frees ext,
__dc_inject_extent_store() still calls log_dc_event() for an extent
absent from dc_sent_extents, causing the host's response to fail.
Conversely, if log_dc_event() fails after mark_extent_sent() succeeds,
__dc_inject_extent_store() leaves the extent orphaned in
dc_sent_extents, blocking future injections at that start DPA.

[ ... ]

> +	if (!new_extent_valid(dev, start, length))
> +		return -EINVAL;
> +
> +	rc =3D add_fm_extent(dev, start, length, uuid_str, shared_extn_seq,
> +			   shared);
> +	if (rc) {
> +		dev_err(dev, "Failed to add extent DPA:%#llx LEN:%#llx; %d\n",
> +			start, length, rc);
> +		return rc;
> +	}
> +
> +	mark_extent_sent(dev, start);
> +	rc =3D log_dc_event(mdata, DCD_ADD_CAPACITY, start, length, uuid_str,
> +			  shared_extn_seq, more);

[Severity: Medium]
Can concurrent sysfs writes to dc_inject_extent race across the unlocked
gaps between new_extent_valid(), add_fm_extent(), mark_extent_sent(),
and log_dc_event()?

Because mdata->ext_lock is dropped between each step, two concurrent
injects of distinct extents E1 and E2 can invert event-log order against
offer_seq, or have a non-MORE response wipe the second offer before the
host reads it:

CPU0 (inject E1, more=3D0)          CPU1 (inject E2)
mark_extent_sent(E1)
log_dc_event(E1)
  cxl_mem_get_event_records()
                                  mark_extent_sent(E2)
                                    xa_insert(dc_sent_extents, E2)
    mock_add_dc_response(E1)
      dc_clear_sent()
        kfree(E2)                 <-- E2 wiped before host sees event
                                  log_dc_event(E2)
                                    mock_add_dc_response(E2)  <-- fails

Two concurrent injects of the same start DPA can also both pass
new_extent_valid() and either emit an event for a dropped extent or
insert a duplicate into dc_sent_extents.

[ ... ]

> +static ssize_t dc_inject_extent_store(struct device *dev,
> +				      struct device_attribute *attr,
> +				      const char *buf, size_t count)
> +{
> +	return __dc_inject_extent_store(dev, attr, buf, count, false);
> +}
> +static DEVICE_ATTR_WO(dc_inject_extent);
> +
> +static ssize_t dc_inject_shared_extent_store(struct device *dev,
> +					     struct device_attribute *attr,
> +					     const char *buf, size_t count)
> +{
> +	return __dc_inject_extent_store(dev, attr, buf, count, true);
> +}
> +static DEVICE_ATTR_WO(dc_inject_shared_extent);

[Severity: Low]
Is dc_inject_shared_extent missing intended behavior, or is it dead
code?  Its only difference from dc_inject_extent is passing shared=3Dtrue
into __dc_inject_extent_store(), which stores it in
cxl_extent_data::shared and never reads it again.  Both attributes parse
the same format (including shared_extn_seq) and emit identical
DCD_ADD_CAPACITY events, even though the commit message describes
dc_inject_shared_extent as distinct.

[ ... ]

> +	dc_delete_extent(dev, start, length);
> +
> +	if (type =3D=3D DCD_FORCED_CAPACITY_RELEASE) {
> +		dev_dbg(dev, "Forcing delete of extent %#llx len:%#llx\n",
> +			start, length);
> +		dc_drop_accepted(dev, start, length);
> +	}
> +
> +	rc =3D log_dc_event(mdata, type, start, length, uuid_str,
> +			  shared_extn_seq, more);
> +	if (rc) {
> +		dev_err(dev, "Failed to add event %d\n", rc);
> +		return rc;
> +	}

[Severity: Low]
Can a malformed UUID in __dc_del_extent_store() erase extents without
notifying the host?  dc_delete_extent() and dc_drop_accepted() remove
matching extents and increment dc_ext_generation before log_dc_event()
validates uuid_str with parse_tag() or allocates the event record.

[ ... ]

> +	scoped_guard(mutex, &mdata->ext_lock) {
> +		struct cxl_extent_data *ext;
> +
> +		ext =3D xa_erase(&mdata->dc_accepted_exts, start);
> +		if (!ext)
> +			return -ENOENT;
> +		kfree(ext);
> +		mdata->dc_ext_generation++;
> +	}

[Severity: Low]
Can an allocation failure in log_dc_event() leave dc_lose_extent_store()
having already freed the accepted extent and incremented
dc_ext_generation and log->nr_overflow without queuing a record?
Allocating the event record before mutating state would avoid
desynchronizing the mock device on -ENOMEM.

> +	scoped_guard(write_lock, &log->lock)
> +		log->nr_overflow++;
> +
> +	/* The host only sees the overflow flag along with a record */
> +	rc =3D log_dc_event(mdata, DCD_REGION_CONFIGURATION_UPDATED, 0, 0, "", =
0,
> +			  false);
> +	return rc ?: count;

[Severity: Low]
Can incrementing log->nr_overflow separately from queuing the record
lose the overflow flag when another DCD event batch is in flight?

CPU0 (dc_lose_extent)             CPU1 (cxl_mem_get_records_log)
                                  mock_get_event()  /* nr_overflow =3D=3D 0=
 */
write_lock(&log->lock)
  log->nr_overflow++
write_unlock(&log->lock)
                                  mock_clear_event()
                                    log->nr_overflow =3D 0  <-- overflow lo=
st
log_dc_event(...)
  mock_get_event()  /* no OVERFLOW flag, cxl_dc_resync() skipped */

Because mock_clear_event() unconditionally resets log->nr_overflow to 0,
the dummy record queued afterward is read without
CXL_GET_EVENT_FLAG_OVERFLOW and cxl_dc_resync() never runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216014157.1795=
9-1-anisa.su887@gmail.com?part=3D20
