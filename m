Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125898;
	b=pYVSyWiJ3fM9BLZO5bFuTdUq+5mhpsH+fMsxlxbjc2/UilVnBNbqqJDqTorluSlxYuzs
	 ex+k6J46MhbIOscid0/6F+8Uqla6GqlL/hvTlnbmckW70fWr2vT329eXE2HRYwvc1PwDZ
	 EYKRnuedPTylkHZOPi6mBPpcitNgJplFhQdg+QFUs82B87X+uDdQV0WMfU0fNKtQCOrDh
	 ztFBnKwrNch9d1WnT9YFFw0RBPNgQm5w1uamAxwnSvJdyQIB/7a/8iflRhxKiksYbCqIE
	 O6C7yVCpCMipWSBjfWDVSbmBWWfVELpXOR6bAG8GDExXC/RU3fJYdB+IG1cbnOxWHFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OHaVkA6uHLcJmGKg/7LpT00iqjPLT2ecF3q2Qt+e+6g=;
	b=Mlpb43jVFb7afBfG1E+OytJVTA9SDWuFnkrqh6z0OQ+gYbmIYtxnOPy4MFuqtQ5wqQX5
	 gfiVpfwiVFLHC4tvJ37VIm1ViQozv2TCdEvdRtgdr+REuMv4kDFFCxUVMUg5nPDZzJHGC
	 trSHV10iuqrowMKolj/OalMaL1yizb+PR9BwpoRKx1s4rfr/6WaUmzZ8KB8BuTPp6FP2j
	 geTHw0rrjXBMLzhmam+rNFe65+oH4Dqhp/ke3AWE2qCaNvkQSKGBy5e4hphK4GT7NfuHH
	 C0JKrEd7ZtINlOPnijkl4fh1HPlEyINXBaK3mmSZDW7iMpZC7x6j94whPYE7dCQA3oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vHWqJ4TP;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57961606A31A
	for <linux-cxl@vger.kernel.org>; Tue,  1 Dec 2026 11:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57961606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vHWqJ4TP
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso6024707b3a.1
        for <linux-cxl@vger.kernel.org>; Tue, 01 Dec 2026 03:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796125897; x=1796730697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OHaVkA6uHLcJmGKg/7LpT00iqjPLT2ecF3q2Qt+e+6g=;
        b=vHWqJ4TPaykajfTN0yEwZBiTEFMeMlkMwKBvDcomuiKYy1mCxHrFND6SxvQ/5vkGD7
         beVW/zqmYn8+iK0OC6Zxg0HQu26y8TUVzAYpRRzGtPvlER/f9qOXZtEDFw8t6xLY94hf
         JPyj2ANmbDbEb/jWfjUGNq9vbRiv7UD/vlhXACTLuY07mOmVknnRXM+MjTwcp0px69Om
         d/rWervIkBETu330Opn4B3nmOfEmjTmtyAg8XkihBCLcjzeczxPlD1q5/NTCAfi87K/+
         ye1ZIZDWwt+WomWDgG53W2VEjdBtJ8hC90azUtDolMjO/rL0IungvP60gn6f0snJRJUT
         kvqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796125897; x=1796730697;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OHaVkA6uHLcJmGKg/7LpT00iqjPLT2ecF3q2Qt+e+6g=;
        b=eBaYBFUrT6nS5oPXMag3FVquAvL6WNtaLM1faJPoiGeG5KqrsinHGOZ2yja7uK+JvF
         U2USCtWBPNUOC7nlT8mYg8vqBdbDy3ISZr6aW48fMa7eqVRpvkS98HoLQDIEYqh23AzZ
         Gr9NTSPAkGEYgnJRjdyK0ouxQ7+cqmREI6F4VdO9eoMs2qODtZlukA8Bh4D/8yQ3yTAC
         3Ok1CT8q1g+7vec6dfsS0atvf5j3LkYgXduCi6h0rbKWz8uCKQG6q7wOnz7KSjq/ROLh
         ZQW1puc3wDO0OE44yACZeFA7NW6hGFGTsp6hxbl0Dh97QBBYRVU9p/i0WFn/IUVmx7gE
         bHEg==
X-Forwarded-Encrypted: i=1; AL+hErGeo3lE9Qh7VSvshYo7ckbXaiYW3jI4UigZ+W4yfoypztoE+Jv/vRfmepe7gF62UQJdqH8OPthHzfY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ysOX6e9QVNG4aiijLX79Pqn15RSeXcqyxqHnLom9VGNJCCVvG
	RUJAcv4Y/aUhNvg+ZK9u+SwcvtPpAzhFARto7Aa/E/h8/AuInSLirGrD
