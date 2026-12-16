Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385215;
	b=hVcqOKli8nWcO8QVynta6yUJTrLmTuGao+u3cfFniO+7TWxGEqoFyd5eGP/pCRLQIx5m
	 vNbLWyCd2pXY3f3umFbzm0zfdOZI+MylI4AS0px5kRyGkskAEIpxlQ3Sk11SwsRXLH2rL
	 m9tjsbe0suiTbtqg1q38pZChoYSq+TuFLRWi+mptqsSOj8u/buFD+auUIomPT0/ejgXYb
	 SslGifwwy9wtbOtoVDDQeDyI8n/V4HwOKaHE7i6eG8TPnLyCUfrSlM8WFJK3usZy/CI1U
	 q/+9iDhlFS9ULtwMrFq5RfxzARXwuPtkmo6kh42Sg7TMOUJLJRO47ACXvk2j+IuR75Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iQBRadXyaEwurV5XEymPVgdT0bhyG0UyPm85otimom4=;
	b=aiY/tzLPCirILvHSKJrMgOPAyr/adDkOcvz+3CX3uYxoljJkHy0rcHwPRbWRNg4JcgUN
	 4rrKMJcDTiNzpTOpxWP4+rVHMMdpfQGEmfXMNEKrFtJfmusG0xEOpicsg8n+rkcedr86T
	 MBX393C+5mhKQWmEVES2otaBWMPK+rsHavW0IslM2a5y4bx5CeG18DV4NFsPqO9Ch2Zkr
	 kMnHwXWQ4QjayJ0yNbqrTmke1wO4gtFf9c5JzDo1qXCZHuNUzGOsX/9kLqULuu+RPuwJT
	 0WZ62FQQ0WJxF3TYdwuSNJB3PABgG2E3RQgejmGyHsbJLCT8+l5ovnuA9uVyAVPwJeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YBcS9u8d;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53626606A32D
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 01:40:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53626606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YBcS9u8d
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso3310484eec.0
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 17:40:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797385214; x=1797990014; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iQBRadXyaEwurV5XEymPVgdT0bhyG0UyPm85otimom4=;
        b=YBcS9u8dxcjCTzXU05UNfu/1ehlIAwgzg6paKGVORV9x/aaiDHulqytx5syglaa4fn
         6X780ckofKcrWUwJWSRkAkv9NJzB2RpV10X6RXYqhymp0tV2ravWseu/fV0YRpYwHdvj
         Skv2AnRjBGRkuVA588Di1TRskxjDUcdEwM+MTk0LoRbIrGTUZctxMi5z4QXp8h3RlCls
         QmqNT/JYOG01ZsPvxUvm/QS3V16WrldO+QuWtcQ9yqBfQFZ0d9QRonLO0Ea7qp7LTYa1
         U+KVFZxDExmrubaKMnR1/kEIMSN/YlvSq12k79FqpLEtachY/uoojROAbcvyY9LX1ekx
         xt+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385214; x=1797990014;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iQBRadXyaEwurV5XEymPVgdT0bhyG0UyPm85otimom4=;
        b=gwhbBpfC6vJD+XYMLAR3V3JKvkxic46Okk5+6tv5DBIKD9USbhmuiDa5xRfty6diNk
         ZgPt3+acDClhzP5OTXytutPwclJfolcD/x/cSAlZfcVguMf5CbTZ3//xSCI0EEEptI8O
         yF6iofAExVK1Ow+BaibOAOzmY7mcj93YWRcdRj4VEcD0NhpT/4QoGw76X5C9IH5MQVOC
         6O1CKUJrjgj9+M/Om64cddSy7ve1cPRx83bWnQ8JHWzP0/LRT7Ck77ul+W5Xgk+Nui6j
         oQxrsZr45vpD31Q7M4N6mx4KrEjXm1etrMbvTqzIu4gENJ9og5S/zi1YcMu43WcYD4Kn
         K7VQ==
X-Gm-Message-State: AB4q+uEnajfvZIC55u9HCjVlEIAvV/QvrZdtT9anR/3+cOmiuM0b6KcR
	e4EiO+Cec6gkB0HZlsvtlP+YPWtcCxgxKZPENDdXaKpqo2Cp1VLsdkVADe4E9W2c
