Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366375;
	b=N+6f++V/nOGr3GsW2MIVdM6F6QwT8tZhrm3o6eghZ2nGkBoU8RT4i+cJDd8+0oxRk9O8
	 OzwShc/0DNIq47J+HGlI4lkfBNM0WmzcaIVve99hKfrr7PKfolwXaqngRk5fgURfU7G9M
	 nJJgynG9eUTJ6q3EqKoFjPq0ndpUxA2XKQhFJpc/oAs1+KfkzNGOyFnbmztjLVGo/OcGB
	 0SuFgksrQV4jRNkMmXFT+QGZdvOycl6WmC2jkbODMX6R0uoKH0aYXJI821BNUntAMVNGv
	 RDdLqucTz8XXA6Fv3ulk8q/ngXR+z4yXJMVRndMixGCwX9Zwl3leurmr065fge5vmeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=UG4mqxaEmLbJn321aWuTo0Lr7zmq7YaG8Z6INcPU52w=;
	b=PRMzVhMFXBPQr/o+4FUjDKffbviP1nglH9I3pxMbhzlk4Ge/LyMsgiVHZn2nrh7SiE7X
	 3ug8WHCpF+7Jcp2J996KKToDLFFfwnv5ug4A+zWJD5nGcSUuhofQaSQcxjkB0HwM3Z+IU
	 F3ekLh5TMexkrwz8t6oV667QPEtoKVnp3NHLK+OK76smLwtrSJFqufLUDH9aJYJW7Dy8o
	 xA11LFlG4PlM1BsrUaMzqnied3VwWHK/3xY9Q6hs0Lyse9E8ZmhwuAX+3Tm0nRMcIVxnj
	 gtzHFhtPdtg225poXqbBS2Jsnf4SIwzcdTBi/vi8J6I8elqorfmkbVDsTcL8vn703hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b="uOOS//KE";
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6A4C606A32C
	for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 20:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6A4C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=uOOS//KE
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55fc7e8596fso12955991cf.0
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 12:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797366374; x=1797971174; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UG4mqxaEmLbJn321aWuTo0Lr7zmq7YaG8Z6INcPU52w=;
        b=uOOS//KEk7vpky792cAQPPKoSsE6Myp0fG8GV1OzsGbh03wmRYUH0D8ATIK1ThxuBF
         EBUUt27Bwlb8JzrIRoFg56mRYfWFz+phN9Z1aeAAca8r/QEwLehtJMaUGynGC8AiMQLI
         nWG5DG7hFa+3aq+jrJ6kSiJRfqka31j1E1GIZs9bqKB5AG7u4XvP+R8Yc6kssPPgRZnw
         Piv5mLZIYl3sWObQu97E5Bc2J93Q+ttAd7Sdis7bxXRCobm6vuXDtv8tqiAGMmDjCQdR
         KYuCs3OpTyn4sbW+QkuMvKnn76z6YCsqUTwpIZd9rv/1fz7bjnx7/t8WdRk4kXABZB9G
         2F8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366374; x=1797971174;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UG4mqxaEmLbJn321aWuTo0Lr7zmq7YaG8Z6INcPU52w=;
        b=raaLonesLfkjw8ThKBFC+057nsHRhKrkvbXAz4tDbmRvwAOwPIKZwQJozSx1s+gdg1
         wIyJgRgxecdabyj+iJ5iFlruu67cUfo3bpDU1MbeY/xwkDBLYQ795/ReEJPm5MCwUzD3
         Vr8NxmZSWqim0wd2kZI5P9dH6zBp1JkdY2KAqNPhzhBeqR+hzAnnc/Ot+B1dW7PnsSCK
         Em9kM6ef7ShqxaogCCgPtU/xG2rJ9TsN+jKNF0QpH4svvYpMJKwRnKHTB3yKRIcr5sB3
         KSypg49Fqe70wRmucHFsuQxRfI+6A6osFAVBjrptefEIbmIun3TS9FoqiKVJH73kmDi/
         4iaw==
X-Forwarded-Encrypted: i=1; AL+hErEKbZwCWzw40ikbWKFJiGLOUcQCmgRLKESxDkTGtljgpTs609C8HnUsMAcxsPvaiqcKn8yR+pKR1Dw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFO6SnTUqX4G9JfAnUUKO0ps65dkpqT0hqmzgAY5Qrmn1WXhlV
	pwIYsWwAtCkgGPV4xOyC5BI78UXMROQZHH29B49jsX/ON2avXqYvP2IEjf3K4eO83cQ=
