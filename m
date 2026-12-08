Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717976;
	b=vJi4T84N0hEBlQX/ergek7ykqwRp+lrpE2l/64VSx3YaP5Uc+TZSRpUT/HDjGV7Hc0uo
	 aZjArpnNlCL1O7GHrWxbaYdeEV9v2A4W2MFDfGL256zR/y18vDL9a4dy/s86aTfMNAWi2
	 9ZwNhuMyUWdv1S1v35Ws+pBoLIf1loC0sRzcTS4KXtzkc666m5ThxeQRjKzdg/G4I1OrE
	 r8QTriDJ4CVbUvomckTyFfaGr3FU5bM4aXko3ljosgiutgEHVQHyDA/sBZlDFJceJRraB
	 oq0uBZ4GGh72qC3GezM6LQKR17tsxtt/QJNy28R779bfHRgkH4Fg+fpwwn4A21KL7Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fc0Oxx6d0d5GbxiI8CtWWVVSs7cTybPVOwxaEqQ9Z7s=;
	b=ShPNq8n3FXjNf6AfiPGjkKRrT+RaDFdEWba3yDuitS7+Yz2Y3qvXUrJg2HZiHWokM1v5
	 4PnM0cMH7JSVEkL8js7pgVOKf9NALcJlfmnXds1sfL81zJSkeyV3dYwUtcx8ZAZF7Gz6T
	 UNvEB6xaK7eUdiadfnnaCVWAOOQ4Boy8Iz4Jn5rfU+xv1S3RyXeBPoYg3p8Hh7Lkq+KF+
	 qwOFCaU1KkD1SJT72YzwoTs1tyd+6N36+WEjLfh+57Cm47RyPTujoMGEA0kbVpPer4S6w
	 11TPMa08lh4eb+CQbg2d+c2LypHUCAYAYTqIMC9hu10dZJY/LYeUj8gVMLcTQM4hJTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IDoatH8c;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC33606A31D
	for <linux-cxl@vger.kernel.org>; Tue,  8 Dec 2026 08:19:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DC33606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IDoatH8c
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0464dd6b6so25889055ad.1
        for <linux-cxl@vger.kernel.org>; Tue, 08 Dec 2026 00:19:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796717975; x=1797322775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fc0Oxx6d0d5GbxiI8CtWWVVSs7cTybPVOwxaEqQ9Z7s=;
        b=IDoatH8cB/YhEqe17uSE6f3x7mdy7vdKoMuhzGvMn26c+2SFDu1bkij42dIRMPSaDm
         k9Bsa3tbzPgYAlaLHbWVamcsvp4k6k0jRWqaKpmQi2lLi1ixM0AGm80bZXU2aY+Vqxfr
         0d7/xtS7Xk1v1eFbb5kqypi7wtzhfKmyHdFWsQHu2LhUyLzNKt61DXLN5ADSxO/bgVm5
         cANH0c2XndhmovQFsoAXucpT9PqHEGrHZtEajYoNN/B44dkaKRZZVUhT0Tq+68yyviVh
         FXRD9+MjhKRBKXY6kkgnsD6qiH4FgXM/3SB8nPzL5HrEUS/FUGpXSsdTeFgn6KHP08Sg
         6C5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796717975; x=1797322775;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fc0Oxx6d0d5GbxiI8CtWWVVSs7cTybPVOwxaEqQ9Z7s=;
        b=UQbJeo1sklX7TWe7oCAnRxETK6ms3JmlimhvsXCfocpFDMrsoZVs4YxwnbASqvIb4T
         9sX/XssbZF+wXQPSTKfi+fGbjguTO2oyFPFJ4xz0a4YRvI+Z+DFEmHHLGtxBtOrn2KUE
         gYEdn1ManuXHIt02rk2Q7kS9laDVqlj/hCkvpF3wANxxkTPkUU9atThE/bgmPQFjYqx3
         aYL10+uS0gc8mLBU/OJyh4HfOkE6VzwgqZEd04cdRWZZc2YvF8Xuz1/x5QkCvuJ1QBk4
         MSjZnB+RR0B8+U5bwKfWthHJBaXjeUvC3eub+iaJmsBSY/s3/wh/I8xNb/WVU6TzUojS
         QmLw==