X-Gm-Gg: AZFdTZerdSmcptWMZIYe2PgUAulGVAmA7zYDZP7em+sc3C8sAX2JKLPwYVVFJLx/oXc
	SsJZB7CzBNlyS6/ljn57cNzT7KMoQlXR6pZ6Dai5A3EJXBVEEsQG04vDkltVdYzJ1xVwn/t4CC3
	WdY6O2SmOaK364oXbNcjfLsA95tHM4BLNSWDiOSSY9wMCQwN3MyZKbZG34N27VYKC9S9PBB8YMR
	ZjiTO8Jkeai2wDS8zM1Cekk8kuviYA5VA+1R+luTk8Vj8tO3OMTjg3q/RgMWXPm/lVJ9hMxxIbP
	2LclyKM2gxl8RCAzadc1wqMLvZwXArMhkSSAgG10GU3g5j43pTrgd8Kg2AYyywhwNtBsSn+nThm
	gkQz4zOXaJgFXK+02eMee8Xsr17GZ/3py5lm4nnvPd9r3ajsrPgNOgSr9QbQKPk0VwqJY2B3B1l
	bNRJyp1Du0Xe0dHgPEIa7rhrXe+m5l/IegMAzbJ19bkrfKMrKzzTdOOFJsP7CqvPYzQYarqMpva
	fRfmFXrdWB/DWoiGXFYoVN5GWatuOeWAvvMsCN0He8WcQH6PvHH6zZkjv8s1TZQGo7Lp779dBCu
	M/GKZjGPZUO/pkn6hnj/nP/e55Zy/LYZGZthKPWHXt72Raj8saOxwxHj1IL46OXR0mSYs6Vuv91
	srLvCUbjrzWxXprbfvKviP1PUm82hhQ==
X-Received: by 2002:a05:7300:2324:b0:386:a915:8b97 with SMTP id 5a478bee46e88-38a577ee8d7mr679630eec.27.1797385214115;
        Tue, 15 Dec 2026 17:40:14 -0800 (PST)
Received: from cxlqual.. ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1da8sm7978385eec.2.2026.12.15.17.40.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:40:13 -0800 (PST)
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
	Anisa Su <anisa.su@samsung.com>,
	Wonjae Lee <wj28.lee@samsung.com>,
	Junhee Park <jh9934.park@samsung.com>,
	Heesoo Kim <habil.kim@samsung.com>
Subject: [PATCH v2 08/20] cxl/mem: Enforce tag-group semantics
Date: Wed, 16 Dec 2026 10:36:26 +0900
Message-ID: <20261216014157.17959-9-anisa.su887@gmail.com>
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

Individual extents are validated as they are added, but some rules
apply to a tag group as a whole.

Shareable extents are ordered by shared extent sequence number, which
"instructs each host on the relative order these extents must be
placed in adjacent virtual address space" (CXL r4.0 Section 9.13.3,
Figure 9-23 Shared Extent List Example). Stable-sort each tag group
by shared_extn_seq before it is built. A non-shareable extent carries
0 there (CXL r4.0 Table 8-230), so every key is equal and the sort
keeps arrival order.

For a shareable partition the n extents of a tag carry the values
0..n-1, so once the group is sorted each extent's value must equal its
position. cxl_validate_extent() checks that as the group is built; a
gap or a duplicate drops the whole group.

The spec confines a tagged allocation to one DC partition. Linux
confines it to one region, a choice the Add Capacity patch makes; a
dynamic capacity region has one endpoint decoder and a decoder maps
one partition, so the region rule covers the partition rule.

Tag uniqueness is enforced separately.

Based on patches by John Groves.

Co-developed-by: John Groves <John@Groves.net>
Signed-off-by: John Groves <John@Groves.net>
Signed-off-by: Anisa Su <anisa.su@samsung.com>
Tested-by: Wonjae Lee <wj28.lee@samsung.com>
Tested-by: Junhee Park <jh9934.park@samsung.com>
Tested-by: Heesoo Kim <habil.kim@samsung.com>

---
Changes:
1. The dense 0..n-1 rule is one comparison of each extent's
   shared_extn_seq with its position in the sorted group;
   cxl_check_group_seq(), cxl_group_is_shareable() and their partition
   lookups are gone (Alison Schofield).
2. cxl_check_group_partition() is gone: a tag group already has to
   land in one region, which implies one partition (Alison Schofield).
3. The sort by shared_extn_seq is introduced here, with the rule that
   needs it, instead of in the Add Capacity patch.
---
 drivers/cxl/core/extent.c | 13 +++++++++++--
 drivers/cxl/core/mbox.c   | 31 +++++++++++++++++++++++++++++++
 2 files changed, 42 insertions(+), 2 deletions(-)

