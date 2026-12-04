Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796349208;
	b=t5jMtMi9wOsIGBB9LbS8RqvkVh1oDB6iA6VcALT2m+yKGspXRvKC6ZEQUdgzSc3/aKK9
	 6jzborOofKQxrm8dvoEzO3athuZT33x1EyDLnmWPnpCSCXTH/aW9Ko9UPCkpZQqwtI9gA
	 7nJ6uRY1A6dyHZS5BHQxncOXz8z7A3iIzhxZ6O2MTy+B8oLee9+gVVkPeAZY0plA5L+GI
	 +5NahsTWeufj0c9hckzrjg3/F5jdBswjJHq11Ks3zTES2aQXKEtOAsRTspGThlpYlongI
	 FpEJR5/s2FL9dY4KOHHEDAAzny9BeXFo23ZirHyF8uz6or41d5D1SspdlptDUm6ZLEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349208;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8W1cG8W20uYR8jdsNsy0iwwNa/qSr+RYWxfU4uUA9ho=;
	b=XOl2JH1XJB+Nj6ZONm2OmheB0xOzyN3zRgFvDZttPV0mRAh7BrQkxmA/mnvp1Je0ZQ2m
	 8zvyfuGcZuqaeTY21zdCAC0beqPM108VWBiz6SdJUGrAKO2bBTshslHE/m9q3nueSmtYs
	 jIhjADSXWBsg9y5Mwg5V+PAtb/xZKj5elK8fjTdKhP4aoxoWph230SHtYi+Rp4/yZpKbo
	 wiBJnSOSzZpQbx+FWq5QQ1RRCyyOA3ooRoKip1pG+cWz8x3L3TvCa/XdyVtxkgWiUg1fQ
	 VF1q9xP1xxhTqgpzBL0qLklfQ2/4Lt4YNJ2C3USyWOpbPoif9oQIFysnoZqMRi3/mAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QE/xvHUa";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F888606A32F;
	Fri,  4 Dec 2026 01:53:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QE/xvHUa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796349207;
	b=LHe1WxGV7CSlqesjQIioxaMFuFDKcQHGh67UAuhMR2J2y1HNSKrojmMqeQMQqHW47NTc
	 969IuMYty6ocBfNEg3eF4ipdo8rglm/u8w+nAo+BslvVqVLGimbKa3jkVsQndrIbf3fqK
	 SGU7lBwkYo1fW5TWQBlqP+7IgISra8AyCZ0qUM0QH1ZPoW0h56UtlLtIz6nkCDDH7/sFt
	 P6ZRekgvngZZp7Jdbf3yC1CAJZeBNX1LDxVS0SV1zrhRsqgxzNzTjfqvXGo5fT4IXwN7P
	 /ef4EqoV9jBd/FxxZ1znednQygYfAKvrXkruVXPxBw+JBjtojCC+PqMhKRJVgzi1LQA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796349207;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8W1cG8W20uYR8jdsNsy0iwwNa/qSr+RYWxfU4uUA9ho=;
	b=FEDli934XAvEGktm6vx+2+kXGi02gtR0NvyVNYAk9WD3YbRLGBVbfNYECntiReeppnjL
	 NGG6WH1fiYm/NJq4eIqaxFpn671V5azGgK5d8J41K9ZFT2sdpp+PFM25Mwe8i7whPGFby
	 64XAO2ux5XD8Fto1xTeIpNWZfMw6FMNDNizG2IILO7o9wjIU97DfZ0EW0lrxhxGXBEdC0
	 GM4tW0OBSn1f+eJKaNHeMmqtOIEZ/roRbOEfY3LVChMihVEUZ+VOxiz2/CwRIV2wxfeeN
	 kNxuvw13nDoS9xtIYZghSVeXYFZXap5CTq2YcOVueyzbbyk7nvW35QIlv20m8WLpqfg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EA06E1F000C2;
	Fri,  4 Dec 2026 01:53:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796349207;
	bh=8W1cG8W20uYR8jdsNsy0iwwNa/qSr+RYWxfU4uUA9ho=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=QE/xvHUaFH4pVO6YhNQdvPFygfxSUHW3HS+F1j7aOrlpLqih4+/T8+56ORwR70T+8
	 7V6Lu3xIScTiKzA3tKMBKPmWeW+oZMqv9J73bd97S5o1VIjmkRC/zv40gLebOtg5ig
	 7XSfgAoXL3qnDeo92D6mESXD8U/hYpbIMP2mmVh5PHdXnJjptqdQReSjYXmTMPfxa+
	 STDPHfhtIgMbx/xQJ3L+ATXfpYh4ngYVKacGc1BS++iY9RVo6iKmO9jClZqdlWCFlQ
	 9YFFWJUTuRkg0H7FAjz4swHICrJU+olS/Xe3C6Q2zOvBu4nQpbdMTQ3PkPm6vXMBVM
	 KXkOWwosAbSkw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 46D7C421F7;
	Fri,  4 Dec 2026 01:53:26 +0000 (UTC)
