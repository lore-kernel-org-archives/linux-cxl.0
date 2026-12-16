Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385258;
	b=zwA8gOvLYh2Mpm5N3tRAV66IT49LJoeyTgZelFmd/oysoVId4K/WsZXFVzV/2R4Zgr7p
	 2sQWS6EcgzJwMTGy33dQwXcsi+kI0+Tm0y7GZTqbbc4qM7lpnpl1+HH0sW0vBmLxmPYUP
	 Cb8ZNHpfzAbv2L7CTqdE+dPgX0Q+2dK6s4XAQAl5VoRsJEnWzMnnao6vb7tgCSaTJ9MFX
	 +Oj0LRlmAW5RUuuSbo+iVW8mQiVx37xihIPg1FSql4fA9EWKuf9leVeH82sLxuS9/zqjn
	 cXbLBQL/BY+LtXe7SvCVza+Sc54rcXYj83ZnMMl3ktzh1KyPtCtJ8raKYmR3810qKcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=hxtjo+1jTDKOYnLyQVTvqrEDHmk5u0Mlf0yPsail6k8=;
	b=Lst01EobZ5k1w40+MIJ0Wla46jYvlkNkbNeXIlmwafaC82JhgKRtcdKeBIqVFO0ackLm
	 932bAe61brwQleUAmSwUMuCve27QOWxFIRJi0bWh4siS/d++zp6gRf9LPaBjtyMCJ5a6/
	 SncJBQffA+NCuvWDN5pHySwacWsCUYK3BomC3qfyDyETe2ujDP09TPtleuERAOHBN6BGv
	 vTE3ldWHGKouPt3dU9voXBuTpIzm4qDDB8VSBCt6A6QDI9B78963Rb2p1+Wp/VaZ3UOlN
	 cGppPlzgn3UvJG6tl+rvXuOQcPXVNOID/KhzAX01AMsiFhY+bB8alO/2AAiYTgM+yCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F1qVRPd8;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62387606A31D
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 01:40:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62387606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F1qVRPd8
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b589050416so1848543c88.0
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 17:40:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797385257; x=1797990057; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hxtjo+1jTDKOYnLyQVTvqrEDHmk5u0Mlf0yPsail6k8=;
        b=F1qVRPd8yNiFX82hiDAil0ZqGFGOOpfOSxKLnBmuw5sPOcOeeph4oNGMGJiaZYClbI
         /KgmOoFVUhJl04RIy6LngEGSCqHHblrT4iUPcIS0pZCEqQt8nFLAge3JOouJ+hkIIuOI
         YT8beRvJn7RcHqdnbgQ99Wma9/w7nOfU+E4WlfjwALHmS/+PVlFr6JQ5/KJ/jzFMi9oL
         wTehBNgo/tO9J+MaTQmmzR1mxvwDt8uufhDtRgmn00r64APIMe8WAWi3EW2DKsylB74T
         SlqF7YSLmt84jA2lNSVVYW3746iEaqtHxejr8igAgaYtCYrC/PkpOsGYNBSV6KQeg+So
         MZEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385257; x=1797990057;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hxtjo+1jTDKOYnLyQVTvqrEDHmk5u0Mlf0yPsail6k8=;
        b=tucHPJz98FPDL5gUsdOcttfH1WtKf+AMMVtodFRiDZBsDlPLdA12/yaaKcD0/LAUid
         WrNx5Co9v1B685ZDYL1t9qnuoaWxFwsp0cB6vGezFpv0vnYzhd2dAywuTPO4IJDwVFHO
         axoAt6d10IThNT2262jfvnYeXssAHUXgqtky4PnEzKtgEpL2fFyVrWfE8iQsjA9xukj0
         fk84APZw1FP6jUE0Gs2xgmBKubrRIVoyWS0v/N2X2ijVuLyQT6HzKR7b+ydUKQg67KJW
         iVzTglK+6h8woZdPQuaaZHXoNbZeqXQnUpqUEzVthnZZEmDF26i0/zCI7XGZ3p8i4ME2
         rM1Q==
X-Gm-Message-State: AB4q+uGLGtE1wAY1ZAQGirUBRQmlzxfzEOy/DBGOSN8RgPaRfshUqVRp
	C/7WyTJeEtdwOAcLWX8DZwADQbQOMqsT1Cl1bCeC2YatdeQIvXCl7Lz1kdJ4C3rY
