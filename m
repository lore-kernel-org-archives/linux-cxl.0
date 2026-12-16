Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385227;
	b=HfIoR9Ve6pq6J4NRXEzTPADLlVrmgkwvmy8obuV2cocgitAofQS7GHlsTPfau6cAN15w
	 gO3VALHYjIQN8D1U2x1pcrleDfHXnN+/nC8vhZ46AoPFNjz+XpYmUsNs8yLfgf3d8q3em
	 5Fg/po+AUxmr5HjMm/iiAInjqTieqy7OBLUHphpax6kOeLYBJiCqjM3ujmIAGCexr7JmB
	 WuJh9PT2VdyL0MoBJ/v7jE3Qoq403jCOSx+95b6agvdpbAnXpxtKVLVourzUqT1ML4jjx
	 ees7/wiiYWrTWofxRB4NTbHM1aKBUtnFMOCLhd9aF946TBPnlkOw4S8eZiv6FRAKRUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jPWg+K6ksj2VECSelbLtb47aiPMvSa4AVBofDP48/uw=;
	b=cc5rVHgo9094yL0kgDb019tQuRSzEO8+bnsFveiQlPxnRRp66TDRlrjs0t0m2aM351X/
	 HztpboN27YZX/6h2NgD9CzaNumi7t1oJkkC5LwmlSPAvx+X11XMg85ZGbtRYBrKN0lawr
	 sk9YqwhIcxANKxe/vXU1MDc9QXYQW2N/fM3PL6x7crpJbWNYv5ef2ph6WUGbv61DS1rVl
	 JDebS2nTSlCmJvFeiGuwwYkCbksKKYa6fO955mpHgpoPO2vgFvDFRNzgriz4yPlExH/ib
	 4C/qRA+UGAzU55mzaP1Q1XG2iWihTDfA6Er2PNbPxdXCdv90jRMO2dmcF4SpDHtrIGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CsYuaGVG;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F5E606A322
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 01:40:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72F5E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CsYuaGVG
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38431138772so1879801eec.1
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 17:40:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797385225; x=1797990025; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jPWg+K6ksj2VECSelbLtb47aiPMvSa4AVBofDP48/uw=;
        b=CsYuaGVGvczFwWXZSA0hUQrjypU4rWzVn+LJc8pY8PZ569OsdIvd/stugf4ZOYFzXy
         BedC5+zNKhT5JQPE9csjzapri3z779sxh86bh1ahmI36snv5fAdQyLajivjQziZ5csmM
         jPZMeBhDk7HKrn0q3XHVT9UgXohvowPM2p0V2ZzVzD1PgSfcNW99knEklC+w+mumBCzs
         4+154W2JXUnheutOuSwj8bvUykvPW2cwfGwhNBYVFtThsmFHLQ0sQWtgSRl20gUFpj3g
         IOfLXpWdVPUOLed0XMmslf4X1MdVklhzHb9QW4T/AipaWoU9TfkzOQ0qgheprO0PbNJS
         yP/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385225; x=1797990025;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jPWg+K6ksj2VECSelbLtb47aiPMvSa4AVBofDP48/uw=;
        b=YNt9Z/kw0OLIwLM6A2cDwEtenehjDFkiqIrxGccq0sVs+QJvXMOG2pocVCxAlzLlZ1
         mm6hX2oRCTsRDMWw/cTxMTFYsl7lbO9MzLv/0fVMDRJRlRNbMaj9mxPWRO1yqARtL3FJ
         Og6JRAzuI5d5km6k69Jw/M2Y6f0DeEe+8oYh8OQnMqHFlvzH8nIcutw5gc46WnREtkDs
         pkSJW87LV/jdKinkFzMY18Pu9WzCY96R4Qw4NCy1nHYINjR4mK8gSLIZBvrWwfjAqCqN
         p98H1P22w0VRwPEyFwR8Zb7hxFWl74INYbt7BB9osfoafMj0CQs6dK3CwMJIK+AESfMp
         CXZg==
