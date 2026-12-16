Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454364;
	b=ct8L3PeNdKLXiRFKlhkipzNLjZQLhWkn2dpCJOlf+0hfAurXsDvYBv27B310+8od2XX5
	 v32LfmSC/HPakYydr1F/qJqIf6HXXmXWwSfTrN3n9g4Y782za3fETLkBTiq3UO9859E6J
	 57ibrNTj/WW5K1yu5VZcSoQEEodnp/TpaV6wGY3dhzDHGh90CrNOuvluJLvqmbyLMpWAR
	 Y7ZREkKZDtnt4KRBq95ieKJpP8vXnYyF+682wCVmTis5NrpJorvASigCClpPUouwvodDj
	 Op2FTTgktq5n97Q97nEIjmr5DkIccgnGYMXnwNxCqszqc91WTkmrx9YHL6ZBqRRBwsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454364;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8DQDe/XNcL1jzpNchJPay2mjWxWtg+ULcbV2kKhqmt0=;
	b=lCqnOHoBplSseaUW+I7ka00DAr/eQODoIY9yAzRWLxIR7pXul6UOFxdWgljHCKRSLRg7
	 LHsvP2ZwwWel0HVe5mAxGeu4al4japkkN6GB3YUSjXmBSNJmmooFAFoQ2LPptodZ6kSoZ
	 lOp6z4WYa6Olz5DplTUW/Dd/ZLt7ayc7FQZU/hVx0FfQVPA002+89sa/EDUU3QJ8wfXLd
	 GI6WZM1lX5eLqawDboHb8xxDoXJipg6ujgXF6SL2J4dHDNlCziZOsAYkEQwpL12G1oDWN
	 bM/wdCeL8Evu6xlxYGfdSk5ZIuevQzxFdtvxHAphLKRteTnaBWz9zkFCbYQcSEbhIyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="K/ngESu5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7750C606A69F;
	Wed, 16 Dec 2026 20:52:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K/ngESu5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A67AA1F01566;
	Wed, 16 Dec 2026 20:52:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454364;
	bh=8DQDe/XNcL1jzpNchJPay2mjWxWtg+ULcbV2kKhqmt0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K/ngESu5z8m23mdik2zkYIGbgNAdfxnYC9iXMhXncwt3AR1WHPlZZ4CAEcQodXH+M
	 Ha7t+ANNxWyQI4RxmPQiJjxkQt47t42RSXmACH0Fz0M7m7v9GcEnXYITrggmJJB6md
	 brsJwgTmq5ENc0Nh34aC7GY1JjQWKGHSRZTYq26I3co9G4+w0zUTM+RUArSJPBoqst
	 xlagi8TOYd5lXeUgl3XBDNpOgyL2AgLbPgnvgIefBVrbjvsuYjuTUkv2df1h6Lxf1L
	 EQvqX5HxymYDxoNaXXySJh9TeX4SjT3GJQsy2iqkToHGNdTvkCR0MKJ9SuUePT/8aM
	 tbM6mLj7du8hg==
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
Subject: [RFC PATCH 3/6] cxl/port: Track provider regions before endpoint discovery
Date: Wed, 16 Dec 2026 12:52:31 -0800
Message-ID: <20261216205237.499403-4-ppwaskie@kernel.org>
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

Firmware discovery can publish a region before associating it with an
endpoint decoder. If discovery or endpoint registration then fails,
cleanup that only walks associated decoders can miss the region.

Pin the Type-2 provider before publishing its region and restrict generic
region and DPA configuration while the provider owns them. Install
cleanup after decoder enumeration but before region discovery, and walk
owner records as well as decoder associations on unwind. Propagate a
provider discovery failure instead of continuing with incomplete state.

Signed-off-by: PJ Waskiewicz <ppwaskie@kernel.org>
---
 drivers/cxl/core/port.c   |  6 +++
 drivers/cxl/core/region.c | 92 ++++++++++++++++++++++++++++-----------
 drivers/cxl/cxl.h         |  2 +
 drivers/cxl/cxlmem.h      |  4 +-
 drivers/cxl/mem.c         |  7 +--
 drivers/cxl/port.c        | 14 +++---
 6 files changed, 88 insertions(+), 37 deletions(-)