X-Gm-Gg: AZFdTZcCwYOHmOC8t8iADjija7TDVwlKDXc7t4bdWiDHTF2iBsSRh/SGNXXbekWVkM3
	kCqgqcHxYQuwl8aFBRYSxkkNBvQmAJr1Yk+UiNqx+TtrfgePLK1jpBLvXDasM8rhOQtqxYmBPJt
	7EWpl0SYOGuo7r1lAGs0q1rxNrON6T+/XRUCCFr47fbxiLkqugkotqiDtNGmvCWIOV75A0ylbHC
	dATwZUV41RQ0dnNoVMdlYez/Ki8SbPgAAt5JcO6zF2tHeKs6qZKMuL1osQJ9DF2ArAjGiR9hNmb
	zlCtrX2/uoBl2JH0OoCPoqUyLjmBrFejsi9DsZkKjJWaTxw09p4vTia2uCueUEr2icQqDqwgBII
	u2dUUDvtZCiJiUKgrffVaJuGFE77I779Nan4wmWvik3OccJr+p97oA1swwUykZ9YEM8ia4tKt3N
	IUTdcV9XaxoLsRAYxvWmoX9Zx8b8QtvOftLPUDPKi9DpbnLPBXKHoGriaDoGOJ1Shxj9PjKTygO
	rGPCnNYY6CnYf+fuHT54K+V1HZwG4qXYhc3qgacZ+j24DVZcMzeUKzGA+3fGgpe8/5XGRqcZQul
	PGGFvSuDgGxh67FwKQ4fr5AMQU5kFuBpxdIYwJOHEbMilZnn1KuMi59FDvZGqLzuuqekLkjHzv+
	VCquqrHq1
X-Received: by 2002:a05:693c:2d81:b0:386:b526:251e with SMTP id 5a478bee46e88-38a57603baemr654532eec.10.1797385256367;
        Tue, 15 Dec 2026 17:40:56 -0800 (PST)
Received: from cxlqual.. ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1da8sm7978385eec.2.2026.12.15.17.40.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:40:56 -0800 (PST)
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
Subject: [PATCH v2 16/20] cxl/region/extent: Expose dc_extent information in sysfs
Date: Wed, 16 Dec 2026 10:36:34 +0900
Message-ID: <20261216014157.17959-17-anisa.su887@gmail.com>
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

Extent information can be helpful to the user to coordinate memory
usage with the external orchestrator and FM.

Expose the details of each dc_extent by creating the following sysfs
entries.

	/sys/bus/cxl/devices/dax_regionX/tag_groupX.Y/extentX.Y/offset
	/sys/bus/cxl/devices/dax_regionX/tag_groupX.Y/extentX.Y/length
	/sys/bus/cxl/devices/dax_regionX/tag_groupX.Y/extentX.Y/shared_extn_seq
	/sys/bus/cxl/devices/dax_regionX/extentX.Y/offset
	/sys/bus/cxl/devices/dax_regionX/extentX.Y/length

Each dc_extent surfaces as its own extentX.Y device under its tag
group, or directly under the dax_region for a null tag. offset
and length describe that dc_extent's HPA range, not an aggregate
bounding box across the containing tagged allocation — so when a
tagged allocation has multiple DPA-discontiguous extents, each is
reported with its own offset and length. The tag is the parent
group's uuid. shared_extn_seq, present only on a shareable partition,
is the Shared Extent Sequence the device assigned (Table 8-230): the
extent's position, 0 to n-1, in the allocation's address space.

Based on an original patch by Navneet Singh.

Signed-off-by: Ira Weiny <iweiny@kernel.org>
Co-developed-by: Anisa Su <anisa.su@samsung.com>
Signed-off-by: Anisa Su <anisa.su@samsung.com>
Tested-by: Wonjae Lee <wj28.lee@samsung.com>
Tested-by: Junhee Park <jh9934.park@samsung.com>
Tested-by: Heesoo Kim <habil.kim@samsung.com>
---
 Documentation/ABI/testing/sysfs-bus-cxl | 38 ++++++++++++++++++
 drivers/cxl/core/extent.c               | 53 +++++++++++++++++++++++++
 2 files changed, 91 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-bus-cxl b/Documentation/ABI/testing/sysfs-bus-cxl
index de3a5f76cfc1..2abdba02006f 100644
--- a/Documentation/ABI/testing/sysfs-bus-cxl
+++ b/Documentation/ABI/testing/sysfs-bus-cxl
@@ -697,3 +697,41 @@ Description:
 		The count is persistent across power loss and wraps back to 0
 		upon overflow. If this file is not present, the device does not
 		have the necessary support for dirty tracking.
