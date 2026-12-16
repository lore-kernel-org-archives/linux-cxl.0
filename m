Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385240;
	b=E+U+3qdBNpBVdASVl+SgRpyxaeE6IJWKbEKytnlB0POaAodrI38ItUjbH2uAI7HKCUVK
	 FoSli18H67bnu5dx7R4QSRgglq44CmvRTe5rQhoe/sYYD42epaaMrv+X9wLLPsmjRB5jJ
	 iVQBHt7Kv1Kv2G17751Clb6kHfhOgl30Pi+oJBm9e+GzyScy5IqJaoBf05j9zV3AZj9Ca
	 Pcy0NyesHtsfbnAVBSfls9V8IyxKD4f60nSD3havhF9N12JVn8NjLPGYrXejV1lukB1Wz
	 l+GbffDLerz1hZDKnccfQ82PQWMbc3afKZLsRssXiqtEWJKlkTDoTPLgklzj4ULeUvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u5OCMPR75c5IG/QhEtTdeVYuQQack+/2l7ASR+m3gq8=;
	b=u4EBPM/25hI9GR/DO1sxaEyt7zxjKns2WiFc0EQr688UsI+lMRz/TIklLL5iCaFYNDVs
	 dWf0D1fhXC4MpMgGdEkaTxiJDF9ODjmvJ9OCrW4dJiLW6qAE/TEefg1o/hyXXOYfsANkJ
	 I43a4nnltQG9N1TJjdBSKPBnMkbAItjpt0p76g1zlCm2vaA7ORZAvG4/Dv3x4JcUE8ttF
	 Wt7XjFZhtcErUtYCSwLhXItkO+m0DGC3pIsIXElBCUnQSMeqJCwX2ahH5C6t1bAnhZNuJ
	 pnedzasF+1J59QDMiTnUDMokFG76lzt06NPNRvbVM/f+8Qu5Fhw13pu+7piA2/bpNFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="XuPLo/e2";
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63BFC606A31D
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 01:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63BFC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XuPLo/e2
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b589050416so1848222c88.0
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 17:40:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797385240; x=1797990040; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u5OCMPR75c5IG/QhEtTdeVYuQQack+/2l7ASR+m3gq8=;
        b=XuPLo/e24AxFDRAvWWdOucW4OE1Sb1g2c46QCo5xLA7jbD4D44fA9K2dwOI3Da3dO/
         3WsgBMIwH6Gd428O0kmDVubH2R8UnMBYe9zOpgiLXu3krOt0IqaMXyWygpbXPo6cigxG
         DEczqL90yLYNY85tvHJM+UCaIpBT5HS0GNERLKxsfC+dN4au8+t7YvaCImKMkcM2RIiu
         RMAuMdyXcLUZilek5CgR5hnhyl8V/1GgN15VwHAw8vOhFZ8zinZJpAm8qrWM2ZO0dvDx
         4EID/11ld/K2aprP8Y6RA+0AmwOuQYkjCs1gueDcvm5wCDIGaZ92ZXWsUGIbojWwxAMw
         QjrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385240; x=1797990040;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u5OCMPR75c5IG/QhEtTdeVYuQQack+/2l7ASR+m3gq8=;
        b=u8yvHnsr9vDrRYdClcDz/3TCbY0aGicE4joTrnIVaLfTLZ0U7IaFs38giqqRjQ/MEP
         kt0aryvqxXacQLdpPoRJhEeRSMgPFa3shZfVByqwpoxtYfh113W291x2RStN72I6GDbg
         i6+/dzwG7ZdXjaJJO09UZH9OcKqP9399P+/JJCzSYmtM47iUcUWM3eFBqhot/58nD+DF
         Dd/YsK8sEHlR3mW7BuGdJgvxM+1katePWAR/UI5pzMhbdCyEE26P1PAfibRon5BTjFr8
         aVHG/RKlMaLuv9YqBq5tGTIP0rVr4nIgA4LRfIE8lPJ6otDqoqzdqEqzAb1OLtbc8ilJ
         U4Mw==
X-Gm-Message-State: AB4q+uGFMEeP0vYrbkLeuOD1X5v8uEpPyAYlbv2YXHFcnB26v6/d6t9V
	c5ldaKl0sovcCNZPYbBxnStlfvTAbcDssvuG/VKE3xeo9ePWOKpVH88aI55RFNio
