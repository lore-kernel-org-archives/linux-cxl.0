Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798652570;
	b=QCGxx89pUWFtN0NmfK0MAOtgrOqGejBIqwLrPGb1XEVkTTU8vJ8ah1QX+B0C22VFHl+S
	 JmlLblM73xsYfDz8vae0/JwEmCfBQAYAzq3CL7XfSM8ixXA3dZbvzQ3K+21cEmwf9pXeA
	 qJFdJpw9KBg7/RLM88Q74RQGTK4bVq9u/1U/KvMCr1B28t0Af3A+phHb+lY+CIDyubfC+
	 R6ZPnQj1ZmcGPr1O7o08ihpSdymgi7qTLu66cRpm4myxj39jk/zqEqnTvSZnKP7oFIDLq
	 ccA3CJ44d7Emc1NuK/KbydZK6kKsQ7XPVpS8qSivAKd9EHsZY8SdAGoNnVO/HQxz4XA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652570;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=coSPLEW6EwS+N8QKfu2rwbdj6CE+rD3V+1grHs4dkmM=;
	b=Am3DDH8xUQbflm8Jj0U7sc8jyRhtV1X98T1ovimHUvkmnyuEM6T/gXy8IOA9yw+6cCVe
	 eLH8AfxvzaN18edbdY0ZqqXDhgoeo5ua/wDpOpEEDPxXzW56njq2EZxd8jw2YzYJ9VdyB
	 tkmVE2CKCe6hPA0wp+Av4vf1n0RF+Fsrkyq7g2Vbl5nTZMUfwbhDOIQxZrKh0oUcMZwbN
	 bY2GXmbTawlfpMX8sw7YFN0X7ocX/YcS4w/lVR/qGpxF69GxWXrItZfGsaIudMKgtLgoI
	 IgmHx62/HGZMHd5o6XthWBkU75k1F9b+C9UOg/Xi1G4UMcJRUoc+VxBPgpRM8rzHEug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SAHLxlbJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.70
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012070.outbound.protection.outlook.com [52.101.48.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B03606A31F;
	Wed, 30 Dec 2026 17:42:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6B03606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SAHLxlbJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EMc61gfY9owDfw8QkIRYPU14ZeZO9/7erQKfKM6ZL5HXICNSuIOeNy26qxMDP47ltITVXB40+RcNwfixjxMlChzU0qGzqz/pg7oVRCEpd3bjYcQ5eWvHct2CB5sYd94gcjPRobX05Db7CqcHjL0BuLLJwBY4SuoJuu3xgRhYq8lnSE4ZIjkv65YFsPPin1fPaAzSLE/clhIqGWBG92BoQ28tkQ8qowhMma+YPAHvedSIB9IbLKqSaDTDTCP/L6Aq3JHx/fWEhHuggZpVmDW227Z1CTNCA1YyASHtPIzk1vnAc5k/W1u79kF7THn86C+ecHQT7OCllhfJw7FIHUNirg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=coSPLEW6EwS+N8QKfu2rwbdj6CE+rD3V+1grHs4dkmM=;
 b=tEg2EVhpsNeomP+CYr9E9Q5MEKm4+ugR/rUH9nwV7jNNgsLejAxn6Ys8E3c4n082N0orrhvkZB5EDHSaPiJ1jUDuMhhMfhnUmE4KZ0J8iZkGrAzUW/wJ4IO4ofKYz7aEaRPg5IoLBLCRhZtEwxW5ApK9S93ir6ANqOs+iUcgXCRr0Ri9EoFWIuqQLNDgJXXRFWNdrpmdgRAHJz81VtuY7Ej/YqmdcBgNLYXQQ6VlY6okt6ULLtNoud9ki86dgXiIEGiEI/LIBiSMtq+ymWIAPYFeP4RVoiYqnLWamcUwEj7MsF7blqdr5XzLDWDRXJZ/DGvFzptxNf9JaTuliJ/hHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=coSPLEW6EwS+N8QKfu2rwbdj6CE+rD3V+1grHs4dkmM=;
 b=SAHLxlbJ054oFU+5ik/fmsNUTpMANJjNr00/Zvb+F7rthBn89VfI9M5d3CmU6yACPGjoXo8ckxW46UCW8YcwI+gnS/noWngvY3Jt2pzm1lw/tPfM7KEKxqxBLdNrKl0XMc/WuxDX3ieVvnqT5SqKwmwarjJJEOqVE3pNo94db+Q=
Received: from CH5P222CA0012.NAMP222.PROD.OUTLOOK.COM (2603:10b6:610:1ee::7)
 by CH1PR12MB9573.namprd12.prod.outlook.com (2603:10b6:610:2ae::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Wed, 30 Dec
 2026 17:42:45 +0000
Received: from CH2PEPF000166BA.namprd04.prod.outlook.com
 (2603:10b6:610:1ee:cafe::32) by CH5P222CA0012.outlook.office365.com
 (2603:10b6:610:1ee::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Wed, 30
 Dec 2026 17:42:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH2PEPF000166BA.mail.protection.outlook.com (10.167.252.4) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 17:42:45 +0000
Received: from [10.236.176.235] (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 30 Dec
 2026 11:42:44 -0600
Message-ID: <1c518cf0-5d3d-4e51-bb93-531095321614@amd.com>
Date: Wed, 30 Dec 2026 11:42:31 -0600
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] cxl/core: Remove cxl_debugfs on cxl_core_init() error
 paths
To: Cong Nguyen <congnt264@gmail.com>, Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Cameron <jic23@kernel.org>, Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>, Vishal Verma
	<vishal.l.verma@intel.com>, Dan Williams <djbw@kernel.org>
CC: Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>,
	<linux-cxl@vger.kernel.org>, <linux-kernel@vger.kernel.org>
References: <20261229152119.1555907-1-congnt264@gmail.com>
Content-Language: en-US
From: "Cheatham, Benjamin" <benjamin.cheatham@amd.com>
In-Reply-To: <20261229152119.1555907-1-congnt264@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166BA:EE_|CH1PR12MB9573:EE_
X-MS-Office365-Filtering-Correlation-Id: 04c713a1-7663-48d2-0ff6-08df669c5004
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|7416014|261223233116899003|18002099003|22082099003|10067099003|261102123227099003|261022105027099003|261021121427099003|261009223027099003|261022075727099003|261028144727099003|261026140227099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	/zkavsclxBmZvTZo+SsKEBAGVyzySjw3cULt8/A15NuMABw9Fmu5csCFRiki2tjzrDEpql/BJxhnsWqxU9qpX8I+RvHIzU3Cz6rO5EksXCS1MKEfAGYZ+TSLbZYrkOmaD3g+kC5PMkJRs3cDzkBAgCf/X5d0tWMjLABUYjOe8iT72BNZDSrAP9vBBGN5ITjoJjyXWqFW7pB0E+Xe6gfLf9LM7Hx2AGntdm/l2axTBR8lK7SaOBy/xUpE9yVX918F9L+UODt9BDoqS466z+SFyX6bdXTUwP9n94rbCQwzptCBnqkdZxcFsrjzvBN+OryGyAZC3FLH800Usnwpuw7q69b2w182njjOAeM+VUXnzpvohHN0tjR1J5DHzFi7xVM05dR5Y7d1JM4OA2SZ//B2h78MHCse1x7gdK44x+eq5PeeSo5GuNONnaxc+K/PYupDQh+XLT+c84ZhfiKtrp+izN93ofhnc77RXp8dGZhzCJ2UIFEsU5Okna8YnjR9S4xkNdPD3Wv+prpo1ffVjazwKgpIk/oCnn7O5mIa/FBETioU3yRyovaeUFafI3VdchcHC4RMdvkf73azG+5NAWm2iZ9mgSm0LmWG0Xk0AVW4lCra2duKR0c1rBadWnljJGLPDW12HdBu9V6bCfpVyEsZi/I8fbQ7NKFQz3NpzWqZYeVJyY1L62VVrx1HEOAgjxAdqBw2XRzP0JMCCzJORd7azw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(7416014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261102123227099003)(261022105027099003)(261021121427099003)(261009223027099003)(261022075727099003)(261028144727099003)(261026140227099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	3m9n/CuGITJsgawN0tEm8eFBIEGL91Fkg0cggEfZSknsRh12pnD5JOug1aALK9lIM9oEeNwNbjoFH/dOsYdhS8yY2VoFHA/aX6HhxGKqltJMidgqRADJoWYdasU8y6JMrVIdfIFUiO0qpOL4G6KZlR292bvXymF21YgAOHWIeJc7zckv+aiBANStSzkBjRo0Wb4GvNoQNHoWFs3WaxRfAVY6Yjai/lqZL727viukyHuXIOCJj4MJj5AWVXRpVg+QrUD+nvS6unUqVhsM2PQi3C8PB4Rtsk4LETxU8rfQe1QQNC/LvctucfGv/gMsywlDGGp4X1IIxioeLHBPQlmJ77Xjr/IYXju0FX4Z1+9RnCYP/RVwn6+aHMoho8gYUgDTe6YIekPiAmqx1LEXGSA2xDCGQfJel6RnDBC9gUBbOT/O37DHNRFlhXjG+6fkppVs
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 17:42:45.2731
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 04c713a1-7663-48d2-0ff6-08df669c5004
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF000166BA.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PR12MB9573

On 12/29/2026 9:21 AM, Cong Nguyen wrote:
> cxl_core_init() creates the cxl_debugfs directory and its child entries
> before calling cxl_memdev_init(), alloc_ordered_workqueue(),
> bus_register(), and cxl_region_init(), but none of the error paths call
> debugfs_remove_recursive(cxl_debugfs).
> 
> Add an err_memdev label to remove cxl_debugfs on all failure paths after
> debugfs initialization, matching cxl_core_exit().
> 
> Fixes: 9b99ecf5a316 ("cxl/debug: Move debugfs init to cxl_core_init()")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>
> ---

This is taken care of in cxl_core_exit(). The lifetime of the debugfs entry
should match the module's, so that seems correct to me.

In any case, a failure in cxl_core_init() should result in a (somewhat) immediate
call to cxl_core_exit(), at which point the debugfs entry will be removed. Are
you seeing it stick around after a failure in cxl_core_init(), or was this
found by code inspection?

Thanks,
Ben
