Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542259;
	b=OkcNYKVG1AonA6dcfYzQHcwW3X1xrvJInTlqBF2zdMVSLmq1ZVEXOXUi0CnclK0WZZ6Q
	 stXjNaJ+5T4O1Jyrs6RDVv2+Gijcp5byF+8Pes/57MEyHCi1bpB3FYrTMpQ8jgbrc7y8D
	 uyF9lu06NnBQm1H9U3qfBFKYd/RBstQbUxs48sSJuV7kGEXumXXwuH3/tVrqLJDtC7yqu
	 E617Y9MAskUIWEN5R+AFdGxbPlDAU064xkd68UpnoRg3wCqV0KKhRZEv6apVGO6C73gCd
	 /xPh34N+ScCTG4vCmAWCqF3FLicjHntpnu8Wup/zSsu0nOlYkmOLrmZ31eNsMdqqvlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542259;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XjiwLBZUxHt9pg3O9baeLvpBqejbJ0XD/GZEqcRCEk8=;
	b=n7BKmvoCcZAonZxLHQaySB9mJHhNsmyqzhy74SgPCTXUgq5g2df7O4JVLzyBa57i5XyI
	 h6yh9sQmRKM/d+HGoDAxqAx+TM9rGSc1kpaz2BbOq8ZKISvhYI1jCkV8KuMTYn1T3+0Er
	 rMRX70qx5P6Xsr/eLwb9MQBOxyKvTeCs2QsXxrOUmi+CzQcmHJhpVd7CwDsd4LlUNd9yZ
	 Wd7ScXh7esYYOgQ1ux+SEbDTAMRkgRVJFe41OWKisEEcK4dXxOJ7lmMliDEVXL5CAOYfe
	 pjbje5oq1eLB/yeMi9PVcCjVYBMaqkFVcLObd5zC46JOCWmBC71xm3moiyItRNRRmDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WrhCg40L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JGPrD5k+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAACD606A323
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 21:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAACD606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WrhCg40L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JGPrD5k+
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJakig1236808
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 21:17:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XjiwLBZUxHt9pg3O9baeLvpBqejbJ0XD/GZEqcRCEk8=; b=WrhCg40LKVr19ovl
	0iQP6eOSnJiGgAEmUM0wTmbD1i/1DHfAl9O/ahUD3D4dYVnvjnRx26E7i5eBQNOS
	+UOMQjRsahW1N1RFmpGkSfyTgn99o7iBiW7yqpmrfhleqZo0qVUxAjSO0/jXfyjQ
	VBPO20vPc6z5DhhSFQ6jDA/w8dWdANP4AlwClXrFI4idMXqJ4w/D+z/zvnpEp3jM
	OJkn09stZuLUPJBcuxjHjMKUcv6rqlretD3nDuyKAIwB9XvCq07IV8gdcJX8cli3
	MIiHdxvCpjGJKKrub8erw7TRl13EorOK0wN2TIt7ajLqyCSZ8uwWqeaRdK376ZoB
	DvaWuw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s2qbp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 21:17:37 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a12a8e371bso208900241.3
        for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 13:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797542257; x=1798147057; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XjiwLBZUxHt9pg3O9baeLvpBqejbJ0XD/GZEqcRCEk8=;
        b=JGPrD5k+IPQjeYYazy2eKZS95n76KSJKpYKqtIX6yL4Epf1xYrem/z7JSRg4XbH0Ij
         RChKdhMaRr9kc+AVGdrJfP9b+E6BwppfgIFqydhF4c/irNfdrrKC70n3p1TowMhn0F7e
         cJn5ctsYz3RDjEggKhICO+aMTvd+lVq/yEj87PWSTGpAwfAubmlwpfZRfvGtKyGxPFri
         bmiqCRl8HLXvFP/5u4zgU69WRSFfpRpjdAmjaCXDYP86kqVKGa8IfqUoda2OjiFhslVM
         OaaBzHyOjBNYUgKDahydjBpXG2U6SolZxuxLYzN0MNimqhx90D6wkLF8OKdARibjtuPx
         ToqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542257; x=1798147057;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XjiwLBZUxHt9pg3O9baeLvpBqejbJ0XD/GZEqcRCEk8=;
        b=SiioyKEU30muSqeTuPve3CGLQE2fNkqIsuVJXyeIX+8Ssuc/+jmj+u6MftfF3eG2/1
         XHbsW+O2JhdzgBl84pUHbJAhtdjs0HTMvcMiU/KuG57BfMX4qbuiR+Cnygg/Lhw3Evxn
         VMvJdq070ncdjlelH4gEFNTqhMMsOYa7ali+T9GhPTjBCsAtLv6J5ygaAQ41nRCky4Ig
         Muel0m9Y1v13XLb3GhdxAq/Ls4LgV0VZ5cUZWgwHuC6Qn3EW4KVplhy5si0lfMP3bJc+
         H6zi49YapNDDdpLQoKEr+MAAmvIik/E2BbhugOYqYUYdergmtnGzTbG1XiVArlK0JLaN
         7ElA==
