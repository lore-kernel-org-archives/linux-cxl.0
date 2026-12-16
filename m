Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426894;
	b=wqko/Oyix7Qoyte+KvbnJowZN3j2HIXyf1+kp/cO3nn3PmwiNihuMi2aATQ86XiUvcK0
	 IsnYULlDh3/a3fpNfHjdEMlPJEd5cc5oWcMyYKHWhrTA8nGKe1BIWf0kShrX/DY/TQj6S
	 5XV5omwsetJEOxvnlzo4JozvJjI7IzmIGR+nzXIAO8b1wcyL43WhAri20rP2sBj8rTNPr
	 K3DOcU5kUY1QLvq7wEY6TwdGRQCxZqLMKtf1DJbqAc1RhYlhznkkdCsJnu9rh+4DZirWA
	 ArbSLguzDV1levxRN66dxc2OD6DqdzlU/lrXf+8gcgczajGWdTvndgDcddU2IE/theg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=51egtrYlcc3KLYREypwOlBJzz92nJ73p6ur+tpSuW64=;
	b=U+bbFDeIbxsJtXv9BIo5RBqtHc/6ZjC9+baIQuoL5XrCWDtORLmn3zvOht2oEc/bNZ53
	 nMM92T/k6VqRVY5hTNFDyLBmtR6ieAKjDgZHr/X7LeomWnozu576eajwQrZtWEodAU19+
	 6Jdj/mbhLYvvk1TEou/krUUDGnkHy/sZhC8Rl7UMOD0PXvjPZFH8bzwV2u5+LkLve77kL
	 zgT4/RuspR09wa56k4wnkgi0IIMDi0agQck5BNsWwC1kuL4qbZEekUdFIf9iki2NS6Ct6
	 gyO64Tz4b1II713dsL97xwcwQeUy/xC8d/hbymHkH/lAQkpodME7K8iCFFV09mJ/9zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PkfJHID9;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3274E606A33B
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 13:14:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3274E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PkfJHID9
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-389abda70cbso3131446eec.0
        for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 05:14:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797426893; x=1798031693; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=51egtrYlcc3KLYREypwOlBJzz92nJ73p6ur+tpSuW64=;
        b=PkfJHID96noljfHxs1HXFCRCNhHEbCxXvgoB+wRO4QuGR5PlO2y3zZbZIJRnWs91uM
         bJmSbh5PCm0J/Ljt+Wnw+k98IqI1Pj+BZgo8T93yNgcjPAWeeV5cslDuio5zOp5d/UF7
         a230F5mKxhByCXPDLzUlVzknHh93+QqCyIB+VAp7hDLcEdd8XlPxUtSWsoQurnFo1/pu
         S89P7Greqd0R8ApSkfsWOxPFWDaDadoLD3ndsMH2zLD0EJekZHIH2QWpSScLpBZOhK+r
         V4ZgY9T3HQYqC0UerkmjAsFvuFLZM7iGJjdbUuev+pwAjEqR2A2eZ7rz6EzYTg+aHT25
         XsAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797426893; x=1798031693;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=51egtrYlcc3KLYREypwOlBJzz92nJ73p6ur+tpSuW64=;
        b=LyuRGKfrZvlBZpKNm5NkxQsf02kHjJOukCSy1My/Whrtx9DeeK1msLxdzOh3kt+fyM
         86gvN9stEAaLsbT2bq1UiHTTcHz9uqq3mEQ7XkiTpRuwTf+6DMeIX5aAGuhHR6vvwPAU
         PtSUPw6jxk0PJtlcxC4ZltLINiop6QrEd/DzsuRkv7nF9tUN11zWFIaYuo/KcIfXAAT9
         hBZMpFXm8NaUb+rTkZHAEJP3qsvMIChpaXF8WO5CJWrKVIwkKqMrreSf6IEUH2y2WXI7
         Sl2H5KnBs1roTzGLajaQXnMq4kW+fkyhmefYYbZN7tkd0kz04icNtBi7WX0/sWre8gsT
         cTkA==
X-Gm-Message-State: AB4q+uHniU7uZWOmlNKJptu9fxPkUVzFzPWNOS8r8FASbJLERuhiZ6PI
	kzruorYyorGCh4lNWgF4sgamdGb70tFCvHYKl+UsX0jY2qYir6BA6MzGeHosZY75D4I=
