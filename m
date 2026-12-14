Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217494;
	b=ofA+WpnMTOlCRQEoyYigLzq1xkalIXKeSRI6elKE+Fi4lRDJa6ND9rrm5Yzk/1yPAGKD
	 ln4FvxrPNX/RU9T3Fhz3pDH9v2eGs+ogppStRPVpAprtYu8ZLBYNddu63vm6H0PWPWY3s
	 IVAido3/cVxd21h7e0F5TusGB02yI0mcIBuKiux1axOyaUnkWW6dPIhFHc3f+inqAJsKS
	 QwbNM0fK6GJrb75YnE2sNPV0JEA1DJ4fxA39nWnrobAndEAqGtEJnjUCIvftHGtFCz0Uo
	 Vzx+nLAH4m6rVZIwu7EDM4B84hbikv99EBR5lqJKCNadM6MDm1qzAsWQ93owXrl3UWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=cBbSQs64D/LySD5c9OlqmD+LDyihHaW5PZd80PnskOs=;
	b=TwDqCq91GJjOnptPr/mbwlVDPXONf83RTzqwSNzYgdKXBY2IZxYs5hrSPzaTG0gWUVIm
	 cL8mXJcsuVmSf9OpsTIvqvOKUOunp61bvVQCl++C2OX661/quH3FHaXBi/PP2WvcFLCSA
	 7kbaMXTfgEPnI7FTdpMXIhWSosCu2Nl77xIC1zrVz0yBaKL62ggaGO/8XwgedRul2fV79
	 69iQj70YNKNdPbpPyKat9OGbDqhX8lOOT84bBAnvuBa/UTdDQYaGrX9NX5vm/Yl4r4bOd
	 eNKKwu6ANJDOQs2W/Q44oGHCCQF+fPcjUKIrURP9y02Oukut2WMBVYDIIZvSAOWKfdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ktC3qmX5;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3637B606A6A6
	for <linux-cxl@vger.kernel.org>; Mon, 14 Dec 2026 03:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3637B606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ktC3qmX5
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71addb06a78so2802852eaf.3
        for <linux-cxl@vger.kernel.org>; Sun, 13 Dec 2026 19:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797217493; x=1797822293; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cBbSQs64D/LySD5c9OlqmD+LDyihHaW5PZd80PnskOs=;
        b=ktC3qmX5BX45y0AzocJwngJ5wu7qzlEFHjZ9Kvylf+Fo947Rcww5Ckk+jD3a/q4XEy
         sUGU3yVAvjy0ijnZg28jzcvcxm2SkRB4jVy/hgr8BCVrPpcE99DkmMncSE5HAw9RdvZE
         dBY9NbEMTSWbr91k4FswY5eY5mEmXSrd+4GhJWPQOd2IEzN4Ol8fhLYcEi0/ChnFFA+h
         09LR243RG24WRGumfrMCpWLToLNr7oNMJViUyjkL9kxfSdgSbrLpG5RcgxamQ9cc6HYD
         dDVnuExOAqnDKHMVRUlU4g9W+VyhFjOiGbhw8lQLZ8a6fW8CCkuj38WFWdIm3M06c3fH
         V1lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217493; x=1797822293;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cBbSQs64D/LySD5c9OlqmD+LDyihHaW5PZd80PnskOs=;
        b=FgIgn1O9XnTLKgJQ+4DHjJBNByhF/e8MO77P9OUvNXggdsJ2jZvDU00A1uW1msniSc
         yE6jTDVg1w0u2cM2iCm4FKPc7SDBb7sjy5ZAO/9bippwdOXrsTuxRa05KiDgJJ95f8HD
         GLZvAOZ2fV9ZKgrt9aq7XDM5xIHbe0EUKanHoB9VFF+VD2prtSdI+heHEwFrTuh4Nc+k
         7ZHSWyviDHMFoOYuyl4gbNH64foGAsrrsh26PEzgAKVZfQ5Ljpsdy4TWQC4lRu6M8K7b
         CvigNjRbfVayVORiCPkIBSOFAs1+EIh6FcoehTj7hmTKM9vW5um9P6II38w+In+t4PvI
         +NtA==
