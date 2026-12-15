Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366374;
	b=15koBxaikdJ8YlZyd0M//VR/Blm2skMzg3dtUt1lfiC7oaaOLbjCb32oAYOMEoGIrjPk
	 0S+MJ5eR4/t9ti9HmRNgOWZHKESPVgj4qJrRBcSaSlsTZtK/HRJJhU7ml4pn4MVap2qKr
	 FT1lRMhBKr5pk/8nhDKpSx5BY4L4BXBxzaavK+Oa/nh/Ij11jN9qJOp3xkgMY3I0KPnRQ
	 afcnvPnckMDJ8a+y7AwdiGaCS7NFOswozsupSACaZj8sb8bNnWpsqElqnryJtanBx7DE7
	 YLYuDCV4YuZJ3cjd0jd7BfSN1TGytUrWlC+JcBnh4tm1J3XKuq3Uxr0WfpPYlHqfG3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=bM31NJOmnDob92bl9pNAZgqujykEsJ+IAOGkE0Smo+A=;
	b=KPwZ7JSP0opEYLY5Y9rRetmGLqeqckTpixaDzrbGWliY3ulfdwD1ld5GJ+OBYAToXfIM
	 rxRkrzXQ4lRtRF8qH8L3RmIZc/p/qpCBEbotFhHvJWZv6utCkUJgRRu8RS82YCWd6q2b9
	 B4YjCvtLdsGunCqzjJGDgmMCbZB3kZOWg/iWe0CSRwCH7YpA1PUZ6a5QcFqu19LsEg4cT
	 LKf8KFqrVwc8gZwcljf/NDJoC1z3FOeJIDfqr6pvRQJXZpCBf5MzERS6TfBeDG9Ve7+Z2
	 y/MwGrLZtMnpMHdNQ49pOrv8XLikEqq4pG5P36iaj9hNb43zxSh/nsmEF7ronruIxkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=I7LD5ak0;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0994A606A32C
	for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 20:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0994A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=I7LD5ak0
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94bc68130cfso111171085a.2
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 12:26:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797366373; x=1797971173; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bM31NJOmnDob92bl9pNAZgqujykEsJ+IAOGkE0Smo+A=;
        b=I7LD5ak0CpQVAKOFG/8vu2POwzeTY9lPzgdELZ90d6CoeK3tfVdLsA9eZ+GHedP2F6
         awlg7XSQFY1sicpj1W479b1M09bzSkkA4KMVvvwq7TnKWvgIM42y67y/TbJwPhJxEs6k
         PkPtvF3hP4eWVgVTpOULuJK6lHidIeFiZJCTnv2HlwO2G3ootYaTIHcVlh0WBQS8CF1g
         utiTw0qCes1T9pFtlW0wyAv3IZWk1+fOYjcWWZBFt2XQWfJ5d/yh9hYPjyyC10hj/Csm
         LR9tX+zz0NWbh8c3xoFs7H8QZwAmk4u5tNniCMZfYZob2EyTj7EiPNFLUadLjJVzKnmG
         yx7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366373; x=1797971173;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bM31NJOmnDob92bl9pNAZgqujykEsJ+IAOGkE0Smo+A=;
        b=NWEYFEp0r4uzc1ZVIWTgeKM90x9okmYBbBM5NmlvaQGooAiPz1/4jhYSxCIwrFvYRe
         y9M80YT9o+zWfKOZ0PyjSH287MEjlu6zsShsb3zev0FzqbuIVRfCONseiVFmrrJm/yxB
         ipzVbQFjwszB8Ob+qE/MCvHUP9Nl/WqFuGAHnD/BsbWBzkTwITGndH7X7fXobLVnEuOd
         FwRxsu8KoIKMWnxE49xiO3q/eeEqcoG5FlA9FH9yByQosfr9TI4YKVT1bNmKcuvJSJn3
         eW2OWF3TEl4WOGvFCE87MOga5Od90MlPeNUoGtjh+WuI6uLdq9ZnvzeRCKV+J73L6k2b
         XjFw==
X-Forwarded-Encrypted: i=1; AL+hErGrZHYjnhW0jT8mwsDn39aj35Ju4Np15kEIagWEkZ5dl6vAsSX9G4K5Ioax05ENQQ6MWWU3QyTU/jQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8NOVilZLfJFfWVnVru5qlVrqHWbX30YCtjWOJcieDJf+OHTQ2
	n3smABXm0dMhtJ3wouKL9PQ37QRNhVR6FtUMWPenRgS3kq83A++SxLVtNPLTOQCdH3nYuaxqlmF
	D0vw1
