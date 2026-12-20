Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797746310;
	b=GeP4oDgNwbmp/biqv95A1zXil0xCuSf1HyIFIl/5tPun3mPG7o2sYFFXAlSGNERUZvLk
	 R/iRVJHwwMRHTIUy+3h+nvGWKeH8Bs7+lCbgB6knAS21cEXNrYYzA49VViUZwHKPxgLC4
	 lEUmfR1teFYsDLg3+StLptOhXPo9N5sGAqOzKpOjjYgIdnIkIvWdpjx2j+FL8zAElXIc3
	 cDnlDUI0rC4XknGFyRAqC04ubdqwbhpgIT6aqeEzyUpjOBBA6VmKXZgomBjV/UCNtqYV0
	 D6aF0kq+p5ytNMhXJszSZ7mIlXQQTBWMBvbZUdFGehLV/fXQ1e8WtWTJ+bYMZTlu/gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797746310;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=MLft8jfNqRuFRC4We6q6/n/IgHusalLfEqn2eXitKm4=;
	b=lfBA3eso+PBlWIhBM67LgfbvBXidU3gMM4Y664u7PvddKMxkfBxMCqGOSpyfuhEkz5qw
	 HruE1lDhxgfl39zo5fvXvFQRHJp+bFxtu3nPvGvZ3HmjDicK8ZirOlFguCL2poEB+hGWG
	 YDbqhmbTGqjIHxkSC1z/JpvVpGsSjLRbGcVgC/IFdglTGGG2D0zEmO7cqMfJkuQYb+xhd
	 4kYY98PuG21WKdv2ghcjajLBlZqJwluIQ/TnzQR290OWWzSzIWxWYNuXHGD7lwpVYbIEy
	 A3AQ3jAivAGluWDB8rhErnrJekgnvMtRu7vCpB84u2rBdtVOreE8txLaPYqqMgECXDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=semi.ac.cn;
	spf=pass smtp.mailfrom=semi.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC42A606A31A;
	Sun, 20 Dec 2026 05:58:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC42A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=semi.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=semi.ac.cn
Received: from localhost.localdomain (unknown [159.226.228.94])
	by APP-03 (Coremail) with SMTP id rQCowACH12JrbidrFPZ6AA--.59849S2;
	Sun, 20 Dec 2026 13:58:10 +0800 (CST)
From: Gaobin Huang <huanggaobin23@semi.ac.cn>
To: linux-cxl@vger.kernel.org
Cc: dave@stgolabs.net,
	jic23@kernel.org,
	dave.jiang@intel.com,
	alison.schofield@intel.com,
	vishal@kernel.org,
	djbw@kernel.org,
	iweiny@kernel.org,
	ming.li@zohomail.com,
	icheng@nvidia.com,
	rathodpriyank@google.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] cxl/pmem: release device locks before put_device() in devm_cxl_add_nvdimm()
Date: Sun, 20 Dec 2026 13:57:53 +0800
Message-Id: <20261220055753.336779-1-huanggaobin23@semi.ac.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:rQCowACH12JrbidrFPZ6AA--.59849S2
X-Coremail-Antispam: 1UD129KBjvJXoW3WFWrGr4xJFy8Cw4kXF17trb_yoW7tr1rpF
	4xJasxJ3y8Kwn2gr4xA3yxWa45Ca48tay5Cr97G3429rs5Jryvq34rWan8Xa1rCFykGFy2
	q3s0qa4rur1UZF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBlb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	FIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6r4rMx
	AIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_
	Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwI
	xGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWx
	JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcV
	C2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU5vNtDUUUUU==
X-CM-SenderInfo: xkxd0wxjdruxrqstq2xhplhtffof0/1tbiCRUHDGsmnNPgcQAAsE