X-Gm-Gg: AZFdTZcw51GsUHiuoF1vLHj8DlsBs4iw8tjWUbcQX5+qSDSQL92eT5bxuoElIIjAz0X
	1lnYWVjStLVz1g1aYYI7aKUJ4eqbynUFgx3r0nVTZKQMGW/mAzK++TJZDqRyBqr07PIAh7Mr/qs
	zDCjXvaD3pH//HkM/Au6FvoAmGVKkiqHP2vo3AAE5UmqYEEd2FMTvo2ASMf8UaQK63HH9WthX0t
	tsu/2NtDTy3fs7jVlY3YXktwNZ3eMhz1rFCgoJxaMR6wol8A/5gGXVc1s1HV0g/1rUTW84cWA4r
	IHDNQqCOzci+CDVZnqvRUNJZkuF24rCjZd1KhlD+ZiK8nTHroAyE338EI6TUOUHGoKF1ZFNrXcf
	5KtwrTHDGOwcLG3EdiaIp64y02gE8v+vIgc0EqaUHl+mJrWZs6BEm3UF5q2tmJ3CYMobWQ2BYor
	3oS7v2zwL6JNiSpCeQRegWXmYheDGvMQ6WkW6SW1G6wEJ05Us1iH0UpWBaeKuqnu096C2ridBeJ
	vtJTyL8TNpvyPDLNAdTeij29EbKuSlpTtqvzJ1ImLvUZIMDDYbQjdRyXJdDWX/NOwQ7mNOz2G55
	m4GwA0VIUcpx313eDbGCqq6L7moq5VYg3k7gGK52eQ8QIpQSO7DUrw/aAcSJ
X-Received: by 2002:a05:6a21:e083:b0:3dd:a196:ffcf with SMTP id adf61e73a8af0-4014e25b74dmr29433937637.31.1796125897310;
        Tue, 01 Dec 2026 03:51:37 -0800 (PST)
Received: from mrlim.localdomain ([220.118.50.121])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c272sm20076157b3a.19.2026.12.01.03.51.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:51:36 -0800 (PST)
From: Mirae Lim <lovemirae94@gmail.com>
To: qemu-devel@nongnu.org
Cc: jic23@kernel.org,
	linux-cxl@vger.kernel.org,
	junjie.cao@linux.dev,
	anisa.su@samsung.com,
	Mirae Lim <lovemirae94@gmail.com>
Subject: [PATCH] hw/cxl: reset the CXL Device DVSEC on Conventional Reset
Date: Tue,  1 Dec 2026 20:51:28 +0900
Message-Id: <20261201115128.597068-1-lovemirae94@gmail.com>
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

The guest-writable fields of the CXL Device DVSEC (CXL r3.1 Section
8.1.3) keep the values written by the previous guest across a system
reset or Secondary Bus Reset.

Linux writes only Mem_Enable in the DVSEC Control register.  On the
first boot Mem_Enable is 0, so Linux enables HDM decoding and sets
Mem_Enable to 1.  After a reboot Mem_Enable is still 1, so Linux takes
the device to be already configured through the DVSEC Range registers
and checks that those ranges fall inside a CFMWS.  Range Base is 0,
which is outside every CFMWS, and the endpoint fails to probe:

  cxl_pci 0000:0d:00.0: Range register decodes outside platform defined CXL ranges.
  cxl_mem mem0: endpoint2 failed probe

Restore Control to its initial value in ct3d_reset_hold(), which
clears Mem_Enable.  Control2, Lock and the Range 1/2 Base registers
are also guest-writable (cxl_component_create_dvsec() gives them a
write mask), so reset them to 0 along with it.  The DVSEC location
comes from the range recorded when the DVSEC was created
(cxl_cstate.dvsecs[PCIE_CXL_DEVICE_DVSEC]) and the field offsets from
CXLDVSECDevice, so nothing depends on the current config space layout.
Only these fields are written; the DVSEC header and the capability
chain are left intact.  Rebuilding the DVSEC instead, as Li Zhijian's
2024 patch for this problem did, rewrites the extended capability next
pointer and drops the CDAT DOE capability that follows it.

The initial Control value is shared with build_dvsecs() through
CXL_DEVICE_DVSEC_CTRL_RESET.

Lock is RWO (CXL r3.1 Table 8-1) and is cleared upon a Conventional
Reset (Section 8.1.3.6), so the reset runs after the RESET_TYPE_WAKEUP
early return.

Fixes: e1706ea83da0 ("hw/cxl/device: Add a memory device (8.2.8.5)")
Signed-off-by: Mirae Lim <lovemirae94@gmail.com>
---

