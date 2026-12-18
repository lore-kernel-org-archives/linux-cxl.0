Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589486;
	b=bbowX/vkdm/5vzIMYcjDPPv7j0PdPNuWuWryFFOstPrHF9Ohi7LGBp1jMDJl+2/R1hWG
	 ljhcInLcD6bKkvYMBszp3gPdl8jNx/Sh6ooqiUn2tIVxXJd3jUySDr0JAh523AeXAT6GJ
	 aqQ3wnO6WUA7aL9a0M1t/8jwV17CVggSmh5NzyCMPQzSC55wwAb2KfrpJYaNYOCDnXn8j
	 MVWjmzs2qbfpN9ExvlCyW1tGfD74axyz8mp4hKBm1qZpcuu09rq6IQ/iREUbi2q4LAO33
	 XaDYM6ns1llR9XCgMu3ISQT84BUx+epO1dSS6nW4WLneVFrKqFi4mhK1UnxgBaRgfRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3pBBHP0v+BlMgUUnFaZp0V8CpguK1zOKsxLxisWEDuc=;
	b=bM0TlOhr6TyD1y70CK00knn15fCkCYM4hMlkkuhTti7XlWSiXZinM+jFBAt5hSYIE8nw
	 8VrtC/HxxUf+EAsyno1NoOZ642YkXAh7z+7Inw5ceFkSZHecwcDEC3gpzvgUuNod9ZIH5
	 CBzWQkgP+TyTZr7py87d3NMoh22UpzSul9J0BjZ0lE1Ee0EpCsJ1b7RWXPsTj0GxNN5t9
	 TOnsNC6wkBOg/tVeuMnPEVsxN2Y+48yJYkelsLd+lG50o0Q480Z8mTt2VDbkjQZs0hDUJ
	 5Asvn3Suuv9ypJHsPsJLbhPFxM/cmTEgzHbQpTwzodfnuaEGP6+ROB+X1T2x71aeigw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AVCtk/In";
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0FDF606A32D
	for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 10:24:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0FDF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AVCtk/In
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so2314259c88.1
        for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 02:24:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589485; x=1798194285; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3pBBHP0v+BlMgUUnFaZp0V8CpguK1zOKsxLxisWEDuc=;
        b=AVCtk/InlV5lkMV/mhebAZmvzQzAax6TZVXugRf06O5qmZ5L26bYW3oddhCfoJVZcU
         XMzUQ8sN5MCnPTBGNGIO9/BLnjAsFXKZy6ai9+pItaczoL/AQuVq70RnrpCP/Ol6g1yq
         eKwo46JyeuX7q71JG4aVMjzmMwfdHkkydFpa2vWOApETf25x8+dMCURi4w3O36b2U86q
         bliD13et83sXkMTtMCchBY3g9hR+GUvFx0Q322BVRyahEFOxyFsmee90gJQIGQJdGhLI
         PvjG1kZSp06gjdPPEhXanhFXabMiJh1XTQ0BPqU9DqCZBjlym+HJ1ZwEFuzwAfov90RF
         /Y5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589485; x=1798194285;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3pBBHP0v+BlMgUUnFaZp0V8CpguK1zOKsxLxisWEDuc=;
        b=rcbjTfDhZicFfqAjXhFRfdQwg4OhbJl+6SlbNOr1bYvOeBHvtxy1DPms50VIQrmKqX
         lxny3GY67V92OynOLRzHFda+L8ebqrEisCgVSUv6PX2cxfEgTfKfQPFJOxtZ1LhoQ/We
         a8eSVfDE0yj8FUhuXkaQ/x6epbi/9RkFU/VSefiSU1Kz1X5CH3apKyGLAIa2wXM+Zvrx
         uzwOjqljAvzQi4SaQijfz67LYvfU5CMeAgj6TLodGDd+F/vpFarG1bvSRKQsqTl4Imy9
         3BVnW6vhYVD7hnUcVhNEV9kkAfj/yUkemmybPiE5eI/jxRiBuxU4n/haVPwX43ylAZI2
         UItg==
X-Forwarded-Encrypted: i=1; AL+hErGsaEYxuZc8W68S9ZYKsvvHEpczLB+4bEGEeHxbSeNjmcB3Xu1xnLDFDoeWOXvwPPgBlhpxsrIwdBc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF63KKEDiQe0o9upN7WsKOWxvb1IrffoaQRJ6YQ6yf92PrmrbAl
	4Gpa8Df5PrxduTJR0CrfHVtjXTgDtZ+EHFzIq7/0CHtEwZkg/uE17Idg
