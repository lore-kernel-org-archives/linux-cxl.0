Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101984;
	b=4l6xDI7amb+Geq8EAesKYVO6y5sTiilVYLDgIMbkKD/smeuJSTJvj4lsviaIaP960kjl
	 gelgLIcztA9O6ArSuajX/wn4SB78lvsrMBCYxZWIlmQm8yRoYspmtL4R8BNzU9HIB4nfO
	 QtCOXy0rDvk9OCJwnzQ57O5+YrCHkgx/+HELkSOg/4JAyN7NWfmR+E4N+i95hqLIlJlmf
	 K6mTKFIiLfc9UxkxQ3e6FHOA1bXjSkhvrvKopL3F8aA9PyT83qDjP+mbJeaEq0JxrB6HD
	 ioj3bo7NHuAnK068O6ql0wO0v5SxtLkQAc3VDGxXhnzRGc1pA6m3kky5pg6WzOcdTJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=4g/0bUVbli1EcHy9wp5qIsYhJup6jaXBigsO2F2D488=;
	b=C9BBPMt/ppTI+LlmqInsJMKloMlXrPumWwITpVhbuSCmRWqzcAHAIVnIJGHy9NAvXrop
	 wSGvlAmUV4TJxsZMma3OtEee8HL+Oypf73J3FP7jRC5U0fMUaQrA9R0H+NI3ir4Fwb4O1
	 2fLArRgpP8g1HWEYxtndaEx5AAYcI9fRSC84rV3EdhwKazz21uzKlRAiWRS/rnjy4dfAL
	 rH64+Od0AvGAqxQplpvNuVF8N/igzyU0SFHux5uMSLzVpSMsJADKy0ADpo3OWLzRrfo4x
	 Ryq6ve3VC4Ta7VImcB1CrXi+liZ+lxuDFafpk1Df3QH00F5fiJTZn+e6B9OcbRZ744Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vNs4wkti;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362C8606A68E
	for <linux-cxl@vger.kernel.org>; Thu, 24 Dec 2026 08:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 362C8606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vNs4wkti
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f554371927so17349575ad.1
        for <linux-cxl@vger.kernel.org>; Thu, 24 Dec 2026 00:46:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798101983; x=1798706783; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4g/0bUVbli1EcHy9wp5qIsYhJup6jaXBigsO2F2D488=;
        b=vNs4wktiy5YtV0tbdGNAplmf6QgPkC6JUx9mCRwIwbxznhCTujWD/2xNtXxAiz6YQl
         TP8iIkAtmgjJtjLv59egGwTm/mBo++4BbnjSqdpWvWGBiAY/sNYUshuxIk1j5DB73OFA
         ibVgn47ksskFu2hdblBSsnEepeOfAcsF7HD9FuSHFyo0gC/8meUXWbtBOZTYiI5UcqFm
         JXsHe/2sL6LQa4DLMxTVpXAls6L4qt8s3gNrprVcSmVt7FFrYbNJw/XTNM8AZIq8tzrU
         qmUh7dvDQgHJfYKRvDnXJ6UT5WTYX8Bpk7MCshZcoMm/lTyRqmmnX7ggt/jAzkcmrA3f
         q0zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101983; x=1798706783;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4g/0bUVbli1EcHy9wp5qIsYhJup6jaXBigsO2F2D488=;
        b=Y0gtLRlku/lVPC6epwZldsuQqNvWba8xUgIZq5ChKLyxYtNmxkD3uv/ep8qncHuWv6
         B1g0HnP4frfSBxw2B7HcVGNuyex8oPN6eaukjzH3/MtIdR0fdrFJdka1LG53NPFloj5/
         21Fz6z1MzOQdyMi9Id8+qC6FaRgLTBFGnW54UmEadNMmnE9Ppsbp5RRZQ1PNytlzkXtS
         M4sijPZHu2eNMPVco1znO1IRQEm+yES/jGaqUwoBk5JOjlEF/33Ubz1/pYi44YJSToAv
         +0OGkXwMChD459lO2t7/w4ADI/HwEShJXMbRx9sPRJgPyHIjnTckuwL7a/ti5sgPRuZ3
         20aw==
X-Gm-Message-State: AB4q+uFiR23fFiV1sHkDQdl296wM7dpTkq6ualn/SCqn8e226OLnbDXf
	YOo/5hyE8rXZs7eIBfS/eu6LT5QhL/+UoBT8hkKEC4cmhYhBa4FCXc/F
