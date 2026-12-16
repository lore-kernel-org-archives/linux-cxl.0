Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454364;
	b=H52wbeR0v1ElyGZtRZHArBKbh7VlxNQgYm5ot7Oe2XVsHyalSmADRhplSb5WiMKsgQwq
	 oD/Y1JkRrJhFdCYsa6lfhGNnvp3GNkYZO0F6NWxd2HXKGSWSV5+NPr9o45+O/oJTGyqO+
	 PCdMAFR/uvlU/VDIrpjfjIAHz3UWqbDVpNibvNPCd9veor70vrijikrfUhDlq20KDnzmP
	 q1YliOWg7mFiubtFLuLA8CHoKbpFk0+wlZlK4vC2PIymtW8PehPqMsAl0IEANeL4snZu0
	 vvV/Lj15lg19c96LpQB2DMdS1rPIzkx4qAUBXD2F30BKFJim8uNzrkJrOc46gw+sY7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454364;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WumU8ML/Ft5sBEhjxP4X+RTkcl3MYVgHwOJ11xVD7z4=;
	b=naXUop7b3rBaJBLWgo8cxzddbSnnQ2fJquDho3gvNu70epj2UMr4pTPqKxQZ1LriIj7n
	 xx8yNOcdYmW3Ahap1X+TnmDdRluOtPcx8J911M0nSh+hlxFO5lSgAlJUlIwnFzxpQgY9j
	 DNBqQZk68zNwg6k9v5n0VUh/YzraAtYHuHFN2pDSJjMFm9vXfUhXrFqG/u6Goz7BGq2J0
	 ENUHW1DaK9tLf/5YkLTWlEuRlQRBQmAvfcXqwlA4ffSd4lF51SMgmc87HYzWnXx5DgvnS
	 KOEf4LQYh6gABB1pC3YX/OATEITsxMAuImTnr9NGfEYXgeOLv0XvpDC8k5fOo+IOp/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mHt+CELK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9CE0606A6AA;
	Wed, 16 Dec 2026 20:52:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mHt+CELK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 360CF1F01565;
	Wed, 16 Dec 2026 20:52:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454364;
	bh=WumU8ML/Ft5sBEhjxP4X+RTkcl3MYVgHwOJ11xVD7z4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mHt+CELKb+vUU09YHv9iEiCPAKlLLOa1TJNatK+Og2b1iUFNzSQxob56KVScEh2Qx
	 wPvzRZ6ncprUNvvTQQA0J96rEnZj0jHiqkjFQmGAmKvbLCUOebeGkOLqsao7M11sV2
	 AkemtWY+23QjDoycGy0So4HdG85KMwfgPCNDntGQM0bwxrpXi8Jjj8XXhxxFzsVTKj
	 wRFmTPwqMsr9UUK52JGkZtNSBTuk4JsOGZocAkGVNtPJt3riYlNDpAt20h0jHRbf06
	 H9R1y+z5Xo409nVSrPTWDAfA6tOoZ49VQp8qRgf9+ZLyFZnpNwbTS18gk5uCvbAcs/
	 sLwLNwuer9pUQ==
From: PJ Waskiewicz <ppwaskie@kernel.org>
To: linux-cxl@vger.kernel.org,
	dave.jiang@intel.com,
	jic23@kernel.org
Cc: dave@stgolabs.net,
	alison.schofield@intel.com,
	vishal.l.verma@intel.com,
	iweiny@kernel.org,
	ming.li@zohomail.com,
	benjamin.cheatham@amd.com,
	icheng@nvidia.com,
	alejandro.lucero-palau@amd.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 4/6] cxl/region: Release provider mappings after decommit
Date: Wed, 16 Dec 2026 12:52:32 -0800
Message-ID: <20261216205237.499403-5-ppwaskie@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216205237.499403-1-ppwaskie@kernel.org>
References: <20261216205237.499403-1-ppwaskie@kernel.org>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Allow a quiesced Type-2 provider to release an adopted or software-created
single-target RAM region without detaching its memdev. Keep the root
window and DPA pool registered. Reject layouts that do not support the
selected direct host/endpoint reset path, and leave firmware-fixed root
windows alone: a provider may attach to a mapping there, but may neither
release it nor create one.

Hold the relevant bindings and serialize ownership and resource changes.
Take the device and root decoder locks without waiting and return -EBUSY
on contention, because teardown takes them in the opposite order.
Propagate cache invalidation errors and release address space only after
the host and endpoint have both stopped decoding. Clear the cached switch
decoder range before dropping the last target reference. On failure keep
the reservations and mark the mapping as needing reset. This explicit
operation cannot veto forced unbind or surprise removal.

Use the host decoder returned by path validation for reset preparation
under the same locks. This avoids repeating the lookup after cache
invalidation.

Unwind cache invalidation failures before programming as uncommitted.
Use the same checked rollback for partial or late commits during
creation, retaining reservations if rollback cannot confirm decode
stopped.

Attach directly to an already-associated decoder rather than making it
depend on other root windows. For an unassociated endpoint, check for
orphaned ownership and in-use decoders before reporting an empty mapping.
A committed zero-size decoder left by firmware maps nothing and does not
count as in use.

Document that a failed registration must fail the provider's probe, and
describe provider ownership in the region "locked" ABI entry.

Keep cxl_test working with these requirements: give the mock decoders a
reset preparation callback that acknowledges immediately unless locked,
and serialize the probe-time region operations of the two mock
accelerators.

Link: https://lore.kernel.org/r/20261215072853.MiOIOlL9-lkp@intel.com/
Signed-off-by: PJ Waskiewicz <ppwaskie@kernel.org>
---
 Documentation/ABI/testing/sysfs-bus-cxl |   5 +-
 drivers/cxl/core/region.c               | 771 +++++++++++++++++++-----
 drivers/cxl/cxl.h                       |   4 +-
 drivers/cxl/cxlmem.h                    |   6 +
 drivers/cxl/mem.c                       |  94 ++-
 include/cxl/cxl.h                       |   1 +
 tools/testing/cxl/test/accel.c          |   8 +
 tools/testing/cxl/test/cxl.c            |  19 +
 8 files changed, 735 insertions(+), 173 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-bus-cxl b/Documentation/ABI/testing/sysfs-bus-cxl
index bcbbfc0419c6..2cff4a201b71 100644
--- a/Documentation/ABI/testing/sysfs-bus-cxl
+++ b/Documentation/ABI/testing/sysfs-bus-cxl
@@ -549,7 +549,10 @@ Description:
 		a BIOS or platform dependent configuration. Regions created as
 		locked are never permitted to be destroyed. Resets to participating
 		decoders will not result in a region destroy and will not free the
-		decoder resources.
+		decoder resources. A region owned by an accelerator (CXL Type-2)
+		driver is also reported as locked: userspace cannot reconfigure
+		or destroy it, but that driver may release it when no BIOS,
+		platform or decoder lock applies.
 
 
 What:		/sys/bus/cxl/devices/regionZ/mode
diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
index d0cb13d872bc..ada994cbf306 100644
--- a/drivers/cxl/core/region.c
+++ b/drivers/cxl/core/region.c
@@ -262,28 +262,15 @@ static int cxl_region_invalidate_memregion(struct cxl_region *cxlr)
 
 	if (!cxlr->params.res)
 		return -ENXIO;
-	cpu_cache_invalidate_memregion(cxlr->params.res->start,
-				       resource_size(cxlr->params.res));
-	return 0;
+	return cpu_cache_invalidate_memregion(cxlr->params.res->start,
+					     resource_size(cxlr->params.res));
 }
 