Commit 96a1fd0d84b1 ("cxl: Fix race of nvdimm_bus object when creating
nvdimm objects") added two function-scoped guard(device) declarations
in devm_cxl_add_nvdimm():

	guard(device)(cxl_nvb->port->uport_dev);
	guard(device)(&cxl_nvb->dev);
	if (!cxl_nvb->nvdimm_bus) {
		rc = -ENODEV;
		goto err_alloc;
	}
	...
err_alloc:
	cxlmd->cxl_nvb = NULL;
	cxlmd->cxl_nvd = NULL;
	put_device(&cxl_nvb->dev);

	return rc;

When devm_cxl_add_nvdimm() races with concurrent cxl_acpi unbind,
cxl_nvb->nvdimm_bus is NULL and the caller may hold the last reference
to cxl_nvb.  Jumping to err_alloc calls put_device(&cxl_nvb->dev)
while both guard(device) destructors are still active, freeing cxl_nvb
synchronously.  Returning then executes the guard cleanup and calls
device_unlock(&cxl_nvb->dev) on freed slab memory:

	BUG: KASAN: slab-use-after-free in __mutex_unlock_slowpath+0x8e/0x640
	Read of size 8 at addr ffff88810758d0d0 by task kworker/u8:9/74
	Workqueue: cxl_port cxl_bus_rescan_queue
	Call Trace:
	 __mutex_unlock_slowpath+0x8e/0x640
	 devm_cxl_add_nvdimm+0x2ad/0x450
	 cxl_mem_probe+0x2c0/0x610
	Freed by task 74:
	 kfree+0x179/0x530
	 device_release+0x81/0x140
	 put_device+0x24/0x30
	 devm_cxl_add_nvdimm+0x2a0/0x450

The same ordering bug also exists if devm_add_action_or_reset() fails
and synchronously invokes cxlmd_release_nvdimm(), which calls
put_device(&cxl_nvb->dev) before the function returns.

Factor the locked bridge validation and device_add() sequence into a
helper (cxl_register_nvdimm()) using guard(device) without gotos, so
both device locks are unconditionally released before either
devm_cxl_add_nvdimm()'s error-path put_device(&cxl_nvb->dev) or
devm_add_action_or_reset().

Fixes: 96a1fd0d84b1 ("cxl: Fix race of nvdimm_bus object when creating nvdimm objects")
Cc: stable@vger.kernel.org
Signed-off-by: Gaobin Huang <huanggaobin23@semi.ac.cn>
---
Changes since v1 [1]:
- Per Priyank Rathod's review, factored the locked registration block
  into cxl_register_nvdimm() and removed all gotos instead of mixing
  goto with scoped_guard().

[1] https://lore.kernel.org/linux-cxl/20261217092430.1332832-1-huanggaobin23@semi.ac.cn/

Tooling note:
Surfaced during automated QEMU/KVM lifecycle testing.  An AI coding
assistant helped draft the initial analysis, patch, and changelog;
I reviewed all code changes and verified the fix under KASAN+LOCKDEP
in KVM.

 drivers/cxl/core/pmem.c | 79 +++++++++++++++++++++++++++----------------------
 1 file changed, 43 insertions(+), 36 deletions(-)

diff --git a/drivers/cxl/core/pmem.c b/drivers/cxl/core/pmem.c
index 5a3bb7e8a..7129f14f9 100644
--- a/drivers/cxl/core/pmem.c
+++ b/drivers/cxl/core/pmem.c
@@ -244,26 +244,14 @@ static void cxlmd_release_nvdimm(void *_cxlmd)
 	put_device(&cxl_nvb->dev);
 }
 
