Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499551;
	b=Cq4WZpZ/aYF1dDXyhoJEXBzT0SDp3cg4fY6parSnLY5rk9+eRlrYMSCVee2Zm8tm9CdJ
	 ivABoMJqkkYcvGHr9p6jglquxbO145lbwM/MI35jwnhx43i9LnDb1qozRBqhRNgzA6aIA
	 wyCYl9F7RVANyEqXewqmENVJMdlV6cZwtEXs4qTwj6mKVUXGwvRpqzZvuelUff0km43bv
	 CJBu8HiCxARSsrIGfDBcvIh9dyqIiaS8oYeCpXYnwYvqeuKQbmZXB06Ppv9O759ydK+EZ
	 5bplHCHp6kI/E2l0whxNujBXC3pTVO4YxCCIWv7foJjsqll3lh+iQW3+EQoams7Q47g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499551;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=+gq90Nh8VqdyDKSGntrOCeljN5CAV8scy/As9c+1CcE=;
	b=b11XBjJEp6ZpLBQfeuIMj7L9T39qW9qs2WyMxOyQ0J6QvHkHZETF2tgD2YQ4Nlx4tHgg
	 aovbZcVZrEXSqy+g1bXBYwoWrC3v1BrM8QQF8t3EZgK0p6wi6AzxQSmr0W0rsdMgJPEgV
	 qhRyeGJ6XeO/GQ1/GA6vI/xh5FcmriLfI4AV+jiV79nxvkAQxiyN4o1qLek0yEE89wJSW
	 VWpziOSl/bjfUQCh2iLti8w9LpoqqVyna2GiOTpNgFfUFVa4O+zcxKdyk+yWRCOatgGaF
	 5sATfsuaaupCWOP1Rrk45OKVfjLN/z1i1B8OLPLFTab9im+lLHNhw8Am6YxR+cX9U8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=semi.ac.cn;
	spf=pass smtp.mailfrom=semi.ac.cn;
	arc=none smtp.remote-ip=159.226.251.21
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D339606A31D;
	Thu, 17 Dec 2026 09:25:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D339606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=semi.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=semi.ac.cn
Received: from localhost.localdomain (unknown [159.226.228.94])
	by APP-01 (Coremail) with SMTP id qwCowAA3_u15qiNr2JsuAA--.10301S2;
	Thu, 17 Dec 2026 17:25:23 +0800 (CST)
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
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] cxl/pmem: release device locks before put_device() in devm_cxl_add_nvdimm()
Date: Thu, 17 Dec 2026 17:24:30 +0800
Message-Id: <20261217092430.1332832-1-huanggaobin23@semi.ac.cn>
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
X-CM-TRANSID:qwCowAA3_u15qiNr2JsuAA--.10301S2
X-Coremail-Antispam: 1UD129KBjvJXoWxCF1UGry7XFWfXFWkZw1xGrg_yoWrJF4kpF
	4fJF9xJryrKw17Kr1xZrWxWFy5G3yxX3y5urn7G3429rs8Ar9rK345Wws5Xa18CFykGF12
	q3s8Xrykuw1DArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBCb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVWxJr0_GcWlnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8I
	j28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr
	4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxG
	rwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_GF
	Wl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWU
	JVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7V
	AKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42
	IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUg_gCUUUUU
X-CM-SenderInfo: xkxd0wxjdruxrqstq2xhplhtffof0/1tbiDAMEDGsjhR+S8gAAs1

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

Restrict the device locks to a scoped_guard() block covering bridge
validation and device_add() so both locks are unconditionally released
before either err_alloc's put_device(&cxl_nvb->dev) or
devm_add_action_or_reset().

Fixes: 96a1fd0d84b1 ("cxl: Fix race of nvdimm_bus object when creating nvdimm objects")
Cc: stable@vger.kernel.org
Signed-off-by: Gaobin Huang <huanggaobin23@semi.ac.cn>
---
Tooling note:
Surfaced during automated QEMU/KVM lifecycle testing.  An AI coding
assistant helped draft the initial analysis, patch, and changelog;
I reviewed all code changes and verified the fix under KASAN+LOCKDEP
in KVM.

 drivers/cxl/core/pmem.c | 43 +++++++++++++++++++++--------------------
 1 file changed, 22 insertions(+), 21 deletions(-)

diff --git a/drivers/cxl/core/pmem.c b/drivers/cxl/core/pmem.c
index 5a3bb7e..2ab488a 100644
--- a/drivers/cxl/core/pmem.c
+++ b/drivers/cxl/core/pmem.c
@@ -272,29 +272,30 @@ int devm_cxl_add_nvdimm(struct device *host, struct cxl_port *port,
 	 * Take the cxl_nvb device lock to ensure that cxl_nvb driver is in a
 	 * consistent state. And the driver registers nvdimm_bus.
 	 */
-	guard(device)(cxl_nvb->port->uport_dev);
-	guard(device)(&cxl_nvb->dev);
-	if (!cxl_nvb->nvdimm_bus) {
-		rc = -ENODEV;
-		goto err_alloc;
+	scoped_guard(device, cxl_nvb->port->uport_dev) {
+		guard(device)(&cxl_nvb->dev);
+		if (!cxl_nvb->nvdimm_bus) {
+			rc = -ENODEV;
+			goto err_alloc;
+		}
+
+		cxl_nvd = cxl_nvdimm_alloc(cxl_nvb, cxlmd);
+		if (IS_ERR(cxl_nvd)) {
+			rc = PTR_ERR(cxl_nvd);
+			goto err_alloc;
+		}
+		cxlmd->cxl_nvb = cxl_nvb;
+
+		dev = &cxl_nvd->dev;
+		rc = dev_set_name(dev, "pmem%d", cxlmd->id);
+		if (rc)
+			goto err;
+
+		rc = device_add(dev);
+		if (rc)
+			goto err;
 	}
 
-	cxl_nvd = cxl_nvdimm_alloc(cxl_nvb, cxlmd);
-	if (IS_ERR(cxl_nvd)) {
-		rc = PTR_ERR(cxl_nvd);
-		goto err_alloc;
-	}
-	cxlmd->cxl_nvb = cxl_nvb;
-
-	dev = &cxl_nvd->dev;
-	rc = dev_set_name(dev, "pmem%d", cxlmd->id);
-	if (rc)
-		goto err;
-
-	rc = device_add(dev);
-	if (rc)
-		goto err;
-
 	dev_dbg(host, "register %s\n", dev_name(dev));
 
 	/* @cxlmd carries a reference on @cxl_nvb until cxlmd_release_nvdimm */
-- 
2.34.1