-static void cxl_region_decode_reset(struct cxl_region *cxlr, int count)
+static void __cxl_region_decode_reset(struct cxl_region *cxlr, int count)
 {
 	struct cxl_region_params *p = &cxlr->params;
 	int i;
 
-	/* Provider ownership must not suppress reset of software-created regions. */
-	if (test_bit(CXL_REGION_F_LOCK, &cxlr->flags) &&
-	    test_bit(CXL_REGION_F_AUTO, &cxlr->flags))
-		return;
-
-	/*
-	 * Before region teardown attempt to flush, evict any data cached for
-	 * this region, or scream loudly about missing arch / platform support
-	 * for CXL teardown.
-	 */
-	cxl_region_invalidate_memregion(cxlr);
-
 	for (i = count - 1; i >= 0; i--) {
 		struct cxl_endpoint_decoder *cxled = p->targets[i];
 		struct cxl_memdev *cxlmd = cxled_to_memdev(cxled);
@@ -318,6 +305,22 @@ static void cxl_region_decode_reset(struct cxl_region *cxlr, int count)
 	clear_bit(CXL_REGION_F_NEEDS_RESET, &cxlr->flags);
 }
 
+static void cxl_region_decode_reset(struct cxl_region *cxlr, int count)
+{
+	/* Provider ownership must not suppress reset of software-created regions. */
+	if (test_bit(CXL_REGION_F_LOCK, &cxlr->flags) &&
+	    test_bit(CXL_REGION_F_AUTO, &cxlr->flags))
+		return;
+
+	/*
+	 * Before region teardown attempt to flush, evict any data cached for
+	 * this region, or scream loudly about missing arch / platform support
+	 * for CXL teardown.
+	 */
+	cxl_region_invalidate_memregion(cxlr);
+	__cxl_region_decode_reset(cxlr, count);
+}
+
 static int commit_decoder(struct cxl_decoder *cxld)
 {
 	struct cxl_switch_decoder *cxlsd = NULL;
@@ -4456,6 +4459,363 @@ static int first_mapped_decoder(struct device *dev, const void *data)
 	return 0;
 }
 
+static int cxl_provider_region_supported(struct cxl_region *cxlr,
+					 struct cxl_memdev *cxlmd)
+{
+	if (cxlr->provider != cxlmd)
+		return -EPERM;
+	if (cxlr->cxlrd->cxlsd.cxld.flags & CXL_DECODER_F_LOCK)
+		return -EPERM;
+	if (cxlr->type != CXL_DECODER_DEVMEM || cxlr->mode != CXL_PARTMODE_RAM)
+		return -EOPNOTSUPP;
+	if (cxl_root_decoder_is_bi(cxlr->cxlrd) || cxlr->params.cache_size ||
+	    test_bit(CXL_REGION_F_NORMALIZED_ADDRESSING, &cxlr->flags))
+		return -EOPNOTSUPP;
+	if (cxlr->cxlrd->dead)
+		return -ENXIO;
+	return 0;
+}
+
+static int cxl_provider_target_valid(struct cxl_region *cxlr,
+				     struct cxl_endpoint_decoder *cxled)
+{
+	struct cxl_region_params *p = &cxlr->params;
+
+	if (p->state < CXL_CONFIG_ACTIVE || !p->res)
+		return -ENXIO;
+	if (p->nr_targets != 1 || p->interleave_ways != 1)
+		return -EOPNOTSUPP;
+	if (p->targets[0] != cxled || cxled->pos != 0)
+		return -ENXIO;
+	return 0;
+}
+
+static int cxl_provider_decoder_ready(struct cxl_decoder *cxld)
+{
+	struct cxl_port *port = to_cxl_port(cxld->dev.parent);
+	int expected = port->commit_end + !(cxld->flags & CXL_DECODER_F_ENABLE);
+
+	if (!cxld->reset || !cxld->reset_prepare)
+		return -EOPNOTSUPP;
+	if (cxld->flags & CXL_DECODER_F_LOCK)
+		return -EPERM;
+	if (cxld->id != expected)
+		return -EBUSY;
+	return 0;
+}
+
+static struct cxl_port *cxl_provider_host_port(struct cxl_port *endpoint)
+{
+	struct cxl_port *host = to_cxl_port(endpoint->dev.parent);
+
+	if (is_cxl_root(host))
+		return ERR_PTR(-EOPNOTSUPP);
+	if (!is_cxl_root(to_cxl_port(host->dev.parent)))
+		return ERR_PTR(-EOPNOTSUPP);
+	return host;
+}
+
+static struct cxl_decoder *cxl_provider_host_decoder(struct cxl_region *cxlr,
+						     struct cxl_endpoint_decoder *cxled)
+{
+	struct cxl_port *host = cxl_provider_host_port(cxled_to_port(cxled));
+	struct cxl_region_ref *cxl_rr;
+
+	if (IS_ERR(host))
+		return ERR_CAST(host);
+	cxl_rr = cxl_rr_load(host, cxlr);
+	if (!cxl_rr)
+		return ERR_PTR(-ENXIO);
+	if (cxl_rr->nr_eps != 1 || cxl_rr->nr_targets != 1)
+		return ERR_PTR(-EBUSY);
+	return cxl_rr->decoder;
+}
+
+static struct cxl_decoder *
+cxl_provider_validate_path(struct cxl_region *cxlr,
+			   struct cxl_endpoint_decoder *cxled)
+{
+	struct cxl_memdev *cxlmd = cxled_to_memdev(cxled);
+	struct cxl_port *endpoint = cxled_to_port(cxled);
+	struct cxl_decoder *host;
+	int rc;
+
+	lockdep_assert_held_write(&cxl_rwsem.region);
+	lockdep_assert_held(&cxl_rwsem.dpa);
+	rc = cxl_provider_region_supported(cxlr, cxlmd);
+	if (rc)
+		return ERR_PTR(rc);
+	rc = cxl_provider_target_valid(cxlr, cxled);
+	if (rc)
+		return ERR_PTR(rc);
+	if (!cxled->dpa_res || cxled->cxld.id != endpoint->hdm_end)
+		return ERR_PTR(-EBUSY);
+	host = cxl_provider_host_decoder(cxlr, cxled);
+	if (IS_ERR(host))
+		return host;
+	rc = cxl_provider_decoder_ready(host);
+	if (rc)
+		return ERR_PTR(rc);
+	rc = cxl_provider_decoder_ready(&cxled->cxld);
+	return rc ? ERR_PTR(rc) : host;
+}
+
+static int cxl_provider_decode_commit(struct cxl_region *cxlr)
+{
+	struct cxl_endpoint_decoder *cxled = cxlr->params.targets[0];
+	struct cxl_decoder *host = cxl_provider_host_decoder(cxlr, cxled);
+	int rc;
+
+	if (IS_ERR(host))
+		return PTR_ERR(host);
+	/* Failed programming is retained until the owner's acknowledged rollback. */
+	rc = commit_decoder(&cxled->cxld);
+	if (rc)
+		return rc;
+	return commit_decoder(host);
+}
+
+/* Caller pins both bindings and retains all resources until every ACK succeeds. */
+static int cxl_provider_detach_region(struct cxl_region *cxlr,
+				      struct cxl_endpoint_decoder *cxled)
+{
+	struct cxl_decoder *host;
+	struct cxl_region *detach;
+	int rc;
+
+	lockdep_assert_held_write(&cxl_rwsem.region);
+	lockdep_assert_held_write(&cxl_rwsem.dpa);
+	host = cxl_provider_validate_path(cxlr, cxled);
+	if (IS_ERR(host))
+		return PTR_ERR(host);
+	set_bit(CXL_REGION_F_NEEDS_RESET, &cxlr->flags);
+	rc = cxl_region_invalidate_memregion(cxlr);
+	if (rc)
+		return rc;
+	rc = host->reset_prepare(host);
+	if (rc)
+		return rc;
+	rc = cxled->cxld.reset_prepare(&cxled->cxld);
+	if (rc)
+		return rc;
+
+	clear_bit(CXL_REGION_F_AUTO, &cxlr->flags);
+	__cxl_region_decode_reset(cxlr, 1);
+	/* The last target detach drops the switch decoder's region reference. */
+	cxl_region_teardown_targets(cxlr);
+	cxlr->params.state = CXL_CONFIG_ACTIVE;
+	detach = __cxl_decoder_detach(cxlr, cxled, 0, DETACH_ONLY);
+	if (!detach) {
+		set_bit(CXL_REGION_F_NEEDS_RESET, &cxlr->flags);
+		return -ENXIO;
+	}
+	put_device(&detach->dev);
+	cxl_dpa_release_locked(cxled);
+	return 0;
+}
+
+static void cxl_provider_remove_region_action(struct cxl_port *endpoint,
+					      struct cxl_region *cxlr)
+{
+	if (!devm_is_action_added(&endpoint->dev, endpoint_unregister_region, cxlr))
+		return;
+	devm_remove_action(&endpoint->dev, endpoint_unregister_region, cxlr);
+	put_device(&cxlr->dev);
+}
+
+static int count_mapped_decoders(struct device *dev, void *data)
+{
+	int *count = data;
+
+	if (first_mapped_decoder(dev, NULL))
+		(*count)++;
+	return 0;
+}
+
+struct cxl_provider_region_lookup {
+	struct cxl_memdev *provider;
+	struct device *region;
+};
+
+static int cxl_provider_collect_region(struct device *dev, void *data)
+{
+	struct cxl_provider_region_lookup *ctx = data;
+	struct cxl_root_decoder *cxlrd;
+	struct cxl_region *cxlr;
+	unsigned long index;
+	int rc;
+
+	if (!is_root_decoder(dev))
+		return 0;
+	cxlrd = to_cxl_root_decoder(dev);
+	ACQUIRE(mutex_try, regions_lock)(&cxlrd->regions_lock);
+	if ((rc = ACQUIRE_ERR(mutex_try, &regions_lock)))
+		return rc;
+	xa_for_each(&cxlrd->regions, index, cxlr) {
+		if (cxlr->provider != ctx->provider)
+			continue;
+		if (ctx->region)
+			return -EOPNOTSUPP;
+		ctx->region = get_device(&cxlr->dev);
+	}
+	return 0;
+}
+
+static int cxl_provider_find_region(struct cxl_port *endpoint, struct device **region)
+{
+	struct cxl_memdev *cxlmd = to_cxl_memdev(endpoint->uport_dev);
+	struct cxl_provider_region_lookup ctx = { .provider = cxlmd };
+	int rc;
+
+	if (cxlmd->cxlds->type != CXL_DEVTYPE_DEVMEM)
+		return 0;
+	struct cxl_root *root __free(put_cxl_root) = find_cxl_root(endpoint);
+	if (!root)
+		return -ENODEV;
+	rc = device_for_each_child(&root->port.dev, &ctx, cxl_provider_collect_region);
+	if (rc) {
+		put_device(ctx.region);
+		return rc;
+	}
+	*region = ctx.region;
+	return 0;
+}
+
+static int cxl_provider_decoder_in_use(struct device *dev, void *unused)
+{
+	struct cxl_endpoint_decoder *cxled;
+
+	if (!is_endpoint_decoder(dev))
+		return 0;
+	cxled = to_cxl_endpoint_decoder(dev);
+	if (!cxled_empty(cxled))
+		return 1;
+	if (!(cxled->cxld.flags & CXL_DECODER_F_ENABLE))
+		return 0;
+
+	/* An enumerated zero-size firmware decoder does not map any HPA. */
+	return cxled->state != CXL_DECODER_STATE_AUTO || !cxled->dpa_res ||
+		range_len(&cxled->cxld.hpa_range);
+}
+
+static int cxl_provider_unmapped_status(struct cxl_port *endpoint, struct device *region)
+{
+	if (region)
+		return -EAGAIN;
+	return device_for_each_child(&endpoint->dev, NULL, cxl_provider_decoder_in_use) ?
+		-EAGAIN : 0;
+}
+
+static struct device *cxl_provider_find_mapped_decoder(struct cxl_port *endpoint)
+{
+	struct device *decoder;
+	int count = 0;
+
+	lockdep_assert_held(&cxl_rwsem.region);
+	device_for_each_child(&endpoint->dev, &count, count_mapped_decoders);
+	if (!count)
+		return NULL;
+	if (count != 1)
+		return ERR_PTR(-EOPNOTSUPP);
+	decoder = device_find_child(&endpoint->dev, NULL, first_mapped_decoder);
+	return decoder ?: ERR_PTR(-EIO);
+}
+
+static int cxl_provider_lookup_region(struct cxl_port *endpoint,
+				      struct device **decoder, struct device **region)
+{
+	struct cxl_endpoint_decoder *cxled;
+	struct device *dev;
+	int rc;
+
+	rc = cxl_provider_find_region(endpoint, region);
+	if (rc)
+		return rc;
+	guard(rwsem_read)(&cxl_rwsem.region);
+	guard(rwsem_read)(&cxl_rwsem.dpa);
+	dev = cxl_provider_find_mapped_decoder(endpoint);
+	if (IS_ERR(dev))
+		return PTR_ERR(dev);
+	if (!dev)
+		return cxl_provider_unmapped_status(endpoint, *region);
+	*decoder = dev;
+	cxled = to_cxl_endpoint_decoder(*decoder);
+	if (*region && *region != &cxled->cxld.region->dev)
+		return -EPERM;
+	if (!*region)
+		*region = get_device(&cxled->cxld.region->dev);
+	return 0;
+}
+
+static bool cxl_provider_port_active(struct cxl_port *port)
+{
+	return port->dev.driver && !port->dead;
+}
+
+static int cxl_provider_release_locked(struct cxl_port *endpoint)
+{
+	struct cxl_endpoint_decoder *cxled;
+	struct cxl_region *cxlr;
+	struct cxl_root_decoder *cxlrd;
+	int rc;
+	struct device *decoder __free(put_device) = NULL;
+	struct device *region __free(put_device) = NULL;
+
+	rc = cxl_provider_lookup_region(endpoint, &decoder, &region);
+	if (rc || !region)
+		return rc;
+	cxled = to_cxl_endpoint_decoder(decoder);
+	cxlr = to_cxl_region(region);
+	cxlrd = cxlr->cxlrd;
+	ACQUIRE(mutex_try, regions_lock)(&cxlrd->regions_lock);
+	if ((rc = ACQUIRE_ERR(mutex_try, &regions_lock)))
+		return rc;
+	scoped_guard(rwsem_write, &cxl_rwsem.region) {
+		guard(rwsem_write)(&cxl_rwsem.dpa);
+		rc = PTR_ERR_OR_ZERO(cxl_provider_validate_path(cxlr, cxled));
+		if (rc)
+			return rc;
+		set_bit(CXL_REGION_F_NEEDS_RESET, &cxlr->flags);
+		cxlr->params.state = CXL_CONFIG_RESET_PENDING;
+	}
+	device_release_driver(&cxlr->dev);
+	scoped_guard(rwsem_write, &cxl_rwsem.region) {
+		guard(rwsem_write)(&cxl_rwsem.dpa);
+		rc = cxl_provider_detach_region(cxlr, cxled);
+	}
+	if (rc)
+		return rc;
+	cxl_provider_remove_region_action(endpoint, cxlr);
+	unregister_region(cxlr);
+	return 0;
+}
+
+int cxl_memdev_release_region(struct cxl_memdev *cxlmd)
+{
+	struct cxl_port *endpoint = cxlmd->endpoint;
+	struct cxl_port *host;
+	int rc;
+
+	device_lock_assert(&cxlmd->dev);
+	if (IS_ERR_OR_NULL(endpoint))
+		return -ENXIO;
+	ACQUIRE(device_try, ep_lock)(&endpoint->dev);
+	if ((rc = ACQUIRE_ERR(device_try, &ep_lock)))
+		return rc;
+	if (!cxl_provider_port_active(endpoint))
+		return -ENXIO;
+	host = cxl_provider_host_port(endpoint);
+	if (IS_ERR(host))
+		return PTR_ERR(host);
+	ACQUIRE(device_try, host_lock)(&host->dev);
+	if ((rc = ACQUIRE_ERR(device_try, &host_lock)))
+		return rc;
+	if (!cxl_provider_port_active(host))
+		return -ENXIO;
+	return cxl_provider_release_locked(endpoint);
+}
+EXPORT_SYMBOL_FOR_MODULES(cxl_memdev_release_region, "cxl_mem");
+
 static int match_free_endpoint_decoder(struct device *dev, const void *data)
 {
 	struct cxl_port *port = to_cxl_port(dev->parent);
@@ -4482,31 +4842,72 @@ static int match_free_endpoint_decoder(struct device *dev, const void *data)
 						  check_commit_order);
 }
 