From: Junho Cha via B4 Relay <devnull+junho.cha.xcena.com@kernel.org>
Date: Fri, 04 Dec 2026 10:53:26 +0900
Subject: [PATCH v3] cxl/region: Fix self-deadlock when
 cxl_memdev_attach_region() fails
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-junhomax-fix-cxl-attach-region-deadlock-v3-1-8008f8f72d4a@xcena.com>
X-B4-Tracking: v=1; b=H4sIABUdEmsC/42Oy24DIQxFfyViXTcBwozaVf+jysIDJpAHVEBGR
 NH8eyFRpHaX5bV9j8+NZUqeMvtc3Vii2WcfQwvybcW0w7An8KZlJjZi4JxLOFyCi2esYH0FXU+
 ApaB2kGjfqmAIzSnqI1i9wa1QdhSDYo32k6g17p++d4+cL9OBdOn4fjFhJpgSBu36qLHXgWrpK
 +dziel6t5x5RzyFxpeFZg4crBwlcqnIGPFVNQV81/HMutAs/nI/XueKxpXCGLLDVpH6x12W5Rf
 I0fb3YwEAAA==
X-Change-ID: 20261113-junhomax-fix-cxl-attach-region-deadlock-fc0a425f7265
To: Dave Jiang <dave.jiang@intel.com>, linux-cxl@vger.kernel.org
Cc: Davidlohr Bueso <dave@stgolabs.net>, 
 Jonathan Cameron <jic23@kernel.org>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Vishal Verma <vishal.l.verma@intel.com>, Ira Weiny <iweiny@kernel.org>, 
 Li Ming <ming.li@zohomail.com>, Ben Cheatham <benjamin.cheatham@amd.com>, 
 Alejandro Lucero <alucerop@amd.com>, Richard Cheng <icheng@nvidia.com>, 
 linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 Junho Cha <junho.cha@xcena.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796349205; l=4786;
 i=junho.cha@xcena.com; s=20261113; h=from:subject:message-id;
 bh=Lxv1piipw9RLvt5glyX662zW07hcDCpEJsMqdmM/uKw=;
 b=v0O4ZmNDtb2UH08aROdqTbF7S32lVj0Sm+OrIBD/xPmCeH/6xU6dmh04Wj1sMM7Gr08QgK7AK
 i7qbsnruRg/DvgzkSYONiL6oJd0DKUPeaGBaaZJGNKp0qpAdA4tY3Z7
X-Developer-Key: i=junho.cha@xcena.com; a=ed25519;
 pk=OkFm4PnuJSze1AVqDdvnpHO7nnDQIheH2qYwg2a6Dyc=
X-Endpoint-Received: by B4 Relay for junho.cha@xcena.com/20261113 with
 auth_id=1507
X-Original-From: Junho Cha <junho.cha@xcena.com>
Reply-To: junho.cha@xcena.com
Content-Transfer-Encoding: 7bit

From: Junho Cha <junho.cha@xcena.com>

A devres allocation failure during cxl_mem probe can deadlock the
probing task. devm_add_action_or_reset() then runs
endpoint_unregister_region(), which waits for cxl_rwsem.region for
write while the task holds it for read. The wait is killable, but a
fatal signal can interrupt the detach and leave the decoder attached
to an unregistered region. Lockdep also reports an inversion: the
cleanup takes cxlrd->regions_lock under cxl_rwsem.dpa, while
cxl_add_to_region() takes it before both rwsems.

Register the action with devm_add_action() while holding both rwsems,
so the region cannot be detached between validation and registration.
If registration fails, release both rwsems before unregistering the
region to avoid the self-deadlock and the lock order inversion. Keep
the endpoint device lock held throughout.

Tested with cxl_test (type2_test=1), failing the devres allocation
through failslab with the stack filter limited to
cxl_memdev_attach_region(). Probe returned -ENOMEM, the region was
unregistered, and lockdep reported no inversion.