X-Gm-Message-State: AB4q+uHryWsi0kpAk38ToQo2uaIRLzDUmQOClbvGMOS+hwuYEpoxyB7X
	N+ydYZrmIwRHy/ZA1K2BE18GIq+d6NWgG3e+H9vT5/O6viokwxoBoqSuWI6ZkMxG
X-Gm-Gg: AZFdTZcVFiYsqXRFoMcW8kuFJVAzoXrTORx4tDYlXOzi2v19JhFtTPba3tusSc2lWO8
	fmV3luLfaae1Q3lNF1SH9tJ0MBsBhB6YQJNKGVACK1iX55+NogJ7ggAwL6oF62gz4oPQPfHNFO0
	NvkiuZXaCxN17gecUdWmDtbuigNVdmpBFXcj41PpdyZnYshuenl9lF35rQDTkIXk82r/PbZE3WH
	i7DDq3VcyCIR0NMOzabnvJBEnL2XBHbdBaPE+TUAtMPc6H9hcGrMMNiRfQYB/VoiC5pblhlrZ/V
	UMnBVsa5hNQDjUUb4LKQmZU7iEllk4+2wlTWhhgSjw6lgb3U0hphK27OF5lnGT+eIYknwPeReyf
	m0YbyJNpgSvM0q1015eJ0C66p7jXWTFXI8ZQgSFU0D6uFQ8T7b8rUYBgxjmwpEdneUnEqJuA1Pj
	NEwht2y++larQNjMb9EwZFF9EPDeTZ24RjfY9ghJ7LI14t06Ud6AyJQrvdodfSxvQWiO/cAt2Nz
	xG4RJ6VJGVP5U7hlhSdezI7X6dsmuEZZz5AcpCzZdtHilB9Eq5esU85WEXQphhNYDtdj405eABI
	YLuLPQhRHcq+pFMHqavELIcfNQ6FpiZnzUQjE6HwSCJHWkpJuw++xWDciJ1PPDdBjPHBK/mKHFh
	emP5pYt6rb01DsKUiuSCN4lvYHGt52xA=
X-Received: by 2002:a05:7300:a483:b0:382:c1cf:163b with SMTP id 5a478bee46e88-38a5435d4ebmr1601835eec.32.1797385225186;
        Tue, 15 Dec 2026 17:40:25 -0800 (PST)
Received: from cxlqual.. ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1da8sm7978385eec.2.2026.12.15.17.40.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:40:24 -0800 (PST)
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
Subject: [PATCH v2 10/20] cxl/extent: Handle DC Release Capacity events
Date: Wed, 16 Dec 2026 10:36:28 +0900
Message-ID: <20261216014157.17959-11-anisa.su887@gmail.com>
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

Replace the ack-all stub for Release Capacity chains with the real
teardown.

Similar to add capacity events, Release Capacity records arrive as a
More-chain and are staged in mds->dc_chain until the chain closes.

A tag group is one logical allocation, so a well-behaved fabric manager
is expected to release all members of a tag group together. However,
CXL r4.0 Section 8.2.10.9.9.4 permits the host to issue an "unsolicited
release" of extents not corresponding to any event. So as a generous
policy, the kernel releases all members of a tag group upon receiving a
Release Capacity record containing any member of the group.

Extents are matched to what the host owns by DPA range and tag,
through the memdev's groups on the host-wide list of online groups.
A group stays on that list until the path releasing it unlinks it, so
a release that races the region's teardown is excluded by the teardown's
write lock and never acknowledges capacity the host is still returning;
the region pointers the teardown clears first are not consulted. An
extent not matching any host-owned extent is acknowledged for release
so the device knows the host is not using it. An extent that overlaps
owned capacity without matching any host-owned extent by tag and DPA is
left out of the response so the device keeps the capacity for the host
and must retry.

A group is also left out of the response when the region's cached lines
cannot be invalidated. The device may reassign the capacity once it is
acknowledged, so the host keeps the group rather than let it go with
stale lines, and the device may retry.

The check to see if an extent is not in use before it gets released is
added separately.

Everything a chain releases is acknowledged in one Release Dynamic
Capacity command (opcode 4803h), split across several commands chained
with the More flag when the extent list outgrows the mailbox payload.

