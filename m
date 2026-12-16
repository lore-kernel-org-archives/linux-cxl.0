Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385204;
	b=KZD+DRwqcdn4ZMHWb9o4ZhFcrkC4EW56QSBnSPZjxvEbaoX8XoSzHWOIg2okr07JfZyi
	 xcbtxsMHVye72Dad7L9ukibQqErgoTu1UcxUgtV+3FxSGsvfhLn7N7PTn/9Tei9WalMav
	 6UNBLYFiwkYJH/IQ4HfNK/K9CbJUOHRgvzLNXAteoNQAaWLlbA9lwFyo4uIssd5JwC57R
	 FFHRkmZcHouA2yhKi6vsLA/GJR27j77uFnoRSjL0TtFZ5VsqRPnRdaqwm6XF5ffY5GPwm
	 JgZLtnfeg+vUdbte/zDJ2GqD7PsNyGORlwqp0ziGGYLr8BJwGYhClMHME63tnXOGEsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dsCPaytaJJTpCi89UuzStqKcnACxB+kYrIj2VMBceB4=;
	b=p/a6alkwuk2QrWlqPhNm8ESFiq108PoofQjfmMvFXpTXYDZkaC6+337i33UuaOYVaEUp
	 1A22aAGKlcuRbDcJB1BQwpsRzeGSOObsFFGREjV42R35GRFc8M30HhOVI7N82ZB/uicsh
	 ecxFkkYXUnuv58CISNeTkX6eEhWLCjnBAGU/YR0JnBy0BtTKdC1WYqmiUg6P38eOSh13d
	 WV81Gb04CJF3oshlPhvBgfao1ycD7JO7mAtuH309pmnOTo+d3uAbvH3IUGKpY3+2b38fj
	 lXDN1Zxosur7yrsoTD/7JbrS4M6K8x7P2Zhlsd5Vg22oc5vzooYr6K4gkS1NfTXWPtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IcVp8VU/";
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F91E606A324
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 01:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F91E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IcVp8VU/
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so2034454c88.1
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 17:40:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797385203; x=1797990003; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dsCPaytaJJTpCi89UuzStqKcnACxB+kYrIj2VMBceB4=;
        b=IcVp8VU/nkp0lIa8iEu8dqr7HaWPbXPjROpGc74FgQmdkdKPqps6vn5qA4Dr7JQG/q
         CN27vnCqlblgkL+02kNw8UH/jcB4l0JMGH6Xa2/HY8l5svDbLChcX6+ILJcJQSC9uPFl
         S+rHy3idHnTZy/aaQPEQkRh7ksoKtn30T6Yzu/Mzshx0JiOCa5EFgNye/nhUgL+K+OBS
         7HkvhJyG4LvozCtn1DVHB3Hz86fYeqUUVyuF5UkRHZB6C3FMop0q5m7Q3IzuNu0+ZgRq
         E9WD7rJGp7CgRTHhWJQ5ka42A08mEpks74AMPVi+DCVUoSk/kqhN1f1kzl/Sp2Djy9xD
         264A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385203; x=1797990003;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dsCPaytaJJTpCi89UuzStqKcnACxB+kYrIj2VMBceB4=;
        b=x60dK/68/NpvIHA9gmp4V7NOiBqvlBgRZ11IEsAmWNWFrkgGn/p/mOZrErXzlC462B
         UELemI7iloc3GYuQFpMaCnNnWvZ2NoAderGSOrGGKk5CLhZP2EI4nCgIMx8ivLXrDoG5
         Wpve10oRYboNW3S7LB7XYTTj00fnvSAiMpnO/jCCIWoV/4Z+4hM1XlqhTYRgZCAs1+wU
         IK2wOyM9Lc+0+rUmVm1hUdU4s0+3fQSLnSKH9BaHN/qAWOVrXmk60+vXEMVJfEgeJjEb
         D0PKKHASSvv8LXBVTeR3m4mP0sqfJ5dJd/oTyA0ErzoK0gKa9tM58c66rIsPEydOWLma
         WNGg==
X-Gm-Message-State: AB4q+uG7b7kdkXrwTYy1P+p+aI/XPpt57BrMK0p/4jPEVSNBP5Vg3bOd
	y+AVBajXtFJT4m7LeHmrAwzRPSmq+OXq2VxMGPoQaPHwYeB8jeKHeki0XhFU4MPH
X-Gm-Gg: AZFdTZe8HCKUsHVcOKVZPMLm1LKjMhA5nGYBc1IiGy57Hy9m2Yt2o75j5hl/O4D8W79
	tESPkPUijfqsM2ONNqklssl7BLcuTIW7HJ7EPIvWc8fD1m+RAqsIChkn3YjcV5udvoff9u37TzW
	s73sdgPgCMuCe5v1Atto/ehDMVLcPTOi6uO5wM1fppFb2ibzWpiItDyWT/fLWnzLETWz7/7eRHK
	qSmM4XsSVp/qVMpyoaAuCjYCNmzJeuTQzd4PSzb7WQ/U/eYwhnCLfffzPsh2XfFbLH+HK3PyYnH
	L2g/S8/k14P3daIrKZbiEcuVzgc8kZAHfRwbOjRwh1wTz0Dbg8d4OW1a9IFa5c3MEQTr+zbpKPN
	MR2272wt/huS5nV25hmYMsgUJcLXRXgZ5Fqnmmv1k5qKZdL7O58PDdlSKToaDplUoLeZA5uSyIC
	3yf6xPhtncYaxfk980eu+jvYiJSmVvzTtuJFTlFyVfpdtrloEo2lTawqzPLBfqeE+Uy3oOrd24N
	aXIy2umul/IkNANusZgqyvthTmQGxzBFufnxMUIoFxz6Kwl074WQPmB4EqBdiJUYxwQi1nTvmCS
	/3peLx/V4GHDiaHLY/uYp8+hFkhrI7wMSey0+uzs2VRTLMCTTHgH4ucnaXBwomljxu19lHPkQwH
	rDipmrzVr
