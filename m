Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557688;
	b=N+cxEjztveerqUtbIszaAtrQYwO5AArPFuAmHPRWl0AAgAmjCYdqyWUqNx+YcLmU03xs
	 c3r86DTJsX6xxUbpfFQLW2QcNeKWYY5bhLrjyWPA2BLePA7v5IpVEVyLsMGSNl8MFLzid
	 kz1SUOye7i/wHk9JJ+rCd9p9srbJTqWetAts3ERedyqVIxk2NRtna8jcFSE4l2X/BgpnJ
	 xoiMbyusBIplCz1kZvecSyh3wHVjua8rV/lAQsWwLP/XnbKKf6Q0raUO33gLBgeGjlr5d
	 rn6W0D0DvpeVBHC6Pu244UdKmsvO/iFfLWtvSp7jkjG7qlQ8bzFRCcYznANf3p4jpzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N5r73ts8fV4cofP4DvE7c2xzGrlgVwiuqAmzDr2fZZA=;
	b=iNR0qzUHEzgVwRBNLHHXoMe8DUwL4EQie7/LVT2Pl5Jp7MSTwp0rS2jcwPIL/QrxFjYT
	 cCVSrdM5lJHzi2niOZlBGa2xjUtAnzjgeKEBCVE7CAnyYUEtbERH0Fk3rJR7oA3US8ANz
	 wgEz3bE+ZkBxG6tBrSpYuoT0GZ/5fDgVUahg9NBzoGY9cv7FlJlYKKoPryT3mS9htAjZi
	 T2jhnLQB5WSutX5rR5C7PgMsMmeXKLuDKvjmOTf4B8qDM6UGq+l7bwVyJVDJx8rEWXI1m
	 eQP7WJlkHTd04SnNHpWHQX1O3P4LrKghRSqpy/zAvnaaNbF/jv3XqS+XZaPStqAClkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ui5CVtod;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42666606A31F
	for <linux-cxl@vger.kernel.org>; Tue, 29 Dec 2026 15:21:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42666606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ui5CVtod
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f738ca2b60so33437685ad.2
        for <linux-cxl@vger.kernel.org>; Tue, 29 Dec 2026 07:21:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798557688; x=1799162488; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N5r73ts8fV4cofP4DvE7c2xzGrlgVwiuqAmzDr2fZZA=;
        b=ui5CVtodMy9FN1noa/IQI3nsVyUawRU9lI5O5HlAaiR7ssu2SR5VnimetpjNqBv4kT
         dp5uVgPGJ3vMuoGrrFAJlK3snXEr+VQ2jh5Ro5EzUiLUr5irz+QhmaHPDZ4YPOSB8cgD
         2DJXAuKDbLzkxv3Du5u62ue9TnE/BbmyA3kfS4yICitcaIGUCceR8b10TW2k8UJXHCxZ
         Jo9AAF77w2lpame3/hTpxJtLFcjwgH60ZwW4krJ0hacXbJFoSpHYvbkhx49p1jtXTn7U
         JkxPdgzaS2zf3WO2nQZ0ljYzcqJ8d6wfzdR+/302ieaP3EQaUqfp3egfCAmeZt69jWmc
         tDuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798557688; x=1799162488;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N5r73ts8fV4cofP4DvE7c2xzGrlgVwiuqAmzDr2fZZA=;
        b=tqdv6qzdIyYn36TiZ8ToV76+scDPqtETxNu6hChnc0R5YbPZ/bwMhQkKf9RnI/CaKX
         MHX9GHVkXCLKY86LM5dpazlBxRGxS6c9n6GygakJnZiseYXUIWzmgoMM2wW8dAD84h0C
         98EhGKHW1eai4wSV1oIJrka//3Kk8rVCIBwSM/vFY7LqzMKTUZ/DRC/+Y9Lqz6FhI3Ny
         hRNAmSpRRzbC5L3TfgMvs/mRAF8FGSdCul7Q8/6kis8ffqmxEjdVEFyM8UMUvLiPxXWo
         EUZKtLn8P6/T7d/orFDpcFq5I9UuamXvRhOjCEnFCT/RKra088bnNwS+giOvqqBE2VkI
         +LgQ==
