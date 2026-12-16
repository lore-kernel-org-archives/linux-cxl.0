Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385232;
	b=rEbDc/WpMafDk6uYGAoou7fiuaf6v0zIUFYbIB9FDROTxEgve52NNFmJ3Zq+np1UOLki
	 SkjqpxjqXcGYKa1wrwD0yHrfBldltq/TeHM6My6q5Gy+eBEbN6Tr8LavfA5y6sK5REaAJ
	 5hTBApHiIMMs7p2MFsflHXlOdlofI/ITIAmTfGO8bWpxNPHzDhrRHzewS8s9iX9eTVt8E
	 3Bb3sQwhieVY9uH2/dK7woDs/FTir9QAFTxwcvEe85BMiniyMJMQd1R5dpzhDneKBCdaD
	 1hDkmSKzfNB71fMXTLLMx1iDsF4panw+1NZqTxPh79qJoOtnk+XxBjY6m7Vcre0VynA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ysl9Clwf6m7wDy95EZB2cfmqbUUDWYI45QPwMuosBYM=;
	b=ZcFk6j5CO1SsExu/nICyWn87fTi5HXOzeO3duaFfp/xlSXfQ0cnBO/LvCHsf2d3gfCLm
	 lXCmS78BnRZxjg2JK8d6J3V47/MxWmuqwvt9qXDzGpY0dMUNkUUvOBcY9BLy878IVHYJ3
	 pzMkuHPDizYTNZ2D1uUlotCsp49P6tY3eXQ+mn5sJtHh6dzExAAeDZhpdSFXoxYz3iiir
	 pmGkx7t5wulagPuoRZndd+8Z8K4Hjf7zf2kJVV8A83BXOa5BqUkYWSmioIythJlRO3UU1
	 bKdAwX0pfL8pRbz5tgk0lwzW9JXD2HtXy51RkLtKdvOy8CXLuR8/DVZY7bO4zs6OCMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u0s0ECVc;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B29606A31D
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 01:40:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1B29606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u0s0ECVc
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1a3c08d6928so2197741c88.0
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 17:40:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797385231; x=1797990031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ysl9Clwf6m7wDy95EZB2cfmqbUUDWYI45QPwMuosBYM=;
        b=u0s0ECVcnwtWcZaso/Qd+XH/qLP1Qihr/gS2Fi1pRtn42f7GsuCWR8F/T+Kxq8UiYl
         JQcD4milFz6nhHgSNp2GRs4W9VEomuSjlXBfd4oZ0Chuy0bsC+hVlm1qOjHePwLTK/ny
         F5gkdTrvFB0g/Zax3XLbjXwmklviWAh/8dxjKngwdg8Juq13ogOzq9XAIMIDnX66oXa+
         jBXGUKz7L+m1IIIIgvpFJ6S1PvTLrg8AJdx5AYh3DNtNCeJCagL6PqCvBjCG1ALs6dq6
         hndO5ZH9BNu7SXaJy3JF8nbejmXXVYyeNl3qFCC3/KNPlaALbbla7HvLJfGZxcAJOb66
         pAlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385231; x=1797990031;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ysl9Clwf6m7wDy95EZB2cfmqbUUDWYI45QPwMuosBYM=;
        b=M7VRMCET5HWKXkXbU5Qtb+P1AenvyuN8zeMlde7mSrFPwPJR23gStn+upi7uG66XEy
         rwAWw55XSl4Kxcwa42UnMVPF0HbjqvIw92vOH3aydxax1yo060fz8SmlsMXsIfkPYYat
         izlxVaniup9yOrDlibzL0W01aH/eb2ByXwQVOPmu+bkilJT+MnMuuUHxfK4X5K3l17IX
         WP1TEiwzbVlgRfeiPq26K6Y1InK2of3V8R9Lh/veMMaFb2tTSgZNfxMrDQ3jPQIu3yyg
         usc4meC1qlAyth0VVqK/aWgaJTTCZ5YALDX7WWs2zsKsdlvV0uk6+ur2epa88chy3pv6
         A+oQ==
X-Gm-Message-State: AB4q+uHTfGnsdIiCQ0OQKKczdH/UpE/JVhu8OCoFszq/1yBrHpzJCIRA
	aw7hj/8Bfv/pR84LGGreUzPEOWqV9l7pN5R8K0DLMT1uBN1GOop6Zze8oMiZpTUh
X-Gm-Gg: AZFdTZdpmVdaxzBvu/6pck58h82IEA7bkib01AMrjFdD3bJVdPs/vqKnuLBqyqMmzl5
	PWSjxDr0SExuzRdHdd78b5xJvIZ95frbXxXBOIViKE4gEbBX6ipcRzCAY3rLkPx8OU+jkFE8zu+
	+gGZrQWMcWLCnnbWblyr0fraw9im1wsTFa7/xCLdoTu1suLGd3eCmLjRRCo1OOPoeDvrBnGdnVQ
	GHlAt2SS6HCTmLOurZih0hcw3ZFGnAjuEqM7bzQiFd27/pSfbVraQNSPC2yvMG7Gupw9l0eoJ2g
	A2KW/RPCvpZ+GUZJR//I7L/VNVHmydIvnJkBucRvD+ycbwxMx0q1zdMvl9T/pVBxX1RnZdjamGd
	Th3Kky1PL8es0UmBZlYXf8pau96tGegffW7KY5ezy1zMZaDcqRMKJ1dgP8Y+bgtFGMdwlqcag+U
	RZ5Kdmp19VqZQSsNawrWZq3qtr96oh4aqphYXB8yIE2+ayiIaKf92tMgkKdijW6nfB0BSKnfg4a
	MUQ/euREsABPHcLa9hEX6fbgjiaJZY+m8r4Gv4q2mFEZMXBScPKK+J3OyW5Jf7ie+hKoHJAI+5o
	Iur/U9d8dmaluaN5V1ssNBPf5YZTONcI04oGhd+ngq2sVbbQEiryGTuy48Ecs0X9DPqoX2sL3YH
	j33hRfH07