X-Received: by 2002:a05:7300:3b20:b0:38a:42e6:fa9 with SMTP id 5a478bee46e88-38a577e4177mr748776eec.27.1797385203232;
        Tue, 15 Dec 2026 17:40:03 -0800 (PST)
Received: from cxlqual.. ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1da8sm7978385eec.2.2026.12.15.17.40.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:40:02 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
To: linux-cxl@vger.kernel.org
Cc: Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Li Ming <ming.li@zohomail.com>,
	Gregory Price <gourry@gourry.net>,
	Richard Cheng <icheng@nvidia.com>,
	Ben Cheatham <benjamin.cheatham@amd.com>,
	John Groves <John@Groves.net>,
	Ira Weiny <iweiny@kernel.org>,
	Anisa Su <anisa.su@samsung.com>,
	Wonjae Lee <wj28.lee@samsung.com>,
	Junhee Park <jh9934.park@samsung.com>,
	Heesoo Kim <habil.kim@samsung.com>
Subject: [PATCH v2 06/20] cxl/mem: Drop misaligned DCD extent groups
Date: Wed, 16 Dec 2026 10:36:24 +0900
Message-ID: <20261216014157.17959-7-anisa.su887@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216014157.17959-1-anisa.su887@gmail.com>
References: <20261216014157.17959-1-anisa.su887@gmail.com>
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

From: Ira Weiny <iweiny@kernel.org>

cxl_validate_extent() also requires that an extent maps to a host
physical address, and has a length, aligned to the dax region's mapping
granularity.
A misaligned extent makes the resulting dax device unusable, so the
group it belongs to is dropped, like the group of any extent that fails
validation, rather than accepted as a partial allocation that would
surface a broken dax_resource.

Based on patches by John Groves.

Signed-off-by: Ira Weiny <iweiny@kernel.org>
Co-developed-by: John Groves <John@Groves.net>
Signed-off-by: John Groves <John@Groves.net>
Co-developed-by: Anisa Su <anisa.su@samsung.com>
Signed-off-by: Anisa Su <anisa.su@samsung.com>
Tested-by: Wonjae Lee <wj28.lee@samsung.com>
Tested-by: Junhee Park <jh9934.park@samsung.com>
Tested-by: Heesoo Kim <habil.kim@samsung.com>

---
Changes:
1. Alignment is judged on the host physical address the dax region
   maps, not on the DPA: a decoder whose HPA and DPA bases differ by
   a fraction of PMD_SIZE (an arm64 64K kernel, a DC partition at an
   odd multiple of 256M) would otherwise refuse mappable extents and
   pass unmappable ones (Sashiko). The check is made in
   cxl_validate_extent(), which holds the decoder the HPA comes from,
   instead of in a group-wide gate of its own.
---
 drivers/cxl/core/extent.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/cxl/core/extent.c b/drivers/cxl/core/extent.c
index ab234e61de45..ed638b94267e 100644
--- a/drivers/cxl/core/extent.c
+++ b/drivers/cxl/core/extent.c
@@ -2,6 +2,7 @@
 /*  Copyright(c) 2024 Intel Corporation. All rights reserved. */
 
 #include <linux/device.h>
+#include <linux/pgtable.h>
 #include <cxl.h>
 
 #include "core.h"
@@ -161,6 +162,7 @@ static int cxl_validate_extent(struct cxl_memdev_state *mds,
 		.start = start_dpa,
 		.end = start_dpa + length - 1,
 	};
+	u64 hpa;
 	struct range ed_range;
 
 	if (!length || start_dpa + length - 1 < start_dpa) {
@@ -178,6 +180,18 @@ static int cxl_validate_extent(struct cxl_memdev_state *mds,
 		.start = cxled->dpa_res->start,
 		.end = cxled->dpa_res->end,
 	};
+	/*
+	 * The dax region maps extents at PMD granularity in HPA.  A DC region
+	 * is 1-way interleaved, so the DPA offset maps linearly.
+	 */
+	hpa = cxled->cxld.hpa_range.start + (start_dpa - cxled->dpa_res->start);
+	if (!IS_ALIGNED(hpa, PMD_SIZE) ||
+	    !IS_ALIGNED(length, PMD_SIZE)) {
+		dev_warn_ratelimited(&cxled->cxld.dev,
+				     "DC extent DPA %pra (%pU): HPA %#llx or length not %#llx-aligned\n",
+				     &ext_range, extent->uuid, hpa, (u64)PMD_SIZE);
+		return -EINVAL;
+	}
 	if (!range_contains(&ed_range, &ext_range)) {
 		dev_err_ratelimited(&cxled->cxld.dev,
 				    "DC extent DPA %pra (%pU) is not fully in ED %pra\n",
-- 
2.43.0

