Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356651;
	b=EkLnXZTAzghtPiWToBRASfIkwoozcFrb6p+xPDnlD1hqjs0sq88cA1O6NkCmL57jjZJs
	 em+JjWUFKscbNjY8jg4k1P6uFDYAJ12uQZsGhb5/wJk0OsHriYy434XRaKpO052wID/gT
	 +VFtYjt5O6JHl3FDNwdsHUC4+fmJzwso3BRnjGfuaMfIT9cSQQ50g5m6VHBjDqnBSrk4E
	 ZjJ7fmxRrrIN1EuvlcJZqBwSSUS21c8Oq73s7yZySHAUrOB6XmjR+05BLyY3SnMFpg1+Y
	 4SmkJZy1KPqAYn7OITFyDagT9vdXkUfxwbRl9YR0Lv5mgB6EBDbPRRZXxrEKJPY0o3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mwN2UTWRYbtjPClCgVBhgzMyKTUQLeiYIMB0+s+ob2U=;
	b=uZgg903nQk1GWIp2Ner1PJ99+1OdME2UR3AA7+enP0s6/rm4NEGAs/2x7uyAuv20qwSR
	 uWiGEU1P818YiAfp6pxP+6BrfWEt1MQYK9IQ/AsB+gnsNrpfQclJm8Qk02CgzCW9XaOS1
	 iccCabrE1RGAxCrcIQtJXcnYXGi7iUeupobhdHWIHKpprpstutTYRTmEGB1MzF8Fhk8jc
	 bBLm5imG9IKzTv2NacxMk74sfqvS4l8kWlz/X15wAjeWO5lNlwrl5cBM2S1+8y2XUq6US
	 0ufHcYGJsiJQ/nD15hybfjr/oEhdk9pHbjJI8ny1GpO++Jb/ze0xEjLZpCaWQX/h6+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=E7ydsBA8;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C599E606A686
	for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 17:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C599E606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=E7ydsBA8
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5361e313e63so9401471cf.3
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 09:44:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797356649; x=1797961449; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mwN2UTWRYbtjPClCgVBhgzMyKTUQLeiYIMB0+s+ob2U=;
        b=E7ydsBA8nrrXhSARDLi78tqFOiz9M7k25UcvSX/ysD10p8QWdIfSRiq6Ed2INV41iS
         L1Q0+1tNSBMiAIAAzb8G3jjHc4roF366ZF+DCFrICIKZZK0+LGSyddrwktF264VFr784
         d42cpKijyiYeFEtH8rV+/odSTu2moHcJ7fToAuaTembaVYq7aNvBblw68u5nhBsJf57X
         aAuKVLQT18RYdlUFd2oPtK4pTM33cWv02evaxH8zSrnzWVe51QChuqQ2gerDU+lhd8fM
         6Xe4xbPHWB2iirS+PzIceja2VtwK4Vr4H/b/NjRH9V86TSCSWQrOJ/W7m3T1fyPKlMjv
         Nq9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797356649; x=1797961449;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mwN2UTWRYbtjPClCgVBhgzMyKTUQLeiYIMB0+s+ob2U=;
        b=v+UNpnGUTaAr6Eye8Ghk9x0j0TmB4Q1sQ1SfZFCrYwF/CSdONbIaW8nQ2lMxwfkiFa
         18lwFtcmP02JZLv+dvgsJQaj4rnHucqNUjQWL9KNTHqfnbxrcmGyYTr1H1w5qlqobx4T
         3Pov8eagv5aXW3MZHCXSOLf0tHmu+o9PHHxvoffmHH4CeiuvbFenCPpfRlAA9PcFzmNs
         sNlFuaTDKmMCXeQPsdQSkWLJb3TpfxI26B22h8KTmZiPGyaWCgrPUW+/5yNtHsFyL7N1
         Y8X78ibVAQC7H70BPcFnrdC0ZC5+/lcCVO6264Z1M9ftoLFnRpsCtm5bc+ztV9qkuUAY
         uE0g==
X-Forwarded-Encrypted: i=1; AL+hErFQqQcUnTQAb7fIebIxCgI134zero1TcuKCWlUoUqY4cGKpyCeIPNF+QTmwbCGZdE9MQ7ZXhINih7k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbhvz6MkPs8DXbT2LiVhqdrFQ+P5whJrwdb/kSdQ3rhwjNVe9D
	HB6Ua/53lxcJg67Z73HPpPXfOXsaFr/H8coRKVgGWUTUKtR+bx+ej0Bzhd+7tdHcTcM=
