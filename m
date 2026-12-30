Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.91
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798617970;
	b=FkIBChuD1th+KmdICeRUZtzTmFOIs0bQTBe5lF2t26vaCNnvTEehbEaQU/AWP4x8BVMG
	 CsvBIyhRHXApFNEIAf5hSg3ozH0AoqhEBLD7Z29PM6bGaz3BV7vAbCmvl7xIpTzq8ajrJ
	 /ayDNJPjhZflMS0PkIz0Irml+Bl1QxOpjgr074gaOCaGfb0O4SMZJ+NjUBWswYwXM3Bny
	 zXnCJb7ugY8SOm0d2oEmxRQjDOKhfqErOI0BVRe9m2/kh/Ka8GFuLXIXnnsVgWbhcEaik
	 1zV0MtWVn4fB+o4NxNHcM+ZQBQAhP0sgaIDREst49wj9jtsXu7g8/nBgEESeoN+2Kmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617970;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 Feedback-ID:X-Zoho-CM-AccountID:X-ZohoMailClient;
	bh=cz4VLbY+D6qIxLutfXWCvJAnQDnDMDG74SCnXS9FHCc=;
	b=LrFteZCUpLjyNIJoiX7TnAv7X4BjX8HJiZEqcgX82kh79Fu8URkD380MpqzhHMb7vMHx
	 4S9IZfWW3BQV/Wa/mhW6IqaSVEqSvgjstJvtu2sAoS9xGdO8vOjpGYoLf7d9GzOQAywJA
	 hVn+jRxpZFVDhglnnrom6QV+wwcPLdKk+3i9lbyoA+OhK9py39/sB0cZ7Fy2ZRaeIYXYm
	 thO0fzSE9A5Ptb+6VyV0TlWIt6iubl+KMR0c4gwweTw3k2cRZV1pSPT+OtNr2/oBqm7ic
	 OHCXippzX9xOq3WFN+WRQ6UqD+Wq3duJZn91EN/fe0rOPtIwGLZYrLftwHfs/iCx62A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zohomail.com;
	spf=pass smtp.mailfrom=zohomail.com;
	dkim=pass header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=WUH5Gnz2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.91
