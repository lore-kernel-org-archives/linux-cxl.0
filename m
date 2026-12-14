Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797247732;
	b=zvp+6Sun+wxvVugbIoVEJon3zwAaVB4fqdukoBD0p1himp6/Ox3fTJHCZ3kXBn0HPdep
	 kkMX53qf1aKMRSeqWOysN0/RAnz6gwA5rVjZxQq3dejCgBEoXhr079JG1GD1x5qch3EbD
	 2iUTFFrx1pt+YpZCgETikWq7Q8wJdlC4kK8n2c/T2Z9CuhD4s2E+NMbfqF5Xp9GcQNlKt
	 NuNpKSPz7v306IdU12FtXOqDlSUAgni73c8drU9emxoypUHtH1+/orvdc+i12vMGJnUX9
	 M4KBD7MD6QM46dRgFp57d7e/4n3N8LHWzi/BKqKivmiVrYIGV2ZpP+2KW/sAXyrr9Yw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247732;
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
	bh=Nez/gJMxJu3+7aUvSfN4GitKsKIzxylouxLIvsGegYs=;
	b=f5I/GLO9b+ON3tiliTPX/TZbR5DZkoON8VN/hwAfwml/vviEoezLpmvt5jIHpRdQQLrP
	 XW4egUMvfD6yW/ZmkrenMVArxORoMlj1z0tcYRGsm83nerBs9VrG3Uz+zqylJnF7r8lnL
	 4Ki//YHm9RF/NYck1lm7S+iEG5Na+0RHRFPX3aYw+9nYECjArNpbTckhCn0mtWKsWml/p
	 9dKgcWKPy02e7M2lOS5axBsTv0eVmadbl1alaJimblI72cE1nFBVnNUHauIv2XTqrz0EM
	 Uwddf3mAjS6gymcS7g2jEZqh8QBLoC78LiDMAmciuEhjpfTm3bmXko7X2NTq2UzSNeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=s20ChehZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.16
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011016.outbound.protection.outlook.com [52.101.57.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC0C9606A688;
	Mon, 14 Dec 2026 11:28:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC0C9606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=s20ChehZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SG0CZ+7uPul8S7qwPqDqAyG1+7t6CmEGi5KkSRMN/CyhJloAMQ5DtLN3LjvEav/9DHGPCx2tk/3YxuCB6+pcgNIQaiMSdeAR69/iYtVNhQNFugDcQmljHRc7fIeW7bXfYjNRjxhvFyOgEB+yftKg0FtlF6+7lbAcMedBI082LihugkqJVNV1LtxHTpqR+p83qq/XeAeKn9uj6ccp3rr6OOV153ptUJltCps7b4Ol2OX0FTIpOGBCtDNpI7atuTiNE+w7RCyWNEJgxoNAQPKgI13TyqcSniq8wOtSOUBcQDr1NQZHk+VG3U9b/YVtdWd2/yG25D6R7puvtlOZc4tBGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Nez/gJMxJu3+7aUvSfN4GitKsKIzxylouxLIvsGegYs=;
 b=RQIO+fpYBCLufj0MWfdi+UZnxLa6kYOz+PN6lEGYfqmib2JcYnWpwIMpydMo6W/VCzJz+S4r5+3fuN88CxXGWjP+F4TB8yGkCtr3zKa+xgfVFdz/aQ51W6bVcJ+nxAj3tHX2pqqRA3rOV8Th2PyfwweEDvi1kgS906noBhyjkebsw69lZkX8T51nm42sJvai29HVxLcS5gU39M3+3vPdaj1WgVzTA/K2u3a0a0cvhYGk575swn+YN5ZUQPGbaAR4HlqOlDNBIccBE4q5xUh9P/fkdyB2t4CXzfmUxH3c/XBtyMYbBo8i3/G/wP1HWL2NK5dcGbOjwj5WOy/w0kLWEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Nez/gJMxJu3+7aUvSfN4GitKsKIzxylouxLIvsGegYs=;
 b=s20ChehZTSMkLYLDxU//B4bQDP4e1vg2/Tzko7vT75wXhTY1j4YlFcf3C/kOAZ6WzSx4EB2ChLoKXfrlWNo2zZlkuXqkdfY6ZEnyPwyfdvAfM92IGXXUqqifulO0Um8QdPfsgpGg4dytH7K5pYC/0HN5Uc3WMi6u1pdo4SzgI9ycpX7pwV2zfVZD1MgB16oePiGXXXnBNDHeBe9CD+/DgNwigEWpgpJPIINsagbom+tj9XREoZWsAtlOOuDAFdqOPbV7eo/ZIpGo9jSYjb2gsmBz7ugGSH8fg9oehndi/30I39ggnDX0E2MC/j3TfShcWuqlnR6MEGfKDhlV91CQPQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by PH8PR12MB6914.namprd12.prod.outlook.com
 (2603:10b6:510:1cb::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 11:28:43 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 11:28:43 +0000
From: Richard Cheng <icheng@nvidia.com>
To: dave@stgolabs.net,
	jic23@kernel.org,
	dave.jiang@intel.com,
	alison.schofield@intel.com,
	vishal.l.verma@intel.com
Cc: iweiny@kernel.org,
	ming.li@zohomail.com,
	icheng@nvidia.com,
	benjamin.cheatham@amd.com,
	alucerop@amd.com,
	linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] tools/testing/cxl: Fix range underflow in mock Get Poison List
Date: Mon, 14 Dec 2026 19:28:19 +0800
Message-ID: <20261214112821.69721-3-icheng@nvidia.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214112821.69721-1-icheng@nvidia.com>
References: <20261214112821.69721-1-icheng@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR02CA0011.apcprd02.prod.outlook.com
 (2603:1096:4:295::18) To LV2PR12MB903269.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV2PR12MB903269:EE_|PH8PR12MB6914:EE_
X-MS-Office365-Filtering-Correlation-Id: 116c9023-e12b-40cb-3638-08df59d568eb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|11063799006|6133799003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|18002099003|22082099003|56012099006|261009223027099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	9rVJrx+m7t0KHN5A0UC0COV6lxYhzCO1om3KyP27BuR17TyJfE7SjK6nk38oXDfoPjnOsEWbGBvXUxoeFyXRjhODZgiIoz4G+GtHHvozV9mOb9f0DT7jYVJ/q9HN1dikWwWQ68kh050n09V3SiYltBOs7ePmPmDP3iFoILXUrWyhFnSLjB6PFz7uCuBFLy5DkxLq9rBW6B97iAsGHmifW+qcqO3sVWYLpihiTFdx6bn6pTafvtzeEAV12JVDCpNqVyJh/W4Y73lnAzwbzECA6voDQoOiEtDrZuOFkZQP27quvmFNt2X9MWr4kVjKwoH5c7iINE3xkoRaO9mdY9wuuxrvMOxwBoITFkgVGm/bwayl2iwFLFJUI99FlreeLO/Qwzh2KQF6UHoU1zmtIcUebzmKb9aUpr8Dv4AOMqdDmBZC3P4wnjmECxQRy30caLVggS5LGEHdJieWzYkPIWtwnoXLaTwBD9aor0UNdMVx1sM0g6kNfgI0b15cxnLiT+Hd1CGkGYXRobtWy0HaDQV7u5wNOinP+JZEYhWMxRvBKLpNtSGi97jCbSziHORjHAi8ObNKq7YunV943ydTxh7Fa7O7Ac6AHvXnzUgvcIzpXizF1flhreng/6PTBf6KWfnJXU01tV/cYHVLcB9aMpMuXMrHrhXsESmLeuslR1grNDs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(6133799003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(18002099003)(22082099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?RPCHexMEueFWLOD32gJWrYpxE/kaBvAVud1JvUwLWWlDYEeuAvBWMzDE9pPa?=
 =?us-ascii?Q?Nt3/x2R4C3wXh945Qx1vKoyqC+b/AuweoNUIY+k9BkxvaqfQQZTsMMXQ9T7Z?=
 =?us-ascii?Q?QysG7VOR76BCaky+Rbub9brpzzdyMrP0Za+G9ZKokdMgPZA9Z/JSzKMCDaAG?=
 =?us-ascii?Q?R989YV8gMqnH86huQatcUfSzH3mxxRZT40YmA8OnTX2ugADWnmk5wT/NKNt7?=
 =?us-ascii?Q?aAPadXIjnKuyd/US4pRxLpkARavvWcILS8oLyHzg2X2BBtqN3oyopB2FIUXT?=
 =?us-ascii?Q?b1z4YiZPWuylECzTmqgn+Rt8O6TcdbdUr97ZNeL2IsWP63jGoEzYEpHoyUq0?=
 =?us-ascii?Q?XpHlF8wamb1ncLWv+LT/HGCa2FdQuXtxzuV+CRdoTe1dOOKz8A7Q9xOwezEt?=
 =?us-ascii?Q?nNibJzbUTRfiy03FxeWjos5bY8w/J6NYbav2X2xk8LWQFGMSB2ALji7W3DbX?=
 =?us-ascii?Q?bN6Jd8s283HCXVC/MvhmHkrZ4vEH/ym9AjoPYaFHc94XgdXt7sYKaSWsW2FO?=
 =?us-ascii?Q?phKxfLLJyWcDVwWTypOk+jvgLwIwtXfpzUBuPuqLNAKPUmqEjPvYPeJdPWYi?=
 =?us-ascii?Q?UtV5qjgezj0lrNDCjUBmT1K0BCcRu6ErR0dl5xNTLVdDhVf1N32TTzzt1Iyg?=
 =?us-ascii?Q?ajkjHI9ECMaXVJJGNd4BOmXOIyvB/x5UVqCn6rS0LsfRhkATrN8XlOhUUL9f?=
 =?us-ascii?Q?xPV5f9s7IEWvv5iv8S2A6wQqDYrVXY9R9fEsxmSUmxKHGv5YBzHMV6z2fSpC?=
 =?us-ascii?Q?hHTPqTFZKQya6CJATSwKRNyajZfJ617CxT04bXARGkjdXWiJRxARCfpwjBTs?=
 =?us-ascii?Q?HspjHspa0egAGeyKOT1S9xSDV8aoBTLy8DHZ21aV++RTpBGceBYylQT8p2WU?=
 =?us-ascii?Q?1imB2o8a5aQKn/IgKLbLwdVRcgfz2XRaSa+APMN21GedCelL9Ej8jony+ZUU?=
 =?us-ascii?Q?ElLgiuP2krzTrpyE7VidBx4PN5OqTaUVLeqfQKHJw4JFBr+SJXB8etDtOjzf?=
 =?us-ascii?Q?cL00PiPIpy0CVT3n6XKGzdTAoh0Q0iw5QlFwRWd/n0YEJSN7RezIFre+0OX9?=
 =?us-ascii?Q?hq+JGLwjgGaLKL/riLaQvEeEwVc8i2hPfocUCwL0ruMPcAamGZ0xVM8z+kBr?=
 =?us-ascii?Q?9F9KWduWZi3IpctTv3YiXiM8yzr0ZHtaqFM3l0K090av9RDjhyCbBcUEbd+V?=
 =?us-ascii?Q?Al69aLfSg6uE16qmKA6vr1jt88IXfAX0Dhod87zQjSkNwGsbdc8+bGC/tY0u?=
 =?us-ascii?Q?HypQG5+yaP1Y+KTWV7ZHg2SRQJ14OH+5E0Q64RVBdyrpBf2Vg27O7tX+wRzh?=
 =?us-ascii?Q?6lTYAmTaeK5SgRgs0FflaFZvbYWXfeUSd/Or1o8dAbRnWFpT01VlUV26rst/?=
 =?us-ascii?Q?1nkqZrvPU7enz8BgxUIZzY47GgvdnEdDDH86AJDV5UvXzI/PZwHBujVf27K0?=
 =?us-ascii?Q?957PA+jRKHIlBJIGizxfXPenE+vIOZbIT2lAnjtgif1oO0+5uUNm70qAmybf?=
 =?us-ascii?Q?e6ooye54By6AtdmFul6anhlBsBMJMk4rI7HM4LCRgFV4JvIEpKTjZH4hqEZs?=
 =?us-ascii?Q?yENmiJBZcb4VuUc32yHrZ7pXR+dYggsEEuToIz/s/z01p95/ZaStZuZmEY7W?=
 =?us-ascii?Q?G8S7qCMwMq7uTdSWLIA5jt3ZboCEvyW1VDG9s69mbygwlqESj7cftB1ynhTU?=
 =?us-ascii?Q?odXAJr8X2qH9M6PoOX3Rvs92J7ezbM1wTPuqYGG4cJ7UxKAiQKHgiPNWBHWl?=
 =?us-ascii?Q?0HDFMGaVgg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 116c9023-e12b-40cb-3638-08df59d568eb
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:28:43.5764
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6+KOZCYdPdUY1GqN8sutyZSB9RFupRQfuWbrWcqcCgQqoO0unXd2On0rVW+pSGBStkCuD3OVtosQ4V5M8lvFvg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6914

A raw mailbox request with both offset and length set to 0 causes
offset + length - 1 to wrap to U64_MAX, returning all injected poison
records instead of none.

Compare the distance from the starting offset against the requested
length to avoid calculating the inclusive end address.

Fixes: 8eac7ea72593 ("tools/testing/cxl: Use injected poison for get poison list")
Signed-off-by: Richard Cheng <icheng@nvidia.com>
---
 tools/testing/cxl/test/mem.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/cxl/test/mem.c b/tools/testing/cxl/test/mem.c
index f6cd62329af8..d5cb873e2d0a 100644
--- a/tools/testing/cxl/test/mem.c
+++ b/tools/testing/cxl/test/mem.c
@@ -1153,7 +1153,7 @@ cxl_get_injected_po(struct cxl_dev_state *cxlds, u64 offset, u64 length)
 		if (mock_poison_list[i].cxlds != cxlds)
 			continue;
 		if (mock_poison_list[i].dpa < offset ||
-		    mock_poison_list[i].dpa > offset + length - 1)
+		    mock_poison_list[i].dpa - offset >= length)
 			continue;
 
 		dpa = mock_poison_list[i].dpa + CXL_POISON_SOURCE_INJECTED;
-- 
2.43.0

