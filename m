Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388643;
	b=lYu0dTbDTYXueWHhYZgdzqJlsfZj5/CjlWM3DpIkTqmj9JP5OwFg4tWAjivouGqsnCfB
	 fNS19hCd/vcO+eE1gLCjtTKGVjL9xYOSf7Mh1Ay6uGcv4BbRgbNhNXFJd+NssuBTEL8B+
	 OVhQxDeGtCkxbp080BYyv4pDWjuzf+kvJof+8AitCe8LcmDo1+l4z+7hiGlaQRY4as75A
	 YnwLmWmBhC4yQlq60zP/3Am4x0WwpgpYt1iqJJFlgv4j4XBadxaqK+MMucDNTiTfCqVqJ
	 EH8/zohvb0S2fqucRN+Q/zr9nNzNV4qpBi1XlOAE4ZiL129MoArURrqSetHQncOqjfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=no31cAaufScIAvSpvqv7eljjyXeqXfPcSBiixLAI6tY=;
	b=1XWFB2ZuEV9oSRY8edeCxP4S6xmCN8GiW6m+284hk1yFwfPfMeaexWQ8ySHsF8Zw7NcY
	 /l9go+/mCTJTnTCtnm2BPxyWcBtLM02EOnSh4YWYXp3iQ5Viv6BZ3fLqsrmisMy+VWSmP
	 cBouV3WklmTzz4YQ0NSZdc29ICbcHWFnUtW7wvzqgB/sQUjKAUpX/qgvLOasAXAsaO3B2
	 Qto2H1XJ8JXX2DG+AfHfE+//M/gTAczv1WeJJ0SM6A6UgMRzuLGKNcjL6ZXCN4MNlQ/q1
	 HaLyE1/6Z7lWmDZNWFDW9XIHESZJSYowzdvTigYH2wLwrruCiB3ZNX+/LIcrhF38Pmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+WmdC2c;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B28606A322
	for <linux-cxl@vger.kernel.org>; Fri,  4 Dec 2026 12:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3B28606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+WmdC2c
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b67f25e6e1so481886b3a.0
        for <linux-cxl@vger.kernel.org>; Fri, 04 Dec 2026 04:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796388642; x=1796993442; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=no31cAaufScIAvSpvqv7eljjyXeqXfPcSBiixLAI6tY=;
        b=s+WmdC2cYQjg/Q4HVBMLZqaMjKSqfXJ4MxTX8q0j0jxVYHyC/GnRlLoIt5j+Dt45lO
         iRsgegTPe6Kl3h5mFxkKhTeuRYykGbnjEikkZUifa7KhrLbu7WSC5Ekmkpuw9JLIgA5Z
         ct6ks66H7et4Y7abys5N/btqebW6IiQtHbR6VQdgP/kIbTYzr4bfXsJVzHU1KpjU10im
         /kbCj8IpJOahKXDWTUxjCzOgqMO5gNJgY1meoUNW+wKAH0SSCFgGMvEKny2UKKCvNUPD
         14GBZULHQP6AUKPlFzYVBdUkNPkPiSzoBA/El/vB4gID4KJAZP5Jcw0N299/pRuY7DMe
         epWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796388642; x=1796993442;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=no31cAaufScIAvSpvqv7eljjyXeqXfPcSBiixLAI6tY=;
        b=hPpH7ck1wM1cFd6oN9SI8x3fd7p5zwko6rtoRdWdhM0R+UUO37vUUVzFHYoUV1vUbh
         TE34FoPj0Q/fEFqFmy/BoZCV94XBNvq5E7dNFBRj3c778uHq+ujj/U3XBf9/CYK1OJ/Q
         ay9VAxIuBByc5WQ511Zi7/UX25zAmfw9gUtg4jJCS/2X/mPeaEfQigfiPJ9/Mj7cmex1
         rbElDwklakCbPkFsG1A2mgd5RXH4eUhm5VTg6H/9d4S4f+zfuItZmHDCBvBTr7m5imIQ
         9uQU1qmzVhY0oGZ6+9QSeSyLARkC+IbeRCj5UTrmGBfHhZI7MdCBt/UQFnoCBh42iT8+
         tQdw==
X-Forwarded-Encrypted: i=1; AL+hErGH3AcLO4b+ZnmPb8/tRFngnPUk8IaQxmEHpQijUGJa5ywsmoKEZtEiv54MrT5pVMlYJ2CWkvVY2Bg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+vLzOdLmVAia8pdKvcgfxzMNE5sUp/+BDG76VW9zwBO7sVSPQv
	grGwJjdwTfJdoRKdym+ScD1vGshKWj4JbxI9kubTQ41oJ13U/ECIBGGs
