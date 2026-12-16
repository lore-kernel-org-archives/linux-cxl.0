Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385195;
	b=PgMp8YXmNM01LYsZoBzHb1cR+wLUhW2wyJxMX1BfYc6Zb5dytEDEfj9M6/72fEfMVW11
	 aTnqCVywz2wQOY7hrEfd5mX4JP0vitVmyUJlwWg1m5J6TgcgZHYXUGZuTamdxxrVXIDzq
	 rcg49V6ldrSC2p7ptyEUIAopPuG64JU6QDf20m/+0S+3XQdthnNji6M37/Z1xz1SL/+FB
	 ofX9Tq4+j4c5Qk8WXLclcNYcpWEexsfhzohDGTWK0lTpsLSZLHXaz3yWUwICpWFct3vnr
	 jvpNJ1tU8Zuie0rE3H2SqGZCukt8baljlFfFsDIvrLiE07QJgYFAFeYKsc0G103HsFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X/KpemJKHTtzA1qlyN4lVMH6AwlarwyZ0d/pNIUJgYc=;
	b=WUB3YEQhEw1chMPMMKUGsDHxAolb/thI3rMqhexHC61KePJnT1DQQif1k9Vtl5o9weKq
	 wZOAiX3t9dhuXPJqr3Z2yHDLjLtp8nXAVCkY4/DX+HigtQP8/HtVMC05iEJ5GWlwnhJWw
	 FA6c9bZl2HG62A67PPie8jww0yG//LRbEg2Xc87CkOxgdZFat+IiC/BV4pMmXCKmUVvm4
	 mWpr5nrA9x0IxlMi7sjr6bob65Xa9B2mE5i83yGgHhk5a5rAVBORd0Li2Ox3+wFQqiZCY
	 9qTS6W3UiHowBp6IYuS4hSB/DeJIi2nDq5seXZY1k1xJWEJj8o6D2GJ7YCNwIl/eGQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fFrDT25j;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C69C606A31D
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 01:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C69C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fFrDT25j
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so2034297c88.1
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 17:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797385194; x=1797989994; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X/KpemJKHTtzA1qlyN4lVMH6AwlarwyZ0d/pNIUJgYc=;
        b=fFrDT25jNPuyEn84eg79Oa4GTUM2kEJOr2X5djU79Txk4e0Xf6RtQsQcRTB6pgBDwt
         3Iyu0xhR4u0bBq/xOgnbAobIVmvLYRfGPDt8hkhBrmr9CcuiKH9wzaiWPtrC7nEGha+V
         vSVBEbkQ5EwD/rZWfaZ4/mjVGWRGbQSZtiNXC57HUQXpfQugnPZNxY9D4zwb7eXMLdmz
         29IzgYugaeCeSgjADldowog4hOgYz7GWlIhJw/3iDLi0YO/9LH08nW5VUv8FzcHfaqG+
         PX4kcR2uAUX1X+A0E9s67urWSasu+59Wx8VqEpJKCCAZi/rJxLgYbV2yL7WjU8d8C61e
         sKMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385194; x=1797989994;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X/KpemJKHTtzA1qlyN4lVMH6AwlarwyZ0d/pNIUJgYc=;
        b=ODg+2wZERoMc8LXTQPcPvVLMd4jq7i++mJNMXzPOfen8bnfeFrGSjUWTkPQgqDdgg6
         /ogXZv7y/LyFpGyUvKb7bZp2HWnSPNSvHJu6J9dpU3vSvucXoinqGEPpHsTAyA1v/Z+M
         4fEd5mSQTouRPZIfmzsOzqfVWbuZVshfkJ2F5ZYm7dABsikxC/rNvhdDR0mWl+lNW+aQ
         uG6YMF//Pg8UHsI9e4++tRFmlMOgwLM4gFjfaKmG7ftPZlst1MLRbLaOlQ2c+neCWJ6n
         9H3XwcYO5yHk/+zyNvpdYTT3SlxNdehpGR2RbxxUmhq9BT8QQ1JvqikG+XjVBGECFMQT
         Q+Xg==
X-Gm-Message-State: AB4q+uHicMhHzKjQEX0p8bhCFZY2pmdTvZONz60gkmlN6dibGXd6tYpN
	4WvLXPO/dE9X1aO6NDA/4DJIYZL+hGEzhZeGhy+ORDeTorgOIO1Cl+lo52Q7e4Br