X-Gm-Gg: AZFdTZdRFmFxiNsRSo4dgdSnjvocAqdITZNVgGNZWjjX5VWhBw/vTpwXbhjSLeF3Yqw
	WX4dVEsbFGlHoptMozAt3W3+CFopaEt7ZbzhyAB1poukRiEUXM6Tc/i5HKS5QJVc8CO9XD3zRWE
	bNxTWDXeBNQ9aMDIWTWBWMfg2XQECHiAC4E6RAbczoDtH/FH1X8/GVxNN2cCSm+uSquJlZyB1q5
	/OzsA5OXOqaTpT/dwHSuj66zL0tDLSrbGjTuG2mBNwpKY48ZhzkM+1YpBaG813ayEeVV9IRKXTs
	5XgzjpLxNce+R+z1JJYxtjtaUwQWNimtCf8fAHjV4sB2kjV8kuJ4figrJ+OaqHM6n0x8reKjI+a
	IJkSF3/auRjaqDvjW+P5NKG1aJm9uLajX2vLD03fBgaQLn1g2iE4zNFvjvyE0s2vMPZAo+kXEO3
	sMhXuLoIPE7voAPdqqdrYvOHPRyXciNCRN6ivvAVKoLHu6YCtowCmH9jJaFEbhXohg35OcVniNZ
	RpxXFTGCPG/MzXI1lA0xUKv6cm9RkhNdpFnChiz5SieD/o/3+KJkN6RkXlnItLVJ4vqI2xWG3jy
	k50NO6rZ2Um0ptu6yfqiNnguCklvXGSuKUG2dcEg2dIkkp1NN23xpwyIm7Qnyw==
X-Received: by 2002:a17:902:d4c7:b0:2f7:15a1:50c9 with SMTP id d9443c01a7336-2f77215237cmr58717705ad.23.1798101983492;
        Thu, 24 Dec 2026 00:46:23 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212744sm111639785ad.22.2026.12.24.00.46.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:46:23 -0800 (PST)
Subject: [PATCH] cxl/hdm: Hold the region lock when checking the decoder
 region
From: Alex Guo <alexguo1023@gmail.com>
To: Davidlohr Bueso <dave@stgolabs.net>, Jonathan Cameron <jic23@kernel.org>,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Vishal Verma <vishal.l.verma@intel.com>, Dan Williams <djbw@kernel.org>,
 Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>,
 Richard Cheng <icheng@nvidia.com>
Cc: linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 08:46:16 +0000
Message-ID: <179810197685.3856667.3284225068817879188@gmail.com>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list

cxl_dpa_free() and __cxl_dpa_alloc() test cxled->cxld.region while
holding only cxl_rwsem.dpa, and then read the pointer a second time for
dev_name() in a dev_dbg(). The pointer is protected by cxl_rwsem.region:
cxl_decoder_detach() clears it and drops the region reference under the
region write lock without taking the dpa lock.

A detach racing with a dpa_size write can therefore make the second load
see NULL, or see a region device that is being released. The argument of
dev_dbg() is evaluated when the dynamic debug site is enabled, so this
can dereference a NULL or freed region. The flags test has the same
problem. 

Take cxl_rwsem.region for read before cxl_rwsem.dpa in both functions.
This is the same order cxl_region_attach() callers use (region, then dpa)
so no new lock order is introduced.

Fixes: b9686e8c8e39 ("cxl/region: Enable the assignment of endpoint decoders to regions")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
    Similar fixes:
    d03fcf50ba56 (cxl: Convert to ACQUIRE() for conditional rwsem locking): 
      the current lock layout; callers that need both locks take region 
      before dpa (region.c __attach_target()), which this patch follows.
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/cxl/core/hdm.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/cxl/core/hdm.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/cxl/core/hdm.c b/drivers/cxl/core/hdm.c
index 6329eb3b9214..132c12d4ee18 100644
--- a/drivers/cxl/core/hdm.c
+++ b/drivers/cxl/core/hdm.c
@@ -597,6 +597,7 @@ int cxl_dpa_free(struct cxl_endpoint_decoder *cxled)
 	struct cxl_port *port = cxled_to_port(cxled);
 	struct device *dev = &cxled->cxld.dev;
 
+	guard(rwsem_read)(&cxl_rwsem.region);
 	guard(rwsem_write)(&cxl_rwsem.dpa);
 	if (!cxled->dpa_res)
 		return 0;
@@ -659,6 +660,7 @@ static int __cxl_dpa_alloc(struct cxl_endpoint_decoder *cxled, u64 size)
 	struct resource *p, *last;
 	int part;
 
+	guard(rwsem_read)(&cxl_rwsem.region);
 	guard(rwsem_write)(&cxl_rwsem.dpa);
 	if (cxled->cxld.region) {
 		dev_dbg(dev, "decoder attached to %s\n",
-- 
2.43.0