X-Gm-Gg: AZFdTZfAeB9nlmm0MsdrmraCLX9U3PSPV/TxMaoDbFC4Rz/xU3Zra0qfPo5+B7zjpfy
	6uW+WZ4lWDa49seI3rDg+P4lhEqwKJCk0ay6c+3k2vd+YCBMhOlu3tzf3N27aXdSjWemJ4wJgVl
	C9e1h/nm9OXltRCnxYCnRG/iEolHDqAVZNw2rtF9mF0yuFg777N3dZrRoDI8jXYkXZbRBL38p0H
	Tj/k4ST/XDlhg3hgnb4CV6bvGKVItqfEh2Knxtk75v/4jY3KdwYq3hTDQTFlWdz86/b0S9iZYiF
	HswVXl2F85YRDUvWJ73sgX59p/evISoSkN569mAWswc/XmL/90zdXC1Jil6t0fo+ZvhzCvbpr+M
	THhj8Ta//MJB2b9OdNNZ59t+gFuIKewWckh+Hs94j2xRIY5GOdPzqXUFk2SwAcmQA3gJhMQIbaZ
	wlm5/JO59hJm8xiFGzhrOCWFZcyE1walm+tz/VhPQsyIdpX8Qa5QkfRfpGRn1/Zml9EBHnzJkv1
	0zZ+2Eo2k4lzel/mozd1b8Dpu/1MBd5oXdO/ux1JKy/LZ6Riz2vyjCYrPU9+DPhmwhGwXDy1bzi
	zfdTyTr+l/IL0gFFDSg7TR0lsvt8a8hf0qtNfFCjvfrlyxXxp7+4cyFDp6Gu7anhUYLjl/duwhS
	tQbGr7Q==
X-Received: by 2002:a05:620a:a20d:b0:94c:92aa:f9d8 with SMTP id af79cd13be357-94d4791c02bmr48634985a.78.1797366373033;
        Tue, 15 Dec 2026 12:26:13 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bda88sm2935496d6.5.2026.12.15.12.26.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:26:12 -0800 (PST)
From: Gregory Price <gourry@gourry.net>
Date: Tue, 15 Dec 2026 15:25:48 -0500
Subject: [ndctl PATCH v2 2/7] daxctl: online whole-device memory atomically
 when available
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-2-59b50af82a41@gourry.net>
References: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-0-59b50af82a41@gourry.net>
In-Reply-To: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-0-59b50af82a41@gourry.net>
To: nvdimm@lists.linux.dev
Cc: Alison Schofield <alison.schofield@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, linux-cxl@vger.kernel.org, 
 "Gregory Price (Meta)" <gourry@gourry.net>
X-Mailer: b4 0.17-dev

When the kernel provides daxX.Y/state, online a fully offline device
by writing the online policy to it rather than onlining each block.
This avoids racing other agents (udev, auto-online) that online blocks
as they appear. The kernel only onlines from 'unplugged', so a device
in 'offline' is unplugged first; if that fails (e.g. no memory
hotremove support), the device is unchanged and is onlined per-block.
If the re-add after that unplug fails, the device is left unplugged
and daxctl says so; running online-memory again retries the re-add.

--no-movable writes 'online_kernel' rather than 'online': with
memory_hotplug.online_policy=auto-movable, 'online' lets the kernel
place the memory in ZONE_MOVABLE, which the per-block path would have
rejected.

Memory onlined by another agent is left alone: the 'offline' case
re-checks that no block is online before unplugging, and losing a
racing online falls back to the per-block path. A small window remains
between that check and the unplug.

The per-block path now fails when the device has no memory blocks,
rather than reporting zero sections already online.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 daxctl/device.c | 106 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 106 insertions(+)

diff --git a/daxctl/device.c b/daxctl/device.c
index 47942f1..ade71ba 100644
--- a/daxctl/device.c
+++ b/daxctl/device.c
@@ -510,10 +510,100 @@ static const char *parse_device_options(int argc, const char **argv,
 	return device;
 }
 
