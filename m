Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388639;
	b=FxIxMXtcsK5wTNsp3Q+nIHwt2bz7Ay/GixuA6OKk/sChTfGkSlGcTfBae3ulKgB47ZeZ
	 LkDJpFdg3oyRlF6HvkfFbROB0tCcroPUDLeI7R3usENz05ihdI2WzddzRigEwBabqp24J
	 0n4GQ8ZZSyrNbUir6C2RfEbuOgI4XYxmy4C7qVTjwwyDnT7b1O3DC+U9fU39HAS4onHQE
	 zwndqsnUJhLNWcSK8bSIBjNUKAn+Qoa+YH8mx6vtN8H4lvRXaXMl+1t/vujYVPF2vFVNx
	 HDjSxlG54aQ1nHG1+HSkNwyDVpoYdQ8xXOhTkQ6qrpTr/xm9PZIs0TmISPg+xeWjdaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NZuKQhGQ2qX74dTM1uWkAu9VcNSuIEwr5AVI+j2zc7M=;
	b=OMbADfwSDVlxpina27g+8Lza+y/lqqA85yvGE7m4mSXGJUafTuT5166aSuzEeq7P8zL/
	 nfVrmWigohthgJlk0aq04psDpKvhVhbpPKJEwDwAAS5UiZs+lDEOfi/vwuXbnOpPwSyKA
	 RaFB4U+WFL3WnwJDvSkERhdECKfWLP9MU+QrDVJgcrK6EtdSQR815vMnqPW2Yq41AwSkM
	 YH0a+u6WLQyFgw2wWIe/S6eRXrDpN2jm9Id4to4QciM8yHxwJQv1rHwRaD+ESzuwStnMC
	 v5nY8QTEfaYi7vz2DyOC4UzbSSCdxUL7ForH5ki+MhyLm6vavHP8vpi+mIMWntYtPKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t9mnjkej;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C803606A32D
	for <linux-cxl@vger.kernel.org>; Fri,  4 Dec 2026 12:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C803606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t9mnjkej
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so1161746a91.0
        for <linux-cxl@vger.kernel.org>; Fri, 04 Dec 2026 04:50:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796388639; x=1796993439; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NZuKQhGQ2qX74dTM1uWkAu9VcNSuIEwr5AVI+j2zc7M=;
        b=t9mnjkejhbG1Ia3pOpEAaAXb16AZ6EqzVt6u3DOXuAkn+cDbHygZiA9IK5I7RTTUZg
         ACptcjXac6XDMwd0EmWhx9a7UuB+2HyOWOWKeoD+fsF1y7BQIIu6DedbA26hbruemlep
         Smx6Kxh5X+mduW46UfjoFOpJ66/WUAKCcbn/oc4ilFq+cvIhwfWNJ1OAgLSIGpwYDaOZ
         /GVfny7Mngbvn8ssYODKp8/sTSZXYo9PWiyI9l+VYIxvvowy9wd76LAddFTyWTG7GueD
         YtYCF+QVFaSgTMq7jTzJJ+Lej8+ilxCkgSPxldjzyKB+Xs3+76Fpbv1vff5wKlnU/7ro
         d8Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796388639; x=1796993439;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NZuKQhGQ2qX74dTM1uWkAu9VcNSuIEwr5AVI+j2zc7M=;
        b=MNswMFOctJ74KoQpuiXBfMxWcNX1r58Sf1D6fqlHyFtYWvusxnPclrvIdtBL38xHv+
         fzNqtlxTwTCM18jSTELSP37zzsweOtE71dR7M0KoM8J8u168Ewt7Lhf6QoMcOpXWLIZf
         /sz+RyFZgoODuj/Up2TX7PKJvIwtJTPwxUXxVEJdCmR7RRx12T4Za399bzldQGM+aJfP
         pB0S/0qIvoin7DymCNCFtqj6mxF5qwV4pTr0IpBejivGY5GRV20Fuxn41zrnfDFrar6p
         7Tju0fLuq6bmU8Fp9J0pC9o9af2nDIqg0GmpNFwnhOKSdN566Cpo+3XDUifACZpHQG1z
         kURg==
