Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454363;
	b=5ZHKWO9gmZXx75enSOTPLAlZj6bXMWkeFff6Lh0l9vlXFavI+b50IuPtJODxXzQy7Cz0
	 1g0VuwzBgNPAdE8ND0MRGD+/lZ4eOqEsb5/WKkR40f1Er2da5vd2DAbZ60QyjgUOa1esd
	 PNulus1k7UPKHxAWPfEVGMVsyirij9d0fDNypDr4dMBQPho/REL2xAnJbLvT6l39JeKhU
	 LTJuVFsVdwFePvehgvv/ncb2yAr6ee11KIbBDMFm+K71EOhVJ7YyopnEL70b0WILUOi7U
	 bHFcb3RNJtGhfTbJ8F1OD4RnMUq0Xhc4elrcUHjqh7OorjkZVMVaO51AMCfrbMoxI1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454363;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Q4cU1a3GnxQ3acpLMgz1/fC/5c4VgqYX5/GuASexQgk=;
	b=a9VrtdOM/ox6HE23BgrSFyamV8WK38TZ6u/55yfT3HgKWGoCY4wGol48FvrH/iJwIYSa
	 iB+CwLIzvhtr+2tzJ8wIxMSsY7IQXkWseQHpbFRKvBCsBmhNH1WHkygKeTPNHWDGIEon6
	 XLBTYBZ5TYBP12+kkj5e+crkkfJPGkIQO25ojNz78Sg1xZAqhYbc7ASzlYenYXw6Mb22J
	 08L5TrRviKxfhzksHXz2FLz+P8QR08Ee1bREXx9ku6nJDqf+9sbz62xyaAWRdkcqhiFCu
	 xZzjXadhI2JGk2Cv5PM9Uy3HdIwpO8+IToyHNj8AiyKeHH/0T308GNmkKT2tOJrFglQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ty7KCl2d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A092F606A68A;
	Wed, 16 Dec 2026 20:52:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ty7KCl2d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19A4C1F0156C;
	Wed, 16 Dec 2026 20:52:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454363;
	bh=Q4cU1a3GnxQ3acpLMgz1/fC/5c4VgqYX5/GuASexQgk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ty7KCl2d75Sxk6V/0GMNpId+LGXk+63ULgFLEqheB9Z06tV7Q2bq77XGWXxVD1sxA
	 9E7d/Zp0dN6VZXUK9FYnEIzPyKIlzib1Fy4DxR1qFmEdYyNMQiXeQnvle+w0qnAL0w
	 j1bdc3xTRrU/V+UiQakV43uEiz5YBNCSiCrHxZOZQNCfJHWfS6UfxhSrAvE4KgjFCt
	 aMhtPe4Ci8iqNPwMZHD1ZeRYViiB9GDEKI1LaawJVw6wXodeb9gNFhJQCDlV3/ba7g
	 Z5kbgTe/ug1Vf1+MKJ0rMDCfx9GFfT3T/zomW9G7CpJuUscVdzmcm+kRKXwFN1wVlw
	 G7MRYhqxXRxMA==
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
Subject: [RFC PATCH 2/6] cxl/hdm: Prepare decoder reset with a completion check
Date: Wed, 16 Dec 2026 12:52:30 -0800
Message-ID: <20261216205237.499403-3-ppwaskie@kernel.org>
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

A provider needs to confirm that decode has stopped before releasing
address space. Add an HDM reset preparation callback that clears COMMIT
and polls until both COMMIT and COMMITTED are clear. Treat inaccessible
registers, hardware locks, commit errors and timeouts as failures. Read
hardware even if a timed-out commit never set the software ENABLE flag.

Preparation does not change configuration or accounting. Make the
lock-held DPA release helper available inside CXL core so a subsequent
region operation can release an already validated allocation under the
same DPA lock. Keep the existing reset callback and normal free checks.

