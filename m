Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385200;
	b=VebAINTT5rDFgUB6EgScV7ZDDBo4NJRebjqJsXe4kLGh77E1Ia+DrIMekLvi+fUN1iFx
	 40zcQ/y++j9LrfS7z9kN02tublxOoC/HjgOr/rd4nQk/9SeRZzmhKCJ2kplM6iEnLD3Cx
	 ziGN4i3b26JoEPH/dcxiIOYO5iTRRNCWLrnSbQVVUzGyKMLRDyWIgP4v5rYS/EItiWAeJ
	 1UIDkJjP1Jh/bUA1/5qf7uf4716V5lwJUQ2PebspKAC68MlfpQ+Ex8bCvhbsHoYXn+KGq
	 lANul15pLyKZmisvHOtWeXdxuz5v8X/mBpv5wmxo7xLQgpcz7EK5H0DExXaOwsalJWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=agiYA8xl2WuepouY2nBOcbZK10PyTshtGqdROBuwsEg=;
	b=H+JHu9M1dZwZyCRxVwTEYSbXp9L3jQbP6gzvgUgQzO70YLIwvM/s9xbQIEnaqxBAv0Kw
	 ZAOpRGFRyPYDCjCpDz8+8fU1tfrQnN/NcKtxMRmuAtXunvRcNyDSCscFcWK7EO5DiUm0G
	 xNAphCSgW54isQi8cjxlpBJEYkPpqnjvHLWZKgMBt8FPiIzw4cxuLtNeT0yw2Uivhyg36
	 N5uGfEOJy3WZqbaqcKItUsl37Wm/jEUBDdfKfhG2gJfdRBGiA/OC1aGx9RMItt/8ExfRB
	 NwF40+Oy4gOOOi05R/MqgQvc6IpiLxVcdmzmrI3eKyQc8aWal4cmVhWjB8sdwSqnqLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mzr87/c8";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF9D1606A31D
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 01:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF9D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mzr87/c8
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a43c0b706so2239083eec.0
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 17:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797385199; x=1797989999; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=agiYA8xl2WuepouY2nBOcbZK10PyTshtGqdROBuwsEg=;
        b=mzr87/c86ijzxBkjSXlKETy4Gu8RpTBahbbLfnXshPGiYLBtIhGUG6MPQ/KMUbtzdX
         bd6YpJVsASGxZfBxlTPvt7vJ/8SAKi/DzqDVMqia48G5UYgF09nhZ5AY2WmdZSFHKg2q
         KFZnaTpUUedmGrQPOo8ARu3N9B7ZMx3ZEzvil59ugdA/QnHsVzNV/8kCyvqfHlU3AXrg
         hiDwyj2AmyKn1NoRdLzKZ0x6w8if2xJD9u9cGHhXle+Bxvh3xh2Eq9p/D7fGGJPjeUDA
         ydd+Va0pYtB/CeOLt8wfJ9Zbb9A9rWeBJPyYG4xefgOldtHCF6/5KTqe9ZEdaZIqvDLq
         zboA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385199; x=1797989999;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=agiYA8xl2WuepouY2nBOcbZK10PyTshtGqdROBuwsEg=;
        b=PU9EV24MLAVLyp9EiDYPkX5I/9TTQZRQr1AjQ20CxKO40NAPHkOkVGe/94KKNk8s/S
         uQ3XGXEPQ7wFkkbQMZUr9XA8BdvxvhekehVwlR9UfkTSUE5GAVa0FZQzanVCuiGpKMb6
         V7IN9eJNb3v8z7/O1AKTe7fLM+JQn0vD8+LsEmviIUcoKAZs5MhkMXrZU3kHYbMrEStX
         B3lfWr4pDw9Ih8Cmrxf71+VEb1KRHVIjo5L9UxHgaNHYfwbsfGbc/48NMBd70TGy7Mkq
         ZgwMizaJ+FfmsjHDHQJ4L0TZgJMPwPLcCvEQPD4UZzB7yRRZC3/achyrRdPkKJKB7mlv
         26VQ==
X-Gm-Message-State: AB4q+uHbiG6QMRABxKVjTr/1JGlkQ6Y+Y/euHMTY7jCcmFlK9Xb/exF6
	qD5By53H7xxn6tqmEsMigq0YdwbtdE8TOAr233NOPW/29BMaszxxQ0lgnjvCO5pA
X-Gm-Gg: AZFdTZf+m7WoOMd0Ds4mxfWVCPjwWhr+Pf7+/q8KkSSI3lNJKBfNhhNcoI10DJ5M87X
	T/2Xy7l9LYXseMqD/Y6nv6Hva/vDqb4uOUk8zDXKeJIqy9oiYdN1tnhm43BgYsEohq3ywUmNsws
	A04d5ABZJ47gpGFPdQIQsAzp/6V6CUtj1ev+w+dZ8RoUAIHH3QZvfXFPmfh8ZNifCKoIA5+Sg3+
	M56sjB+D8RZQL6Mgnt4cP6nw/FCFb4B4gG+HqNhLIARCSKxODidjh+al5cK4ALDqEXng16Es3U7
	3QnuQN9HW9xWX1oVxdnvgrn1Q2EpcMBmH8/LPUlKWRD2sfcmhBiUpoYtnnhYxgR//Lossn1kzt9
	x70r0zlBuNe8uWRcNPnQQQQcBUyE79BZdYa2ZdoOAGNtKNuS1fJ4TaimVkdd+nxPrq1+xEfdobh
	QA/x236nseRW+wLigOVbgjq7gv2IkNXHuyDr2zfMGHWokXKJrW3YQxQA1QM4diU9GW0Rxqz4F4s
	GLPCLRPP1pR3gERHw6DkKw9p5efhsdZ5kGpWkdxuTrjjwFVXFb5tphEa1mgiwf+PlEcRnF+043r
	lCnCvllzggXzzmt9sDpU5hdwbSmYYILjjj4v/OOdw/yAdpNnuxIk7ETaq3NHG+SHRfzEWIKbZjH
	z6i0bWBQQ
X-Received: by 2002:a05:7300:7314:b0:361:167c:2364 with SMTP id 5a478bee46e88-38a576036e0mr686252eec.8.1797385198317;
        Tue, 15 Dec 2026 17:39:58 -0800 (PST)
Received: from cxlqual.. ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1da8sm7978385eec.2.2026.12.15.17.39.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:39:57 -0800 (PST)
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
Subject: [PATCH v2 05/20] cxl/extent: Handle DC Add Capacity events
Date: Wed, 16 Dec 2026 10:36:23 +0900
Message-ID: <20261216014157.17959-6-anisa.su887@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Ira Weiny <iweiny@kernel.org>

Replace the refuse-all stub for Add Capacity chains in
handle_dcd_chain_event() with the real add pipeline.

DC Event Records can be grouped together with the 'More' flag, and
extents are held in the pending list until the last record of the
group (More=0) arrives.

Process the pending list, with basic validation of each extent before
it is added to the device model as a child of the cxlr_dax region.

For each tag that appears in the pending list, extract all extents
with that tag to a local list, in arrival order.

Individual extents are checked for the following:
1. The extent's DPA range fully resolves to an endpoint decoder of a
dynamic capacity region.

2. Doesn't overlap or repeat a previously accepted extent; the device
rejects a DPA range reported twice in an Add response (r4.0 Section
8.2.10.9.9.3, Invalid Physical Address).

3. Lands in the same region as the rest of its tag group. The spec
confines a tag group only to one DC partition (r4.0 Section 9.13.3),
and the host may map one partition with several decoders, so a tag's
extents can resolve to two regions. Keeping a group in one region is a
Linux choice: a group backs one DAX device of one dax_region. A group
across two regions is refused whole.

A tag group is one allocation, and for shareable capacity the host
must accept all of it or none (r4.0 Section 8.2.10.9.9.3, otherwise
the device returns Invalid Extent List). So an extent failing any of
these checks drops its whole group.

Upon passing these checks, extents are built into a tag group and
reported accepted in the Add Dynamic Capacity Response. Once the
pending list has been fully processed and the response sent, each
accepted group is "onlined":

cxl_online_tag_group() registers a tagged group as a tag_groupX.Y
device under cxlr_dax->dev and a struct device per dc_extent under it.

An untagged extent is a group of one and its extentX.Y device is
registered directly under cxlr_dax.

The response goes out before any group is onlined, so a group that
fails to online is already the host's and is given back with a
Release DC rather than left pending on the device.

