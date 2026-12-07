Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796619286;
	b=IMQ6gpWR9zPZEdds8FqemVb85p9HcrCyxEhUT26vdfMMV26QQvQLvzmekeyUkJvBJer5
	 lqYMtTxFuo81Q9ZqwXmy53PET9U0e/GWp3Ob+AkQffbdiaJFo+yZ9ZsGQ3MM2YKcqMoia
	 i5Py2X4fB2OVFXr3dwGbtZ/7WrpuYbJ0dvqbJuaV7+7AFZ3zbtcHODEXmlujRBsLlNfqN
	 ZL5KSZPKKN0wif82K3dA0F91Y5NxbwJ8dZzoU10fP2i5cVhmfH72gRH1UFPvGC48YGz1e
	 svqJdgxTANpkfMVwlWbGyjpujYpC4LcGC6aTtWhx3C48Jl266D/6cN8vN47Y38nm3FA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619286;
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
	bh=ICtzU/NhNUcPEOWD9c1cAiHYYO6hx7k/HpXcBgJvkvY=;
	b=s2JtJhmrwPHnSqMdDUXk7mUeolWsQr8hHE9IyHMReVGz6t2eECkD2omsdp19xX0LZRkw
	 j++8GFBy0wBqouznd8qr1lA26BtW/q/SnpQykJL6Ld8RANdeOD6aFgWOZKJYLHR5RFutZ
	 geHWM2ZnoNBhu0hxLJqkXxLdkNbxVG4xWqr/DGQgiXuhaClXJRVLszLXS8Zo88rz33yyy
	 HF10/ufGbFgtx1Zh1oTwk/zQqr4R8DvsRzS4HUjhYy21inEsIsLFXCkrjDPaE1ZmZ8dOn
	 SNAi4nM6sYwOJB+RUVdZcAyTAyuCNQGEwCb8dJkYKxpLvvcFp0wvsJPBtMaHpGGfn2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="crNb/x+N";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.26
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012026.outbound.protection.outlook.com [40.93.195.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CF55606A333;
	Mon,  7 Dec 2026 04:54:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CF55606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=crNb/x+N
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bem3TzwdrAPHoJmSIdujmluUni3TPVZRRJvzkS9nRZBkoB0oBF+W4r61gtYIPP6NN7wBSZm8PEGl0jJ2VPkVxciOrkfNi54lM0OdrzAabTYCV/MPVL5dk1PAlfVFuJ7zWYzuvB1DcS/L0jb84ppKGviXxZNOctVOqXec2tShhRzz9CJmz0teTtOoEvDSqLINkhNGiWPYandHO0W4kECQh9K7xGTp19Lj++IzJAWsW8Q7U+AStPgssrX0BBPuCLWt4OxTrWMQljzfOq8dF6zVzO5a3xIewjOdg8FI2C+t8bqddjiyPgQcBhUKwmXf10uaOdDAoSwIw5TnMlS5k5LtJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ICtzU/NhNUcPEOWD9c1cAiHYYO6hx7k/HpXcBgJvkvY=;
 b=ujJ2QHI1c7MvSm9FhTRxu05V8vtpmL86mu4kNnlXJdoVTzULYrLzD08KxuZqVSIA1OGMa8smU16Sx/NyyJAefIjsMV66CSFKfBXGoQQyKy40PPAIktg6vWAFu4O5df85GFTrnSlHJyE+xdPvrZJTZiNCTZ5dhUHGltGDMMETcGmZn57UbuxRdJ2KGOOpAF1gSxznsa2NEuCy7rlgbbel0VQu0RAygTcjk221OsWxjm/3Wz6WsYlYtaC6kBPFyomEvSFAEjX48C4XFlcznOYinIGIf6XI+29M0aBHGG7fPQRGNEDG074ormE0KytColk6tyoXkZLqn+fmJG1+iDaGXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ICtzU/NhNUcPEOWD9c1cAiHYYO6hx7k/HpXcBgJvkvY=;
 b=crNb/x+NlHoInjIgDfWR3u3uIJQGoVAcM9QqhbFw7xmgp4l5uYk8auUL3WSc1jHRHvVw0EKfAdSOe1ht6gr2efBBT1nL32x7yhu8KjWJxqps2LR2OOo+1VicbuHg9jvsSO4FayTUaNDT+FZ9BNsp/70kgIQeXwWPNce958l0SAOfBmO7gGbtESN0tksA5c5TIW59rTT2238DpojYsJ4O+RQ9WKqoAmVXTDmfS9JrM9bzDc8ixACBM8twE+UO+nuONWdDexDhdaUkTJzPQn3wHarikuT3nMixMA1aKj7axRRfptWJRlgFGNbMbJ02h5EzZTFIdjRf/wygHrPH0hYd1Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by CH3PR12MB363094.namprd12.prod.outlook.com
 (2603:10b6:610:360::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 04:54:43 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 04:54:43 +0000
From: Richard Cheng <icheng@nvidia.com>
To: dave@stgolabs.net,
	jic23@kernel.org,
	dave.jiang@intel.com,
	alison.schofield@intel.com,
	vishal.l.verma@intel.com
Cc: iweiny@kernel.org,
	ming.li@zohomail.com,
	icheng@nvidia.com,
	linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kaihengf@nvidia.com,
	kobak@nvidia.com,
	newtonl@nvidia.com,
	kristinc@nvidia.com,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: [PATCH v10 2/4] cxl/region: Don't leak tolerated RAM -EFAULT from unmapped poison scan
Date: Mon,  7 Dec 2026 12:54:18 +0800
Message-ID: <20261207045420.24585-3-icheng@nvidia.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261207045420.24585-1-icheng@nvidia.com>
References: <20261207045420.24585-1-icheng@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR02CA0154.apcprd02.prod.outlook.com
 (2603:1096:4:c9::13) To LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22)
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
X-MS-TrafficTypeDiagnostic: LV2PR12MB903269:EE_|CH3PR12MB363094:EE_
X-MS-Office365-Filtering-Correlation-Id: 3bd57930-1668-4ec0-25e3-08df541e3548
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|11063799006|6133799003|261009223027099003|261021121427099003|261021123027099003|22082099003|18002099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Lw2uWvimYK/NNw4nkdztejLNnP2J1ydPfCMzGe3CKTzDleDb4ZShkPBhhP9gHpPAfOPMfxry8XAwlvBd76SypmFtKJK3CNvl/5FNRzAGBJgWrUSELblvPYkLjLbQoSl7r0Y576KEumQtThatjDipKLpHKAq877F+488FHp6+sS6HT7gMAa01/HEpXfThuIF5bfG2kAzm/QrtJnwQPwdzE3EA0aqK50O9H/vPE21gUn7etiOCy2NR8ies5Jj5+D7SScLTaDKySiDMUKL9F6OQTir/qL6xN8P4jrFqzhayhzPLJR8Mir7yXvBRiZhXw1os0C3ffAv84KS1EdfGXW395N0TXslChA5kGdfVuwpo3dSa+t8chmLeviXNrcPXw29qtT9EjkX0hexS+uHSVxTmdx4v9MpYQUIc4TjDS6a+C9QgvB+r5bWxqlEj7YPP5f0tXAtLn5Ca1adYtIk8OemFRot6bW8FFD1RKandlAaVjH6wmXRQpnJ2rq8eEKMxoODqUjOG+xDy9J7wd+SRJyVOqZXAxO0bn05d9bstiHfo4BfxvBnlGmOqb4au/tzRdgmNWyxU9LGAfs2lKv6bF29h51rx5Jw7zRkNxj6JeXXic3ju6H57F7aDINTEBEQttRXcNlp9XjIzzsEBwS06wvNa6nExzT0AGsvZkOVifdePT54=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(11063799006)(6133799003)(261009223027099003)(261021121427099003)(261021123027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?R2dmI+/gJDe9+JP8lTaUNhJwxQMY6V7dKKVNlCWjA4O1Rqpc6If9qyMS5lgV?=
 =?us-ascii?Q?Jc96XhjuzX3sOqkmJm6nIrveXu9ITqfHmM/Cez6OMUn193Ts4/FnZ2Po+C0i?=
 =?us-ascii?Q?Z6F/gQd7vo5XsDG5gVYmeiWpw6LRRpz3fSqdIFnTZyjdLYapv4FHiFOZt+cs?=
 =?us-ascii?Q?cffZU/+hDsH7s4Rqm1eysPy+pXAqPeU5lP/gEHIy9PuafMwzF7UPLdCjQZy2?=
 =?us-ascii?Q?qldF7YGLYUoALh3HSM53R2eEzXJk0ps1K9Rd+16LbPXURV1uNd35Ol9lSXL2?=
 =?us-ascii?Q?DwJuT3+sCA1Is8y5Gsmi9nOOGDZ2M9AHI+mcSedY2U3+FlRE4RjKzSckvUG/?=
 =?us-ascii?Q?7+KN3mqY7w8dqNxdyw65PNqm53wFPqYA6ZaYe9vxWQ/Vig2MonViULTfQdUd?=
 =?us-ascii?Q?6GfJBlnIFyzmcn0fcLKUg0crIXvxbmUVgFF6a36/6Y2a3y7WOGYj9jvukxF9?=
 =?us-ascii?Q?NBvIe7AAfd/2Pad4hcM5xHFN5PycoIjWRXm5GkvmfFP2n0BMoOdHy4da/mbZ?=
 =?us-ascii?Q?tODhK5wLa3aOA4+4feUiO+IOgNmIcySHnwvNy3A59CnIMIWg85RNqepvHlul?=
 =?us-ascii?Q?kDb732o6+oujovsuAcdjicuTFYdmJu17HmtZInvusaECSozOye93Vuyi4DDQ?=
 =?us-ascii?Q?G0NClvKbhrlWJsHrU8xiAuzpDcBIxrod0XMWXIh91+9pqSQPpYjCYT2tIZEr?=
 =?us-ascii?Q?fsreB07HjjvZByy9MD7hS04jAEfGyeUwd0s4aFGD9uEHm17PAL/imbIXotOt?=
 =?us-ascii?Q?BHFw++DRa/p/5BfbqJAa2aRqDwurgxsSzQ3vDr68QrXSaN4IAINkyGofI0Ea?=
 =?us-ascii?Q?auj+7cIWR6yM1DpNtRon+q4wIyksFUuutpFE9I7gvuKLbCzWHQ3Fgvg9HUYc?=
 =?us-ascii?Q?SS+qS2VsLgvxqIk0KXKMrmVTtWarAyUV1QCpJkv2LDBZ2v5OC4o6iOQn/Rtl?=
 =?us-ascii?Q?rkaY36kj5BQdQ0XcHeMNmgZr8wvQgPaZobsBgxi1Xq0L1MRLEa5a50L8VRbO?=
 =?us-ascii?Q?rc4+U8tAXqzjUagSZYcxJyeBAne9GGwBKjYb0axmhI6F3FA6RFjgQsbTC1A8?=
 =?us-ascii?Q?5oP63R+EIBpMhJ1ahT9A765Tyri9FoenOiFEKA2Mvk5G+sPmfI+sYaxdGDNv?=
 =?us-ascii?Q?Y6DxIYkynZPWCWRX872yh7IYF5xHjdGexMQ39IHlkNb6PXeKRtmsicAUvUbu?=
 =?us-ascii?Q?i8HejWFX1SgyVTR+YXUDCrQcGdIusa1yxZgScn61OAqVnB0THqMLSZJR9Ujy?=
 =?us-ascii?Q?K7B7aZqk4b2k/+0gzPq6EK+gtMmqAGNDNG5o27J8sFI8dGUyr0Ni7gToWVB/?=
 =?us-ascii?Q?eYAujx5dn8xP7sdFB1SS2dx6SDIsWg/8/umBYhqsqdVUCxm2MOYTFCxtaHoE?=
 =?us-ascii?Q?H4jqWqhNzPT8LJouOvXqmqtCNNtHb2emfdhZIErmEdhgfDXXbRSou5FJ5TlS?=
 =?us-ascii?Q?SeRzQ77SsSkvi8yOTGbaLeEr8Zvhn3/l4ke+343c5XxUkLuWgwINgzOkc5G4?=
 =?us-ascii?Q?AZBxO7gjJcw2RC1VERRJ7ZqGLWCXDe63ciBjvPieSS4C5oDxOnxsoUnGatiJ?=
 =?us-ascii?Q?WmuNrS3u82l5q/xGDDGvXIY/TfTciqnO57fl1DuaeyDa9+8vxampuACwpyGS?=
 =?us-ascii?Q?3L1ZGPKlitTe4PXYO2suOBFa1ZWTt2m51MKzFAIyc1MKCBkXqqAfxUoO//uU?=
 =?us-ascii?Q?uBr/zifdkWhrj8jS3d37t5e9Ruuo5LdmC2iIBHFIVv1H+djdE4xd8/uMXALm?=
 =?us-ascii?Q?pUjCGPV3MA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3bd57930-1668-4ec0-25e3-08df541e3548
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 04:54:43.2321
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aVlJCtpXGa2tn55EIZxOk+2QjOK8RojN7Ktx/6wUINMfOdJ5tS50121IsPy6Cy/OrZvCI6vJ6PZne1z518ZVAA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB363094

CXL 3.0 section 8.2.9.8.4.1 requires Get Poison List to return Invalid
Physical Address for a volatile range when the device does not support
volatile poison lists.

For example, consider a memdev with a single RAM partition and a
committed decoder covering only part of it:

  RAM partition: [ committed decoder ][ unmapped tail ]

On a device without volatile poison-list support, querying this tail
returns Invalid Physical Address, which cxl_internal_send_cmd() maps
to -EFAULT. The driver tolerates this response for RAM because volatile
poison-list support is optional.

When cxl_get_poison_unmapped() was converted to iterate over partitions,
the RAM-specific error handling became a continue without clearing rc.
If no subsequent query overwrites rc, the function returns the tolerated
-EFAULT and incorrectly reports the enumeration as failed.

Clear rc before continuing, restoring the previous handling of this
expected response for RAM partitions.

Fixes: be5cbd0840275 ("cxl: Kill enum cxl_decoder_mode")
Reviewed-by: Dave Jiang <dave.jiang@intel.com>
Reviewed-by: Alison Schofield <alison.schofield@intel.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Reviewed-by: Davidlohr Bueso <dave@stgolabs.net>
Signed-off-by: Richard Cheng <icheng@nvidia.com>
---
 drivers/cxl/core/region.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
index 03ccf66801b2..df663f925967 100644
--- a/drivers/cxl/core/region.c
+++ b/drivers/cxl/core/region.c
@@ -2960,8 +2960,10 @@ static int cxl_get_poison_unmapped(struct cxl_memdev *cxlmd,
 		if (!length)
 			continue;
 		rc = cxl_mem_get_poison(cxlmd, offset, length, NULL);
-		if (poison_efault_forgiven(rc, cxlds->part[i].mode))
+		if (poison_efault_forgiven(rc, cxlds->part[i].mode)) {
+			rc = 0;
 			continue;
+		}
 		if (rc)
 			break;
 	}
-- 
2.43.0