+static int dev_online_memory_atomic(struct daxctl_dev *dev,
+		struct daxctl_memory *mem, enum daxctl_kmem_state state)
+{
+	const char *devname = daxctl_dev_get_devname(dev);
+	enum daxctl_kmem_state target;
+	int num_sections, num_on, rc;
+
+	/* 'online' would let the kernel's online_policy pick the zone */
+	if (param.no_movable)
+		target = DAXCTL_KMEM_ONLINE_KERNEL;
+	else
+		target = DAXCTL_KMEM_ONLINE_MOVABLE;
+
+	if (state == DAXCTL_KMEM_OFFLINE) {
+		/*
+		 * Onlining requires 'unplugged'. Don't unplug memory another
+		 * agent onlined meanwhile (a small window remains).
+		 */
+		num_on = daxctl_memory_is_online(mem);
+		if (num_on < 0) {
+			fprintf(stderr, "%s: failed to determine online state: %s\n",
+				devname, strerror(-num_on));
+			return num_on;
+		}
+		if (num_on > 0)
+			return -EAGAIN;
+		rc = daxctl_dev_set_kmem_state(dev, DAXCTL_KMEM_UNPLUGGED);
+		if (rc < 0) {
+			/* unchanged (e.g. no hotremove support); go per-block */
+			if (param.verbose)
+				fprintf(stderr, "%s: unplug failed: %s\n",
+					devname, strerror(-rc));
+			return -EAGAIN;
+		}
+	}
+
+	rc = daxctl_dev_set_kmem_state(dev, target);
+	if (rc == -EBUSY) {
+		/* back off only if another writer onlined it */
+		switch (daxctl_dev_get_kmem_state(dev)) {
+		case DAXCTL_KMEM_ONLINE:
+		case DAXCTL_KMEM_ONLINE_KERNEL:
+		case DAXCTL_KMEM_ONLINE_MOVABLE:
+			return -EAGAIN;
+		default:
+			break;
+		}
+	}
+	if (rc < 0) {
+		fprintf(stderr, "%s: failed to online memory: %s\n",
+			devname, strerror(-rc));
+		if (state == DAXCTL_KMEM_OFFLINE)
+			fprintf(stderr,
+				"%s: device left unplugged; retry to recover\n",
+				devname);
+		return rc;
+	}
+
+	/* all sections should now be online */
+	num_sections = daxctl_memory_num_sections(mem);
+	if (num_sections < 0) {
+		fprintf(stderr, "%s: failed to get number of memory sections\n",
+			devname);
+		return num_sections;
+	}
+	if (num_sections == 0) {
+		fprintf(stderr, "%s: no memory sections present after online\n",
+			devname);
+		return -ENXIO;
+	}
+
+	num_on = daxctl_memory_is_online(mem);
+	if (num_on < 0) {
+		fprintf(stderr, "%s: failed to determine online state: %s\n",
+			devname, strerror(-num_on));
+		return num_on;
+	}
+	if (num_on < num_sections) {
+		fprintf(stderr, "%s: failed to online %d memory sections\n",
+			devname, num_sections - num_on);
+		return -ENXIO;
+	}
+	if (param.verbose)
+		fprintf(stderr, "%s: %d memory section%s onlined\n", devname,
+			num_on, num_on == 1 ? "" : "s");
+
+	return 0;
+}
+
 static int dev_online_memory(struct daxctl_dev *dev)
 {
 	struct daxctl_memory *mem = daxctl_dev_get_memory(dev);
 	const char *devname = daxctl_dev_get_devname(dev);
+	enum daxctl_kmem_state state;
 	int num_sections, num_on, rc;
 
 	if (!mem) {
@@ -522,6 +612,18 @@ static int dev_online_memory(struct daxctl_dev *dev)
 		return -ENXIO;
 	}
 
+	/*
+	 * Online a fully offline device atomically where supported.
+	 * -EAGAIN means another agent onlined memory, or the device
+	 * could not be unplugged first; go per-block.
+	 */
+	state = daxctl_dev_get_kmem_state(dev);
+	if (state == DAXCTL_KMEM_UNPLUGGED || state == DAXCTL_KMEM_OFFLINE) {
+		rc = dev_online_memory_atomic(dev, mem, state);
+		if (rc != -EAGAIN)
+			return rc;
+	}
+
 	/* get total number of sections and sections already online */
 	num_sections = daxctl_memory_num_sections(mem);
 	if (num_sections < 0) {
@@ -529,6 +631,10 @@ static int dev_online_memory(struct daxctl_dev *dev)
 			devname);
 		return num_sections;
 	}
+	if (num_sections == 0) {
+		fprintf(stderr, "%s: no memory sections present\n", devname);
+		return -ENXIO;
+	}
 
 	num_on = daxctl_memory_is_online(mem);
 	if (num_on < 0) {

-- 
2.56.1