Online groups sit on one host-wide list, cxl_dc_groups, from
cxl_online_tag_group() until cxl_rm_tag_group() drops the group. The
add path checks it for capacity the host already holds and the region's
teardown drains its groups from it. A group is found there by the dax
region it records, and the dax region records the region's single
endpoint decoder (DC regions are not interleaved) and its memdev, so no
lookup depends on a pointer that a concurrent region teardown clears.

When the dax_region goes away, cxlr_dax_unregister() unbinds the dax
driver, which takes the DAX devices over the groups with it, then
invalidates the region's cached lines, returns every group of the
region to the device with a Release DC and removes it. A teardown
cannot be refused, so a failed invalidation is reported and the groups
are returned all the same. The detach that starts a teardown drops the
region lock before the region driver is released, so the dax region
holds its decoder and memdev, as a pmem region holds the memdevs it
maps, and uses the memdev's driver state under cxl_memdev_rwsem; a
memdev already deleted gets no Release DC.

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
1. Send the Add response before onlining the accepted groups; a group
   that fails to online is released with Release DC instead of being
   left pending on the device. A response that fails, or a chain still
   open when the memdev driver unbinds, discards its built groups, which
   the device has not been told are the host's (Richard Cheng, Sashiko).
2. cxl_realize_group() renamed cxl_build_tag_group(); built groups wait
   on mds->dc_chain.tag_groups for the response.
3. Tag group teardown is synchronous: dc_extent_release() only frees,
   the teardown path removes members from the xarrays itself and
   nr_extents is a fixed member count (Sashiko).
4. cxl_send_dc_response() returns -ENOMEM when its payload allocation
   fails and the empty fallback refused the extents the caller accepted,
   instead of reporting the fallback's success (Sashiko).
5. Drop the per-region "untagged" device: untagged extents are direct
   children of the dax_region, so cxl_dax_region carries no DCD-only
   struct device (Anisa).
6. The region lookup reads cxlmd->endpoint, which cxl_mem bind/unbind
   changes under the memdev device lock the chain handler holds since
   the previous patch (Sashiko).
7. tag_group_insert_extent() refuses an extent whose region differs
   from its group's; a tag spanning two decoders of one DC partition
   otherwise joined the first region's group with the second region's
   HPA offset (Sashiko).
8. Online groups are tracked on one host-wide list instead of a
   per-region xarray; the add-side overlap check walks it, the
   extentX.Y id comes from an ida, and the extent devices are plain
   kfree()d since nothing walks them under RCU (Richard Cheng, Sashiko).
9. Region teardown releases the region's groups from
   cxlr_dax_unregister(), after the dax driver unbinds, instead of one
   devres action per group; cxl_rm_tag_group() is the one teardown and
   discard_tag_group() is gone (Richard Cheng).
10. cxl_dax_region records the region's endpoint decoder and the memdev
    behind it, each with a reference, as a pmem region holds the
    memdevs it maps; the decoder reference was taken in the
    existing-extents commit and the release paths reached the memdev
    through each extent. The teardown uses the memdev's driver state
    under cxl_memdev_rwsem with a cxlmd->cxlds check, as the memdev
    ioctls do: the detach that starts it drops cxl_rwsem.region before
    the region driver is released, so the memdev can be deleted by then
    (Sashiko).
11. An extent must resolve to a dynamic capacity region, and a zero
    length, or one that wraps the address space, is refused as an
    invalid length in its own right, here rather than two patches later
    (Alison Schofield).
12. The group is no longer sorted here: the sort by shared_extn_seq
    comes with the sequence rule it serves, and each extent's index is
    its position in the group (Alison Schofield).
13. cxl_core globals carry the cxl_ prefix: cxl_online_tag_group(),
    cxl_rm_tag_group(), cxl_send_group_release(), is_cxl_dc_extent()
    and struct cxl_dc_extent; cxlr_add_extent() is
    tag_group_insert_extent() (Alison Schofield).