Notes:
    Earlier attempt by Li Zhijian (2024).  v2 was dropped from the CXL tree
    because it broke the CDAT DOE:
      v1: https://www.mail-archive.com/qemu-devel@nongnu.org/msg1034316.html
      v2: https://www.mail-archive.com/qemu-devel@nongnu.org/msg1035281.html
      dropped from tree: https://www.mail-archive.com/qemu-devel@nongnu.org/msg1059233.html
    
    Testing:
    - Reproduced the endpoint2 probe failure on v11.2.0-rc2 without this
      patch.
    - With this patch, 3 guest reboots and a system_reset all pass.
    - Checked the five reset fields directly with setpci.
    - Also checked with sn= set, where the CXL Device DVSEC is at 0x10c.
    - Setting Secondary Bus Reset in the root port's Bridge Control
      register restores the five fields as well.
    - cxl-test passes.
    
    Not covered:
    - Root port, USP and DSP DVSECs are not handled.
    - RWL behaviour (fields becoming read-only once Lock is set) is not
      implemented.

 hw/mem/cxl_type3.c | 30 +++++++++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/hw/mem/cxl_type3.c b/hw/mem/cxl_type3.c
index 1ff01121f8..82a7a72d6e 100644
--- a/hw/mem/cxl_type3.c
+++ b/hw/mem/cxl_type3.c
@@ -334,6 +334,13 @@ static void ct3d_config_write(PCIDevice *pci_dev, uint32_t addr, uint32_t val,
  */
 #define UI64_NULL ~(0ULL)
 
+/*
+ * Initial value of the CXL Device DVSEC Control register (CXL r3.1 Section
+ * 8.1.3.2), used both when the DVSEC is built and when it is reset.
+ * Only IO_Enable is set.
+ */
+#define CXL_DEVICE_DVSEC_CTRL_RESET 0x2
+
 static void build_dvsecs(CXLType3Dev *ct3d)
 {
     CXLComponentState *cxl_cstate = &ct3d->cxl_cstate;
@@ -371,7 +378,7 @@ static void build_dvsecs(CXLType3Dev *ct3d)
 
     dvsec = (uint8_t *)&(CXLDVSECDevice){
         .cap = 0x1e,
-        .ctrl = 0x2,
+        .ctrl = CXL_DEVICE_DVSEC_CTRL_RESET,
         .status2 = 0x2,
         .range1_size_hi = range1_size_hi,
         .range1_size_lo = range1_size_lo,
@@ -1343,6 +1350,7 @@ static void ct3d_reset_hold(Object *obj, ResetType type)
     CXLType3Class *cvc = CXL_TYPE3_GET_CLASS(obj);
     uint32_t *reg_state = ct3d->cxl_cstate.crb.cache_mem_registers;
     uint32_t *write_msk = ct3d->cxl_cstate.crb.cache_mem_regs_write_mask;
+    uint8_t *dvsec;
 
     if (cvc->parent_phases.hold) {
         cvc->parent_phases.hold(obj, type);
@@ -1382,6 +1390,26 @@ static void ct3d_reset_hold(Object *obj, ResetType type)
         return;
     }
 
+    /*
+     * Restore the guest-writable fields of the CXL Device DVSEC (CXL r3.1
+     * Section 8.1.3) to their initial values, so that a guest booting after
+     * the reset does not find the Control, Lock and Range Base values left
+     * by the previous one.  Lock is RWO and must only be cleared by a
+     * Conventional Reset, hence this placement after the wakeup check.
+     * The header, Capability, Status and Range Size fields are read-only
+     * or device-defined and are left as they are.
+     */
+    dvsec = PCI_DEVICE(obj)->config +
+            range_lob(&ct3d->cxl_cstate.dvsecs[PCIE_CXL_DEVICE_DVSEC]);
+    pci_set_word(dvsec + offsetof(CXLDVSECDevice, ctrl),
+                 CXL_DEVICE_DVSEC_CTRL_RESET);
+    pci_set_word(dvsec + offsetof(CXLDVSECDevice, ctrl2), 0);
+    pci_set_word(dvsec + offsetof(CXLDVSECDevice, lock), 0);
+    pci_set_long(dvsec + offsetof(CXLDVSECDevice, range1_base_hi), 0);
+    pci_set_long(dvsec + offsetof(CXLDVSECDevice, range1_base_lo), 0);
+    pci_set_long(dvsec + offsetof(CXLDVSECDevice, range2_base_hi), 0);
+    pci_set_long(dvsec + offsetof(CXLDVSECDevice, range2_base_lo), 0);
+
     cxl_discard_all_event_records(&ct3d->cxl_dstate);
     for (int i = 0; i < CXL_EVENT_TYPE_MAX; i++) {
         ct3d->cxl_dstate.event_logs[i].irq_enabled = false;

base-commit: fae886567b48c672977acde6b775dd7e2d2121c1
-- 
2.34.1

