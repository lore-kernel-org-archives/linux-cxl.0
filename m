Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392694;
	b=aU9zQbynnyBXEEhKr4ThPP7U5+j/gtfLePj0ps8ZgqVtU6BwyJKBm9qDvvAuNsjPsR1o
	 Yx/GdCFwVBF+WFe3J+J1O5ti9NCTXaxn8hjQb+UouGBb6dIf8nZNUJkshzMHpR8p7lKzl
	 LztBnkvX3BXfNpsz2jeDESnj4OFNmmK5tpepbWh0GW2AtWIJeErcSgqow6bM/s4EZVNpX
	 WLASYg3hTeTtKuprycqxQWkKIR2cwjU5q/gQcDMtE+jXzKWrHP4zgnlT0f/YW5ZyPDUQF
	 AldXKjxIu9ogrqVT5gZDbvD9Dzj7tObzBQr5yHKpdPlqw+vzoYp9k8/HKWfGISVkPhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VSvQYAHLTgoetrg91IjgzKG2tgiT22PASwoCtixETf8=;
	b=WtX57QzAj9fBlk6jMRdQkYsrEya95fA0PLwpcd+T93U9B48LHRPwZUtG/wJL6RalUAhZ
	 tA+TOalecN6rwpjrjVBTPhNkFAy/clvKy4TaXnPCEJyBJv8ssqSsGsCgx1ZUlc0Onydt9
	 W/juRpslge/IFnIxv0RH06fR77dk1+a3TRS/qzlbvTbPChIiy+63lickaEx8wggPjmD/N
	 M3VWTBJwr0PnyFwHvPAT6ye2KNHJh2w/2meXY3lopdW1q5Zh29IRvblR5rxksEstDCbfg
	 fQ/Gz/ro39DqEWn0XI7toZGTxZMwy7VetOZBrXxmmO2iBIaWvQTcVGjWp3e8VSZ+u/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R7MaJHs1;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B38606A682
	for <linux-cxl@vger.kernel.org>; Fri,  4 Dec 2026 13:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85B38606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R7MaJHs1
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso519829a91.2
        for <linux-cxl@vger.kernel.org>; Fri, 04 Dec 2026 05:58:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796392689; x=1796997489; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VSvQYAHLTgoetrg91IjgzKG2tgiT22PASwoCtixETf8=;
        b=R7MaJHs1ooJa0+OSyGMvJyyD5SafnmIH484owaBDtWCaelKnqu4Jy3IDZEBMrhv2qT
         fDGzo0whAXpGhT1ZArqhU2RaJO3iCoVbatwOEqu48Y3AxZR+6E7PKEMT52ReRy5nwuRZ
         f1AyWL0cYvyq/1u+Pi5sG6oDEKMX6iXIOvGe4cG2op+bi/f15HfBJNunjmyHvkFJv4d1
         cjyLhna7rW68c2H7IjNEr/Rlq7JqdVeuCpR/8JjOddrosS/YYlueDkVPdZpcH9RZpm0d
         G3CQ2JKuVSrvxvAEFsGm4tBVAy/aqdkprCzGwEOZ+TOMMK9OjMG4qEW8P/nw/4nHMLeZ
         8UAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392689; x=1796997489;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VSvQYAHLTgoetrg91IjgzKG2tgiT22PASwoCtixETf8=;
        b=2h9JUtx2V7uw1yklzYGQde9tnn4otMvp+/UUahVtqQ4cD/uqdvi+d3+Hi0p4F5X8Qz
         h6sFnE3ZDM35f/L+0OqNUY/lwyWAcBBB4rcsxYO2PjRLF3+ckq/ALBhVDWa3m08JOx/J
         Ee3qJwQWIHnjZhNmODAI/HA0nZ4NXGjJN29BOYCy2hmdzoCrjcjYnjZ6WV752VI2scPU
         K9N69IVRSAITPhSkWB8yKsO7PwF/auneWaPPg3szqEtAR72K7+YLMUAAVrqI4RVqOHPj
         SdF6xdU2YyG10PucVb0VE6vMGAXDw2pHYNLELAPknkA0aygU0gxqw0cm4B5/uorueeui
         5tiw==
X-Gm-Message-State: AB4q+uEukN2U8x5wjrvqvMreO5IGdUS85nrNJxZNsnRHj/mrcm1OPEkC
	MSkLmrvzwhRQzdiA+6zcEOq8zZOlgbTpqUxLN6P18uzsMkAZA/0IuHU6i7jMdmMn
