Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797391114;
	b=Iql86C7abkPZHstmLpPgiBEOleRg5Id2kj/DG9IEqT3LNAUDy2yB9BsQl/tGxrEDONZO
	 i6UZT2Tw3VRhF9gqeaoQhtaKKa/zXNaki+9814RbsGftpGlYDWHqgrCjAYM+4BlBeUybo
	 f5lmUE/0FGIyC2UcFZlCdo0hf7H2bn5jCavLdHOT3uN36MIkeO4bqYwl5F0Ulp9qivSpX
	 Sgzvxw43pwp8GL78IhjSz4uaOds7unOpYRpMwwczCW9Hq9LafXz1I0d6HTgOcMM6hX7lB
	 EJyqtzw7y+sZtUEy2bhLykexNJE2Wsy+tGjfLfxF0AzOL12fP2GOfTA9bwLfd7PJmuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391114;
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
	bh=pZps7g2TZViI9hSg2UPjpAM+QCa0JY7SckbrHw87TaY=;
	b=pAahgt5BCwr7rAmnlvh6inZJssBvhVcqF2HAE7ah5QyQibDHXTzX1U9pogP6s5ul7i4n
	 ZpCmLfVleoYB8+uJqajEwk3wj+9Q56Ae/pszMw6WNIkXbwAijEI4fQ0CsCsat8Tk77cRZ
	 b1jmnZUQLtcpf7YgV49Pg+mHQcuIFk4HsVxGxD8oRqEZnoHey+U4cn/VUTNRTByG5ZGfO
	 KH17SGM7ZZwFRiSzeyu7YY6IGKyUf335mFOmwkuvMsbVBimuOxlKAooSPSLFFyXKPMRNR
	 tRGlsZT6R0AV4JLXjthE1mOgPDRbx56+O1Lv8KJa+kWBQu2jGQNICKSDbeErLd7EqnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=f7QIaP8u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.63
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011063.outbound.protection.outlook.com [52.101.52.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA0F606A31D;
	Wed, 16 Dec 2026 03:18:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DA0F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=f7QIaP8u
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O0xSSpRZ4u01MTtU61WaDOINwJZ2+2K5k5FZFDVrB9rJJ1T9m77q/YxolIK9fsG0Pm6gAax3yd7VFUyrc0W6oFKYypWS8yvMDAm01l2zMHmmhfOEZ+rL5440lgbQJUJLtPIL+nsosiOwdhBU0x6Nd12D4C9GAe3sfwHvNBBnbm4nqnDdNGENDV8e1BQW5BMLVsYYs6E3xhq5sCnsI8tTZ/I4FwO7Ar1qR8aa4XFxAJgAkIzd3j+0mY7qGMfOS4hEzBu1kYN3o4kLMARWH7Lno/SltnYus7gAh5wbch599gcesDlp4HRUrj7ypJnenMLLN97mW46X3pDvkPbo5zYcIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pZps7g2TZViI9hSg2UPjpAM+QCa0JY7SckbrHw87TaY=;
 b=uhs/XOAZZtKp2wohFfDMgtdl0NrBHs/eXVhCMUbN9v1u0D+LHQsY5nfk6Stf/C9WJkQM7UBgZsytYH8ZCKVTgYgyx3DOUT6fRgt6n/VOFuF15eprm6U1U7KDWUiEvZnZwEXsuGuZB8+lJePU/PdVV6Ux6ERPquHA9Jh+LOH3NSNWTfuz9B0FteJxvhw3IzEytLIQAUzjzokN84iyu7fISsd/Py9Mke32jOXOAwkBfXlt66HW2/Sj3VNRgvJfBe6wZyUexbhr0OhY2CsVyfzcWM1ZZO+FDVBbzlYzDk8CdGtLHCEMgJW3rZUFm6x4q+IC2RyTgas4+RlukohgORmYHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=shazbot.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pZps7g2TZViI9hSg2UPjpAM+QCa0JY7SckbrHw87TaY=;
 b=f7QIaP8uKFSYvN5s09vITP1AK0cU5I7/FjT1PgTqtPRNs6IhnlGWFSFO1kjuhGjqwY6N3N3KPqLOfPUEVZly5jmOM5s7cSvy6m0O7jv0p6HNTiuXpU6dGjzki7tKelojLFxB+rAzeY7SQCf5q25YKTXG76O2uSS1eD8a7rMHZOvvwi+p+zL/13kcS1dNnu559FRUzPULGMRU2zQLzklejb38yAOR4A9uDpYo5VZ/YysMYO3+IjPF4BcBPckuspJiwUsgvC/BsbRZvuGzZ7Rs4sd8m/pcsOp7dcRfG61lu+xDI+Hf1t/mCDVsd/SAp6AmSi2cOQKRa2ZuS1NJKVm/PA==
Received: from SJ0PR03CA0182.namprd03.prod.outlook.com (2603:10b6:a03:2ef::7)
 by PH8PR12MB7109.namprd12.prod.outlook.com (2603:10b6:510:22f::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Wed, 16 Dec
 2026 03:18:28 +0000
Received: from MW1PEPF00018894.namprd03.prod.outlook.com
 (2603:10b6:a03:2ef:cafe::60) by SJ0PR03CA0182.outlook.office365.com
 (2603:10b6:a03:2ef::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.639.14 via Frontend Transport; Wed,
 16 Dec 2026 03:18:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 MW1PEPF00018894.mail.protection.outlook.com (10.167.249.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 03:18:28 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 19:18:01 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 19:17:58 -0800
From: <mhonap@nvidia.com>
To: <alex@shazbot.org>, <ankita@nvidia.com>, <icheng@nvidia.com>,
	<satyanarayana.k.v.p@intel.com>
CC: <kjaju@nvidia.com>, <mhonap@nvidia.com>, <kvm@vger.kernel.org>,
	<linux-cxl@vger.kernel.org>
Subject: [PATCH v4 0/4] vfio/pci: CXL DVSEC config space fixes
Date: Wed, 16 Dec 2026 08:47:34 +0530
Message-ID: <20261216031739.2510285-1-mhonap@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: MW1PEPF00018894:EE_|PH8PR12MB7109:EE_
X-MS-Office365-Filtering-Correlation-Id: 243c3a26-90c8-4740-fb11-08df5b2340f6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|376014|1800799024|82310400026|18002099003|10067099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261028144727099003|261009223027099003|6133799003|11063799006|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info:
	TaqOBX/6fHa+hN0JuXz8WiwnSPcx8J11EOds6+TPWJ9mSNJdTFU91JLKmre42aRZ7+j/0YMV4HzUngD2kXTPcHHNH5jdmZ4d4YTMdH1RpKFxyH8IUZ8xqVrJH+zKmcuEH8ftVANI/F82nhmhTZeNPi64aAZjZYagJOwGbJSmpTmUjlCUJCkCj5p+WWdaCwiL2lttRcrmmuEXFWH768pGfM6lD2SDsZ3G6B+mif/tvOTGprdiDsmRQ078n1fN6+BCJcTp6kE7JOgAXL4vS4k/14ZIS3l6b7VpcpNIC3N29njt14SvfbTiEsqY21wuHgtNTUyLpC/tKPTgkCgOiOtD8hDGPlhrbvRQPORuwF6lZF6tYAXo2tD8fIqxW+mcr/UhBpiVqNrsiXXC6erLiFQ4/EfCPygGQ1KEWN4acKxpFnvxjkL9kflI/L2lGyZbKto3NKqvHu7gtYKbn/TO2sXaMgSQjNDNzSjlcxqAL9pS8Mv725840TFy+NOT6mQ7wd94UkEIXwRqHgFopJWd1PN9PLGbW9ASbWRx1CK0wRq6kL2Y4e3hXKrtJ4iXVkClVSRzyQZoC3UNTgSFkaSYrzIWm/kx+YsVn/ZURzoi+hmG8cZaxhE6fo2iWtjYN0xe808Vj3u7rht3cNQxlR7xuDldCU1XWSLwIbq+QFWSMB2K3ghrtDYPAI4B8OVSeokm9CMhRXxIhp/aD6+6s6SN/qKJpQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(18002099003)(10067099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261028144727099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	FNwR7qveBELtHP3g73SdQGvN+p8LQAyDc83Trf8Uj6vBplAD54ceKD3kyqOl4bF26byl+45foGUSDAmL56qXhsg+BrPd38kP0t5cZ/aiRArnjxSYXXy5vgHn63eZK4a7QoKX+iswoXADyYlVf2IAQklY50oS91pVxVFn/3oa8Jxs65RAeZFrrgIejJ3x7eeMx1YEDfGhWLFuGW4QF2tCEXiczIhHM2X3+hcGCnI819xB4w1lHtAS4cof7O3TIuNALN1Q760Vq5VCh2AfBvmvsBx1i4ZdIvhCpWF3ucAWDugsAI1Ulm45um++jJcrINiFsEalmxjSyM43PGMcH7al/TkHWSdne0UfP8Rp8VWD1JDc3Iwppc0uq34i6b9HTnfEX0qNBNwmD4YvodF0a1cqsUH9EL1tZZC/vTflmq6kXGCamW7Ivrg3t+3M0BQvqoJo
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 03:18:28.0712
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 243c3a26-90c8-4740-fb11-08df5b2340f6
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW1PEPF00018894.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7109

From: Manish Honap <mhonap@nvidia.com>

Since commit 6467d0740a2b ("vfio/pci: Add DVSEC PCI Extended Config
Capability to user visible list."), user writes to every DVSEC reach
the device. On a CXL device the user can then start a CXL Reset or set
CONFIG_LOCK. Patch 4 makes the CXL DVSECs read-only, as Alex asked on
vfio-cxl v6 [1].

vfio-cxl [2] builds on patch 4 to virtualize the CXL Device DVSEC. It
finds that DVSEC by the start of each access. A CXL device has at least
two DVSECs (CXL r4.0 Table 8-2), and two DVSECs can be back to back.
For an access to the second one, vfio_find_cap_start() returns the
start of the first. Patch 3 in this series fixes this for standard and
extended capabilities.

Patches 3 and 4 read capability headers from vconfig. Patch 2 sets a
minimum length for the three capabilities whose length comes from the
device, so the header is in vconfig. Patch 1 truncates capabilities at
the end of config space.

Each patch fixes a bug in vfio-pci today and has a Fixes: tag.

Changes since v3 [3]:
  - Split v3 1/2 into patches 1 to 3, one fix each. Each subject names
    the fix.
  - Patch 1: truncate a capability at the end of config space.
  - Patch 2: add the comment Alex asked for at each minimum.
  - Patch 3: use the v2 chain walk in place of the v3 start bitmap and
    access split. The loop count is VFIO_PCI_CAP_MAX_LOOPS
  - Patch 4: read the vendor ID only when Header 1 is inside config
    space. Patch 1 can truncate a DVSEC to 4 bytes.

For earlier changes please refer v3 cover letter [3].

Testing:
 - Tested with a passthrough ubuntu guest on VR-NVL72 system with
   running CUDA/UVM workloads in guest.

[1] https://lore.kernel.org/all/20261106151043.4f47679f@shazbot.org/
[2] https://lore.kernel.org/all/20261016161839.2765592-1-mhonap@nvidia.com/
[3] https://lore.kernel.org/all/20261213130236.3683937-1-mhonap@nvidia.com/

Manish Honap (4):
  vfio/pci: Fix capabilities extending past config space
  vfio/pci: Fix short capability lengths read from the device
  vfio/pci: Fix the start of abutting capabilities with the same ID
  vfio/pci: Prevent user writes to CXL DVSECs

 drivers/vfio/pci/vfio_pci_config.c | 88 ++++++++++++++++++++++++------
 1 file changed, 72 insertions(+), 16 deletions(-)


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.53.0