X-Gm-Gg: AZFdTZe+Mh/BRjzqPWLQicT+camNPU2r/7URe8EM8FgMa6FYWhN0npnFrWn3P2GU1bN
	ETGFheHZbAnhDJLyNdOC8xhnPp7SljuvhTDxfBWxUQo6kSmKvXTFohB53Vo7xZ0L6RSvB6q46LU
	RHqP4Imy/ZT59o5JcgdV5SIXCj/kziJMMRIzgo6/pscY3hWvT4/3vJCCyQ+8SKKzrPQXzv1H3OV
	zkDyrPHs7zfyBlNi2IECPDfu9jKiUHZCjsAGzxubB+UcJuiK+vae/ZhrdVtSIYFGT/mE9Ue1eaH
	xYWUA+JJrJAjXf9KPeXyV5ILve3OgW/M2LMwv3iB3aYBv6wQyWmBWyp8wlL0X1Z9t7jxDuz5pfX
	PqI3ba9X3RtRSivIrjoAD6ddVJ+awL7sUIGdg4FpKoibvfpnqh4i+fSiqpmi85dwAXHq518S+vG
	/Y/oy2nXKTFktpgQ3EvYkHU+O9/LT1Kjy18ZXIITwStDb0YzjbhHaF8qUVum2nYSEClRwaYvzE/
	Zmvi9FEQjNYQJEunEykNQfd2jWykKzcM2DUbPOPBXR2//tQea5t51huduEZ+ai1KJL4nfo7vJgk
	6ta9CkVDzTG5e7zrPqrxUi2JStZFE1Vy18qMNAAEZ8B2zfbyeXLPqdHDdu24nurVZ3FZjMBZSBH
	5bG0t8sM6nA==
X-Received: by 2002:a05:7300:c86:b0:38a:3d57:ac0 with SMTP id 5a478bee46e88-38a57151d86mr724808eec.0.1797385239429;
        Tue, 15 Dec 2026 17:40:39 -0800 (PST)
Received: from cxlqual.. ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1da8sm7978385eec.2.2026.12.15.17.40.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:40:39 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
To: linux-cxl@vger.kernel.org
Cc: Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Li Ming <ming.li@zohomail.com>,
	Gregory Price <gourry@gourry.net>,
	Richard Cheng <icheng@nvidia.com>,
	Ben Cheatham <benjamin.cheatham@amd.com>,
	John Groves <John@Groves.net>,
	Anisa Su <anisa.su@samsung.com>
Subject: [PATCH v2 13/20] cxl/mem: Read the extent list when the DC event log overflows
Date: Wed, 16 Dec 2026 10:36:31 +0900
Message-ID: <20261216014157.17959-14-anisa.su887@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216014157.17959-1-anisa.su887@gmail.com>
References: <20261216014157.17959-1-anisa.su887@gmail.com>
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

From: Anisa Su <anisa.su@samsung.com>

The Dynamic Capacity Event Log can overflow like any other event log,
and the records the device could not log are lost. CXL r4.0 Section
9.13.3 says: "If the Dynamic Capacity Event Log overflows at any point,
the host shall utilize Get Dynamic Capacity Extent List to retrieve the
current list of host accessible DC blocks." Today the overflow is only
traced.

On overflow, read the device's extent list once the log is drained. An
extent the host holds that the device no longer lists was forcibly
released: panic, as for a Forced Capacity Release record.

Signed-off-by: Anisa Su <anisa.su@samsung.com>

---
Changes:
1. New in v2 (Alison Schofield).
---
 drivers/cxl/core/core.h   |  8 +++++++
 drivers/cxl/core/extent.c | 32 +++++++++++++++++++++++++++
 drivers/cxl/core/mbox.c   | 46 ++++++++++++++++++++++++++++++++++++++-
 3 files changed, 85 insertions(+), 1 deletion(-)

diff --git a/drivers/cxl/core/core.h b/drivers/cxl/core/core.h
index f8e3837a0de9..08e1aaa94ffa 100644
--- a/drivers/cxl/core/core.h
+++ b/drivers/cxl/core/core.h
@@ -82,6 +82,8 @@ int cxl_add_extent(struct cxl_memdev_state *mds, struct cxl_extent *extent,
 		   u16 seq_num, bool existing);
 int cxl_resolve_extent(struct cxl_memdev_state *mds, struct cxl_extent *extent,
 		       struct cxl_dc_tag_group **groupp);
+struct cxl_dc_tag_group *cxl_unlisted_group(struct cxl_memdev_state *mds,
+					    struct list_head *listed);
 int cxl_online_tag_group(struct cxl_dc_tag_group *group);
 void cxl_rm_tag_group(struct cxl_dc_tag_group *group);
 #else
@@ -116,6 +118,12 @@ static inline int cxl_resolve_extent(struct cxl_memdev_state *mds,
 	return -ENXIO;
 }
 
