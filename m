Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392688;
	b=m9k/YRMoahAvBys2e+6+MR0J7AfbaxXfdKNWASypJCg15reBLCQIaRanEkQuPfUpiZY0
	 gN1ssKOW5ZywCknDnIfyquD4WnSnHzREEwU9gHjz93DJCZeA9ogCuR6FlKYsAl4mvq3Nn
	 EW6QT8KOUXZL1b3plXHYDrrqwb150BUkFGvW3+LoKVlDFvn3hDzePWz3PPl6MPT6cp667
	 Bq0UBpeecpCJ5BnrdF0xvXiahtRjNKYdXbwaWGroh9CP0GMlwemuJG3TI17YcMp4lChAY
	 WIdmPv2+usx73r/8x6k7KcRG6zIPnk7+VC+OjIX5Bo6Ju937uFjNhnHB2v6lYL6rKnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yWfht2BDKOtYgQ14lX0WqOPfrFp/0KK7jO7wZxavZPg=;
	b=aydaxNyt5lPcfSF8E29TsjgcbKbMKZH0fz12EYaYT9bcWI8vpwth3s0RLdUWO5M8lTC9
	 QCwQ/CtI9OJp1eA/+45v/lT1gDfzBrbyOlMnUiN3DKruOhLa9bPSo99HF3OCvJeaym26F
	 SPW3X1gtk0nA1OPZhy3gOLEZi/EdUVm/8zqTsIoLDmfuB3J8+YoJxynxV5ClDD9QjccDE
	 051PgBnN/zDfcCle4G7IITuzNPK1Ze3Fi18AgO84cuXePRDxPV4K65U6mlWolLZisABSy
	 Tjlc2noBYW3mTFvrkASAdcOPN+njRVDX2F42cAaR0wQpHTFVBe8osR5prkbkizSSYlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jaaVH/s7";
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C41F5606A686
	for <linux-cxl@vger.kernel.org>; Fri,  4 Dec 2026 13:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C41F5606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jaaVH/s7
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so665736b3a.0
        for <linux-cxl@vger.kernel.org>; Fri, 04 Dec 2026 05:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796392685; x=1796997485; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yWfht2BDKOtYgQ14lX0WqOPfrFp/0KK7jO7wZxavZPg=;
        b=jaaVH/s7RaKXodCto27Io1/GmZzjxNDDZWZn60wCqZFz9QefKPo+ERcwQMpticPmbN
         AMn4BbP1CScK8F/2MP5TQTBv8Zn7aJ67k8bEEDwHCJddxqorotUO59YNHtpF3O4L73Wn
         1ih7OvShxxq+hCChfpvAIWu753c1PAXVD5+gs5ibf0JVojvNWF8M+tA6iD5P7f09nZcN
         IZMHF2jp1h8rIKFRnRFjaPDsyes2oFncLG4K8tJ9EJRI6RFNdqL18h9XKrbgs7cmtklw
         0wCq4IS8MF02LZM9B8mPrjXN9RRjfbDWvlom4JNT6EKut+Ga+wpooliYuTiukqs8/P7W
         br8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392685; x=1796997485;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yWfht2BDKOtYgQ14lX0WqOPfrFp/0KK7jO7wZxavZPg=;
        b=c5UKIh/bd+J6hEniMowwrN0RvgAR8Imk8sDWUAfcDOBtvEAWRcN+vzyHnKT5ikPUeV
         oSFWWrFWD6JsNZ+Yry6gxKFj13tlXTJ4sEdwopl4aT9asvWozuPX5yqouhD3xIZPpikh
         T+9LiKSAC3oUlyuLMwIYZa2cDVMQgAs8YCBE1XiMUBCS8s70eAeVz/Fk7vPPvCfFYMvY
         hO+aaCvIHgHPFFSvjGay1pghPSNhAPV6p0a0cO6PfVOABR4dH4CVThOKZVEIuDQ9lljS
         /KRkRC4ANstd+8yfaGACK4TwoYLWBBG0gujEQP1EC1aLoEBnuLc9GU8IDtBxCSSZn660
         jBsw==
X-Gm-Message-State: AB4q+uEK6knFjb3IKeEGE/PBO7TVUxL+uOjcQ73z9IdRaPn1mui2R2bu
	XwFAm87zPXdxCqsG5foXDpTEudYurtsbmhh57lEzIx7M+5x1CxuZnYdANdBb38Fk
X-Gm-Gg: AZFdTZdK49n41BRy8zfaIxWn+6KdArgyfLTD3aR4kqWhevV4WV/JK0Xa+l+zAsihBRQ
	yhjov+w/sfCJD6Z1pWwU3ZsxzQGwjDY+/G/ypmo5NIcQq1EJErVEEY6b3pRk2RaNZGEP36Q2aHW
	OTzfcycf+fdojp2mJ3h+Bg7ymSkwg60RegU24KjFyBYfh5SzmfM2qkmruO/9vCq9Q+WJc3qlKd+
	2PuWuWl4LjI0ZQiydUiET7m5uXptS4VUIVQAH3EG6WbMzKaxhiN61r6Ux8Ol3xz9IGuKS7rnlrQ
	mZIPFq0E7PYQfmgES0e+zv96IliWId6TOvrhDA3GnthDgaV09umf+AmJyQl7mbKmt8qPuzrv9c8
	xGoTW0fbWQNZa28ebwxB5mLH2rFYSjP2FZkxdzD/92yOq/jsnlE10Kz+lCl+J/LoDY0Xjri/vR5
	UOp/6gZIqkM02OXqsw6/5X9MrSaPSOK6IzjXko4n76iH7ysdsYkAkL/J/0YiCQjSOums4QQ1PBn
	KsE7OPxN0gSekGN4Um5YjsMjyQo9PEMWchq7jwOUuQdgOktuWMxoNz9Ww6LWhHPFV8faAkrs/De
	EsS0C7yfwN4I+ORVjuSlRgZTt5BMsSsHkLGKRCGX2fcP
