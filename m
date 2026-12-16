Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385220;
	b=AhY8lon4gXojDnd5w7Hh+iksEtPQ7deljW9HfZQmos3UpaP0oJG7EENxXXD1TzKuVWjc
	 CgucxD0wYejcLf8L5Nu1NoPG1KvSbPVaSXB4VbRxx33IeDvUKhXGF/3o1/TblWHAnYuBB
	 LipbUjGzE6hRe2MPIJcCLRCw19k9Jwt1vTlVnP8fiWx2imOdUE7IS4hjPtXyLSVTaKnG0
	 /ZBXZtKaxLXNFwAJLDFut1T+XcV0M4iE1lgmTY9+DajwhINj582QNrEscM14Y2PkqwT74
	 9pdAS3WPCs+lcE6l6Oi5yCn2JuQP+cL43xcxIpf8xNbcxVRY6ptwzg6fchyyNKrg7sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aT3L4AUCfWB4sV7eGNITFUnYxE45p/nR1hDNPfM8fpA=;
	b=AESNqIj1Ngr6yUfU5rj93+/Iriq/W0WxlEXz+lGp1vgHn60C5x7yNXgOGZjafF6vs0jY
	 18M1jt40xTRISVx83JzzinGkSseUdMyOIqTA9JYOXXn9SHOHU0380rYC6WBVCa/OfuiAQ
	 qD1baAyFqi2qewoyFKymR+UeeMoYv5DNSTH0zWo4IO3tromp8f2ryg1KKIC8HZPdeOLmr
	 /ym3ULVMZLwFTYVanuzqj+kZHbdCUJ5AZ8CCzlNK/CUY02ucCW6D+rjBMCeCm7DIiSCzA
	 hXQFB6Xn47rM0Rj91Nm62qT1lNU03Dkb7uCq4z06TBF0PBKRAAGiVM+ZQaQzs0cY4pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aaa4Bkob;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B35606A31D
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 01:40:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56B35606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aaa4Bkob
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38431138772so1879694eec.1
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 17:40:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797385219; x=1797990019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aT3L4AUCfWB4sV7eGNITFUnYxE45p/nR1hDNPfM8fpA=;
        b=Aaa4BkobF7JG8hcVqE3U81JRwx+66CHm3t+UvU/ftmpIxB1qTi7zkzwYFsIJ3rqHvn
         l4Lt838EwDQz2jspKki5ini3GmS75TBj8scaKo3CZO4xzDc8p2GkFlPwQ1FuGm6/e+dT
         9zNH5i06XJ8ka4O0u/tK5yT5zTRLIGVFwOLc1KC886h2rkuFpLqYAOTho+EVxuDubn6c
         3cmLsr7Zpt9zrBaznrkWkgQHKPtW760fmIawRv+7t6BIHdnZikvvsTwW5vHFx9VBBcUx
         8ywG2kr1dtjzZMZ+EX0zqQBdDH2CtAlOoU8R+QctgQrXcb2mIKwdNHM5qY0WLPtQQx2d
         udyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385219; x=1797990019;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aT3L4AUCfWB4sV7eGNITFUnYxE45p/nR1hDNPfM8fpA=;
        b=Q9cuuad9c5spaf9Sbb/rf6lpc9WLVdXJfc9iTTvM0SRV41MTDHF2wp/YsGthvU3AiO
         abPU/ou3LN6sfNqtJhyFYfngquq6qhVIFd/SPd1oLrTjQ61X+zJo22LwcJxwvhmnFMJY
         M1Ir+F1qO6uSMd5/Ue17NaestjUVO7aBU5K+7tYtRqNLrSXkuqHDjyWwJkOs98TdNoPW
         tePp53pxYe+MtziDOm7ZUlQmeizI6J4ytX62CaXh9kHw2r4CycAxv6/8E/AtSJcf0umq
         Cfm52qk8Swbxt3ZNi0D1fSHdNBkjTOn6Q69ARo2h8itbdneXVU2ajRfwLJ0RPtIlmyPh
         akxw==
X-Gm-Message-State: AB4q+uGxZR8lDd1oNyco1bgBrDf3N3JoveAX6kFp0gwkBj3a8Nf1h0Hn
	HNhV1Z5Hg0ZDwBE12SDB0q3PRXEb4SrSpy2fQ5zdhxybGK6g7kfkhvtmWzMNUISE