X-Forwarded-Encrypted: i=1; AL+hErFjuQjCg8SWpYslDM2gns0plIXVU9SUyqt+9M+G1QXu0EMfsEpLcuD7aKwkMLFHZO3dcfr/K9PBjMQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/LzEbo0ruR44pMcXuTynw/4XglNNbQfPAE8rXri04f69cbifv
	hxs9d4AiOu9umvEIWD2vhsXVI+5Hy68Tz5plFcsQqEo0yhWPTGISeZTG1rJ5YqK5v4zW6VkIlp8
	1NZwhkx+g1ZS6CSfKAkORvXgCzw==
X-Received: from iosq1.prod.google.com ([2002:a5d:87c1:0:b0:9ea:8efb:92f7])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:c91:b0:71b:800d:8201 with SMTP id 006d021491bc7-71c5fc500damr4871975eaf.77.1797217492931;
 Sun, 13 Dec 2026 19:04:52 -0800 (PST)
Date: Mon, 14 Dec 2026 03:04:43 +0000
In-Reply-To: <20261214030448.2826328-1-souravpanda@google.com>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261214030448.2826328-3-souravpanda@google.com>
Subject: [PATCH 2/7] libnvdimm: add a discard operation to nd_region
From: Sourav Panda <souravpanda@google.com>
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, souravpanda@google.com, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

A pmem region has a flush callback that its provider fills in.  Add a
discard callback next to it, for providers that can give the backing of
part of the region back, together with the alignment that the provider
requires of a discarded range.

Callers use nvdimm_discard().  It returns -EOPNOTSUPP for a region
without the callback, and checks that every range lies inside the region
and is aligned to the granularity before it calls the provider.  A
discarded range reads back as zeroes.

virtio-pmem implements the callback in a later patch, and device-dax
calls nvdimm_discard() after that.  pmem.c could use the same hook for
REQ_OP_DISCARD.

Signed-off-by: Sourav Panda <souravpanda@google.com>
---
 drivers/nvdimm/nd.h          |  3 +++
 drivers/nvdimm/region_devs.c | 45 ++++++++++++++++++++++++++++++++++++
 include/linux/libnvdimm.h    | 19 +++++++++++++++
 3 files changed, 67 insertions(+)

diff --git a/drivers/nvdimm/nd.h b/drivers/nvdimm/nd.h
index ed69dea5b75fd..8547b27f3f8d4 100644
--- a/drivers/nvdimm/nd.h
+++ b/drivers/nvdimm/nd.h
@@ -421,6 +421,9 @@ struct nd_region {
 	struct nd_interleave_set *nd_set;
 	struct nd_lane *lane;
 	int (*flush)(struct nd_region *nd_region, struct bio *bio);
+	int (*discard)(struct nd_region *nd_region, const struct range *ranges,
+		       unsigned int nr);
+	u64 discard_granularity;
 	struct nd_mapping mapping[] __counted_by(ndr_mappings);
 };
 
diff --git a/drivers/nvdimm/region_devs.c b/drivers/nvdimm/region_devs.c
index 09842ca681107..f248f1f61010a 100644
--- a/drivers/nvdimm/region_devs.c
+++ b/drivers/nvdimm/region_devs.c
@@ -1045,6 +1045,11 @@ static struct nd_region *nd_region_create(struct nvdimm_bus *nvdimm_bus,
 		nd_region->flush = ndr_desc->flush;
 	else
 		nd_region->flush = NULL;
+	if (ndr_desc->discard &&
+	    nvdimm_discard_granularity_valid(ndr_desc->discard_granularity)) {
+		nd_region->discard = ndr_desc->discard;
+		nd_region->discard_granularity = ndr_desc->discard_granularity;
+	}
 
 	device_initialize(dev);
 	lockdep_set_class(&dev->mutex, &nvdimm_region_key);
@@ -1173,6 +1178,46 @@ int nvdimm_has_flush(struct nd_region *nd_region)
 }
 EXPORT_SYMBOL_GPL(nvdimm_has_flush);
 
