Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454366;
	b=s7EDtoNVVQFEjeVx++mQSs5+brUS7niFAlIYUJ9StoweeNfBgVh62IE20txzGcDx9Cx8
	 7xHcsdGj31ISag1+5kfSaQaBpyOMTbw9Xi1dQRGzrHB6/mocuctd0IMp3rYo4ysxgmPt7
	 KnN0gdxMW/jm+GmYpMoOURXpAsHBJctRTLwYzgktEfxGgfYhvRzH10QXiUDG9c8K/i7Mm
	 Bmf6kpF8u9ZVeAYg00OkE+Ss8pquXDiOS/wMkbE/pblG7Oxkw7/Sr7B4G+swdVuRGWiTg
	 Mlxs5zJ3fczmqdJJwWXfUGYsc+Cw0XOVNXwFazC5IroEIMrFJ8cOFoPi/7ezrsTDhow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454366;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yyQprxfobOsiJsHlVkpaqhDqjv3IC1TIcb4wAh/WDK8=;
	b=TvRoQobSkZosmSSnIklNO0yMZntJfHHbgRXNAhGiz5IJ9KOCaOXzGfsHHkpIrBsEEYFK
	 OMrf74UOE/NOK6vFaCAv+Zxfevzh5cu1MUXAvM4Nu8Gne1GPVmn41L4aN5Um5Xe+3PDoo
	 fgdglXwMZnB7d1eUZi+N/J3Wlx8F7nk6bWYbMru/Km68Wy685OvXayTsBdZD20qR3DEwX
	 H5MxtXIBmQFF1lND5tOvRvhJPnZ3NklxvjhpE5m6/z8Q3tkDzHlDRw5uma+uHfa+SU0FX
	 LCfsYZ5W1VIeZET3mKtpab1e+jB322Dk+RgOHKzHFV5hjitTq9McRxDZe1XUXQOhM5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fwJh6Jts;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB4960A2611;
	Wed, 16 Dec 2026 20:52:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fwJh6Jts
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BE881F01573;
	Wed, 16 Dec 2026 20:52:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454365;
	bh=yyQprxfobOsiJsHlVkpaqhDqjv3IC1TIcb4wAh/WDK8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fwJh6JtsQ+jsmjSxQ+hwQaNEe6w5luflSUnmZUVKoB5dasQwxJt8rKwDG/sKSMfBE
	 VGX19HcMIWFDNmgWy7If9rJpuS5beLwfJZ+ZG8zaRJ9odkNwF/y7zuBroKN60lmxZu
	 f7gxER/b0xNE4Np8o9DN32Arf0MTH3Sku8lZbrmEjV9dTVneNBA6Bdgt6WTOZme6IV
	 uTgInq1miIMxXWDZYfsBrQ+pCrQUxKJV54cO2xHCW40PrYbFlKkMRXpfr+v1lwbZrL
	 RzDvi7cb89UVk/UrEEufSonMRDSX6ygcsEDZwdtFQdY3zJQtgHSZg/+DGh7Vl4Q9+K
	 v6MwxvUDSwaew==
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
Subject: [RFC PATCH 6/6] cxl/test: Exercise Type-2 release and recreation
Date: Wed, 16 Dec 2026 12:52:34 -0800
Message-ID: <20261216205237.499403-7-ppwaskie@kernel.org>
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

Exercise release and recreation on the firmware-adopted and explicitly
registered mock accelerators without detaching their memdevs.

Check that attachment reports no region after release, that recreation
allocates the requested size, and that the DPA pool survives the cycles.
Test a 256 MiB mapping and leave each accelerator with the size that its
probe expects. For the accelerator that registers separately, validate an
existing mapping if present and create one only when the endpoint is
empty.

The first accelerator now releases its firmware mapping. Let the mock
firmware program it again ahead of each enumeration, unless preserved
programming is replayed. Key the saved decoders of a provider's endpoint
by the provider device, because its memdev does not survive a rebind.

Signed-off-by: PJ Waskiewicz <ppwaskie@kernel.org>
---
 tools/testing/cxl/test/accel.c | 133 ++++++++++++++++++++++++++-------
 tools/testing/cxl/test/cxl.c   |  34 +++++++--
 2 files changed, 135 insertions(+), 32 deletions(-)

diff --git a/tools/testing/cxl/test/accel.c b/tools/testing/cxl/test/accel.c
index ee2f0edec4c4..ff342406728d 100644
--- a/tools/testing/cxl/test/accel.c
+++ b/tools/testing/cxl/test/accel.c
@@ -9,6 +9,8 @@
 #include <cxl/mailbox.h>
 #include <cxlmem.h>
 