X-Gm-Gg: AZFdTZdMFziZr3EondBmOsCz9JRQFjrWPc/a9HVfXFu9tesRlytjn9N8BO/RaHGUKmY
	/kWnz3v30qeHn4lIQcPRONUIi6sWvalR5PjuC6+t05AvtTNMLJG/2ZKP+NDs6ZXxn9Qv6XM4Aqm
	svNhEQiyxjpgFBpTOdhU9tkCZpXwjQ9eARm6+rCnrQUNvVUw0iwgGV1OfK5OsfGr/4z2VEfS42T
	pvDPKppVWbqcAEIZb8eKejXlZUKuF+w51MpttWxizgqflaC57WG/fr3VO6R/lnASgDJnS0jJgaJ
	JAm2Se5HxGphPAMC6OHV2RW+fwqiOtdZX8EtfcWbCPO+XygZleWdlmWd6Hba3Zc+7g08k/5ngFM
	veF0Erqn7L4jZAT/dLZYs9nCk9RVV1/Y5a4KP0TjsGHVpXFGwPyaRsBtAN98cgfd4tWoFga00md
	j6rb9WMNkMaBbH//qSrhqljZy0O6w4nfBlfPGylghoVCDKPdILEhsSReK3rIIQV3pW7nJg6t/b6
	k6kngtov6dlEIqS2zvpsG/LJQkNkXeACQIpO6AeP3iF3GxGBJDEuhRQLIYHfRMHN3Hvi7ZJUeU5
	GtmD1ZaRYRQVb3/Oinxi9ucAQs42/lZbk/mqEgLoJ9R2MVEcDmpwl0QN0xuXGHjjqbxwX4RCA2s
	uSheL7+Us
X-Received: by 2002:a05:7300:7309:b0:385:3595:5e87 with SMTP id 5a478bee46e88-38a57695edbmr632684eec.16.1797385193338;
        Tue, 15 Dec 2026 17:39:53 -0800 (PST)
Received: from cxlqual.. ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1da8sm7978385eec.2.2026.12.15.17.39.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:39:52 -0800 (PST)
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
Subject: [PATCH v2 04/20] cxl/mem: Introduce DC event handlers
Date: Wed, 16 Dec 2026 10:36:22 +0900
Message-ID: <20261216014157.17959-5-anisa.su887@gmail.com>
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

Add the handling skeleton for DC Add and DC Release events. Per CXL
r4.0 Section 8.2.10.9.9.3, the host is expected to respond to one or
more Add Capacity Event Record(s) with an Add Dynamic Capacity Response
(Opcode 4802h) to acknowledge which extents the host accepts for use.
Similarly, per CXL r4.0 Section 8.2.10.9.9.4, the host is expected to
respond to Release Capacity Event Record(s) with a Release Dynamic
Capacity command (Opcode 4803h), or to issue one that is not
associated with any event to release capacity on its own.

The records of one operation can be chained by the More flag. Chained
records are contiguous in the event log and share one event type (CXL
r4.0 Table 8-229), so a single staging context, mds->dc_chain, holds
the records of the open chain until the closing record (More=0)
arrives and the chain is processed and responded to as a whole. A
record of the other type arriving inside an open chain drops the chain.
A record that fails to stage leaves its tag group incomplete, and the
host cannot tell which group that is, so the whole chain is dropped. It
is dropped when its closing record arrives, so that the rest of the
group is not taken for a new chain. A dropped
add is refused with an empty response, a dropped release is left for
the device to retry.

A chain still open when the memdev driver detaches, on unbind or across
a reset recovered through AER, is dropped the same way: the device may
no longer know the chain, and a later bind must not flush it.

Until the host tracks accepted extents, refuse all extents from Add
Capacity chains and acknowledge all Release Capacity chains.

A Forced Capacity Release event panics the host: the device has already
removed the capacity, which may have been in use. Region Configuration
Updated events are logged and ignored.

Based on an original patch by Navneet Singh.

Signed-off-by: Ira Weiny <iweiny@kernel.org>
Co-developed-by: Anisa Su <anisa.su@samsung.com>
Signed-off-by: Anisa Su <anisa.su@samsung.com>
Tested-by: Wonjae Lee <wj28.lee@samsung.com>
Tested-by: Junhee Park <jh9934.park@samsung.com>
Tested-by: Heesoo Kim <habil.kim@samsung.com>

---
Changes:
1. Drop a chain left open when the memdev driver detaches (unbind, AER
   reset recovery) in place of the 20 s watchdog patch: a compliant
   device streams a chain to its closing record, so only the device
   going away can orphan one (me).
2. A record that fails to stage no longer splits its chain in two: the
   chain is refused once, at its closing record (Jonathan Cameron,
   Alison Schofield, Sashiko).