X-Received: by 2002:a05:7300:5b95:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38a53f8f604mr1755648eec.5.1797385230615;
        Tue, 15 Dec 2026 17:40:30 -0800 (PST)
Received: from cxlqual.. ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1da8sm7978385eec.2.2026.12.15.17.40.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:40:30 -0800 (PST)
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
	Ira Weiny <iweiny@kernel.org>,
	Anisa Su <anisa.su@samsung.com>,
	Wonjae Lee <wj28.lee@samsung.com>,
	Junhee Park <jh9934.park@samsung.com>,
	Heesoo Kim <habil.kim@samsung.com>
Subject: [PATCH v2 11/20] cxl/region: Read existing extents on cxl_dax region probe
Date: Wed, 16 Dec 2026 10:36:29 +0900
Message-ID: <20261216014157.17959-12-anisa.su887@gmail.com>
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

From: Ira Weiny <iweiny@kernel.org>

Dynamic capacity device extents may be left in an accepted state on a
device due to an unexpected host crash. In this case it is expected
that a new region on top of a DC partition can read those extents and
surface them for continued use.

The dax_region device probes asynchronously, so the extent list is read
from the cxl_dax_region probe, on every bind of the dax driver, instead
of at region creation.

CXL r4.0 Section 8.2.10.9.9.2 specifies the mailbox call Get Dynamic
Capacity Extent List for this purpose. The call returns all the extents
for all dynamic capacity partitions. A region recovers the extents
inside its decoder's DPA range; the rest belong to other regions, or to
partitions Linux does not map, and are left alone. A tag group is
recovered whole or not at all. One with extents on both sides of the
range spans two regions, which Linux refuses by choice at add time, so
it is released back to the device whole, as is an extent that only
partly overlaps the range. If the fabric manager is
adding extents to any DCD partition, the extent list may change; the
generation number changing between queries is detected and the read is
retried.

The same asynchrony means the region can detach its decoder before the
probe runs, and the scan needs that decoder throughout: its DPA range
selects from the extent list, and every recovered extent is resolved
through it back to the region. So the scan uses the decoder the
cxl_dax_region recorded at allocation, which it holds a reference on,
and holds the region lock for read from before the list is read until
the groups are online. A scan whose decoder has already left the
region recovers nothing, and no detach, and so no attach of that
decoder to another region, can happen while the scan runs.
cxl_trigger_poison_list() holds the same locks across its list read.
The memdev's removal waits only for an attached decoder, so the scan
also holds cxl_memdev_rwsem, and recovers nothing if the memdev's
driver state is already gone.

A host that cannot invalidate CPU caches could never give capacity back
to the device, so the probe of a dynamic capacity region fails there
before anything is recovered.

New add events for a region are refused until that region's pre-existing
extents have been read, so a tag already in use is never registered twice.
Unbinding the dax driver returns every extent to the device.

Recovered extents are already accepted on the device, so no Add
response follows the scan. cxl_add_extent() and cxl_add_pending()
take an 'existing' flag for this, and a recovered group that fails
validation or online is released back to the device with Release DC
instead of being left out of a response. A recovered group that
repeats a tag or a range the host already holds is dropped instead,
with an error: a Release DC for it would name capacity in use, and
the fabric manager has to sort it out.

Based on an original patch by Navneet Singh.

Signed-off-by: Ira Weiny <iweiny@kernel.org>
Co-developed-by: Anisa Su <anisa.su@samsung.com>
Signed-off-by: Anisa Su <anisa.su@samsung.com>
Tested-by: Wonjae Lee <wj28.lee@samsung.com>
Tested-by: Junhee Park <jh9934.park@samsung.com>
Tested-by: Heesoo Kim <habil.kim@samsung.com>

---
Changes:
1. Recovered groups online through the same post-response path as
   fresh ones, so a recovered group that fails to online is released by
   cxl_online_group() rather than a path of its own (follows the
   response-before-online change, Richard Cheng, Sashiko).
2. One devres action, registered after the dax_region, returns the
   region's groups on unbind in place of one action per onlined group;
   the decoder reference moved into the Add Capacity commit, which also
   takes one on the memdev (follows the single-list rework, Richard
   Cheng).
3. The chain mutex is introduced here, where the existing-extent scan
   becomes the second user of mds->dc_chain; it came with the dropped
   20 s watchdog patch before (Anisa).
4. The scan holds the region and DPA locks from before the list read
   through the online, and recovers nothing if its decoder has left the
   region; a decoder attached to another region mid-scan had its extents
   recovered there (Alison Schofield, Sashiko).
5. A tag group is recovered whole or released whole. The per-extent
   range filter recovered part of a group that straddled the decoder's
   range, and left an extent that partly overlapped it accepted on the
   device and untracked (Alison Schofield, Sashiko).
6. A failed release of recovered extents is reported at error level,
   like any other failed Release DC, not as a debug message (Alison
   Schofield, Richard Cheng).
