Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862661;
	b=pnjh3lHosNlg3vLRht4iS5X5nrGtxHIyyIJZHw36UxYpMdGiChphRTPxo+nZ7bEHz3Fx
	 m95HEe2r5j+2K3awO5VDORuhuEzK1sG3HGZu/SSDXoRNirmLJQzrIhX1OdYwpOpAm8Wt3
	 ZuixErePzARntX/iW6vyWpO36Beeet4v8O6t+KhhLryfTQeIJPSlTft9+bkBsY/1mC4Vx
	 5eIIocrPI8ksZHboFQYU37rIZJXPtv0qb6rCH2hNbpsPZpeoLM5Dy/qOVfRYts7wgkPS7
	 YupU/zc9RYL42E0RaZ0fDt623GNvWnBnZNcu94RkK5pDKwhX3MiINYhAWbAN8IVMWoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b6j/6D7eC/WfOMeEIRjkee/Ormv0A8E9fsmJw0t7zwk=;
	b=DPxscCocs1Fzf27VzzBuboYoKa91b+uZAvuoffvOoFj9AYkr7CxwEa7IigdglWgxpKm6
	 6TOZxAeBXLTgiqwyAPjQXJ8S7Os9XBM/hMUXm0oS23MbvFrDquDjsa/JG/8HoNyt4O23l
	 YY+s8QbcAAhzOMfWjIFsEiwW6sE6IpUFM+DzfKzPJ3klkwoyuiuVeAtwmfHiySV2ldIoo
	 l6h/pyVgcITifHUxPVatYFEsTVJwkYQiOQWW0YDBTHXNi8EJuPjjint33lR8MnaMp93dE
	 FGEUD0OdWqUm4WNb2MaAaPX90C4SP61rswadJapZ149l2ASAwwj0Fp0HgCO+MdX5ADw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FASALTWN;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83930606A31A
	for <linux-cxl@vger.kernel.org>; Mon, 21 Dec 2026 14:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83930606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FASALTWN
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f52b18e6d0so20320955ad.0
        for <linux-cxl@vger.kernel.org>; Mon, 21 Dec 2026 06:17:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797862661; x=1798467461; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b6j/6D7eC/WfOMeEIRjkee/Ormv0A8E9fsmJw0t7zwk=;
        b=FASALTWNDkD6QzN4elzTmBConqzff0CqrjAqbS9hsRaPzRyrSe9K3zAGyFDT+EY3H6
         zGr2HbtrI6BGR9U8eMOCeCeoxgqPswf4IQSyuHHfd9oWYAMK651EUigap7Wt7PUgbk9M
         d3QiiPI2JjU7D7PUhw8cLZEdAN/Aw4ZSxSCiJuEuH1vLQv2TLjS22kup2Qsoa0UToICI
         jTBdUBkyDWD2AynlYpJ9YdGUNQ3qP44rFsVHBw6Sd8gO9UBwt2/m7E84m1lHlr+pz95j
         ZWr9mnROAllE+0CvGLHC8xTkPCmFNzCZUpAB5IvGuNxCWZfEXMzF+6SLM92ZB//HpXOe
         apyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797862661; x=1798467461;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b6j/6D7eC/WfOMeEIRjkee/Ormv0A8E9fsmJw0t7zwk=;
        b=CihweGeFIhxMWDv45drfz3PJ8JEzxHGwyJZ5LuYn3SzG64exVZBBs45m/MgyzANi6R
         Mn5suunc6g+GqyKu7qE+zuTq9drWc0SS0jowo7Md7asZTJizgeFPiAsyeIeO8cii5y1+
         g/SvGWmhUAgrZdCuDv37V+JqJkEQjowzdvVnj7lWVtG+8k8wJNldixWLXvy8r21BpVK5
         o0MKFY69Ca9RgBM5tKlsFj/7122MdzPL3A/MaEgOTlea2hL6lYGXy5wDJI/7CPKvVmDR
         4abib1Zn/6bLb500OOLOpW7x+yvIoEyDZuSeKdPUa/6/o5KRMMuNzmfq3JaCYG17GX76
         ZlcQ==
