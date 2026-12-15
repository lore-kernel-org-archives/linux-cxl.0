Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366373;
	b=EuC+lsIMZ3IlFzxZwOAQCKxSEC6qsCcSLqKjLjk+45UB0/gO7sttnyc0VX0ZXtpZDj4Z
	 P+rfjoyZh2n5DoCcGohehtAnWG44/qxP17oAe9UH1LI/wxVU10RtXjTbxq19FJI6W7Y3F
	 QEiYjMd8aJnqR0dmhdOqLFR0Rj4heNm9FTKTj9NVYga4pG8z8hy7Z+iQBTum8pnNd8Ksq
	 T8PWt+UR8xhPCO0MzLrzT4jZMG62yc/138RYeieCpjpEHhGBljS3SH95fxJ0GS4sgjgTo
	 QMGKIIV9wnnIq4liH+5O9LeH3bW86eX9KWkA0CcFdfnhZonxPPLLg7/A38VxRc3toHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=gPyYXrekkkPqgDwBBbDk+a27xBJXgBoBfS9Ksrk1yrM=;
	b=jZh9N3ZZFaK4g1Plw2RW9BGjgQndqhRL9zYL7pLC+Sgy1uYChytZSm7ygYH3g4T2k751
	 z1V9vjocpTc0iVtr6pJZIUSuvqyqhhu4is+RhktOuytlWKxWmg0A8Uk1jAVS/P0R6Xz1d
	 ZLjbNJFTjHiIAAjQX0AsEVETlCJePtgYTOFHKmy9PsKQ5lE9/5LjhOT1KZwr+2RWunuip
	 g8b+ECpJHRAvH0pRvBADLRNpB9foUFtNk89UzMxcUAIh/Rgk18ZOw2DvIOUnD7aHbASb8
	 sD5K0Qxa+lFwqp7YaFxCn+SadpWSZwGVTm4l3eR5UYeJ7pm12rJenVI76C5+5JkQ9FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b="s/NM7k06";
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E1C0606A322
	for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 20:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E1C0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=s/NM7k06
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-924234c90b7so10652956d6.2
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 12:26:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797366372; x=1797971172; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gPyYXrekkkPqgDwBBbDk+a27xBJXgBoBfS9Ksrk1yrM=;
        b=s/NM7k0620m7SOUioGkBThBXWnW3n0hJKUti4A/Jp7hqi/uptemvay6/KyhSTMsFPp
         NC+WHAEDgouD5+m3Omp5jrcIyXfiuY1uwYsR7KKn80STB3yBWa2sUGQmhK1c75KkzRzO
         VNrUn2UT1oOTNb3e0F53s4OBAYYb3fKCILHx7UN1eERXC8VF092NKq35sBGEITOcdnI0
         GsjyyxRHq8M7A1dT07PhN7j/cX0kVQ/z71fwzSKNCfXik2P14g/ajrVn1hLU1sNJ7SoK
         c+sGUuTX7r23uQSWm5jlkOb8KLo65tdhwMjU3O8JhqpiwtZtoPkMQfbZHfYkyIgwIEAt
         WNuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366372; x=1797971172;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gPyYXrekkkPqgDwBBbDk+a27xBJXgBoBfS9Ksrk1yrM=;
        b=UtKxzfsfCtz7quLb17M5ft22QE+SK4ZQkQ3G0jY6VOFwgQqd9frmgt8nWo6H7UOa4p
         JKJahvhuLPQpijpYHx+z79Ro8KBfQsDisObuyg90/RlWs1buH/S643wxAhu3GUsRxp1P
         KoyEFDwdW73E0u4fS1QflwwnEGeZLvl3TIbwJVqm6gfvcMy4R/EzLaw3MrrKpvsroU7y
         X50q0824wQw63s/UPInQqR+eEDgHnbdhzkXfGSKDRi1c0aM99W4aXHak2p0JPas7t49t
         ZWzIbWVq2luQHbqSZ7TBadOJOhX2G+hRuEBuDHVmfnJto7QnTYiQu9ggSALAATpTc5ag
         k+QA==
X-Forwarded-Encrypted: i=1; AL+hErGUYMWLdzu1Zz04SMyxD9M1b1Ue1yJtbI80Dk2r9Fm5JcvxUitGmGT6+K42nzqRVPdGlHCETsZwsy4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlk1FidsOXJiLHHF3VBeXXZo9rDv/f6vg2HShMjI/silnLjF+l
	wzak+5BdEaEhPstgSge2mhe1ZAylPMs0RyQStCNHG2qftWc4/hFStoum3IVEeFs8ghQ=