3. A Forced Capacity Release event panics instead of being ignored
   (Jonathan Cameron).
4. The devres action that drops an open chain is registered in
   cxl_mem_probe() after the steps that fail while the port topology is
   still coming up, so that a probe retried later does not drop a chain
   in flight (Sashiko).
5. The DC event log is drained after the Fatal, Failure, Warning and
   Informational logs: the extents of a DC record take work, and a
   fatal record must not wait for it (Sashiko).
6. An empty Release Dynamic Capacity command (invalid, CXL r4.0 Table
   8-352) is refused by a single check at the top of
   cxl_send_dc_response(). v1 refused it only when the response
   allocation failed; Alison asked for the cnt == 0 path too.
7. The Add Dynamic Capacity Response and Release Dynamic Capacity
   commands are refused on the RAW mailbox path, like Set Partition
   Info: a raw release hands back DPA under a live mapping, and a raw
   response accepts an offer the host never tracked (Sashiko).
8. The response payload, which can be as large as the mailbox payload,
   is kvzalloc()ed (Sashiko).
---
 drivers/cxl/core/mbox.c  | 273 ++++++++++++++++++++++++++++++++++++++-
 drivers/cxl/core/trace.h |   3 +-
 drivers/cxl/cxl.h        |   8 ++
 drivers/cxl/cxlmem.h     |  51 ++++++++
 drivers/cxl/mem.c        |  10 ++
 drivers/cxl/pci.c        |  20 ++-
 include/cxl/event.h      |  37 ++++++
 7 files changed, 394 insertions(+), 8 deletions(-)

diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
index 13a68f5cef69..96d51a22a303 100644
--- a/drivers/cxl/core/mbox.c
+++ b/drivers/cxl/core/mbox.c
@@ -5,6 +5,7 @@
 #include <linux/ktime.h>
 #include <linux/mutex.h>
 #include <linux/unaligned.h>
+#include <linux/list.h>
 #include <cxlpci.h>
 #include <cxlmem.h>
 #include <cxl.h>