X-Gm-Gg: AZFdTZdj18sNUbtZ864C21V5759g7X5kN9MWrA5eWqXk6A+RRZJmfUIaUWYi89Sjeil
	aQVFtfb3kN7UTCiWk/p0CwE/LO87vI/BsUrxCXU6DjPSfPQ9/TEvkha2HFogXGXQDik3q7t7BHa
	+oX4X0z+XCL3/ly5krAxDx6CX371SSjk8Z/5l+QILq3GHPbwHF41Th01x8YMtavHkKVWfwGdG9U
	b8GDtLW5BVJdzQpvpOXdW29WwqZxz7BZer/Rk6y5QVzG5B4lvfIrgN8HA96ljcBbL6IU7jRVO/Y
	dVVpZHujySTT/Dt6pHM7XrD5KBI6kP5448Qsk/PWIKabGyLB44NmeNEgyBeoJdNnlSL3z+IJfIg
	1pp3ND+RmSTfWV7v4uUKiFCLuPFWEyxl5se5JCKnRtF0IBq917V52G0wk6TxrrRosJN4h4gW88R
	VJyui/MQEW4MsxdlCaBf/6tUZF/DJ4+Kmozb2OBABinAWpDbEUh1wCYk150Sz/nmS2mORaHAcrh
	f6fNUrhj+Il+hrG5HoLzHLfchZ2EwwCSmd85Nd77MMPn4wX6lPS/Kx50p9ANT6TIZ/sO7QDMv2i
	RRk6oZMREeVYxSkm9j/1aTBqHGKzUn8hOT8qnw4+qV6+AvuhuZlRwBVLIwC8RTKR
X-Received: by 2002:a05:7301:3c0c:b0:389:cc12:c59b with SMTP id 5a478bee46e88-38a542ea5camr3414450eec.24.1797426893128;
        Wed, 16 Dec 2026 05:14:53 -0800 (PST)
Received: from localhost.localdomain ([121.134.184.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm11983429eec.11.2026.12.16.05.14.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:14:52 -0800 (PST)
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
Subject: [PATCH v4] cxl/memdev: Report a firmware upload timeout as such
Date: Wed, 16 Dec 2026 22:14:46 +0900
Message-Id: <20261216131446.2837-1-unsung0317@gmail.com>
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

Also list -ETIMEDOUT among the return values documented for
cxl_internal_send_cmd(), which is where it comes from.

Reviewed-by: Davidlohr Bueso <dave@stgolabs.net>
Reviewed-by: Alison Schofield <alison.schofield@intel.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Reviewed-by: Richard Cheng <icheng@nvidia.com>
Signed-off-by: Unsung Lee <unsung0317@gmail.com>
---
v4:
- Added -ETIMEDOUT to the kernel-doc return values of
  cxl_internal_send_cmd() (Alison)
- Added Reviewed-by from Alison, Jonathan and Richard
- Rebased on v7.4-rc7; it applies unchanged

v3: https://lore.kernel.org/linux-cxl/20261210123920.55430-1-unsung0317@gmail.com/
- Dropped the Activate FW hunk, per Davidlohr and Jonathan. The patch
  now changes Transfer FW only.
- Rebased on v7.4-rc6.

v2: https://lore.kernel.org/linux-cxl/20261208081927.11259-1-unsung0317@gmail.com/
- Dropped patch 1, per Davidlohr.
- Removed Activate FW from the changelog.

v1: https://lore.kernel.org/linux-cxl/20261204125028.540278-1-unsung0317@gmail.com/

 drivers/cxl/core/mbox.c   | 1 +
 drivers/cxl/core/memdev.c | 3 ++-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/cxl/core/mbox.c b/drivers/cxl/core/mbox.c
index 39485b6bcb97..9e25e65e7238 100644
--- a/drivers/cxl/core/mbox.c
+++ b/drivers/cxl/core/mbox.c
@@ -270,6 +270,7 @@ static const char *cxl_mem_opcode_to_name(u16 opcode)
  *  * %-EFAULT	- Hardware error occurred.
  *  * %-ENXIO	- Command completed, but device reported an error.
  *  * %-EIO	- Unexpected output size.
+ *  * %-ETIMEDOUT - Timed out waiting for the command to complete.
  *
  * Mailbox commands may execute successfully yet the device itself reported an
  * error. While this distinction can be useful for commands from userspace, the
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
 

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.34.1

