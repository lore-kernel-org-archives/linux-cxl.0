Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427212;
	b=zFZPLbqiU3U2jS5KH6KMg+phZCR3L4YLdLel7xd+exnUaFnIHlH7ED6UYsmFCPHZpxvm
	 4G5xNcZNEKASGMOC+NQcwSlL8iugFlaR9tGXrzlP8905iB305IAFXpzxFtQqf8cCOfK7R
	 zVn1cvw7YqFOkkxKSTAIL/M09jLfNwFvZ2lKm5T/1dkW+Al0Ji1EgBhVZ8muYdl4S7hZI
	 0RTAEFrZFxERsOwAZM3U5DBvAMmKeSgxF+xruIVeTK+JcAI6d6HRSRFgNc+6NrOYzGicK
	 xQ5C+d8/9m17Fuvm8GgsQQPL8wy9Pa7qEZmtQSp2Yg3VgR09hGf0i7tWreRMIl3akNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=r50SFKHvqipEZGsM2tmPCChIwU0hV479oke7ONFmgE8=;
	b=RgQ+TRh1PLyGnsM5fsnBy3SQK/JyemunaIIe1QPfARnKgNkfSN8PWLI20yzs8Nvt3IMn
	 vRQdf6owWJTJe5kY8SQ6b7A3wSE454+Td24mu+NZyigA7P9/F4/SuUCKgWCUUB5We7A7/
	 Qa1jhUxsal0oJ+Q0pOIu5OMaov7FCQQABTkwLPW8isRbcBpfdqsC9d+PqRj0pL3w7+t+X
	 dS+4z7GlCSLwUkzNHKaPOhr/A2S0USBLjczY5ITr7WPmy7d6MQVSo21sHZhWRP+w71Tt7
	 ngBQjwtzUZEeUJvb2xL0bi2CiVkKa/v5EjTkC2DUBhIrFKvgV867SMk1sMcKAyF92Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S8DDdEAA;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B805A606A32E
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 13:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B805A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S8DDdEAA
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8f0c6476ba5so420371b3a.2
        for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 05:20:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797427211; x=1798032011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=r50SFKHvqipEZGsM2tmPCChIwU0hV479oke7ONFmgE8=;
        b=S8DDdEAAZojF0sdq9kYrs2EtFgBqkBXQzonRjXPA7927/tgg/+VgtYV60xpG9vnoy5
         rVxq0vvR8iTLeKsAx6f69bP8UOr1fjY96Eb0tsh+Sgg5hmP9zNSXYtC/dzvlozIOCZuM
         ITaRH8ocn0zXrTvuVH/5Xg7izvTOXeWhm2rrJCZuIn/QeNgCRnNjDPvFaNELyuZ1oCpi
         W1hzrr8DxgxDThm5PLD3aY0Q+UlGIUVR9kJ4NF7/3U3zleA8wAMGiDNEtjBVC7KCgwZo
         W56rxZjAFrbhrk0wTRs/VlIn7mqCuQqNfcxCw0e8UsRTAvR6A2Fbhcyk7x8G5g/Y5JnT
         Lf5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427211; x=1798032011;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r50SFKHvqipEZGsM2tmPCChIwU0hV479oke7ONFmgE8=;
        b=yWnIN1kfITDCJmqiQvYsAELJAGcHgi3qmhgBYpxSXWAdkYZviHov05Wxrjc2X58zRY
         Bkb12pjGKBWh7r3BBi7EomMsWz6WQCGutle+6puBSBXcCAu/BKDiWJBiiI6xH/ebgiiS
         LWiMrEoUXkWqsj2eiycqpP9DKmwU1XfuQ4EznpG+eIVNOgDsWYtEgCDUkflAYCpVbA5r
         fcim3/rV9Aj5Wcu9mJ5n3sh5LWzBBDsElW+ICuOYvFC6vW8ihGW8q6SkkB07ix92luDk
         XlHFDhbd857rS4IZq1ZqO+SQhhCJqjZuFAfkHkt9VF0J3rXu1JxbHeLYLALmsdJlbXCu
         P0JQ==