Based on an original patch by Navneet Singh.

Signed-off-by: Ira Weiny <iweiny@kernel.org>
Co-developed-by: John Groves <John@Groves.net>
Signed-off-by: John Groves <John@Groves.net>
Co-developed-by: Anisa Su <anisa.su@samsung.com>
Signed-off-by: Anisa Su <anisa.su@samsung.com>
Tested-by: Wonjae Lee <wj28.lee@samsung.com>
Tested-by: Junhee Park <jh9934.park@samsung.com>
Tested-by: Heesoo Kim <habil.kim@samsung.com>

---
Changes:
1. cxl_resolve_extent() finds the memdev's groups on the host-wide list
   of online groups instead of walking decoder -> region -> dax region,
   which a concurrent region teardown clears; a release racing that
   teardown no longer acks capacity the teardown is still returning,
   and cxl_rm_pending() holds cxl_rwsem.region alone, no longer the
   DPA lock the decoder lookup needed (Richard Cheng, Sashiko).
2. The 20 s watchdog patch is dropped, so the mention of it is gone; a
   release chain still open when the memdev driver detaches is dropped
   without a response, as before (Anisa).
3. The release functions are renamed for what they do:
   cxl_send_group_release() and cxl_rm_tag_group() in the Add Capacity
   patch (Alison Schofield).
4. A zero-length or wrapped release record is refused and held with a
   warning, instead of being acknowledged to the device as capacity
   the host does not own (Sashiko, Alison Schofield).
5. The Release DC for a chain is allocated before any of its groups
   is torn down, so the host cannot fail the command itself once
   capacity is gone, and a command the device refuses is reported at
   error level: the device still counts that capacity as the host's
   until the FM releases it again or the dax region is re-bound
   (Alison Schofield).
6. The Release Dynamic Capacity payload is kvzalloc()ed, like the Add
   response (Sashiko).
7. The groups a chain names are resolved before any is torn down, and
   a region's cached lines are invalidated once for all of the chain's
   groups there, not once per group; cxl_queue_group_release() and
   cxl_flush_rm_tag_group() are gone (Sashiko).
8. cxl_region_invalidate_memregion() gets a CONFIG_CXL_REGION=n stub:
   mbox.o is built either way and did not compile without one
   (Sashiko).
---
 drivers/cxl/core/core.h   |  15 +++
 drivers/cxl/core/extent.c |  61 +++++++++
 drivers/cxl/core/mbox.c   | 264 +++++++++++++++++++++++++++++++++-----
 3 files changed, 305 insertions(+), 35 deletions(-)

diff --git a/drivers/cxl/core/core.h b/drivers/cxl/core/core.h
index 4a2242449475..973ac622ae51 100644
--- a/drivers/cxl/core/core.h
+++ b/drivers/cxl/core/core.h
@@ -79,10 +79,17 @@ void kill_regions(struct cxl_root_decoder *cxlrd);
 bool cxl_tag_online(const uuid_t *tag);
 int cxl_add_extent(struct cxl_memdev_state *mds, struct cxl_extent *extent,
 		   u16 seq_num);
+int cxl_resolve_extent(struct cxl_memdev_state *mds, struct cxl_extent *extent,
+		       struct cxl_dc_tag_group **groupp);
 int cxl_online_tag_group(struct cxl_dc_tag_group *group);
 void cxl_rm_tag_group(struct cxl_dc_tag_group *group);
 void cxl_dax_region_release_groups(struct cxl_dax_region *cxlr_dax);
 #else