X-Gm-Gg: AZFdTZcEpRMeWE3Mj9WHtIpdUVuXK8kYSZi8bvc6WzuqCzlGdvYkj9hPXRcy2oa5Ygy
	mBb+a2xglCafEcOKhiTTUxfKDDUrsu3Y7RBiWmZncUlogz8gs+EdhCAHFAiOMFyg82n9Y2a8j8s
	7IkbwbcPIZTC9T8WcDeisHo2zxt14H4gRWenIsAguUUl3Uz5T6XuW2msyHHSv5ak/LKg/rMGno0
	J5AtX+stU22dj9NCQEQqTW5728TBDRmiVRa+yfqM/OZmXGuSRE4BCHkrlyump0SOfp2UCjkiuwg
	mx8PUeLkTnqvNilhsDFR3NENuNDgmodIjXxbdyOKvnhSn0aym6irKyZYzMvrLQFs28j+vRrGK2+
	dq7YbsHIHKsgNdqjcwcZR4t7zJAtYQYq/Ai+GyBPZPomGEIwbMdZpqLdluEJTmBYx/lELerm8pu
	rNMB06bMOhvlzKy0+sWkcetWAbJ2PUWSUduB26M2ezO20pWuJn9Jcbg7k6tOnpu4NXrnW+6dCGp
	FqXda5BWFMvkSKFyjEG7UxZ40HNr/F2im4jRcLhWQDV9IkDuNnfwUsv1Jxvnho0moyG0hx5BA/U
	VfnkUHBqY4aLDKggkEFjFdR8PndX9Bo+5QAUVsSwYMKaq95vhpzcVx5IXyLBWYgLFCrWE5OQxx4
	e4OjgkUNq
X-Received: by 2002:a05:7300:8189:b0:376:203e:7d7b with SMTP id 5a478bee46e88-38a53e31837mr1660995eec.2.1797385219383;
        Tue, 15 Dec 2026 17:40:19 -0800 (PST)
Received: from cxlqual.. ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1da8sm7978385eec.2.2026.12.15.17.40.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:40:19 -0800 (PST)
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
Subject: [PATCH v2 09/20] cxl/extent: Enforce cross-region tag uniqueness
Date: Wed, 16 Dec 2026 10:36:27 +0900
Message-ID: <20261216014157.17959-10-anisa.su887@gmail.com>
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

The host treats a tag as the name of one allocation: the extents that
share it are accepted and released as a whole, and their capacity is
claimed by that name. CXL r4.0 Table 8-230 makes the tag an opaque
context, required only for shareable capacity; the host keeps it unique
across its memdevs, since a second group with a tag that is already
online would make the name ambiguous, and refuses it.

Nothing checks a new group's tag against the groups already online:
tag_group_insert_extent() only compares it with the chain group being
assembled.

Check the tag against the host-wide list of online groups before the
group is built, so that a repeated tag is refused in the Add response
and the capacity stays with the device, and again as the group
registers on that list, under the list lock: two memdevs can accept
the same tag at once, and the second to register is refused with
-EBUSY and given back with a Release DC like any other online failure.
Null uuids are not compared: untagged extents are not associated with
a single allocation.

Signed-off-by: Anisa Su <anisa.su@samsung.com>
Tested-by: Wonjae Lee <wj28.lee@samsung.com>
Tested-by: Junhee Park <jh9934.park@samsung.com>
Tested-by: Heesoo Kim <habil.kim@samsung.com>

---
Changes:
1. The check is made on the host-wide list of online groups the add
   path already keeps, replacing the former cxl_tag_* registry and the
   cxl_tag_already_committed() scan: cxl_build_tag_group() refuses a
   repeated tag in the Add response, and register_tag_group() checks
   again as the group comes online, for two memdevs accepting the same
   tag at once (follows the single-list rework, Richard Cheng,
   Sashiko).
2. One online group per tag is stated as the host's rule, without a
   claim about what the spec requires, and the warning no longer calls
   a repeated tag a firmware bug (Alison Schofield).