X-Gm-Message-State: AB4q+uEJ+SeL2FNmq+KQ1fIKJI3lu5QrD809bsFrc+8CgAHNDNHIZsap
	BF1L8IWHxI/UVe1dmdFvk5T4YMwkp72R/qE7dkw5lxWTPj/dGSSRlVi5MD7qH7ma4Cc=
X-Gm-Gg: AZFdTZdkaqzlk2PhIapMbSDc2CZ4U2im2Qjx7l3vrF0cI/pds8298tiW0PXhtnq6tNQ
	mxMoWljHMZnW2FhcdQcxkBudosGR1SFM2Ba7CxuPme20xloBPu9HBu+HcFA5mjFUcXmE5pct/Ej
	4K2Rk5q6EN3+LRtKlY4NRNeeVutbp7kqtHxldeJXxqM/Y1n6iaa2r83nhZ/MGhKz83JN1000FhY
	jrJ6flZtrmulf0DLwXU89ICybHkFtakX6UgAouyaFBVbbx8cApAodDvXXfUGcAxpz8ZQ1G1gji+
	AUkX7gh+F24T3/FQypZjnJurckMZSC/Wix42WggFTsADowqNAPakIAc/We4AmSw8hpmQxT+yQhC
	ZbKa343zawkB5a4R8M7Sek0OIlJouboVK6ep/jjKtEUWv3PnsLbVOS+gdZG3nTrQH2/TF96FqHH
	Wa3c7pD5rU2ynuez/j7rf9GDm68rfjxu0tKXMKUOBlDh1xDZQMQSI5ZMoGeK1GOmksmVKZ9e7iX
	XH8BJFCRtl+u6C+pAodwP3NLskVTZZyYUszbVI70I7SY8n4ZfWI2t3DNr/3hxDGZqan83DHF3hx
	BkmqyBNKY2vlpDMLCQTn6zgIW9LqzAY28G6tuGR17xULT2LYDIs1pqI6hwxCXaO3
X-Received: by 2002:a17:90b:4a:b0:3b9:48f7:6c0d with SMTP id 98e67ed59e1d1-3b94c773545mr1899006a91.4.1797427210889;
        Wed, 16 Dec 2026 05:20:10 -0800 (PST)
Received: from localhost.localdomain ([121.134.184.225])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95dd1sm10086976a91.3.2026.12.16.05.20.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:20:10 -0800 (PST)
From: Unsung Lee <unsung0317@gmail.com>
To: linux-cxl@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	dave@stgolabs.net,
	jic23@kernel.org,
	dave.jiang@intel.com,
	alison.schofield@intel.com,
	vishal.l.verma@intel.com,
	djbw@kernel.org,
	iweiny@kernel.org,
	ming.li@zohomail.com,
	icheng@nvidia.com,
	benjamin.cheatham@amd.com
Subject: [PATCH v3] cxl/region: Fail region creation for a root decoder without a CXL window
Date: Wed, 16 Dec 2026 22:20:04 +0900
Message-Id: <20261216132004.4185-1-unsung0317@gmail.com>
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

A resource overlap can leave a root decoder registered without a usable
CXL window. Setting a region's size under that decoder then dereferences
NULL with resource_lock held, which can stall other resource tree users.

Both the sysfs and the auto-assembly paths create regions through
__create_region(). Reject region creation there with -ENXIO, before
either path can use the missing resource, and log the unpaired root
decoder with its HPA range in pair_cxl_resource().

Also correct the add_cxl_resources() kernel-doc. It says the tail of a
trimmed window is left for dynamic region provisioning, but that tail
has never been usable, as pair_cxl_resource() only pairs a root decoder
with a window that covers its whole HPA range. Its drawing also showed
a layout in which no window is trimmed.

The oops was reproduced with cxl_test in a QEMU guest whose 64-bit PCI
MMIO window overlaps the cxl_test mock windows, through the sysfs path,
and through auto-assembly by placing the cxl_test auto region in an
affected window. A firmware System RAM range that starts inside one
window and extends into the next leaves the same state; that case was
simulated with a reserved iomem range, not real firmware.

Fixes: 23a22cd1c98b ("cxl/region: Allocate HPA capacity to regions")
Reviewed-by: Ben Cheatham <benjamin.cheatham@amd.com>
Signed-off-by: Unsung Lee <unsung0317@gmail.com>
---