X-Gm-Message-State: AB4q+uGWVDY0p3ld3aoMqbyhEwLYQOcGl9xHtPDnOyoT22wC/Hop574l
	Qp1E0yy0+gq6DzNNyA9LmJsoKFP9v68Kg6ZRjyPFPRH+ITfhQndSARwbqaQbcoPIACZyHq80Qrx
	W3JpfQcafVzoIqq+YbC1uTTczZFBrWQkgEa2+Dwp81KGT26kFPtf24uaIAg54/1c=
X-Gm-Gg: AZFdTZfIN1OGcOG7kE4Fu7GHNqWzwqzW+7A0LdVDsWvX7R5HEUrg9Z1VKFv2GUvbRDw
	muXfp9H69wHzOQMltiR7XEgawJw1u9foVfwTz4amSg4MZr78jfuVIkdDhXCIYotD8pKg1HDLHeF
	zzrgdYoEhQ+93mlQin/BFB+YAFk5xKashq+CUlyAFagIDAgQgCZYm5ZVSGF2Rg0oIcfN7FOhl0M
	v+KP9VJsAps2fZasg/Cipt+VVwdOOQRcHMI+yPnitidq14dX8dPL+86Mc8b5sa3Z0snnR6aalj3
	JmhGkaWERTQXIuysWB+odAOeP6UiseGM0onuneuCj8XrZWrCZIe5ooYIcO5l5O1BIfHeuQgXlq0
	O7273TXFTuK0vuFJaC9SmZFB+UICs7pRMXCRxfZrgs8yL4WL+PTRk2t1bAJPxS/m2qMlG66qHmR
	Ui/VChSJMAb1Q0t9/EwQGNj88t
X-Received: by 2002:a05:6122:e250:b0:5f0:4c5c:7608 with SMTP id 71dfb90a1353d-5f1bfb74bdfmr1877364e0c.21.1797542256837;
        Thu, 17 Dec 2026 13:17:36 -0800 (PST)
X-Received: by 2002:a05:6122:e250:b0:5f0:4c5c:7608 with SMTP id 71dfb90a1353d-5f1bfb74bdfmr1877334e0c.21.1797542256273;
        Thu, 17 Dec 2026 13:17:36 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e75a6sm14781305f8f.52.2026.12.17.13.17.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 13:17:35 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org,
        Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: linux-cxl@vger.kernel.org, Anisa Su <anisa.su@samsung.com>,
        Jonathan Cameron <jic23@kernel.org>,
        "Michael S. Tsirkin" <mst@redhat.com>,
        Junjie Cao <junjie.cao@linux.dev>,
        =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 3/3] hw/pci-bridge/cxl: Add a vmsd to the switch upstream and downstream ports