---
 drivers/cxl/core/core.h   |  6 ++++++
 drivers/cxl/core/extent.c | 28 +++++++++++++++++++++++++++-
 drivers/cxl/core/mbox.c   |  9 +++++++++
 3 files changed, 42 insertions(+), 1 deletion(-)

diff --git a/drivers/cxl/core/core.h b/drivers/cxl/core/core.h
index 52e02dc4f277..4a2242449475 100644
--- a/drivers/cxl/core/core.h
+++ b/drivers/cxl/core/core.h
@@ -76,6 +76,7 @@ int devm_cxl_add_dax_region(struct cxl_region *cxlr);
 int devm_cxl_add_pmem_region(struct cxl_region *cxlr);
 void kill_regions(struct cxl_root_decoder *cxlrd);
 
+bool cxl_tag_online(const uuid_t *tag);
 int cxl_add_extent(struct cxl_memdev_state *mds, struct cxl_extent *extent,
 		   u16 seq_num);
 int cxl_online_tag_group(struct cxl_dc_tag_group *group);
@@ -88,6 +89,11 @@ static inline u64 cxl_dpa_to_hpa(struct cxl_region *cxlr,
 	return ULLONG_MAX;
 }
 
+static inline bool cxl_tag_online(const uuid_t *tag)
+{
+	return false;
+}
+
 static inline int cxl_add_extent(struct cxl_memdev_state *mds,
 				 struct cxl_extent *extent, u16 seq_num)
 {
diff --git a/drivers/cxl/core/extent.c b/drivers/cxl/core/extent.c
index 4c3ca9d1ff8f..abee9fdb229f 100644
--- a/drivers/cxl/core/extent.c
+++ b/drivers/cxl/core/extent.c
@@ -11,14 +11,40 @@
  * Host-wide list of online tag groups.  An add checks it for capacity the
  * host already holds and a region's teardown drains its groups from it; a
  * group is on it from online until cxl_rm_tag_group(), whatever the state of
- * the region's own pointers.
+ * the region's own pointers.  A non-null tag appears on it once.  That is
+ * host policy, not a spec rule: a tag names one allocation here, the unit
+ * that is accepted, released and claimed as a whole.
  */
 static DEFINE_MUTEX(cxl_dc_group_lock);
 static LIST_HEAD(cxl_dc_groups);
 
+/* Untagged extents are each their own allocation and are not compared */
+static bool tag_online(const uuid_t *uuid)
+{
+	struct cxl_dc_tag_group *group;
+
+	lockdep_assert_held(&cxl_dc_group_lock);
+
+	if (uuid_is_null(uuid))
+		return false;
+	list_for_each_entry(group, &cxl_dc_groups, node)
+		if (uuid_equal(&group->uuid, uuid))
+			return true;
+	return false;
+}
+
+/* Checked before a group is accepted; register_tag_group() checks again */
+bool cxl_tag_online(const uuid_t *tag)
+{
+	guard(mutex)(&cxl_dc_group_lock);
+	return tag_online(tag);
+}
+
 static int register_tag_group(struct cxl_dc_tag_group *group)
 {
 	guard(mutex)(&cxl_dc_group_lock);
+	if (tag_online(&group->uuid))
+		return -EBUSY;
 	list_add_tail(&group->node, &cxl_dc_groups);
 	return 0;
 }
diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
index d92f16a65880..1687bfe5aa2b 100644
--- a/drivers/cxl/core/mbox.c
+++ b/drivers/cxl/core/mbox.c
@@ -1421,6 +1421,15 @@ static int cxl_build_tag_group(struct cxl_memdev_state *mds, const uuid_t *tag,
 		goto err_discard;
 	}
 
+	/* A tag names one allocation: a repeated one is refused in the response */
+	if (cxl_tag_online(tag)) {
+		dev_warn_ratelimited(dev,
+				     "Tag %pUb already online on this host; refusing the group\n",
+				     tag);
+		rc = -EBUSY;
+		goto err_discard;
+	}
+
 	/* Each extent gets a dense dax-side seq_num, 0..n-1 */
 	list_for_each_entry(pos, group, list) {
 		rc = cxl_add_extent(mds, &pos->extent, group_cnt);
-- 
2.43.0

