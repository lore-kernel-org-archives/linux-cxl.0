Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388635;
	b=MHdFofF5O7edcjkAsURhMbdKD6BY7ZCcWoJCLF0np9L3SDAgqNzX+CDWldlNGxQ8r/0H
	 eWLBLDk0H6pwt7NbtG95F0yNOTjZYYVV+6H7qvubuAsSSAIK3v4j/4Li+9yhFMq/KICuV
	 yGIM6JwvQPcLAn4/PbokliksaaektA17ZHqYOHA3YBqNKxxjIo9H75+eLGi50P6+A6liS
	 ICNFclZlcJaolvuthlbT86gMHWSqRBc530xEzr1s0hICYNaaaY5vuQJeAml0sC8qaYfeZ
	 UK235JW2/ac2ZxSxquIAT4YCy9ZkF+RECRq1WxVLMNVcCKHLnw2pefvBkgc9ASgYxqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=36Lc9+Mw811VUXl4YNTM+930hOuEWKZj1YvvAtSMJdY=;
	b=S67ujXnw4aFL5m7nKtx/pdEOzt6mgSuMqqd6zWz3XnpUBpRobcY9xo4zVj5V0HGx/Zmc
	 jA5P/3SuHHZ44PyMgNQaNHae79UYZ7cu14UsrG90R5LtDxHcjSMIuloe5fANqi6HQ+XsJ
	 dkZd217CzGpJx4BNLEHRvTpxftrB/F/xWiKjkmjW01TvvSJ62lIZQ0+Yw8dKUGenebLvJ
	 KtF3mfarqhKatDYSj8TSmePq8l7buF8jTaZscHtNx3cODnoFJd03PBu9sJz0Bd8jVRn0q
	 mEIdFN6J7/09RhTmtyHRMV5cKc7muiCEZ0bla6IkGKp0L9+M73ngZQewevnAJ1GFlDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ElI6jzag;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E76606A322
	for <linux-cxl@vger.kernel.org>; Fri,  4 Dec 2026 12:50:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57E76606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ElI6jzag
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cde5a7d7849so475453a12.0
        for <linux-cxl@vger.kernel.org>; Fri, 04 Dec 2026 04:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796388634; x=1796993434; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=36Lc9+Mw811VUXl4YNTM+930hOuEWKZj1YvvAtSMJdY=;
        b=ElI6jzagNVWVfgD+s7AaRCWz+aF9ceP82W1SC01QG3O5f869oJ5PmlxEbDawqcoA7+
         KLAGvyPiHBIdnJ0evDLMIczVh3iTd+ZvHpMtgRDUa0KZOD8baR9gcAeMxRuiXa5Wyu6t
         jiuzdcXGsYBv+H23Iuqf2pXpFWB9WqYPX5fjkOV10icTXpLAkWg1ZQ+KPeyAobMj8JSQ
         +Pa+2fOjeR+xQPgr/9Fdm3bFn4Oc4Z3kSc6ZDyzs9XztESGcmCsj8/5ykXTQhJlmGeT2
         89RKAHjqHOkmf9zorDM/MmEMQccEQfd1yp4PQg5tt+7kHZ05B4kI96Mv+StftUnT1qpr
         qOZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796388634; x=1796993434;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=36Lc9+Mw811VUXl4YNTM+930hOuEWKZj1YvvAtSMJdY=;
        b=egs+YB8GG9CQdAayPlPOJS0z6uZQvVoHA7gl1053hV8xBylMaBAHoZx6pdgNyN23xR
         lmUke0RwaqcquwOxW3/1BYVZy2wW6wWlI81xQ+73481OGxKdLQOxZiSpkvXO2s4vyA20
         vsYsrzquo7xx6MkKyxyRWe6pcX3n28UcgZTUTTR6hGgcxTOT65uhUSpKANlLs5g5EhRl
         aqM1eodYbHRs/P9FnQFXs/AN2qD4Zc0wAOmq02FeSimVCjfgnJ1TTgtlswBXordGS0S8
         10PwQf4c+Bonng8TmDq3Rl53IYIBMhHjioOU6E6UaoM7WuNC429+LUjpLx0HpEJaPQHb
         MAJg==