X-Gm-Gg: AZFdTZcrTBTaCZhLAzYY3RJH1Vk+LGWa6QSJLxBOU0bYgKb+HvO0OGQDQzOotSJxOg2
	8uOty3DnQlGvuIOXv/lCRRSK2apTSqzlmyJom4cQaLQhKu7XvooNoDlQMg7zKKq8UJohYC2s9TJ
	fTF0TO/bAy+XEn7PYCDncy5qdY0SYcMr5eYQTknBEh7Nc5sB78jEKz4pDMKld26+ho4NlVbc3H3
	qUp33rSS+UYcmUZnWJyY+gCvs4qpmIYWNIMUCxtz82PiiTUHHtF/Hb1DHziyGRS19hvc68apLy7
	ZDk7UIw2FrJYw7eaADq9Kg7xJQrxfhY8YeGcGqKSviuQyHgeNXIHLe6kVbrxeDq4CTR1QW/PqtX
	/s291db1W6TFeGxiCaAmFfn4rHzd64aoVZy2gbNVPoppe2xH2XUVi0p+Q89YmLGyA3yqaDJ9Xoe
	huTtK23yjMUck2LlQm+KT9iWM2Kz2ylGU3hgrhbX+CoqKlFsTFoqUIC8ne13xoO6N4D6522wAB3
	WP/OiQ06NMmEPqBLtDYDRKmzMOp3dDS3xwX3aOji9hEjTC8G51KIX6Yoe69ooMmN5NifY08+EL8
	llhB0NnhgnyBuoh4fWy3tSwsxC4myzEWFV/pi73AGeVfNMEpfaruo480kB7S
X-Received: by 2002:a05:7022:b053:10b0:1b7:8a24:edc5 with SMTP id a92af1059eb24-1bc08fa8642mr4870040c88.23.1797589484864;
        Fri, 18 Dec 2026 02:24:44 -0800 (PST)
Received: from mrlim.localdomain ([220.118.50.121])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm25871278c88.11.2026.12.18.02.24.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:24:44 -0800 (PST)
From: Mirae Lim <lovemirae94@gmail.com>
To: qemu-devel@nongnu.org
Cc: jic23@kernel.org,
	linux-cxl@vger.kernel.org,
	junjie.cao@linux.dev,
	anisa.su@samsung.com,
	Mirae Lim <lovemirae94@gmail.com>
Subject: [PATCH v2] hw/cxl: reset the CXL Device DVSEC on Conventional Reset
Date: Fri, 18 Dec 2026 19:24:33 +0900
Message-Id: <20261218102433.262208-1-lovemirae94@gmail.com>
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

The guest-writable fields of the CXL Device DVSEC (CXL r4.0 Section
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

Lock is RWO (CXL r4.0 Table 8-1) and is cleared upon a Conventional
Reset (Section 8.1.3.6), so the reset runs after the RESET_TYPE_WAKEUP
early return.

Fixes: e1706ea83da0 ("hw/cxl/device: Add a memory device (8.2.8.5)")
Signed-off-by: Mirae Lim <lovemirae94@gmail.com>
---

Notes:
    v2:
    - Cite CXL r4.0 instead of r3.1 in the commit message and code
      comments.
    - Rebase onto master fed0d8d56b.  No code changes.
    
    v1: https://lore.kernel.org/qemu-devel/20261201115128.597068-1-lovemirae94@gmail.com/
    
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
index 1ff01121f8..eebab91e73 100644
--- a/hw/mem/cxl_type3.c
+++ b/hw/mem/cxl_type3.c
@@ -334,6 +334,13 @@ static void ct3d_config_write(PCIDevice *pci_dev, uint32_t addr, uint32_t val,
  */
 #define UI64_NULL ~(0ULL)
 
+/*
+ * Initial value of the CXL Device DVSEC Control register (CXL r4.0 Section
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
+     * Restore the guest-writable fields of the CXL Device DVSEC (CXL r4.0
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

base-commit: fed0d8d56bfb507efe66c757cd0b8e41dac3e61f
-- 
2.34.1