7. A dynamic capacity region does not probe on a host that cannot
   invalidate CPU caches (after Alison Schofield's question on the
   invalidation policy).
8. extents_scanned is set while the scan still holds its locks; an Add
   chain that had waited for the scan could otherwise be refused after
   the scan had finished (Sashiko).
9. The scan holds cxl_memdev_rwsem and recovers nothing if the memdev's
   driver state is already gone: an admin's detach clears the decoder's
   region without waiting for the probe, and the memdev's removal waits
   only for an attached decoder, so the memdev can be deleted mid-scan
   (Sashiko).
10. The dax region probe says why it refuses a host without cache
    invalidation support; the failure used to be logged at debug level
    only, by the driver core (Sashiko).
11. A recovered group that repeats a tag or a range the host already
    holds is dropped with an error instead of being released back: the
    Release DC would name capacity in use (Sashiko).
---
 drivers/cxl/core/core.h       |   7 +-
 drivers/cxl/core/extent.c     |  22 ++-
 drivers/cxl/core/mbox.c       | 269 ++++++++++++++++++++++++++++++++--
 drivers/cxl/core/region_dax.c |  40 +++++
 drivers/cxl/cxl.h             |  22 +++
 drivers/cxl/cxlmem.h          |  24 +++
 drivers/dax/cxl.c             |  38 ++++-
 7 files changed, 403 insertions(+), 19 deletions(-)

diff --git a/drivers/cxl/core/core.h b/drivers/cxl/core/core.h
index 973ac622ae51..f8e3837a0de9 100644
--- a/drivers/cxl/core/core.h
+++ b/drivers/cxl/core/core.h
@@ -36,6 +36,7 @@ static inline bool cxled_dcd_enabled(struct cxl_endpoint_decoder *cxled)
 }
 
 const char *cxl_dc_mode_name(bool shareable, bool read_only);
+int cxl_process_extent_list(struct cxl_dax_region *cxlr_dax);
 
 #ifdef CONFIG_CXL_REGION
 
@@ -78,12 +79,11 @@ void kill_regions(struct cxl_root_decoder *cxlrd);
 
 bool cxl_tag_online(const uuid_t *tag);
 int cxl_add_extent(struct cxl_memdev_state *mds, struct cxl_extent *extent,
-		   u16 seq_num);
+		   u16 seq_num, bool existing);
 int cxl_resolve_extent(struct cxl_memdev_state *mds, struct cxl_extent *extent,
 		       struct cxl_dc_tag_group **groupp);
 int cxl_online_tag_group(struct cxl_dc_tag_group *group);
 void cxl_rm_tag_group(struct cxl_dc_tag_group *group);
-void cxl_dax_region_release_groups(struct cxl_dax_region *cxlr_dax);
 #else
 static inline int cxl_region_invalidate_memregion(struct cxl_region *cxlr)
 {
@@ -102,7 +102,8 @@ static inline bool cxl_tag_online(const uuid_t *tag)
 }
 
 static inline int cxl_add_extent(struct cxl_memdev_state *mds,
-				 struct cxl_extent *extent, u16 seq_num)
+				 struct cxl_extent *extent, u16 seq_num,
+				 bool existing)
 {
 	return -ENXIO;
 }