+
+
+What:		/sys/bus/cxl/devices/dax_regionX/tag_groupX.Y/extentX.Y/offset
+What:		/sys/bus/cxl/devices/dax_regionX/extentX.Y/offset
+Date:		November, 2026
+KernelVersion:	v7.5
+Contact:	linux-cxl@vger.kernel.org
+Description:
+		(RO) [For Dynamic Capacity regions only] Users can use the
+		extent information to create DAX devices on specific extents.
+		This is done by creating and destroying DAX devices in specific
+		sequences and looking at the mappings created.  Extent offset
+		within the region.
+
+
+What:		/sys/bus/cxl/devices/dax_regionX/tag_groupX.Y/extentX.Y/length
+What:		/sys/bus/cxl/devices/dax_regionX/extentX.Y/length
+Date:		November, 2026
+KernelVersion:	v7.5
+Contact:	linux-cxl@vger.kernel.org
+Description:
+		(RO) [For Dynamic Capacity regions only] Users can use the
+		extent information to create DAX devices on specific extents.
+		This is done by creating and destroying DAX devices in specific
+		sequences and looking at the mappings created.  Extent length
+		within the region.
+
+
+What:		/sys/bus/cxl/devices/dax_regionX/tag_groupX.Y/extentX.Y/shared_extn_seq
+Date:		November, 2026
+KernelVersion:	v7.5
+Contact:	linux-cxl@vger.kernel.org
+Description:
+		(RO) [For Dynamic Capacity regions only] Present for an extent
+		of a shareable partition: the Shared Extent Sequence the device
+		assigned (CXL r4.0 Table 8-230), this extent's position in the
+		allocation's address space, 0 to n-1 across the group's n
+		extents.  Absent on a non-shareable partition.
diff --git a/drivers/cxl/core/extent.c b/drivers/cxl/core/extent.c
index 1a722e3c2d16..c3b34eca9095 100644
--- a/drivers/cxl/core/extent.c
+++ b/drivers/cxl/core/extent.c
@@ -7,6 +7,58 @@
 
 #include "core.h"
 
+static ssize_t offset_show(struct device *dev, struct device_attribute *attr,
+			   char *buf)
+{
+	struct cxl_dc_extent *dc_extent = to_cxl_dc_extent(dev);
+
+	return sysfs_emit(buf, "%#llx\n", dc_extent->hpa_range.start);
+}
+static DEVICE_ATTR_RO(offset);
+
+static ssize_t length_show(struct device *dev, struct device_attribute *attr,
+			   char *buf)
+{
+	struct cxl_dc_extent *dc_extent = to_cxl_dc_extent(dev);
+	u64 length = range_len(&dc_extent->hpa_range);
+
+	return sysfs_emit(buf, "%#llx\n", length);
+}
+static DEVICE_ATTR_RO(length);
+
+static ssize_t shared_extn_seq_show(struct device *dev,
+				    struct device_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%u\n", to_cxl_dc_extent(dev)->seq_num);
+}
+static DEVICE_ATTR_RO(shared_extn_seq);
+
+static struct attribute *dc_extent_attrs[] = {
+	&dev_attr_offset.attr,
+	&dev_attr_length.attr,
+	&dev_attr_shared_extn_seq.attr,
+	NULL
+};
+
+static umode_t dc_extent_visible(struct kobject *kobj, struct attribute *a,
+				 int n)
+{
+	struct cxl_dc_extent *dc_extent = to_cxl_dc_extent(kobj_to_dev(kobj));
+	struct cxl_region *cxlr = dc_extent->group->cxlr_dax->cxlr;
+
+	/* The device assigns the sequence only on a shareable partition */
+	if (a == &dev_attr_shared_extn_seq.attr && !cxlr->shareable)
+		return 0;
+
+	return a->mode;
+}
+
+static const struct attribute_group dc_extent_attribute_group = {
+	.attrs = dc_extent_attrs,
+	.is_visible = dc_extent_visible,
+};
+__ATTRIBUTE_GROUPS(dc_extent_attribute);
+
 /*
  * Host-wide list of online tag groups.  An add checks it for capacity the
  * host already holds and a region's teardown drains its groups from it; a
@@ -127,6 +179,7 @@ static void dc_extent_release(struct device *dev)
 static const struct device_type dc_extent_type = {
 	.name = "extent",
 	.release = dc_extent_release,
+	.groups = dc_extent_attribute_groups,
 };
 
 bool is_cxl_dc_extent(struct device *dev)
-- 
2.43.0