Received: from sender5-pp-o91.zoho.com (sender5-pp-o91.zoho.com [165.173.182.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC71606A686;
	Wed, 30 Dec 2026 08:06:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DC71606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=zohomail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zohomail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=WUH5Gnz2
ARC-Seal: i=1; a=rsa-sha256; t=1798617953; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=TQ7VBt8dNyLGusv+xwiGUt3cdynDw9E91mQRMKZI2z2AgErblDV6eb2PbhNPs8sACLHdwFMZb3eLC+ZuuabnaUzXsZnCqMrZWaLqBWG1PWuCQ6dYW5EYq/Uw4fEPoQxOC8zMr16ntSREbeain1Nj4KZeva07/jv0IJHzOWvI8n8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798617953; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=cz4VLbY+D6qIxLutfXWCvJAnQDnDMDG74SCnXS9FHCc=; 
	b=V+8L0XWj1irAc/XkIJEXNLj7SKZowFQ8MVDo7iyrCMA/SI3KJcQKvUJIGOaqY/y7OLBbSfk0fgHFv0+5wjzySLLszJnSNkUXMtCpEqmV2aeb1Np2q5UauHBqQO+IGouGohbQYsP4qRO+Rfuo2A7VmCQWVpllWhUG4T7dl/CbK/4=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=zohomail.com;
	spf=pass  smtp.mailfrom=ming.li@zohomail.com;
	dmarc=pass header.from=<ming.li@zohomail.com>
DKIM-Signature: a=rsa-sha256; b=WUH5Gnz2rr/V8ATqcUrL5JWqQWHVM/jbqabLu/fvbgU5fIoWwOuzLIPLaeQIwybA8FVGkVNBukXfpwjzElfRUkR7CwKJw1vxNPae0fxMLMK0edmaMAX0jJ7k1QILDVl/HXt8Ba7ZEy1zHDneHCeHK1Tc44NV1hDIs3Zn5MxPyb8=; c=relaxed/relaxed; s=zm2022; d=zohomail.com; v=1; bh=cz4VLbY+D6qIxLutfXWCvJAnQDnDMDG74SCnXS9FHCc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798617951864239.89427106256824;
	Wed, 30 Dec 2026 00:05:51 -0800 (PST)
From: Li Ming <ming.li@zohomail.com>
Date: Wed, 30 Dec 2026 16:05:23 +0800
Subject: [PATCH 2/2] cxl/test: Add 2-level switch topology
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-cxl_test_supports_l2_switches-v1-2-2e4dcc811b55@zohomail.com>
References: <20261230-cxl_test_supports_l2_switches-v1-0-2e4dcc811b55@zohomail.com>
In-Reply-To: <20261230-cxl_test_supports_l2_switches-v1-0-2e4dcc811b55@zohomail.com>
To: Davidlohr Bueso <dave@stgolabs.net>, 
 Jonathan Cameron <jic23@kernel.org>, Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Vishal Verma <vishal.l.verma@intel.com>, Ira Weiny <iweiny@kernel.org>, 
 Richard Cheng <icheng@nvidia.com>, Ben Cheatham <benjamin.cheatham@amd.com>
Cc: linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Li Ming <ming.li@zohomail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798617942; l=14832;
 i=ming.li@zohomail.com; s=20260210; h=from:subject:message-id;
 bh=iFGRwhwyUkls1ntqqW6qfKRoLpH1HIDfhhG9di1sc1Y=;
 b=og6jBxEQG6axXwbbh0RIdFUvkAuIb/wL1feqrvbg5Yc3iFo3wJHa0pNzd60xJkW4UXrj80G+J
 /uB2jHo63VMAD75UEcMXnbSsXuOESDsw0UZ27YkFvgX+4HYhoFwKvCG
X-Developer-Key: i=ming.li@zohomail.com; a=ed25519;
 pk=JfhrdHjyYJMXt47Hy8d/fsqZuhGPD4Z3whV5lTfVvhE=
Feedback-ID: zu080112278112cd1f20d1025a58d2978b000085a5bf85503a151aa965412b608bf766fc76684c100c13ec41:ZohoMail
X-Zoho-CM-AccountID: abd763e7b9fa23acf4f42a44f9876d2d993e05abdb9290f9ccb1008c977bf7f0
X-ZohoMailClient: External

The current mock CXL topology only supports a single level of switches,
leaving multi-level switch configurations untested.

Add a two-level switch topology to cover CXL port enumerations witch
cascaded switches.

Signed-off-by: Li Ming <ming.li@zohomail.com>
---
 tools/testing/cxl/test/cxl.c | 216 ++++++++++++++++++++++++++++++++-----------
 1 file changed, 161 insertions(+), 55 deletions(-)

diff --git a/tools/testing/cxl/test/cxl.c b/tools/testing/cxl/test/cxl.c
index fb9b81f5b0f4..af8f9b8297d0 100644
--- a/tools/testing/cxl/test/cxl.c
+++ b/tools/testing/cxl/test/cxl.c
@@ -24,10 +24,10 @@ static bool finer_gran_regions;
 #define FAKE_QTG_ID	42
 
 #define NR_CXL_HOST_BRIDGES 2
-#define NR_CXL_SINGLE_HOST 1
+#define NR_CXL_SINGLE_HOST 2
 #define NR_CXL_RCH 1
 #define NR_CXL_ROOT_PORTS 2
-#define NR_CXL_SWITCH_PORTS 2
+#define NR_CXL_SWITCH_DPORTS 2
 #define NR_CXL_PORT_DECODERS 8
 #define NR_CXL_TYPE2_ACCEL 1
 
@@ -44,7 +44,7 @@ static bool finer_gran_regions;
 	(NR_CXL_FINER_GRAN_HB * NR_CXL_FINER_GRAN_RPS_PER_HB)
 #define NR_CXL_FINER_GRAN_SWITCHES NR_CXL_FINER_GRAN_RPS
 #define NR_CXL_FINER_GRAN_DPORTS \
-	(NR_CXL_FINER_GRAN_SWITCHES * NR_CXL_SWITCH_PORTS)
+	(NR_CXL_FINER_GRAN_SWITCHES * NR_CXL_SWITCH_DPORTS)
 
 #define NR_DEFAULT_BRIDGES \
 	(NR_CXL_HOST_BRIDGES + NR_CXL_SINGLE_HOST + NR_CXL_RCH)
@@ -65,15 +65,29 @@ static struct platform_device *cxl_host_bridge[NR_CXL_HOST_BRIDGES];
 static struct platform_device *cxl_root_port[NR_MULTI_ROOT];
 static struct platform_device *cxl_switch_uport[NR_MULTI_ROOT];
 #define NR_MEM_MULTI \
-	(NR_CXL_HOST_BRIDGES * NR_CXL_ROOT_PORTS * NR_CXL_SWITCH_PORTS)
+	(NR_CXL_HOST_BRIDGES * NR_CXL_ROOT_PORTS * NR_CXL_SWITCH_DPORTS)
 static struct platform_device *cxl_switch_dport[NR_MEM_MULTI];
 
+/*
+ * host bridge0
+ *   - L1 switch
+ *     - NR_CXL_SWITCH_DPORTS CXL mem devices
+ *
+ * host bridge1
+ *   - L1 switch
+ *     - NR_CXL_SWITCH_DPORTS L2 switches
+ *       - each with NR_CXL_SWITCH_DPORTS CXL mem devices
+ */
 static struct platform_device *cxl_hb_single[NR_CXL_SINGLE_HOST];
 static struct platform_device *cxl_root_single[NR_CXL_SINGLE_HOST];
-static struct platform_device *cxl_swu_single[NR_CXL_SINGLE_HOST];
-#define NR_MEM_SINGLE (NR_CXL_SINGLE_HOST * NR_CXL_SWITCH_PORTS)
-static struct platform_device *cxl_swd_single[NR_MEM_SINGLE];
-
+static struct platform_device *cxl_l1_swu_single[NR_CXL_SINGLE_HOST];
+#define NR_L1_SWITCH_DPORTS_SINGLE (NR_CXL_SINGLE_HOST * NR_CXL_SWITCH_DPORTS)
+static struct platform_device *cxl_l1_swd_single[NR_L1_SWITCH_DPORTS_SINGLE];
+static struct platform_device *cxl_l2_swu_single[NR_CXL_SWITCH_DPORTS];
+#define NR_L2_SWITCH_DPORTS_SINGLE (NR_CXL_SWITCH_DPORTS * NR_CXL_SWITCH_DPORTS)
+static struct platform_device *cxl_l2_swd_single[NR_L2_SWITCH_DPORTS_SINGLE];
+
+#define NR_MEM_SINGLE (NR_CXL_SWITCH_DPORTS + NR_L2_SWITCH_DPORTS_SINGLE)
 struct platform_device *cxl_mem[NR_MEM_MULTI];
 struct platform_device *cxl_mem_single[NR_MEM_SINGLE];
 
@@ -149,11 +163,11 @@ static struct acpi_device host_bridge[NR_BRIDGES] = {
 		.handle = &host_bridge[3],
 		.pnp.unique_id = "3",
 	},
-	/* Dedicated finer-than-root granularity topology */
 	[4] = {
 		.handle = &host_bridge[4],
 		.pnp.unique_id = "4",
 	},
+	/* Dedicated finer-than-root granularity topology */
 	[5] = {
 		.handle = &host_bridge[5],
 		.pnp.unique_id = "5",
@@ -162,6 +176,10 @@ static struct acpi_device host_bridge[NR_BRIDGES] = {
 		.handle = &host_bridge[6],
 		.pnp.unique_id = "6",
 	},
+	[7] = {
+		.handle = &host_bridge[7],
+		.pnp.unique_id = "7",
+	},
 };
 
 static bool is_mock_dev(struct device *dev)
@@ -262,6 +280,10 @@ static struct {
 		struct acpi_cedt_cfmws cfmws;
 		u32 target[1];
 	} cfmws_bi;
+	struct {
+		struct acpi_cedt_cfmws cfmws;
+		u32 target[1];
+	} cfmws14;
 	struct {
 		struct acpi_cedt_cxims cxims;
 		u64 xormap_list[2];
@@ -304,17 +326,17 @@ static struct {
 			.length = sizeof(mock_cedt.chbs[0]),
 		},
 		.uid = 3,
-		.cxl_version = ACPI_CEDT_CHBS_VERSION_CXL11,
+		.cxl_version = ACPI_CEDT_CHBS_VERSION_CXL20,
 	},
-	/* Dedicated finer-than-root granularity topology */
 	.chbs[4] = {
 		.header = {
 			.type = ACPI_CEDT_TYPE_CHBS,
 			.length = sizeof(mock_cedt.chbs[0]),
 		},
 		.uid = 4,
-		.cxl_version = ACPI_CEDT_CHBS_VERSION_CXL20,
+		.cxl_version = ACPI_CEDT_CHBS_VERSION_CXL11,
 	},
+	/* Dedicated finer-than-root granularity topology */
 	.chbs[5] = {
 		.header = {
 			.type = ACPI_CEDT_TYPE_CHBS,
@@ -331,6 +353,14 @@ static struct {
 		.uid = 6,
 		.cxl_version = ACPI_CEDT_CHBS_VERSION_CXL20,
 	},
+	.chbs[7] = {
+		.header = {
+			.type = ACPI_CEDT_TYPE_CHBS,
+			.length = sizeof(mock_cedt.chbs[0]),
+		},
+		.uid = 7,
+		.cxl_version = ACPI_CEDT_CHBS_VERSION_CXL20,
+	},
 	.cfmws0 = {
 		.cfmws = {
 			.header = {
@@ -419,7 +449,7 @@ static struct {
 			.qtg_id = FAKE_QTG_ID,
 			.window_size = SZ_256M > PMD_SIZE ? SZ_256M : PMD_SIZE,
 		},
-		.target = { 3 },
+		.target = { 4 },
 	},
 	.cfmws6 = {
 		.cfmws = {
@@ -514,7 +544,7 @@ static struct {
 			.qtg_id = FAKE_QTG_ID,
 			.window_size = SZ_512M * 4UL,
 		},
-		.target = { 4, 5, },
+		.target = { 5, 6, },
 	},
 	.cfmws12 = {
 		.cfmws = {
@@ -529,7 +559,7 @@ static struct {
 			.qtg_id = FAKE_QTG_ID,
 			.window_size = SZ_512M * 6UL,
 		},
-		.target = { 4, 5, 6, },
+		.target = { 5, 6, 7, },
 	},
 	.cfmws13 = {
 		.cfmws = {
@@ -544,7 +574,7 @@ static struct {
 			.qtg_id = FAKE_QTG_ID,
 			.window_size = SZ_512M * 6UL,
 		},
-		.target = { 4, 5, 6, },
+		.target = { 5, 6, 7, },
 	},
 	.cfmws_bi = {
 		.cfmws = {
@@ -562,6 +592,21 @@ static struct {
 		},
 		.target = { 0 },
 	},
+	.cfmws14 = {
+		.cfmws = {
+			.header = {
+				.type = ACPI_CEDT_TYPE_CFMWS,
+				.length = sizeof(mock_cedt.cfmws14),
+			},
+			.interleave_ways = 0,
+			.granularity = 4,
+			.restrictions = ACPI_CEDT_CFMWS_RESTRICT_HOSTONLYMEM |
+					ACPI_CEDT_CFMWS_RESTRICT_VOLATILE,
+			.qtg_id = FAKE_QTG_ID,
+			.window_size = SZ_256M * 4UL,
+		},
+		.target = { 3 },
+	},
 	.cxims0 = {
 		.cxims = {
 			.header = {
@@ -597,24 +642,25 @@ struct acpi_cedt_cfmws *mock_cfmws[] = {
 	[5] = &mock_cedt.cfmws5.cfmws,
 	[6] = &mock_cedt.cfmws6.cfmws,
 	[7] = &mock_cedt.cfmws7.cfmws,
+	[8] = &mock_cedt.cfmws14.cfmws,
 	/* Modulo Math above, XOR Math below */
-	[8] = &mock_cedt.cfmws8.cfmws,
-	[9] = &mock_cedt.cfmws9.cfmws,
-	[10] = &mock_cedt.cfmws10.cfmws,
+	[9] = &mock_cedt.cfmws8.cfmws,
+	[10] = &mock_cedt.cfmws9.cfmws,
+	[11] = &mock_cedt.cfmws10.cfmws,
 	/* Dedicated finer-than-root granularity topology */
-	[11] = &mock_cedt.cfmws11.cfmws,
-	[12] = &mock_cedt.cfmws12.cfmws,
-	[13] = &mock_cedt.cfmws13.cfmws,
+	[12] = &mock_cedt.cfmws11.cfmws,
+	[13] = &mock_cedt.cfmws12.cfmws,
+	[14] = &mock_cedt.cfmws13.cfmws,
 };
 
 static int cfmws_start;
 static int cfmws_end;
 #define CFMWS_MOD_ARRAY_START 0
-#define CFMWS_MOD_ARRAY_END   7
-#define CFMWS_XOR_ARRAY_START 8
-#define CFMWS_XOR_ARRAY_END   10
-#define CFMWS_FINER_GRAN_ARRAY_START 11
-#define CFMWS_FINER_GRAN_ARRAY_END   13
+#define CFMWS_MOD_ARRAY_END   8
+#define CFMWS_XOR_ARRAY_START 9
+#define CFMWS_XOR_ARRAY_END   11
+#define CFMWS_FINER_GRAN_ARRAY_START 12
+#define CFMWS_FINER_GRAN_ARRAY_END   14
 
 struct acpi_cedt_cxims *mock_cxims[1] = {
 	[0] = &mock_cedt.cxims0.cxims,
@@ -873,12 +919,16 @@ static bool is_mock_port(struct device *dev)
 		if (cxl_root_single[i] && dev == &cxl_root_single[i]->dev)
 			return true;
 
-	for (i = 0; i < ARRAY_SIZE(cxl_swu_single); i++)
-		if (cxl_swu_single[i] && dev == &cxl_swu_single[i]->dev)
+	for (i = 0; i < ARRAY_SIZE(cxl_l1_swu_single); i++)
+		if (cxl_l1_swu_single[i] && dev == &cxl_l1_swu_single[i]->dev)
 			return true;
 
-	for (i = 0; i < ARRAY_SIZE(cxl_swd_single); i++)
-		if (cxl_swd_single[i] && dev == &cxl_swd_single[i]->dev)
+	for (i = 0; i < ARRAY_SIZE(cxl_l1_swd_single); i++)
+		if (cxl_l1_swd_single[i] && dev == &cxl_l1_swd_single[i]->dev)
+			return true;
+
+	for (i = 0; i < ARRAY_SIZE(cxl_l2_swu_single); i++)
+		if (cxl_l2_swu_single[i] && dev == &cxl_l2_swu_single[i]->dev)
 			return true;
 
 	for (i = 0; i < ARRAY_SIZE(cxl_finer_gran_root_port); i++)
@@ -973,6 +1023,9 @@ static struct acpi_pci_root mock_pci_root[ARRAY_SIZE(mock_pci_bus)] = {
 	[6] = {
 		.bus = &mock_pci_bus[6],
 	},
+	[7] = {
+		.bus = &mock_pci_bus[7],
+	},
 };
 
 static bool is_mock_bus(struct pci_bus *bus)
@@ -1781,7 +1834,7 @@ static int mock_cxl_enumerate_decoders(struct cxl_hdm *cxlhdm,
 	else if (is_cxl_root(parent_port))
 		target_count = NR_CXL_ROOT_PORTS;
 	else
-		target_count = NR_CXL_SWITCH_PORTS;
+		target_count = NR_CXL_SWITCH_DPORTS;
 
 	for (i = 0; i < NR_CXL_PORT_DECODERS; i++) {
 		struct target_map_ctx ctx = {
@@ -1924,13 +1977,16 @@ static int get_port_array(struct cxl_port *port,
 			array_size = ARRAY_SIZE(cxl_switch_dport);
 			array = cxl_switch_dport;
 		} else if (is_single_bridge(parent->uport_dev)) {
-			array_size = ARRAY_SIZE(cxl_swd_single);
-			array = cxl_swd_single;
+			array_size = ARRAY_SIZE(cxl_l1_swd_single);
+			array = cxl_l1_swd_single;
 		} else {
 			dev_dbg(&port->dev, "%s: unknown bridge type\n",
 				dev_name(port->uport_dev));
 			return -ENXIO;
 		}
+	} else if (port->depth == 3) {
+		array_size = ARRAY_SIZE(cxl_l2_swd_single);
+		array = cxl_l2_swd_single;
 	} else {
 		dev_WARN_ONCE(&port->dev, 1, "unexpected depth %d\n",
 			      port->depth);
@@ -2292,7 +2348,7 @@ static __init int cxl_single_topo_init(void)
 			goto err_port;
 	}
 
-	for (i = 0; i < ARRAY_SIZE(cxl_swu_single); i++) {
+	for (i = 0; i < ARRAY_SIZE(cxl_l1_swu_single); i++) {
 		struct platform_device *root_port = cxl_root_single[i];
 		struct platform_device *pdev;
 
@@ -2300,41 +2356,83 @@ static __init int cxl_single_topo_init(void)
 					     NR_MULTI_ROOT + i);
 		if (!pdev) {
 			rc = -ENOMEM;
-			goto err_uport;
+			goto err_l1_uport;
 		}
 		pdev->dev.parent = &root_port->dev;
 
-		rc = cxl_mock_platform_device_add(pdev, &cxl_swu_single[i]);
+		rc = cxl_mock_platform_device_add(pdev, &cxl_l1_swu_single[i]);
 		if (rc)
-			goto err_uport;
+			goto err_l1_uport;
 	}
 
-	for (i = 0; i < ARRAY_SIZE(cxl_swd_single); i++) {
+	for (i = 0; i < ARRAY_SIZE(cxl_l1_swd_single); i++) {
 		struct platform_device *uport =
-			cxl_swu_single[i % ARRAY_SIZE(cxl_swu_single)];
+			cxl_l1_swu_single[i % ARRAY_SIZE(cxl_l1_swu_single)];
 		struct platform_device *pdev;
 
 		pdev = platform_device_alloc("cxl_switch_dport",
 					     i + NR_MEM_MULTI);
 		if (!pdev) {
 			rc = -ENOMEM;
-			goto err_dport;
+			goto err_l1_dport;
 		}
 		pdev->dev.parent = &uport->dev;
 
-		rc = cxl_mock_platform_device_add(pdev, &cxl_swd_single[i]);
+		rc = cxl_mock_platform_device_add(pdev, &cxl_l1_swd_single[i]);
 		if (rc)
-			goto err_dport;
+			goto err_l1_dport;
+	}
+
+	for (i = 0; i < ARRAY_SIZE(cxl_l2_swu_single); i++) {
+		struct platform_device *parent_dport =
+			cxl_l1_swd_single[(i + 1) * NR_CXL_SINGLE_HOST - 1];
+		struct platform_device *pdev;
+
+		pdev = platform_device_alloc("cxl_switch_uport",
+					     NR_MULTI_ROOT + NR_CXL_SINGLE_HOST  + i);
+		if (!pdev) {
+			rc = -ENOMEM;
+			goto err_l2_uport;
+		}
+		pdev->dev.parent = &parent_dport->dev;
+
+		rc = cxl_mock_platform_device_add(pdev, &cxl_l2_swu_single[i]);
+		if (rc)
+			goto err_l2_uport;
+	}
+
+	for (i = 0; i < ARRAY_SIZE(cxl_l2_swd_single); i++) {
+		struct platform_device *uport =
+			cxl_l2_swu_single[i % ARRAY_SIZE(cxl_l2_swu_single)];
+		struct platform_device *pdev;
+
+		pdev = platform_device_alloc("cxl_switch_dport",
+					     i + NR_MEM_MULTI + NR_L1_SWITCH_DPORTS_SINGLE);
+		if (!pdev) {
+			rc = -ENOMEM;
+			goto err_l2_dport;
+		}
+		pdev->dev.parent = &uport->dev;
+
+		rc = cxl_mock_platform_device_add(pdev, &cxl_l2_swd_single[i]);
+		if (rc)
+			goto err_l2_dport;
 	}
 
 	return 0;
 
-err_dport:
-	for (i = ARRAY_SIZE(cxl_swd_single) - 1; i >= 0; i--)
-		platform_device_unregister(cxl_swd_single[i]);
-err_uport:
-	for (i = ARRAY_SIZE(cxl_swu_single) - 1; i >= 0; i--)
-		platform_device_unregister(cxl_swu_single[i]);
+err_l2_dport:
+	for (i = ARRAY_SIZE(cxl_l2_swd_single) - 1; i >= 0; i--)
+		platform_device_unregister(cxl_l2_swd_single[i]);
+err_l2_uport:
+	for (i = ARRAY_SIZE(cxl_l2_swu_single) - 1; i >= 0; i--)
+		platform_device_unregister(cxl_l2_swu_single[i]);
+err_l1_dport:
+	for (i = ARRAY_SIZE(cxl_l1_swd_single) - 1; i >= 0; i--)
+		platform_device_unregister(cxl_l1_swd_single[i]);
+err_l1_uport:
+	for (i = ARRAY_SIZE(cxl_l1_swu_single) - 1; i >= 0; i--)
+		platform_device_unregister(cxl_l1_swu_single[i]);
 err_port:
 	for (i = ARRAY_SIZE(cxl_root_single) - 1; i >= 0; i--)
 		platform_device_unregister(cxl_root_single[i]);
@@ -2355,10 +2453,14 @@ static void cxl_single_topo_exit(void)
 {
 	int i;
 
-	for (i = ARRAY_SIZE(cxl_swd_single) - 1; i >= 0; i--)
-		platform_device_unregister(cxl_swd_single[i]);
-	for (i = ARRAY_SIZE(cxl_swu_single) - 1; i >= 0; i--)
-		platform_device_unregister(cxl_swu_single[i]);
+	for (i = ARRAY_SIZE(cxl_l2_swd_single) - 1; i >= 0; i--)
+		platform_device_unregister(cxl_l2_swd_single[i]);
+	for (i = ARRAY_SIZE(cxl_l2_swu_single) - 1; i >= 0; i--)
+		platform_device_unregister(cxl_l2_swu_single[i]);
+	for (i = ARRAY_SIZE(cxl_l1_swd_single) - 1; i >= 0; i--)
+		platform_device_unregister(cxl_l1_swd_single[i]);
+	for (i = ARRAY_SIZE(cxl_l1_swu_single) - 1; i >= 0; i--)
+		platform_device_unregister(cxl_l1_swu_single[i]);
 	for (i = ARRAY_SIZE(cxl_root_single) - 1; i >= 0; i--)
 		platform_device_unregister(cxl_root_single[i]);
 	for (i = ARRAY_SIZE(cxl_hb_single) - 1; i >= 0; i--) {
@@ -2471,7 +2573,7 @@ static __init int cxl_finer_gran_topo_init(void)
 	/* 2 dports per switch */
 	for (i = 0; i < NR_CXL_FINER_GRAN_DPORTS; i++) {
 		struct platform_device *uport =
-			cxl_finer_gran_uport[i / NR_CXL_SWITCH_PORTS];
+			cxl_finer_gran_uport[i / NR_CXL_SWITCH_DPORTS];
 		struct platform_device *pdev;
 
 		pdev = platform_device_alloc("cxl_switch_dport",
@@ -2635,9 +2737,13 @@ static int cxl_type3_mem_init(void)
 	}
 
 	for (i = 0; i < ARRAY_SIZE(cxl_mem_single); i++) {
-		struct platform_device *dport = cxl_swd_single[i];
+		struct platform_device *dport;
 		struct platform_device *pdev;
 
+		if (i < NR_CXL_SWITCH_DPORTS)
+			dport = cxl_l1_swd_single[i];
+		else
+			dport = cxl_l2_swd_single[i - NR_CXL_SWITCH_DPORTS];
 		pdev = platform_device_alloc("cxl_mem", NR_MEM_MULTI + i);
 		if (!pdev) {
 			rc = -ENOMEM;

-- 
2.43.0