+#define MOCK_ACCEL_DPA_CAPACITY SZ_1G
+
 struct mock_cxl_accel {
 	struct cxl_dev_state cxlds;
 	struct cxl_memdev *cxlmd;
@@ -20,6 +22,103 @@ struct mock_cxl_accel {
  */
 static DEFINE_MUTEX(mock_accel_region_lock);
 
+static int mock_accel_check_range(struct cxl_memdev *cxlmd,
+				  struct range *range, u64 size)
+{
+	if (range->start > range->end || range_len(range) != size) {
+		dev_err(&cxlmd->dev, "invalid HPA range %pra (expected %llu bytes)\n",
+			range, size);
+		return -ERANGE;
+	}
+	return 0;
+}
+
+static int mock_accel_expect_empty(struct cxl_memdev *cxlmd)
+{
+	struct range range = { };
+	int rc;
+
+	rc = devm_cxl_attach_mem_region(cxlmd, &range);
+	if (rc != -ENXIO) {
+		dev_err(&cxlmd->dev, "empty attach returned %d (expected -ENXIO)\n", rc);
+		return -EINVAL;
+	}
+	if (range_len(&range)) {
+		dev_err(&cxlmd->dev, "empty attach returned nonempty range %pra\n", &range);
+		return -ERANGE;
+	}
+	return 0;
+}
+
+static int mock_accel_create_region(struct cxl_memdev *cxlmd, u64 size,
+				    struct range *range)
+{
+	int rc;
+
+	rc = devm_cxl_create_ram_region(cxlmd, size);
+	if (rc)
+		return dev_err_probe(&cxlmd->dev, rc, "region creation failed\n");
+	rc = devm_cxl_attach_mem_region(cxlmd, range);
+	if (rc)
+		return dev_err_probe(&cxlmd->dev, rc, "region attach failed\n");
+	return mock_accel_check_range(cxlmd, range, size);
+}
+
+static int mock_accel_release_region(struct cxl_memdev *cxlmd)
+{
+	struct cxl_dev_state *cxlds = cxlmd->cxlds;
+	int rc;
+
+	rc = cxl_release_mem_region(cxlmd);
+	if (rc)
+		return dev_err_probe(&cxlmd->dev, rc, "region release failed\n");
+	if (!device_is_registered(&cxlmd->dev) || cxlmd->cxlds != cxlds ||
+	    resource_size(&cxlds->dpa_res) != MOCK_ACCEL_DPA_CAPACITY ||
+	    cxl_part_size(cxlds, CXL_PARTMODE_RAM) != MOCK_ACCEL_DPA_CAPACITY) {
+		dev_err(&cxlmd->dev, "region release changed memdev or capacity pool\n");
+		return -EINVAL;
+	}
+	return mock_accel_expect_empty(cxlmd);
+}
+
+static int mock_accel_cycle_regions(struct cxl_memdev *cxlmd, u64 size,
+				    struct range *range)
+{
+	int rc;
+
+	for (int i = 0; i < 2; i++) {
+		rc = mock_accel_release_region(cxlmd);
+		if (rc)
+			return rc;
+		/* Test a partial mapping, then restore the size used on reprobe. */
+		rc = mock_accel_create_region(cxlmd, i ? size : SZ_256M, range);
+		if (rc)
+			return rc;
+	}
+	return 0;
+}
+
+static struct cxl_memdev *mock_accel_register(struct cxl_dev_state *cxlds,
+					      int id, u64 size, struct range *range)
+{
+	struct cxl_memdev *cxlmd;
+	int rc;
+
+	/* Keep the firmware-configured accelerator on the legacy API. */
+	if (id == 0)
+		return devm_cxl_probe_mem(cxlds, range);
+	cxlmd = devm_cxl_register_mem(cxlds);
+	if (IS_ERR(cxlmd))
+		return cxlmd;
+	rc = devm_cxl_attach_mem_region(cxlmd, range);
+	if (rc == -ENXIO) {
+		if (range_len(range))
+			return ERR_PTR(-ERANGE);
+		rc = mock_accel_create_region(cxlmd, size, range);
+	}
+	return rc ? ERR_PTR(rc) : cxlmd;
+}
+
 static int cxl_mock_accel_probe(struct platform_device *pdev)
 {
 	struct mock_cxl_accel *cxl_accel;
@@ -39,39 +138,21 @@ static int cxl_mock_accel_probe(struct platform_device *pdev)
 
 	cxlds = &cxl_accel->cxlds;
 	cxlds->media_ready = true;
-	rc = cxl_set_capacity(cxlds, SZ_1G);
+	rc = cxl_set_capacity(cxlds, MOCK_ACCEL_DPA_CAPACITY);
 	if (rc)
 		return rc;
 
 	guard(mutex)(&mock_accel_region_lock);
-	/* Keep the firmware-configured accelerator on the legacy API. */
-	if (pdev->id == 0)
-		cxlmd = devm_cxl_probe_mem(cxlds, &mock_range);
-	else
-		cxlmd = devm_cxl_register_mem(cxlds);
+	cxlmd = mock_accel_register(cxlds, pdev->id, region_size, &mock_range);
 	if (IS_ERR(cxlmd))
 		return PTR_ERR(cxlmd);
 
-	if (pdev->id != 0) {
-		rc = devm_cxl_attach_mem_region(cxlmd, &mock_range);
-		if (rc == -ENXIO) {
-			/* The provider chooses to map half its volatile capacity. */
-			rc = devm_cxl_create_ram_region(cxlmd, region_size);
-			if (rc)
-				return rc;
-			rc = devm_cxl_attach_mem_region(cxlmd, &mock_range);
-		}
-		if (rc)
-			return rc;
-	}
-
-	if (mock_range.start > mock_range.end ||
-	    range_len(&mock_range) != region_size) {
-		dev_err(dev,
-			"accelerator%d returned invalid HPA range %pra (expected %llu bytes)\n",
-			pdev->id, &mock_range, region_size);
-		return -ERANGE;
-	}
+	rc = mock_accel_check_range(cxlmd, &mock_range, region_size);
+	if (rc)
+		return rc;
+	rc = mock_accel_cycle_regions(cxlmd, region_size, &mock_range);
+	if (rc)
+		return rc;
 	cxl_accel->cxlmd = cxlmd;
 
 	dev_dbg(dev, "Probed mock accelerator with range %pra\n", &mock_range);
diff --git a/tools/testing/cxl/test/cxl.c b/tools/testing/cxl/test/cxl.c
index e1f7252c745a..113a27dacbe9 100644
--- a/tools/testing/cxl/test/cxl.c
+++ b/tools/testing/cxl/test/cxl.c
@@ -94,9 +94,9 @@ static struct platform_device *cxl_mem_finer_gran[NR_CXL_FINER_GRAN_DPORTS];
  * to be replayed as if firmware had provided the region at enumeration
  * time.
  *
- * Entries are keyed by a stable port identity (port->uport_dev) combined
- * with the decoder id. Decoder state is saved at initialization and
- * updated on commit and reset.
+ * Entries are keyed by a stable port identity combined with the decoder
+ * id, see cxld_registry_index(). Decoder state is saved at initialization
+ * and updated on commit and reset.
  *
  * On re-enumeration mock_init_hdm_decoder() consults this registry to
  * restore enabled decoders. Disabled decoders are reinitialized to a
@@ -1127,8 +1127,12 @@ static int map_targets(struct device *dev, void *data)
  * in cxl_test, so use that as the port identity and pack the local decoder
  * id into the low bits.
  *
+ * The exception is an endpoint whose memdev belongs to a provider driver.
+ * Detaching that memdev unbinds the provider, and the next bind allocates a
+ * new memdev. Identify those endpoints by the provider's device instead.
+ *
  * The key is formed as:
- *     ((unsigned long)port->uport_dev << 4) | cxld->id
+ *     ((unsigned long)identity << 4) | cxld->id
  *
  * The low bits hold the decoder id (which must fit in 4 bits) while
  * the remaining bits identify the upstream port. This key is only used
@@ -1137,10 +1141,14 @@ static int map_targets(struct device *dev, void *data)
 static unsigned long cxld_registry_index(struct cxl_decoder *cxld)
 {
 	struct cxl_port *port = to_cxl_port(cxld->dev.parent);
+	struct device *dev = port->uport_dev;
+
+	if (is_cxl_endpoint(port) && to_cxl_memdev(dev)->attach)
+		dev = dev->parent;
 
 	dev_WARN_ONCE(&port->dev, cxld->id >= 16,
 		      "decoder id:%d out of range\n", cxld->id);
-	return (((unsigned long)port->uport_dev) << 4) | cxld->id;
+	return (((unsigned long)dev) << 4) | cxld->id;
 }
 
 struct cxl_test_decoder {
@@ -1508,6 +1516,16 @@ static enum cxld_init_type get_decoder_init_type(struct cxl_decoder *cxld,
 	    cxld->id == 0)
 		return MOCK_DECODER_INIT_TYPE2_MANUAL;
 
+	/*
+	 * Firmware configures the first accelerator ahead of every enumeration,
+	 * so a mapping released by an earlier bind does not stay released. Only
+	 * preserved programming takes precedence over the firmware mapping.
+	 */
+	if (found_td && type2_test && is_endpoint_decoder(&cxld->dev) &&
+	    pdev->id == 0 && cxld->id == 0 &&
+	    !(found_td->cxled.cxld.flags & CXL_DECODER_F_ENABLE))
+		found_td = NULL;
+
 	if (found_td)
 		return MOCK_DECODER_INIT_SAVED;
 
@@ -1604,7 +1622,11 @@ static void mock_init_hdm_type2_cxled(struct cxl_endpoint_decoder *cxled,
 	cxld->reset_prepare = mock_decoder_reset_prepare;
 	cxld->reset = mock_decoder_reset;
 
-	WARN_ON_ONCE(!cxld_registry_new(cxld));
+	/* An entry already exists when firmware replaces a released mapping. */
+	if (cxld_registry_find(cxld))
+		cxld_registry_update(cxld);
+	else
+		WARN_ON_ONCE(!cxld_registry_new(cxld));
 	/*
 	 * Now that endpoint decoder is set up, walk up the hierarchy
 	 * and setup the root port decoder targeting @cxlmd.
-- 
2.56.1