diff --git a/drivers/cxl/core/extent.c b/drivers/cxl/core/extent.c
index a9be1586922a..da21db7c4936 100644
--- a/drivers/cxl/core/extent.c
+++ b/drivers/cxl/core/extent.c
@@ -177,7 +177,7 @@ static int cxl_validate_extent(struct cxl_memdev_state *mds,
 			       struct cxl_extent *extent, u16 seq_num,
 			       struct cxl_endpoint_decoder **out_cxled,
 			       struct cxl_dax_region **out_cxlr_dax,
-			       struct range *out_ext_range)
+			       struct range *out_ext_range, bool existing)
 {
 	u64 start_dpa = le64_to_cpu(extent->start_dpa);
 	u64 length = le64_to_cpu(extent->length);
@@ -204,6 +204,17 @@ static int cxl_validate_extent(struct cxl_memdev_state *mds,
 	if (!cxlr || !cxlr->cxlr_dax || cxlr->mode != CXL_PARTMODE_DYNAMIC_RAM)
 		return -ENXIO;
 
+	/*
+	 * New adds wait for a bound dax driver that has read the device's
+	 * pre-existing extents, so a tag already in use is never added twice.
+	 */
+	if (!existing && !smp_load_acquire(&cxlr->cxlr_dax->extents_scanned)) {
+		dev_warn_ratelimited(dev,
+				     "DC extent DPA %pra: dax driver not ready, refusing\n",
+				     &ext_range);
+		return -EBUSY;
+	}
+
 	ed_range = (struct range) {
 		.start = cxled->dpa_res->start,
 		.end = cxled->dpa_res->end,
@@ -295,6 +306,8 @@ cxlr_dax_classify_extent(struct cxl_memdev_state *mds,
 	enum cxl_extent_class class;
 	struct cxl_dc_tag_group *group;
 
+	lockdep_assert_held(&chain->lock);
+
 	if (chain->group) {
 		class = tag_group_classify_extent(chain->group, ext_range);
 		if (class != CXL_EXT_NEW)
@@ -419,7 +432,7 @@ static int tag_group_insert_extent(struct cxl_memdev_state *mds,
  * Returns 0 for a successfully added extent and <0 on error.
  */
 int cxl_add_extent(struct cxl_memdev_state *mds, struct cxl_extent *extent,
-		   u16 seq_num)
+		   u16 seq_num, bool existing)
 {
 	struct cxl_endpoint_decoder *cxled;
 	struct cxl_dax_region *cxlr_dax;
@@ -432,7 +445,7 @@ int cxl_add_extent(struct cxl_memdev_state *mds, struct cxl_extent *extent,
 	lockdep_assert_held(&cxl_rwsem.dpa);
 
 	rc = cxl_validate_extent(mds, extent, seq_num, &cxled, &cxlr_dax,
-				 &ext_range);
+				 &ext_range, existing);
 	if (rc)
 		return rc;
 
@@ -447,7 +460,7 @@ int cxl_add_extent(struct cxl_memdev_state *mds, struct cxl_extent *extent,
 				     &ext_range);
 		return -EEXIST;
 	case CXL_EXT_OVERLAP:
-		return -ENXIO;
+		return -EEXIST;
 	case CXL_EXT_NEW:
 		break;
 	}
@@ -603,6 +616,7 @@ void cxl_dax_region_release_groups(struct cxl_dax_region *cxlr_dax)
 		cxl_rm_tag_group(group);
 	} while ((group = cxlr_dax_first_group(cxlr_dax)));
 }
+EXPORT_SYMBOL_NS_GPL(cxl_dax_region_release_groups, "CXL");
 
 int cxl_online_tag_group(struct cxl_dc_tag_group *group)
 {
diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
index f6a452f9c8b5..07cb04bf4350 100644
--- a/drivers/cxl/core/mbox.c
+++ b/drivers/cxl/core/mbox.c
@@ -1361,6 +1361,7 @@ void cxl_drop_dc_chain(void *_mds)
 {
 	struct cxl_memdev_state *mds = _mds;
 
+	guard(mutex)(&mds->dc_chain.lock);
 	if (!list_empty(&mds->dc_chain.pending_extents) ||
 	    mds->dc_chain.discard)
 		cxl_dc_chain_abort(mds);
@@ -1421,6 +1422,21 @@ static void extract_tag_group(struct list_head *pending,
 	}
 }
 
+/*
+ * Recovered extents are already the host's: a group the host will not keep
+ * goes back to the device rather than leaking there.
+ */
+static void cxl_release_recovered(struct cxl_memdev_state *mds,
+				  const uuid_t *tag, struct list_head *group)
+{
+	int rc = cxl_send_dc_response(mds, CXL_MBOX_OP_RELEASE_DC, group);
+
+	if (rc)
+		dev_err(mds->cxlds.dev,
+			"Tag %pUb: failed to release recovered extents (%d); capacity stays assigned to the host\n",
+			tag, rc);
+}
+
 /*
  * Build a tag @group: assign each extent its dax-side @seq_num and add it
  * via cxl_add_extent(), then queue the resulting tag group on
@@ -1430,7 +1446,7 @@ static void extract_tag_group(struct list_head *pending,
  * with @group untouched for the caller to drop.
  */
 static int cxl_build_tag_group(struct cxl_memdev_state *mds, const uuid_t *tag,
-			       struct list_head *group)
+			       struct list_head *group, bool existing)
 {
 	struct device *dev = mds->cxlds.dev;
 	struct cxl_extent_list_node *pos;
@@ -1460,7 +1476,7 @@ static int cxl_build_tag_group(struct cxl_memdev_state *mds, const uuid_t *tag,
 
 	/* Each extent gets a dense dax-side seq_num, 0..n-1 */
 	list_for_each_entry(pos, group, list) {
-		rc = cxl_add_extent(mds, &pos->extent, group_cnt);
+		rc = cxl_add_extent(mds, &pos->extent, group_cnt, existing);
 		if (rc < 0) {
 			dev_dbg(dev,
 				"Tag %pUb: dropping group, failed to add extent DPA:%#llx LEN:%#llx\n",
@@ -1488,6 +1504,16 @@ static int cxl_build_tag_group(struct cxl_memdev_state *mds, const uuid_t *tag,
 	mds->dc_chain.group = NULL;
 	if (tag_group)
 		cxl_rm_tag_group(tag_group);
+	/* A fresh group is simply left out of the Add response */
+	if (!existing)
+		return rc;
+	/* A Release DC for what the host holds would free capacity in use */
+	if (rc == -EEXIST || rc == -EBUSY)
+		dev_err(dev,
+			"Tag %pUb: recovered group repeats a tag or range the host holds; dropping it\n",
+			tag);
+	else
+		cxl_release_recovered(mds, tag, group);
 	return rc;
 }
 
@@ -1528,13 +1554,16 @@ static void cxl_online_group(struct cxl_memdev_state *mds,
  * that fails to online is released rather than left pending on the device.
  */
 static int cxl_add_pending(struct cxl_memdev_state *mds,
-			   struct list_head *pending)
+			   struct list_head *pending, bool existing)
 {
 	struct cxl_dc_event_chain *chain = &mds->dc_chain;
 	struct cxl_dc_tag_group *group, *tmp;
 	LIST_HEAD(accepted);
 	int rc;
 
+	/* Building a group goes through mds->dc_chain.group */
+	lockdep_assert_held(&mds->dc_chain.lock);
+
 	while (!list_empty(pending)) {
 		struct cxl_extent_list_node *first;
 		LIST_HEAD(group);
@@ -1561,7 +1590,7 @@ static int cxl_add_pending(struct cxl_memdev_state *mds,
 		 */
 		list_sort(NULL, &group, extent_seq_compare);
 
-		cnt = cxl_build_tag_group(mds, &tag, &group);
+		cnt = cxl_build_tag_group(mds, &tag, &group, existing);
 		if (cnt < 0) {
 			drop_extent_group(&group);
 			continue;
@@ -1572,10 +1601,18 @@ static int cxl_add_pending(struct cxl_memdev_state *mds,
 
 	list_splice(&accepted, pending);
 
-	rc = cxl_send_dc_response(mds, CXL_MBOX_OP_ADD_DC_RESPONSE, pending);
-	if (rc) {
-		discard_chain_groups(chain);
-		return rc;
+	/*
+	 * Recovered (already-accepted) extents must not be re-reported in an
+	 * Add-DC-Response: the device rejects a DPA range already added by a
+	 * previous response (CXL r4.0 8.2.10.9.9.3, Invalid Physical Address).
+	 */
+	if (!existing) {
+		rc = cxl_send_dc_response(mds, CXL_MBOX_OP_ADD_DC_RESPONSE,
+					  pending);
+		if (rc) {
+			discard_chain_groups(chain);
+			return rc;
+		}
 	}
 
 	list_for_each_entry_safe(group, tmp, &chain->tag_groups, pending_online) {
@@ -1768,6 +1805,7 @@ static int handle_dcd_chain_event(struct cxl_memdev_state *mds,
 	 * (cxl_drop_dc_chain()).
 	 */
 	guard(device)(&mds->cxlds.cxlmd->dev);
+	guard(mutex)(&chain->lock);
 
 	/* Chained records share one event type (CXL r4.0 Table 8-229) */
 	if (list_empty(&chain->pending_extents) && !chain->discard) {
@@ -1807,7 +1845,8 @@ static int handle_dcd_chain_event(struct cxl_memdev_state *mds,
 		 */
 		guard(rwsem_read)(&cxl_rwsem.region);
 		guard(rwsem_read)(&cxl_rwsem.dpa);
-		rc = cxl_add_pending(mds, &chain->pending_extents);
+		/* Fresh add events: extents are not yet accepted (not existing). */
+		rc = cxl_add_pending(mds, &chain->pending_extents, false);
 	} else {
 		rc = cxl_rm_pending(mds);
 	}
@@ -2350,6 +2389,217 @@ int cxl_dev_dc_identify(struct cxl_mailbox *mbox,
 }
 EXPORT_SYMBOL_NS_GPL(cxl_dev_dc_identify, "CXL");
 
+/*
+ * Stage on @recovered the device's extents inside @dpa_range and the rest
+ * of any tag group that reaches into it; @outside takes the others.
+ * Returns -EAGAIN if the list changes while it is being read.
+ */
+static int cxl_read_extent_list(struct cxl_memdev_state *mds,
+				const struct range *dpa_range,
+				struct list_head *recovered,
+				struct list_head *outside)
+{
+	u32 current_index, total_read, total_expected, initial_gen_num;
+	struct cxl_mailbox *cxl_mbox = &mds->cxlds.cxl_mbox;
+	struct device *dev = mds->cxlds.dev;
+	struct cxl_extent_list_node *pos;
+	struct cxl_mbox_cmd mbox_cmd;
+	u32 max_extent_count;
+	bool first = true;
+	uuid_t tag;
+	int rc;
+
+	struct cxl_mbox_get_extent_out *extents __free(kvfree) =
+				kvmalloc(cxl_mbox->payload_size, GFP_KERNEL);
+	if (!extents)
+		return -ENOMEM;
+
+	total_read = 0;
+	current_index = 0;
+	total_expected = 0;
+	max_extent_count = (cxl_mbox->payload_size - sizeof(*extents)) /
+			    sizeof(struct cxl_extent);
+	do {
+		u32 nr_returned, current_total, current_gen_num;
+		struct cxl_mbox_get_extent_in get_extent;
+
+		get_extent = (struct cxl_mbox_get_extent_in) {
+			.extent_cnt = cpu_to_le32(max_extent_count),
+			.start_extent_index = cpu_to_le32(current_index),
+		};
+
+		mbox_cmd = (struct cxl_mbox_cmd) {
+			.opcode = CXL_MBOX_OP_GET_DC_EXTENT_LIST,
+			.payload_in = &get_extent,
+			.size_in = sizeof(get_extent),
+			.size_out = cxl_mbox->payload_size,
+			.payload_out = extents,
+			.min_out = sizeof(*extents),
+		};
+
+		rc = cxl_internal_send_cmd(cxl_mbox, &mbox_cmd);
+		if (rc < 0)
+			return rc;
+
+		/* Save initial data */
+		if (first) {
+			total_expected = le32_to_cpu(extents->total_extent_count);
+			initial_gen_num = le32_to_cpu(extents->generation_num);
+			first = false;
+		}
+
+		nr_returned = le32_to_cpu(extents->returned_extent_count);
+		if (nr_returned > max_extent_count ||
+		    struct_size(extents, extent, nr_returned) > mbox_cmd.size_out) {
+			dev_err(dev, "Extent list returned %u extents, asked for %u in %zu bytes\n",
+				nr_returned, max_extent_count, mbox_cmd.size_out);
+			return -EIO;
+		}
+		total_read += nr_returned;
+		current_total = le32_to_cpu(extents->total_extent_count);
+		current_gen_num = le32_to_cpu(extents->generation_num);
+
+		dev_dbg(dev, "Got extent list %u-%u of %u generation Num:%u\n",
+			current_index, total_read ? total_read - 1 : 0,
+			current_total, current_gen_num);
+
+		if (current_gen_num != initial_gen_num || total_expected != current_total) {
+			dev_warn(dev, "Extent list change detected; gen %u != %u : cnt %u != %u\n",
+				 current_gen_num, initial_gen_num,
+				 total_expected, current_total);
+			return -EAGAIN;
+		}
+
+		/* No progress with more expected: a buggy device would loop forever. */
+		if (!nr_returned && total_expected > total_read) {
+			dev_warn(dev, "Device returned 0 of %u remaining extents\n",
+				 total_expected - total_read);
+			return -EIO;
+		}
+
+		for (int i = 0; i < nr_returned; i++) {
+			struct cxl_extent *extent = &extents->extent[i];
+			struct range ext_range;
+
+			ext_range.start = le64_to_cpu(extent->start_dpa);
+			ext_range.end = ext_range.start +
+					le64_to_cpu(extent->length) - 1;
+			dev_dbg(dev, "Processing extent %u/%u %pra (%pUb) seq %u\n",
+				current_index + i, total_expected, &ext_range,
+				extent->uuid,
+				le16_to_cpu(extent->shared_extn_seq));
+			/*
+			 * Track extents outside the current decoder's range in
+			 * order to release its tag group as a whole.
+			 */
+			rc = stage_pending_extent(range_overlaps(dpa_range, &ext_range) ?
+						  recovered : outside, extent);
+			if (rc)
+				return rc;
+		}
+
+		current_index += nr_returned;
+	} while (total_expected > total_read);
+
+	/* A tag group is recovered whole or released whole: complete each one */
+	list_for_each_entry(pos, recovered, list) {
+		import_uuid(&tag, pos->extent.uuid);
+		if (!uuid_is_null(&tag))
+			extract_tag_group(outside, &tag, recovered);
+	}
+
+	return 0;
+}
+
+static int __cxl_process_extent_list(struct cxl_dax_region *cxlr_dax)
+{
+	struct cxl_endpoint_decoder *cxled = cxlr_dax->cxled;
+	struct cxl_memdev *cxlmd = cxlr_dax->cxlmd;
+	struct cxl_memdev_state *mds = NULL;
+	struct range dpa_range;
+	LIST_HEAD(recovered);
+	LIST_HEAD(outside);
+	int rc;
+
+	/*
+	 * An admin's detach clears the decoder's region without waiting for
+	 * this probe, and the memdev's removal waits only for an attached
+	 * decoder, so the memdev can go away mid-scan.  Its driver state goes
+	 * with it: hold cxl_memdev_rwsem across the read.
+	 */
+	guard(rwsem_read)(&cxl_memdev_rwsem);
+	if (cxlmd->cxlds)
+		mds = to_cxl_memdev_state(cxlmd->cxlds);
+	if (!mds)
+		return -ENXIO;
+
+	/*
+	 * Building a group goes through mds->dc_chain.group, shared with the
+	 * event path, so hold its lock.  Stage into a private list so an event
+	 * chain the device left open is not consumed as existing extents.
+	 */
+	guard(mutex)(&mds->dc_chain.lock);
+	/* Held from the list read on: the decoder cannot change region mid-scan */
+	guard(rwsem_read)(&cxl_rwsem.region);
+	guard(rwsem_read)(&cxl_rwsem.dpa);
+	if (cxled->cxld.region != cxlr_dax->cxlr || !cxled->dpa_res)
+		return -ENXIO;
+
+	/*
+	 * The list covers every DC partition and region of the device.  This
+	 * region's are the extents in its decoder's DPA range and the rest of
+	 * their tag groups.
+	 */
+	dpa_range = (struct range) {
+		.start = cxled->dpa_res->start,
+		.end = cxled->dpa_res->end,
+	};
+
+	rc = cxl_read_extent_list(mds, &dpa_range, &recovered, &outside);
+	drop_extent_group(&outside);
+
+	/*
+	 * Already accepted on the device: no Add response is sent for existing
+	 * extents, and one that fails validation or online is released back to
+	 * the device rather than dropped.
+	 */
+	if (!rc && !list_empty(&recovered))
+		rc = cxl_add_pending(mds, &recovered, true);
+	drop_extent_group(&recovered);
+	/* Pairs with the acquire in cxl_validate_extent(); adds may proceed */
+	smp_store_release(&cxlr_dax->extents_scanned, !rc);
+
+	return rc;
+}
+
+#define CXL_READ_EXTENT_LIST_RETRY 10
+
+/**
+ * cxl_process_extent_list() - Read existing extents
+ * @cxlr_dax: DAX region whose decoder's extents are read
+ *
+ * Issue the Get Dynamic Capacity Extent List command to the device
+ * and add existing extents if found.
+ *
+ * A retry of 10 is somewhat arbitrary, however, extent changes should be
+ * relatively rare while bringing up a region.  So 10 should be plenty.
+ *
+ * Return: 0 on success, -EAGAIN when the extent list generation changed on
+ * every one of CXL_READ_EXTENT_LIST_RETRY reads, otherwise the mailbox or
+ * extent-add error.
+ */
+int cxl_process_extent_list(struct cxl_dax_region *cxlr_dax)
+{
+	int retry = CXL_READ_EXTENT_LIST_RETRY;
+	int rc;
+
+	do {
+		rc = __cxl_process_extent_list(cxlr_dax);
+	} while (rc == -EAGAIN && --retry);
+
+	return rc;
+}
+
 int cxl_get_dirty_count(struct cxl_memdev_state *mds, u32 *count)
 {
 	struct cxl_mailbox *cxl_mbox = &mds->cxlds.cxl_mbox;
@@ -2541,6 +2791,7 @@ struct cxl_memdev_state *cxl_memdev_state_create(struct device *dev, u64 serial,
 	mutex_init(&mds->event.log_lock);
 	INIT_LIST_HEAD(&mds->dc_chain.pending_extents);
 	INIT_LIST_HEAD(&mds->dc_chain.tag_groups);
+	mutex_init(&mds->dc_chain.lock);
 
 	rc = devm_add_action_or_reset(dev, clear_pending_extents, mds);
 	if (rc)
diff --git a/drivers/cxl/core/region_dax.c b/drivers/cxl/core/region_dax.c
index 8c8cb332e0ae..d823986111f9 100644
--- a/drivers/cxl/core/region_dax.c
+++ b/drivers/cxl/core/region_dax.c
@@ -4,6 +4,7 @@
  * Copyright(c) 2026 Meta Technologies Inc. All rights reserved.
  */
 #include <linux/device.h>
+#include <linux/memregion.h>
 #include <linux/slab.h>
 #include <cxlmem.h>
 #include <cxl.h>
@@ -117,6 +118,7 @@ static void cxlr_dax_unregister(void *_cxlr_dax)
 	cxlr_dax_unpublish(cxlr_dax);
 	/* Unbind first: the DAX devices over the groups go with the driver */
 	device_release_driver(&cxlr_dax->dev);
+	/* No group outlives its dax_region, whether a driver returned them or not */
 	cxl_dax_region_release_groups(cxlr_dax);
 	device_unregister(&cxlr_dax->dev);
 }
@@ -127,6 +129,44 @@ DEFINE_FREE(unpublish_cxl_dax_region, struct cxl_dax_region *,
 		put_device(&_T->dev);
 	})
 
+/*
+ * Runs from cxl_dax_region_probe().  The region's parameters may not be
+ * read here: a concurrent detach clears p->targets[] under cxl_rwsem.region
+ * before it waits for this probe.  The scan uses the decoder and memdev
+ * recorded at allocation instead; cxlr_dax holds references on both.
+ */
+int cxl_region_add_existing_extents(struct cxl_dax_region *cxlr_dax)
+{
+	int rc;
+
+	/* Capacity that cannot be invalidated could never be given back */
+	if (!cpu_cache_has_invalidate_memregion() &&
+	    !IS_ENABLED(CONFIG_CXL_REGION_INVALIDATION_TEST)) {
+		dev_err(&cxlr_dax->dev,
+			"no cache invalidation on this host; refusing dynamic capacity\n");
+		return -ENXIO;
+	}
+
+	rc = cxl_process_extent_list(cxlr_dax);
+	if (rc)
+		dev_err(&cxlr_dax->dev, "Existing extent processing failed %d\n",
+			rc);
+	return rc;
+}
+EXPORT_SYMBOL_NS_GPL(cxl_region_add_existing_extents, "CXL");
+
+/*
+ * Driver unbind returns the held extents to the device (devres), so refuse
+ * new adds until the next probe has read the device's list again.
+ */
+void cxl_region_reset_extent_scan(struct cxl_dax_region *cxlr_dax)
+{
+	/* Adds test the gate under cxl_rwsem.region; none is mid-flight after this */
+	guard(rwsem_write)(&cxl_rwsem.region);
+	cxlr_dax->extents_scanned = false;
+}
+EXPORT_SYMBOL_NS_GPL(cxl_region_reset_extent_scan, "CXL");
+
 int devm_cxl_add_dax_region(struct cxl_region *cxlr)
 {
 	struct device *dev;
diff --git a/drivers/cxl/cxl.h b/drivers/cxl/cxl.h
index 2abba411d959..d4fad19c7fcc 100644
--- a/drivers/cxl/cxl.h
+++ b/drivers/cxl/cxl.h
@@ -613,6 +613,8 @@ struct cxl_dax_region {
 	 */
 	struct cxl_endpoint_decoder *cxled;
 	struct cxl_memdev *cxlmd;
+	/* Set once the probe has read the device's pre-existing extents. */
+	bool extents_scanned;
 };
 
 /**
@@ -1002,6 +1004,9 @@ bool is_cxl_pmem_region(struct device *dev);
 struct cxl_pmem_region *to_cxl_pmem_region(struct device *dev);
 int cxl_add_to_region(struct cxl_endpoint_decoder *cxled);
 struct cxl_dax_region *to_cxl_dax_region(struct device *dev);
+int cxl_region_add_existing_extents(struct cxl_dax_region *cxlr_dax);
+void cxl_region_reset_extent_scan(struct cxl_dax_region *cxlr_dax);
+void cxl_dax_region_release_groups(struct cxl_dax_region *cxlr_dax);
 bool cxl_region_contains_resource(const struct resource *res);
 #else
 static inline bool is_cxl_pmem_region(struct device *dev)
@@ -1020,6 +1025,23 @@ static inline struct cxl_dax_region *to_cxl_dax_region(struct device *dev)
 {
 	return NULL;
 }
+
+static inline int
+cxl_region_add_existing_extents(struct cxl_dax_region *cxlr_dax)
+{
+	return 0;
+}
+
+static inline void
+cxl_region_reset_extent_scan(struct cxl_dax_region *cxlr_dax)
+{
+}
+
+static inline void
+cxl_dax_region_release_groups(struct cxl_dax_region *cxlr_dax)
+{
+}
+
 static inline bool cxl_region_contains_resource(const struct resource *res)
 {
 	return false;
diff --git a/drivers/cxl/cxlmem.h b/drivers/cxl/cxlmem.h
index 352f84ae37d8..e2746367ca80 100644
--- a/drivers/cxl/cxlmem.h
+++ b/drivers/cxl/cxlmem.h
@@ -433,6 +433,8 @@ static inline struct cxl_dev_state *mbox_to_cxlds(struct cxl_mailbox *cxl_mbox)
  *		     closes (More=0)
  * @group: tag group being assembled from an Add Capacity chain
  * @tag_groups: tag groups built from pending_extents
+ * @lock: serialises the chain state between the event path and the
+ *	  existing-extent scan
  * @event_type: DCD event type of the open chain (add or release)
  * @discard: a record failed to stage; refuse the chain when it closes
  *
@@ -448,6 +450,7 @@ struct cxl_dc_event_chain {
 	struct list_head pending_extents;
 	struct cxl_dc_tag_group *group;
 	struct list_head tag_groups;
+	struct mutex lock;	/* chain state: event path vs existing-extent scan */
 	u8 event_type;
 	bool discard;
 };
@@ -583,6 +586,27 @@ struct cxl_mbox_dc_response {
 	} __packed extent_list[] __counted_by_le(extent_list_size);
 } __packed;
 
+/*
+ * Get Dynamic Capacity Extent List; Input Payload
+ * CXL r4.0 section 8.2.10.9.9.2; Table 8-348
+ */
+struct cxl_mbox_get_extent_in {
+	__le32 extent_cnt;
+	__le32 start_extent_index;
+} __packed;
+
+/*
+ * Get Dynamic Capacity Extent List; Output Payload
+ * CXL r4.0 section 8.2.10.9.9.2; Table 8-349
+ */
+struct cxl_mbox_get_extent_out {
+	__le32 returned_extent_count;
+	__le32 total_extent_count;
+	__le32 generation_num;
+	u8 rsvd[4];
+	struct cxl_extent extent[];
+} __packed;
+
 struct cxl_mbox_get_supported_logs {
 	__le16 entries;
 	u8 rsvd[6];
diff --git a/drivers/dax/cxl.c b/drivers/dax/cxl.c
index 43eb18c8a035..ce919113ea1b 100644
--- a/drivers/dax/cxl.c
+++ b/drivers/dax/cxl.c
@@ -6,6 +6,17 @@
 #include "../cxl/cxl.h"
 #include "bus.h"
 
+static void cxl_dax_region_remove(struct device *dev)
+{
+	/* Refuse new adds; devres returns the held extents */
+	cxl_region_reset_extent_scan(to_cxl_dax_region(dev));
+}
+
+static void cxl_dax_region_release_extents(void *cxlr_dax)
+{
+	cxl_dax_region_release_groups(cxlr_dax);
+}
+
 static int cxl_dax_region_probe(struct device *dev)
 {
 	struct cxl_dax_region *cxlr_dax = to_cxl_dax_region(dev);
@@ -15,6 +26,7 @@ static int cxl_dax_region_probe(struct device *dev)
 	struct dev_dax_data data;
 	resource_size_t dev_size;
 	unsigned long flags;
+	int rc;
 
 	if (nid == NUMA_NO_NODE)
 		nid = memory_add_physaddr_to_nid(cxlr_dax->hpa_range.start);
@@ -29,11 +41,23 @@ static int cxl_dax_region_probe(struct device *dev)
 	if (!dax_region)
 		return -ENOMEM;
 
-	if (cxlr->mode == CXL_PARTMODE_DYNAMIC_RAM)
+	if (cxlr->mode == CXL_PARTMODE_DYNAMIC_RAM) {
+		/* Unbind returns the groups after the DAX devices, before dax_region */
+		rc = devm_add_action_or_reset(dev, cxl_dax_region_release_extents,
+					      cxlr_dax);
+		if (rc)
+			goto err_remove;
+
+		/* Recover extents the device still holds for this region */
+		rc = cxl_region_add_existing_extents(cxlr_dax);
+		if (rc)
+			goto err_remove;
+
 		/* Add empty seed dax device */
 		dev_size = 0;
-	else
+	} else {
 		dev_size = range_len(&cxlr_dax->hpa_range);
+	}
 
 	data = (struct dev_dax_data) {
 		.dax_region = dax_region,
@@ -42,12 +66,20 @@ static int cxl_dax_region_probe(struct device *dev)
 		.memmap_on_memory = true,
 	};
 
-	return PTR_ERR_OR_ZERO(devm_create_dev_dax(&data));
+	rc = PTR_ERR_OR_ZERO(devm_create_dev_dax(&data));
+	if (rc)
+		goto err_remove;
+	return 0;
+
+err_remove:
+	cxl_dax_region_remove(dev);
+	return rc;
 }
 
 static struct cxl_driver cxl_dax_region_driver = {
 	.name = "cxl_dax_region",
 	.probe = cxl_dax_region_probe,
+	.remove = cxl_dax_region_remove,
 	.id = CXL_DEVICE_DAX_REGION,
 	.drv = {
 		.suppress_bind_attrs = true,
-- 
2.43.0