Changes since v2:
- Folded the kernel-doc patch into this one, and replaced the comment
  and its drawing with Alison's text (Alison)
- Rebased on v7.4-rc7; no dependency on cxl/next (Dave)
- Added Ben's Reviewed-by; no change needed for the
  cxl_add_to_region() path (Ben)

v2: https://lore.kernel.org/linux-cxl/20261204135754.639574-1-unsung0317@gmail.com/
v1: https://lore.kernel.org/linux-cxl/20261121105714.1542859-1-unsung0317@gmail.com/

Notes:
    Test details
    
    v2 test, cxl/next 5ee57f66c2, QEMU 11.2.0-rc2 (q35, KVM, SeaBIOS 1.17.0, 4 vCPU,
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
    
    v3 re-check on v7.4-rc6 (the code is unchanged from v2), same VM, with
    two test-only additions to cxl_test: a module parameter that puts the
    auto region in a chosen window, and a small module that reserves an
    iomem range from inside Window 2 into Window 3, so Window 3 is
    truncated and decoder2.3 is left without a window. cxl_test is loaded
    without interleave_arithmetic=1, then cxl_mock_mem:
    
      without the patch: the auto-assembly of a committed decoder in
      Window 3 oopses:
    
        RIP: 0010:__insert_resource+0xc/0x110
         insert_resource+0x25/0x50
         cxl_add_to_region+0x639/0x8c0 [cxl_core]
         discover_region+0x59/0xa0 [cxl_port]
    
      with the patch: "construct_region failed assign region: -ENXIO"
      for both auto decoders, no regions, no splat
    
      without the reserved range, the same setup assembles region4 in
      Window 3 and does not oops in either kernel

    Rebased on v7.4-rc7 afterwards: drivers/cxl is identical in v7.4-rc6 and
    v7.4-rc7 and the patch applies unchanged. The tests above were run on
    v7.4-rc6 and not repeated on v7.4-rc7.

 drivers/cxl/acpi.c        | 22 ++++++++++++++++------
 drivers/cxl/core/region.c |  2 +-
 2 files changed, 17 insertions(+), 7 deletions(-)

diff --git a/drivers/cxl/acpi.c b/drivers/cxl/acpi.c
index 4516ad48f5be..9797b28243ac 100644
--- a/drivers/cxl/acpi.c
+++ b/drivers/cxl/acpi.c
@@ -817,13 +817,16 @@ static void remove_cxl_resources(void *data)
  * situation::
  *
  *	|-- "CXL Window 0" --||----- "CXL Window 1" -----|
- *	|--------------- "System RAM" -------------|
+ *	      |----------- "System RAM" -----------|
  *
- * ...where platform firmware has established as System RAM resource across 2
- * windows, but has left some portion of window 1 for dynamic CXL region
- * provisioning. In this case "Window 0" will span the entirety of the "System
- * RAM" span, and "CXL Window 1" is truncated to the remaining tail past the end
- * of that "System RAM" resource.
+ * ...where platform firmware has established a System RAM resource that
+ * starts inside window 0 and extends into window 1. In this case "CXL Window 0"
+ * will span the entirety of the "System RAM" span, and "CXL Window 1" is
+ * truncated to the remaining tail past the end of that "System RAM" resource.
+ * The truncated window no longer covers the HPA range of its root decoder, so
+ * pair_cxl_resource() leaves that decoder without a resource and no region can
+ * be created under it. The same happens to the root decoder of a window that is
+ * removed because an expanded window contains it.
  */
 static int add_cxl_resources(struct resource *cxl_res)
 {
@@ -885,6 +888,13 @@ static int pair_cxl_resource(struct device *dev, void *data)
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
index f8c88113de35..e7600f18e722 100644
--- a/drivers/cxl/core/region.c
+++ b/drivers/cxl/core/region.c
@@ -2812,7 +2812,7 @@ static struct cxl_region *__create_region(struct cxl_root_decoder *cxlrd,
 {
 	int rc;
 
-	if (cxlrd->dead)
+	if (cxlrd->dead || !cxlrd->res)
 		return ERR_PTR(-ENXIO);
 
 	switch (mode) {

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.34.1

