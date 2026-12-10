Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906368;
	b=jgGJma1mwDFBTTJxoQ3HCj38u9pp7LEtI8imjK270RGL09k8PAHo3EbjwqZVEoV+5c54
	 2oaCEemVpWujY+mz7/RqsasgmvL8IlTjIl/3FQ+y4oFcHGOe/0yf7RSowCUmtboGGGJxA
	 iIAbemAHR26G4c31QY/ILOqjQiHaC1Zh98aaaHN4oyXsm2BqwXYQUj7sqaU5d5G9wPQ0j
	 vooCs5OdONDenq4kwmNxZrNaj/9Y11WFepbjA1R2j5iWLtry83XRX9kkQAdV3MBgN2Mdo
	 WIur2hkkKgIM95Y1KkZjDpSdpI6fV9upYG4KajuHe6S9LoTOu7LT5iKdevJ8+jaBapA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=k6p5EuwWeCJebnj7oscVeQLw02ceEHEg1DAA6nE6k8U=;
	b=WVB5iPMumjBsIMKegCppFh4aItBNndeMXLHIvhsZzdrw7p6Y3fnE/6Ev4FjunMkbyzF5
	 XNGRIvd3u3CZDLC/SFvxJEmpygXF8G3OX6ShKeDwl34phzKFIEK+o+9Fo7oaPfEyzcd/J
	 +ljgt2tKyHoC0PC6HYsa9+Um3UmCSMJdEWyhDM2f0oyG+ybgofCfBCm2HLSe3gni+s4iq
	 p8YlIjHFRODuVL/pc9nDUbLBRsJE7hYBfhIY85C48GerUOx8VYQh2WBpqu24SRN+VwqS5
	 8eMSNagvg4TE/PbRcdrdM34lvYojXre/+P8wSu/IUxRVg6PNAuk8bF9j8g8/aNs1kGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bjoRmWTQ;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7751606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 10 Dec 2026 12:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7751606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bjoRmWTQ
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f041f88577so13867975ad.1
        for <linux-cxl@vger.kernel.org>; Thu, 10 Dec 2026 04:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906367; x=1797511167; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k6p5EuwWeCJebnj7oscVeQLw02ceEHEg1DAA6nE6k8U=;
        b=bjoRmWTQTBjtgt4K5F1up0u//OIBU1KrXCTl4O3izwYSbEVo8p+WN+ZAlQarJSDKrh
         cHmH4z3sI6agOGCvFSj3LDBefC4HbIZOiKFB8uEgxhi6BwdCVi1DRug9tDZvhIMONzpN
         YfHBoQogHld/qpx90lty/s2GcKbDz8oIS3Su3NpZmqvga9LdPwMEy2mB7j/rpKvwQbmU
         bWzXbMMDA2ZLPhTCMIQBO5h1tWitVmr/tkkcsY6ymZhfPRyjDJXvA/ypnN/Jll5cV7pP
         ctHJ2mtVF0URYFVG0tuypAkkzPuHNynh322KC0Xcj+9CZv5r99o1vcW5nw5yo/sWfY5z
         OD3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906367; x=1797511167;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k6p5EuwWeCJebnj7oscVeQLw02ceEHEg1DAA6nE6k8U=;
        b=pncYQpNPKeMgag4MPiKY/IvQ8xbVZCgV1C0lD4U1Z06/dItRg+qP0Gp42waLQOgyTw
         dSsqClzeH3dyUOadj+SVr0QuOoHgNLQJtAJKpRu0b8Lij7Oba7PQmw72H17dlMO8CEhX
         4D1V1VADtu56MjhD4AixOBWdZ52O14ZoEFE3Ko7Bmw/+Y7X29N47BLNMG4bZzd35VyH0
         8W90CAbYSg+x4DZAiE1E+b8zZzlqNbuH07jvMqrpo0SDqdCtGCF+YBRI6BcjsofSHklX
         KbQqIiJyiyToBJK9kGy15wneoRUjUCUyoP6OGuKiqOqnl2L1GZfE7/MbgtB0driwK2Le
         mclg==
X-Gm-Message-State: AB4q+uFr4UHAxjVGPVnpSU3nPJA9w2qDi9u8W03TrJl2T8vUJLQQ42SK
	FLX2VQrJmYDnzGpO+JkDpPkltxNF3NRbDKj07LH+TVh5lyDMGWaZHGVAnWxpXAosZj4=