diff --git a/drivers/cxl/core/port.c b/drivers/cxl/core/port.c
index 5241d7d60ee6..d6d24dd7ee2b 100644
--- a/drivers/cxl/core/port.c
+++ b/drivers/cxl/core/port.c
@@ -236,6 +236,9 @@ static ssize_t mode_store(struct device *dev, struct device_attribute *attr,
 	else
 		return -EINVAL;
 
+	if (cxled_to_memdev(cxled)->attach)
+		return -EPERM;
+
 	/* Serialize partition selection with kernel region provisioning. */
 	guard(rwsem_write)(&cxl_rwsem.region);
 
@@ -300,6 +303,9 @@ static ssize_t dpa_size_store(struct device *dev, struct device_attribute *attr,
 	if (!IS_ALIGNED(size, SZ_256M))
 		return -EINVAL;
 
+	if (cxled_to_memdev(cxled)->attach)
+		return -EPERM;
+
 	/* Keep the free/allocate sequence atomic against region setup. */
 	guard(rwsem_write)(&cxl_rwsem.region);
 
diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
index 18cb330928f5..d0cb13d872bc 100644
--- a/drivers/cxl/core/region.c
+++ b/drivers/cxl/core/region.c
@@ -208,6 +208,8 @@ static ssize_t uuid_store(struct device *dev, struct device_attribute *attr,
 	uuid_t temp;
 	ssize_t rc;
 
+	if (cxlr->provider)
+		return -EPERM;
 	if (len != UUID_STRING_LEN + 1)
 		return -EINVAL;
 
@@ -481,6 +483,8 @@ static ssize_t commit_store(struct device *dev, struct device_attribute *attr,
 	bool commit;
 	ssize_t rc;
 
+	if (cxlr->provider)
+		return -EPERM;
 	rc = kstrtobool(buf, &commit);
 	if (rc)
 		return rc;
@@ -594,6 +598,8 @@ static ssize_t interleave_ways_store(struct device *dev,
 	int val;
 	int rc;
 
+	if (cxlr->provider)
+		return -EPERM;
 	rc = kstrtoint(buf, 0, &val);
 	if (rc)
 		return rc;
@@ -660,6 +666,8 @@ static ssize_t interleave_granularity_store(struct device *dev,
 	struct cxl_region *cxlr = to_cxl_region(dev);
 	int rc, val;
 
+	if (cxlr->provider)
+		return -EPERM;
 	rc = kstrtoint(buf, 0, &val);
 	if (rc)
 		return rc;
@@ -802,6 +810,8 @@ static ssize_t size_store(struct device *dev, struct device_attribute *attr,
 	u64 val;
 	int rc;
 
+	if (cxlr->provider)
+		return -EPERM;
 	rc = kstrtou64(buf, 0, &val);
 	if (rc)
 		return rc;
@@ -2715,11 +2725,14 @@ static int detach_target(struct cxl_region *cxlr, int pos)
 	return cxl_decoder_detach(cxlr, NULL, pos, DETACH_ONLY);
 }
 
-static size_t store_targetN(struct cxl_region *cxlr, const char *buf, int pos,
-			    size_t len)
+static ssize_t store_targetN(struct cxl_region *cxlr, const char *buf, int pos,
+			     size_t len)
 {
 	int rc;
 
+	if (cxlr->provider)
+		return -EPERM;
+
 	if (sysfs_streq(buf, "\n"))
 		rc = detach_target(cxlr, pos);
 	else {
@@ -2846,6 +2859,8 @@ static void cxl_region_release(struct device *dev)
 
 	memregion_free(cxlr->id);
 out:
+	if (cxlr->provider)
+		put_device(&cxlr->provider->dev);
 	put_device(dev->parent);
 	kfree(cxlr);
 }
@@ -3038,6 +3053,7 @@ void kill_regions(struct cxl_root_decoder *cxlrd)
  * @id: memregion id to create, or memregion_free() on failure
  * @mode: mode for the endpoint decoders of this region
  * @type: select whether this is an expander or accelerator (type-2 or type-3)
+ * @provider: optional owner, pinned before the region becomes visible
  *
  * This is the second step of region initialization. Regions exist within an
  * address space which is mapped by a @cxlrd.
@@ -3048,7 +3064,8 @@ void kill_regions(struct cxl_root_decoder *cxlrd)
 static struct cxl_region *devm_cxl_add_region(struct cxl_root_decoder *cxlrd,
 					      int id,
 					      enum cxl_partition_mode mode,
-					      enum cxl_decoder_type type)
+					      enum cxl_decoder_type type,
+					      struct cxl_memdev *provider)
 {
 	struct cxl_port *port = to_cxl_port(cxlrd->cxlsd.cxld.dev.parent);
 	struct cxl_region *cxlr;
@@ -3060,6 +3077,11 @@ static struct cxl_region *devm_cxl_add_region(struct cxl_root_decoder *cxlrd,
 		return cxlr;
 	cxlr->mode = mode;
 	cxlr->type = type;
+	if (provider) {
+		get_device(&provider->dev);
+		cxlr->provider = provider;
+		set_bit(CXL_REGION_F_LOCK, &cxlr->flags);
+	}
 
 	dev = &cxlr->dev;
 	rc = dev_set_name(dev, "region%d", id);
@@ -3105,7 +3127,8 @@ static ssize_t create_ram_region_show(struct device *dev,
 
 static struct cxl_region *__create_region(struct cxl_root_decoder *cxlrd,
 					  enum cxl_partition_mode mode, int id,
-					  enum cxl_decoder_type target_type)
+					  enum cxl_decoder_type target_type,
+					  struct cxl_memdev *provider)
 {
 	int rc;
 
@@ -3130,7 +3153,7 @@ static struct cxl_region *__create_region(struct cxl_root_decoder *cxlrd,
 		return ERR_PTR(-EBUSY);
 	}
 
-	return devm_cxl_add_region(cxlrd, id, mode, target_type);
+	return devm_cxl_add_region(cxlrd, id, mode, target_type, provider);
 }
 
 static ssize_t create_region_store(struct device *dev, const char *buf,
@@ -3157,7 +3180,7 @@ static ssize_t create_region_store(struct device *dev, const char *buf,
 	target_type = cxl_root_decoder_is_bi(cxlrd) ?
 		CXL_DECODER_DEVMEM : CXL_DECODER_HOSTONLYMEM;
 
-	cxlr = __create_region(cxlrd, mode, id, target_type);
+	cxlr = __create_region(cxlrd, mode, id, target_type, NULL);
 	if (IS_ERR(cxlr))
 		return PTR_ERR(cxlr);
 
@@ -3215,6 +3238,8 @@ static ssize_t delete_region_store(struct device *dev,
 	cxlr = xa_load(&cxlrd->regions, id);
 	if (!cxlr || !sysfs_streq(buf, dev_name(&cxlr->dev)))
 		return -ENODEV;
+	if (cxlr->provider)
+		return -EPERM;
 
 	unregister_region(cxlr);
 
@@ -4116,7 +4141,9 @@ static struct cxl_region *construct_region(struct cxl_root_decoder *cxlrd,
 	do {
 		cxlr = __create_region(cxlrd, cxlds->part[part].mode,
 				       atomic_read(&cxlrd->region_id),
-				       cxled->cxld.target_type);
+				       cxled->cxld.target_type,
+				       cxlmd->attach && cxlds->type == CXL_DEVTYPE_DEVMEM ?
+				       cxlmd : NULL);
 	} while (IS_ERR(cxlr) && PTR_ERR(cxlr) == -EBUSY);
 
 	if (IS_ERR(cxlr)) {
@@ -4185,7 +4212,9 @@ int cxl_add_to_region(struct cxl_endpoint_decoder *cxled)
 	if (rc)
 		return rc;
 
-	attach_target(cxlr, cxled, -1, TASK_UNINTERRUPTIBLE);
+	rc = attach_target(cxlr, cxled, -1, TASK_UNINTERRUPTIBLE);
+	if (rc)
+		return rc;
 
 	scoped_guard(rwsem_read, &cxl_rwsem.region) {
 		p = &cxlr->params;
@@ -4582,7 +4611,8 @@ static int create_memdev_ram_region(struct device *dev, void *data)
 	guard(mutex)(&cxlrd->regions_lock);
 	do {
 		cxlr = __create_region(cxlrd, CXL_PARTMODE_RAM,
-				       atomic_read(&cxlrd->region_id), type);
+				       atomic_read(&cxlrd->region_id), type,
+				       type == CXL_DECODER_DEVMEM ? ctx->cxlmd : NULL);
 	} while (IS_ERR(cxlr) && PTR_ERR(cxlr) == -EBUSY);
 	if (IS_ERR(cxlr)) {
 		ctx->rc = PTR_ERR(cxlr);
@@ -4649,34 +4679,46 @@ static int unregister_memdev_region(struct device *dev, void *data)
 	return 0;
 }
 
+static int unregister_provider_regions(struct device *dev, void *data)
+{
+	struct cxl_memdev *provider = data;
+	struct cxl_root_decoder *cxlrd;
+	struct cxl_region *cxlr;
+	unsigned long index;
+
+	if (!is_root_decoder(dev))
+		return 0;
+	cxlrd = to_cxl_root_decoder(dev);
+	guard(mutex)(&cxlrd->regions_lock);
+	xa_for_each(&cxlrd->regions, index, cxlr)
+		if (cxlr->provider == provider)
+			unregister_region(cxlr);
+	return 0;
+}
+
 static void endpoint_unregister_regions(void *data)
 {
 	struct cxl_port *endpoint = data;
+	struct cxl_memdev *cxlmd = to_cxl_memdev(endpoint->uport_dev);
+	struct cxl_root *root __free(put_cxl_root) = find_cxl_root(endpoint);
 
 	device_for_each_child(&endpoint->dev, NULL, unregister_memdev_region);
+	if (root)
+		device_for_each_child(&root->port.dev, cxlmd, unregister_provider_regions);
 }
 
-int cxl_memdev_setup_region_cleanup(struct cxl_memdev *cxlmd)
+int devm_cxl_setup_region_cleanup(struct cxl_port *endpoint)
 {
-	struct cxl_port *endpoint = cxlmd->endpoint;
+	struct cxl_memdev *cxlmd = to_cxl_memdev(endpoint->uport_dev);
 
-	device_lock_assert(&cxlmd->dev);
-	if (IS_ERR_OR_NULL(endpoint))
-		return -ENXIO;
-
-	guard(device)(&endpoint->dev);
-	if (!endpoint->dev.driver || endpoint->dead)
-		return -ENXIO;
-
-	/*
-	 * Endpoint probe may discover provider-owned firmware regions even if
-	 * the provider never requests their HPA range. Run before decoder
-	 * teardown so those regions are unregistered, not just detached.
-	 */
+	device_lock_assert(&endpoint->dev);
+	if (!cxlmd->attach)
+		return 0;
+	/* Install after DPA enumeration, before any fallible region discovery. */
 	return devm_add_action_or_reset(&endpoint->dev,
 				      endpoint_unregister_regions, endpoint);
 }
-EXPORT_SYMBOL_FOR_MODULES(cxl_memdev_setup_region_cleanup, "cxl_mem");
+EXPORT_SYMBOL_FOR_MODULES(devm_cxl_setup_region_cleanup, "cxl_port");
 
 /* Caller holds the memdev lock; attach to a single mapped decoder. */
 int cxl_memdev_attach_region(struct cxl_memdev *cxlmd, struct range *hpa_range)
diff --git a/drivers/cxl/cxl.h b/drivers/cxl/cxl.h
index b5d69a416a25..e367d7d030ef 100644
--- a/drivers/cxl/cxl.h
+++ b/drivers/cxl/cxl.h
@@ -555,6 +555,7 @@ struct cxl_region_params {
  * @cxl_nvb: nvdimm bridge for coordinating @cxlr_pmem setup / shutdown
  * @cxlr_pmem: (for pmem regions) cached copy of the nvdimm bridge
  * @flags: Region state flags
+ * @provider: pinned Type-2 memdev that owns this region, otherwise NULL
  * @params: active + config params for the region
  * @coord: QoS access coordinates for the region
  * @node_notifier: notifier for setting the access coordinates to node
@@ -571,6 +572,7 @@ struct cxl_region {
 	struct cxl_nvdimm_bridge *cxl_nvb;
 	struct cxl_pmem_region *cxlr_pmem;
 	unsigned long flags;
+	struct cxl_memdev *provider;
 	struct cxl_region_params params;
 	struct access_coordinate coord[ACCESS_COORDINATE_MAX];
 	struct notifier_block node_notifier;
diff --git a/drivers/cxl/cxlmem.h b/drivers/cxl/cxlmem.h
index 1ac3d583b33d..1bc267a9e6e3 100644
--- a/drivers/cxl/cxlmem.h
+++ b/drivers/cxl/cxlmem.h
@@ -126,7 +126,7 @@ struct cxl_attach_region {
 #ifdef CONFIG_CXL_REGION
 int cxl_memdev_create_ram_region(struct cxl_memdev *cxlmd, u64 size);
 int cxl_memdev_attach_region(struct cxl_memdev *cxlmd, struct range *hpa_range);
-int cxl_memdev_setup_region_cleanup(struct cxl_memdev *cxlmd);
+int devm_cxl_setup_region_cleanup(struct cxl_port *endpoint);
 #else
 static inline int cxl_memdev_create_ram_region(struct cxl_memdev *cxlmd,
 					       u64 size)
@@ -140,7 +140,7 @@ static inline int cxl_memdev_attach_region(struct cxl_memdev *cxlmd,
 	return -EOPNOTSUPP;
 }
 
-static inline int cxl_memdev_setup_region_cleanup(struct cxl_memdev *cxlmd)
+static inline int devm_cxl_setup_region_cleanup(struct cxl_port *endpoint)
 {
 	return 0;
 }
diff --git a/drivers/cxl/mem.c b/drivers/cxl/mem.c
index ee401a211ef2..94fe67190720 100644
--- a/drivers/cxl/mem.c
+++ b/drivers/cxl/mem.c
@@ -175,11 +175,8 @@ static int cxl_mem_probe(struct device *dev)
 			return rc;
 	}
 
-	if (cxlmd->attach) {
-		if (cxlmd->attach->probe)
-			rc = cxlmd->attach->probe(cxlmd);
-		else
-			rc = cxl_memdev_setup_region_cleanup(cxlmd);
+	if (cxlmd->attach && cxlmd->attach->probe) {
+		rc = cxlmd->attach->probe(cxlmd);
 		if (rc)
 			return rc;
 	}
diff --git a/drivers/cxl/port.c b/drivers/cxl/port.c
index 58256417fd44..5c947b829c31 100644
--- a/drivers/cxl/port.c
+++ b/drivers/cxl/port.c
@@ -54,10 +54,12 @@ static int discover_region(struct device *dev, void *unused)
 	 * continue to the next endpoint decoder.
 	 */
 	rc = cxl_add_to_region(cxled);
-	if (rc)
+	if (rc) {
 		dev_dbg(dev, "failed to add to region: %#llx-%#llx\n",
 			cxled->cxld.hpa_range.start, cxled->cxld.hpa_range.end);
-
+		if (cxled_to_memdev(cxled)->attach)
+			return rc;
+	}
 	return 0;
 }
 
@@ -201,13 +203,15 @@ static int cxl_endpoint_port_probe(struct cxl_port *port)
 	if (cxl_endpoint_ras_unmask(port))
 		dev_dbg(&port->dev, "failed to unmask RAS interrupts\n");
 
+	rc = devm_cxl_setup_region_cleanup(port);
+	if (rc)
+		return rc;
+
 	/*
 	 * Now that all endpoint decoders are successfully enumerated, try to
 	 * assemble regions from committed decoders
 	 */
-	device_for_each_child(&port->dev, NULL, discover_region);
-
-	return 0;
+	return device_for_each_child(&port->dev, NULL, discover_region);
 }
 
 static int cxl_port_probe(struct device *dev)
-- 
2.56.1