Fixes: d8dcb0b74b04 ("cxl/region: Introduce devm_cxl_probe_mem()")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/all/20260805080537.7489E1F000E9@smtp.kernel.org/
Signed-off-by: Junho Cha <junho.cha@xcena.com>
---
Dave pointed at this reset path while reviewing the Type2 multipf
series [1]. This is a standalone fix for the existing code that keeps
the region teardown when registering the action fails.

[1] https://lore.kernel.org/linux-cxl/6bc33514-8bfb-44d6-8fde-28f45dff5eb9@intel.com/
---
Changes in v3:
- Rewrite the commit log as a short summary (Alison).
- Rename the out-parameter to region_out and the caller's variable to
  cxlr, and drop the comment before the call (Alison).
- Link to v2: https://patch.msgid.link/20261119-junhomax-fix-cxl-attach-region-deadlock-v2-1-32ddef645e52@xcena.com

Changes in v2:
- Register the action under both rwsems as before and only run the
  unwind after dropping them. v1 left a window where the region could
  be detached before the action was registered (Ben).
- Add Reported-by/Link for Sashiko.
- Drop Alejandro's Reviewed-by, since the fix changed.
- Link to v1: https://patch.msgid.link/20261117-junhomax-fix-cxl-attach-region-deadlock-v1-1-f373a135edd2@xcena.com
---
 drivers/cxl/core/region.c | 31 +++++++++++++++++++++++--------
 1 file changed, 23 insertions(+), 8 deletions(-)

diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
index 237172b33f55..e22a0e3a4590 100644
--- a/drivers/cxl/core/region.c
+++ b/drivers/cxl/core/region.c
@@ -4437,7 +4437,8 @@ static int first_mapped_decoder(struct device *dev, const void *data)
  * Runs in cxl_mem_probe context after successful endpoint probe, assumes the
  * simple case of single mapped decoder per memdev.
  */
-int cxl_memdev_attach_region(struct cxl_memdev *cxlmd)
+static int __cxl_memdev_attach_region(struct cxl_memdev *cxlmd,
+				      struct cxl_region **region_out)
 {
 	struct cxl_attach_region *attach =
 		container_of(cxlmd->attach, typeof(*attach), attach);
@@ -4446,10 +4447,6 @@ int cxl_memdev_attach_region(struct cxl_memdev *cxlmd)
 	struct cxl_region *cxlr;
 	int rc;
 
-	/* hold endpoint lock to setup autoremove of the region */
-	guard(device)(&endpoint->dev);
-	if (!endpoint->dev.driver)
-		return -ENXIO;
 	guard(rwsem_read)(&cxl_rwsem.region);
 	guard(rwsem_read)(&cxl_rwsem.dpa);
 
@@ -4484,10 +4481,11 @@ int cxl_memdev_attach_region(struct cxl_memdev *cxlmd)
 
 	/* Only teardown regions that pass validation, ignore the rest */
 	get_device(&cxlr->dev);
-	rc = devm_add_action_or_reset(&endpoint->dev,
-				      endpoint_unregister_region, cxlr);
-	if (rc)
+	rc = devm_add_action(&endpoint->dev, endpoint_unregister_region, cxlr);
+	if (rc) {
+		*region_out = cxlr;
 		return rc;
+	}
 
 	attach->hpa_range = (struct range) {
 		.start = cxlr->params.res->start,
@@ -4495,6 +4493,23 @@ int cxl_memdev_attach_region(struct cxl_memdev *cxlmd)
 	};
 	return 0;
 }
+
+int cxl_memdev_attach_region(struct cxl_memdev *cxlmd)
+{
+	struct cxl_port *endpoint = cxlmd->endpoint;
+	struct cxl_region *cxlr = NULL;
+	int rc;
+
+	/* hold endpoint lock to setup autoremove of the region */
+	guard(device)(&endpoint->dev);
+	if (!endpoint->dev.driver)
+		return -ENXIO;
+
+	rc = __cxl_memdev_attach_region(cxlmd, &cxlr);
+	if (cxlr)
+		endpoint_unregister_region(cxlr);
+	return rc;
+}
 EXPORT_SYMBOL_FOR_MODULES(cxl_memdev_attach_region, "cxl_mem");
 
 /*

---
base-commit: 32af7819352bae9c690ebe277a44eceb501d5c68
change-id: 20261113-junhomax-fix-cxl-attach-region-deadlock-fc0a425f7265

Best regards,
--  
Junho Cha <junho.cha@xcena.com>