X-Gm-Gg: AZFdTZdDIV7WzDHnoaThV4mCwLpHm2MOhkRr67B0Ky8qBamOGne7ScvPzbmjys6B5PZ
	863KICeP3c+SV8m70eB2Mc2TbwoeT7lCJ6r5FFBLTwb+5NfyKxCzK9CTVl4EgkW2h6lwludgbNv
	YGjpP0IT5vYy7fGZRrGQM+nqneH75hhWRe+0IpPb6yi8+scvLrvu0iceX6NjMp6rBk8P0+L3Otf
	98tRe9z25qqrCVqomL5ZWReUSQAbYcbzysZRw+i9LhS08uwx7NHKfbtyEXhO8mYDuR/NdAE2fEJ
	cVyy34RhK2funDSczNp+F9f0CcTvfdbefBHcDuMJMGeZNv1UHamm/k88eazWtvlTrShJUQAzLZO
	g2byBwgV17gaP8EuGKHMW9Oa9SzFRN4NrkqnNy1A0VecJGBEBuFTt+kYVGkCQqNmS2Hb4voACLk
	i85rjqF93YakhyLI2tHuuY4htI66rEfbr7uMvkmk4xfpCj6LzLAwaBRXIBpPlhMiQnSOpj/G3Cg
	F5DyQ1aRFHyNXL8DTA0HpELhjWrQbhDKPqlk0v/eokpvxf9jZ2C1SAowmKrNlk6bnyQ/rU9QEhj
	tYcaljO1R5T3gEKa+ttPUcsjIh5ntgJlBXCQJfRsxVpAcV69dfT3+Pr9GT9tKdnxUKQ+Ky9/MmO
	sr7yEsA==
X-Received: by 2002:ad4:5744:0:b0:921:dca4:f91c with SMTP id 6a1803df08f44-92435870b20mr8081466d6.31.1797366372488;
        Tue, 15 Dec 2026 12:26:12 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bda88sm2935496d6.5.2026.12.15.12.26.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:26:12 -0800 (PST)
From: Gregory Price <gourry@gourry.net>
Date: Tue, 15 Dec 2026 15:25:47 -0500
Subject: [ndctl PATCH v2 1/7] libdaxctl: add dax kmem atomic hotplug state
 accessors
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
Message-Id: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-1-59b50af82a41@gourry.net>
References: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-0-59b50af82a41@gourry.net>
In-Reply-To: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-0-59b50af82a41@gourry.net>
To: nvdimm@lists.linux.dev
Cc: Alison Schofield <alison.schofield@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, linux-cxl@vger.kernel.org, 
 "Gregory Price (Meta)" <gourry@gourry.net>
X-Mailer: b4 0.17-dev

Recent kernels add /sys/bus/dax/devices/daxX.Y/state to dax_kmem
devices for atomic whole-device hotplug. It reads 'unplugged',
'offline', 'online', 'online_kernel' or 'online_movable', and accepts
all but 'offline'.

Add an enum and get/set accessors for it. The getter returns
DAXCTL_KMEM_UNKNOWN when the attribute is absent, so callers can fall
back to per-block operations.

Reviewed-by: Alison Schofield <alison.schofield@intel.com>
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 daxctl/lib/libdaxctl-private.h |  9 +++++++
 daxctl/lib/libdaxctl.c         | 59 ++++++++++++++++++++++++++++++++++++++++++
 daxctl/lib/libdaxctl.sym       |  6 +++++
 daxctl/libdaxctl.h             | 18 +++++++++++++
 4 files changed, 92 insertions(+)

diff --git a/daxctl/lib/libdaxctl-private.h b/daxctl/lib/libdaxctl-private.h
index 5827476..04f6873 100644
--- a/daxctl/lib/libdaxctl-private.h
+++ b/daxctl/lib/libdaxctl-private.h
@@ -58,6 +58,15 @@ static const char *state_strings[] = {
 	[MEM_ZONE_MOVABLE] = "online_movable",
 };
 
+/* dax_kmem daxX.Y/state strings */
+static const char *kmem_state_strings[] = {
+	[DAXCTL_KMEM_UNPLUGGED] = "unplugged",
+	[DAXCTL_KMEM_OFFLINE] = "offline",
+	[DAXCTL_KMEM_ONLINE] = "online",
+	[DAXCTL_KMEM_ONLINE_KERNEL] = "online_kernel",
+	[DAXCTL_KMEM_ONLINE_MOVABLE] = "online_movable",
+};
+
 /**
  * struct daxctl_region - container for dax_devices
  */
diff --git a/daxctl/lib/libdaxctl.c b/daxctl/lib/libdaxctl.c
index e56772d..df19c45 100644
--- a/daxctl/lib/libdaxctl.c
+++ b/daxctl/lib/libdaxctl.c
@@ -1884,3 +1884,62 @@ DAXCTL_EXPORT int daxctl_dev_has_online_memory(struct daxctl_dev *dev)
 	else
 		return 0;
 }