Date: Thu, 17 Dec 2026 22:17:11 +0100
Message-ID: <20261217211711.70009-4-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217211711.70009-1-philmd@oss.qualcomm.com>
References: <20261217211711.70009-1-philmd@oss.qualcomm.com>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 2XHUEJlX2cX00QUfmovaUBgXnJwWfBj4
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b245171 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=4AuksXGLV8R_qIu-nxkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: 2XHUEJlX2cX00QUfmovaUBgXnJwWfBj4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA4NCBTYWx0ZWRfXy4vKUwdNSrff
 jtwDaMYbeDcYSrFtIbJVsOiDecZO8D1zSr4p/3jbVR+IdBTU0VeHxKqJD+R0CRKYrCkFxONEJIY
 PxX5vhslgv/nLPa5oMumBoGkW7+BWxLKLix99X2NymYoqATCG0/oFsgFX7LWDQsPz9GjUoyem/E
 9GgucEx1Af5/htTy+WDEgH6PApR8TKpBedSfOWycJIKfU+JGSEOM9KMnCQvhp2Ny5ZLw+M/m2ZF
 fem1tGfWkqxSPzpB9tZ0PxuzYdFrLaWWEqxexzA4sEQrBvpdUhBIa1NizQDIE4KdjScLIzRT1jR
 yswYx/qsVY6SD7iEPI071DNkaLeksJcsc1+ZIH718bPDNnKIUXChAcr6IblurWfWXiTFmNxD7ew
 UYKkdNFDPBjyD4U38c6/6TxUBs1+e21MbTJLjXb1oMkUkrlsKu8GXqRcrKAJcPTatSbMYegMbmy
 qZN4ukowsutjD/UufsA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA4NCBTYWx0ZWRfX6eOUUThz+EkR
 glTxtRC0pefc5cxTofjJ/6InglFBFj4WRNuB46zx9ltggjTMf7+m+5xAP0GTppYkLzHedBez7PU
 xm+FUe6NATVll7+EMyC73/41nbF+9oQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1011 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170084

The CXL switch upstream and downstream ports set no dc->vmsd,
so none of their state, including PCI config space, is migrated.

Follow xio3130_upstream.c, xio3130_downstream.c and
gen_pcie_root_port.c: reach the PCIDevice through the PCIEPort /
PCIBridge (and PCIESlot) chain, save the AER log, and run
pcie_cap_slot_post_load() on the downstream port. DVSECs, MSI and
the PCIe capability live in config space.

Migrate the guest-writable component state: cache_mem_registers
(HDM decoder and BI registers) and bi_state[].last_commit
(BI COMMITTED is derived from it).

Not migrated:

 - cache_mem_regs_write_mask,
 - dvsecs[],
 - cdat (rebuilt at realize/reset)
 - io_registers (never written)
 - doe_cdat and swcci (no DOE or mailbox CCI vmstate exists)
 - perst

Migrating between builds with and without this vmsd is not supported.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
VMSTATE_PCI_DEVICE(parent_obj.parent_obj.parent_obj.parent_obj)
is CXLDownstreamPort -> PCIESlot -> PCIEPort -> PCIBridge -> PCIDevice
Ugly but funny. Nothing in the parent chain registers vmstate.
---
 hw/pci-bridge/cxl_downstream.c | 25 +++++++++++++++++++++++++
 hw/pci-bridge/cxl_upstream.c   | 22 ++++++++++++++++++++++
 2 files changed, 47 insertions(+)

diff --git a/hw/pci-bridge/cxl_downstream.c b/hw/pci-bridge/cxl_downstream.c
index ec450d1aa09e..6b1a6ee34b77 100644
--- a/hw/pci-bridge/cxl_downstream.c
+++ b/hw/pci-bridge/cxl_downstream.c
@@ -18,6 +18,7 @@
 #include "hw/core/qdev-properties-system.h"
 #include "hw/cxl/cxl.h"
 #include "hw/cxl/cxl_port.h"