@@ -108,6 +109,8 @@ static u16 cxl_disabled_raw_commands[] = {
 	CXL_MBOX_OP_GET_SUPPORTED_FEATURES,
 	CXL_MBOX_OP_GET_FEATURE,
 	CXL_MBOX_OP_SET_FEATURE,
+	CXL_MBOX_OP_ADD_DC_RESPONSE,
+	CXL_MBOX_OP_RELEASE_DC,
 };
 
 /*
@@ -1100,6 +1103,262 @@ static int cxl_clear_event_record(struct cxl_memdev_state *mds,
 	return rc;
 }
 
+static int send_one_response(struct cxl_mailbox *cxl_mbox,
+			     struct cxl_mbox_dc_response *response,
+			     int opcode, u32 extent_list_size, u8 flags)
+{
+	struct cxl_mbox_cmd mbox_cmd = {
+		.opcode = opcode,
+		.size_in = struct_size(response, extent_list, extent_list_size),
+		.payload_in = response,
+	};
+
+	response->extent_list_size = cpu_to_le32(extent_list_size);
+	response->flags = flags;
+	return cxl_internal_send_cmd(cxl_mbox, &mbox_cmd);
+}
+
+static int cxl_send_dc_response(struct cxl_memdev_state *mds, int opcode,
+				struct list_head *extent_list)
+{
+	struct cxl_mailbox *cxl_mbox = &mds->cxlds.cxl_mbox;
+	int cnt = list_count_nodes(extent_list);
+	struct cxl_mbox_dc_response *p;
+	struct cxl_extent_list_node *pos;
+	struct cxl_extent *extent;
+	u32 pl_index;
+	int rc;
+
+	size_t pl_size = struct_size(p, extent_list, cnt);
+	u32 max_extents = cnt;
+
+	/* An empty Release DC is invalid (CXL r4.0 Table 8-352): nothing to send */
+	if (!cnt && opcode == CXL_MBOX_OP_RELEASE_DC)
+		return 0;
+
+	/*
+	 * A list larger than the mailbox payload is split across responses
+	 * chained with the More flag.
+	 */
+	if (pl_size > cxl_mbox->payload_size) {
+		max_extents = (cxl_mbox->payload_size - sizeof(*p)) /
+			      sizeof(struct updated_extent_list);
+		pl_size = struct_size(p, extent_list, max_extents);
+	}
+
+	struct cxl_mbox_dc_response *response __free(kvfree) =
+						kvzalloc(pl_size, GFP_KERNEL);
+	if (!response) {
+		struct cxl_mbox_dc_response empty = { };
+
+		/* An empty Release DC is invalid (CXL r4.0 Table 8-352) */
+		if (opcode == CXL_MBOX_OP_RELEASE_DC)
+			return -ENOMEM;
+		/* Refuse all extents rather than stall the device. */
+		return send_one_response(cxl_mbox, &empty, opcode, 0, 0);
+	}
+
+	/* Set __counted_by to capacity before populating; reset per response. */
+	response->extent_list_size = cpu_to_le32(max_extents);
+
+	if (cnt == 0)
+		return send_one_response(cxl_mbox, response, opcode, 0, 0);
+
+	pl_index = 0;
+	list_for_each_entry(pos, extent_list, list) {
+		extent = &pos->extent;
+		response->extent_list[pl_index].dpa_start = extent->start_dpa;
+		response->extent_list[pl_index].length = extent->length;
+		pl_index++;
+
+		if (pl_index != max_extents)
+			continue;
+
+		rc = send_one_response(cxl_mbox, response, opcode, pl_index,
+				       pl_index < cnt ? CXL_DCD_EVENT_MORE : 0);
+		if (rc)
+			return rc;
+		cnt -= pl_index;
+		if (cnt < max_extents)
+			max_extents = cnt;
+		pl_index = 0;
+	}
+
+	if (!pl_index)
+		return 0;
+	return send_one_response(cxl_mbox, response, opcode, pl_index, 0);
+}
+
+static void delete_extent_node(struct cxl_extent_list_node *node)
+{
+	list_del(&node->list);
+	kfree(node);
+}
+
+static void clear_pending_extents(void *_mds)
+{
+	struct cxl_memdev_state *mds = _mds;
+	struct cxl_extent_list_node *pos, *tmp;
+
+	list_for_each_entry_safe(pos, tmp, &mds->dc_chain.pending_extents, list)
+		delete_extent_node(pos);
+	mds->dc_chain.discard = false;
+}
+
+static const char *cxl_dcd_evt_type_str(u8 type)
+{
+	switch (type) {
+	case DCD_ADD_CAPACITY:
+		return "add";
+	case DCD_RELEASE_CAPACITY:
+		return "release";
+	case DCD_FORCED_CAPACITY_RELEASE:
+		return "force release";
+	case DCD_REGION_CONFIGURATION_UPDATED:
+		return "region configuration updated";
+	default:
+		break;
+	}
+
+	return "<unknown>";
+}
+
+/*
+ * Drop the open chain.  An add chain is refused with an empty response so
+ * the device can reclaim the offered capacity; a release chain is simply
+ * dropped, the capacity stays with the host and the device may retry.
+ */
+static void cxl_dc_chain_abort(struct cxl_memdev_state *mds)
+{
+	struct cxl_dc_event_chain *chain = &mds->dc_chain;
+	struct device *dev = mds->cxlds.dev;
+	LIST_HEAD(none);
+
+	if (chain->event_type == DCD_ADD_CAPACITY &&
+	    cxl_send_dc_response(mds, CXL_MBOX_OP_ADD_DC_RESPONSE, &none))
+		dev_dbg(dev, "Failed to refuse add chain\n");
+
+	clear_pending_extents(mds);
+}
+
+/*
+ * Drop a chain left open when the memdev driver detaches (unbind, reset
+ * recovery): the device may no longer know it, and a rebind must not flush it.
+ */
+void cxl_drop_dc_chain(void *_mds)
+{
+	struct cxl_memdev_state *mds = _mds;
+
+	if (!list_empty(&mds->dc_chain.pending_extents) ||
+	    mds->dc_chain.discard)
+		cxl_dc_chain_abort(mds);
+}
+EXPORT_SYMBOL_NS_GPL(cxl_drop_dc_chain, "CXL");
+
+static int stage_pending_extent(struct list_head *pending,
+				struct cxl_extent *to_add)
+{
+	struct cxl_extent_list_node *node = kmalloc(sizeof(*node), GFP_KERNEL);
+
+	if (!node)
+		return -ENOMEM;
+	node->extent = *to_add;
+	list_add_tail(&node->list, pending);
+	return 0;
+}
+
+static int handle_dcd_chain_event(struct cxl_memdev_state *mds,
+				  struct cxl_event_dcd *event)
+{
+	struct cxl_dc_event_chain *chain = &mds->dc_chain;
+	struct device *dev = mds->cxlds.dev;
+	LIST_HEAD(none);
+	int rc;
+
+	/*
+	 * Hold the memdev's device lock so that an Add or Release chain
+	 * cannot race the memdev driver's unbind, which tears down the
+	 * endpoint the extents resolve through and drops the open chain
+	 * (cxl_drop_dc_chain()).
+	 */
+	guard(device)(&mds->cxlds.cxlmd->dev);
+
+	/* Chained records share one event type (CXL r4.0 Table 8-229) */
+	if (list_empty(&chain->pending_extents) && !chain->discard) {
+		chain->event_type = event->event_type;
+	} else if (chain->event_type != event->event_type) {
+		dev_warn_ratelimited(dev, "DC %s record inside an open %s chain; dropping the chain\n",
+				     cxl_dcd_evt_type_str(event->event_type),
+				     cxl_dcd_evt_type_str(chain->event_type));
+		cxl_dc_chain_abort(mds);
+		chain->event_type = event->event_type;
+	}
+
+	/*
+	 * A record failed to stage, so its tag group is incomplete and the
+	 * host cannot tell which one.  Refuse the whole chain at its closing
+	 * record.
+	 */
+	if (chain->discard ||
+	    stage_pending_extent(&chain->pending_extents, &event->extent))
+		chain->discard = true;
+
+	if (event->flags & CXL_DCD_EVENT_MORE) {
+		dev_dbg(dev, "more bit set; delay processing of extent\n");
+		return 0;
+	}
+
+	if (chain->discard) {
+		cxl_dc_chain_abort(mds);
+		return -ENOMEM;
+	}
+
+	/* Nothing is tracked yet: refuse every add, acknowledge every release */
+	if (event->event_type == DCD_ADD_CAPACITY)
+		rc = cxl_send_dc_response(mds, CXL_MBOX_OP_ADD_DC_RESPONSE, &none);
+	else
+		rc = cxl_send_dc_response(mds, CXL_MBOX_OP_RELEASE_DC,
+					  &chain->pending_extents);
+	clear_pending_extents(mds);
+	return rc;
+}
+
+static void cxl_handle_dcd_event_records(struct cxl_memdev_state *mds,
+					 struct cxl_event_record_raw *raw_rec)
+{
+	struct cxl_event_dcd *event = &raw_rec->event.dcd;
+	struct cxl_extent *extent = &event->extent;
+	struct device *dev = mds->cxlds.dev;
+	uuid_t *id = &raw_rec->id;
+	int rc;
+
+	if (!uuid_equal(id, &CXL_EVENT_DC_EVENT_UUID))
+		return;
+
+	dev_dbg(dev, "DCD event %s : DPA:%#llx LEN:%#llx\n",
+		cxl_dcd_evt_type_str(event->event_type),
+		le64_to_cpu(extent->start_dpa), le64_to_cpu(extent->length));
+
+	switch (event->event_type) {
+	case DCD_ADD_CAPACITY:
+	case DCD_RELEASE_CAPACITY:
+		rc = handle_dcd_chain_event(mds, event);
+		break;
+	case DCD_FORCED_CAPACITY_RELEASE:
+		panic("%s: DC capacity forcibly released\n", dev_name(dev));
+	case DCD_REGION_CONFIGURATION_UPDATED:
+		dev_dbg(dev, "Region configuration updated event ignored.\n");
+		rc = 0;
+		break;
+	default:
+		rc = -EINVAL;
+		break;
+	}
+
+	if (rc)
+		dev_err_ratelimited(dev, "dcd event failed: %d\n", rc);
+}
+
 static void cxl_mem_get_records_log(struct cxl_memdev_state *mds,
 				    enum cxl_event_log_type type)
 {
@@ -1136,9 +1395,12 @@ static void cxl_mem_get_records_log(struct cxl_memdev_state *mds,
 		if (!nr_rec)
 			break;
 
-		for (i = 0; i < nr_rec; i++)
+		for (i = 0; i < nr_rec; i++) {
 			__cxl_event_trace_record(cxlmd, type,
 						 &payload->records[i]);
+			if (type == CXL_EVENT_TYPE_DCD)
+				cxl_handle_dcd_event_records(mds, &payload->records[i]);
+		}
 
 		if (payload->flags & CXL_GET_EVENT_FLAG_OVERFLOW)
 			trace_cxl_overflow(cxlmd, type, payload);
@@ -1178,6 +1440,9 @@ void cxl_mem_get_event_records(struct cxl_memdev_state *mds, u32 status)
 		cxl_mem_get_records_log(mds, CXL_EVENT_TYPE_WARN);
 	if (status & CXLDEV_EVENT_STATUS_INFO)
 		cxl_mem_get_records_log(mds, CXL_EVENT_TYPE_INFO);
+	/* Last: the extents of a DC record take work, a fatal record cannot wait */
+	if (cxl_dcd_supported(mds) && (status & CXLDEV_EVENT_STATUS_DCD))
+		cxl_mem_get_records_log(mds, CXL_EVENT_TYPE_DCD);
 }
 EXPORT_SYMBOL_NS_GPL(cxl_mem_get_event_records, "CXL");
 
@@ -1771,6 +2036,7 @@ struct cxl_memdev_state *cxl_memdev_state_create(struct device *dev, u64 serial,
 						 u16 dvsec)
 {
 	struct cxl_memdev_state *mds;
+	int rc;
 
 	mds = devm_cxl_dev_state_create(dev, CXL_DEVTYPE_CLASSMEM, serial,
 					dvsec, struct cxl_memdev_state, cxlds,
@@ -1781,6 +2047,11 @@ struct cxl_memdev_state *cxl_memdev_state_create(struct device *dev, u64 serial,
 	}
 
 	mutex_init(&mds->event.log_lock);
+	INIT_LIST_HEAD(&mds->dc_chain.pending_extents);
+
+	rc = devm_add_action_or_reset(dev, clear_pending_extents, mds);
+	if (rc)
+		return ERR_PTR(rc);
 
 	return mds;
 }
diff --git a/drivers/cxl/core/trace.h b/drivers/cxl/core/trace.h
index c379d60047fc..64c6ce0878e2 100644
--- a/drivers/cxl/core/trace.h
+++ b/drivers/cxl/core/trace.h
@@ -177,7 +177,8 @@ TRACE_EVENT(cxl_aer_correctable_error,
 		{ CXL_EVENT_TYPE_INFO, "Informational" },	\
 		{ CXL_EVENT_TYPE_WARN, "Warning" },		\
 		{ CXL_EVENT_TYPE_FAIL, "Failure" },		\
-		{ CXL_EVENT_TYPE_FATAL, "Fatal" })
+		{ CXL_EVENT_TYPE_FATAL, "Fatal" },		\
+		{ CXL_EVENT_TYPE_DCD, "Dynamic Capacity" })
 
 TRACE_EVENT(cxl_overflow,
 
diff --git a/drivers/cxl/cxl.h b/drivers/cxl/cxl.h
index d098f7f50bef..f64b6e86d30f 100644
--- a/drivers/cxl/cxl.h
+++ b/drivers/cxl/cxl.h
@@ -557,6 +557,14 @@ struct cxl_pmem_region {
 	struct cxl_pmem_region_mapping mapping[];
 };
 
+/* See CXL r4.0 8.2.10.2.1.6 */
+enum dc_event {
+	DCD_ADD_CAPACITY,
+	DCD_RELEASE_CAPACITY,
+	DCD_FORCED_CAPACITY_RELEASE,
+	DCD_REGION_CONFIGURATION_UPDATED,
+};
+
 struct cxl_dax_region {
 	struct device dev;
 	struct cxl_region *cxlr;
diff --git a/drivers/cxl/cxlmem.h b/drivers/cxl/cxlmem.h
index 35268d1c387c..a99bda97a63e 100644
--- a/drivers/cxl/cxlmem.h
+++ b/drivers/cxl/cxlmem.h
@@ -7,6 +7,7 @@
 #include <linux/cdev.h>
 #include <linux/uuid.h>
 #include <linux/node.h>
+#include <linux/list.h>
 #include <cxl/event.h>
 #include <cxl/mailbox.h>
 #include "cxl.h"
@@ -426,6 +427,27 @@ static inline struct cxl_dev_state *mbox_to_cxlds(struct cxl_mailbox *cxl_mbox)
 	return dev_get_drvdata(cxl_mbox->host);
 }
 
+/**
+ * struct cxl_dc_event_chain - staged Dynamic Capacity event chain
+ * @pending_extents: extents received so far; flushed when the chain
+ *		     closes (More=0)
+ * @event_type: DCD event type of the open chain (add or release)
+ * @discard: a record failed to stage; refuse the chain when it closes
+ *
+ * The records of one Dynamic Capacity operation can be chained by the
+ * CXL_DCD_EVENT_MORE flag.  Chained records are contiguous in the event
+ * log and share one event type (CXL r4.0 Table 8-229), so at most one
+ * chain is open at a time.  Both Add Capacity and Release Capacity chains
+ * are staged here, @event_type says which.  Records are staged until
+ * More=0, then the chain is processed and responded to as a whole.  A
+ * chain still open when the memdev driver detaches is dropped with it.
+ */
+struct cxl_dc_event_chain {
+	struct list_head pending_extents;
+	u8 event_type;
+	bool discard;
+};
+
 /**
  * struct cxl_memdev_state - Generic Type-3 Memory Device Class driver data
  *
@@ -444,6 +466,8 @@ static inline struct cxl_dev_state *mbox_to_cxlds(struct cxl_mailbox *cxl_mbox)
  * @active_volatile_bytes: sum of hard + soft volatile
  * @active_persistent_bytes: sum of hard + soft persistent
  * @dcd_supported: all DCD commands are supported
+ * @dc_chain: the open Dynamic Capacity event chain, if any
+ *	      (see &struct cxl_dc_event_chain)
  * @event: event log driver state
  * @poison: poison driver state info
  * @security: security driver state info
@@ -463,6 +487,7 @@ struct cxl_memdev_state {
 	u64 active_volatile_bytes;
 	u64 active_persistent_bytes;
 	bool dcd_supported;
+	struct cxl_dc_event_chain dc_chain;
 
 	struct cxl_event_state event;
 	struct cxl_poison_state poison;
@@ -538,6 +563,22 @@ enum cxl_opcode {
 	UUID_INIT(0x5e1819d9, 0x11a9, 0x400c, 0x81, 0x1f, 0xd6, 0x07, 0x19,     \
 		  0x40, 0x3d, 0x86)
 
+/*
+ * Add Dynamic Capacity Response and Release Dynamic Capacity input payload
+ * CXL r4.0 Section 8.2.10.9.9.3; Table 8-350 & Table 8-351
+ * CXL r4.0 Section 8.2.10.9.9.4; Table 8-352
+ */
+struct cxl_mbox_dc_response {
+	__le32 extent_list_size;
+	u8 flags;
+	u8 reserved[3];
+	struct updated_extent_list {
+		__le64 dpa_start;
+		__le64 length;
+		u8 reserved[8];
+	} __packed extent_list[] __counted_by_le(extent_list_size);
+} __packed;
+
 struct cxl_mbox_get_supported_logs {
 	__le16 entries;
 	u8 rsvd[6];
@@ -608,6 +649,14 @@ struct cxl_mbox_identify {
 	UUID_INIT(0xe71f3a40, 0x2d29, 0x4092, 0x8a, 0x39, 0x4d, 0x1c, 0x96, \
 		  0x6c, 0x7c, 0x65)
 
+/*
+ * Dynamic Capacity Event Record
+ * CXL r4.0 section 8.2.10.2.1.6; Table 8-229
+ */
+#define CXL_EVENT_DC_EVENT_UUID                                             \
+	UUID_INIT(0xca95afa7, 0xf183, 0x4018, 0x8c, 0x2f, 0x95, 0x26, 0x8e, \
+		  0x10, 0x1a, 0x2a)
+
 /*
  * Get Event Records output payload
  * CXL rev 3.0 section 8.2.9.2.2; Table 8-50
@@ -633,6 +682,7 @@ enum cxl_event_log_type {
 	CXL_EVENT_TYPE_WARN,
 	CXL_EVENT_TYPE_FAIL,
 	CXL_EVENT_TYPE_FATAL,
+	CXL_EVENT_TYPE_DCD,
 	CXL_EVENT_TYPE_MAX
 };
 
@@ -867,6 +917,7 @@ void set_exclusive_cxl_commands(struct cxl_memdev_state *mds,
 void clear_exclusive_cxl_commands(struct cxl_memdev_state *mds,
 				  unsigned long *cmds);
 void cxl_mem_get_event_records(struct cxl_memdev_state *mds, u32 status);
+void cxl_drop_dc_chain(void *mds);
 void cxl_event_trace_record(struct cxl_memdev *cxlmd,
 			    enum cxl_event_log_type type,
 			    enum cxl_event_type event_type,
diff --git a/drivers/cxl/mem.c b/drivers/cxl/mem.c
index 702ae9ebdcde..c493a5c9e4f9 100644
--- a/drivers/cxl/mem.c
+++ b/drivers/cxl/mem.c
@@ -185,6 +185,16 @@ static int cxl_mem_probe(struct device *dev)
 	if (rc)
 		dev_dbg(dev, "CXL memdev EDAC registration failed rc=%d\n", rc);
 
+	/*
+	 * An open DC event chain goes with the driver.  Registered this late
+	 * so that a probe that fails and is retried does not drop a chain.
+	 */
+	if (mds) {
+		rc = devm_add_action_or_reset(dev, cxl_drop_dc_chain, mds);
+		if (rc)
+			return rc;
+	}
+
 	/*
 	 * The kernel may be operating out of CXL memory on this device,
 	 * there is no spec defined way to determine whether this device
diff --git a/drivers/cxl/pci.c b/drivers/cxl/pci.c
index 8ce58917c32d..c2673f2f7923 100644
--- a/drivers/cxl/pci.c
+++ b/drivers/cxl/pci.c
@@ -510,12 +510,20 @@ static bool cxl_alloc_irq_vectors(struct pci_dev *pdev)
 	return true;
 }
 
-/* Event logs the driver drains: standard logs when native_cxl */
-static u32 cxl_event_drain_mask(struct pci_host_bridge *host_bridge)
+/*
+ * Event logs the driver drains: standard logs when native_cxl, DCD when
+ * supported.
+ */
+static u32 cxl_event_drain_mask(struct pci_host_bridge *host_bridge,
+				struct cxl_memdev_state *mds)
 {
+	u32 mask = 0;
+
 	if (host_bridge->native_cxl_error)
-		return CXLDEV_EVENT_STATUS_STANDARD_LOGS;
-	return 0;
+		mask |= CXLDEV_EVENT_STATUS_STANDARD_LOGS;
+	if (cxl_dcd_supported(mds))
+		mask |= CXLDEV_EVENT_STATUS_DCD;
+	return mask;
 }
 
 static irqreturn_t cxl_event_thread(int irq, void *id)
@@ -525,7 +533,7 @@ static irqreturn_t cxl_event_thread(int irq, void *id)
 	struct cxl_memdev_state *mds = to_cxl_memdev_state(cxlds);
 	struct pci_host_bridge *host_bridge =
 		pci_find_host_bridge(to_pci_dev(cxlds->dev)->bus);
-	u32 mask = cxl_event_drain_mask(host_bridge);
+	u32 mask = cxl_event_drain_mask(host_bridge, mds);
 	bool handled = false;
 	u32 status;
 
@@ -786,7 +794,7 @@ static int cxl_event_config(struct pci_host_bridge *host_bridge,
 	if (rc)
 		return rc;
 
-	mask = cxl_event_drain_mask(host_bridge);
+	mask = cxl_event_drain_mask(host_bridge, mds);
 	if (mask)
 		cxl_mem_get_event_records(mds, mask);
 
diff --git a/include/cxl/event.h b/include/cxl/event.h
index a9f5c2381cc9..1507414ae271 100644
--- a/include/cxl/event.h
+++ b/include/cxl/event.h
@@ -6,6 +6,7 @@
 #include <linux/types.h>
 #include <linux/uuid.h>
 #include <linux/workqueue_types.h>
+#include <linux/list.h>
 
 /*
  * Common Event Record Format
@@ -141,12 +142,48 @@ struct cxl_event_mem_sparing {
 	u8 reserved2[0x25];
 } __packed;
 
+/*
+ * CXL r4.0 section 8.2.10.2.1.6; Table 8-230
+ */
+struct cxl_extent {
+	__le64 start_dpa;
+	__le64 length;
+	u8 uuid[UUID_SIZE];
+	__le16 shared_extn_seq;
+	u8 reserved[0x6];
+} __packed;
+
+struct cxl_extent_list_node {
+	struct cxl_extent extent;
+	struct list_head list;
+};
+
+/*
+ * Dynamic Capacity Event Record
+ * CXL r4.0 section 8.2.10.2.1.6; Table 8-229
+ */
+#define CXL_DCD_EVENT_MORE			BIT(0)
+struct cxl_event_dcd {
+	struct cxl_event_record_hdr hdr;
+	u8 event_type;
+	u8 validity_flags;
+	__le16 host_id;
+	u8 updated_region_index;
+	u8 flags;
+	u8 reserved1[0x2];
+	struct cxl_extent extent;
+	u8 reserved2[0x18];
+	__le32 num_avail_extents;
+	__le32 num_avail_tags;
+} __packed;
+
 union cxl_event {
 	struct cxl_event_generic generic;
 	struct cxl_event_gen_media gen_media;
 	struct cxl_event_dram dram;
 	struct cxl_event_mem_module mem_module;
 	struct cxl_event_mem_sparing mem_sparing;
+	struct cxl_event_dcd dcd;
 	/* dram & gen_media event header */
 	struct cxl_event_media_hdr media_hdr;
 } __packed;
-- 
2.43.0

