Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796619303;
	b=lTAlAvsWrPrOhBk1/FwycG5SO8sodB2GqZpBjHGD0XofCWvvituzX5BkYkJdiPxGgklg
	 pVFpRGo0VPCliq66Qzv6nkPsYFngB9yEp/Y816oZBIdEzOIzeSPYD0IbI+Unqp+TW2qP1
	 Zu8OZej8XVRyAOK8uhUDD4irI5a6eAjlG6AMXCQule/m/QRRXfWzTlXO3G9TYeh6hQsVM
	 ad/BfvypjjXIhxS5eBs5iRNxDYMvz8kxNfaMoAkRVImAI6+HFQxCGx4IWGoIdCc3pzZIF
	 mAl4Dh47Y0zI3vQhKU7/yaC28NWx9CATkDU05wwNmWt8hhY5EDTq/Dwc7KP0ePdeNEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619303;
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
	bh=hLL/TnjxObDPV8f03cSYkaJM03C1uq18p1s067yXmGU=;
	b=XnwA4Y2i0HUDqtyfW7a2of/UmD+uTadiKHPepATcNTlc0E6WcxysOoVU7toDTk4C5c6F
	 gr8qgOonkUXzleQsgez3ucrGJdoH5XPlmfQ62mqZxRtEdJGduzrEsIhOLiCmPjDle8+Ur
	 SUAuDR0iOeBQ3W2NmC69IpoRVPcEeN+fGcAtJXrHohI1Oou+ZViXvMj9bOkli0XUTdffC
	 wswegYOhrV4FWuAwhzzrx2+wrgrx0GNJWiXthuqIM9n/sNNUBgIbjuYSjWAQDbNv68ybz
	 Qp4JAKBwfq0xCXllXptuo467KmTfiiXXuOEtypVf7R/wPwdkbTWSjzxWv3Y6PqfsBlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Bc501h5n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.49
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012049.outbound.protection.outlook.com [40.93.195.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A66A606A31D;
	Mon,  7 Dec 2026 04:55:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A66A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Bc501h5n
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yASiAuNDABA+qhpAK+K36MP+7NIbf52CDRpi955HtEPwzyil8fr2bU+RoTT4bMzbdSgj2kAfwAMbDdAvD20vKHxQoMHnYx9DK44ieVRwOtKgUCdMNKy2mnOtYJUuWY3+dZlJb/MH/3awq58+y9ZbIxfsEdR0VKs26kHL0kP7Vbrdqqvtp+6hf5K76SWuXJET0Z1rcbEqeF/6QdWPSBCgY3cN9bw9sGBQterPT9f7AdYp6b2tB/RrKhXZ/qYPA6XIrR8mOkVO54JzLjuXOjlZ2g/yrZmCLXxBUiiwg3obnURS0rAckOKKrCT6P3JBXEKCHtEoHFpyEgtMKiiH4X/tsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hLL/TnjxObDPV8f03cSYkaJM03C1uq18p1s067yXmGU=;
 b=U4rrImD0MZnSCW2ZubVnAhD7UupFW0OTiivEdd4pp8WJEbQfsTY9Z+k+lUnDxy2n5j3OlSOGKjXLU8DLky0Ob5axi3wUuL4jhQG8JXGOKWgJY8AktCvwrWC04gvMSDHC0c1ZNCYAQ5puOpXIYTssVcxrteRO6c9BUktOuueSBf8y7XQr43shboCm2gz6uggh/aIJDHAuPL0SLlxYVirUQslovWDoogpHi/iSltKWkzt7XBSnhaf6cJL36ziSTXHoHjzOB97RnmBAmkplPJ8Sz3gLRNSFrE8SHwj7mMlU9Wg8RTwKw5FR5jCbmbVu9oRo4G50dyjlZN2OGITRatRltQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hLL/TnjxObDPV8f03cSYkaJM03C1uq18p1s067yXmGU=;
 b=Bc501h5nMW+J7MinzbgGoS71zLlsGMwGkt4jGDQkmaIKd3v/b6MZPfMJC5nvkhkM+gnZ9RCDqhwVMLGxEyK5cG9kMwIadKYV3uVXKyrS90JiziWt6W1HVvNiLQim5MlgV3CuyZPaXSmDH9HsGDEz0joYYKGF+MfqZA5uw5F+vbDgyF+c6l7Z2goc2ZN6Q8UvSyjJfKMi96kCTRtvv/dtWou2nUgBITlvIVJubnbet9z5XAIFNAKjhPFXM5tvSuVQmpom0Ji01/FzxuLecDiMhxQwx/9HllHNKDw4SADEMDMsgSsqBwnkAaWRTfLepis0lP1SCzQE2ubnsZiD6yFE+Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by CH3PR12MB363094.namprd12.prod.outlook.com
 (2603:10b6:610:360::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 04:54:59 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 04:54:59 +0000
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
Subject: [PATCH v10 4/4] cxl/memdev: Don't overwrite the error from an earlier partition poison query
Date: Mon,  7 Dec 2026 12:54:20 +0800
Message-ID: <20261207045420.24585-5-icheng@nvidia.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261207045420.24585-1-icheng@nvidia.com>
References: <20261207045420.24585-1-icheng@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0054.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c6::23)
 To LV2PR12MB903269.namprd12.prod.outlook.com (2603:10b6:408:40f::22)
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
X-MS-Office365-Filtering-Correlation-Id: 8dd3f1f1-beeb-4401-1814-08df541e3ef9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|11063799006|261009223027099003|261021121427099003|261021123027099003|22082099003|18002099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	poyeEG/KGn/uf+kNrLelLTBkSig4P4o8Tu3e3a8tXwXJ1XdFpeY7QoQM80AaEB80Y07wnKMK+bsA2QUjbK/PL+H/Fk5miZilQ8V8GesQ2/sZ75XCgMBNKbld14GHbl+DKLJyWZeADyz3ns517hFZ16XwqcKpeCwx1vhDNmRvj+RgiI7/pIotLGrZhzarRWOcWi0CtwJbKCS6TwVwBHGkY9W7ZqJbHmkn69dGmLzAVA0WwQLbjMxiqg6XqOQiIAe2lE2gsuR8ybhvOXVU2lE9Z10/yQHSD32d5EUK6lfuvXO+yaXv/7KGLeED6WhKXPVJufu/jlqPN/mFLd+Zdk8hhCurjyO/GAzEyVxZ9rxXn2/CxZ2IbwCsN3E7lA4eiUaWcIbSMir3ubcpqyw1OLVgJDeiy5vCBMlhLcCTTjYe/MDJgfI9TvFCcXJdkHZtx7T5sFrTVFkAyUq0PbH7zJzjL+FGwycq6FvDJQnJ+EmrCqn3rlRQlaz6LGWdEZkeocIP0fA80piWogFeMUzDWNnFMfw9Nqk/1f+2zhqitiLLoae9NDPZUEh81lfHu1irxmkGyb+oMSvP6NByvFVSmZyyi4yHEBWouIDEDLriUvayHXDngJn7mZyXEFy12aKNsB08wQhjUkaphqLzohafalzZGIt2rI9ZjnzpidW1K+x0f8w=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(11063799006)(261009223027099003)(261021121427099003)(261021123027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?758frxZIGRldnyKcGyE772ZaUspRED8rMtPUNtz4FePIMC2VvSMc3H4KjJMc?=
 =?us-ascii?Q?LQAqmGE92G/aWS2RdPU7ceoMnrxjHXV5JdjTZfDIsp9WlbuOJ0xOLMR0Fioa?=
 =?us-ascii?Q?v8XB0i/M4NJJTUrMjFmEwzQdYIH9WFM7eH34D8GjPivy5TzZmEPcDohfCHNH?=
 =?us-ascii?Q?x0WLV/LMwrxmSqo1t2EgJKLWsSBRZK6+5IqAyyfQL4Uvya4ccfrjis5u705s?=
 =?us-ascii?Q?SV1lb9BrzIBqVsIemVodbKwqN3F6kK2TzcYkDwJmiN2zIU24cRD7UqB3uGSD?=
 =?us-ascii?Q?DL+stPlovajHcZ802l9K31bmlQQFia9S67X+SrRlJpTj1F4pciXMvCzCEuZr?=
 =?us-ascii?Q?0lTZ66EcTTUm6zTe9pkUz9CGeiFkWypM0qIO+8jAjnTLqBLbhLcxZmSxLWPV?=
 =?us-ascii?Q?NlJ7kjlL2mX+hqeLAhEG3zGQ/JhVSW212wSPExzGRKvODdModzqvjm5oJ0+U?=
 =?us-ascii?Q?sxIG5qU9jar6vNXwM2sfefhPGHHPYoh/JqSUZ+9hSzX2krlgAxlmxKmzLooz?=
 =?us-ascii?Q?/5q61rvbFivtK2Qupar48gU66uFrcoSNnpv5Rtv65Q46s3PypL2EtvsjHNC1?=
 =?us-ascii?Q?FYtdSOQBj0WSC3yKP5ayuT5wR27iDotusT2pqLUZ19cu9qLBg0Rchgv3lGw7?=
 =?us-ascii?Q?/vgXEJvjKjCjRtGuzZ3sZ2wk231fZ/66H9sFIRVJpn7BLbfcbR3D2CFC2ZKB?=
 =?us-ascii?Q?LgGkimObWcjWrj3IW6z/wEHNQEwi3nD4aXhJmbCyBQOOOI3ekd6aPZRzgVER?=
 =?us-ascii?Q?gr0RSvO1muUK+9wHz9tenI4cc/Z1uIlWCFdvlvM/8qh6JwNkmTQ9c/ITr3m+?=
 =?us-ascii?Q?j57Fa/5dQQubqcaEVmh0RwTzRdkvq3F1x6/QKcB4x7N11jBGk8yYM1Qp17qs?=
 =?us-ascii?Q?4ysoDmFDf88AJvIK1sO/LT0/0HQPxknBgcGB9v1MOSa7a7n1NCcsCxpQVHk5?=
 =?us-ascii?Q?5JSvsH2Xo0dwtMOIBTb58o00CdjiXS42UizIGell3TDCU1+jHXOO8rekjiAM?=
 =?us-ascii?Q?isOrmS3Gsmy2qqUAbuhaqS7i5Y9gHEXfu6/LQaPjbaUHHVpN09m9pj5raQOh?=
 =?us-ascii?Q?oZmDu9fAWQaO3Dl4jrTxAAX9m4ieDV4O3IyboXahLuXGSw6PngFYYzkctFpU?=
 =?us-ascii?Q?yMw0XucIf4zfCIv+vZF8rA3mkag20JBSEP2/6KKuktJOTk19u3BlX6DeLV3U?=
 =?us-ascii?Q?iag5iSIk3/RQI+UcXMQAEk9+sCRkQZF0oxBNIeh6NUdExx+19hbQykEvLbBz?=
 =?us-ascii?Q?pdCOssfr7Vm4KoXFATOgnnnm2y64u+vCGQeo1A5CJaYBZ9AMAmkBQHfls3aM?=
 =?us-ascii?Q?5vIYbWNxgtZwdj3cWpsmYbWdatOPSkqD1i+cFWuXGiPrGIpt60QJyyiQuxSF?=
 =?us-ascii?Q?3730JSWzc3pAMIXDSMBNnunDSrbgTv14nmmdhiDEEnLW4IwJqOWCrfWE/34T?=
 =?us-ascii?Q?cQEz4fD1qD0WPMhW6uFSOPatSPe7zltj93yjYZisA4j0elp4gOAP5C3Cop+0?=
 =?us-ascii?Q?yCWB1LtTuCRuQuoSZRUL5d3YCPSg4sJANuzOBEhm+QFvBD0ABZkkgjtNQFwH?=
 =?us-ascii?Q?9UL1YwpFAaWe13bGTO4UJK3W8iy0/Qv8wM7oQHeU4sgS/C0rI21dw+CvwhgK?=
 =?us-ascii?Q?Q2r75xP3udP0qDRhIO46d+TmiyTXRylDNcby14xAHDgkrUrjlI74EmIs+XE3?=
 =?us-ascii?Q?LQ1JL09DXoeQhb3SddSTHs1oRsz9GPD0Ime+97QQLhjMvILxV8YVdloSKx0n?=
 =?us-ascii?Q?fAlsRxHfGA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8dd3f1f1-beeb-4401-1814-08df541e3ef9
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 04:54:59.4926
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sxt+3LbEttGaeXm8ZS3hlbHv9gMFC6TOO0YOGGEdqUdkhNLHrHznhqI3JL99zE6qiqZH7BtSC4OfKd662EQvzQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB363094

cxl_get_poison_by_memdev() queries Get Poison List per partition but
never checks the result inside the loop, so a later partition's success
overwrites an earlier partition's failure and the whole scan reports
success while that partition's poison went unlisted. Before the loop
conversion the PMEM query returned early on error. Stop the loop on any
error not already tolerated as a RAM -EFAULT.

Introduce poison_efault_forgiven() in core.h and use it in the memdev
and region poison paths to keep the RAM -EFAULT exception in one place.

Fixes: be5cbd084027 ("cxl: Kill enum cxl_decoder_mode")
Reviewed-by: Dave Jiang <dave.jiang@intel.com>
Reviewed-by: Alison Schofield <alison.schofield@intel.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Reviewed-by: Davidlohr Bueso <dave@stgolabs.net>
Signed-off-by: Richard Cheng <icheng@nvidia.com>
---
Changelog:

v8 -> v9:
- Rebase onto v7.3
- Introduce poison_efault_forgiven() in core.h as suggested by
  Davidlohr Bueso.
---
 drivers/cxl/core/core.h   |  9 +++++++++
 drivers/cxl/core/memdev.c |  8 +++-----
 drivers/cxl/core/region.c | 10 ----------
 3 files changed, 12 insertions(+), 15 deletions(-)

diff --git a/drivers/cxl/core/core.h b/drivers/cxl/core/core.h
index 79918fde1575..79c64e33e353 100644
--- a/drivers/cxl/core/core.h
+++ b/drivers/cxl/core/core.h
@@ -153,6 +153,15 @@ enum poison_cmd_enabled_bits;
 bool cxl_memdev_has_poison_cmd(struct cxl_memdev *cxlmd,
 			       enum poison_cmd_enabled_bits cmd);
 
+/*
+ * Volatile poison-list support is optional. A device may return Invalid
+ * Physical Address for a RAM poison query, which maps to -EFAULT.
+ */
+static inline bool poison_efault_forgiven(int rc, enum cxl_partition_mode mode)
+{
+	return rc == -EFAULT && mode == CXL_PARTMODE_RAM;
+}
+
 long cxl_pci_get_latency(struct pci_dev *pdev);
 int cxl_pci_get_bandwidth(struct pci_dev *pdev, struct access_coordinate *c);
 int cxl_port_get_switch_dport_bandwidth(struct cxl_port *port,
diff --git a/drivers/cxl/core/memdev.c b/drivers/cxl/core/memdev.c
index 787988e92965..2b103ef1770b 100644
--- a/drivers/cxl/core/memdev.c
+++ b/drivers/cxl/core/memdev.c
@@ -217,12 +217,10 @@ static int cxl_get_poison_by_memdev(struct cxl_memdev *cxlmd)
 		offset = res->start;
 		length = resource_size(res);
 		rc = cxl_mem_get_poison(cxlmd, offset, length, NULL);
-		/*
-		 * Invalid Physical Address is not an error for
-		 * volatile addresses. Device support is optional.
-		 */
-		if (rc == -EFAULT && cxlds->part[i].mode == CXL_PARTMODE_RAM)
+		if (poison_efault_forgiven(rc, cxlds->part[i].mode))
 			rc = 0;
+		if (rc)
+			break;
 	}
 	return rc;
 }
diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
index 1899c866d92f..55af8639130d 100644
--- a/drivers/cxl/core/region.c
+++ b/drivers/cxl/core/region.c
@@ -2922,16 +2922,6 @@ struct cxl_poison_context {
 	u64 offset;
 };
 
-/*
- * A device may answer a Get Poison List request with "physical address
- * specified is invalid" (-EFAULT). That answer is tolerated for a RAM
- * partition and the poison walk continues.
- */
-static inline bool poison_efault_forgiven(int rc, enum cxl_partition_mode mode)
-{
-	return rc == -EFAULT && mode == CXL_PARTMODE_RAM;
-}
-
 static int cxl_get_poison_unmapped(struct cxl_memdev *cxlmd,
 				   struct cxl_poison_context *ctx)
 {
-- 
2.43.0

