Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102297;
	b=Cl0gDEUequHAEyqovlVGNVIRC8ezftMin/wBOs0sBGWev6PUhnAt7kg4FUF5Rfastkzi
	 Wq4dzap/zjaJ+APGgDWBuoglkSULohguOEhDWgGDjJuZmzqU7I90DlbmhSm/muTrgnHSv
	 S8r9duJPukEykAJI2z8uJx/602zsevOkPZ1BC0p68fUcxCfBP8aq/ejUo5YwMxQPMZzt9
	 ic+Utk2Y785w7KLSSylMWmVzm8cI/7UQe/2MCGvcpD4A/pPwgVEMtwFisiPRdgPfSLdNs
	 S93qP0c17UfojtrvlXDa9ByaN6TMadJAaSch4C9CzLzDWFm7rah6puNrx+msbgGt4lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=4sAaBg0wkhFgRgugkdWFbI7Dl+PFenVr22NtxBfGkd8=;
	b=2XtMOLhYwpq6w9yb6VJQVJWpAIVUXb/f/n0cVF9CXDlINANA6KhETWOWA1sCCjEimLYc
	 oyI1Zb/ezVR6ovgECWBHvRt13mB8jAk3nD5fLy7VAMdfBb5ociry/X0RcEttR526Qlv6G
	 LOKHkO+azGlVtDOZm6Z0yDdsQh8C9xD4w7M5CprsjZY5cnNtC3bgmZpz0sdaAv5glDQob
	 RdCW+9zD+GgwSZiu3pDwF/NNbGnY8JcKFto8w5imM81J1TWK18uPuHAT+vxrbZJHJTRca
	 GoGx/pqUg+Hed4kfv0icNzswWBjmgneZpfdhCmiv12IwMf6LCst57cjhlHZcL5OKOHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OhJZQ92M;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC18606A31A
	for <linux-cxl@vger.kernel.org>; Thu, 24 Dec 2026 08:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FC18606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OhJZQ92M
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso3015236eec.0
        for <linux-cxl@vger.kernel.org>; Thu, 24 Dec 2026 00:51:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798102296; x=1798707096; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4sAaBg0wkhFgRgugkdWFbI7Dl+PFenVr22NtxBfGkd8=;
        b=OhJZQ92M1DU6ao/DtYVm77KS7gAv5RtPjk+16SF9CS2qAD6+FW7FIEe5O1YHo8BsaZ
         LEthjc7s+IMCmgHlzHa1F7JjxrNZ2SmKFWyeR4QAEAxmjeaYD7DUIaCk6OD2zA7rtSUw
         IZ49HtwlVS70S/V9LzIKXRJYSr2licUc7LNbRPALt6bBdhuRyU4RTfapSVitaG8AThmC
         xQc2gugA/FmeFoen8L+hssUMZAlrulvnXCYuJ6nop2x62lQ1RB6oPlkrUnzKiAFvR9qY
         vpAqX/Bl8czkrqbCHmrYfAhbB4AsG5OEa6SJBwcqb1b2zgNk41uv0DdZaDu0dxdEhNCY
         ZSYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798102296; x=1798707096;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4sAaBg0wkhFgRgugkdWFbI7Dl+PFenVr22NtxBfGkd8=;
        b=kFQtmw1pZPEscRHewC3ggqb5KQniZmE1r70TsmmRzDhxA+TMx/vpyD3aDqR1PcLYE5
         O3DTGnmuZvtIQLI+BT3iQI1kXZtfmdAsxKms8PoOm6mkchYElpWlhHHYbGvP7YMqp6Wu
         HFo50KVj+KZt1SMjetTnLOvTruLUHzhN3T+AVHpaVBkgZ2Ybn0wZRh/TvJnT5gtYvmMV
         RaEpBzT0e8zwNEly7t3/EnlGwvSJjorDZ8I+eo9iSjSzrCwKpjBZsoieKr2/6ckR0VQY
         FPWqfO8/K46E9fxQF+OOqAtJmhJE2kYOGYrb9mMSldGCBKUikFNrSfPYgvSe/cqXtlT1
         IsYg==
X-Gm-Message-State: AB4q+uHltsxa7EtCBm3qPj740W1Sq84ZWsTDUoHKyDUBN1zNQqGONQsy
	6qngpvajSjIM+D8Oiu10AFmEupnkN67j3ThYdl6ISl9ZN3G1y0anGXHi