X-Gm-Gg: AZFdTZfDXKOXuJ99IB36m7bNKWhXE/vcXb74wyj1zxZV9on9udqN5U9ICi33wO5Q972
	Yn8xIfsfmrymSE9Ti/t/bT9nsr6n8Egp/+fhoc373jyECkNVUaRyz6RxhAqRDT0i2VpheYyUO1Q
	7RLAJbBy90Zwsf4uBdEqtACMmUST/EK/ZQRCnE3oiDgKQAnvwgRVlS2C9TO8qbAZkCkP/1btZ/h
	Q78IjBbNt31/u7bT+5nbbbLwkp9m4vCcG27qba0dApXg+c16o3r6qwESJvrIFEDunCkiL266z7H
	AmjKGI4VSrV/A0QVNzWT6qxHsnHHIn0HYJdAVZAlZfA4D39cRM9+qJ+lQdHvyffSe2OsXpartin
	nsipjwe95SkbZes+2pTORnHdDcniQ7HmkF/hdZRxu0ihhMnVKTeJOUStzpIgmu4T6/c9heENN1l
	mCi2U6w9pCBJ5TE1r9d+6ESnZlje3zM7RFDpuabVoswNaYD6q/L0GJum85QJSt0cn/u481d8mUh
	RfClj1Zru9yw0oCWf5Ehyitk1Rzh3NLbcQT6wyqqn4Hab9TsND4HEehl68QQ7EGWjyy2aOhJk4c
	ZKU2tzNMtyY3/xhkH2WNphSCVzFrGtfRp40Dtt3nYKI=
X-Received: by 2002:a17:90a:ec83:b0:3b3:b595:2473 with SMTP id 98e67ed59e1d1-3b5e06a0c4fmr1782189a91.24.1796392688761;
        Fri, 04 Dec 2026 05:58:08 -0800 (PST)
Received: from localhost.localdomain ([121.134.184.225])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1388210asm1532296b3a.53.2026.12.04.05.58.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:58:08 -0800 (PST)
From: Unsung Lee <unsung0317@gmail.com>
To: linux-cxl@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dan Williams <djbw@kernel.org>,
	Ira Weiny <iweiny@kernel.org>,
	Li Ming <ming.li@zohomail.com>,
	Richard Cheng <icheng@nvidia.com>,
	Ben Cheatham <benjamin.cheatham@amd.com>,
	Unsung Lee <unsung0317@gmail.com>
Subject: [PATCH v2 2/2] cxl/acpi: Correct the add_cxl_resources() kernel-doc on a trimmed window
Date: Fri,  4 Dec 2026 22:57:54 +0900
Message-Id: <20261204135754.639574-3-unsung0317@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204135754.639574-1-unsung0317@gmail.com>
References: <20261204135754.639574-1-unsung0317@gmail.com>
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

The kernel-doc says that when a System RAM range spans two CXL windows,
the tail of the second window is left for dynamic region provisioning.
pair_cxl_resource() only pairs a root decoder with a window that covers
its whole HPA range, so the root decoder of a trimmed window has never
had a resource, and no region can be created in that tail.

Describe what happens instead; region creation under such a decoder
now fails with -ENXIO. No functional change.

Signed-off-by: Unsung Lee <unsung0317@gmail.com>
---
 drivers/cxl/acpi.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/cxl/acpi.c b/drivers/cxl/acpi.c
index 13609e2e98..bd04780a15 100644
--- a/drivers/cxl/acpi.c
+++ b/drivers/cxl/acpi.c
@@ -832,11 +832,14 @@ static void remove_cxl_resources(void *data)
  *	|-- "CXL Window 0" --||----- "CXL Window 1" -----|
  *	|--------------- "System RAM" -------------|
  *
- * ...where platform firmware has established as System RAM resource across 2
- * windows, but has left some portion of window 1 for dynamic CXL region
- * provisioning. In this case "Window 0" will span the entirety of the "System
+ * ...where platform firmware has established a System RAM resource across 2
+ * windows. In this case "CXL Window 0" will span the entirety of the "System
  * RAM" span, and "CXL Window 1" is truncated to the remaining tail past the end
- * of that "System RAM" resource.
+ * of that "System RAM" resource. The truncated window no longer covers the HPA
+ * range of its root decoder, so pair_cxl_resource() leaves that decoder
+ * without a resource and no region can be created under it. The same happens
+ * to the root decoder of a window that is removed because an expanded window
+ * contains it.
  */
 static int add_cxl_resources(struct resource *cxl_res)
 {
-- 
2.34.1