X-Gm-Gg: AZFdTZfVZtELQtAkYRyaEE9GIim948nh7KosUBGf1MM4zHb2JP3+jmUVP8a6FpRG4tl
	Xl0Sc/uEi85hG6RQKkxqBdzg26Et4+z5IGJrulCyeUn9d96CNEPPSCyKjjVQllBHhYvF3sXGyEY
	hdRkomodcR8nSSjSVbWBUcmdop59GZZINUt0NNC1czGvbsFdw8YD6YaXU1OuhhhuITWYWKY0gAb
	kfM3X5JwaTFeDDnrBQqpLS33AMG2T60xLiU2Rktr4E7qfw4OZbllT/1JlYQubMC6gv+BzLrBKvy
	SCm8FiPvh/F9oUtYLaxfoTPNgknX9DmKQjcFKnpP0tnPlJoU8nsrzWE0e7Z6FDWXqJVQghZKy/R
	YFYFjayNArjAExTSmSoo6SYB4enZVRI6EYw9ca2y6YwJEOXaSILBWthFtH1HkA8E4JPOWJoB5vk
	kEJSGxapgCS5X/dO72vfdZUiQZzZHStWy33uqYUTUqfyo2EzsOZoOYfJ1NOGz20yWzbHh2fpHhq
	XEuX4sZw2MRthaLegiNoQ4TJ0kSitrWpqiPnHu8S8GnmBCP6YA/OjEuT33Q6hHxCne5xdjbUgS6
	UukTBm1BczlVVIWWPaCVVzaBmD5W21eNggg9aheowHz+hqTZAZye0znzhqO69aA3
X-Received: by 2002:a17:903:22d0:b0:2ef:e130:1505 with SMTP id d9443c01a7336-2f42c421e60mr64841835ad.10.1796906367027;
        Thu, 10 Dec 2026 04:39:27 -0800 (PST)
Received: from localhost.localdomain ([121.134.184.225])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5eb3sm39849865ad.36.2026.12.10.04.39.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:39:26 -0800 (PST)
From: Unsung Lee <unsung0317@gmail.com>
To: linux-cxl@vger.kernel.org
Cc: dave@stgolabs.net,
	jic23@kernel.org,
	dave.jiang@intel.com,
	alison.schofield@intel.com,
	vishal.l.verma@intel.com,
	djbw@kernel.org,
	iweiny@kernel.org,
	ming.li@zohomail.com,
	icheng@nvidia.com
Subject: [PATCH v3] cxl/memdev: Report a firmware upload timeout as such
Date: Thu, 10 Dec 2026 21:39:20 +0900
Message-Id: <20261210123920.55430-1-unsung0317@gmail.com>
X-Mailer: git-send-email 2.34.1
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

When Transfer FW times out, the device may still complete it, yet the
upload reports read-write-error. Report timeout instead.

Reviewed-by: Davidlohr Bueso <dave@stgolabs.net>
Signed-off-by: Unsung Lee <unsung0317@gmail.com>
---
v3:
- Dropped the Activate FW hunk, per Davidlohr and Jonathan. The patch
  now changes Transfer FW only. I kept Davidlohr's Reviewed-by since the
  change only got smaller; please say if you would rather I drop it.
- Rebased on v7.4-rc6.

v2: https://lore.kernel.org/linux-cxl/20261208081927.11259-1-unsung0317@gmail.com/
- Dropped patch 1, per Davidlohr.
- Removed Activate FW from the changelog.

v1: https://lore.kernel.org/linux-cxl/20261204125028.540278-1-unsung0317@gmail.com/

 drivers/cxl/core/memdev.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/cxl/core/memdev.c b/drivers/cxl/core/memdev.c
index 787988e92965..1ef07546f59d 100644
--- a/drivers/cxl/core/memdev.c
+++ b/drivers/cxl/core/memdev.c
@@ -1121,7 +1121,8 @@ static enum fw_upload_err cxl_fw_write(struct fw_upload *fwl, const u8 *data,
 
 	rc = cxl_internal_send_cmd(cxl_mbox, &mbox_cmd);
 	if (rc < 0) {
-		rc = FW_UPLOAD_ERR_RW_ERROR;
+		rc = rc == -ETIMEDOUT ? FW_UPLOAD_ERR_TIMEOUT :
+					FW_UPLOAD_ERR_RW_ERROR;
 		goto out_free;
 	}
 

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.34.1