X-Gm-Gg: AZFdTZdNusljdw85402oAn+fc7sPqpClIdAbA4zFIqwzPB6Rz2a3teYrQ/bN1j5T69x
	/UFyxxRO54klMUjrDWakW3T04LL5esZY34q6RBYoKpyV4eXRB2aoVaELO4dREVgGbhS37X51y1K
	F34fAZI4zqo7E8cq3JPDg/fWA4shaspaszsUjHjJdVHsLyZpK9P6k4bGk8qSjrsU0IwXTezLAbR
	SSLCGQkxZCMsm935cObIld0YqyuPPVTjNM7NaWBU8ziDBUN98q2yR9Tzgexnb3TKu2OAYU1eFww
	MN/k5+xHaIvEJrfhApyz/62engfXttDYJujqUpNE9yi0vYsXzg99EYy8gQTHyMdtaRp4tg+z3+B
	RbyPMY7cM4EnfkXtBz9YY1nJh3ve3fKpY+DCWDeatqx1oDyk96PnrIXiEKJJd/1lPLR0dmYXEsY
	1HykAAO6Ytblf0aY9OdjOmd1LEX7hc991siwnCSReyh0WMhZu2H9UYMN71mrBxTVMtEq5521F5c
	vNB4MsWtHS6H3RRq5Q2VjpDGvB4kO5jRqv8YYjo4mRIgPsW3HnrysBE44Uw+U/qVtaNhcbBh1zv
	EQHEUJHzl7CNvanMQCgWbQ35DpCRBAxNoleojq6QDMCNHeUfrTCLO7d1amYcL0HO
X-Received: by 2002:a05:6a00:12df:b0:898:9b2:605b with SMTP id d2e1a72fcca58-8de2eabad72mr2124166b3a.56.1796388641939;
        Fri, 04 Dec 2026 04:50:41 -0800 (PST)
Received: from localhost.localdomain ([121.134.184.225])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de138818e7sm1459730b3a.54.2026.12.04.04.50.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:50:41 -0800 (PST)
From: Unsung Lee <unsung0317@gmail.com>
To: Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dan Williams <djbw@kernel.org>
Cc: Ira Weiny <iweiny@kernel.org>,
	Li Ming <ming.li@zohomail.com>,
	Richard Cheng <icheng@nvidia.com>,
	linux-cxl@vger.kernel.org
Subject: [PATCH 2/2] cxl/memdev: Report a firmware upload timeout as such
Date: Fri,  4 Dec 2026 21:50:28 +0900
Message-Id: <20261204125028.540278-3-unsung0317@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204125028.540278-1-unsung0317@gmail.com>
References: <20261204125028.540278-1-unsung0317@gmail.com>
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

When Transfer FW or Activate FW times out, the device may still
complete it, yet the upload reports read-write-error or hw-error.
Report timeout instead.

Signed-off-by: Unsung Lee <unsung0317@gmail.com>
---
 drivers/cxl/core/memdev.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/cxl/core/memdev.c b/drivers/cxl/core/memdev.c
index 85edcced308d..c2b5452ae8dd 100644
--- a/drivers/cxl/core/memdev.c
+++ b/drivers/cxl/core/memdev.c
@@ -1123,7 +1123,8 @@ static enum fw_upload_err cxl_fw_write(struct fw_upload *fwl, const u8 *data,
 
 	rc = cxl_internal_send_cmd(cxl_mbox, &mbox_cmd);
 	if (rc < 0) {
-		rc = FW_UPLOAD_ERR_RW_ERROR;
+		rc = rc == -ETIMEDOUT ? FW_UPLOAD_ERR_TIMEOUT :
+					FW_UPLOAD_ERR_RW_ERROR;
 		goto out_free;
 	}
 
@@ -1137,7 +1138,8 @@ static enum fw_upload_err cxl_fw_write(struct fw_upload *fwl, const u8 *data,
 		if (rc < 0) {
 			dev_err(&cxlmd->dev, "Error activating firmware: %d\n",
 				rc);
-			rc = FW_UPLOAD_ERR_HW_ERROR;
+			rc = rc == -ETIMEDOUT ? FW_UPLOAD_ERR_TIMEOUT :
+						FW_UPLOAD_ERR_HW_ERROR;
 			goto out_free;
 		}
 	}
-- 
2.34.1