+static int cxl_provider_setup_target(struct cxl_region *cxlr,
+				     struct cxl_endpoint_decoder *cxled, u64 size)
+{
+	int rc;
+
+	rc = set_interleave_ways(cxlr, 1);
+	if (rc)
+		return rc;
+	rc = set_interleave_granularity(cxlr,
+					cxlr->cxlrd->cxlsd.cxld.interleave_granularity);
+	if (rc)
+		return rc;
+	rc = alloc_hpa(cxlr, size);
+	if (rc)
+		return rc;
+	guard(rwsem_read)(&cxl_rwsem.dpa);
+	rc = cxl_region_attach(cxlr, cxled, 0);
+	if (rc)
+		return rc;
+	return PTR_ERR_OR_ZERO(cxl_provider_validate_path(cxlr, cxled));
+}
+
+static void cxl_provider_detach_uncommitted(struct cxl_region *cxlr,
+					    struct cxl_endpoint_decoder *cxled)
+{
+	struct cxl_region *detach;
+
+	guard(rwsem_write)(&cxl_rwsem.dpa);
+	if (cxlr->params.state == CXL_CONFIG_ACTIVE)
+		cxl_region_teardown_targets(cxlr);
+	detach = __cxl_decoder_detach(cxlr, cxled, 0, DETACH_ONLY);
+	if (detach)
+		put_device(&detach->dev);
+	cxl_dpa_release_locked(cxled);
+}
+
+static struct device *cxl_provider_find_free_decoder(struct cxl_port *endpoint)
+{
+	struct device *dev;
+
+	dev = device_find_child(&endpoint->dev, NULL, first_mapped_decoder);
+	if (dev) {
+		put_device(dev);
+		return ERR_PTR(-EBUSY);
+	}
+	guard(rwsem_read)(&cxl_rwsem.dpa);
+	dev = device_find_child(&endpoint->dev, NULL, match_free_endpoint_decoder);
+	return dev ?: ERR_PTR(-ENOSPC);
+}
+
 static int cxl_configure_ram_region(struct cxl_region *cxlr,
 				    struct cxl_memdev *cxlmd, u64 size)
 {
 	struct cxl_port *endpoint = cxlmd->endpoint;
 	struct cxl_endpoint_decoder *cxled;
 	struct cxl_decoder *cxld;
-	struct cxl_region *detach;
 	struct device *dev;
 	struct range hpa_range;
-	int part, ways, granularity, pos, rc;
+	int part, ways, granularity, pos, rc, reset_rc;
 
 	down_write(&cxl_rwsem.region);
 
-	dev = device_find_child(&endpoint->dev, NULL, first_mapped_decoder);
-	if (dev) {
-		rc = -EBUSY;
-		goto out;
-	}
-
-	down_read(&cxl_rwsem.dpa);
-	dev = device_find_child(&endpoint->dev, NULL,
-				match_free_endpoint_decoder);
-	up_read(&cxl_rwsem.dpa);
-	if (!dev) {
-		rc = -ENOSPC;
+	dev = cxl_provider_find_free_decoder(endpoint);
+	if (IS_ERR(dev)) {
+		rc = PTR_ERR(dev);
+		dev = NULL;
 		goto out;
 	}
 
@@ -4525,41 +4926,39 @@ static int cxl_configure_ram_region(struct cxl_region *cxlr,
 	if (rc)
 		goto restore;
 
-	rc = set_interleave_ways(cxlr, 1);
-	if (rc)
-		goto free_dpa;
-	rc = set_interleave_granularity(cxlr,
-					cxlr->cxlrd->cxlsd.cxld.interleave_granularity);
-	if (rc)
-		goto free_dpa;
-	rc = alloc_hpa(cxlr, size);
-	if (rc)
-		goto free_dpa;
-
-	down_read(&cxl_rwsem.dpa);
-	rc = cxl_region_attach(cxlr, cxled, 0);
-	up_read(&cxl_rwsem.dpa);
+	rc = cxl_provider_setup_target(cxlr, cxled, size);
 	if (rc)
 		goto detach;
-	rc = cxl_region_commit(cxlr);
+
+	/* Nothing has been programmed if invalidation fails. */
+	rc = cxl_region_invalidate_memregion(cxlr);
 	if (rc)
 		goto detach;
 
-	/* Added after DPA reservation so decode is reset before DPA release. */
+	/* Install cleanup before programming can leave a retained failed region. */
 	get_device(&cxlr->dev);
 	rc = devm_add_action(&endpoint->dev, endpoint_unregister_region, cxlr);
-	if (!rc)
+	if (rc) {
+		put_device(&cxlr->dev);
+		goto detach;
+	}
+	rc = cxl_provider_decode_commit(cxlr);
+	if (!rc) {
+		cxlr->params.state = CXL_CONFIG_COMMIT;
 		goto out;
-	put_device(&cxlr->dev);
+	}
 
+	scoped_guard(rwsem_write, &cxl_rwsem.dpa)
+		reset_rc = cxl_provider_detach_region(cxlr, cxled);
+	if (reset_rc) {
+		set_bit(CXL_REGION_F_NEEDS_RESET, &cxlr->flags);
+		rc = reset_rc;
+		goto out;
+	}
+	cxl_provider_remove_region_action(endpoint, cxlr);
+	goto restore;
 detach:
-	down_read(&cxl_rwsem.dpa);
-	detach = __cxl_decoder_detach(cxlr, cxled, 0, DETACH_ONLY);
-	if (detach)
-		put_device(&detach->dev);
-	up_read(&cxl_rwsem.dpa);
-free_dpa:
-	cxl_dpa_free(cxled);
+	cxl_provider_detach_uncommitted(cxlr, cxled);
 restore:
 	down_write(&cxl_rwsem.dpa);
 	cxled->part = part;
@@ -4580,57 +4979,81 @@ struct cxl_ram_region_context {
 	int rc;
 };
 
+static bool cxl_provider_window_geometry(struct cxl_root_decoder *cxlrd,
+					 struct cxl_port *endpoint)
+{
+	struct cxl_switch_decoder *cxlsd = &cxlrd->cxlsd;
+
+	return cxlsd->cxld.interleave_ways == 1 && cxlsd->nr_targets == 1 &&
+		cxlsd->target[0] && cxlsd->target[0]->dport_dev == endpoint->host_bridge;
+}
+
+static bool cxl_provider_window_caps(struct cxl_root_decoder *cxlrd)
+{
+	unsigned long caps = CXL_DECODER_F_RAM | CXL_DECODER_F_DEVMEM;
+	struct cxl_decoder *cxld = &cxlrd->cxlsd.cxld;
+
+	return (cxld->flags & caps) == caps && cxlrd->res && !cxlrd->cache_size &&
+		!cxl_root_decoder_is_bi(cxlrd) &&
+		!(cxld->flags & (CXL_DECODER_F_LOCK | CXL_DECODER_F_NORMALIZED_ADDRESSING));
+}
+
+static struct cxl_region *cxl_provider_alloc_region(struct cxl_root_decoder *cxlrd,
+						    struct cxl_memdev *cxlmd)
+{
+	struct cxl_region *cxlr;
+
+	do {
+		cxlr = __create_region(cxlrd, CXL_PARTMODE_RAM,
+				       atomic_read(&cxlrd->region_id), CXL_DECODER_DEVMEM,
+				       cxlmd);
+	} while (IS_ERR(cxlr) && PTR_ERR(cxlr) == -EBUSY);
+	return cxlr;
+}
+
+static int cxl_provider_create_in_window(struct cxl_root_decoder *cxlrd,
+					 struct cxl_ram_region_context *ctx)
+{
+	struct cxl_region *cxlr = cxl_provider_alloc_region(cxlrd, ctx->cxlmd);
+	int rc;
+
+	if (IS_ERR(cxlr))
+		return PTR_ERR(cxlr);
+	rc = cxl_configure_ram_region(cxlr, ctx->cxlmd, ctx->size);
+	if (!rc)
+		return 0;
+	if (!test_bit(CXL_REGION_F_NEEDS_RESET, &cxlr->flags))
+		unregister_region(cxlr);
+	return rc;
+}
+
 static int create_memdev_ram_region(struct device *dev, void *data)
 {
 	struct cxl_ram_region_context *ctx = data;
 	struct cxl_port *endpoint = ctx->cxlmd->endpoint;
 	struct cxl_root_decoder *cxlrd;
-	struct cxl_switch_decoder *cxlsd;
-	struct cxl_decoder *cxld;
-	struct cxl_region *cxlr;
-	enum cxl_decoder_type type;
-	unsigned long caps;
+	int rc;
 
 	if (!is_root_decoder(dev))
 		return 0;
-
 	cxlrd = to_cxl_root_decoder(dev);
-	cxlsd = &cxlrd->cxlsd;
-	cxld = &cxlsd->cxld;
-	type = ctx->cxlmd->cxlds->type == CXL_DEVTYPE_CLASSMEM ?
-		CXL_DECODER_HOSTONLYMEM : CXL_DECODER_DEVMEM;
-	caps = CXL_DECODER_F_RAM | (type == CXL_DECODER_DEVMEM ?
-		CXL_DECODER_F_DEVMEM : CXL_DECODER_F_HOSTONLY);
-	if ((cxld->flags & caps) != caps || cxld->interleave_ways != 1 ||
-	    cxlsd->nr_targets != 1 || !cxlsd->target[0] ||
-	    cxlsd->target[0]->dport_dev != endpoint->host_bridge ||
-	    !cxlrd->res || cxlrd->cache_size ||
-	    (cxld->flags & CXL_DECODER_F_NORMALIZED_ADDRESSING))
+	if (!cxl_provider_window_caps(cxlrd))
+		return 0;
+	if (!cxl_provider_window_geometry(cxlrd, endpoint))
 		return 0;
 
-	guard(mutex)(&cxlrd->regions_lock);
-	do {
-		cxlr = __create_region(cxlrd, CXL_PARTMODE_RAM,
-				       atomic_read(&cxlrd->region_id), type,
-				       type == CXL_DECODER_DEVMEM ? ctx->cxlmd : NULL);
-	} while (IS_ERR(cxlr) && PTR_ERR(cxlr) == -EBUSY);
-	if (IS_ERR(cxlr)) {
-		ctx->rc = PTR_ERR(cxlr);
-		return ctx->rc == -ENXIO ? 0 : ctx->rc;
+	ACQUIRE(mutex_try, regions_lock)(&cxlrd->regions_lock);
+	if ((rc = ACQUIRE_ERR(mutex_try, &regions_lock))) {
+		ctx->rc = rc;
+		return rc;
 	}
-
-	ctx->rc = cxl_configure_ram_region(cxlr, ctx->cxlmd, ctx->size);
-	if (!ctx->rc)
-		return 1;
-
-	/* Region unregistration acquires cxl_rwsem.region internally. */
-	unregister_region(cxlr);
-
-	/* Retry HPA window exhaustion; endpoint and DPA failures are terminal. */
-	return ctx->rc == -ERANGE ? 0 : ctx->rc;
+	ctx->rc = cxl_provider_create_in_window(cxlrd, ctx);
+	if (ctx->rc == -ERANGE)
+		return 0;
+	return ctx->rc ?: 1;
 }
 
-int cxl_memdev_create_ram_region(struct cxl_memdev *cxlmd, u64 size)
+static int cxl_provider_create_locked(struct cxl_memdev *cxlmd, u64 size)
 {
 	struct cxl_port *endpoint = cxlmd->endpoint;
 	struct cxl_ram_region_context ctx = {
@@ -4642,13 +5065,14 @@ int cxl_memdev_create_ram_region(struct cxl_memdev *cxlmd, u64 size)
 	device_lock_assert(&cxlmd->dev);
 	if (!size || !IS_ALIGNED(size, SZ_256M))
 		return -EINVAL;
-	if (IS_ERR_OR_NULL(endpoint))
-		return -ENXIO;
-
-	guard(device)(&endpoint->dev);
-	if (!endpoint->dev.driver || endpoint->dead)
-		return -ENXIO;
+	struct device *decoder __free(put_device) = NULL;
+	struct device *region __free(put_device) = NULL;
+	int rc = cxl_provider_lookup_region(endpoint, &decoder, &region);
 
+	if (rc)
+		return rc;
+	if (region)
+		return -EBUSY;
 	struct cxl_root *root __free(put_cxl_root) = find_cxl_root(endpoint);
 	if (!root)
 		return -ENXIO;
@@ -4656,6 +5080,31 @@ int cxl_memdev_create_ram_region(struct cxl_memdev *cxlmd, u64 size)
 	device_for_each_child(&root->port.dev, &ctx, create_memdev_ram_region);
 	return ctx.rc;
 }
+
+int cxl_memdev_create_ram_region(struct cxl_memdev *cxlmd, u64 size)
+{
+	struct cxl_port *endpoint = cxlmd->endpoint;
+	struct cxl_port *host;
+	int rc;
+
+	device_lock_assert(&cxlmd->dev);
+	if (IS_ERR_OR_NULL(endpoint))
+		return -ENXIO;
+	ACQUIRE(device_try, ep_lock)(&endpoint->dev);
+	if ((rc = ACQUIRE_ERR(device_try, &ep_lock)))
+		return rc;
+	if (!cxl_provider_port_active(endpoint))
+		return -ENXIO;
+	host = cxl_provider_host_port(endpoint);
+	if (IS_ERR(host))
+		return PTR_ERR(host);
+	ACQUIRE(device_try, host_lock)(&host->dev);
+	if ((rc = ACQUIRE_ERR(device_try, &host_lock)))
+		return rc;
+	if (!cxl_provider_port_active(host))
+		return -ENXIO;
+	return cxl_provider_create_locked(cxlmd, size);
+}
 EXPORT_SYMBOL_FOR_MODULES(cxl_memdev_create_ram_region, "cxl_mem");
 
 static int unregister_memdev_region(struct device *dev, void *data)
@@ -4720,73 +5169,89 @@ int devm_cxl_setup_region_cleanup(struct cxl_port *endpoint)
 }
 EXPORT_SYMBOL_FOR_MODULES(devm_cxl_setup_region_cleanup, "cxl_port");
 
-/* Caller holds the memdev lock; attach to a single mapped decoder. */
-int cxl_memdev_attach_region(struct cxl_memdev *cxlmd, struct range *hpa_range)
+static int cxl_provider_attach_range(struct cxl_region *cxlr, struct range *hpa_range)
+{
+	struct cxl_region_params *p = &cxlr->params;
+
+	if (test_bit(CXL_REGION_F_NEEDS_RESET, &cxlr->flags))
+		return -EIO;
+	if (p->state < CXL_CONFIG_COMMIT)
+		return -EAGAIN;
+	if (p->nr_targets != 1)
+		return -EOPNOTSUPP;
+	if (!p->res)
+		return -EIO;
+	*hpa_range = (struct range) { p->res->start, p->res->end };
+	return 0;
+}
+
+static int cxl_provider_add_region_action(struct cxl_port *endpoint,
+					  struct cxl_region *cxlr)
+{
+	int rc;
+
+	if (devm_is_action_added(&endpoint->dev, endpoint_unregister_region, cxlr))
+		return 0;
+	get_device(&cxlr->dev);
+	rc = devm_add_action(&endpoint->dev, endpoint_unregister_region, cxlr);
+	if (rc)
+		put_device(&cxlr->dev);
+	return rc;
+}
+
+static int cxl_provider_attach_mapped(struct cxl_memdev *cxlmd,
+				      struct range *hpa_range)
 {
 	struct cxl_port *endpoint = cxlmd->endpoint;
-	struct cxl_endpoint_decoder *cxled;
 	struct cxl_region *cxlr;
 	int rc;
 
-	device_lock_assert(&cxlmd->dev);
-	if (IS_ERR_OR_NULL(endpoint))
-		return -ENXIO;
+	guard(rwsem_read)(&cxl_rwsem.region);
+	guard(rwsem_read)(&cxl_rwsem.dpa);
+	struct device *decoder = cxl_provider_find_mapped_decoder(endpoint);
 
-	/* hold endpoint lock to setup autoremove of the region */
-	guard(device)(&endpoint->dev);
-	if (!endpoint->dev.driver || endpoint->dead)
+	if (IS_ERR(decoder))
+		return PTR_ERR(decoder);
+	if (!decoder)
 		return -ENXIO;
+	struct device *dev __free(put_device) = decoder;
 
-	scoped_guard(rwsem_read, &cxl_rwsem.region) {
-		guard(rwsem_read)(&cxl_rwsem.dpa);
-
-		struct device *dev __free(put_device) =
-			device_find_child(&endpoint->dev, NULL,
-					  first_mapped_decoder);
-		if (!dev) {
-			dev_dbg(cxlmd->cxlds->dev,
-				"no region found for memdev %s\n",
-				dev_name(&cxlmd->dev));
-			return -ENXIO;
-		}
-
-		cxled = to_cxl_endpoint_decoder(dev);
-		cxlr = cxled->cxld.region;
-		if (cxlr->params.state < CXL_CONFIG_COMMIT) {
-			dev_dbg(cxlmd->cxlds->dev,
-				"region %s not committed for memdev %s\n",
-				dev_name(&cxlr->dev), dev_name(&cxlmd->dev));
-			return -ENXIO;
-		}
+	cxlr = to_cxl_endpoint_decoder(dev)->cxld.region;
+	if (cxlr->provider && cxlr->provider != cxlmd)
+		return -EPERM;
+	rc = cxl_provider_add_region_action(endpoint, cxlr);
+	if (rc)
+		return rc;
+	return cxl_provider_attach_range(cxlr, hpa_range);
+}
 
-		if (cxlr->params.nr_targets > 1) {
-			dev_dbg(cxlmd->cxlds->dev,
-				"Only attach to local non-interleaved region\n");
-			return -ENXIO;
-		}
-		if (!cxlr->params.res)
-			return -ENXIO;
+/* Caller holds the memdev lock; absence is distinct from incomplete discovery. */
+int cxl_memdev_attach_region(struct cxl_memdev *cxlmd, struct range *hpa_range)
+{
+	struct cxl_port *endpoint = cxlmd->endpoint;
+	struct device *region __free(put_device) = NULL;
+	int rc;
 
-		/* Only teardown regions that pass validation, ignore the rest. */
-		if (!devm_is_action_added(&endpoint->dev,
-					  endpoint_unregister_region, cxlr)) {
-			get_device(&cxlr->dev);
-			rc = devm_add_action(&endpoint->dev,
-					     endpoint_unregister_region, cxlr);
-			if (rc)
-				break;
-		}
+	device_lock_assert(&cxlmd->dev);
+	if (IS_ERR_OR_NULL(endpoint))
+		return -ENODEV;
+	ACQUIRE(device_try, ep_lock)(&endpoint->dev);
+	if ((rc = ACQUIRE_ERR(device_try, &ep_lock)))
+		return rc;
+	if (!cxl_provider_port_active(endpoint))
+		return -ENODEV;
 
-		*hpa_range = (struct range) {
-			.start = cxlr->params.res->start,
-			.end = cxlr->params.res->end,
-		};
-		return 0;
-	}
+	rc = cxl_provider_attach_mapped(cxlmd, hpa_range);
+	if (rc != -ENXIO)
+		return rc;
 
-	/* devm_add_action() failed; teardown needs the region write lock. */
-	endpoint_unregister_region(cxlr);
-	return rc;
+	/* Search for orphaned regions only when no decoder is associated. */
+	rc = cxl_provider_find_region(endpoint, &region);
+	if (rc)
+		return rc;
+	guard(rwsem_read)(&cxl_rwsem.region);
+	guard(rwsem_read)(&cxl_rwsem.dpa);
+	return cxl_provider_unmapped_status(endpoint, region) ?: -ENXIO;
 }
 EXPORT_SYMBOL_FOR_MODULES(cxl_memdev_attach_region, "cxl_mem");
 
diff --git a/drivers/cxl/cxl.h b/drivers/cxl/cxl.h
index e367d7d030ef..cdbc3b2fd8b7 100644
--- a/drivers/cxl/cxl.h
+++ b/drivers/cxl/cxl.h
@@ -532,8 +532,8 @@ struct cxl_region_params {
 /*
  * Indicate whether this region is locked due to 1 or more decoders that have
  * been locked. The approach of all or nothing is taken with regard to the
- * locked attribute. CXL_REGION_F_NEEDS_RESET should not be set if this flag is
- * set.
+ * locked attribute. Provider-owned regions may also need a fallible reset while
+ * retaining this flag to exclude userspace configuration.
  */
 #define CXL_REGION_F_LOCK 2
 
diff --git a/drivers/cxl/cxlmem.h b/drivers/cxl/cxlmem.h
index 1bc267a9e6e3..f5baeef6a55f 100644
--- a/drivers/cxl/cxlmem.h
+++ b/drivers/cxl/cxlmem.h
@@ -125,9 +125,15 @@ struct cxl_attach_region {
 
 #ifdef CONFIG_CXL_REGION
 int cxl_memdev_create_ram_region(struct cxl_memdev *cxlmd, u64 size);
+int cxl_memdev_release_region(struct cxl_memdev *cxlmd);
 int cxl_memdev_attach_region(struct cxl_memdev *cxlmd, struct range *hpa_range);
 int devm_cxl_setup_region_cleanup(struct cxl_port *endpoint);
 #else
+static inline int cxl_memdev_release_region(struct cxl_memdev *cxlmd)
+{
+	return -EOPNOTSUPP;
+}
+
 static inline int cxl_memdev_create_ram_region(struct cxl_memdev *cxlmd,
 					       u64 size)
 {
diff --git a/drivers/cxl/mem.c b/drivers/cxl/mem.c
index 94fe67190720..2df9a97fa13c 100644
--- a/drivers/cxl/mem.c
+++ b/drivers/cxl/mem.c
@@ -229,6 +229,10 @@ EXPORT_SYMBOL_NS_GPL(devm_cxl_add_classdev, "CXL");
  *
  * The parent of the resulting device and the devm context for allocations is
  * @cxlds->dev. Returns the registered memdev or an ERR_PTR() on failure.
+ *
+ * The caller must fail its probe when this fails, without registering again:
+ * a failed registration may leave a detach pending that unbinds the driver of
+ * @cxlds->dev.
  */
 struct cxl_memdev *devm_cxl_register_mem(struct cxl_dev_state *cxlds)
 {
@@ -244,7 +248,8 @@ EXPORT_SYMBOL_NS_GPL(devm_cxl_register_mem, "CXL");
 
 /**
  * devm_cxl_create_ram_region - Create a provider-owned RAM region
- * @cxlmd: provider-owned memdev returned by devm_cxl_register_mem()
+ * @cxlmd: provider-owned memdev from devm_cxl_register_mem() or
+ *	   devm_cxl_probe_mem()
  * @size: requested region size in bytes, a nonzero multiple of 256 MiB
  *
  * Reserve @size bytes of volatile DPA and HPA, establish a single-target
@@ -252,30 +257,78 @@ EXPORT_SYMBOL_NS_GPL(devm_cxl_register_mem, "CXL");
  * not consume the device's entire capacity or replace an existing region.
  * Obtain the resulting HPA range separately with devm_cxl_attach_mem_region().
  *
- * Requires an unused programmable endpoint decoder and a compatible
- * non-interleaved root window without normalized addressing or an extended
- * linear cache. Persistent memory provisioning is outside this helper.
+ * Requires unused programmable host and endpoint decoders in commit order,
+ * and a compatible non-interleaved root window without fixed configuration,
+ * normalized addressing, Back-Invalidate or an extended linear cache.
+ * Persistent memory provisioning is outside this helper.
  *
- * The region is removed and its software-programmed decoders are reset when
- * the endpoint detaches. Failure unwinds the new allocations and leaves the
- * memdev registered. Returns zero on success or a negative errno.
+ * Only direct-attached DEVMEM providers are supported. The caller must quiesce
+ * its consumers before region operations. On programming failure, allocations
+ * are released only after decode-stop acknowledgment; otherwise a failed region
+ * is retained and must be released before another creation attempt.
+ *
+ * Returns zero on success or a negative errno. A retained failed region is not
+ * usable. Forced device/driver removal is outside this bound-owner guarantee.
  */
 int devm_cxl_create_ram_region(struct cxl_memdev *cxlmd, u64 size)
 {
-	if (!cxlmd->attach || !size)
-		return -EINVAL;
+	int rc;
 
-	guard(device)(&cxlmd->dev);
+	if (!cxlmd || !cxlmd->attach || !size)
+		return -EINVAL;
+	ACQUIRE(device_try, devlock)(&cxlmd->dev);
+	if ((rc = ACQUIRE_ERR(device_try, &devlock)))
+		return rc;
 	if (!cxlmd->dev.driver || !cxlmd->cxlds)
 		return -ENXIO;
+	if (cxlmd->cxlds->type != CXL_DEVTYPE_DEVMEM)
+		return -EOPNOTSUPP;
 
 	return cxl_memdev_create_ram_region(cxlmd, size);
 }
 EXPORT_SYMBOL_NS_GPL(devm_cxl_create_ram_region, "CXL");
 
+/**
+ * cxl_release_mem_region - Release a quiesced provider's single RAM region
+ * @cxlmd: provider-owned memdev from devm_cxl_register_mem() or
+ *	   devm_cxl_probe_mem()
+ *
+ * Stop the direct host/endpoint decoder path before releasing its targets and
+ * HPA/DPA reservations. This also explicitly hands off an adopted AUTO mapping.
+ * The memdev, capacity pool and platform root window remain registered.
+ * Both decoders must be programmable and last in commit order, with the
+ * endpoint decoder last in DPA allocation order. Firmware-fixed and
+ * Back-Invalidate windows cannot be released by this helper.
+ *
+ * The provider must quiesce consumers before calling. On reset or invalidation
+ * failure the region and allocations remain reserved, not necessarily usable.
+ * Retry release after resolving the error; do not unbind/remove drivers or PCI
+ * devices as a substitute. Forced CXL mem/port or PCI removal cannot be vetoed.
+ *
+ * Return: zero on success or when already empty, otherwise a negative errno.
+ */
+int cxl_release_mem_region(struct cxl_memdev *cxlmd)
+{
+	int rc;
+
+	if (!cxlmd || !cxlmd->attach)
+		return -EINVAL;
+	ACQUIRE(device_try, devlock)(&cxlmd->dev);
+	if ((rc = ACQUIRE_ERR(device_try, &devlock)))
+		return rc;
+	if (!cxlmd->dev.driver || !cxlmd->cxlds)
+		return -ENXIO;
+	if (cxlmd->cxlds->type != CXL_DEVTYPE_DEVMEM)
+		return -EOPNOTSUPP;
+
+	return cxl_memdev_release_region(cxlmd);
+}
+EXPORT_SYMBOL_NS_GPL(cxl_release_mem_region, "CXL");
+
 /**
  * devm_cxl_attach_mem_region - Attach a registered memdev to its region
- * @cxlmd: provider-owned memdev returned by devm_cxl_register_mem()
+ * @cxlmd: provider-owned memdev from devm_cxl_register_mem() or
+ *	   devm_cxl_probe_mem()
  * @hpa_range: CXL.mem physical address range result
  *
  * Attach to an existing committed, single-target region. This does not create
@@ -283,22 +336,27 @@ EXPORT_SYMBOL_NS_GPL(devm_cxl_create_ram_region, "CXL");
  * range without adding another cleanup action. Failure leaves the memdev
  * registered so that the provider can decide how to proceed.
  *
- * The region is removed when the endpoint detaches. Returns zero on success or
- * a negative errno; @hpa_range is empty on failure.
+ * The region is removed when the endpoint detaches. Returns zero on success,
+ * -ENXIO only when no mapped region exists, or another negative errno for an
+ * unavailable/incomplete/failed region. @hpa_range is empty on failure.
  */
 int devm_cxl_attach_mem_region(struct cxl_memdev *cxlmd,
 			       struct range *hpa_range)
 {
+	int rc;
+
 	if (!hpa_range)
 		return -EINVAL;
 	*hpa_range = DEFINE_RANGE(0, -1);
 
-	if (!cxlmd->attach)
+	if (!cxlmd || !cxlmd->attach)
 		return -EINVAL;
 
-	guard(device)(&cxlmd->dev);
+	ACQUIRE(device_try, devlock)(&cxlmd->dev);
+	if ((rc = ACQUIRE_ERR(device_try, &devlock)))
+		return rc;
 	if (!cxlmd->dev.driver || !cxlmd->cxlds)
-		return -ENXIO;
+		return -ENODEV;
 
 	return cxl_memdev_attach_region(cxlmd, hpa_range);
 }
@@ -322,7 +380,9 @@ static int cxl_probe_mem_region(struct cxl_memdev *cxlmd)
  * (hardware CXL link down, or software platform CXL root not attached).
  *
  * Failure to probe the memdev and/or setup a region for the memdev
- * results in this function failing.
+ * results in this function failing. The caller must then fail its probe
+ * without registering again: a detach that unbinds the driver of @cxlds->dev
+ * may be pending.
  *
  * The parent of the resulting device and the devm context for allocations is
  * @cxlds->dev.
diff --git a/include/cxl/cxl.h b/include/cxl/cxl.h
index 654178797f4c..79d201c93a64 100644
--- a/include/cxl/cxl.h
+++ b/include/cxl/cxl.h
@@ -264,6 +264,7 @@ struct cxl_dev_state *_devm_cxl_dev_state_create(struct device *dev,
 
 struct cxl_memdev *devm_cxl_register_mem(struct cxl_dev_state *cxlds);
 int devm_cxl_create_ram_region(struct cxl_memdev *cxlmd, u64 size);
+int cxl_release_mem_region(struct cxl_memdev *cxlmd);
 int devm_cxl_attach_mem_region(struct cxl_memdev *cxlmd, struct range *hpa_range);
 struct cxl_memdev *devm_cxl_probe_mem(struct cxl_dev_state *cxlds,
 				      struct range *range);
diff --git a/tools/testing/cxl/test/accel.c b/tools/testing/cxl/test/accel.c
index 0b94f88c19cb..ee2f0edec4c4 100644
--- a/tools/testing/cxl/test/accel.c
+++ b/tools/testing/cxl/test/accel.c
@@ -4,6 +4,7 @@
 #include <linux/platform_device.h>
 #include <linux/mod_devicetable.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/sizes.h>
 #include <cxl/mailbox.h>
 #include <cxlmem.h>
@@ -13,6 +14,12 @@ struct mock_cxl_accel {
 	struct cxl_memdev *cxlmd;
 };
 
+/*
+ * Region operations do not wait for a busy root decoder. Keep the probe-time
+ * region operations of the accelerators from contending with each other.
+ */
+static DEFINE_MUTEX(mock_accel_region_lock);
+
 static int cxl_mock_accel_probe(struct platform_device *pdev)
 {
 	struct mock_cxl_accel *cxl_accel;
@@ -36,6 +43,7 @@ static int cxl_mock_accel_probe(struct platform_device *pdev)
 	if (rc)
 		return rc;
 
+	guard(mutex)(&mock_accel_region_lock);
 	/* Keep the firmware-configured accelerator on the legacy API. */
 	if (pdev->id == 0)
 		cxlmd = devm_cxl_probe_mem(cxlds, &mock_range);
diff --git a/tools/testing/cxl/test/cxl.c b/tools/testing/cxl/test/cxl.c
index e550e6c412d4..69ff0d3edb80 100644
--- a/tools/testing/cxl/test/cxl.c
+++ b/tools/testing/cxl/test/cxl.c
@@ -1167,6 +1167,7 @@ static struct cxl_test_decoder *cxld_registry_find(struct cxl_decoder *cxld)
 	} while (0)
 
 static int mock_decoder_commit(struct cxl_decoder *cxld);
+static int mock_decoder_reset_prepare(struct cxl_decoder *cxld);
 static void mock_decoder_reset(struct cxl_decoder *cxld);
 static void init_disabled_mock_decoder(struct cxl_decoder *cxld);
 
@@ -1179,6 +1180,7 @@ static void cxld_copy(struct cxl_decoder *a, struct cxl_decoder *b)
 	a->target_type = b->target_type;
 	a->flags = b->flags;
 	a->commit = mock_decoder_commit;
+	a->reset_prepare = mock_decoder_reset_prepare;
 	a->reset = mock_decoder_reset;
 }
 
@@ -1333,6 +1335,15 @@ static int mock_decoder_commit(struct cxl_decoder *cxld)
 	return 0;
 }
 
+static int mock_decoder_reset_prepare(struct cxl_decoder *cxld)
+{
+	if (cxld->flags & CXL_DECODER_F_LOCK)
+		return -EPERM;
+
+	/* Mock decode stops immediately; reset releases software ownership. */
+	return 0;
+}
+
 static void mock_decoder_reset(struct cxl_decoder *cxld)
 {
 	struct cxl_port *port = to_cxl_port(cxld->dev.parent);
@@ -1391,6 +1402,7 @@ static void init_disabled_mock_decoder(struct cxl_decoder *cxld)
 	cxld->target_type = CXL_DECODER_HOSTONLYMEM;
 	cxld->flags = 0;
 	cxld->commit = mock_decoder_commit;
+	cxld->reset_prepare = mock_decoder_reset_prepare;
 	cxld->reset = mock_decoder_reset;
 
 	if (is_switch_decoder(&cxld->dev)) {
@@ -1421,6 +1433,7 @@ static void default_mock_decoder(struct cxl_decoder *cxld)
 	cxld->interleave_granularity = 256;
 	cxld->target_type = CXL_DECODER_HOSTONLYMEM;
 	cxld->commit = mock_decoder_commit;
+	cxld->reset_prepare = mock_decoder_reset_prepare;
 	cxld->reset = mock_decoder_reset;
 
 	WARN_ON_ONCE(!cxld_registry_new(cxld));
@@ -1456,6 +1469,7 @@ static void size_zero_mock_decoder_ep(struct cxl_decoder *cxld, u64 base)
 	/* decoder[0] reserved [0, size/2), empty decoders sit at that watermark */
 	devm_cxl_dpa_reserve(cxled, mock_auto_region_size / 2, 0, 0);
 	cxld->commit = mock_decoder_commit;
+	cxld->reset_prepare = mock_decoder_reset_prepare;
 	cxld->reset = mock_decoder_reset;
 }
 
@@ -1468,6 +1482,7 @@ static void size_zero_mock_decoder_sw(struct cxl_decoder *cxld, u64 base,
 	cxld->interleave_granularity = 4096;
 	cxld->hpa_range = DEFINE_RANGE(base, base - 1);
 	cxld->commit = mock_decoder_commit;
+	cxld->reset_prepare = mock_decoder_reset_prepare;
 	cxld->reset = mock_decoder_reset;
 }
 
@@ -1586,6 +1601,7 @@ static void mock_init_hdm_type2_cxled(struct cxl_endpoint_decoder *cxled,
 	devm_cxl_dpa_reserve(cxled, 0,
 			     mock_auto_region_size / cxld->interleave_ways, 0);
 	cxld->commit = mock_decoder_commit;
+	cxld->reset_prepare = mock_decoder_reset_prepare;
 	cxld->reset = mock_decoder_reset;
 
 	WARN_ON_ONCE(!cxld_registry_new(cxld));
@@ -1616,6 +1632,7 @@ static void mock_init_hdm_type2_cxled(struct cxl_endpoint_decoder *cxled,
 		.end = base + mock_auto_region_size - 1,
 	};
 	cxld->commit = mock_decoder_commit;
+	cxld->reset_prepare = mock_decoder_reset_prepare;
 	cxld->reset = mock_decoder_reset;
 
 	/*
@@ -1683,6 +1700,7 @@ static void mock_init_hdm_type3_cxled(struct cxl_endpoint_decoder *cxled,
 	devm_cxl_dpa_reserve(cxled, 0,
 			     mock_auto_region_size / cxld->interleave_ways, 0);
 	cxld->commit = mock_decoder_commit;
+	cxld->reset_prepare = mock_decoder_reset_prepare;
 	cxld->reset = mock_decoder_reset;
 
 	WARN_ON_ONCE(!cxld_registry_new(cxld));
@@ -1736,6 +1754,7 @@ static void mock_init_hdm_type3_cxled(struct cxl_endpoint_decoder *cxled,
 			.end = base + mock_auto_region_size - 1,
 		};
 		cxld->commit = mock_decoder_commit;
+		cxld->reset_prepare = mock_decoder_reset_prepare;
 		cxld->reset = mock_decoder_reset;
 
 		/*
-- 
2.56.1

