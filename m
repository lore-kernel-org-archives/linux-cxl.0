Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797247812;
	b=k9aWfHUyUubuK5w3jxRlC+rlEAlYLy7zILeSPKAqaRsubuc7f18HtuUYbY0ybNBwDujW
	 tFhUtGKjVdcnA8MXSEUS1rLQ2+Js28p1oc3mEfzGk3Avt+JSHNxzS6HYpBHR9PAJ+6T8i
	 vuodqyC1qtzzwHvhGG/ihWT7rIfxeA9VviMBjwWAAUIdqOdqlMbVwcigsJoZGIxdlbr8E
	 B/FfwYBpsQ/Rug/GAps4KMOC57dl+bke0gc2OPX3i5AJSd6D+Kwfd4GhnSSNosWMyiprp
	 88XEO4xu5xpzw+XvxQICFpXSIegs4GTci+zr8AYvihZULQH50QXxf0KnnuhkF7W8JuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247812;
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
	bh=wpmQl6pK6yZVpCw6dTrKYrSoXifREJ4kWS8tpWUbSiU=;
	b=nKWcOnwu0R4BwEn7DTkegRhG9S7x+gtOtdNdatPyEf4F3JsiVNTviIs6U3j44d/nFFhj
	 QbWa1m90rZKniF0IjIRK64Zjb5jPj+PjGNBx7Vb1E8epYXpfwgI2+YHBXlmY6cft0Trgd
	 Jh2lCnCG6QGMY9z64PwYd3gz9/Krhn2Dul2gU3k0KwdPfMzKJJK2WFxTfQW5KBdkp8nE1
	 l98Qer3su5lGhQynVJDstjqYEyVV6suOf0x9KTy72hzNI6qcNw95q2fCHcQbGJJxA94BE
	 41GOVVDS+IU0PdZBvQ8RvRoIJn//9vo4uT/7s50kKzt/OGmwV+5SddaI/b+XRUzE5zw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ApTqNHOS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.12
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010012.outbound.protection.outlook.com [52.101.61.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01739606A698;
	Mon, 14 Dec 2026 11:30:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01739606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ApTqNHOS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UNE3Kio4hHrI4XySQyb3f2rySmRCs/smongqWl3dltqIGBQLxR8GbbnX2cAb8BfHMEvazVfuYEgL75kGlEHl5CRHWsGcaY+NbuoVbzzWJa3Sx72k6grETkqt64lIhPyiCAm/+t9cKEmkUPuNswNP8c75GvLF9PCb0m3qSN1WgjWmbEXzTvKZDCM5xbBog602+zsZqAq3NCyVBBf3jEyYd2D32AYGPEXxxJU/n8fUz/x4MW3zYbyl5JzqZAQTwNxa5nqAOIeg+2nKt8PPBW/oNtfEpgZUNxHiXV+s/3tRBgNfSVuUN8j0G9Xf35LGrtlTbSa9/Xm5DOmTLcX7YqQ/WQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wpmQl6pK6yZVpCw6dTrKYrSoXifREJ4kWS8tpWUbSiU=;
 b=aICcvkuqN4EtpdbYP6gm5lYVzId0YeDHuzXKErdz0yyg7Q2X+MWdWWpqRnz8gnpW9tUl4ysd7RI47LCreC7LpaRnW1EISLwmrA2IrWSz0LodHDIee2VXkaDsMfHBXE7iU1HqURs/KFD8z6O85Z1NxokzWAjL1KCYuP9k94sTujPmbiJkVgKIXdId1QF5SEc+Vn04bV+qnZvKqpuJAp+IgmrgDX/RAAJBR5FfQhnSP+1I6X+n0YwylQw1K2dpJmOHH3M0VGgKMm0Ktz+Qg3NmN3u0tDxdFyWBEjcNtlGWuJm9NXMULgxgIaFViuPIM6lkQqYRG2iXdcFF7v4ND+exRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wpmQl6pK6yZVpCw6dTrKYrSoXifREJ4kWS8tpWUbSiU=;
 b=ApTqNHOS/Gaq7Dx6EmAZSkKF82RYLTkpaHYkoAWQNIFxEjvzKzba/67AkWZWkSs56FIvEcPnbqCUpsnx1VYHHuhFnZtxAAyUZs/d03iMvfjjfacTq+EYBXAI4TbSs96C/0S20J6kZ4hJVBJ4tdM8fxm1ubKK4SNVgPy1ilM0gP/rci0A0/15AVlj4JhfP68fQO0XlfykehofeHk18M3EGuHPC0NAfeIBEs5D9WsOvgnsFFPNNhSild6E+eQj6o7MC+hh44/xQ5F2kyBEBBKxCKtVpi/5bfmj/CEiaXWiKbfB7eKXTp9aeFN4/QcZpvvmAqwVXirSxKap1aH0s2nfGQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by PH7PR12MB6540.namprd12.prod.outlook.com
 (2603:10b6:510:213::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 11:30:05 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 11:30:05 +0000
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
Subject: [PATCH 3/3] tools/testing/cxl: Validate input size for mock poison commands
Date: Mon, 14 Dec 2026 19:28:20 +0800
Message-ID: <20261214112821.69721-4-icheng@nvidia.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214112821.69721-1-icheng@nvidia.com>
References: <20261214112821.69721-1-icheng@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR04CA0015.apcprd04.prod.outlook.com
 (2603:1096:4:197::21) To LV2PR12MB903269.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV2PR12MB903269:EE_|PH7PR12MB6540:EE_
X-MS-Office365-Filtering-Correlation-Id: 3dbdf631-c1cb-4036-a656-08df59d599b7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|11063799006|56012099006|261009223027099003|6133799003|18002099003|22082099003|261102123227099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	x6Za1xy9v6NDpB8GzGtTv/r68YePjPlnAb6SOXrsc14JdIxwR6pioLC+X5zt5qOxorI5dNbmpmFTbhKYnXSuO64dcO/928fqNwlU8pV0vjHndDJx0q5F3Ch7XMiTzpjB5dPRKBa/jQwIQ5CEClB9XBUDVrJ8OIyc7JcMuxEsULhaEl1nlBTU0gVo3QHExH1PCjabXMywwfxwk/8gSd88eGa0gruV3Ix9W/oYSIfiSCk5Rd3jzUMbEW6tt9k5nroYQN4VxU3bcXDOhL49AM95hfI9EG8Y+Fg4PHz0SZQcFyscqgGf2XoT+UACHFSvvMe4UYP5Xcm/uCWI17kKEInyB+n30K+Yh9L8qMJPZW4z60TLPb9Wvt8fMJKcXCDRfTIPkejDVuf0SlKMOm67hD5MneJbvybZQk9jXHfrWKT4K71GntivF4MQ3kly9eqjjOwbmPNoGM0RW4a+ZgmSDrUj9BMnSX4cQQavmTbgQyfmIMBoq4zfLd6RjIsTmjkpD68tuXg7n6OE4ieomt3ZnBsnADsCEbqOT7EzaF1knvhwoHhekZTU9tXtzlTtCFg91fTzj/QO2/nDbkEU5Crds+63+5iCh6YCanLNc+FDgTTZwRBmbeNx60TosbKNuruwNpCOVbr63s+thKDVaubWhWv8k0Qw+QvrRw99E3xfJsKdaXk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261102123227099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?wZGyMBQRi781//UAFuD1ZMPuB1JTs393rA63vC5wtVQ2RfZQcdXUoQmVevGJ?=
 =?us-ascii?Q?gd/NkkGnCKFrnV9fCGSYL0gXtcm2aWdxMwIxtkd+l029pd2bd+7h1baQUPKL?=
 =?us-ascii?Q?VHHT2aNQXk3D7vKljC6cLMUWBh0SuTGghEMOcMs6OeBkcMXbMyQP4BPY1H8J?=
 =?us-ascii?Q?IYk164UKJ0jF0u4C3mC2PgjSUHdZCGIHmPaAJV1l1fK2hfkWQdrvaIpL5qgg?=
 =?us-ascii?Q?x6B9fbyfz7n5Q9bWVNzVqWz4PWrRYQVmZX+T/NdHho5vc5KTKZuehbT7qBPk?=
 =?us-ascii?Q?uIEzzrrcHiKNnB6GB4y9sNRLA6yoURspuVV6VvoCYQQwt2qQ+QZeR1unyzqM?=
 =?us-ascii?Q?tsviJnGatpSCQc0zMC3k+d1NW9IDU2rbXpPRlzqDHGApSnb5NZ+llLBtJkv0?=
 =?us-ascii?Q?LhHbzIz3PUUCEy1K8GZTfsaBHpPTAvVwxgvq1TIoB5ZdVv1OOBEimEU9Jzkd?=
 =?us-ascii?Q?PDLwzuXfk9VqjFh1N0bDjPTFoJg5xSlby9yy57TcxKjRaQF+yrumTMztGuKu?=
 =?us-ascii?Q?Ma7MiFY7fPx9WG953RXkGDpXnuUl+gwYR95sokd/ytatbia6mqOHZJVnTain?=
 =?us-ascii?Q?9dlqkdYV5RvndPl/UWtVSGBg56DALlhi/DermAEOJJs0YF63mcYRdc5AOK77?=
 =?us-ascii?Q?7qrp4NmH/Agegup/5FEDSlhFTIjZx11aHfNGeeVksaSBCx5Y/2y0993+Hm8y?=
 =?us-ascii?Q?L/0Ro+hPJnfqQ+Syf+3JJAVJDJvtzr6MQyo/4C+0KgzWV3QDRg/NRQZJbhKe?=
 =?us-ascii?Q?QCBIf+Uf503+p512FcbSB/dtR9O8l8CgJof2nmpN1zVunpxGVWFr+QsPZslT?=
 =?us-ascii?Q?C1xcvbMvN23CJ4BcbV49VjUJ7HaVnO5koEjcyP9CswSsfsr7+y2/flL/Q1IT?=
 =?us-ascii?Q?GwwILkvWqMptnsRtxCZ1py27WaHAEUaUm7a66oSV/0KQRkJhowABCDq9iBBo?=
 =?us-ascii?Q?n7WkJYyO13zlHFoWRne5VqkvfP/4VxyNItLwtc2fbZTjoS67I6hWT2I/tn+K?=
 =?us-ascii?Q?2OzqctMtywpnBWm4JoHdqvWaSrchuWeiWPFGG0j4ysDnxURCZjFgzp+q0FTG?=
 =?us-ascii?Q?UDkp9LmjN/Vs7uFQdbonv1G9wabKDD4C5GAAgKHKqojPTYHFnuBwCY1tmlEs?=
 =?us-ascii?Q?9shavWOdb2n9YO2SLsCeZci8vJf69gaK9RBeHEVY2pM0aznEtxQ9ThZbH6sj?=
 =?us-ascii?Q?BypvjXNdubJDnZ30FBwEy68tn+SMKR9hQ7p0jSYUcmiItgVjOy+8Puuf/Qul?=
 =?us-ascii?Q?7I9+CxO12DtZjObkhryePIvNuwZckgFXi3Yhf3q8MdzuI6yuP3O9kk993l9B?=
 =?us-ascii?Q?YKyYuq6/XGkhT4O7kGftetA8VJBk3ewxo/gQktgGnxgE6lDMOHVe9ymWSWFf?=
 =?us-ascii?Q?WIXWlKOdUKvaImVEzjgI2ZRoH6qtgXeeYQMHPO2ikCXqInmY6nUgJTPsnBkL?=
 =?us-ascii?Q?WDbTYKZFsmtBYSUsIFAQrSzTd+FcH2Hk0WvleP47d6j1xsGgB6gsawws5zlU?=
 =?us-ascii?Q?quIcHxIgH6hqlhYyw2tWkZ+05WOBVIIkFbBaPM2O6GbpjIJ0icaao3xUQACU?=
 =?us-ascii?Q?fBeadoRHeLpSqORy8OOi2ou2ANaq+u7Q+vdRacTJOPEHHk+v5Shx1Fc7xIAy?=
 =?us-ascii?Q?1akuKlT64C9+Qxvj/rbTuqCD2emykT8KCy+nEexRgoGHe0gqnU2xVFQ04gHX?=
 =?us-ascii?Q?QK9HFkrydpxBGCm1Z6lv9N1qAVgNxPPCKk3Jk7mO80DrmoEivzMaIbCY5Uc9?=
 =?us-ascii?Q?ESbI/EQT4A=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3dbdf631-c1cb-4036-a656-08df59d599b7
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:30:05.4385
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tkm84RT5mYbyxRVdjHckuvvNN+hGmRY1uge+zX3+6r57Uw17FfKqwYKaHDsReutVj5lLSIBu169UVSoh+cgjWg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6540

A raw mailbox request with a 0-length or undersized input payload can
cause a NULL pointer dereference or an out-of-bounds read in the mock
Get, Inject and Clear Poison handlers.

Check cmd->size_in against the expected payload size before accessing
any input fields and return -EINVAL on mismatch.

Fixes: 371c16101ee8 ("tools/testing/cxl: Mock the Inject Poison mailbox command")
Fixes: 6ec4b6d23e3a ("tools/testing/cxl: Mock the Clear Poison mailbox command")
Fixes: 8eac7ea72593 ("tools/testing/cxl: Use injected poison for get poison list")
Signed-off-by: Richard Cheng <icheng@nvidia.com>
---
 tools/testing/cxl/test/mem.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/tools/testing/cxl/test/mem.c b/tools/testing/cxl/test/mem.c
index d5cb873e2d0a..e381a30624f9 100644
--- a/tools/testing/cxl/test/mem.c
+++ b/tools/testing/cxl/test/mem.c
@@ -1175,10 +1175,14 @@ static int mock_get_poison(struct cxl_dev_state *cxlds,
 {
 	struct cxl_mbox_poison_in *pi = cmd->payload_in;
 	struct cxl_mbox_poison_out *po;
-	u64 offset = le64_to_cpu(pi->offset);
-	u64 length = le64_to_cpu(pi->length) * CXL_POISON_LEN_MULT;
+	u64 offset, length;
 	int nr_records;
 
+	if (cmd->size_in != sizeof(*pi))
+		return -EINVAL;
+
+	offset = le64_to_cpu(pi->offset);
+	length = le64_to_cpu(pi->length) * CXL_POISON_LEN_MULT;
 	po = cxl_get_injected_po(cxlds, offset, length);
 	if (!po)
 		return -ENOMEM;
@@ -1239,8 +1243,12 @@ static int mock_inject_poison(struct cxl_dev_state *cxlds,
 			      struct cxl_mbox_cmd *cmd)
 {
 	struct cxl_mbox_inject_poison *pi = cmd->payload_in;
-	u64 dpa = le64_to_cpu(pi->address);
+	u64 dpa;
+
+	if (cmd->size_in != sizeof(*pi))
+		return -EINVAL;
 
+	dpa = le64_to_cpu(pi->address);
 	if (mock_poison_found(cxlds, dpa)) {
 		/* Not an error to inject poison if already poisoned */
 		dev_dbg(cxlds->dev, "DPA: 0x%llx already poisoned\n", dpa);
@@ -1266,7 +1274,12 @@ static int mock_clear_poison(struct cxl_dev_state *cxlds,
 			     struct cxl_mbox_cmd *cmd)
 {
 	struct cxl_mbox_clear_poison *pi = cmd->payload_in;
-	u64 dpa = le64_to_cpu(pi->address);
+	u64 dpa;
+
+	if (cmd->size_in != sizeof(*pi))
+		return -EINVAL;
+
+	dpa = le64_to_cpu(pi->address);
 
 	/*
 	 * A real CXL device will write pi->write_data to the address
-- 
2.43.0