X-Forwarded-Encrypted: i=1; AL+hErHVxgX5lQbDf95jHvqN6vRHfWUuR2l7wQE0qm0uTxVa5eKmYSljS/4nrIaBmDRkXlUoR2m8olC1k4Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTrkJwvAmJmte/vAaYde2wUVH5gyFOKTr8+ygtAEhtM8hMmDlJ
	LsYVhPh+J8KcuTbF5nve3o9Q+nkeiWSxdGQNRAhVG/f8djiUypQmAVBM
X-Gm-Gg: AZFdTZfSChX0cg4XiIvFDHg8FzMYQkxLy/bdo2JsA+XOBdp8fN5bZoXXUwVcVz5N7y1
	Gts3LStKxqpnbP9w4NO8eNifKxAclstXcVhUNrUdJ023o+2q4xEbWjUgrWc7U1YQgXcQeudWtqF
	Xo6Y23WFHs2JVRGEDBil+0m6hOw5kCkKpfRr/0s/xi8EydXEo98JZ7yl0LRueCWjDDlenO3C/1o
	0T/H9n6Yuzf9cGh9tx30HUAOKVluW+0ezEal7/Hv2velqZpIjxtaVLIAZQKNAVltgW2ZgGVKdLW
	U+J99CPMEsc2+Z1tMHrOuybpwqMX5y6qVDGW7AUOnxu7wo+Pm40UIY79JOuWAYpshkArMOuca/x
	sK5+l7sgYQcLNCDyQ9zoye/xSNyY0OLfhL/cH0/HNy68Kw71qwdFuX3Zwa5pJCOStzEBR2BxUMj
	y19han6lwZMNyiBCzUXdj97H/ig4drXK+9xEgOcYtMKg9Mv2gXdnES9kiDWbg42gb+B9Ya5alTZ
	yGOnRkXS9YrBSJ0YTcD4+7jaUG+AJfRoxRY60Lsqpbgc+MCpzSyvryuXhWYgW28F28QegOshMxQ
	C9lDj6HR7my3NmjHmBDSoFKi04SpyfKon8hI+9cGlhs=
X-Received: by 2002:a17:90b:39ab:b0:3b3:fe38:d8d4 with SMTP id 98e67ed59e1d1-3b5cbcbc631mr3981104a91.34.1796388638550;
        Fri, 04 Dec 2026 04:50:38 -0800 (PST)
Received: from localhost.localdomain ([121.134.184.225])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de138818e7sm1459730b3a.54.2026.12.04.04.50.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:50:38 -0800 (PST)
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
	linux-cxl@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] cxl/memdev: Wait for a background Activate FW
Date: Fri,  4 Dec 2026 21:50:27 +0900
Message-Id: <20261204125028.540278-2-unsung0317@gmail.com>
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

Activate FW may run as a background command. When the device starts it
that way, the mailbox driver polls for its completion poll_count times,
poll_interval_ms apart, as it does for Transfer FW. cxl_mem_activate_fw()
sets neither, so the poll loop does not run at all: the command fails
with -ETIMEDOUT right away ("timeout waiting for background (0 ms)"),
the firmware upload ends in an error, and the outcome of the activation
is never read, while the device carries on with it.

Poll for it the way cxl_fw_write() polls for Transfer FW, every second
for up to 30 seconds.

Fixes: 9521875bbe00 ("cxl: add a firmware update mechanism using the sysfs firmware loader")
Cc: stable@vger.kernel.org
Signed-off-by: Unsung Lee <unsung0317@gmail.com>
---
 drivers/cxl/core/memdev.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/cxl/core/memdev.c b/drivers/cxl/core/memdev.c
index 787988e92965..85edcced308d 100644
--- a/drivers/cxl/core/memdev.c
+++ b/drivers/cxl/core/memdev.c
@@ -953,6 +953,8 @@ static int cxl_mem_activate_fw(struct cxl_memdev_state *mds, int slot)
 		.opcode = CXL_MBOX_OP_ACTIVATE_FW,
 		.size_in = sizeof(activate),
 		.payload_in = &activate,
+		.poll_interval_ms = 1000,
+		.poll_count = 30,
 	};
 
 	/* Only offline activation supported for now */
-- 
2.34.1