diff --git a/drivers/cxl/core/extent.c b/drivers/cxl/core/extent.c
index 33e34d0bc0a4..4c3ca9d1ff8f 100644
--- a/drivers/cxl/core/extent.c
+++ b/drivers/cxl/core/extent.c
@@ -148,7 +148,7 @@ alloc_tag_group(struct cxl_dax_region *cxlr_dax, uuid_t *uuid)
  * resolved handles consumed by the rest of the pipeline.
  */
 static int cxl_validate_extent(struct cxl_memdev_state *mds,
-			       struct cxl_extent *extent,
+			       struct cxl_extent *extent, u16 seq_num,
 			       struct cxl_endpoint_decoder **out_cxled,
 			       struct cxl_dax_region **out_cxlr_dax,
 			       struct range *out_ext_range)
@@ -210,6 +210,14 @@ static int cxl_validate_extent(struct cxl_memdev_state *mds,
 					    &ext_range);
 			return -ENXIO;
 		}
+		/* A shareable group, sorted, is exactly 0..n-1 (Table 8-230) */
+		if (le16_to_cpu(extent->shared_extn_seq) != seq_num) {
+			dev_warn_ratelimited(dev,
+					     "Tag %pUb: shareable shared_extn_seq must be dense 0..n-1: expected %u got %u (firmware bug)\n",
+					     &uuid, seq_num,
+					     le16_to_cpu(extent->shared_extn_seq));
+			return -EINVAL;
+		}
 	} else if (le16_to_cpu(extent->shared_extn_seq)) {
 		dev_err_ratelimited(dev,
 				    "DC extent DPA %pra (%pU): non-shareable partition but shared_extn_seq=%u (firmware bug)\n",
@@ -397,7 +405,8 @@ int cxl_add_extent(struct cxl_memdev_state *mds, struct cxl_extent *extent,
 	lockdep_assert_held(&cxl_rwsem.region);
 	lockdep_assert_held(&cxl_rwsem.dpa);
 
-	rc = cxl_validate_extent(mds, extent, &cxled, &cxlr_dax, &ext_range);
+	rc = cxl_validate_extent(mds, extent, seq_num, &cxled, &cxlr_dax,
+				 &ext_range);
 	if (rc)
 		return rc;
 
diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
index c99a88049151..d92f16a65880 100644
--- a/drivers/cxl/core/mbox.c
+++ b/drivers/cxl/core/mbox.c
@@ -6,6 +6,7 @@
 #include <linux/mutex.h>
 #include <linux/unaligned.h>
 #include <linux/list.h>
+#include <linux/list_sort.h>
 #include <cxlpci.h>
 #include <cxlmem.h>
 #include <cxl.h>
@@ -1350,6 +1351,29 @@ static int stage_pending_extent(struct list_head *pending,
 	return 0;
 }
 
+/*
+ * Compare two extents by shared_extn_seq (ascending).  list_sort is
+ * stable, so extents with equal keys keep their arrival order from
+ * stage_pending_extent()'s list_add_tail().
+ */
+static int extent_seq_compare(void *priv,
+			      const struct list_head *a,
+			      const struct list_head *b)
+{
+	const struct cxl_extent_list_node *ea =
+		list_entry(a, struct cxl_extent_list_node, list);
+	const struct cxl_extent_list_node *eb =
+		list_entry(b, struct cxl_extent_list_node, list);
+	u16 sa = le16_to_cpu(ea->extent.shared_extn_seq);
+	u16 sb = le16_to_cpu(eb->extent.shared_extn_seq);
+
+	if (sa < sb)
+		return -1;
+	if (sa > sb)
+		return 1;
+	return 0;
+}
+
 /*
  * Move every pending extent whose tag matches @tag onto @group, preserving
  * the order they appear in @pending.
@@ -1493,6 +1517,13 @@ static int cxl_add_pending(struct cxl_memdev_state *mds,
 		else
 			extract_tag_group(pending, &tag, &group);
 
+		/*
+		 * Only a shareable allocation carries a meaningful per-extent
+		 * shared_extn_seq; order those by it.  For non-shareable
+		 * groups, the stable sort maintains arrival order.
+		 */
+		list_sort(NULL, &group, extent_seq_compare);
+
 		cnt = cxl_build_tag_group(mds, &tag, &group);
 		if (cnt < 0) {
 			drop_extent_group(&group);
-- 
2.43.0