X-Gm-Gg: AZFdTZeHhJ3vM7LGH8igaKM70h7yGn52wqO4ZGX94+bYDsBu2JU2q0QLWg0CCBTNKMe
	G3i6d/ZGQvmSPMSW7ieAlt/SJoeVjhsL7l7fGH3gqkb6Ny1fHolRrWYam60EtMXvUp5xuwiMCLf
	y70jpuqMxejrkbcFsgs942/XVTL29PqbLDazq2XdDeuiCqnL9nZJ3RtZjMhNJcwyvPGiw/lENPV
	h4OtCeut5FNckCYksGW6hM/vPpYkcCR1aL2alf3fZtk/TE9PXX6yBFrZSnduMGmvdGfth0QXnVq
	XuPWc2m133OLvZ/0OU+2jDwaB9YxdlhT7Kg0byTTQMuyklcySqjfdQlXdWbFWTRsAklGCO7brEn
	WE20PPf6X7tv1n8/c/tktEf07qQhD4ta4VO/+/uKrzDepXCJ7Tgd/aClUAO41cVY45pmVdI+7PE
	7vvZ+PG7X0EkYr/CLdizFFYkk3SU23nzmxPUR6CJdkuqkjOrSmVMAtfbaJXcgQ1+X5X7hz0RVWE
	cIgQ+k6+osNuhUjbk0OcIdxe1MVzWqTm0fNcC1rFhOASe2u9VYpnScIJxnYHG1GorkcfTWdkV1c
	srx0dD/4e30bYBvITDtek+3xzlFO+SPQUf/fvwcip61BM2xI6KPaKnbFDLcFu0SorbJa7GFT01e
	Fc7C77Zk=
X-Received: by 2002:a05:7301:3c0c:b0:381:c532:3d88 with SMTP id 5a478bee46e88-38b278d355cmr10249952eec.23.1798102295568;
        Thu, 24 Dec 2026 00:51:35 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm15059670eec.25.2026.12.24.00.51.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:51:35 -0800 (PST)
Subject: [PATCH] cxl/region: Don't read p->res after dropping the region lock
From: Alex Guo <alexguo1023@gmail.com>
To: Davidlohr Bueso <dave@stgolabs.net>, Jonathan Cameron <jic23@kernel.org>,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Vishal Verma <vishal.l.verma@intel.com>, Dan Williams <djbw@kernel.org>,
 Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>,
 Richard Cheng <icheng@nvidia.com>
Cc: linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 08:51:29 +0000
Message-ID: <179810228961.3858999.16809764537767677485@gmail.com>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list

cxl_add_to_region() samples the region state under cxl_rwsem.region
and then, after the lock is released, passes p->res to dev_err() when
device_attach() fails. p->res is protected by cxl_rwsem.region: it is
freed by free_hpa()/size_store() under the region write lock.
If the region is decommitted and its size reset while device_attach()
is failing, dev_err() reads the freed resource. 

Copy the resource while the lock is held and print the copy. The lock
cannot simply be held across device_attach() because the region driver
probe takes it itself.

Fixes: a32320b71f08 ("cxl/region: Add region autodiscovery")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
     cxl_add_to_region() region.c:3875-3889: p->res read after the 
	 scoped_guard on cxl_rwsem.region ended (3878); only cxlrd->regions_lock 
	 is held. p->res is freed in free_hpa()/size_store() (region.c:722, 748) 
	 under the region write lock. Trigger: device_attach() fails while 
	 userspace decommits the region and writes size=0; free_hpa refuses 
	 while the region is active, so this needs root and a tight race. 
      
    Build: Compile-tested with x86_64 allmodconfig: drivers/cxl/core/region.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/cxl/core/region.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
index a048bd5c06cb..9deb414e1a5b 100644
--- a/drivers/cxl/core/region.c
+++ b/drivers/cxl/core/region.c
@@ -3839,6 +3839,7 @@ int cxl_add_to_region(struct cxl_endpoint_decoder *cxled)
 {
 	struct cxl_region_context ctx;
 	struct cxl_region_params *p;
+	struct resource res = {};
 	bool attach = false;
 	int rc;
 
@@ -3875,6 +3876,8 @@ int cxl_add_to_region(struct cxl_endpoint_decoder *cxled)
 	scoped_guard(rwsem_read, &cxl_rwsem.region) {
 		p = &cxlr->params;
 		attach = p->state == CXL_CONFIG_COMMIT;
+		if (attach)
+			res = *p->res;
 	}
 
 	if (attach) {
@@ -3885,7 +3888,7 @@ int cxl_add_to_region(struct cxl_endpoint_decoder *cxled)
 		 */
 		if (device_attach(&cxlr->dev) < 0)
 			dev_err(&cxlr->dev, "failed to enable, range: %pr\n",
-				p->res);
+				&res);
 	}
 
 	return rc;
-- 
2.43.0