X-Gm-Gg: AZFdTZdUshxgkv6D+Xq0xyTv9L0VFe7WgkfPbP8BHE6O1oqVEcG2+95VOqQxoOhFRiZ
	iqj3RMa8ppLsbbu0YZC3EqPuzOJbNTMyQ6jGUXbpt8WJOxsC38dSRh625HD2ZVcGPvu3AGRVTCb
	7syUrPvZ/0+sboS+Kb/EsGDM2ubBAKzqPpFF0d9rwuGeJoWBw1/cjKz43zV+l+VRJSky7SHik12
	TMofQS1oAzLwYH/v/57xOpqAgF9tZtVMnCQ9Ca4p4mwcjifYE97jMVJEFuztut771wB+LNfawdj
	Vlr0yCtTfPQ8E+w5FEZI87gMHhHkaWfoAbbF4vqtjCccNfzTSYorPjFnsrtGCJz5B+iXnn9/XvG
	fcArvbOS7o/lnmTvG/rKqd2IxmD6GbjhxIihH/+wdcL7LRSqBhANTqKiKrxHVI5Na0gxxYYGYeG
	jsAxFXTUty7rMpGxOghwCzaabZenWLW1V7KAQPcuQNy8/jnGZINwKdlEDmrMFyDlex3EX/JNuBu
	iNV19AwW/u+rfgnZGAqCmguguR7PJzQ0TDNhPaoVOlclX5hQM9veOEpWkGSqTgjDUbXz2EWoh8y
	zv2HziJhLWR3IWr2Ee4C8xOMvil2MW2spHoLgXJ8pOVyCh6j1qKd/tdRymX6k0T5JAPPJu7H8e3
	BsOUZ1j9BYoXgwkUwKM2dLiAtJLk=
X-Received: by 2002:a05:622a:2b49:b0:55e:b49a:a6b0 with SMTP id d75a77b69052e-5603dcec61emr1758581cf.14.1797356648699;
        Tue, 15 Dec 2026 09:44:08 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56033122d27sm16263081cf.4.2026.12.15.09.44.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:44:08 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Tue, 15 Dec 2026 12:43:57 -0500
Subject: [ndctl PATCH v2 3/3] libdaxctl: check the zone of onlined memory
 blocks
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
Message-Id: <20261215-libdaxctl-check-the-zone-of-onlined-memo-v2-3-c7d888523365@gourry.net>
References: <20261215-libdaxctl-check-the-zone-of-onlined-memo-v2-0-c7d888523365@gourry.net>
In-Reply-To: <20261215-libdaxctl-check-the-zone-of-onlined-memo-v2-0-c7d888523365@gourry.net>
To: nvdimm@lists.linux.dev
Cc: Alison Schofield <alison.schofield@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, linux-cxl@vger.kernel.org, 
 "Gregory Price (Meta)" <gourry@gourry.net>
X-Mailer: b4 0.17-dev

daxctl_memory_online_with_zone() returns early whenever it onlined any
blocks, so the zone scan that catches other agents racing to online
blocks only runs when daxctl onlined none.  A block a udev rule onlined
into the wrong zone goes unreported.

Return early only on errors, and fix the comment above the scan, which
says it checks for ZONE_MOVABLE rather than the requested zone.

daxctl_memory_online() and daxctl_memory_online_no_movable() now return
the number of blocks they onlined.  When they onlined none, they used to
return the number of blocks found by the scan.

Fixes: 0542201b5902 ("daxctl: detect races when onlining memory blocks")
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Dave Jiang <dave.jiang@intel.com>
---
 daxctl/lib/libdaxctl.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/daxctl/lib/libdaxctl.c b/daxctl/lib/libdaxctl.c
index 9b4cc4b..e56772d 100644
--- a/daxctl/lib/libdaxctl.c
+++ b/daxctl/lib/libdaxctl.c
@@ -1780,7 +1780,7 @@ static int daxctl_memory_online_with_zone(struct daxctl_memory *mem,
 	struct daxctl_dev *dev = daxctl_memory_get_dev(mem);
 	const char *devname = daxctl_dev_get_devname(dev);
 	struct daxctl_ctx *ctx = daxctl_dev_get_ctx(dev);
-	int rc;
+	int rc, count;
 
 	switch (zone) {
 	case MEM_ZONE_MOVABLE:
@@ -1793,13 +1793,14 @@ static int daxctl_memory_online_with_zone(struct daxctl_memory *mem,
 		err(ctx, "%s: BUG: invalid zone for onlining\n", devname);
 		rc = -EINVAL;
 	}
-	if (rc)
+	if (rc < 0)
 		return rc;
+	count = rc;
 
 	/*
 	 * Detect any potential races when blocks were being brought online by
 	 * checking the zone in which the memory blocks are at this point. If
-	 * any of the blocks are not in ZONE_MOVABLE, emit a warning.
+	 * any of the blocks are not in the requested zone, fail with -EBUSY.
 	 */
 	mem->zone = 0;
 	rc = daxctl_memory_op(mem, MEM_GET_ZONE);
@@ -1813,7 +1814,7 @@ static int daxctl_memory_online_with_zone(struct daxctl_memory *mem,
 		return -EBUSY;
 	}
 
-	return rc;
+	return count;
 }
 
 DAXCTL_EXPORT int daxctl_memory_online(struct daxctl_memory *mem)

-- 
2.56.1