+/**
+ * nvdimm_discard - return the backing store of physical ranges to the provider
+ * @nd_region: pmem region
+ * @ranges: physical address ranges (inclusive end), each inside the region
+ * @nr: number of ranges, 1..ND_DISCARD_MAX_RANGES
+ *
+ * Return: 0 on success, -EOPNOTSUPP if the provider cannot discard,
+ * -EPERM if the region is read-only, -EINVAL for a range that is outside
+ * the region or not aligned to nd_region->discard_granularity, or the
+ * provider's error.
+ */
+int nvdimm_discard(struct nd_region *nd_region, const struct range *ranges,
+		   unsigned int nr)
+{
+	struct range region = {
+		.start = nd_region->ndr_start,
+		.end = nd_region->ndr_start + nd_region->ndr_size - 1,
+	};
+	u64 gran = nd_region->discard_granularity;
+	unsigned int i;
+
+	if (!nd_region->discard)
+		return -EOPNOTSUPP;
+	if (nd_region->ro)
+		return -EPERM;
+	if (!nr || nr > ND_DISCARD_MAX_RANGES || !nd_region->ndr_size)
+		return -EINVAL;
+	for (i = 0; i < nr; i++) {
+		const struct range *r = &ranges[i];
+
+		if (r->start > r->end || !range_contains(&region, r) ||
+		    !IS_ALIGNED(r->start - region.start, gran) ||
+		    !IS_ALIGNED(range_len(r), gran))
+			return -EINVAL;
+	}
+
+	return nd_region->discard(nd_region, ranges, nr);
+}
+EXPORT_SYMBOL_GPL(nvdimm_discard);
+
 int nvdimm_has_cache(struct nd_region *nd_region)
 {
 	return is_nd_pmem(&nd_region->dev) &&
diff --git a/include/linux/libnvdimm.h b/include/linux/libnvdimm.h
index d929d83abf3be..9b54349d164b6 100644
--- a/include/linux/libnvdimm.h
+++ b/include/linux/libnvdimm.h
@@ -124,6 +124,7 @@ struct nd_mapping_desc {
 };
 
 struct bio;
+struct range;
 struct resource;
 struct nd_region;
 
@@ -149,6 +150,15 @@ struct nd_region_desc {
 	int memregion;
 	struct device_node *of_node;
 	int (*flush)(struct nd_region *nd_region, struct bio *bio);
+	/*
+	 * Optional: return the backing store of @nr physical ranges to the
+	 * provider (e.g. a virtio-pmem host punches holes in the backing
+	 * file).  Subsequent reads of the ranges return zeroes.
+	 * @discard_granularity must be a power-of-2 byte alignment >= PAGE_SIZE.
+	 */
+	int (*discard)(struct nd_region *nd_region, const struct range *ranges,
+		       unsigned int nr);
+	u64 discard_granularity;
 };
 
 struct device;
@@ -310,6 +320,15 @@ u64 nd_fletcher64(void *addr, size_t len, bool le);
 int nvdimm_flush(struct nd_region *nd_region, struct bio *bio);
 int generic_nvdimm_flush(struct nd_region *nd_region);
 int nvdimm_has_flush(struct nd_region *nd_region);
+/* Maximum number of ranges accepted by one nvdimm_discard() call */
+#define ND_DISCARD_MAX_RANGES 64
+static inline bool nvdimm_discard_granularity_valid(u64 gran)
+{
+	return gran >= PAGE_SIZE && gran <= S64_MAX && !(gran & (gran - 1));
+}
+
+int nvdimm_discard(struct nd_region *nd_region, const struct range *ranges,
+		   unsigned int nr);
 int nvdimm_has_cache(struct nd_region *nd_region);
 int nvdimm_in_overwrite(struct nvdimm *nvdimm);
 bool is_nvdimm_sync(struct nd_region *nd_region);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

