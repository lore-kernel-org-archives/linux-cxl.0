Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385262;
	b=A7psB/uK6FGnGUggk6TPYcphdc49uF3RYDUL6plD3OO9NouoDuuKuaEpE5jipDDCOg6V
	 I7DuP8YNgl2v1kPqBIF9i3qj5bxYZnMtyMoRwqNH6WLMyCZeADUx1Sfus6VIsf+yp1HQM
	 ipCcD8C/vigIrktdKsTKo8Hu57puMUirzeWNoFCkszwK7krWmnjCBDFH4aOC7vklNd7Lo
	 Fsa7JDRJdICRyzJbMQyBWyryveUnRltd6RZJq4r6GVUrTn6BFKitE4e31wggowyHnl/JG
	 L64hUqkGCOIQx7UPGpPTm/HbF5kEAYt453qAiIx3LmQlYvq/NORUFC2XzfI3VNScJWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H7/aaaXpbOlz2xDQDJaHcI0ane25Oi3x7mXku2LRy48=;
	b=a3IJmjhP5QhXiOB6UWU1Qzv7i6zGGZEB+Uf0aeVSePAwKs/hOE/VmJ3zINdkdAL+/qEC
	 uwNCxK+bUXz1jlW1EaknKSHnxTxS6fBzIZvyO3ivMyBuQNxm3K5LmjxKWhzXHIFuuB3Rx
	 Bmdfpzvfj7AfT/Lz+Vu+dCSUOK2lBG3ae80SuLj9uxfC6/Kdu0zjLQsZBRN/m0LsFlt27
	 3ictzxyRATHuH/B02VecTDsoN0kIGkDJ18jbAVaoJZfnNqRxeYfuk6LgmY53u2qzmCS3I
	 J52unChdcfiC/+uL1zGaNV0leJ5jrwcRDp586M4zmrPoGJ4APN4+2w63DDVR6Gyktig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zteDV4FL;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E2A606A31F
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 01:41:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E2A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zteDV4FL
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1a3c08d6928so2198229c88.0
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 17:41:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797385261; x=1797990061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H7/aaaXpbOlz2xDQDJaHcI0ane25Oi3x7mXku2LRy48=;
        b=zteDV4FL40eEOo9BbDY+yAUAkZ7fyhYVP2RpitCIbuL9nS+pYtB/cSp35groBvKIij
         7Y5/ihb6bJ8er0rAeodwf2lqT+PSFfExBjFPhXlpI5Sy87maDB0gb401qP32r17hXvlW
         yxLc7ub4ty1+oJJLA5PdjNoaXZOlre4z5dmOtxdrUvOTJ47/ysYegBAzC3xbgOYoxpVw
         mDvwYkhblqFTLYJ0skQe21yoZpBey1aR4nl5KJFFjr7ISRLn6HzOlTxfjIVq9rOkqixd
         WIO0ZwyLkTmnQdDhc6EOE227iYwqtp7nIFLi5OZtbd/3HoN+2x6LsuKBeI52LBNck+sy
         XIBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385261; x=1797990061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H7/aaaXpbOlz2xDQDJaHcI0ane25Oi3x7mXku2LRy48=;
        b=WttfBuMFgVDqdGZbcQetb2x8r1UkbMS0FPLladRIeORMN2qLLSeB/MAzT6IkRhYlFT
         +Tnc2QhG3VRkqW9sEnEMIGEUKNlTyIU9edNkQTW4p2AKKV4CPPMFjLFO58bj3iiISQWq
         8F/E56wLlrtzyiBq9UoJDq9A3dLV+p++KI5BxGwyTZxrB0QKNDj7m8i0p0R7GTy8XnbV
         rB7p2lGRdV1MfPu4TRPQTlbmd2mH4qSmCXod1uVgOakq4hL9kWy60Dik6PHridRqdiy4
         PLVWgEN5I4Vmze0gzLWWZ36m2EXeE8NaMNW23/bPdIbPyaPeAYmfDSe8aM67f6+k5cym
         eqwg==