X-Received: by 2002:a17:90b:6c8:b0:3b0:a757:4f85 with SMTP id 98e67ed59e1d1-3b5e053b59emr1676735a91.2.1796392685017;
        Fri, 04 Dec 2026 05:58:05 -0800 (PST)
Received: from localhost.localdomain ([121.134.184.225])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1388210asm1532296b3a.53.2026.12.04.05.58.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:58:04 -0800 (PST)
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
Subject: [PATCH v2 1/2] cxl/region: Fail region creation for a root decoder without a CXL window
Date: Fri,  4 Dec 2026 22:57:53 +0900
Message-Id: <20261204135754.639574-2-unsung0317@gmail.com>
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

A resource overlap can leave a root decoder registered without a usable
CXL window. Setting a region's size under that decoder then dereferences
NULL with resource_lock held, which can stall other resource tree users.

Both the sysfs and the auto-assembly paths create regions through
__create_region(). Reject region creation there with -ENXIO, before
either path can use the missing resource, and log the unpaired root
decoder with its HPA range in pair_cxl_resource().

The oops was reproduced with cxl_test in a QEMU guest whose 64-bit PCI
MMIO window overlaps the cxl_test mock windows. The same state can
arise when a firmware System RAM range starts inside one CXL window and
extends into the next; that case and the auto-assembly path are from
code inspection.

Fixes: 23a22cd1c98b ("cxl/region: Allocate HPA capacity to regions")
Signed-off-by: Unsung Lee <unsung0317@gmail.com>
---

Notes:
    Test details
    
    cxl/next 5ee57f66c2, QEMU 11.2.0-rc2 (q35, KVM, SeaBIOS 1.17.0, 4 vCPU,
    4G), Ubuntu 24.04 guest, one pxb-cxl host bridge with a cxl-type3
    volatile device and an 8G fixed memory window, plus
    "modprobe cxl_test interleave_arithmetic=1". The 64-bit PCI window
    and the cxl_test mock windows overlap, so Window 0 is expanded over
    PCI Bus 0000:00 and contains Windows 1-4:
    
      7000000000-700000ffff : PCI Bus 0000:0c
      7000010000-787fffffff : CXL Window 0
        7000010000-703fffffff : PCI Bus 0000:00
        7040000000-704fffffff : PCI Bus 0000:0c
        7050000000-787fffffff : PCI Bus 0000:00
    
    Before: decoder2.1-2.4 are left without a window. Writing the size of a
    pmem region under decoder2.1 oopses and the guest stops responding:
    
      BUG: kernel NULL pointer dereference, address: 0000000000000000
      RIP: 0010:get_free_mem_region+0xfa/0x360
       alloc_free_mem_region+0x1e/0x30
       size_store+0x1d5/0x300 [cxl_core]
    
    After: create_pmem_region (decoder2.1-2.3) and create_ram_region
    (decoder2.4) fail with ENXIO, no splat, and with cxl_acpi.dyndbg=+p:
    
      cxl decoder2.1: no CXL window covers HPA range 0x7090000000-0x710fffffff
      cxl decoder2.2: no CXL window covers HPA range 0x7110000000-0x71cfffffff
      cxl decoder2.3: no CXL window covers HPA range 0x71d0000000-0x724fffffff
      cxl decoder2.4: no CXL window covers HPA range 0x7250000000-0x728fffffff
    
    decoder2.0 still has its window and behaves as before.
    
    ndctl v85 cxl suite in the same VM, with cxl-poison.sh run last:
    
      without the patch: cxl-poison.sh oopses the same way
      with the patch:    cxl-poison.sh fails at line 262, no oops
    
    The other 16 tests give the same results with and without the patch:
    12 pass, cxl-security.sh is skipped, and cxl-xor-region.sh (line 30),
    cxl-destroy-region.sh (exit 5) and cxl-region-replay.sh (line 47)
    fail. No BUG/WARNING with the patch.

 drivers/cxl/acpi.c        | 7 +++++++
 drivers/cxl/core/region.c | 2 +-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/cxl/acpi.c b/drivers/cxl/acpi.c
index 666452c04c..13609e2e98 100644
--- a/drivers/cxl/acpi.c
+++ b/drivers/cxl/acpi.c
@@ -898,6 +898,13 @@ static int pair_cxl_resource(struct device *dev, void *data)
 		}
 	}
 
+	if (!p) {
+		struct cxl_decoder *cxld = &to_cxl_root_decoder(dev)->cxlsd.cxld;
+
+		dev_dbg(dev, "no CXL window covers HPA range %#llx-%#llx\n",
+			cxld->hpa_range.start, cxld->hpa_range.end);
+	}
+
 	return 0;
 }
 
diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
index 7573cd115e..4a1386ffa4 100644
--- a/drivers/cxl/core/region.c
+++ b/drivers/cxl/core/region.c
@@ -3106,7 +3106,7 @@ static struct cxl_region *__create_region(struct cxl_root_decoder *cxlrd,
 {
 	int rc;
 
-	if (cxlrd->dead)
+	if (cxlrd->dead || !cxlrd->res)
 		return ERR_PTR(-ENXIO);
 
 	switch (mode) {
-- 
2.34.1