X-Gm-Message-State: AB4q+uGHZcxwcllQFJWK8k9bjm/oe3IRF1SuRQ+/xquVLNgT6B2XXl89
	CywDfM6Ravw3GoEfKubxdEzYppCCpPLwSFhBEaQ3bzP+cHrkjPfOJFR93xPFzqoi5c0=
X-Gm-Gg: AZFdTZeSRoS1mkq4RzFNjFE3TsdywX9yCk+EZqGRWuXo0TRyqOgMN0DMRsYghCiqzom
	M8fq6jqB8ubX4RrjbXy4gizqLFmn54A/GxwNU3/jXbWzr8ihu/XjnXSAp/BiDghSvbGOTngL4lX
	V1aKr1+a9uHH6lnf7RIzBwnQsD/ZIWG/QVLGFg6NOxOP1SecXLozByUNjcBjlUHFSHoDpzA6avF
	jSMUzkasgPY2+OGuTYwpmytImpoJnu/f92fyeTP0GF+KvZiJwKD4j3SH8Ek0YvRXx9/ZeLpFrpS
	n79GpkqrFqwmEYg95AI0fjGSHIr004/oGOq7upazh44gmT8FEIY5OFeF8zehhKzEQXw6isWyu18
	jb4IxAkZf3Bj5y6uVQQZc43RqrgCXyHr/gC29qKpQKFPBDpqo/+3P2QwaQbLSu/pprVE3t4Q/YC
	W2OcdguX9+Ko+7mWTjd7YTDTOmvKZ3ejthSPbwkHVBqVuANjPK/8FuSlayltNBGqTUG8KPMpJD7
	5Zwz8IlQyZkfSu400RY5zKdBtBhFBPOLTAZf1dDMI6BmIKThRY3hgsNBkKARV2UwdmZOPapQA7q
	v8kBNkdIimVBDnKh6J8Dq+SpN4459mKqWB6535gj+Xk=
X-Received: by 2002:a17:902:d483:b0:2f0:99b0:c5f1 with SMTP id d9443c01a7336-2f1ba1c8d39mr123362065ad.47.1796717974853;
        Tue, 08 Dec 2026 00:19:34 -0800 (PST)
Received: from localhost.localdomain ([121.134.184.225])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791b095sm63818155ad.29.2026.12.08.00.19.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:19:34 -0800 (PST)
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
Subject: [PATCH v2] cxl/memdev: Report a firmware upload timeout as such
Date: Tue,  8 Dec 2026 17:19:27 +0900
Message-Id: <20261208081927.11259-1-unsung0317@gmail.com>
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
v2:
- Dropped patch 1, per Davidlohr.
- Removed Activate FW from the changelog, which now mentions Transfer
  FW only. The code is unchanged: the Activate FW error path keeps the
  same -ETIMEDOUT mapping. Happy to drop that hunk if you prefer.

v1: https://lore.kernel.org/linux-cxl/20261204125028.540278-1-unsung0317@gmail.com/

 drivers/cxl/core/memdev.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/cxl/core/memdev.c b/drivers/cxl/core/memdev.c
index 787988e92965..24b8fb6276b1 100644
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
 
@@ -1135,7 +1136,8 @@ static enum fw_upload_err cxl_fw_write(struct fw_upload *fwl, const u8 *data,
 		if (rc < 0) {
 			dev_err(&cxlmd->dev, "Error activating firmware: %d\n",
 				rc);
-			rc = FW_UPLOAD_ERR_HW_ERROR;
+			rc = rc == -ETIMEDOUT ? FW_UPLOAD_ERR_TIMEOUT :
+						FW_UPLOAD_ERR_HW_ERROR;
 			goto out_free;
 		}
 	}

base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
-- 
2.34.1