X-Forwarded-Encrypted: i=1; AL+hErFk73VLsuMOs/o61Iw8yaNDEYPCd+a4mmS+sWUNY8QBtJECHebhu/BBrCOfP6JeWDrPSgqaN6grEaw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOuRFpMbhY239bwKlzBXGFEG7Ykes/WGkE5HWKbxNK6xg6idZu
	3IJM3l7QhkBjrhtT/Q7PpAqhICK1X6b6wuYHq4NrQW5vsay0YZXlPWf+
X-Gm-Gg: AZFdTZcsLkyxgM8EnqL7GMlS9VQpOCJIxrnip6jSqt+WNPZzAZ3UttD6oWCWgc2YxhC
	GYnX8EF3ylVU8AGXp+9F043HFUUlTuCqaSPredhfpZ/KJ5C29dHSuInGVgQ0tWngv8NpItvU1Bm
	CcMiRrEHwtyrs7P/NXuw9HTerMsOgJ+kJWmvNmL0JMNQq4Rf41gy7ZjOr3T/yanvQtl+nJJQMjW
	AtYwGzfVvkeqvzhfhhpXvV2Dd7zFpujwUAFSwamVChgjQxPN10we7M3YT4Uc9PZvzUTk2GpNhtA
	8YOz6J7kMhbBaR4TDlOgbLyn6eiQ2tc5FgMtZKFHu07tHZ3fF4myGXijlwsT86SuhwcU7d6j6yi
	VYtWdjsD2Z7c20E41MsIdyj3lVTsSccebotF4gFP9u+hV2BAhDU7zXMU8Ic0awyqwZ7yqVgVeOw
	nhBpMARPg3E1eFnE9bxMmhvh82W6MvttSo2Mtfw85+V9G5aNLQmEKuZq/fFmfSiMJslzpzXV4mi
	dC2oDYo2jsbbOhDOiW7Z1ZHqAHbWaV1A4o58o7ofUjZ1y1KWpKCb7MtuGx1j6nObGg+DgxKTPSp
	cYxuw8TzMbj2Xvcw6g2JVl08BpDksagMSFMQdI0igNTUxg==
X-Received: by 2002:a17:902:f687:b0:2f1:95c8:a70c with SMTP id d9443c01a7336-2f77237ad7emr168490015ad.17.1798557687574;
        Tue, 29 Dec 2026 07:21:27 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7ee188cafsm75996845ad.23.2026.12.29.07.21.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:21:27 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dan Williams <djbw@kernel.org>
Cc: Ira Weiny <iweiny@kernel.org>,
	Li Ming <ming.li@zohomail.com>,
	linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] cxl/core: Remove cxl_debugfs on cxl_core_init() error paths
Date: Tue, 29 Dec 2026 22:21:19 +0700
Message-Id: <20261229152119.1555907-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

cxl_core_init() creates the cxl_debugfs directory and its child entries
before calling cxl_memdev_init(), alloc_ordered_workqueue(),
bus_register(), and cxl_region_init(), but none of the error paths call
debugfs_remove_recursive(cxl_debugfs).

Add an err_memdev label to remove cxl_debugfs on all failure paths after
debugfs initialization, matching cxl_core_exit().

Fixes: 9b99ecf5a316 ("cxl/debug: Move debugfs init to cxl_core_init()")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/cxl/core/port.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/cxl/core/port.c b/drivers/cxl/core/port.c
index fffcb9954dde..86d65d3793ff 100644
--- a/drivers/cxl/core/port.c
+++ b/drivers/cxl/core/port.c
@@ -2645,7 +2645,7 @@ static __init int cxl_core_init(void)
 
 	rc = cxl_memdev_init();
 	if (rc)
-		return rc;
+		goto err_memdev;
 
 	cxl_bus_wq = alloc_ordered_workqueue("cxl_port", 0);
 	if (!cxl_bus_wq) {
@@ -2671,6 +2671,8 @@ static __init int cxl_core_init(void)
 	destroy_workqueue(cxl_bus_wq);
 err_wq:
 	cxl_memdev_exit();
+err_memdev:
+	debugfs_remove_recursive(cxl_debugfs);
 	return rc;
 }
 
-- 
2.25.1