+#include "migration/vmstate.h"
 #include "qapi/error.h"
 
 typedef struct CXLDownstreamPort {
@@ -230,6 +231,29 @@ static const Property cxl_dsp_props[] = {
     DEFINE_PROP_BOOL("x-256b-flit", PCIESlot, flitmode, true),
 };
 
+static const VMStateDescription vmstate_cxl_dsp = {
+    .name = "cxl-downstream-port",
+    .priority = MIG_PRI_PCI_BUS,
+    .version_id = 1,
+    .minimum_version_id = 1,
+    .post_load = pcie_cap_slot_post_load,
+    .fields = (const VMStateField[]) {
+        VMSTATE_PCI_DEVICE(parent_obj.parent_obj.parent_obj.parent_obj,
+                           CXLDownstreamPort),
+        VMSTATE_STRUCT(parent_obj.parent_obj.parent_obj.parent_obj.exp.aer_log,
+                       CXLDownstreamPort, 0, vmstate_pcie_aer_log,
+                       PCIEAERLog),
+        VMSTATE_UINT32_ARRAY(cxl_cstate.crb.cache_mem_registers,
+                             CXLDownstreamPort,
+                             CXL2_COMPONENT_CM_REGION_SIZE >> 2),
+        VMSTATE_UINT64(cxl_cstate.bi_state[CXL_BISTATE_RT].last_commit,
+                       CXLDownstreamPort),
+        VMSTATE_UINT64(cxl_cstate.bi_state[CXL_BISTATE_DECODER].last_commit,
+                       CXLDownstreamPort),
+        VMSTATE_END_OF_LIST()
+    }
+};
+
 static void cxl_dsp_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
@@ -245,6 +269,7 @@ static void cxl_dsp_class_init(ObjectClass *oc, const void *data)
     set_bit(DEVICE_CATEGORY_BRIDGE, dc->categories);
     dc->desc = "CXL Switch Downstream Port";
     device_class_set_legacy_reset(dc, cxl_dsp_reset);
+    dc->vmsd = &vmstate_cxl_dsp;
 }
 
 static const TypeInfo cxl_dsp_info = {
diff --git a/hw/pci-bridge/cxl_upstream.c b/hw/pci-bridge/cxl_upstream.c
index 69773ff1638d..29bd33508707 100644
--- a/hw/pci-bridge/cxl_upstream.c
+++ b/hw/pci-bridge/cxl_upstream.c
@@ -16,6 +16,7 @@
 #include "hw/pci/pcie.h"
 #include "hw/pci/pcie_port.h"
 #include "hw/pci-bridge/cxl_upstream_port.h"
+#include "migration/vmstate.h"
 /*
  * Null value of all Fs suggested by IEEE RA guidelines for use of
  * EU, OUI and CID
@@ -367,6 +368,26 @@ static void cxl_usp_exitfn(PCIDevice *d)
     pci_bridge_exitfn(d);
 }
 
+static const VMStateDescription vmstate_cxl_usp = {
+    .name = "cxl-upstream-port",
+    .priority = MIG_PRI_PCI_BUS,
+    .version_id = 1,
+    .minimum_version_id = 1,
+    .fields = (const VMStateField[]) {
+        VMSTATE_PCI_DEVICE(parent_obj.parent_obj.parent_obj, CXLUpstreamPort),
+        VMSTATE_STRUCT(parent_obj.parent_obj.parent_obj.exp.aer_log,
+                       CXLUpstreamPort, 0, vmstate_pcie_aer_log, PCIEAERLog),
+        VMSTATE_UINT32_ARRAY(cxl_cstate.crb.cache_mem_registers,
+                             CXLUpstreamPort,
+                             CXL2_COMPONENT_CM_REGION_SIZE >> 2),
+        VMSTATE_UINT64(cxl_cstate.bi_state[CXL_BISTATE_RT].last_commit,
+                       CXLUpstreamPort),
+        VMSTATE_UINT64(cxl_cstate.bi_state[CXL_BISTATE_DECODER].last_commit,
+                       CXLUpstreamPort),
+        VMSTATE_END_OF_LIST()
+    }
+};
+
 static const Property cxl_upstream_props[] = {
     DEFINE_PROP_UINT64("sn", CXLUpstreamPort, sn, UI64_NULL),
     DEFINE_PROP_STRING("cdat", CXLUpstreamPort, cxl_cstate.cdat.filename),
@@ -393,6 +414,7 @@ static void cxl_upstream_class_init(ObjectClass *oc, const void *data)
     dc->desc = "CXL Switch Upstream Port";
     device_class_set_legacy_reset(dc, cxl_usp_reset);
     device_class_set_props(dc, cxl_upstream_props);
+    dc->vmsd = &vmstate_cxl_usp;
 }
 
 static const TypeInfo cxl_usp_info = {
-- 
2.55.0

