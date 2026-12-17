Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504575;
	b=xjewLQKXV5t4X4eC8ghoT94tygwfii2mtDLxcJ3DCe2JTHmVuWK76QwTPMl8+acJrUr4
	 jP9gTlmQafPLK7JpO2TLwnp6uACWGSUr/EF0l047AoxvjdGbbPYT4XFr9+ps2hfvMuvcj
	 EtT4rpuaBkvwEkshN64cmwWeoOBSrg2X19Esx39QDoBhfj83pdUTcUN1douhYvEmaapWZ
	 vDx08DVF41RAV7MjTCL8+pITEKoLC1zoBzoO8DQu8UIMyFGgdVkglO+jx2tJbhcgCRk/6
	 PUtM7+/KAAeURWPP3DuTmIs0TlHLTjCQteTrqBZCIDEAlBv3l+SwF8WwgQf9hqfF9gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504575;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=ka/cxW0jdHiO6yMdck4T/SGk2li5e7K3FHPWxXBtKLc=;
	b=n2XpcT+dyzQdxr7lvZzsnYdvb9Nl3/9IT/LPLmA0zUJdA9Ia2H+kF2EPJakkbtqacahB
	 /U0BlUa3VxQd0pHnNvJug6mJBFiAQoYOmMFvABYisxmHuq+TGioSZP356r+oqh3l86/6m
	 IxGrOEmQxIj0anLbvxRXmAe25fs2Uv3ZUR7vrIi5lmhSW3kLHFsIVZfKI+KIy0EWlFrH3
	 I/Z+7pIgHI66oI+9wS8wKZDKdTe9SzVsFvTcRp4uvG6291moDDI5fimkdm1pyWE7157zw
	 WxK0LMBbdo1zD8A0XckADdz2JfMCqY6xvUjWoOqc+nZrzQeObN2d1rLX+KMbz6/P+ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=FRWfkbL8;
	arc=none smtp.remote-ip=203.254.224.24
Received: from mailout1.samsung.com (mailout1.samsung.com [203.254.224.24])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B86F606A33E
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 10:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B86F606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=FRWfkbL8
Received: from epcas5p4.samsung.com (unknown [182.195.41.42])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261217104928epoutp010c46fef31082679c62d56695c75aec62~yBOGQTD7i3106431064epoutp01j
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 10:49:28 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261217104928epoutp010c46fef31082679c62d56695c75aec62~yBOGQTD7i3106431064epoutp01j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797504568;
	bh=ka/cxW0jdHiO6yMdck4T/SGk2li5e7K3FHPWxXBtKLc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=FRWfkbL8E3bRPPlrVbYj+9pIfJRYajD6C3Y0Td9puWEbNfRgApbYW0Nj2BRnn8XG0
	 78VSIwPU4L1iTY0Y58AxAhS6HavJit1XT9pVUYVr6kpWmWhup/AKNo19kvogwzDFpw
	 hiyYDcR2Ifid2/BtbHvpBOI+a5uIkPyHKnHQZHgc=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPS id
	20261217104927epcas5p2fd659c567c93194186b3c77000668a35~yBOF1zPv_0448104481epcas5p2x;
	Thu, 17 Dec 2026 10:49:27 +0000 (GMT)