-/**
- * devm_cxl_add_nvdimm() - add a bridge between a cxl_memdev and an nvdimm
- * @host: host device for devm operations
- * @port: any port in the CXL topology to find the nvdimm-bridge device
- * @cxlmd: parent of the to be created cxl_nvdimm device
- *
- * Return: 0 on success negative error code on failure.
- */
-int devm_cxl_add_nvdimm(struct device *host, struct cxl_port *port,
-			struct cxl_memdev *cxlmd)
+static int cxl_register_nvdimm(struct device *host,
+			       struct cxl_nvdimm_bridge *cxl_nvb,
+			       struct cxl_memdev *cxlmd)
 {
-	struct cxl_nvdimm_bridge *cxl_nvb;
 	struct cxl_nvdimm *cxl_nvd;
 	struct device *dev;
 	int rc;
 
-	cxl_nvb = cxl_find_nvdimm_bridge(port);
-	if (!cxl_nvb)
-		return -ENODEV;
-
 	/*
 	 * Take the uport_dev lock to guard against race of nvdimm_bus object.
 	 * cxl_acpi_probe() registers the nvdimm_bus and is done under the
@@ -274,39 +262,58 @@ int devm_cxl_add_nvdimm(struct device *host, struct cxl_port *port,
 	 */
 	guard(device)(cxl_nvb->port->uport_dev);
 	guard(device)(&cxl_nvb->dev);
-	if (!cxl_nvb->nvdimm_bus) {
-		rc = -ENODEV;
-		goto err_alloc;
-	}
+	if (!cxl_nvb->nvdimm_bus)
+		return -ENODEV;
 
 	cxl_nvd = cxl_nvdimm_alloc(cxl_nvb, cxlmd);
-	if (IS_ERR(cxl_nvd)) {
-		rc = PTR_ERR(cxl_nvd);
-		goto err_alloc;
-	}
+	if (IS_ERR(cxl_nvd))
+		return PTR_ERR(cxl_nvd);
 	cxlmd->cxl_nvb = cxl_nvb;
 
 	dev = &cxl_nvd->dev;
 	rc = dev_set_name(dev, "pmem%d", cxlmd->id);
-	if (rc)
-		goto err;
+	if (rc) {
+		put_device(dev);
+		return rc;
+	}
 
 	rc = device_add(dev);
-	if (rc)
-		goto err;
+	if (rc) {
+		put_device(dev);
+		return rc;
+	}
 
 	dev_dbg(host, "register %s\n", dev_name(dev));
+	return 0;
+}
 
-	/* @cxlmd carries a reference on @cxl_nvb until cxlmd_release_nvdimm */
-	return devm_add_action_or_reset(host, cxlmd_release_nvdimm, cxlmd);
+/**
+ * devm_cxl_add_nvdimm() - add a bridge between a cxl_memdev and an nvdimm
+ * @host: host device for devm operations
+ * @port: any port in the CXL topology to find the nvdimm-bridge device
+ * @cxlmd: parent of the to be created cxl_nvdimm device
+ *
+ * Return: 0 on success negative error code on failure.
+ */
+int devm_cxl_add_nvdimm(struct device *host, struct cxl_port *port,
+			struct cxl_memdev *cxlmd)
+{
+	struct cxl_nvdimm_bridge *cxl_nvb;
+	int rc;
 
-err:
-	put_device(dev);
-err_alloc:
-	cxlmd->cxl_nvb = NULL;
-	cxlmd->cxl_nvd = NULL;
-	put_device(&cxl_nvb->dev);
+	cxl_nvb = cxl_find_nvdimm_bridge(port);
+	if (!cxl_nvb)
+		return -ENODEV;
+
+	rc = cxl_register_nvdimm(host, cxl_nvb, cxlmd);
+	if (rc) {
+		cxlmd->cxl_nvb = NULL;
+		cxlmd->cxl_nvd = NULL;
+		put_device(&cxl_nvb->dev);
+		return rc;
+	}
 
-	return rc;
+	/* @cxlmd carries a reference on @cxl_nvb until cxlmd_release_nvdimm */
+	return devm_add_action_or_reset(host, cxlmd_release_nvdimm, cxlmd);
 }
 EXPORT_SYMBOL_NS_GPL(devm_cxl_add_nvdimm, "CXL");