X-Forwarded-Encrypted: i=1; AL+hErHoKVf7Rclwza3OC+gdmuTdA/WRAGrnR6mvrk9TBbLnwdslHewU+CyZwFw6m1jM12lL+Cxv0GAtSZQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGT6BueLKnERHOqZjjk6Ap6iYE5xe7bPuuvFDwWWwJjiBjQFePg
	YCF7OdJjYd3HhmX3O296HvpOxUNp1JV9ZlooTuTXW7XiR2uKnGuI/+HU
X-Gm-Gg: AZFdTZd2Y1oO93dQFcYdUKKJfvB8F3T0omm9H4fYuG+JfRcWzwRuLf3+Iwl4IvWJEjs
	7GFz51COv2v0o/jdbUzDKcmwseurXJ+jqN1Cx2dclfPhQKqO9/Shvlxx4ORIIsiVPwWvNTyJGsG
	v8a2TEDUd156O1rHQUsx9CrZSBouqGDXIOQpOZIGaEQhoW2ly9eJ4uWsr/LRrVUoLRt0/VF1HJJ
	bYmLex+SEVPxe8llYu5IS/y86/P0/5e2NxxXIh8A+pGFkI59Qxk5X3pAQ52oe3oYAuFLZIub+bt
	npPPmREyJfbtYxQ8mTbT2hTJpbOcvHkfuPNtbcaBMqkBr4KR6rG6v8izY9DtlTIRWAfKfMoaj25
	HKLF47FX06gUzNLfzV+S1bySS8GGILf7tS+YU38SSDdGJGPXq9F7gbHLaMd8wHpQTLQtk8ceU8o
	kiftk1jAc+EkgarrZ4e7BdnCEbJRDSNscSy6HFZfvYcO1gmA/9pDnAuS+dcw5b+slKfOUyVQalG
	ttm7iSUnJuRO0eBNVcEkMlMU9zFeZYH4VbMUqxXohN+lAQ/RJvNe9HXrJwWLL5ucjU4mlgm6gYd
	QJKs/2t5cEo6FNbEYkWAUAAsp4npOykfN+D/klCYCr4n
X-Received: by 2002:a17:90b:53c3:b0:3b0:9a1b:b709 with SMTP id 98e67ed59e1d1-3b5e06de08bmr1642770a91.54.1796388634493;
        Fri, 04 Dec 2026 04:50:34 -0800 (PST)
Received: from localhost.localdomain ([121.134.184.225])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de138818e7sm1459730b3a.54.2026.12.04.04.50.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:50:34 -0800 (PST)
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
Subject: [PATCH 0/2] cxl/memdev: Fix firmware upload with a background Activate FW
Date: Fri,  4 Dec 2026 21:50:26 +0900
Message-Id: <20261204125028.540278-1-unsung0317@gmail.com>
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

cxl_mem_activate_fw() sets no poll_count, so when a device runs
Activate FW in the background the firmware upload fails at once with
"timeout waiting for background (0 ms)". Patch 1 polls for it like
Transfer FW (30 x 1 s). Patch 2 reports a wait that runs out as
"timeout" rather than "hw-error", since the device may still finish.

This does not depend on Davidlohr's "cxl: Userspace background
commands" v2 [1], which keeps Activate FW synchronous; it also applies
on top of it.

The spec gives no bound for activation, so 30 s just matches Transfer
FW. Open to a different value.

Tested in QEMU with the x-fw-activate-ms/-fail knobs from [2]: the
base kernel fails a 2 s activation; with the series it succeeds, a
40 s one reports "timeout" (the slot is staged later), a failing one
reports "hw-error", and an immediate one is unchanged. ndctl cxl tests
unchanged. No real hardware.

An AI coding assistant was used to automate all QEMU testing and to
draft the changelogs. I reviewed the code, the text and the results.

[1] https://lore.kernel.org/linux-cxl/20261202154404.4016305-1-dave@stgolabs.net/
[2] https://github.com/davidlohr/cxl-bg-tests

Unsung Lee (2):
  cxl/memdev: Wait for a background Activate FW
  cxl/memdev: Report a firmware upload timeout as such

 drivers/cxl/core/memdev.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)


base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
-- 
2.34.1