X-Gm-Message-State: AB4q+uGzem+9z/JQfMvpJ/lQYulF/YyocLrObALF2oQ+t07Qi71m0D9H
	MvHRSCvFBXcz2kkKLBmJO0ljXcQiVrTk3fOR/zNN1l/uNQcbbF/98wKJuvWkfLg3
X-Gm-Gg: AZFdTZf2V5rUSX1WzXMJqSVmhTLDAMa5sInEBH5WTogJEQ/F54wuOcjULS+cfJ07069
	CMuJ7KaDbzlfxWEow5rxYgMdQNNWKCUouEcxBgk6XP1+X+/m5iKzoHiCOS1gdoYlFD8pla8Ol9E
	T6sC5A350SBcrobDNCAPZSNvtmO0FjoqpG9YYlWG0v9NmAEVm6oPDOgUnSlb0O4KbuuPLJBylS6
	OOrnxDC4JeDGPChEohj06I4yZyx5Nnv61sZSydmT5tgQaHAP16ZHCl0FMoSQiN2avg9mYikSPWb
	YaZBSyUCa4IVtuXbZpKTSErofdS33aUB38skA2FSByI8P6ltOqVcOM5KQE6QGRcHWFdHFDeojHs
	zyD+Ke02M9kJ6Q9yjsO/Mej6/aH/ztXyG4PQ4mW0ZnEN3Lpw1p0hoiPgn86646EksfrOoT4Tpcw
	7u0qV67PrKUL+6NDmjGNpy70hY46mg/LymsrRUdbS2NR+e5cTGYqhC0RC8OUPvHw0ZxAMrC4iq+
	/aPHkkCyrUR2IuCAZm9TK6zRtphaGwMOUAMuzeyUOUvEa/6fORTWDmVrglBlK24Vxyhew2WABL4
	AWI0hISqLVDll/9+cZwSscHJAU7N0zt6V4pyIuIjdixC9ND6lqp090OBl/mcjkvxWEd1dNvojxn
	vRXovHf1pmmP6iydvsP/5R0+h5AQmxg==
X-Received: by 2002:a05:7300:bc10:b0:368:7c2d:a612 with SMTP id 5a478bee46e88-38a53f8efc6mr1694731eec.10.1797385261353;
        Tue, 15 Dec 2026 17:41:01 -0800 (PST)
Received: from cxlqual.. ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1da8sm7978385eec.2.2026.12.15.17.40.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:41:01 -0800 (PST)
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
Subject: [PATCH v2 17/20] cxl/region/extent: Expose tag group uuid and size in sysfs
Date: Wed, 16 Dec 2026 10:36:35 +0900
Message-ID: <20261216014157.17959-18-anisa.su887@gmail.com>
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

A tagged allocation is a tag_groupX.Y device under the dax_region that
holds the extentX.Y devices of its extents, but the directory carries
no attributes yet: user space can see which extents belong together but
not the tag itself.

Add uuid and size to tag_groupX.Y: the tag, and the total length of
the group's extents, which is the size of the DAX device created for
the tag. An untagged extent sits directly under the dax_region and
has no tag to report.

Signed-off-by: Anisa Su <anisa.su@samsung.com>
---
 Documentation/ABI/testing/sysfs-bus-cxl | 19 +++++++++++++++++++
 drivers/cxl/core/extent.c               | 25 +++++++++++++++++++++++++
 drivers/cxl/cxl.h                       |  3 +++
 3 files changed, 47 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-bus-cxl b/Documentation/ABI/testing/sysfs-bus-cxl
index 2abdba02006f..05e7ff699762 100644
--- a/Documentation/ABI/testing/sysfs-bus-cxl
+++ b/Documentation/ABI/testing/sysfs-bus-cxl
@@ -735,3 +735,22 @@ Description:
 		assigned (CXL r4.0 Table 8-230), this extent's position in the
 		allocation's address space, 0 to n-1 across the group's n
 		extents.  Absent on a non-shareable partition.
