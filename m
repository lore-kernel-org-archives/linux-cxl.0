Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797929397;
	b=D+6cCQup84ebY3dBbL7S/bSvzBmRk5Zr36wkiOzbp3XTx2Ql/chp5ltSp9r1ZOsz0p9j
	 IZ1lcldiJ/xKFSpx4KsMmsC2+5SIixuVKzDV4tiDSr0KZ+8tW5Zi7CNdB6bBFhVrcg2st
	 pkI1QebbcnTQQD8llqzDiqpxvTd6wIMTQvkmD0v3PwxMY88Y9lgNEGo8NisTqcpRXGC7q
	 rxaz5VtJizUWHOn8nXEXUJ6frBj4PPOrXzzf0FQkoMJDBDI6A/0cKMk5urp3KeUP/hKf4
	 TEXt2DqMlfqwyi3FybQ1BiNfRY4xqMhCED3K2XmSSBS4pHSnRaw/XgouZKhiI9xL7DA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929397;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=2vrPGvVHdqSC/br0Wwk/QRtWqTKa4dpx/egFFnM0ASM=;
	b=YIIj4svwuuwfGg9b6YiIdtq41iOMSwjbWtlavlbwx3NJtL4w6sdWtGN0643n5Lz0uDWf
	 m0sa8dG9H8aQMl0s1Luz/D2J64jupy4IdBJlG7oaibzgqXo32QY8uBrDKWxRDZPUY4YuP
	 euopU/rjMCrPrxPWyGO1aJ3jyOy2oKKQhMTswUJjMp0vxEhWmXN2iSNq9jaCJpyNPNwBH
	 AJ9BV5Cerh7g/NsofA/InRdPax6agTpogNuo+q0GcFvkmiFz/b36CUastPU4Rlyaib+XI
	 PwjVwIjyRsEFOTwDHUp8ilbbMURAT6UylUFx1yFgEWytkwy9ohzGwZ+ftxyNl+44+Yw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UxO5hiFj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.19
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011019.outbound.protection.outlook.com [40.107.208.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4496A606A31A
	for <linux-cxl@vger.kernel.org>; Tue, 22 Dec 2026 08:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4496A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UxO5hiFj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h5HqJkkX0h+YXCG2Pj9NL12HgpSfydnEt8K0NHiGO7YvJtzlrwQrVCnJHn6jThygwOV8EE9QtwMvD7eb9BBWXz6ULDs2QWwp1YSTasmIDVOi2vyItp7D/YPISyt6iPD3/en8HXK+Gp60SkTWEiAL+WffoY1Ndw79Ha+Ru58deP5Gj86hqlul90Z1z/P6fVxUQ0r9/526KCW7UQdaRHYJMMw98ioypPelL367VT2U4e5NvdC3dfv6CbfA92tg5pGva2UYv9evrX0sLvSpMxSgj5myzUUUp9wWNkTQfaR8KwOt0ulT+VZcS0IOf0gGZgFcSPfkQT+I7jTF6CHmypOkcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2vrPGvVHdqSC/br0Wwk/QRtWqTKa4dpx/egFFnM0ASM=;
 b=bidVRbDlBHyrC+tT3fTvriyhyPGvVJwAXnySt7vaIehwN1wpu7miXgezKSpG0wX8psBhsyOz62KcDUosEhayhPaPDn1QsvDocuoJf2WI75EJI2Pd0p9BGE7e7q6ZecdGljuzR5YS4jP/Eui6hrzkkSKOLn/qQbwA1K0qJCXMu7aL2a+D6+pqDxJzPhfSlYjD91b5pme9YMtTVJ+CFhtEve7T7GA7VmKbB3HcIyrg99Ew3wx4jmLJ6fDapmkTTZtf8VipIpyXoFF/dQ7/5J2GhMWq6lrzEXDIuXnxUMD45TafK7vx2Rp82L1VB97giSuvHlXbpq13c/UZITxEZWdBRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2vrPGvVHdqSC/br0Wwk/QRtWqTKa4dpx/egFFnM0ASM=;
 b=UxO5hiFjEMSb7a+qiLr/VFyRBFVlWGcVGvD8/1kfAWM30TBqQTZG9HdNdK/869VyWfvZfL5KFDCQh1UW5OcE7LJudw4ysqNWXvq8qXtIp43+CEgrsNkxu5OcmLjrB7scQA8XoGKDZQpV/M5ZXC0YE+hKUeX+X4erseNx+xaQWdx7rr5XFCy4nHqaOVZ22teDsnZIUKdJ8xNZrtjeLeYKm/BRuzH9M40XP0NRyUYV+BFK3BeNtXl0mZpCPEy4aYXQmtLOLK7kl3mq7z+5RGKT7s2EZO1MbhVJ+mCYEA7rco+zPdLSl0DRvT/duZPUp4tdYY4sPKeq/Q1m6+NX6MzkEg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9358.namprd12.prod.outlook.com (2603:10b6:408:201::12)
 by SJ0PR12MB6990.namprd12.prod.outlook.com (2603:10b6:a03:449::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Tue, 22 Dec
 2026 08:49:53 +0000
Received: from LV8PR12MB9358.namprd12.prod.outlook.com
 ([fe80::64c:99ae:83fe:13bc]) by LV8PR12MB9358.namprd12.prod.outlook.com
 ([fe80::64c:99ae:83fe:13bc%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 08:49:53 +0000
From: Kevin Huang <kevinhuan@nvidia.com>
To: qemu-devel@nongnu.org
Cc: jic23@kernel.org,
	junjie.cao@linux.dev,
	anisa.su@samsung.com,
	linux-cxl@vger.kernel.org,
	farosas@suse.de,
	lvivier@redhat.com,
	pbonzini@redhat.com
Subject: [PATCH 4/4] tests/qtest/cxl: Cover writes to read-only mailbox registers
Date: Tue, 22 Dec 2026 16:48:53 +0800
Message-ID: <20261222084853.99230-5-kevinhuan@nvidia.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222084853.99230-1-kevinhuan@nvidia.com>
References: <20261222084853.99230-1-kevinhuan@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR02CA0010.apcprd02.prod.outlook.com
 (2603:1096:4:295::19) To LV8PR12MB9358.namprd12.prod.outlook.com
 (2603:10b6:408:201::12)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR12MB9358:EE_|SJ0PR12MB6990:EE_
X-MS-Office365-Filtering-Correlation-Id: 78f24325-fee0-4a8a-683d-08df60088bbf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|18002099003|22082099003|10067099003|261026140227099003|261102123227099003|261021121427099003|261022105027099003|261009223027099003|261028144727099003|261026121527099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	E/2IdqfgTtq9sH+MSxB2BnRcS9UcJjSA1KE8L6kSr+KmFqatY6vqIymSgYRC6XEPAApkSSUmCuR2EtvGfZ9J9iwH4f3rk4JkKAz0u2mN5wq5yTr05XwSXZ4a4ni3akDyLdON/vCg7HbFVpoQCrWch36D96MBTsl6Fx+3RwFhwpcSuDLgJZvNpsJRgny6n1wIVhwbP1FQdCPE6BvFqWFZ6dUZcry5iFtVbRt1BQoZIgBp0U8iZrfdJ/TuFbRdGEUgS0pQ7lrt/hpWW3tjC3UIc5DwJXt2aAjOkrHAwMY3wywRLcZuqjkhXIAfvmII2GZ0wEeHZJYKTI8xNj9qiMCZ3FbiAwBaIKrThdbzHWBNYFEqMEXfzWongZmFVQkHIsAPlBKJ42qjsPr9rRSYHouRkPch1dFRYUp5+Q/QAzI2BQBgzy4Lnl11BfCkeCWKcdjLwkJFdGjmRh8Dubnw+tKvd2yduKUY3MQAHxN8D295+Q5LRLK/lEgV8nlJXU5txFzeh2xXjGsu1M/oVuByz8zPIz9nk2l+2z01LMpn41XGjp70jGRGpN0nOcyIHpPDaEEMWJT45CEnNMv63AAkeeNa+BHtxVFboPDsodfWStkh3Vind+1NZyGoDKyDedEZIMdHYJ9Xs5hY2BxOqDHae3Q73bNnHlZRU76P0exOnkUgUcc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9358.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(18002099003)(22082099003)(10067099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022105027099003)(261009223027099003)(261028144727099003)(261026121527099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/t/RDE/ueCz7j/r6jZpoOBaIrXt/PCY49wUjzd/35GW9W+jlFFY+jujR7N19?=
 =?us-ascii?Q?nR5tf3FG2pimqogcp6tlr4Wr1BVsdV8x0+b1k6rVkzZEGP7Sye305cVL+WzA?=
 =?us-ascii?Q?oMxQD2X9wrUECV1IvbXI1CLyOlOr/XV3a9UHXlwxg9fETnTQ6a8WI+YqW+O/?=
 =?us-ascii?Q?Us54KjSCkSPqzGyc34F2RJW0LJR8ew9soshUNdoHGrg/7vkRzYJ7GcLzf4vU?=
 =?us-ascii?Q?n2KviCMLd3eF9whpv1t/avfRYiDh2ZUY6sSZB+yTyXSbqjMRXBhmckGXv6Dc?=
 =?us-ascii?Q?G24hwvdFMx5tcCIIj8NZym1EoteJjZq1aTmtN5vErlJuCb037U3EetCAJG/s?=
 =?us-ascii?Q?mAduUWuXlAai6Vt1YT2G3xO5moZb9lsEvRdfW3lYwmn4KtwpeIDxr132+jpn?=
 =?us-ascii?Q?x4vK8/9gulMamhl3paAkZrGbAGacFNm8vF8PhEQ8EXLw3N6MQmrJMkcO0Qa9?=
 =?us-ascii?Q?FrPpuJykRS/W5kWHKchVkEbBMGu9Qwj9bBOly9TOZp1rU3Sgv8lr3blrX4V7?=
 =?us-ascii?Q?/YCMHOdllooWIKpMUjzLtOLRlQehr8HFywYCpssQezjl5knEI7dlXSUZyAG/?=
 =?us-ascii?Q?iUNxm5bdNxxdcr5cZB90faSjBUNA1eVHznmtjV0FY7O6IUkEERawr1n5pl7w?=
 =?us-ascii?Q?FJCNqYUpO7NgYoAxmF2Hs17Z1WP+0Jrn+whSctrKfl2yL4SQ7wlpGyX1CgIX?=
 =?us-ascii?Q?fSdXnMYwD7OFYIfjfVB1sE+QiPgnpWmySYafjwSBXeaicwUn5udRZyArhwJc?=
 =?us-ascii?Q?5JTuJZiEpS0O4RUe0ADLSYZqtifEz+yvsLdliezkW3vdLlHEUT79LttLE671?=
 =?us-ascii?Q?F5ZuJ0vyfCPYfEH6EjsY73wsGdhqDXbp4yWdEC4v2sAajDIkb8D3/IVvfIeU?=
 =?us-ascii?Q?zAHzvPYJ4BPGEnmmABVYWhXXxxQzQE1Hhjtthoz26HECgKUVOSedsBz8UFMz?=
 =?us-ascii?Q?S0vMGzweOM5pJzzCruJg3XFMf2fUVQbHWmHPIy1dInNrBb7o9nL5GceeKVbj?=
 =?us-ascii?Q?VjLbGpB+LwXcaVsfqVLAgflHfil/8iwtdp+8OnB/NGqhGVELXMJ2GzK3Xn2f?=
 =?us-ascii?Q?CEUJK4v3KfeIxj/XmT5vrV82BJ6GvrdZjTlmgvq0JpIReS5VRokJE1U2QW9S?=
 =?us-ascii?Q?Ehvh7nSdM6QQJC7aM+BG51FVM/B0OWtzHZX1RHWkWsvi8nuPmsc7NOMprktf?=
 =?us-ascii?Q?GrtMCYCODID6zFY3pXl7VO1zMrRoohv1oYYH3WTChgZAEEKlBdr5NzQrxlKG?=
 =?us-ascii?Q?OF0GeKVnTCSMyJrgS/CkiLPX1/crGaxZa7oN0H86KG1zbUK2lU6oXPVMft19?=
 =?us-ascii?Q?8rYRe1HKzzUtx/fuJRc+41qJbAcwYYAwyiljXhaRF0t5gFs2lcCGw+/zlGop?=
 =?us-ascii?Q?XscGv0dHV1LVtrZ7rfFRsuV/3Z+4VcA4YsWH2OpY7YEuhMRKN019fDbcVmgN?=
 =?us-ascii?Q?DzmUY4HJf47wR2QLUOc0yb9qPGEnznh17McWn6dUnYH25rFQ1Sot9XQWudZa?=
 =?us-ascii?Q?3WnCQG2DMxSNuQ+2Rh5z3Imnu4nJl3V/RwG/utlg/HWKbckOnTjx8HjEo8B5?=
 =?us-ascii?Q?pTA/MghJhpxtuoDpcwNPwGc2/uY+2i6FgDl8fOWKQhDaj38L9OemObJnoxWE?=
 =?us-ascii?Q?oXiuHo9yJcc5STGwEaxzjX/RfsuLO3U1c4tI1hfpIDGMS/ugYmLjdF6DrEsh?=
 =?us-ascii?Q?CcXcFaB1xuaT95eDyWoUcKBhFbfzyRATazedHFHuMOrcTgNwtwSOPWsWgqb9?=
 =?us-ascii?Q?uxpOB/Vjig=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 78f24325-fee0-4a8a-683d-08df60088bbf
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9358.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 08:49:53.2192
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eUddDT57CRcXj3M/NVINl/33kRPdCJJQ1kP5tTjJFNAl0SpeZaodoLvSfcXW+kiV3YRGYNSAa1jDUrY/kcCBQQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6990

Use the q35 Type-3 topology to exercise writes to read-only mailbox
registers through MMIO. Toggle a capability bit with a DWORD write
and check that Mailbox Capabilities retains its original value.

Write a QWORD to Background Command Status, then check both DWORDs
before a QWORD read can refresh the register from CCI state. Run
separate byte and word tests for Capabilities and both Status
registers so each access is exercised independently.

AI-used-for: tests
Signed-off-by: Kevin Huang <kevinhuan@nvidia.com>
---
 tests/qtest/cxl-test.c | 116 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 116 insertions(+)

diff --git a/tests/qtest/cxl-test.c b/tests/qtest/cxl-test.c
index 49d820c..3fb2b9e 100644
--- a/tests/qtest/cxl-test.c
+++ b/tests/qtest/cxl-test.c
@@ -6,6 +6,11 @@
  */
 
 #include "qemu/osdep.h"
+#include "hw/cxl/cxl.h"
+#include "hw/cxl/cxl_device.h"
+#include "hw/pci/pci_ids.h"
+#include "hw/pci/pci_regs.h"
+#include "libqos/pci-pc.h"
 #include "libqtest-single.h"
 
 #define QEMU_PXB_CMD \
@@ -88,6 +93,52 @@
     QEMU_RP QEMU_T3D_VMEM \
     "-M cxl-fmw.0.targets.0=cxl.0,cxl-fmw.0.size=4G"
 
+static uint64_t cxl_mailbox_start(void)
+{
+    /* QEMU_CFMW puts the root port at 34:00.0. */
+    const unsigned int root_bus = 52;
+    const unsigned int mem_bus = 53;
+    QTestState *qts = qtest_start(QEMU_CFMW " -nodefaults");
+    QPCIBus *pcibus = qpci_new_pc(qts, NULL);
+    g_autofree QPCIDevice *root_port = NULL;
+    g_autofree QPCIDevice *endpoint = NULL;
+    QPCIBar bar;
+    uint64_t bar_size;
+    uint32_t base, limit, cap, offset;
+    uint16_t command;
+
+    root_port = qpci_device_find(pcibus, QPCI_DEVFN(root_bus << 5, 0));
+    g_assert_nonnull(root_port);
+    g_assert_cmphex(qpci_config_readw(root_port, PCI_CLASS_DEVICE),
+                    ==, PCI_CLASS_BRIDGE_PCI);
+    qpci_config_writel(root_port, PCI_PRIMARY_BUS,
+                       root_bus | (mem_bus << 8) | (mem_bus << 16));
+
+    endpoint = qpci_device_find(pcibus, QPCI_DEVFN(mem_bus << 5, 0));
+    g_assert_nonnull(endpoint);
+    g_assert_cmphex(qpci_config_readw(endpoint, PCI_CLASS_DEVICE),
+                    ==, PCI_CLASS_MEMORY_CXL);
+    qpci_config_writel(endpoint, PCI_BASE_ADDRESS_3, 0);
+    bar = qpci_iomap(endpoint, CXL_DEVICE_REG_BAR_IDX, &bar_size);
+    g_assert_false(bar.is_io);
+
+    base = (bar.addr >> 16) & PCI_MEMORY_RANGE_MASK;
+    limit = ((bar.addr + bar_size - 1) >> 16) & PCI_MEMORY_RANGE_MASK;
+    qpci_config_writel(root_port, PCI_MEMORY_BASE, base | (limit << 16));
+    command = qpci_config_readw(root_port, PCI_COMMAND);
+    qpci_config_writew(root_port, PCI_COMMAND, command | PCI_COMMAND_MEMORY);
+    command = qpci_config_readw(endpoint, PCI_COMMAND);
+    qpci_config_writew(endpoint, PCI_COMMAND, command | PCI_COMMAND_MEMORY);
+
+    cap = readl(bar.addr + A_CXL_DEV_MAILBOX_CAP_HDR0);
+    g_assert_cmphex(FIELD_EX32(cap, CXL_DEV_MAILBOX_CAP_HDR0, CAP_ID), ==, 2);
+    offset = readl(bar.addr + A_CXL_DEV_MAILBOX_CAP_HDR1);
+    g_assert_cmphex(offset, >, 0);
+    qpci_free_pc(pcibus);
+
+    return bar.addr + offset;
+}
+
 static void cxl_basic_hb(void)
 {
     qtest_start("-machine q35,cxl=on");
@@ -303,12 +354,77 @@ static void cxl_virt_2pxb_4rp_4t3d(void)
 }
 #endif /* CONFIG_POSIX */
 
+static void cxl_mailbox_capabilities_ro(void)
+{
+    uint64_t cap = cxl_mailbox_start() + A_CXL_DEV_MAILBOX_CAP;
+    uint32_t before = readl(cap);
+
+    writel(cap, before ^ R_CXL_DEV_MAILBOX_CAP_INT_CAP_MASK);
+    g_assert_cmphex(readl(cap), ==, before);
+    qtest_end();
+}
+
+static void cxl_mailbox_bg_status_ro(void)
+{
+    uint64_t bg = cxl_mailbox_start() + A_CXL_DEV_BG_CMD_STS;
+    uint32_t low = readl(bg);
+    uint32_t high = readl(bg + sizeof(low));
+
+    /* A QWORD read would refresh the backing register from the CCI. */
+    writeq(bg, UINT64_C(1) << R_CXL_DEV_BG_CMD_STS_PERCENTAGE_COMP_SHIFT);
+    g_assert_cmphex(readl(bg), ==, low);
+    g_assert_cmphex(readl(bg + sizeof(low)), ==, high);
+    qtest_end();
+}
+
+static void cxl_mailbox_byte_ro(const void *data)
+{
+    uint64_t reg = cxl_mailbox_start() + GPOINTER_TO_UINT(data);
+    uint8_t before = readb(reg);
+
+    writeb(reg, before ^ 1);
+    g_assert_cmphex(readb(reg), ==, before);
+    qtest_end();
+}
+
+static void cxl_mailbox_word_ro(const void *data)
+{
+    uint64_t reg = cxl_mailbox_start() + GPOINTER_TO_UINT(data);
+    uint16_t before = readw(reg);
+
+    writew(reg, before ^ 1);
+    g_assert_cmphex(readw(reg), ==, before);
+    qtest_end();
+}
+
 int main(int argc, char **argv)
 {
     const char *arch = qtest_get_arch();
 
     g_test_init(&argc, &argv, NULL);
     if (strcmp(arch, "i386") == 0 || strcmp(arch, "x86_64") == 0) {
+        qtest_add_func("/pci/cxl/mailbox/capabilities_ro",
+                       cxl_mailbox_capabilities_ro);
+        qtest_add_func("/pci/cxl/mailbox/bg_status_ro",
+                       cxl_mailbox_bg_status_ro);
+        qtest_add_data_func("/pci/cxl/mailbox/byte_ro/capabilities",
+                            GUINT_TO_POINTER(A_CXL_DEV_MAILBOX_CAP + 1),
+                            cxl_mailbox_byte_ro);
+        qtest_add_data_func("/pci/cxl/mailbox/byte_ro/status",
+                            GUINT_TO_POINTER(A_CXL_DEV_MAILBOX_STS + 4),
+                            cxl_mailbox_byte_ro);
+        qtest_add_data_func("/pci/cxl/mailbox/byte_ro/bg_status",
+                            GUINT_TO_POINTER(A_CXL_DEV_BG_CMD_STS + 2),
+                            cxl_mailbox_byte_ro);
+        qtest_add_data_func("/pci/cxl/mailbox/word_ro/capabilities",
+                            GUINT_TO_POINTER(A_CXL_DEV_MAILBOX_CAP + 2),
+                            cxl_mailbox_word_ro);
+        qtest_add_data_func("/pci/cxl/mailbox/word_ro/status",
+                            GUINT_TO_POINTER(A_CXL_DEV_MAILBOX_STS + 4),
+                            cxl_mailbox_word_ro);
+        qtest_add_data_func("/pci/cxl/mailbox/word_ro/bg_status",
+                            GUINT_TO_POINTER(A_CXL_DEV_BG_CMD_STS + 2),
+                            cxl_mailbox_word_ro);
         qtest_add_func("/pci/cxl/basic_hostbridge", cxl_basic_hb);
         qtest_add_func("/pci/cxl/basic_pxb", cxl_basic_pxb);
         qtest_add_func("/pci/cxl/pxb_with_window", cxl_pxb_with_window);