X-Gm-Gg: AZFdTZduvE9r45+rLHptC/VnW+l2TXfmqShaV7iSo4+7Tg9ztWmz+sj3FQYrDFSPCnx
	3EReskpJVeNWo4Uc9r1iwPMcHvMq041y+/ECLzNKJlawBPNIR0lXilqhEklYafwt4/c0LtIfIih
	/cX/sCCwu/aGjeQMxU9DY1QYMhi9DlgDURSztCNl0y+Iz9gCk/RWZ6C/M6rQIYOrk4x4fXCT68K
	JkOTy00xp+/AMx1BzsMhdqLk1pqsJj8QqNjpZCpebT3cFS/Ph5wvy14vOmFbmxoreOt8zroNGxN
	pkt4ObSVggymw8SSdNllRggUBAyuBKD3ZuzleHaPSfJQ+n006HnfuFYzaWRRelTu1uBrtVdtt18
	aIzQNZ9fRkvvh1SnSq4qpzPQ3aoSY3AeCCgq0vB7swJnF5c49Dr2/9UQF0nRuFggUjqiL5Dw1B8
	Z0bgq/9zDIa8xkvN48Y8UNpN8LEttTz9WbZCjmhNW/h4HdBIDvT9ksbOHdQhnVLM8GQef7mpmPL
	KnM2kuHDjlpOJow9iF/1xaq5flAX/cHyLMHV5q6wrZ/lv1HwWWAN0roOfAr+Ibw3pX7BzCaiuju
	+ptbdlMnTMTYLuujK2UvKaJpC/RmOsv+tXtKDb8bSIUgXQQ40qr5ptuhA/RtRDJSOT9IRw4sAqP
	KhzzkIuY=
X-Received: by 2002:a05:622a:1a96:b0:55f:2513:fa33 with SMTP id d75a77b69052e-5603dd9e4bemr9482911cf.42.1797366374019;
        Tue, 15 Dec 2026 12:26:14 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bda88sm2935496d6.5.2026.12.15.12.26.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:26:13 -0800 (PST)
From: Gregory Price <gourry@gourry.net>
Date: Tue, 15 Dec 2026 15:25:50 -0500
Subject: [ndctl PATCH v2 4/7] daxctl: unplug memory atomically when
 reconfiguring to devdax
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
Message-Id: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-4-59b50af82a41@gourry.net>
References: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-0-59b50af82a41@gourry.net>
In-Reply-To: <20261215-daxctl-use-dax-kmem-atomic-whole-device-v2-0-59b50af82a41@gourry.net>
To: nvdimm@lists.linux.dev
Cc: Alison Schofield <alison.schofield@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, linux-cxl@vger.kernel.org, 
 "Gregory Price (Meta)" <gourry@gourry.net>
X-Mailer: b4 0.17-dev

'reconfigure-device -m devdax' on a system-ram device offlines its
memory (with --force) and then unbinds kmem, whose remove path calls
remove_memory() on each range. If another agent onlines a block between
the offline and the unbind, remove_memory() fails and the range stays
in use until reboot.

When the kernel provides daxX.Y/state, unplug the device before the
unbind: always with --force, and without it only when no block is
online, keeping the refusal to reconfigure a device with online memory.
A block onlined between that check and the unplug is offlined and
removed with the rest rather than left behind. If the unplug fails,
fall back to the per-block path.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 daxctl/device.c | 29 ++++++++++++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/daxctl/device.c b/daxctl/device.c
index cd26de2..7dcb5e4 100644
--- a/daxctl/device.c
+++ b/daxctl/device.c
@@ -914,6 +914,33 @@ static int reconfig_mode_system_ram(struct daxctl_dev *dev)
 	return dev_online_memory(dev);
 }
 
+/*
+ * Unplug before kmem is unbound so no agent can online a block in between.
+ * Without --force only a fully offline device is unplugged; a block onlined
+ * after that check is offlined by the unplug.
+ */
+static bool try_unplug_memory(struct daxctl_dev *dev,
+		struct daxctl_memory *mem)
+{
+	const char *devname = daxctl_dev_get_devname(dev);
+	enum daxctl_kmem_state state;
+	int rc;
+
+	state = daxctl_dev_get_kmem_state(dev);
+	if (state == DAXCTL_KMEM_UNKNOWN)
+		return false;
+	if (state == DAXCTL_KMEM_UNPLUGGED)
+		return true;
+	if (!param.force && daxctl_memory_is_online(mem) != 0)
+		return false;
+
+	rc = daxctl_dev_set_kmem_state(dev, DAXCTL_KMEM_UNPLUGGED);
+	if (rc < 0 && param.verbose)
+		fprintf(stderr, "%s: unplug failed: %s\n", devname,
+			strerror(-rc));
+	return rc == 0;
+}
+
 static int disable_system_ram_device(struct daxctl_dev *dev)
 {
 	struct daxctl_memory *mem = daxctl_dev_get_memory(dev);
@@ -925,7 +952,7 @@ static int disable_system_ram_device(struct daxctl_dev *dev)
 		return 1;
 	}
 
-	if (param.force) {
+	if (!try_unplug_memory(dev, mem) && param.force) {
 		rc = dev_offline_memory(dev);
 		if (rc < 0)
 			return rc;

-- 
2.56.1

