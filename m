Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356651;
	b=36nNWbytcLXSkApYFbeRk8vRDFs9Ts3t9s4pWsBqoD5v006YhXdwkHzzAS457WP4eRyk
	 R/kHV7+c+fMXiWInOOw2CGL8NmYRo+nxTbsFhrNufwMK+ncfEpKRrtSb7Bel14u5OiAZr
	 SFl3M+f/u/Bd7YdDjgDj9gohTpNqhB6up0BKk9eDiHE6R7lVXZ5EN2SoyoHT4+m8wc3WT
	 /hPI7jiuCHxo+/GMux0pGnXnlpDduZrO2JvfAXbNIJ8aQHFu1xEWSewVHoYXMKPZH8OMx
	 VtyvpVypu8YAhYeMkQlTXR2PHmmj9JD2zjfAeDlM0fqA3knza9h7OCgrLseqa+zGYtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=VadgTKH/5w2rKSSiNq0L/r8s2jzvb+kBUPBWlqYCA3I=;
	b=Zylis+OPVgCyCnx+msRo7YpSm6Vf4NgTF1zRqqWQnURGPIQqssmZf1Mf+5UxRvJtJ+rX
	 HNFc7xcvYBriBtJldrXBaLF9z1DFepScFn7x/lwOJoUiNQJOWOlondBs2q3O+k+YmRD8l
	 USPhoKli4PyeeSk6xT7C6P327I3lGylOOE569qmy6e2C+nifqEQrUmfzqVwQFFwbcJiHS
	 oL3qCkg4LE8GDvv2rHGHwjl1vdLbnYjEo9p5QMQsORZDP6eLCbgFxKEgw/N0Kn4Jm84mR
	 E3DVadPzrKBRbHD9rXPi4xOvwSX+1RL/kF4h55+0+MspRJunBYkWBQLSvDVyw/+R6Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=HvkkM+DC;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B29F5606A680
	for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 17:44:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B29F5606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=HvkkM+DC
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5364d86f7f0so11115761cf.1
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 09:44:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797356648; x=1797961448; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VadgTKH/5w2rKSSiNq0L/r8s2jzvb+kBUPBWlqYCA3I=;
        b=HvkkM+DCUYCCMiikbNzFsCzXB0che2FC5rpMO+78LK2yg+KDh+cWxust2+GsZhiaLc
         1V4cL8yTan8GIK9Ck90dC6/dxDsi1MtATlzY9JO1cvRdoYYNPRNhH2Y4aIGERtnMSk4/
         VrbSoeAzPdWbF84hGP67x2TrVG8pRG9AaJ86CvWWsonTcUwHF0KeKN6d9M+ttMNDcii1
         nXoAeTwLvPr1J1CjdcTjzVQymOSPDT0kkRXE6JARxUcF++/TvCEhEuzxTpi2+y7Cvzgn
         J5X4XMvix+Oa66N+eQluT/eT6a4mQfHgqNdDAMl8dZRVcEaarvqiWXW2N3B5QkfE9wzW
         xLnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797356648; x=1797961448;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VadgTKH/5w2rKSSiNq0L/r8s2jzvb+kBUPBWlqYCA3I=;
        b=d7n+8DsK/eZbM3WsQEvONTh45QJ2inItI11vsTmkuJXWkdkg4y+PY0i/xnIM6YdcXO
         YeIiUnk5xr7wnwdT8nsYIECzh8xulQ8Y9qHythqnQcjFmbFh7BLWOncRbfydBy8R2cWF
         k3K7E0oHPEuyifw0sDY4FdoziMLL/4QXFxRwPaxr5Jd7EWQkq9a7FGog/6/Yrj5b7QIr
         LzEwyknB2BI6fLejXaBA3cp0MFx/+MomClBTPVLLoPnXeOXcFwZqQulVfqt2pworjSks
         WbVdxfhM8Qlg7MPE1gsIZLEf/q92Mu9JLRwiH7t4boh1viGo9rLUoiqOkoXSB4OBxJk0
         CH0w==
X-Forwarded-Encrypted: i=1; AL+hErHZe3694j1je/1dt6V6XtduJtz1h9VF27RTh/Y807wiN4NlHES3GFH7tw3lbYdAWkJrVvselAkTF9E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWGT/TkJa2np1jfJ+SJXr5fjzKmanW7SB16zcKJesJ7eck2c5F
	rwfDjnRRhYI8Hh30fks7wmMgFKTe1g9HVO9EdcYGxEAcluLdIJ5CbttcAxjY80GojlkQs7muNqA
	MScgU