+static inline struct cxl_dc_tag_group *
+cxl_unlisted_group(struct cxl_memdev_state *mds, struct list_head *listed)
+{
+	return NULL;
+}
+
 static inline int cxl_online_tag_group(struct cxl_dc_tag_group *group)
 {
 	return 0;
diff --git a/drivers/cxl/core/extent.c b/drivers/cxl/core/extent.c
index da21db7c4936..1a722e3c2d16 100644
--- a/drivers/cxl/core/extent.c
+++ b/drivers/cxl/core/extent.c
@@ -537,6 +537,38 @@ int cxl_resolve_extent(struct cxl_memdev_state *mds, struct cxl_extent *extent,
 	return -ENXIO;
 }
 
+/*
+ * First online group of @mds with an extent missing from @listed, the
+ * device's extent list, or NULL.
+ */
+struct cxl_dc_tag_group *cxl_unlisted_group(struct cxl_memdev_state *mds,
+					    struct list_head *listed)
+{
+	struct cxl_extent_list_node *pos;
+	struct cxl_dc_extent *dc_extent;
+	struct cxl_dc_tag_group *group;
+	unsigned long idx;
+
+	lockdep_assert_held(&cxl_rwsem.region);
+
+	guard(mutex)(&cxl_dc_group_lock);
+	list_for_each_entry(group, &cxl_dc_groups, node) {
+		if (group->cxlr_dax->cxlmd != mds->cxlds.cxlmd)
+			continue;
+		xa_for_each(&group->dc_extents, idx, dc_extent) {
+			struct range *r = &dc_extent->dpa_range;
+
+			list_for_each_entry(pos, listed, list)
+				if (le64_to_cpu(pos->extent.start_dpa) == r->start &&
+				    le64_to_cpu(pos->extent.length) == range_len(r))
+					break;
+			if (list_entry_is_head(pos, listed, list))
+				return group;
+		}
+	}
+	return NULL;
+}
+
 /*
  * Take @dc_extent out of the group, then drop it in whatever state the
  * online got it to: registered, initialized but not added, or never touched.
diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
index 08e741a27aa9..56a891233a35 100644
--- a/drivers/cxl/core/mbox.c
+++ b/drivers/cxl/core/mbox.c
@@ -1894,6 +1894,8 @@ static void cxl_handle_dcd_event_records(struct cxl_memdev_state *mds,
 		dev_err_ratelimited(dev, "dcd event failed: %d\n", rc);
 }
 
+static void cxl_dc_resync(struct cxl_memdev_state *mds);
+
 static void cxl_mem_get_records_log(struct cxl_memdev_state *mds,
 				    enum cxl_event_log_type type)
 {
@@ -1901,6 +1903,7 @@ static void cxl_mem_get_records_log(struct cxl_memdev_state *mds,
 	struct cxl_memdev *cxlmd = mds->cxlds.cxlmd;
 	struct device *dev = mds->cxlds.dev;
 	struct cxl_get_event_payload *payload;
+	bool resync = false;
 	u8 log_type = type;
 	u16 nr_rec;
 
@@ -1937,8 +1940,10 @@ static void cxl_mem_get_records_log(struct cxl_memdev_state *mds,
 				cxl_handle_dcd_event_records(mds, &payload->records[i]);
 		}
 
-		if (payload->flags & CXL_GET_EVENT_FLAG_OVERFLOW)
+		if (payload->flags & CXL_GET_EVENT_FLAG_OVERFLOW) {
 			trace_cxl_overflow(cxlmd, type, payload);
+			resync |= type == CXL_EVENT_TYPE_DCD;
+		}
 
 		rc = cxl_clear_event_record(mds, type, payload);
 		if (rc) {
@@ -1950,6 +1955,8 @@ static void cxl_mem_get_records_log(struct cxl_memdev_state *mds,
 	} while (nr_rec);
 
 	mutex_unlock(&mds->event.log_lock);
+	if (resync)
+		cxl_dc_resync(mds);
 }
 
 /**
@@ -2604,6 +2611,43 @@ int cxl_process_extent_list(struct cxl_dax_region *cxlr_dax)
 	return rc;
 }
 
+/*
+ * Records were lost to a DC event log overflow (CXL r4.0 9.13.3).  A lost
+ * add is still pending on the device and a lost release is still listed, so
+ * only a forced removal changes what the host may use: capacity the host
+ * holds that the device no longer lists.
+ */
+static void cxl_dc_resync(struct cxl_memdev_state *mds)
+{
+	struct range all = { .end = U64_MAX };
+	int retry = CXL_READ_EXTENT_LIST_RETRY;
+	struct device *dev = mds->cxlds.dev;
+	LIST_HEAD(listed);
+	LIST_HEAD(unused);
+	int rc;
+
+	guard(device)(&mds->cxlds.cxlmd->dev);
+	guard(mutex)(&mds->dc_chain.lock);
+
+	/* The lost records may be the rest of an open chain: drop it too */
+	if (!list_empty(&mds->dc_chain.pending_extents) ||
+	    mds->dc_chain.discard)
+		cxl_dc_chain_abort(mds);
+
+	guard(rwsem_read)(&cxl_rwsem.region);
+
+	do {
+		drop_extent_group(&listed);
+		rc = cxl_read_extent_list(mds, &all, &listed, &unused);
+	} while (rc == -EAGAIN && --retry);
+
+	if (rc)
+		dev_err(dev, "DC extent list not read after log overflow: %d\n", rc);
+	else if (cxl_unlisted_group(mds, &listed))
+		panic("%s: DC capacity forcibly released\n", dev_name(dev));
+	drop_extent_group(&listed);
+}
+
 int cxl_get_dirty_count(struct cxl_memdev_state *mds, u32 *count)
 {
 	struct cxl_mailbox *cxl_mbox = &mds->cxlds.cxl_mbox;
-- 
2.43.0