Received: from epcas5p3.samsung.com (unknown [182.195.38.90]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jqnbV56Bdz3hhT3; Thu, 17 Dec
	2026 10:49:26 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPA id
	20261217100656epcas5p30b6350eead3ef55f17a76ed37bca4009~yAo9lp18s0823608236epcas5p3i;
	Thu, 17 Dec 2026 10:06:56 +0000 (GMT)
Received: from arun-B560M-DS3H-V2.samsungds.net (unknown [107.99.41.170]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261217100654epsmtip1325959f35bea0d5ae1bd24356c687384~yAo8Ab0yA2944729447epsmtip1V;
	Thu, 17 Dec 2026 10:06:54 +0000 (GMT)
From: Arun George <arun.george@samsung.com>
To: linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net,
	jic23@kernel.org, dave@stgolabs.net, david@kernel.org, ljs@kernel.org
Cc: arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com,
	Arun George <arun.george@samsung.com>, Vikash Kumar <vikash.k5@samsung.com>
Subject: [RFC PATCH 05/14] cxl/cram: add trim batching to the vendor
 interface
Date: Thu, 17 Dec 2026 23:23:44 +0530
Message-Id: <20261217175353.3734845-6-arun.george@samsung.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217175353.3734845-1-arun.george@samsung.com>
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
X-CMS-MailID: 20261217100656epcas5p30b6350eead3ef55f17a76ed37bca4009
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261217100656epcas5p30b6350eead3ef55f17a76ed37bca4009
References: <20261217175353.3734845-1-arun.george@samsung.com>
	<CGME20261217100656epcas5p30b6350eead3ef55f17a76ed37bca4009@epcas5p3.samsung.com>

Publish the trim interface in cram_vendor.h and add the helpers to
vendor.c. Vendors can describe trim spans with
struct cram_trim_range, install device limits with
cxl_cram_set_trim_limits(), and submit a batch with
cxl_cram_std_trim_batch().

Add trim_batch() and trim_status() to the vendor operations,
along with query_zratio() and query_zratio_configured() for
compression-ratio telemetry.

The CRAM core does not call the trim path yet; subsequent changes use
this interface.

Signed-off-by: Arun George <arun.george@samsung.com>
Signed-off-by: Vikash Kumar <vikash.k5@samsung.com>
---
 drivers/cxl/cram/cram.h   |   8 +++
 drivers/cxl/cram/vendor.c | 120 ++++++++++++++++++++++++++++++++++++++
 include/cxl/cram_vendor.h |  33 +++++++++++
 3 files changed, 161 insertions(+)

diff --git a/drivers/cxl/cram/cram.h b/drivers/cxl/cram/cram.h
index d752c8fb3e8e..453874314227 100644
--- a/drivers/cxl/cram/cram.h
+++ b/drivers/cxl/cram/cram.h
@@ -28,6 +28,14 @@ struct cxl_cram_ctx {
 	int			nid;
 	struct range		range;
 
+	/* trim scheduling limits, installed by the vendor at probe */
+	unsigned int		max_batch_ranges;
+	unsigned int		max_trim_pages_per_range;
+
+	/* trim-buffer indices as of the last submitted batch */
+	u32			last_trim_rd;
+	u32			last_trim_wr;
+
 	/* node lifecycle */
 	struct node_private	np;
 	struct memory_dev_type	*mtype;
diff --git a/drivers/cxl/cram/vendor.c b/drivers/cxl/cram/vendor.c
index de16f5252348..680463c8b267 100644
--- a/drivers/cxl/cram/vendor.c
+++ b/drivers/cxl/cram/vendor.c
@@ -5,6 +5,9 @@
 
 #include <linux/module.h>
 #include <linux/device.h>
+#include <linux/slab.h>
+#include <linux/mm.h>
+#include <linux/minmax.h>
 #include <linux/xarray.h>
 #include <cxl/mailbox.h>
 #include <cxl/cram_vendor.h>
@@ -102,3 +105,120 @@ int cxl_cram_mbox(struct cxl_cram_ctx *ctx, u16 opcode,
 	return cxl_internal_send_cmd(ctx->cxl_mbox, &mbox_cmd);
 }
 EXPORT_SYMBOL_NS_GPL(cxl_cram_mbox, "CXL_CRAM");
+
+/**
+ * cxl_cram_dev() - the endpoint device backing this CRAM context
+ * @ctx: device context, valid for the lifetime of a vendor binding
+ *
+ * Vendors use this for logging and capability probing.
+ */
+struct device *cxl_cram_dev(struct cxl_cram_ctx *ctx)
+{
+	return ctx->cxlds->dev;
+}
+EXPORT_SYMBOL_NS_GPL(cxl_cram_dev, "CXL_CRAM");
+
+/*
+ * Standard trim wire format: a 16-bit count header followed by
+ * {HPA, opcode echo, page count} entries.  Vendors whose devices speak
+ * this layout pass their trim opcode to cxl_cram_std_trim_batch() and
+ * never build the payload themselves.
+ */
+struct cxl_cram_trim_entry {
+	__le64 page_addr;
+	__le32 opcode;
+	__le32 num_pages;
+} __packed;
+
+struct cxl_cram_trim_in {
+	__le16 num_trims;
+	struct cxl_cram_trim_entry ranges[];
+} __packed;
+
+struct cxl_cram_trim_out {
+	__le32 trim_buffer_rd;
+	__le32 trim_buffer_wr;
+} __packed;
+
+static unsigned int cxl_cram_trim_max_batch(const struct cxl_cram_ctx *ctx)
+{
+	unsigned int per_payload;
+
+	per_payload = (ctx->cxl_mbox->payload_size -
+		       sizeof(struct cxl_cram_trim_in)) /
+		      sizeof(struct cxl_cram_trim_entry);
+
+	return max_t(unsigned int, per_payload, 1);
+}
+
+/**
+ * cxl_cram_set_trim_limits() - install the device's trim limits
+ * @ctx: device context
+ * @max_ranges: device's maximum entries per trim command (0 = unknown)
+ * @max_pages_per_range: device's maximum pages per entry (0 = unknown)
+ *
+ * Further capped by the mailbox payload size.
+ */
+void cxl_cram_set_trim_limits(struct cxl_cram_ctx *ctx,
+			      unsigned int max_ranges,
+			      unsigned int max_pages_per_range)
+{
+	unsigned int batch = max_ranges ?: 1;
+
+	batch = min(batch, cxl_cram_trim_max_batch(ctx));
+
+	ctx->max_batch_ranges = max(batch, 1);
+	ctx->max_trim_pages_per_range = max_pages_per_range;
+}
+EXPORT_SYMBOL_NS_GPL(cxl_cram_set_trim_limits, "CXL_CRAM");
+
+/**
+ * cxl_cram_std_trim_batch() - submit one batch for trim
+ * @ctx: device context
+ * @opcode: the vendor's trim command opcode
+ * @ranges: trim spans
+ * @nr_ranges: number of entries; must be within the installed limits
+ */
+int cxl_cram_std_trim_batch(struct cxl_cram_ctx *ctx, u16 opcode,
+			    const struct cram_trim_range *ranges,
+			    unsigned int nr_ranges)
+{
+	struct cxl_cram_trim_in *hdr;
+	struct cxl_cram_trim_out out;
+	size_t payload_len;
+	unsigned int i;
+	int rc;
+
+	if (!nr_ranges || nr_ranges > ctx->max_batch_ranges)
+		return -EINVAL;
+
+	if (ctx->max_trim_pages_per_range)
+		for (i = 0; i < nr_ranges; i++)
+			if (ranges[i].nr_pages >
+			    ctx->max_trim_pages_per_range)
+				return -EINVAL;
+
+	payload_len = sizeof(*hdr) + nr_ranges * sizeof(hdr->ranges[0]);
+	hdr = kzalloc(payload_len, GFP_KERNEL);
+	if (!hdr)
+		return -ENOMEM;
+
+	hdr->num_trims = cpu_to_le16(nr_ranges);
+	for (i = 0; i < nr_ranges; i++) {
+		hdr->ranges[i].page_addr =
+			cpu_to_le64((u64)ranges[i].start_pfn << PAGE_SHIFT);
+		hdr->ranges[i].opcode = cpu_to_le32(opcode);
+		hdr->ranges[i].num_pages = cpu_to_le32(ranges[i].nr_pages);
+	}
+
+	rc = cxl_cram_mbox(ctx, opcode, hdr, payload_len, &out,
+			   sizeof(out), sizeof(out));
+	kfree(hdr);
+	if (!rc) {
+		WRITE_ONCE(ctx->last_trim_rd, le32_to_cpu(out.trim_buffer_rd));
+		WRITE_ONCE(ctx->last_trim_wr, le32_to_cpu(out.trim_buffer_wr));
+	}
+
+	return rc;
+}
+EXPORT_SYMBOL_NS_GPL(cxl_cram_std_trim_batch, "CXL_CRAM");
diff --git a/include/cxl/cram_vendor.h b/include/cxl/cram_vendor.h
index 51dbcf4e4f21..daffb88d9102 100644
--- a/include/cxl/cram_vendor.h
+++ b/include/cxl/cram_vendor.h
@@ -3,6 +3,8 @@
  * Registration API for CRAM device vendor drivers.
  *
  * A vendor registers device-specific callbacks by PCI vendor:device ID.
+ * The core creates the per-device context and dispatches to the callbacks.
+ * Vendor code uses only this header, not the core's private header.
  */
 
 #ifndef _CXL_CRAM_VENDOR_H
@@ -11,8 +13,19 @@
 #include <linux/types.h>
 
 struct cxl_cram_ctx;
+struct device;
 struct module;
 
+/**
+ * struct cram_trim_range - one contiguous span to trim, in kernel pfns
+ * @start_pfn: first pfn of the span
+ * @nr_pages: length of the span in pages
+ */
+struct cram_trim_range {
+	unsigned long	start_pfn;
+	unsigned int	nr_pages;
+};
+
 /**
  * struct cxl_cram_vendor_ops - vendor callbacks for one device
  * @owner: module owning these ops
@@ -21,7 +34,11 @@ struct module;
  * @device_id: PCI device ID of the endpoint
  * @probe: bind to the device and return a vendor cookie
  * @remove: optional; free the vendor cookie
+ * @trim_batch: optional; submit one trim command for @nr_ranges spans
+ * @trim_status: optional; report trim-buffer read/write indices
  * @query_capacity: required; free backing in 4KB pages, 0 if unknown
+ * @query_zratio: optional; runtime compression ratio, 0 if unknown
+ * @query_zratio_configured: optional; configured compression ratio
  */
 struct cxl_cram_vendor_ops {
 	struct module *owner;
@@ -31,7 +48,15 @@ struct cxl_cram_vendor_ops {
 
 	int (*probe)(struct cxl_cram_ctx *ctx, void **vendor_data);
 	void (*remove)(void *vendor_data);
+
+	int (*trim_batch)(void *vendor_data,
+			  const struct cram_trim_range *ranges,
+			  unsigned int nr_ranges);
+	int (*trim_status)(void *vendor_data, u32 *rd, u32 *wr);
+
 	u64 (*query_capacity)(void *vendor_data);
+	u64 (*query_zratio)(void *vendor_data);
+	u64 (*query_zratio_configured)(void *vendor_data);
 };
 
 int cxl_cram_vendor_register(const struct cxl_cram_vendor_ops *ops);
@@ -42,4 +67,12 @@ int cxl_cram_mbox(struct cxl_cram_ctx *ctx, u16 opcode,
 		  const void *in, size_t size_in,
 		  void *out, size_t size_out, size_t min_out);
 
+struct device *cxl_cram_dev(struct cxl_cram_ctx *ctx);
+void cxl_cram_set_trim_limits(struct cxl_cram_ctx *ctx,
+			      unsigned int max_ranges,
+			      unsigned int max_pages_per_range);
+int cxl_cram_std_trim_batch(struct cxl_cram_ctx *ctx, u16 opcode,
+			    const struct cram_trim_range *ranges,
+			    unsigned int nr_ranges);
+
 #endif /* _CXL_CRAM_VENDOR_H */