X-Gm-Gg: AZFdTZfftfhQavSGZ8BWjyhL2JWgiZr0upDnOQijS07bdwtQ7xCsNPTwNPeI1FXHeR1
	YoWv6vWh1unxT7lxSO5/PG3P212btQr9kO3asfW7cNNCdiYUljEfuPDN2bcQbEZn8Y1JuJUjL3F
	NoALkHAN/G6jIAbnpuaDFQTKD66OdS5rxWeg7/y/neIBbqBFiuwfdJBP+SkHfLVjZ2CB6/lvmRi
	dln/A7CIO+jlqQ8oiDz6YHz2ir7kyklUBeDcUIbl2uPISQhvu33gwX8vbZ9G+ZuhHeh+54oXt83
	CR2Htyl4OCxUrhSHfS1JdZR7ZF+XcQJmRzrU9SiqU7NqYQGhV4XXCGPClj89TlRWx0PbYWu8fwF
	KXk6HqMKdKUedhtru3d4FYqedGeZ1nPenlklqClBZQJSNXq3WA/Rqcy7seaQMmKLyd3ml4dHzqV
	g89P6mxvKu9HLV9T8Z8zDvJQipAMbxF5/uXIA2gmn66XtHbETjywKyJSUY2IGl+eahkp7LWvHIm
	xeKKzEaOyBjAcon+/CKgyyPPAIHlsLaGp6NLUNh7OAy5QTgNxN2JkDLDbIdU3R3avWZppVkGSs6
	J4v38yqCSksrPieZfzYiZaC6uxek+0p2OqpNtC6E0GBvsbIV2bv9mMmgk7EmKZFX/nV7QGLgcBA
	UQdxjwg==
X-Received: by 2002:a05:622a:230c:b0:535:a5f7:d586 with SMTP id d75a77b69052e-5603de1728dmr749631cf.64.1797356647726;
        Tue, 15 Dec 2026 09:44:07 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56033122d27sm16263081cf.4.2026.12.15.09.44.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:44:07 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Tue, 15 Dec 2026 12:43:55 -0500
Subject: [ndctl PATCH v2 1/3] libdaxctl: count DMA and DMA32 as kernel
 zones in the zone scan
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
Message-Id: <20261215-libdaxctl-check-the-zone-of-onlined-memo-v2-1-c7d888523365@gourry.net>
References: <20261215-libdaxctl-check-the-zone-of-onlined-memo-v2-0-c7d888523365@gourry.net>
In-Reply-To: <20261215-libdaxctl-check-the-zone-of-onlined-memo-v2-0-c7d888523365@gourry.net>
To: nvdimm@lists.linux.dev
Cc: Alison Schofield <alison.schofield@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, linux-cxl@vger.kernel.org, 
 "Gregory Price (Meta)" <gourry@gourry.net>
X-Mailer: b4 0.17-dev

The kernel onlines a block that intersects ZONE_DMA or ZONE_DMA32 into
that zone, so --no-movable blocks below 4 GiB reads "DMA32" in
valid_zones.  The zone scan only accepts "Normal" and reports a false
race.  Accept all three kernel zones.

Fixes: f3f0d1f7ed0f ("libdaxctl: add an API to online memory in a non-movable state")
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 daxctl/lib/libdaxctl.c | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/daxctl/lib/libdaxctl.c b/daxctl/lib/libdaxctl.c
index 1327a2d..9b4cc4b 100644
--- a/daxctl/lib/libdaxctl.c
+++ b/daxctl/lib/libdaxctl.c
@@ -1555,6 +1555,21 @@ static int offline_one_memblock(struct daxctl_memory *mem, char *memblock)
 	return rc;
 }
 
+static enum memory_zones zone_from_name(const char *name)
+{
+	if (strcmp(name, zone_strings[MEM_ZONE_MOVABLE]) == 0)
+		return MEM_ZONE_MOVABLE;
+	/*
+	 * The kernel onlines a block that intersects ZONE_DMA or ZONE_DMA32
+	 * into that zone instead of ZONE_NORMAL. All three are kernel zones,
+	 * which is what onlining with MEM_ZONE_NORMAL asks for.
+	 */
+	if (strcmp(name, zone_strings[MEM_ZONE_NORMAL]) == 0 ||
+	    strcmp(name, "DMA32") == 0 || strcmp(name, "DMA") == 0)
+		return MEM_ZONE_NORMAL;
+	return MEM_ZONE_UNKNOWN;
+}
+
 static int memblock_find_zone(struct daxctl_memory *mem, char *memblock,
 		int *status)
 {
@@ -1588,12 +1603,7 @@ static int memblock_find_zone(struct daxctl_memory *mem, char *memblock,
 		return rc;
 	}
 
-	if (strcmp(buf, zone_strings[MEM_ZONE_MOVABLE]) == 0)
-		cur_zone = MEM_ZONE_MOVABLE;
-	else if (strcmp(buf, zone_strings[MEM_ZONE_NORMAL]) == 0)
-		cur_zone = MEM_ZONE_NORMAL;
-	else
-		cur_zone = MEM_ZONE_UNKNOWN;
+	cur_zone = zone_from_name(buf);
 
 	if (mem->zone) {
 		if (mem->zone == cur_zone)

-- 
2.56.1