Signed-off-by: PJ Waskiewicz <ppwaskie@kernel.org>
---
 drivers/cxl/core/core.h |  1 +
 drivers/cxl/core/hdm.c  | 81 ++++++++++++++++++++++++++++++++++++++---
 drivers/cxl/cxl.h       |  2 +
 3 files changed, 79 insertions(+), 5 deletions(-)

diff --git a/drivers/cxl/core/core.h b/drivers/cxl/core/core.h
index a4bb79d3d010..91a57e9751f1 100644
--- a/drivers/cxl/core/core.h
+++ b/drivers/cxl/core/core.h
@@ -105,6 +105,7 @@ struct cxl_memdev_state;
 int cxl_mem_get_partition_info(struct cxl_memdev_state *mds);
 int cxl_dpa_alloc(struct cxl_endpoint_decoder *cxled, u64 size);
 int cxl_dpa_free(struct cxl_endpoint_decoder *cxled);
+void cxl_dpa_release_locked(struct cxl_endpoint_decoder *cxled);
 resource_size_t cxl_dpa_size(struct cxl_endpoint_decoder *cxled);
 resource_size_t cxl_dpa_resource_start(struct cxl_endpoint_decoder *cxled);
 bool cxl_resource_contains_addr(const struct resource *res, const resource_size_t addr);
diff --git a/drivers/cxl/core/hdm.c b/drivers/cxl/core/hdm.c
index e3724ec8d678..cebbb61eecab 100644
--- a/drivers/cxl/core/hdm.c
+++ b/drivers/cxl/core/hdm.c
@@ -4,6 +4,7 @@
 #include <linux/unaligned.h>
 #include <linux/device.h>
 #include <linux/delay.h>
+#include <linux/iopoll.h>
 
 #include "cxlmem.h"
 #include "core.h"
@@ -320,11 +321,15 @@ static void cxl_dpa_release(void *cxled)
 	__cxl_dpa_release(cxled);
 }
 
-/*
- * Must be called from context that will not race port device
- * unregistration, like decoder sysfs attribute methods
+/**
+ * cxl_dpa_release_locked() - Release a prevalidated decoder DPA allocation
+ * @cxled: Endpoint decoder with allocated DPA
+ *
+ * Caller must hold cxl_rwsem.dpa for write, synchronize against port device
+ * unregistration, and ensure the allocation is safe to release in DPA order.
+ * This removes the devm action without invoking its locking callback.
  */
-static void devm_cxl_dpa_release(struct cxl_endpoint_decoder *cxled)
+void cxl_dpa_release_locked(struct cxl_endpoint_decoder *cxled)
 {
 	struct cxl_port *port = cxled_to_port(cxled);
 
@@ -649,7 +654,7 @@ int cxl_dpa_free(struct cxl_endpoint_decoder *cxled)
 		return -EBUSY;
 	}
 
-	devm_cxl_dpa_release(cxled);
+	cxl_dpa_release_locked(cxled);
 	return 0;
 }
 
@@ -998,6 +1003,70 @@ void cxl_port_commit_reap(struct cxl_decoder *cxld)
 }
 EXPORT_SYMBOL_NS_GPL(cxl_port_commit_reap, "CXL");
 