+
+
+What:		/sys/bus/cxl/devices/dax_regionX/tag_groupX.Y/uuid
+Date:		November, 2026
+KernelVersion:	v7.5
+Contact:	linux-cxl@vger.kernel.org
+Description:
+		(RO) [For Dynamic Capacity regions only] The tag of the
+		allocation whose extentX.Y devices sit under this group.
+
+
+What:		/sys/bus/cxl/devices/dax_regionX/tag_groupX.Y/size
+Date:		November, 2026
+KernelVersion:	v7.5
+Contact:	linux-cxl@vger.kernel.org
+Description:
+		(RO) [For Dynamic Capacity regions only] Total length of the
+		group's extents, which is the size of a DAX device created
+		for its tag.
diff --git a/drivers/cxl/core/extent.c b/drivers/cxl/core/extent.c
index c3b34eca9095..3a93b5042573 100644
--- a/drivers/cxl/core/extent.c
+++ b/drivers/cxl/core/extent.c
@@ -125,6 +125,29 @@ static struct cxl_dc_tag_group *to_dc_tag_group(struct device *dev)
 	return container_of(dev, struct cxl_dc_tag_group, dev);
 }
 
+static ssize_t tag_group_uuid_show(struct device *dev,
+				   struct device_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%pUb\n", &to_dc_tag_group(dev)->uuid);
+}
+
+static struct device_attribute dev_attr_tag_group_uuid =
+	__ATTR(uuid, 0444, tag_group_uuid_show, NULL);
+
+static ssize_t size_show(struct device *dev, struct device_attribute *attr,
+			 char *buf)
+{
+	return sysfs_emit(buf, "%#llx\n", to_dc_tag_group(dev)->size);
+}
+static DEVICE_ATTR_RO(size);
+
+static struct attribute *dc_tag_group_attrs[] = {
+	&dev_attr_tag_group_uuid.attr,
+	&dev_attr_size.attr,
+	NULL
+};
+ATTRIBUTE_GROUPS(dc_tag_group);
+
 static void dc_tag_group_release(struct device *dev)
 {
 	struct cxl_dc_tag_group *group = to_dc_tag_group(dev);
@@ -138,6 +161,7 @@ static void dc_tag_group_release(struct device *dev)
 static const struct device_type dc_tag_group_type = {
 	.name = "tag_group",
 	.release = dc_tag_group_release,
+	.groups = dc_tag_group_groups,
 };
 
 /* A tagged group is a tag_groupX.Y device, parent of its extents */
@@ -477,6 +501,7 @@ static int tag_group_insert_extent(struct cxl_memdev_state *mds,
 		return rc;
 	}
 	(*group)->nr_extents++;
+	(*group)->size += range_len(&dc_extent->hpa_range);
 
 	return 0;
 }
diff --git a/drivers/cxl/cxl.h b/drivers/cxl/cxl.h
index d4fad19c7fcc..aba782fb885f 100644
--- a/drivers/cxl/cxl.h
+++ b/drivers/cxl/cxl.h
@@ -630,6 +630,8 @@ struct cxl_dax_region {
  *		for how seq_num is sourced for shareable vs non-shareable
  *		allocations.
  * @nr_extents: number of member dc_extents
+ * @size: total length of the member dc_extents; fixed, like @nr_extents,
+ *	  once the group is built
  * @pending_online: built, awaiting the Add response; on the memdev's
  *		    dc_chain.tag_groups list
  * @node: anchor on the host-wide list of online groups, from
@@ -648,6 +650,7 @@ struct cxl_dc_tag_group {
 	uuid_t uuid;
 	struct xarray dc_extents;
 	unsigned int nr_extents;
+	u64 size;
 	struct list_head pending_online;
 	struct list_head node;
 };
-- 
2.43.0