+
+DAXCTL_EXPORT enum daxctl_kmem_state daxctl_dev_get_kmem_state(
+		struct daxctl_dev *dev)
+{
+	struct daxctl_ctx *ctx = daxctl_dev_get_ctx(dev);
+	char *path = dev->dev_buf;
+	int len = dev->buf_len;
+	char buf[SYSFS_ATTR_SIZE];
+	int i;
+
+	if (snprintf(path, len, "%s/state", dev->dev_path) >= len) {
+		err(ctx, "%s: buffer too small!\n",
+				daxctl_dev_get_devname(dev));
+		return DAXCTL_KMEM_UNKNOWN;
+	}
+
+	/* absent on older kernels */
+	if (sysfs_read_attr(ctx, path, buf) < 0)
+		return DAXCTL_KMEM_UNKNOWN;
+
+	for (i = DAXCTL_KMEM_UNPLUGGED; i <= DAXCTL_KMEM_ONLINE_MOVABLE; i++)
+		if (strcmp(buf, kmem_state_strings[i]) == 0)
+			return i;
+
+	dbg(ctx, "%s: unrecognized kmem state '%s'\n",
+			daxctl_dev_get_devname(dev), buf);
+	return DAXCTL_KMEM_UNKNOWN;
+}
+
+DAXCTL_EXPORT int daxctl_dev_set_kmem_state(struct daxctl_dev *dev,
+		enum daxctl_kmem_state state)
+{
+	struct daxctl_ctx *ctx = daxctl_dev_get_ctx(dev);
+	char *path = dev->dev_buf;
+	int len = dev->buf_len;
+
+	switch (state) {
+	case DAXCTL_KMEM_UNPLUGGED:
+	case DAXCTL_KMEM_ONLINE:
+	case DAXCTL_KMEM_ONLINE_KERNEL:
+	case DAXCTL_KMEM_ONLINE_MOVABLE:
+		break;
+	/* 'offline' is read-only */
+	case DAXCTL_KMEM_OFFLINE:
+	case DAXCTL_KMEM_UNKNOWN:
+	default:
+		dbg(ctx, "%s: invalid kmem state %d\n",
+				daxctl_dev_get_devname(dev), state);
+		return -EINVAL;
+	}
+
+	if (snprintf(path, len, "%s/state", dev->dev_path) >= len) {
+		err(ctx, "%s: buffer too small!\n",
+				daxctl_dev_get_devname(dev));
+		return -ENXIO;
+	}
+
+	return sysfs_write_attr(ctx, path, kmem_state_strings[state]);
+}
diff --git a/daxctl/lib/libdaxctl.sym b/daxctl/lib/libdaxctl.sym
index 43dd60b..d247542 100644
--- a/daxctl/lib/libdaxctl.sym
+++ b/daxctl/lib/libdaxctl.sym
@@ -113,3 +113,9 @@ global:
 	daxctl_dev_get_mode;
 	daxctl_dev_is_system_ram_mode;
 } LIBDAXCTL_10;
+
+LIBDAXCTL_12 {
+global:
+	daxctl_dev_get_kmem_state;
+	daxctl_dev_set_kmem_state;
+} LIBDAXCTL_11;
diff --git a/daxctl/libdaxctl.h b/daxctl/libdaxctl.h
index 7ec159e..e2812cc 100644
--- a/daxctl/libdaxctl.h
+++ b/daxctl/libdaxctl.h
@@ -77,6 +77,24 @@ int daxctl_dev_get_target_node(struct daxctl_dev *dev);
 int daxctl_dev_will_auto_online_memory(struct daxctl_dev *dev);
 int daxctl_dev_has_online_memory(struct daxctl_dev *dev);
 
+/*
+ * dax_kmem whole-device hotplug state (daxX.Y/state). UNKNOWN means the
+ * attribute is absent (older kernel, or device not bound to kmem) or
+ * reports a state this library does not recognize.
+ */
+enum daxctl_kmem_state {
+	DAXCTL_KMEM_UNKNOWN = -1,
+	DAXCTL_KMEM_UNPLUGGED = 0,
+	DAXCTL_KMEM_OFFLINE,
+	DAXCTL_KMEM_ONLINE,
+	DAXCTL_KMEM_ONLINE_KERNEL,
+	DAXCTL_KMEM_ONLINE_MOVABLE,
+};
+
+enum daxctl_kmem_state daxctl_dev_get_kmem_state(struct daxctl_dev *dev);
+int daxctl_dev_set_kmem_state(struct daxctl_dev *dev,
+		enum daxctl_kmem_state state);
+
 struct daxctl_memory;
 
 enum daxctl_dev_mode {

-- 
2.56.1