X-Forwarded-Encrypted: i=1; AL+hErFQtVEm0RnuWx9Pe+i0wQ9Q4VuqcGCLMpQg/veS3avDfJ3+GQW2bppQyVAGrO67WUCCZGNQT0s9+4w=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4QYNAYVwGq442BNe3ibdFRxxuoaAWRjMI5264J9tVvw/5GW14
	mojvt+I2s5gfKbMooldLNdYwVi5Vs2ZXucgFA3LTw2lRHJS5YfohQWGu
X-Gm-Gg: AZFdTZe8XY354U4YGUP24/chgba1AK/XB7YYSORJlYUNZXgXF/6wBcZnZ1Z2zCBbgyk
	0/B94KCEg4cmOVpraSv/Pv5sZTL1kHV4lvScmnLF+spZmO6aWwobFt91ZVUy9ISPwxYvSIu2ELS
	NLgyEdnla5RcZPtsGsZxAto2ngYbTGuPEhrnFv2mdZWS9rF07chEhnVUlT1Eo4zGJg6Bm01hXek
	lve+yGgDd9TIV9ztGWHyJUUciPcWJ1KKrB/CrrkVtKi+4wMxH/odfoG++NLyy4au+gGZh+VK7z+
	nQAZxYlUiWMZUECFdrVwAzUF0uq4TLTNStSuzZKli8LtIo/QX/Jblst+Mg5kT6nTktCWBcdOYh1
	0OdQGCrhXchqy5zD7Lg6sEyoPTGRptp46E+2as9GPQZCfzeP92y/IDcgGHgUst3PmTMNW7TN7lJ
	WJsIBqa6BIxrmCn5jtK5j/UeEET/ADq52isv5YNsM1iv+Lpoa33TT/zU+sfFZXYnGtCj0rtYVWS
	1RXBX/IalJp6qw9bPkMexGf+dVK6+nvWf3LySqOZTi4rZYmJ9t1ytZs8g80mzlebIPSWBx9zvEf
	MaDF+UqvzFHuGmyRDHUVP+32pOOWSdCvpHmWxdS57zx7bpftCQ==
X-Received: by 2002:a17:903:2305:b0:2f7:633f:dda0 with SMTP id d9443c01a7336-2f763400b5amr3475595ad.7.1797862660768;
        Mon, 21 Dec 2026 06:17:40 -0800 (PST)
Received: from hs-server ([125.251.198.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212979sm48082035ad.18.2026.12.21.06.17.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:17:40 -0800 (PST)
From: Hyeonseok Seong <gustjr7297@gmail.com>
To: dave@stgolabs.net,
	jic23@kernel.org,
	dave.jiang@intel.com,
	alison.schofield@intel.com,
	vishal.l.verma@intel.com
Cc: iweiny@kernel.org,
	ming.li@zohomail.com,
	icheng@nvidia.com,
	benjamin.cheatham@amd.com,
	djbw@kernel.org,
	rrichter@amd.com,
	linux-cxl@vger.kernel.org
Subject: [PATCH] cxl/test: Fix pass count when random translation tests stop early
Date: Mon, 21 Dec 2026 14:17:29 +0000
Message-ID: <20261221141729.490176-1-gustjr7297@gmail.com>
X-Mailer: git-send-email 2.53.0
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

When test_random_params() stops after too many failures, break
skips the increment of the loop counter. However, the failure
counter already includes the last failed iteration.

As a result, the reported pass count is one less than the actual
number of successful tests and can even become negative.

Increment the loop counter before breaking to account for the
last failed iteration.

Verified with four deterministic userspace reproduction cases
and an arm64 build of cxl_translate.o.

AI assistance was used for bug discovery, review, testing guidance
and commit message drafting.

Fixes: 06377c54a133 ("cxl/test: Add cxl_translate module for address translation testing")

Signed-off-by: Hyeonseok Seong <gustjr7297@gmail.com>
---
 tools/testing/cxl/test/cxl_translate.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/testing/cxl/test/cxl_translate.c b/tools/testing/cxl/test/cxl_translate.c
index 25a27e01ac21..ac2be96a3443 100644
--- a/tools/testing/cxl/test/cxl_translate.c
+++ b/tools/testing/cxl/test/cxl_translate.c
@@ -276,6 +276,7 @@ static int test_random_params(void)
 
 		if (failures++ > 10) {
 			pr_err("test random too many failures, stop\n");
+			i++;
 			break;
 		}
 	}

base-commit: 6b178a07f250df126d1d2f156e6918d6bf166321
-- 
2.53.0