14. An aborted chain's empty Add response is sent under the region lock,
    so it cannot land inside a region teardown's Release DC chain
    (after Alison Schofield's question on chained payloads).
15. A duplicate or overlapping extent is also caught when its
    counterpart is earlier in the same chain, not only when it is
    already online (Sashiko, Alison Schofield).
16. A Release DC that fails, after a group could not be onlined or
    at region teardown, is reported at error level, because the device
    goes on counting that capacity as the host's; the host does not
    retry it. The release of a group that fails to online is staged
    before the online is attempted, as a failed online frees the group
    (Richard Cheng).
17. cxl_build_tag_group() refuses a group of more than 65536 extents, the
    most the u16 seq_num can number, instead of wrapping the position
    into the duplicate-seq_num warning (Sashiko).
18. A tag group whose extents resolve to two regions is refused with a
    warning that names both regions, instead of silently (Anisa).
---
 drivers/cxl/core/Makefile     |   2 +-
 drivers/cxl/core/core.h       |  28 ++
 drivers/cxl/core/extent.c     | 538 ++++++++++++++++++++++++++++++++++
 drivers/cxl/core/mbox.c       | 271 ++++++++++++++++-
 drivers/cxl/core/memdev.c     |   2 +-
 drivers/cxl/core/region.c     |   2 +-
 drivers/cxl/core/region_dax.c |  52 +++-
 drivers/cxl/cxl.h             |  87 ++++++
 drivers/cxl/cxlmem.h          |   4 +
 drivers/dax/bus.c             |  13 +
 tools/testing/cxl/Kbuild      |   5 +-
 11 files changed, 992 insertions(+), 12 deletions(-)
 create mode 100644 drivers/cxl/core/extent.c

diff --git a/drivers/cxl/core/Makefile b/drivers/cxl/core/Makefile
index ce7213818d3c..208917ad8aac 100644
--- a/drivers/cxl/core/Makefile
+++ b/drivers/cxl/core/Makefile
@@ -15,7 +15,7 @@ cxl_core-y += hdm.o
 cxl_core-y += pmu.o
 cxl_core-y += cdat.o
 cxl_core-$(CONFIG_TRACING) += trace.o
-cxl_core-$(CONFIG_CXL_REGION) += region.o region_pmem.o region_dax.o
+cxl_core-$(CONFIG_CXL_REGION) += region.o region_pmem.o region_dax.o extent.o
 cxl_core-$(CONFIG_CXL_MCE) += mce.o
 cxl_core-$(CONFIG_CXL_FEATURES) += features.o
 cxl_core-$(CONFIG_CXL_EDAC_MEM_FEATURES) += edac.o
diff --git a/drivers/cxl/core/core.h b/drivers/cxl/core/core.h
index 807c3179a822..52e02dc4f277 100644
--- a/drivers/cxl/core/core.h
+++ b/drivers/cxl/core/core.h
@@ -39,6 +39,8 @@ const char *cxl_dc_mode_name(bool shareable, bool read_only);
 
 #ifdef CONFIG_CXL_REGION
 
+int cxl_region_invalidate_memregion(struct cxl_region *cxlr);
+
 struct cxl_region_context {
 	struct cxl_endpoint_decoder *cxled;
 	struct range hpa_range;
@@ -74,12 +76,31 @@ int devm_cxl_add_dax_region(struct cxl_region *cxlr);
 int devm_cxl_add_pmem_region(struct cxl_region *cxlr);
 void kill_regions(struct cxl_root_decoder *cxlrd);
 
+int cxl_add_extent(struct cxl_memdev_state *mds, struct cxl_extent *extent,
+		   u16 seq_num);
+int cxl_online_tag_group(struct cxl_dc_tag_group *group);
+void cxl_rm_tag_group(struct cxl_dc_tag_group *group);
+void cxl_dax_region_release_groups(struct cxl_dax_region *cxlr_dax);
 #else
 static inline u64 cxl_dpa_to_hpa(struct cxl_region *cxlr,
 				 const struct cxl_memdev *cxlmd, u64 dpa)
 {
 	return ULLONG_MAX;
 }
+
+static inline int cxl_add_extent(struct cxl_memdev_state *mds,
+				 struct cxl_extent *extent, u16 seq_num)
+{
+	return -ENXIO;
+}
+
+static inline int cxl_online_tag_group(struct cxl_dc_tag_group *group)
+{
+	return 0;
+}
+
+static inline void cxl_rm_tag_group(struct cxl_dc_tag_group *group) { }
+
 static inline
 struct cxl_region *cxl_dpa_to_region(const struct cxl_memdev *cxlmd, u64 dpa,
 				     struct cxl_endpoint_decoder **cxled)
@@ -181,6 +202,13 @@ long cxl_pci_get_latency(struct pci_dev *pdev);
 int cxl_pci_get_bandwidth(struct pci_dev *pdev, struct access_coordinate *c);
 int cxl_port_get_switch_dport_bandwidth(struct cxl_port *port,
 					struct access_coordinate *c);
+/*
+ * Serializes cxlmd->cxlds against cxl_memdev_shutdown().  Hold for read to
+ * use a memdev's driver state from outside its driver and the event path.
+ */
+extern struct rw_semaphore cxl_memdev_rwsem;
+void cxl_send_group_release(struct cxl_memdev_state *mds,
+			    struct cxl_dc_tag_group *group);
 
 static inline struct device *port_to_host(struct cxl_port *port)
 {
diff --git a/drivers/cxl/core/extent.c b/drivers/cxl/core/extent.c
new file mode 100644
index 000000000000..ab234e61de45
--- /dev/null
+++ b/drivers/cxl/core/extent.c
@@ -0,0 +1,538 @@
+// SPDX-License-Identifier: GPL-2.0
+/*  Copyright(c) 2024 Intel Corporation. All rights reserved. */
+
+#include <linux/device.h>
+#include <cxl.h>
+
+#include "core.h"
+
+/*
+ * Host-wide list of online tag groups.  An add checks it for capacity the
+ * host already holds and a region's teardown drains its groups from it; a
+ * group is on it from online until cxl_rm_tag_group(), whatever the state of
+ * the region's own pointers.
+ */
+static DEFINE_MUTEX(cxl_dc_group_lock);
+static LIST_HEAD(cxl_dc_groups);
+
+static int register_tag_group(struct cxl_dc_tag_group *group)
+{
+	guard(mutex)(&cxl_dc_group_lock);
+	list_add_tail(&group->node, &cxl_dc_groups);
+	return 0;
+}
+
+static void unregister_tag_group(struct cxl_dc_tag_group *group)
+{
+	guard(mutex)(&cxl_dc_group_lock);
+	list_del_init(&group->node);
+}
+
+/* First online group of @cxlr_dax, or NULL */
+static struct cxl_dc_tag_group *
+cxlr_dax_first_group(struct cxl_dax_region *cxlr_dax)
+{
+	struct cxl_dc_tag_group *group;
+
+	guard(mutex)(&cxl_dc_group_lock);
+	list_for_each_entry(group, &cxl_dc_groups, node)
+		if (group->cxlr_dax == cxlr_dax)
+			return group;
+	return NULL;
+}
+
+static struct cxl_dc_tag_group *to_dc_tag_group(struct device *dev)
+{
+	return container_of(dev, struct cxl_dc_tag_group, dev);
+}
+
+static void dc_tag_group_release(struct device *dev)
+{
+	struct cxl_dc_tag_group *group = to_dc_tag_group(dev);
+
+	xa_destroy(&group->dc_extents);
+	/* Drop the pin taken in alloc_tag_group(). */
+	put_device(&group->cxlr_dax->dev);
+	kfree(group);
+}
+
+static const struct device_type dc_tag_group_type = {
+	.name = "tag_group",
+	.release = dc_tag_group_release,
+};
+
+/* A tagged group is a tag_groupX.Y device, parent of its extents */
+static int dc_tag_group_add(struct cxl_dc_tag_group *group)
+{
+	struct cxl_dax_region *cxlr_dax = group->cxlr_dax;
+	struct device *dev = &group->dev;
+	int id, rc;
+
+	id = ida_alloc(&cxlr_dax->tag_group_ida, GFP_KERNEL);
+	if (id < 0)
+		return id;
+	dev->id = id;
+
+	rc = dev_set_name(dev, "tag_group%d.%d", cxlr_dax->cxlr->id, id);
+	if (!rc)
+		rc = device_add(dev);
+	if (rc)
+		ida_free(&cxlr_dax->tag_group_ida, id);
+	return rc;
+}
+
+/* Called once the group's extents are gone; a no-op for untagged groups */
+static void dc_tag_group_del(struct cxl_dc_tag_group *group)
+{
+	if (!device_is_registered(&group->dev))
+		return;
+	device_del(&group->dev);
+	ida_free(&group->cxlr_dax->tag_group_ida, group->dev.id);
+}
+
+static void dc_extent_release(struct device *dev)
+{
+	struct cxl_dc_extent *dc_extent = to_cxl_dc_extent(dev);
+
+	kfree(dc_extent);
+}
+
+static const struct device_type dc_extent_type = {
+	.name = "extent",
+	.release = dc_extent_release,
+};
+
+bool is_cxl_dc_extent(struct device *dev)
+{
+	return dev->type == &dc_extent_type;
+}
+EXPORT_SYMBOL_NS_GPL(is_cxl_dc_extent, "CXL");
+
+static struct cxl_dc_tag_group *
+alloc_tag_group(struct cxl_dax_region *cxlr_dax, uuid_t *uuid)
+{
+	struct cxl_dc_tag_group *group __free(kfree) = kzalloc_obj(*group);
+	if (!group)
+		return ERR_PTR(-ENOMEM);
+
+	group->cxlr_dax = cxlr_dax;
+	uuid_copy(&group->uuid, uuid);
+	xa_init(&group->dc_extents);
+	INIT_LIST_HEAD(&group->pending_online);
+	INIT_LIST_HEAD(&group->node);
+
+	/*
+	 * Pin cxlr_dax: it is used after cxl_rwsem.region is dropped, so a
+	 * refcount must keep it alive until the group is freed.
+	 */
+	get_device(&cxlr_dax->dev);
+
+	/* Added by cxl_online_tag_group() for a tagged group */
+	device_initialize(&group->dev);
+	device_set_pm_not_required(&group->dev);
+	group->dev.parent = &cxlr_dax->dev;
+	group->dev.type = &dc_tag_group_type;
+
+	return no_free_ptr(group);
+}
+
+/*
+ * Stage 1 of the add pipeline: pure, no allocation.  Resolve the extent
+ * to its region/endpoint decoder and ext_range, and verify the range
+ * fits in the resolved endpoint decoder's DPA resource.
+ *
+ * Caller must hold cxl_rwsem.region and cxl_rwsem.dpa for read:
+ * cxl_dpa_to_region() walks every decoder's dpa_res.
+ * On success, @out_cxled / @out_cxlr_dax / @out_ext_range carry the
+ * resolved handles consumed by the rest of the pipeline.
+ */
+static int cxl_validate_extent(struct cxl_memdev_state *mds,
+			       struct cxl_extent *extent,
+			       struct cxl_endpoint_decoder **out_cxled,
+			       struct cxl_dax_region **out_cxlr_dax,
+			       struct range *out_ext_range)
+{
+	u64 start_dpa = le64_to_cpu(extent->start_dpa);
+	u64 length = le64_to_cpu(extent->length);
+	struct cxl_memdev *cxlmd = mds->cxlds.cxlmd;
+	struct cxl_endpoint_decoder *cxled;
+	struct cxl_region *cxlr;
+	struct range ext_range = (struct range) {
+		.start = start_dpa,
+		.end = start_dpa + length - 1,
+	};
+	struct range ed_range;
+
+	if (!length || start_dpa + length - 1 < start_dpa) {
+		dev_err_ratelimited(mds->cxlds.dev,
+				    "DC extent DPA %#llx length %#llx (%pU): invalid length (firmware bug)\n",
+				    start_dpa, length, extent->uuid);
+		return -EINVAL;
+	}
+
+	cxlr = cxl_dpa_to_region(cxlmd, start_dpa, &cxled);
+	if (!cxlr || !cxlr->cxlr_dax || cxlr->mode != CXL_PARTMODE_DYNAMIC_RAM)
+		return -ENXIO;
+
+	ed_range = (struct range) {
+		.start = cxled->dpa_res->start,
+		.end = cxled->dpa_res->end,
+	};
+	if (!range_contains(&ed_range, &ext_range)) {
+		dev_err_ratelimited(&cxled->cxld.dev,
+				    "DC extent DPA %pra (%pU) is not fully in ED %pra\n",
+				    &ext_range, extent->uuid, &ed_range);
+		return -ENXIO;
+	}
+
+	*out_cxled = cxled;
+	*out_cxlr_dax = cxlr->cxlr_dax;
+	*out_ext_range = ext_range;
+	return 0;
+}
+
+enum cxl_extent_class {
+	CXL_EXT_NEW,
+	CXL_EXT_DUPLICATE,
+	CXL_EXT_OVERLAP,
+};
+
+/* Classify @ext_range against the extents @group holds */
+static enum cxl_extent_class
+tag_group_classify_extent(struct cxl_dc_tag_group *group,
+			  const struct range *ext_range)
+{
+	struct cxl_dc_extent *entry;
+	unsigned long i;
+
+	xa_for_each(&group->dc_extents, i, entry) {
+		if (range_contains(&entry->dpa_range, ext_range))
+			return CXL_EXT_DUPLICATE;
+		if (range_overlaps(&entry->dpa_range, ext_range))
+			return CXL_EXT_OVERLAP;
+	}
+	return CXL_EXT_NEW;
+}
+
+/*
+ * Classify @ext_range against everything the host holds on this cxlr_dax:
+ * the group under construction, the chain's earlier groups awaiting the Add
+ * response, and the online groups.  The device refuses a response naming a
+ * range it already added (CXL r4.0 8.2.10.9.9.3).
+ */
+static enum cxl_extent_class
+cxlr_dax_classify_extent(struct cxl_memdev_state *mds,
+			 struct cxl_dax_region *cxlr_dax,
+			 const struct range *ext_range)
+{
+	struct cxl_dc_event_chain *chain = &mds->dc_chain;
+	enum cxl_extent_class class;
+	struct cxl_dc_tag_group *group;
+
+	if (chain->group) {
+		class = tag_group_classify_extent(chain->group, ext_range);
+		if (class != CXL_EXT_NEW)
+			return class;
+	}
+
+	list_for_each_entry(group, &chain->tag_groups, pending_online) {
+		if (group->cxlr_dax != cxlr_dax)
+			continue;
+		class = tag_group_classify_extent(group, ext_range);
+		if (class != CXL_EXT_NEW)
+			return class;
+	}
+
+	guard(mutex)(&cxl_dc_group_lock);
+	list_for_each_entry(group, &cxl_dc_groups, node) {
+		if (group->cxlr_dax != cxlr_dax)
+			continue;
+		class = tag_group_classify_extent(group, ext_range);
+		if (class != CXL_EXT_NEW)
+			return class;
+	}
+	return CXL_EXT_NEW;
+}
+
+/*
+ * Stage 3: allocate and populate a dc_extent for an already-validated,
+ * already-classified-as-new @ext_range.  Only -ENOMEM can fail here.
+ */
+static struct cxl_dc_extent *
+dc_extent_build(struct cxl_endpoint_decoder *cxled,
+		struct cxl_dax_region *cxlr_dax,
+		struct cxl_extent *extent,
+		const struct range *ext_range, u16 seq_num)
+{
+	resource_size_t dpa_offset = ext_range->start - cxled->dpa_res->start;
+	resource_size_t hpa = cxled->cxld.hpa_range.start + dpa_offset;
+	struct cxl_dc_extent *dc_extent;
+
+	dc_extent = kzalloc_obj(*dc_extent);
+	if (!dc_extent)
+		return ERR_PTR(-ENOMEM);
+
+	dc_extent->dpa_range = *ext_range;
+	dc_extent->hpa_range.start = hpa - cxlr_dax->hpa_range.start;
+	dc_extent->hpa_range.end = dc_extent->hpa_range.start +
+				   range_len(ext_range) - 1;
+	dc_extent->seq_num = seq_num;
+	import_uuid(&dc_extent->uuid, extent->uuid);
+	return dc_extent;
+}
+
+/*
+ * Stage 4: insert @dc_extent into the pending tag group.  All extents in
+ * one More-chain group share a UUID and a region — enforced here as the
+ * group is either being created (first extent) or appended to.  On any
+ * failure the dc_extent is freed.
+ *
+ * Returns 0 on success, <0 on error.
+ */
+static int tag_group_insert_extent(struct cxl_memdev_state *mds,
+				   struct cxl_dax_region *cxlr_dax,
+				   struct cxl_dc_extent *dc_extent)
+{
+	struct cxl_dc_tag_group **group = &mds->dc_chain.group;
+	int rc;
+
+	/*
+	 * A tag group stays in one region, a Linux choice: the spec confines
+	 * a group to one DC partition (r4.0 9.13.3), which several decoders
+	 * may map, but a group backs one DAX device of one dax_region.
+	 */
+	if (*group && !uuid_equal(&(*group)->uuid, &dc_extent->uuid)) {
+		kfree(dc_extent);
+		return -EINVAL;
+	}
+	if (*group && (*group)->cxlr_dax != cxlr_dax) {
+		dev_warn_ratelimited(&cxlr_dax->dev,
+				     "Tag %pUb spans %s and %s; refusing the group\n",
+				     &dc_extent->uuid,
+				     dev_name(&(*group)->cxlr_dax->dev),
+				     dev_name(&cxlr_dax->dev));
+		kfree(dc_extent);
+		return -EINVAL;
+	}
+
+	if (!*group) {
+		dev_dbg(&cxlr_dax->dev, "Alloc new tag group\n");
+		*group = alloc_tag_group(cxlr_dax, &dc_extent->uuid);
+		if (IS_ERR(*group)) {
+			rc = PTR_ERR(*group);
+			*group = NULL;
+			kfree(dc_extent);
+			return rc;
+		}
+	} else {
+		dev_dbg(&cxlr_dax->dev, "Append dc_extent to tag group\n");
+	}
+
+	dc_extent->group = *group;
+
+	/*
+	 * Key by @seq_num so iteration order equals assembly order.  @seq_num
+	 * is a dense 0..n-1 index (see &struct cxl_dc_extent), so a collision
+	 * here signals a cxl-side validation gap.
+	 */
+	rc = xa_insert(&(*group)->dc_extents, dc_extent->seq_num,
+		       dc_extent, GFP_KERNEL);
+	if (rc) {
+		dev_WARN_ONCE(&cxlr_dax->dev, rc == -EBUSY,
+			      "duplicate seq_num %u in tag %pUb\n",
+			      dc_extent->seq_num, &dc_extent->uuid);
+		kfree(dc_extent);
+		return rc;
+	}
+	(*group)->nr_extents++;
+
+	return 0;
+}
+
+/*
+ * Returns 0 for a successfully added extent and <0 on error.
+ */
+int cxl_add_extent(struct cxl_memdev_state *mds, struct cxl_extent *extent,
+		   u16 seq_num)
+{
+	struct cxl_endpoint_decoder *cxled;
+	struct cxl_dax_region *cxlr_dax;
+	struct cxl_dc_extent *dc_extent;
+	struct range ext_range;
+	int rc;
+
+	/* The caller holds both across the whole group, through online */
+	lockdep_assert_held(&cxl_rwsem.region);
+	lockdep_assert_held(&cxl_rwsem.dpa);
+
+	rc = cxl_validate_extent(mds, extent, &cxled, &cxlr_dax, &ext_range);
+	if (rc)
+		return rc;
+
+	switch (cxlr_dax_classify_extent(mds, cxlr_dax, &ext_range)) {
+	case CXL_EXT_DUPLICATE:
+		/*
+		 * Never re-reported: the device rejects a DPA range already
+		 * added by a previous response (CXL r4.0 8.2.10.9.9.3).
+		 */
+		dev_warn_ratelimited(&cxled->cxld.dev,
+				     "Extent %pra already accepted; dropping group\n",
+				     &ext_range);
+		return -EEXIST;
+	case CXL_EXT_OVERLAP:
+		return -ENXIO;
+	case CXL_EXT_NEW:
+		break;
+	}
+
+	dc_extent = dc_extent_build(cxled, cxlr_dax, extent, &ext_range,
+				    seq_num);
+	if (IS_ERR(dc_extent))
+		return PTR_ERR(dc_extent);
+
+	dev_dbg(&cxled->cxld.dev, "Add extent %pra (%pU)\n",
+		&dc_extent->dpa_range, &dc_extent->uuid);
+
+	return tag_group_insert_extent(mds, cxlr_dax, dc_extent);
+}
+
+/*
+ * Take @dc_extent out of the group, then drop it in whatever state the
+ * online got it to: registered, initialized but not added, or never touched.
+ */
+static void dc_extent_destroy(struct cxl_dc_extent *dc_extent)
+{
+	struct cxl_dc_tag_group *group = dc_extent->group;
+	struct device *dev = &dc_extent->dev;
+
+	/* dev->id is 0 until the online allocates one */
+	if (dev->id)
+		ida_free(&group->cxlr_dax->extent_ida, dev->id);
+	xa_erase(&group->dc_extents, dc_extent->seq_num);
+	if (device_is_registered(dev))
+		device_unregister(dev);
+	else if (dev->kobj.state_initialized)
+		put_device(dev);
+	else
+		kfree(dc_extent);
+}
+
+/*
+ * Drop @group without telling the device anything: the caller has already
+ * decided what, if anything, the device is told about this capacity.  Every
+ * member leaves here, synchronously, so exactly one path accounts for the
+ * group and the final put_device() needs no count.  A tagged group's memory
+ * outlives this until its last child device release drops the parent
+ * reference.
+ */
+void cxl_rm_tag_group(struct cxl_dc_tag_group *group)
+{
+	struct cxl_dc_extent *dc_extent;
+	unsigned long index;
+
+	unregister_tag_group(group);
+	xa_for_each(&group->dc_extents, index, dc_extent) {
+		dev_dbg(&dc_extent->dev, "DAX region rm extent HPA %pra\n",
+			&dc_extent->hpa_range);
+		dc_extent_destroy(dc_extent);
+	}
+	dc_tag_group_del(group);
+	put_device(&group->dev);
+}
+
+/*
+ * Give every group of @cxlr_dax back with a Release DC, then remove it.  The
+ * region's cached lines are invalidated first, as the device may reassign
+ * the range; a failed invalidation is reported and the release goes on.
+ *
+ * The memdev may be deleted by now, as the detach that started this teardown
+ * dropped cxl_rwsem.region before releasing the region driver.  The reference
+ * in cxlr_dax keeps struct cxl_memdev; cxl_memdev_rwsem keeps cxlmd->cxlds,
+ * which cxl_memdev_shutdown() clears on deletion.  A deleted device gets no
+ * Release DC.
+ */
+void cxl_dax_region_release_groups(struct cxl_dax_region *cxlr_dax)
+{
+	struct cxl_memdev *cxlmd = cxlr_dax->cxlmd;
+	struct cxl_memdev_state *mds = NULL;
+	struct cxl_dc_tag_group *group;
+
+	/* Lock order: cxl_memdev_rwsem, then cxl_rwsem.region; the scan does the same */
+	guard(rwsem_read)(&cxl_memdev_rwsem);
+	guard(rwsem_write)(&cxl_rwsem.region);
+	group = cxlr_dax_first_group(cxlr_dax);
+	if (!group)
+		return;
+	if (cxlmd->cxlds)
+		mds = to_cxl_memdev_state(cxlmd->cxlds);
+	if (!mds)
+		dev_dbg(&cxlr_dax->dev, "%s gone; dropping its groups unreleased\n",
+			dev_name(&cxlmd->dev));
+	cxl_region_invalidate_memregion(cxlr_dax->cxlr);
+	do {
+		if (mds)
+			cxl_send_group_release(mds, group);
+		cxl_rm_tag_group(group);
+	} while ((group = cxlr_dax_first_group(cxlr_dax)));
+}
+
+int cxl_online_tag_group(struct cxl_dc_tag_group *group)
+{
+	struct cxl_dax_region *cxlr_dax = group->cxlr_dax;
+	struct device *parent = &cxlr_dax->dev;
+	struct cxl_dc_extent *dc_extent;
+	unsigned long index;
+	int rc = 0;
+
+	rc = register_tag_group(group);
+	if (rc)
+		goto unwind;
+
+	/* A tagged group parents its extents; an untagged one sits under the region */
+	if (!uuid_is_null(&group->uuid)) {
+		rc = dc_tag_group_add(group);
+		if (rc)
+			goto unwind;
+		parent = &group->dev;
+	}
+
+	xa_for_each(&group->dc_extents, index, dc_extent) {
+		struct device *dev = &dc_extent->dev;
+		int id;
+
+		device_initialize(dev);
+		device_set_pm_not_required(dev);
+		dev->parent = parent;
+		dev->type = &dc_extent_type;
+
+		/* From 1: the unwind reads 0 as "never allocated" */
+		id = ida_alloc_min(&cxlr_dax->extent_ida, 1, GFP_KERNEL);
+		if (id < 0) {	/* the unwind owns every member, this one too */
+			rc = id;
+			break;
+		}
+		dev->id = id;
+
+		rc = dev_set_name(dev, "extent%d.%d", cxlr_dax->cxlr->id,
+				  dev->id);
+		if (rc)
+			break;
+
+		rc = device_add(dev);
+		if (rc)
+			break;
+
+		dev_dbg(dev, "dc_extent HPA %pra (%pU)\n",
+			&dc_extent->hpa_range, &group->uuid);
+	}
+
+unwind:
+	if (rc) {
+		xa_for_each(&group->dc_extents, index, dc_extent)
+			dc_extent_destroy(dc_extent);
+		dc_tag_group_del(group);
+		unregister_tag_group(group);
+		put_device(&group->dev);
+	}
+	return rc;
+}
diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
index 96d51a22a303..c99a88049151 100644
--- a/drivers/cxl/core/mbox.c
+++ b/drivers/cxl/core/mbox.c
@@ -1155,7 +1155,8 @@ static int cxl_send_dc_response(struct cxl_memdev_state *mds, int opcode,
 		if (opcode == CXL_MBOX_OP_RELEASE_DC)
 			return -ENOMEM;
 		/* Refuse all extents rather than stall the device. */
-		return send_one_response(cxl_mbox, &empty, opcode, 0, 0);
+		rc = send_one_response(cxl_mbox, &empty, opcode, 0, 0);
+		return rc ?: -ENOMEM;
 	}
 
 	/* Set __counted_by to capacity before populating; reset per response. */
@@ -1195,6 +1196,81 @@ static void delete_extent_node(struct cxl_extent_list_node *node)
 	kfree(node);
 }
 
+/* Drop every node in @group, releasing its extent. */
+static void drop_extent_group(struct list_head *group)
+{
+	struct cxl_extent_list_node *pos, *tmp;
+
+	list_for_each_entry_safe(pos, tmp, group, list)
+		delete_extent_node(pos);
+}
+
+/* Queue @r for a Release DC command */
+static int stage_release_ack(struct list_head *acks, const struct range *r)
+{
+	struct cxl_extent_list_node *node = kzalloc_obj(*node);
+
+	if (!node)
+		return -ENOMEM;
+	node->extent.start_dpa = cpu_to_le64(r->start);
+	node->extent.length = cpu_to_le64(range_len(r));
+	list_add_tail(&node->list, acks);
+	return 0;
+}
+
+/*
+ * Queue every member of @group on @acks.  Returns the number queued, or
+ * -ENOMEM with nothing queued.
+ */
+static int stage_group_release(struct cxl_dc_tag_group *group,
+			       struct list_head *acks)
+{
+	struct cxl_dc_extent *dc_extent;
+	LIST_HEAD(members);
+	unsigned long idx;
+	int cnt = 0, rc;
+
+	xa_for_each(&group->dc_extents, idx, dc_extent) {
+		rc = stage_release_ack(&members, &dc_extent->dpa_range);
+		if (rc) {
+			drop_extent_group(&members);
+			return rc;
+		}
+		cnt++;
+	}
+
+	list_splice_tail(&members, acks);
+	return cnt;
+}
+
+/* Give @group's capacity back to the device with a Release DC */
+void cxl_send_group_release(struct cxl_memdev_state *mds,
+			    struct cxl_dc_tag_group *group)
+{
+	LIST_HEAD(acks);
+	int cnt, rc;
+
+	cnt = stage_group_release(group, &acks);
+	rc = cnt < 0 ? cnt :
+	     cxl_send_dc_response(mds, CXL_MBOX_OP_RELEASE_DC, &acks);
+	if (rc)
+		dev_err(mds->cxlds.dev,
+			"Tag %pUb: failed to release (%d); capacity stays assigned to the host\n",
+			&group->uuid, rc);
+	drop_extent_group(&acks);
+}
+
+/* Drop every built group still waiting on @chain->tag_groups */
+static void discard_chain_groups(struct cxl_dc_event_chain *chain)
+{
+	struct cxl_dc_tag_group *group, *tmp;
+
+	list_for_each_entry_safe(group, tmp, &chain->tag_groups, pending_online) {
+		list_del_init(&group->pending_online);
+		cxl_rm_tag_group(group);
+	}
+}
+
 static void clear_pending_extents(void *_mds)
 {
 	struct cxl_memdev_state *mds = _mds;
@@ -1203,6 +1279,8 @@ static void clear_pending_extents(void *_mds)
 	list_for_each_entry_safe(pos, tmp, &mds->dc_chain.pending_extents, list)
 		delete_extent_node(pos);
 	mds->dc_chain.discard = false;
+	discard_chain_groups(&mds->dc_chain);
+	mds->dc_chain.group = NULL;
 }
 
 static const char *cxl_dcd_evt_type_str(u8 type)
@@ -1234,6 +1312,11 @@ static void cxl_dc_chain_abort(struct cxl_memdev_state *mds)
 	struct device *dev = mds->cxlds.dev;
 	LIST_HEAD(none);
 
+	/*
+	 * A region teardown sends its Release DC chain under the write lock
+	 * and not the chain lock: keep this response out of it.
+	 */
+	guard(rwsem_read)(&cxl_rwsem.region);
 	if (chain->event_type == DCD_ADD_CAPACITY &&
 	    cxl_send_dc_response(mds, CXL_MBOX_OP_ADD_DC_RESPONSE, &none))
 		dev_dbg(dev, "Failed to refuse add chain\n");
@@ -1267,12 +1350,179 @@ static int stage_pending_extent(struct list_head *pending,
 	return 0;
 }
 
+/*
+ * Move every pending extent whose tag matches @tag onto @group, preserving
+ * the order they appear in @pending.
+ */
+static void extract_tag_group(struct list_head *pending,
+			      const uuid_t *tag,
+			      struct list_head *group)
+{
+	struct cxl_extent_list_node *pos, *tmp;
+
+	list_for_each_entry_safe(pos, tmp, pending, list) {
+		uuid_t t;
+
+		import_uuid(&t, pos->extent.uuid);
+		if (uuid_equal(&t, tag))
+			list_move_tail(&pos->list, group);
+	}
+}
+
+/*
+ * Build a tag @group: assign each extent its dax-side @seq_num and add it
+ * via cxl_add_extent(), then queue the resulting tag group on
+ * mds->dc_chain.tag_groups to be onlined once the device has the Add
+ * response.  Returns the number of accepted extents (>= 0) with @group left
+ * holding them for the caller to splice, or a negative errno on failure
+ * with @group untouched for the caller to drop.
+ */
+static int cxl_build_tag_group(struct cxl_memdev_state *mds, const uuid_t *tag,
+			       struct list_head *group)
+{
+	struct device *dev = mds->cxlds.dev;
+	struct cxl_extent_list_node *pos;
+	struct cxl_dc_tag_group *tag_group;
+	int group_cnt = 0;
+	int rc;
+
+	lockdep_assert_held(&cxl_rwsem.region);
+	lockdep_assert_held(&cxl_rwsem.dpa);
+
+	/* seq_num is a u16: a longer group cannot be numbered */
+	if (list_count_nodes(group) > U16_MAX + 1) {
+		dev_err(dev, "Tag %pUb: more than %d extents; dropping group\n",
+			tag, U16_MAX + 1);
+		rc = -E2BIG;
+		goto err_discard;
+	}
+
+	/* Each extent gets a dense dax-side seq_num, 0..n-1 */
+	list_for_each_entry(pos, group, list) {
+		rc = cxl_add_extent(mds, &pos->extent, group_cnt);
+		if (rc < 0) {
+			dev_dbg(dev,
+				"Tag %pUb: dropping group, failed to add extent DPA:%#llx LEN:%#llx\n",
+				tag,
+				le64_to_cpu(pos->extent.start_dpa),
+				le64_to_cpu(pos->extent.length));
+			goto err_discard;
+		}
+		group_cnt++;
+	}
+
+	tag_group = mds->dc_chain.group;
+	mds->dc_chain.group = NULL;
+	list_add_tail(&tag_group->pending_online, &mds->dc_chain.tag_groups);
+
+	return group_cnt;
+
+err_discard:
+	/*
+	 * A tag group is one allocation and shareable capacity must be
+	 * accepted all or none (CXL r4.0 8.2.10.9.9.3): unstage what was
+	 * built before the failing extent.
+	 */
+	tag_group = mds->dc_chain.group;
+	mds->dc_chain.group = NULL;
+	if (tag_group)
+		cxl_rm_tag_group(tag_group);
+	return rc;
+}
+
+/*
+ * Online an accepted @group.  The device already counts its extents as the
+ * host's, so a group that fails to online goes back with a Release DC.
+ */
+static void cxl_online_group(struct cxl_memdev_state *mds,
+			     struct cxl_dc_tag_group *group)
+{
+	struct device *dev = mds->cxlds.dev;
+	LIST_HEAD(acks);
+	uuid_t tag;
+	int cnt, rc;
+
+	/* Stage the release first: a failed online frees @group */
+	uuid_copy(&tag, &group->uuid);
+	cnt = stage_group_release(group, &acks);
+
+	rc = cxl_online_tag_group(group);
+	if (rc) {
+		dev_warn(dev, "Tag %pUb: failed to online tag group (%d)\n",
+			 &tag, rc);
+		rc = cnt < 0 ? cnt :
+		     cxl_send_dc_response(mds, CXL_MBOX_OP_RELEASE_DC, &acks);
+		if (rc)
+			dev_err(dev,
+				"Tag %pUb: failed to release (%d); capacity stays assigned to the host\n",
+				&tag, rc);
+	}
+	drop_extent_group(&acks);
+}
+
+/*
+ * Drive the pending Add-Capacity records through cxl_build_tag_group() one
+ * tag group at a time, moving each group that builds onto the accepted
+ * list.  The Add response goes out before any group is onlined, so a group
+ * that fails to online is released rather than left pending on the device.
+ */
+static int cxl_add_pending(struct cxl_memdev_state *mds,
+			   struct list_head *pending)
+{
+	struct cxl_dc_event_chain *chain = &mds->dc_chain;
+	struct cxl_dc_tag_group *group, *tmp;
+	LIST_HEAD(accepted);
+	int rc;
+
+	while (!list_empty(pending)) {
+		struct cxl_extent_list_node *first;
+		LIST_HEAD(group);
+		uuid_t tag;
+		int cnt;
+
+		first = list_first_entry(pending, struct cxl_extent_list_node,
+					 list);
+		import_uuid(&tag, first->extent.uuid);
+		/*
+		 * A null tag carries no allocation identity: surface each
+		 * untagged extent as its own single-extent group rather than
+		 * coalescing all untagged extents together.
+		 */
+		if (uuid_is_null(&tag))
+			list_move_tail(&first->list, &group);
+		else
+			extract_tag_group(pending, &tag, &group);
+
+		cnt = cxl_build_tag_group(mds, &tag, &group);
+		if (cnt < 0) {
+			drop_extent_group(&group);
+			continue;
+		}
+
+		list_splice_tail_init(&group, &accepted);
+	}
+
+	list_splice(&accepted, pending);
+
+	rc = cxl_send_dc_response(mds, CXL_MBOX_OP_ADD_DC_RESPONSE, pending);
+	if (rc) {
+		discard_chain_groups(chain);
+		return rc;
+	}
+
+	list_for_each_entry_safe(group, tmp, &chain->tag_groups, pending_online) {
+		list_del_init(&group->pending_online);
+		cxl_online_group(mds, group);
+	}
+
+	return 0;
+}
+
 static int handle_dcd_chain_event(struct cxl_memdev_state *mds,
 				  struct cxl_event_dcd *event)
 {
 	struct cxl_dc_event_chain *chain = &mds->dc_chain;
 	struct device *dev = mds->cxlds.dev;
-	LIST_HEAD(none);
 	int rc;
 
 	/*
@@ -1313,12 +1563,20 @@ static int handle_dcd_chain_event(struct cxl_memdev_state *mds,
 		return -ENOMEM;
 	}
 
-	/* Nothing is tracked yet: refuse every add, acknowledge every release */
-	if (event->event_type == DCD_ADD_CAPACITY)
-		rc = cxl_send_dc_response(mds, CXL_MBOX_OP_ADD_DC_RESPONSE, &none);
-	else
+	if (event->event_type == DCD_ADD_CAPACITY) {
+		/*
+		 * Held across validation, add and online, so that
+		 * cxlr_dax_unpublish() waits for the whole chain;
+		 * cxl_dpa_to_region() also walks every dpa_res.
+		 */
+		guard(rwsem_read)(&cxl_rwsem.region);
+		guard(rwsem_read)(&cxl_rwsem.dpa);
+		rc = cxl_add_pending(mds, &chain->pending_extents);
+	} else {
+		/* Nothing is tracked yet: acknowledge every release */
 		rc = cxl_send_dc_response(mds, CXL_MBOX_OP_RELEASE_DC,
 					  &chain->pending_extents);
+	}
 	clear_pending_extents(mds);
 	return rc;
 }
@@ -2048,6 +2306,7 @@ struct cxl_memdev_state *cxl_memdev_state_create(struct device *dev, u64 serial,
 
 	mutex_init(&mds->event.log_lock);
 	INIT_LIST_HEAD(&mds->dc_chain.pending_extents);
+	INIT_LIST_HEAD(&mds->dc_chain.tag_groups);
 
 	rc = devm_add_action_or_reset(dev, clear_pending_extents, mds);
 	if (rc)
diff --git a/drivers/cxl/core/memdev.c b/drivers/cxl/core/memdev.c
index 81f1e0441787..e9ff842ebfd2 100644
--- a/drivers/cxl/core/memdev.c
+++ b/drivers/cxl/core/memdev.c
@@ -11,7 +11,7 @@
 #include "trace.h"
 #include "core.h"
 
-static DECLARE_RWSEM(cxl_memdev_rwsem);
+DECLARE_RWSEM(cxl_memdev_rwsem);
 
 /*
  * An entire PCI topology full of devices should be enough for any
diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
index 0c393bc10395..d54359049050 100644
--- a/drivers/cxl/core/region.c
+++ b/drivers/cxl/core/region.c
@@ -224,7 +224,7 @@ static struct cxl_region_ref *cxl_rr_load(struct cxl_port *port,
 	return xa_load(&port->regions, (unsigned long)cxlr);
 }
 
-static int cxl_region_invalidate_memregion(struct cxl_region *cxlr)
+int cxl_region_invalidate_memregion(struct cxl_region *cxlr)
 {
 	if (!cpu_cache_has_invalidate_memregion()) {
 		if (IS_ENABLED(CONFIG_CXL_REGION_INVALIDATION_TEST)) {
diff --git a/drivers/cxl/core/region_dax.c b/drivers/cxl/core/region_dax.c
index de04f78f6ad8..8c8cb332e0ae 100644
--- a/drivers/cxl/core/region_dax.c
+++ b/drivers/cxl/core/region_dax.c
@@ -13,6 +13,12 @@ static void cxl_dax_region_release(struct device *dev)
 {
 	struct cxl_dax_region *cxlr_dax = to_cxl_dax_region(dev);
 
+	if (cxlr_dax->cxled) {
+		put_device(&cxlr_dax->cxlmd->dev);
+		put_device(&cxlr_dax->cxled->cxld.dev);
+	}
+	ida_destroy(&cxlr_dax->extent_ida);
+	ida_destroy(&cxlr_dax->tag_group_ida);
 	kfree(cxlr_dax);
 }
 
@@ -49,7 +55,8 @@ static struct cxl_dax_region *cxl_dax_region_alloc(struct cxl_region *cxlr)
 	struct cxl_dax_region *cxlr_dax;
 	struct device *dev;
 
-	guard(rwsem_read)(&cxl_rwsem.region);
+	/* Publishes cxlr->cxlr_dax, which the event paths read under the read lock */
+	guard(rwsem_write)(&cxl_rwsem.region);
 	if (p->state != CXL_CONFIG_COMMIT)
 		return ERR_PTR(-ENXIO);
 
@@ -57,11 +64,29 @@ static struct cxl_dax_region *cxl_dax_region_alloc(struct cxl_region *cxlr)
 	if (!cxlr_dax)
 		return ERR_PTR(-ENOMEM);
 
+	ida_init(&cxlr_dax->extent_ida);
+	ida_init(&cxlr_dax->tag_group_ida);
 	cxlr_dax->hpa_range.start = p->res->start;
 	cxlr_dax->hpa_range.end = p->res->end;
 
+	/*
+	 * DC regions are not interleaved.  The decoder may detach from the
+	 * region while its groups are still held, and the teardown that
+	 * returns them to the device runs after that detach dropped the
+	 * lock, so hold the decoder and the memdev it belongs to, as a pmem
+	 * region holds the memdevs it maps.  A reference keeps the memdev,
+	 * not its driver state: that is read under cxl_memdev_rwsem.
+	 */
+	if (cxlr->mode == CXL_PARTMODE_DYNAMIC_RAM) {
+		cxlr_dax->cxled = p->targets[0];
+		get_device(&cxlr_dax->cxled->cxld.dev);
+		cxlr_dax->cxlmd = cxled_to_memdev(cxlr_dax->cxled);
+		get_device(&cxlr_dax->cxlmd->dev);
+	}
+
 	dev = &cxlr_dax->dev;
 	cxlr_dax->cxlr = cxlr;
+	cxlr->cxlr_dax = cxlr_dax;
 	device_initialize(dev);
 	lockdep_set_class(&dev->mutex, &cxl_dax_region_key);
 	device_set_pm_not_required(dev);
@@ -72,19 +97,42 @@ static struct cxl_dax_region *cxl_dax_region_alloc(struct cxl_region *cxlr)
 	return cxlr_dax;
 }
 
+/*
+ * Clearing cxlr->cxlr_dax here cannot race an Add event.  The add path
+ * finds cxlr_dax through cxl_dpa_to_region() and uses it with
+ * cxl_rwsem.region held for read, from resolving an extent through
+ * onlining its group.  Taking the write lock waits those paths out, and
+ * later lookups find NULL, so the teardown that follows sees no adds.
+ */
+static void cxlr_dax_unpublish(struct cxl_dax_region *cxlr_dax)
+{
+	guard(rwsem_write)(&cxl_rwsem.region);
+	cxlr_dax->cxlr->cxlr_dax = NULL;
+}
+
 static void cxlr_dax_unregister(void *_cxlr_dax)
 {
 	struct cxl_dax_region *cxlr_dax = _cxlr_dax;
 
+	cxlr_dax_unpublish(cxlr_dax);
+	/* Unbind first: the DAX devices over the groups go with the driver */
+	device_release_driver(&cxlr_dax->dev);
+	cxl_dax_region_release_groups(cxlr_dax);
 	device_unregister(&cxlr_dax->dev);
 }
 
+DEFINE_FREE(unpublish_cxl_dax_region, struct cxl_dax_region *,
+	if (!IS_ERR_OR_NULL(_T)) {
+		cxlr_dax_unpublish(_T);
+		put_device(&_T->dev);
+	})
+
 int devm_cxl_add_dax_region(struct cxl_region *cxlr)
 {
 	struct device *dev;
 	int rc;
 
-	struct cxl_dax_region *cxlr_dax __free(put_cxl_dax_region) =
+	struct cxl_dax_region *cxlr_dax __free(unpublish_cxl_dax_region) =
 		cxl_dax_region_alloc(cxlr);
 	if (IS_ERR(cxlr_dax))
 		return PTR_ERR(cxlr_dax);
diff --git a/drivers/cxl/cxl.h b/drivers/cxl/cxl.h
index f64b6e86d30f..2abba411d959 100644
--- a/drivers/cxl/cxl.h
+++ b/drivers/cxl/cxl.h
@@ -12,6 +12,7 @@
 #include <linux/node.h>
 #include <linux/io.h>
 #include <linux/range.h>
+#include <linux/xarray.h>
 #include <cxl/cxl.h>
 
 extern const struct nvdimm_security_ops *cxl_security_ops;
@@ -324,6 +325,36 @@ enum cxl_decoder_state {
 	CXL_DECODER_STATE_AUTO_STAGED,
 };
 
+struct cxl_dc_tag_group;
+
+/**
+ * struct cxl_dc_extent - A single dynamic-capacity extent surfaced to the host.
+ * @dev: device representing this extent; child of its tag_groupX.Y
+ *	device, or of the dax_region itself for a null tag.
+ * @group: tag group that this extent belongs to; shared across siblings.
+ * @dpa_range: DPA range this extent covers within the region's decoder.
+ * @hpa_range: HPA range that @dpa_range decodes to, relative to
+ *	       cxlr_dax->hpa_range.start.
+ * @uuid: tag uuid (matches @group->uuid).
+ * @seq_num: 0..n-1 assembly-order index within the tag group.  For a
+ *	     shareable partition the order follows the shared_extn_seq given
+ *	     by the device; for a non-shareable partition, where
+ *	     shared_extn_seq shall be 0, the order is the order in which
+ *	     extents arrive.  Either way @seq_num forms a dense range 0..n-1.
+ *
+ * One per device-stamped extent.  Multiple dc_extents that share a tag
+ * (see &struct cxl_dc_tag_group) form a single logical allocation, but
+ * each dc_extent has its own HPA range.
+ */
+struct cxl_dc_extent {
+	struct device dev;
+	struct cxl_dc_tag_group *group;
+	struct range dpa_range;
+	struct range hpa_range;
+	uuid_t uuid;
+	u16 seq_num;
+};
+
 /**
  * struct cxl_endpoint_decoder - Endpoint  / SPA to DPA decoder
  * @cxld: base cxl_decoder_object
@@ -489,6 +520,7 @@ struct cxl_region_params {
  * @type: Endpoint decoder target type
  * @cxl_nvb: nvdimm bridge for coordinating @cxlr_pmem setup / shutdown
  * @cxlr_pmem: (for pmem regions) cached copy of the nvdimm bridge
+ * @cxlr_dax: the region's cxl_dax_region while it is registered, else NULL
  * @flags: Region state flags
  * @shareable: (for DC regions) backing partitions must be shareable
  * @read_only: (for DC regions) backing partitions must be read-only
@@ -507,6 +539,7 @@ struct cxl_region {
 	enum cxl_decoder_type type;
 	struct cxl_nvdimm_bridge *cxl_nvb;
 	struct cxl_pmem_region *cxlr_pmem;
+	struct cxl_dax_region *cxlr_dax;
 	unsigned long flags;
 	bool shareable;
 	bool read_only;
@@ -569,8 +602,62 @@ struct cxl_dax_region {
 	struct device dev;
 	struct cxl_region *cxlr;
 	struct range hpa_range;
+	/* ids for the extentX.Y and tag_groupX.Y devices under this region */
+	struct ida extent_ida;
+	struct ida tag_group_ida;
+	/*
+	 * The region's single endpoint decoder (DC regions are not
+	 * interleaved) and its memdev, both held: the teardown that returns
+	 * the groups runs after the detach that started it dropped the lock.
+	 * The memdev's driver state is used under cxl_memdev_rwsem only.
+	 */
+	struct cxl_endpoint_decoder *cxled;
+	struct cxl_memdev *cxlmd;
 };
 
+/**
+ * struct cxl_dc_tag_group - A tagged dynamic-capacity allocation.
+ * @dev: device representing a tagged group; child of cxlr_dax->dev.
+ *	Holds the group's memory; the teardown that removes the group
+ *	drops the final reference.  Never registered for an untagged
+ *	group, whose extent is a direct child of the dax_region.
+ * @cxlr_dax: back reference to parent region device.
+ * @uuid: tag identifying this allocation; same across all member dc_extents.
+ * @dc_extents: xarray of &struct cxl_dc_extent in this group, indexed by the
+ *		dc_extent's @seq_num (0..n-1, dense).  See &struct cxl_dc_extent
+ *		for how seq_num is sourced for shareable vs non-shareable
+ *		allocations.
+ * @nr_extents: number of member dc_extents
+ * @pending_online: built, awaiting the Add response; on the memdev's
+ *		    dc_chain.tag_groups list
+ * @node: anchor on the host-wide list of online groups, from
+ *	  cxl_online_tag_group() to cxl_rm_tag_group()
+ *
+ * Container for the &struct cxl_dc_extent siblings that share a tag.  A
+ * tagged group is a tag_groupX.Y device under the dax_region and the
+ * parent of its extentX.Y devices; untagged extents, each a group of
+ * one, sit directly under the dax_region instead.  The group
+ * exists to keep tag-scoped invariants (atomic add, atomic release,
+ * ordered carve by seq_num) in one place.
+ */
+struct cxl_dc_tag_group {
+	struct device dev;
+	struct cxl_dax_region *cxlr_dax;
+	uuid_t uuid;
+	struct xarray dc_extents;
+	unsigned int nr_extents;
+	struct list_head pending_online;
+	struct list_head node;
+};
+
+bool is_cxl_dc_extent(struct device *dev);
+static inline struct cxl_dc_extent *to_cxl_dc_extent(struct device *dev)
+{
+	if (!is_cxl_dc_extent(dev))
+		return NULL;
+	return container_of(dev, struct cxl_dc_extent, dev);
+}
+
 /**
  * struct cxl_port - logical collection of upstream port devices and
  *		     downstream port devices to construct a CXL memory
diff --git a/drivers/cxl/cxlmem.h b/drivers/cxl/cxlmem.h
index a99bda97a63e..352f84ae37d8 100644
--- a/drivers/cxl/cxlmem.h
+++ b/drivers/cxl/cxlmem.h
@@ -431,6 +431,8 @@ static inline struct cxl_dev_state *mbox_to_cxlds(struct cxl_mailbox *cxl_mbox)
  * struct cxl_dc_event_chain - staged Dynamic Capacity event chain
  * @pending_extents: extents received so far; flushed when the chain
  *		     closes (More=0)
+ * @group: tag group being assembled from an Add Capacity chain
+ * @tag_groups: tag groups built from pending_extents
  * @event_type: DCD event type of the open chain (add or release)
  * @discard: a record failed to stage; refuse the chain when it closes
  *
@@ -444,6 +446,8 @@ static inline struct cxl_dev_state *mbox_to_cxlds(struct cxl_mailbox *cxl_mbox)
  */
 struct cxl_dc_event_chain {
 	struct list_head pending_extents;
+	struct cxl_dc_tag_group *group;
+	struct list_head tag_groups;
 	u8 event_type;
 	bool discard;
 };
diff --git a/drivers/dax/bus.c b/drivers/dax/bus.c
index d8cc1c012f46..b74ce3327243 100644
--- a/drivers/dax/bus.c
+++ b/drivers/dax/bus.c
@@ -539,6 +539,8 @@ static int alloc_dev_dax_id(struct dev_dax *dev_dax)
 	return id;
 }
 
+static bool is_dev_dax(struct device *dev);
+
 static ssize_t delete_store(struct device *dev, struct device_attribute *attr,
 		const char *buf, size_t len)
 {
@@ -555,6 +557,12 @@ static ssize_t delete_store(struct device *dev, struct device_attribute *attr,
 	if (!victim)
 		return -ENXIO;
 
+	/* Tag groups and untagged extents are children of the region too */
+	if (!is_dev_dax(victim)) {
+		put_device(victim);
+		return -EINVAL;
+	}
+
 	device_lock(dev);
 	device_lock(victim);
 	dev_dax = to_dev_dax(victim);
@@ -1443,6 +1451,11 @@ static const struct device_type dev_dax_type = {
 	.groups = dax_attribute_groups,
 };
 
+static bool is_dev_dax(struct device *dev)
+{
+	return dev->type == &dev_dax_type;
+}
+
 /* see "strong" declaration in tools/testing/nvdimm/dax-dev.c */
 __weak phys_addr_t dax_pgoff_to_phys(struct dev_dax *dev_dax, pgoff_t pgoff,
 			      unsigned long size)
diff --git a/tools/testing/cxl/Kbuild b/tools/testing/cxl/Kbuild
index e49ce644b4b1..f1ab25872e76 100644
--- a/tools/testing/cxl/Kbuild
+++ b/tools/testing/cxl/Kbuild
@@ -67,7 +67,10 @@ cxl_core-y += $(CXL_CORE_SRC)/hdm.o
 cxl_core-y += $(CXL_CORE_SRC)/pmu.o
 cxl_core-y += $(CXL_CORE_SRC)/cdat.o
 cxl_core-$(CONFIG_TRACING) += $(CXL_CORE_SRC)/trace.o
-cxl_core-$(CONFIG_CXL_REGION) += $(CXL_CORE_SRC)/region.o $(CXL_CORE_SRC)/region_pmem.o $(CXL_CORE_SRC)/region_dax.o
+cxl_core-$(CONFIG_CXL_REGION) += $(CXL_CORE_SRC)/region.o \
+				 $(CXL_CORE_SRC)/region_pmem.o \
+				 $(CXL_CORE_SRC)/region_dax.o \
+				 $(CXL_CORE_SRC)/extent.o
 cxl_core-$(CONFIG_CXL_MCE) += $(CXL_CORE_SRC)/mce.o
 cxl_core-$(CONFIG_CXL_FEATURES) += $(CXL_CORE_SRC)/features.o
 cxl_core-$(CONFIG_CXL_EDAC_MEM_FEATURES) += $(CXL_CORE_SRC)/edac.o
-- 
2.43.0

