Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798567988;
	b=Y44ag6hySnx1dC2P1KFxEmFPn1pf/FTpEVs0r9f2NOHOe71S0aUbXUfwxTdkNT5rWHV+
	 NaEEGV3Vx0XXBDOlNvVLtCJgi0LjEqZtTTPERHw/IozDH77MIbtAfx4TvTrznsPyNQayO
	 ZopYPPJV3TNpRwIiLjiMPYpVG/mzEEGZEWyhvFwmsvlOszYeJg6WmhjBwPnVE9FQIlckT
	 svXztpS1MSEeQE7qyZ9vWFmnLZTC/G8fm72N7qy7NkQ5Q0q1XbS5FMw+u0QMHAR4mAoQs
	 ZzZufLHVsp1y2QWEALoLlkSZ3mFtGX4mdwFd4UpASL8/YBSDZ/9KQL8mPqrSyKfJyFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567988;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=is1j0QC1/sOsgqeWD5nZQw4AGji3Zjwbv8jyUeOsKQw=;
	b=bPnqZaDDRL1YY3Rab0j+tU0xI6nLuv7CQuG28SIwHZV9k6rRq2JKIZeg1pKZV+fP2uv+
	 xI+RlUI/jCecuAzzEu+9GqxB8nBuJFk9La7Xlf491LMtXbkbrla88hWfJJ4vAqbiK5eiH
	 oTXpHsJ/IxCqefTdV74gx4GXOZUgSNh45Q5zuLpzctq6O4O7JDvlfh8h8rrsIdvR+SFga
	 28N0taDfD/ecTDSmnKAsmeJhZZ9oAhmTUhE+OVM9pM709Q4YCZ0saJsKuG9RkksMRJcWE
	 41HtaXEWB/KbIQjsxyNPcCSvLLMfAGGYm5imtJLomstm2cRnOWs0/tvC61ROFGl5sog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="r2/UbpeA";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.1
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010001.outbound.protection.outlook.com [52.101.56.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBFCE606A335
	for <linux-cxl@vger.kernel.org>; Tue, 29 Dec 2026 18:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBFCE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=r2/UbpeA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nj8F4ltrXgyfa5pZakLz8jjA4GKbjVWxeCgLax+uF4LvZllF+UUafkbtBEP7/FPHHqKEdQI+qkCEEQopWhe7YPNIfWWVT1mEHo8vz9kBbwmg3ScQOwF/gLu16ZpLxJbPKccG8DPH3EsOJGATgzkI2RNFbPMuFz5QI6nFLt5qT45d28upc7n14CamY1COuBIHPoF3y+awspa3grnxdlifL3bczIm8SZLiQtBBUUwuFzAdY94uxBNNjlW6QbwqVUPkYG/b06pIrZ66XhU0RKSiTKUdeAxZpeT21fG51+Ed/0E/NYHFg9k11NXTZDY6cIAxZvqup7Ab3s54dtUWZq8nJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=is1j0QC1/sOsgqeWD5nZQw4AGji3Zjwbv8jyUeOsKQw=;
 b=xbwjSD90GnY+KlkUO66SJ9XIF8lwqzI6GiceBAbO7MFuzQ95Jwpb4QJji6V3zBKi4UNpkp/2i6hb9NR/yfbpmm5kGgzw2P+KsCtw0LTwV4M3X+PqwxaUpMz7wSpz+2oFgx/KUcQjZahyIoXt8ma0NkPoz4ZayvQgqmu0NDOAKLzIWPa55lnXwT68D9RZL39ZRjchtSiVNoReHyqaC1giN0B3cRtNohRYmH5MH8ybvUcHrsgO3NKPux9c/ygRo6f4tZfJI1A7uPQDCyLcfMpwcOsSqykPXejibP16FmGy01/wDMTHOgW/nl1dJ00In9HOrHmFq1m+v+pauGE6nMhLqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=valinux.co.jp smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=is1j0QC1/sOsgqeWD5nZQw4AGji3Zjwbv8jyUeOsKQw=;
 b=r2/UbpeAJ+RZlorCxo6srMhYJv2SsF9wltJnxbWZi0mMyONZtdqZ+InSh7gahvhsp3Mq/r1unWtf4xfOibNqh01d0CG2BjrnvYbD19fsZLanZoP7+PhA5NF8wvKOoMJQDPiMtpb08prvHpwRboExMkWUMpNfw45txN0MrYRE4Jmm2Rjb7OHMJTsQYJnj99XMo5RWjwiIzr+FpeX81XmT3AkfTJqM9Z2DdhZHaSS0xey6/fuOII2td4hn9WVIann3FdQgmhLE2QnoHJ661CLIJmqTJFYtdiw2wPH+sRN8sQKbOd9Y2wfCbuZierKtyrmKzhp3h0++K11KDmQNY9ZEFg==
Received: from BY5PR16CA0004.namprd16.prod.outlook.com (2603:10b6:a03:1a0::35)
 by MW4PR12MB6683.namprd12.prod.outlook.com (2603:10b6:303:1e2::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 18:13:03 +0000
Received: from SJ1PEPF000037AF.namprd03.prod.outlook.com
 (2603:10b6:a03:1a0:cafe::22) by BY5PR16CA0004.outlook.office365.com
 (2603:10b6:a03:1a0::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend Transport; Tue, 29
 Dec 2026 18:13:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 SJ1PEPF000037AF.mail.protection.outlook.com (10.167.244.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 18:13:02 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 29 Dec
 2026 10:12:43 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 10:12:36 -0800
From: <mhonap@nvidia.com>
To: <ankita@nvidia.com>, <alex@shazbot.org>, <dave@stgolabs.net>,
	<jic23@kernel.org>, <dave.jiang@intel.com>, <alison.schofield@intel.com>,
	<vishal.l.verma@intel.com>
CC: <kjaju@nvidia.com>, <iweiny@kernel.org>, <ming.li@zohomail.com>,
	<icheng@nvidia.com>, <benjamin.cheatham@amd.com>, <alucerop@amd.com>,
	<gourry@gourry.net>, <linux-cxl@vger.kernel.org>, <terry.bowman@amd.com>,
	<kanie@linux.alibaba.com>, <den@valinux.co.jp>, <junjie.cao@intel.com>,
	Manish Honap <mhonap@nvidia.com>
Subject: [PATCH 0/5] cxl: Fix the memdev detach and prepare for vfio-cxl
Date: Tue, 29 Dec 2026 23:42:12 +0530
Message-ID: <20261229181217.1604355-1-mhonap@nvidia.com>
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
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037AF:EE_|MW4PR12MB6683:EE_
X-MS-Office365-Filtering-Correlation-Id: eb58f722-4ebe-4ac4-6234-08df65d760f6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|261223233116899003|23010399003|376014|7416014|82310400026|1800799024|18002099003|10067099003|261026121527099003|261021121427099003|261026140227099003|261021123027099003|261022105027099003|261102123227099003|261028144727099003|261009223027099003|6133799003|11063799006|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info:
	LZ3I4G3mAU0MT/tYzoFca+RNZFhb3p3X568oGIAaNKK9emLQAkibT7xiaOgppOAJny2PPdKAWhi0Lq7VhcJV9Gw9wI37KoF0iM4UGsvzDiOD2AGdjSQx6o2r4tVksgXT/SGnnaWGQ8nh1NrbgR21/eKwee4Tss5OE6flFZ6zL7o6QxWdmz+bH69nG1NJdcPELgsvS0l/DjYQg4s9JPCC3OMILgELHP0orpXG1APBc5+EpdBpRvjXkCioFAyDzSFn5iNpr6ByhpoBgY7XFWKD9fRydcy10JAxSA1sbqRnZG84t3RItkRi+a46EViutPMx0TGMbhbIrSRqEyzNg1ryjHGCeXB3b4TA/F7PtVIs3SO1ZDPBLuAdGZR71E/vTgCwuEnYu3BhupvlCYxH3bK0gLrsv/tXwpm076Y46xJXf+TVSAQ1gV0zSlIDTKv6h/MVj6hz4Tp00qOEK0jN+ksKfKTVVJ6hzOa8R3iriizytR2KqhwxMf370vlWd1yDmSXoBO6EunungwuIVS/wmdq1jbKUEFa2if1jCjYUU+lmg8Gz9vjNpveD3v9qg51Ts2YqdsLRXv9FzfD2wPyzBsvC8Qa+/hbNS5e+DmioayB6J3j1oRag4IuR+A6fMwcj+RHXmOMqOfYEySj6t//T2HTvb6+TqkCwkRXvlQUTduxMjor7lCQDQ01g2rrnfjVttUnnto9ENw985tWtxtJKWB+SbQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(261223233116899003)(23010399003)(376014)(7416014)(82310400026)(1800799024)(18002099003)(10067099003)(261026121527099003)(261021121427099003)(261026140227099003)(261021123027099003)(261022105027099003)(261102123227099003)(261028144727099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	mEbXCBXVRLG6KGdclICwbYfVZ+vckdBKohKIVgFJCw1QonSg4sXnsvBDLY/OGRbAQbo+yDTP7E5Fp8q1ylDris6tGJH8t00atRmr6b/n0+QD84a0rq3B6B7lQBwrPIpFSFDsQte96wkyBqe0FGasRN9moMQnuW0QVB4wMCTseLei1+3mKZBRKjodMTZD43E/qcr0xTuNvoK/cozqWkLZ1raHfx2GSkGJUIzgIt37FnvP0xFADgU22bOkUjO+VrPEsd4EeAIX28Jrkoq2wJuHTfVQOJQ1lotpraKAs80MronfYunz9cqbLBtPyZ2Jj8Nfqcr5vVxjW6I8KFZAjoS8tLC+5785jCYJdAoCfuKWKnBxXywkP8ZrT1o8nzJ9CcUTOKsXZTsom0gi97v/1SA/u9u6TkuX4q+M+p2mLEURJhGyS5jDtn2pDM0sxSpOp6/E
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 18:13:02.8756
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: eb58f722-4ebe-4ac4-6234-08df65d760f6
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037AF.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6683

From: Manish Honap <mhonap@nvidia.com>

This series is a prerequisite for the vfio-cxl series [1]. It holds the
common CXL changes that vfio-cxl needs, split out to make the review
easier. The patches change only CXL code and cxl_test, so they are for
the CXL tree.

Patch 1 fixes the detach of a memdev. A driver can create a memdev and
later go on without it, for example because CXL setup failed. The CXL
core unbinds this driver afterwards, or the next driver of the device.
vfio-pci will be the first such driver in the tree. It keeps a device
bound when vfio-cxl fails to set up CXL. Patch 2 adds a regression test
to cxl_test. I will send the matching case for cxl-type2.sh in ndctl
separately.

Patch 3 is about the wait for active device memory.
cxl_await_media_ready() needs the memdev registers, and vfio-cxl
supports devices without them. The patch moves the wait for
Memory_Active to a function that reads only the CXL Device DVSEC. The
wait now fails when the device stops responding.

Patches 4 and 5 let the CXL core map component registers in a BAR that
the driver already holds. vfio-pci holds the BARs of its device.

The first user of patches 3 to 5 will be vfio-cxl v7.

Alex and Dave suggested for wait in [1] [2], and vfio-cxl does it that
way: it waits, sets media_ready and calls devm_cxl_probe_mem(). This
leaves the function and the sfc driver as they are. A driver that
forgets media_ready gets an error from devm_cxl_probe_mem().

Changes since vfio-cxl v6 [1]
-----------------------------

 - Patches 1 and 2 are new.
 - The wait returns -ENODEV when the device returns all ones (3).


Testing
-------

- Used cxl_test for verification:
  - arm64 VM, v7.4 with these patches, CXL suite of ndctl v86: 16 tests
    pass and 4 skip, the same as on plain v7.4. No new memory leaks
    reported by kmemleak.
  - The regression test of patch 2, in the arm64 VM on the base of this
    series. With patch 1 the driver stays bound. Without it the driver
    is unbound.

[1] https://lore.kernel.org/all/20260825161839.2cb3a6c7@shazbot.org/
[2] https://lore.kernel.org/all/dbc6658c-9c3d-4590-b9c3-784dcc7846cc@intel.com/
[3] https://lore.kernel.org/all/20261016161839.2765592-1-mhonap@nvidia.com/

Manish Honap (5):
  cxl/memdev: Unbind the parent only while the memdev is registered
  cxl/test: Let the mock accelerator go on without its memdev
  cxl: Wait for active memory without the memdev registers
  cxl/regs: Split the BAR block request and ioremap helpers
  cxl/regs: Map component registers in a BAR the driver already owns

 drivers/cxl/core/memdev.c      | 14 +++++---
 drivers/cxl/core/pci.c         | 35 ++++++++++++++++---
 drivers/cxl/core/regs.c        | 61 ++++++++++++++++++++++++++++++++--
 include/cxl/cxl.h              |  3 ++
 include/cxl/pci.h              |  3 ++
 tools/testing/cxl/test/accel.c | 14 ++++++++
 6 files changed, 118 insertions(+), 12 deletions(-)


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.53.0