+static inline int cxl_region_invalidate_memregion(struct cxl_region *cxlr)
+{
+	return 0;
+}
+
 static inline u64 cxl_dpa_to_hpa(struct cxl_region *cxlr,
 				 const struct cxl_memdev *cxlmd, u64 dpa)
 {
@@ -100,6 +107,14 @@ static inline int cxl_add_extent(struct cxl_memdev_state *mds,
 	return -ENXIO;
 }
 
+static inline int cxl_resolve_extent(struct cxl_memdev_state *mds,
+				     struct cxl_extent *extent,
+				     struct cxl_dc_tag_group **groupp)
+{
+	*groupp = NULL;
+	return -ENXIO;
+}
+
 static inline int cxl_online_tag_group(struct cxl_dc_tag_group *group)
 {
 	return 0;
diff --git a/drivers/cxl/core/extent.c b/drivers/cxl/core/extent.c
index abee9fdb229f..a9be1586922a 100644
--- a/drivers/cxl/core/extent.c
+++ b/drivers/cxl/core/extent.c
@@ -463,6 +463,67 @@ int cxl_add_extent(struct cxl_memdev_state *mds, struct cxl_extent *extent,
 	return tag_group_insert_extent(mds, cxlr_dax, dc_extent);
 }
 
+/**
+ * cxl_resolve_extent() - locate the tag group a released extent belongs to
+ * @mds: memdev state
+ * @extent: extent from a DC Release-Capacity record
+ * @groupp: returns the matching tag group
+ *
+ * Pure lookup, no side effects.  A record names the dc_extent that contains
+ * its range: the host cannot split an extent.  The memdev's groups are found
+ * on the host-wide list, so a group stays resolvable while its region is
+ * torn down; the caller holds cxl_rwsem.region for read, which excludes
+ * that teardown, so the group outlives the lookup.
+ *
+ * Return: 0 when @extent matches an extent the host owns.  -ENXIO when the
+ * extent overlaps nothing the host owns, so the release can simply be
+ * acknowledged.  -EINVAL when it is malformed (zero length or wrapped), or
+ * overlaps owned capacity without matching any single host-owned extent: it
+ * straddles multiple extents, or the tag doesn't match.
+ */
+int cxl_resolve_extent(struct cxl_memdev_state *mds, struct cxl_extent *extent,
+		       struct cxl_dc_tag_group **groupp)
+{
+	u64 start_dpa = le64_to_cpu(extent->start_dpa);
+	u64 length = le64_to_cpu(extent->length);
+	struct cxl_memdev *cxlmd = mds->cxlds.cxlmd;
+	struct cxl_dc_tag_group *group;
+	struct cxl_dc_extent *dc_extent;
+	struct range dpa_range;
+	unsigned long idx;
+	uuid_t tag;
+
+	lockdep_assert_held(&cxl_rwsem.region);
+
+	*groupp = NULL;
+
+	dpa_range = (struct range) {
+		.start = start_dpa,
+		.end = start_dpa + length - 1,
+	};
+	/* A zero-length or wrapped range would pass range_contains() */
+	if (!length || dpa_range.end < dpa_range.start)
+		return -EINVAL;
+	import_uuid(&tag, extent->uuid);
+
+	guard(mutex)(&cxl_dc_group_lock);
+	list_for_each_entry(group, &cxl_dc_groups, node) {
+		if (group->cxlr_dax->cxlmd != cxlmd)
+			continue;
+		xa_for_each(&group->dc_extents, idx, dc_extent) {
+			if (!range_overlaps(&dc_extent->dpa_range, &dpa_range))
+				continue;
+			if (!range_contains(&dc_extent->dpa_range, &dpa_range))
+				return -EINVAL;
+			if (!uuid_equal(&group->uuid, &tag))
+				return -EINVAL;
+			*groupp = group;
+			return 0;
+		}
+	}
+	return -ENXIO;
+}
+
 /*
  * Take @dc_extent out of the group, then drop it in whatever state the
  * online got it to: registered, initialized but not added, or never touched.
diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
index 1687bfe5aa2b..f6a452f9c8b5 100644
--- a/drivers/cxl/core/mbox.c
+++ b/drivers/cxl/core/mbox.c
@@ -1119,54 +1119,50 @@ static int send_one_response(struct cxl_mailbox *cxl_mbox,
 	return cxl_internal_send_cmd(cxl_mbox, &mbox_cmd);
 }
 
-static int cxl_send_dc_response(struct cxl_memdev_state *mds, int opcode,
-				struct list_head *extent_list)
+/*
+ * Size a response for @cnt extents: capped by the mailbox payload, and room
+ * for at least one so that a buffer sized ahead of time can always chain.
+ */
+static size_t dc_response_size(struct cxl_mailbox *cxl_mbox, int cnt,
+			       u32 *max_extents)
+{
+	size_t pl_size;
+
+	cnt = max(cnt, 1);
+	pl_size = struct_size_t(struct cxl_mbox_dc_response, extent_list, cnt);
+	if (pl_size > cxl_mbox->payload_size) {
+		cnt = (cxl_mbox->payload_size -
+		       sizeof(struct cxl_mbox_dc_response)) /
+		      sizeof(struct updated_extent_list);
+		pl_size = struct_size_t(struct cxl_mbox_dc_response,
+					extent_list, cnt);
+	}
+	*max_extents = cnt;
+	return pl_size;
+}
+
+/* Send @extent_list as @opcode from @response, which holds @max_extents */
+static int send_dc_response(struct cxl_mailbox *cxl_mbox, int opcode,
+			    struct list_head *extent_list,
+			    struct cxl_mbox_dc_response *response,
+			    u32 max_extents)
 {
-	struct cxl_mailbox *cxl_mbox = &mds->cxlds.cxl_mbox;
 	int cnt = list_count_nodes(extent_list);
-	struct cxl_mbox_dc_response *p;
 	struct cxl_extent_list_node *pos;
 	struct cxl_extent *extent;
-	u32 pl_index;
+	u32 pl_index = 0;
 	int rc;
 
-	size_t pl_size = struct_size(p, extent_list, cnt);
-	u32 max_extents = cnt;
-
 	/* An empty Release DC is invalid (CXL r4.0 Table 8-352): nothing to send */
 	if (!cnt && opcode == CXL_MBOX_OP_RELEASE_DC)
 		return 0;
 
-	/*
-	 * A list larger than the mailbox payload is split across responses
-	 * chained with the More flag.
-	 */
-	if (pl_size > cxl_mbox->payload_size) {
-		max_extents = (cxl_mbox->payload_size - sizeof(*p)) /
-			      sizeof(struct updated_extent_list);
-		pl_size = struct_size(p, extent_list, max_extents);
-	}
-
-	struct cxl_mbox_dc_response *response __free(kvfree) =
-						kvzalloc(pl_size, GFP_KERNEL);
-	if (!response) {
-		struct cxl_mbox_dc_response empty = { };
-
-		/* An empty Release DC is invalid (CXL r4.0 Table 8-352) */
-		if (opcode == CXL_MBOX_OP_RELEASE_DC)
-			return -ENOMEM;
-		/* Refuse all extents rather than stall the device. */
-		rc = send_one_response(cxl_mbox, &empty, opcode, 0, 0);
-		return rc ?: -ENOMEM;
-	}
-
 	/* Set __counted_by to capacity before populating; reset per response. */
 	response->extent_list_size = cpu_to_le32(max_extents);
 
 	if (cnt == 0)
 		return send_one_response(cxl_mbox, response, opcode, 0, 0);
 
-	pl_index = 0;
 	list_for_each_entry(pos, extent_list, list) {
 		extent = &pos->extent;
 		response->extent_list[pl_index].dpa_start = extent->start_dpa;
@@ -1191,6 +1187,38 @@ static int cxl_send_dc_response(struct cxl_memdev_state *mds, int opcode,
 	return send_one_response(cxl_mbox, response, opcode, pl_index, 0);
 }
 
+/* Allocate a response for @extent_list and send it */
+static int cxl_send_dc_response(struct cxl_memdev_state *mds, int opcode,
+				struct list_head *extent_list)
+{
+	struct cxl_mailbox *cxl_mbox = &mds->cxlds.cxl_mbox;
+	int cnt = list_count_nodes(extent_list);
+	u32 max_extents;
+	size_t pl_size;
+	int rc;
+
+	/* An empty Release DC is invalid (CXL r4.0 Table 8-352): nothing to send */
+	if (!cnt && opcode == CXL_MBOX_OP_RELEASE_DC)
+		return 0;
+
+	pl_size = dc_response_size(cxl_mbox, cnt, &max_extents);
+	struct cxl_mbox_dc_response *response __free(kvfree) =
+						kvzalloc(pl_size, GFP_KERNEL);
+	if (!response) {
+		struct cxl_mbox_dc_response empty = { };
+
+		/* An empty Release DC is invalid (CXL r4.0 Table 8-352) */
+		if (opcode == CXL_MBOX_OP_RELEASE_DC)
+			return -ENOMEM;
+		/* Refuse all extents rather than stall the device. */
+		rc = send_one_response(cxl_mbox, &empty, opcode, 0, 0);
+		return rc ?: -ENOMEM;
+	}
+
+	return send_dc_response(cxl_mbox, opcode, extent_list, response,
+				max_extents);
+}
+
 static void delete_extent_node(struct cxl_extent_list_node *node)
 {
 	list_del(&node->list);
@@ -1558,6 +1586,174 @@ static int cxl_add_pending(struct cxl_memdev_state *mds,
 	return 0;
 }
 
+/*
+ * Upper bound on the entries a Release DC for @pending carries: every
+ * untracked extent, and every member of each group an extent names.  A
+ * group named twice counts twice; the mailbox payload caps the size.
+ */
+static int count_release_acks(struct cxl_memdev_state *mds,
+			      struct list_head *pending)
+{
+	struct cxl_extent_list_node *pos;
+	int cnt = 0;
+
+	list_for_each_entry(pos, pending, list) {
+		struct cxl_dc_tag_group *group;
+		struct cxl_dc_extent *dc_extent;
+		unsigned long idx;
+		int rc;
+
+		rc = cxl_resolve_extent(mds, &pos->extent, &group);
+		if (rc == -ENXIO) {
+			cnt++;
+		} else if (!rc) {
+			xa_for_each(&group->dc_extents, idx, dc_extent)
+				cnt++;
+		}
+	}
+
+	return cnt;
+}
+
+/* Whether a group before @groups[i] lies in the same region as it */
+static bool region_invalidated(struct cxl_dc_tag_group **groups,
+			       unsigned int i)
+{
+	struct cxl_region *cxlr = groups[i]->cxlr_dax->cxlr;
+
+	while (i--)
+		if (groups[i] && groups[i]->cxlr_dax->cxlr == cxlr)
+			return true;
+	return false;
+}
+
+/*
+ * Invalidate the cached lines of each region that a group in @groups lies
+ * in, once per region, before the capacity goes back to the device, which
+ * may reassign it.  The groups of a region that cannot be invalidated are
+ * cleared from @groups and stay intact for the device to retry.
+ */
+static void invalidate_group_regions(struct device *dev,
+				     struct cxl_dc_tag_group **groups,
+				     unsigned int n)
+{
+	for (unsigned int i = 0; i < n; i++) {
+		struct cxl_region *cxlr;
+		int rc;
+
+		if (!groups[i] || region_invalidated(groups, i))
+			continue;
+		cxlr = groups[i]->cxlr_dax->cxlr;
+		rc = cxl_region_invalidate_memregion(cxlr);
+		if (!rc)
+			continue;
+		for (unsigned int j = i; j < n; j++) {
+			if (!groups[j] || groups[j]->cxlr_dax->cxlr != cxlr)
+				continue;
+			dev_dbg(dev, "DC release of tag %pUb deferred: %d\n",
+				&groups[j]->uuid, rc);
+			groups[j] = NULL;
+		}
+	}
+}
+
+/*
+ * Process a staged Release chain.
+ *
+ * A tag group is one logical allocation: naming any extent of a group
+ * releases the whole group, and members the chain did not name go back as
+ * an unsolicited release (CXL r4.0 9.13.3).  Each extent is decided on its
+ * own, so a group that refuses teardown, or an extent that overlaps owned
+ * capacity without naming an owned extent, is held for the device to retry
+ * while the rest proceed.  Extents the host is not tracking at all (nothing
+ * owned in range) hold no capacity here and are acknowledged as named.
+ *
+ * The groups the chain names are resolved before any is torn down, so a
+ * region's cached lines are invalidated once for all of its groups here.
+ * Everything released is acknowledged in one Release DC (More-chained when
+ * it outgrows the mailbox payload), allocated before the first teardown:
+ * the groups are gone by then, so only the device can still refuse it.
+ */
+static int cxl_rm_pending(struct cxl_memdev_state *mds)
+{
+	struct list_head *pending = &mds->dc_chain.pending_extents;
+	struct cxl_mailbox *cxl_mbox = &mds->cxlds.cxl_mbox;
+	struct device *dev = mds->cxlds.dev;
+	struct cxl_extent_list_node *pos, *tmp;
+	unsigned int i, ngroups = 0;
+	LIST_HEAD(acks);
+	u32 max_extents;
+	size_t pl_size;
+	int rc;
+
+	/* Excludes a region teardown, which releases its groups under the write lock */
+	guard(rwsem_read)(&cxl_rwsem.region);
+
+	/* Allocated before any teardown: a torn-down group cannot be put back */
+	pl_size = dc_response_size(cxl_mbox, count_release_acks(mds, pending),
+				   &max_extents);
+	struct cxl_mbox_dc_response *response __free(kvfree) =
+						kvzalloc(pl_size, GFP_KERNEL);
+	if (!response)
+		return -ENOMEM;
+
+	/* The distinct groups the chain names: at most one per record */
+	struct cxl_dc_tag_group **groups __free(kfree) =
+		kcalloc(list_count_nodes(pending), sizeof(*groups), GFP_KERNEL);
+	if (!groups)
+		return -ENOMEM;
+
+	list_for_each_entry_safe(pos, tmp, pending, list) {
+		struct cxl_dc_tag_group *group;
+		struct range r;
+
+		rc = cxl_resolve_extent(mds, &pos->extent, &group);
+		if (rc == -ENXIO) {	/* nothing owned in range */
+			list_move_tail(&pos->list, &acks);
+			continue;
+		}
+		if (rc) {
+			r.start = le64_to_cpu(pos->extent.start_dpa);
+			r.end = r.start + le64_to_cpu(pos->extent.length) - 1;
+			dev_warn_ratelimited(dev,
+					     "DC release %pra (%pUb) names no owned extent; holding for retry\n",
+					     &r, pos->extent.uuid);
+			continue;
+		}
+		for (i = 0; i < ngroups; i++)
+			if (groups[i] == group)
+				break;
+		if (i == ngroups)
+			groups[ngroups++] = group;
+	}
+
+	invalidate_group_regions(dev, groups, ngroups);
+
+	/* Members are queued before cxl_rm_tag_group() frees them */
+	for (i = 0; i < ngroups; i++) {
+		if (!groups[i])
+			continue;
+		rc = stage_group_release(groups[i], &acks);
+		if (rc < 0) {
+			dev_dbg(dev, "DC release of tag %pUb deferred: %d\n",
+				&groups[i]->uuid, rc);
+			continue;
+		}
+		cxl_rm_tag_group(groups[i]);
+	}
+
+	rc = send_dc_response(cxl_mbox, CXL_MBOX_OP_RELEASE_DC, &acks, response,
+			      max_extents);
+	if (rc)
+		dev_err(dev,
+			"Failed to release %zu extents (%d); capacity stays assigned to the host\n",
+			list_count_nodes(&acks), rc);
+
+	/* The caller frees @pending; hand the acknowledged entries back */
+	list_splice(&acks, pending);
+	return rc;
+}
+
 static int handle_dcd_chain_event(struct cxl_memdev_state *mds,
 				  struct cxl_event_dcd *event)
 {
@@ -1613,9 +1809,7 @@ static int handle_dcd_chain_event(struct cxl_memdev_state *mds,
 		guard(rwsem_read)(&cxl_rwsem.dpa);
 		rc = cxl_add_pending(mds, &chain->pending_extents);
 	} else {
-		/* Nothing is tracked yet: acknowledge every release */
-		rc = cxl_send_dc_response(mds, CXL_MBOX_OP_RELEASE_DC,
-					  &chain->pending_extents);
+		rc = cxl_rm_pending(mds);
 	}
 	clear_pending_extents(mds);
 	return rc;
-- 
2.43.0