+static int cxld_reset_status(u32 ctrl)
+{
+	if (ctrl == U32_MAX)
+		return -ENXIO;
+	if (ctrl & CXL_HDM_DECODER0_CTRL_LOCK)
+		return -EPERM;
+	return 0;
+}
+
+static u32 cxld_read_reset_ctrl(void __iomem *ctrl_addr, bool *commit_error)
+{
+	u32 ctrl = readl(ctrl_addr);
+
+	if (ctrl != U32_MAX && (ctrl & CXL_HDM_DECODER0_CTRL_COMMIT_ERROR))
+		*commit_error = true;
+	return ctrl;
+}
+
+/*
+ * Quiesce decode without releasing configuration or software ownership. The
+ * caller must hold the region write lock across prepare of all selected
+ * decoders and only then reset them. On failure, retain ownership: clearing
+ * COMMIT may already have disabled decode, so the old mapping is not restored.
+ * Use the same 20ms timeout budget as commit, with sleepable 1ms polling.
+ * Preserve evidence of COMMIT_ERROR, but still attempt decommit before
+ * reporting it: clearing COMMIT can also clear the error indication.
+ */
+static int cxl_decoder_reset_prepare(struct cxl_decoder *cxld)
+{
+	struct cxl_port *port = to_cxl_port(cxld->dev.parent);
+	struct cxl_hdm *cxlhdm = dev_get_drvdata(&port->dev);
+	void __iomem *ctrl_addr = cxlhdm->regs.hdm_decoder +
+		CXL_HDM_DECODER0_CTRL_OFFSET(cxld->id);
+	bool commit_error = false;
+	u32 ctrl;
+	int rc, status;
+
+	lockdep_assert_held_write(&cxl_rwsem.region);
+
+	if (cxld->flags & CXL_DECODER_F_LOCK)
+		return -EPERM;
+
+	ctrl = cxld_read_reset_ctrl(ctrl_addr, &commit_error);
+	status = cxld_reset_status(ctrl);
+	if (status)
+		return status;
+
+	if (ctrl & CXL_HDM_DECODER0_CTRL_COMMIT)
+		writel(ctrl & ~CXL_HDM_DECODER0_CTRL_COMMIT, ctrl_addr);
+
+	rc = read_poll_timeout(cxld_read_reset_ctrl, ctrl,
+			       cxld_reset_status(ctrl) ||
+			       !(ctrl & (CXL_HDM_DECODER0_CTRL_COMMIT |
+					 CXL_HDM_DECODER0_CTRL_COMMITTED)),
+			       1000, COMMIT_TIMEOUT_MS * 1000, false,
+			       ctrl_addr, &commit_error);
+	status = cxld_reset_status(ctrl);
+	if (status)
+		return status;
+	if (rc)
+		return rc;
+	return commit_error ? -EIO : 0;
+}
+
 static void cxl_decoder_reset(struct cxl_decoder *cxld)
 {
 	struct cxl_port *port = to_cxl_port(cxld->dev.parent);
@@ -1058,6 +1127,7 @@ static int cxl_setup_hdm_decoder_from_dvsec(
 	cxld->target_type = CXL_DECODER_HOSTONLYMEM;
 	cxld->commit = NULL;
 	cxld->reset = NULL;
+	cxld->reset_prepare = NULL;
 	cxld->hpa_range = info->dvsec_range[which];
 
 	/*
@@ -1127,6 +1197,7 @@ static int init_hdm_decoder(struct cxl_port *port, struct cxl_decoder *cxld,
 	committed = !!(ctrl & CXL_HDM_DECODER0_CTRL_COMMITTED);
 	cxld->commit = cxl_decoder_commit;
 	cxld->reset = cxl_decoder_reset;
+	cxld->reset_prepare = cxl_decoder_reset_prepare;
 
 	if (!committed)
 		size = 0;
diff --git a/drivers/cxl/cxl.h b/drivers/cxl/cxl.h
index 5407d9089753..b5d69a416a25 100644
--- a/drivers/cxl/cxl.h
+++ b/drivers/cxl/cxl.h
@@ -363,6 +363,7 @@ enum cxl_decoder_type {
  *              dport id is 8bit, CFMWS interleave targets are 32bits.
  * @commit: device/decoder-type specific callback to commit settings to hw
  * @reset: device/decoder-type specific callback to reset hw settings
+ * @reset_prepare: fallibly stop decode without releasing configuration or accounting
 */
 struct cxl_decoder {
 	struct device dev;
@@ -376,6 +377,7 @@ struct cxl_decoder {
 	u32 target_map[CXL_DECODER_MAX_INTERLEAVE];
 	int (*commit)(struct cxl_decoder *cxld);
 	void (*reset)(struct cxl_decoder *cxld);
+	int (*reset_prepare)(struct cxl_decoder *cxld);
 };
 
 /*
-- 
2.56.1

