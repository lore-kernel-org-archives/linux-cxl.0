Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797247713;
	b=5lTEwPRjfBtz15KkN6YL1LiGO7p9SBB68WLL2vpHGdVcVc2pjJCGrWGzTEzhAx6DJ9of
	 xyRQw+M9VYvLIKUpfTdRmisx/ilH6N0M67Iy/t2x/XQNagyLzhIKSTzJMIATN5dtXNu/L
	 BE0j0FW1EtMIxk5EfI5QiNCqz7beN37bnrThbuQeH/Bye6kNbwY7+PtEzSQXuGvYxiB7/
	 clBg5itcfwFP1mPmztsUxVdDBfwUA7H3XfCT9WPwNuVHLoONZkBMi3a/c9VKR0ENx02gG
	 S/KFsaqKrccX+hY6mdWJSbuOJ2zaUr001/1NRqJ3HELJhqLuxNWrY0T36vSjxAFZsyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247713;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=09YR+ZsQbtnpeHuZfxLh5Py4nv6X7ylixpvkNyKzgWk=;
	b=Q4qG2cDRRrRWogZMHyfa/MqMbo0H0d8BONisJ+lQskb9J26LjWgy5clOt8SM+KauFXdr
	 xc1YFDeEp2tr8tVdoYteY8Bndd/LX7fm8HqxTpp8DKlAf9qs7tkHlCArwsQlRYuP/05di
	 CKqv369eZKFQ3gdwMHoiG4OWpd1i6PQlbFKHKwL1e2OWrlkqNHqHhrHouV7YpKnBNaINb
	 +bybKpFkp94lAuyVKsKaop8nXtiE9nYFcyoBC1qh86om9jenqUs932T9bQ904OGJ5l5Ep
	 LNWvA/LGPeYXeAYc2Ab/Red991qX+ageHcfZOO2oPOvUCf+ojscrAwjq22ZBc7hFRHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VtKAQ9MY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.44
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010044.outbound.protection.outlook.com [40.93.198.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF26606A699;
	Mon, 14 Dec 2026 11:28:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AF26606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VtKAQ9MY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rm/GdCzAnRa7S5vCBta8JY6cMO0p2MoDWYjU23jLI3OF8dy8mPsI9ONOvJKF/IFpCzYB04H7wxcVbioYK1ZiPrLw7CkfglRxQZP7FG8V2YqYL6ef7zl5VDu6cm1ww/BXMyRl4UYnvDzPwMLgiPiJ5tISVJ3w5dKCIe3tb/8KGy9MbiOEoeC02bPQ6aGZY19rNSFlBrN3gfyIClqT7FtA2wqwJf/IO9opeqSIVy9DYjpLFitbJYewv/rz/G3K+rFmXW77GiFza7C+WbcdmWpZ2EoBFvCYRzwub9riqv/fyHggIMFejKjSd7GiSTinknfJjM+BNbWgl4Dqa4gDuYSULw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=09YR+ZsQbtnpeHuZfxLh5Py4nv6X7ylixpvkNyKzgWk=;
 b=LORDzgeChFZuNPanc4zZj5uG4WV07ws0K4j+mjJdf/GEZa6f4Q1+gmcIl1/BSNqrMAvRLKTJzh1kkUKHkCKAoAiyxyP6kXY+HiEI8Up5krcUS+60zyG7G42X71DW7lLuLv5gr+gz/rla0q/IjnQtzkc6YtG1lmavdTeWQbHaLmu+Kq5wfKIi3Pl2PKAn9bdrnSxHswuS0J8X9ep8HTl0//JOKvzlXjFvIBe+QYmDa8nNHMBYZ2FEsaYPzvwUTslk27HgSL+zR3Mr8fBN2pF0y983kF8z8qCMGwKuKWa6dqUj0IggAVjGRaXaGoGiH8u0GWQDr5381wKtnL8mvjkhqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=09YR+ZsQbtnpeHuZfxLh5Py4nv6X7ylixpvkNyKzgWk=;
 b=VtKAQ9MYCcgK6PWm4cySqzBkdM6PDW7DI8mpRFEMCqk3sr4MMAt25gXndLD83Ynj5DJg51uRfdtqec3rapX4c44DPprxRqqMzdvwot9gvGRJWmd4f6obKz5mQnrVh/2EtiTeu5UMQZvu6EKJQHnMYnmk5kzCavkEncUCBjx8Uoaj4TfLcM85fon8pfBggf64zljmIyWYT0Y5X8MioF4dyZRx3lc4EBCAS1XIVLGKk9Tb/YUFI1Y2hQEVpjgE5cRwEwt7Vx0+366jRBbrzznVyJmHHfSLUcdOqcDtSViagVNMeX0O5fhPuXYMLnqtSxMKHK+Q5Uo3tsb32qBrRNpG7Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by MN0PR12MB5930.namprd12.prod.outlook.com
 (2603:10b6:208:37d::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 11:28:28 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 11:28:28 +0000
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
Subject: [PATCH 0/3] tools/testing/cxl: Fix mock poison mailbox handling
Date: Mon, 14 Dec 2026 19:28:17 +0800
Message-ID: <20261214112821.69721-1-icheng@nvidia.com>
X-Mailer: git-send-email 2.50.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0008.apcprd02.prod.outlook.com
 (2603:1096:4:1f7::14) To LV2PR12MB903269.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV2PR12MB903269:EE_|MN0PR12MB5930:EE_
X-MS-Office365-Filtering-Correlation-Id: 80cfac6f-521c-4d61-85a3-08df59d5604b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261026140227099003|261021123027099003|261009223027099003|6133799003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	1Z9rfz35TFpim4S0dR7HY8XpdiBnJKxYlq8giQdm6p0fsGJW1yM5Te2BFll+9Zx/SDn+/hwi7VkQ9Ln6au24qNHECzD/zc5xf1GTRE8uy6HJyL1zt1diJfQdjo+hYJF/T9dSG6xfhySyP2XZz/t+SacdM8BsZHawCYcbSoG2ovSEnzVW7aY20gwdVXLKiEUJ6kmBvJmF/OONIkq6b81D76aR6l+xTeiKIIudrvQqXX2RCjFEgqJUodX4c4nA9w9F5TDJKOUWHWTS3ChbDuatoOBNL//zqKNRg1s9hOldeCm3tWwZre2Mi3H29z0rmhlawbROzBnuIMhjLml5fpE8dSrS+PnuUKhYcWjJmS01or7vp/bfyHpavdyCoekhkz4Is6UuG/0eWrioimUu7IQsgYfjBHWK6hCHLgxMpLuhxjS8UhY+Dn3CXKCDSNc5yC1UiHCF7K2rS5VWXPlnWDrXdNlHPjq/vj7zp6pxCigwlz+IAvNW+eJAbQQfCwFJGjS3eBV9NwXoiXuLss2ex+z/gydTTed5dFBS9lyGPhEqYC9UM+/cNeULax7chN8MXNPjbYQhGRy/Xhucmd9DcqmerMeLUgwKkLI1VDmQD/ZrmA5rNT6xbLxkvKCCZfQ/93+PchguIr6BrsnkMeCwysIhDxS2u1Q7z6KjUAVLqQsgER4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261021123027099003)(261009223027099003)(6133799003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?y9I/I06Kf6WPejEOTb/2uyYf/FENg4fW47eN6bCTbghL8vvL5hCicEBbJrB6?=
 =?us-ascii?Q?gs0ExdSFEHy4urLZrqFazUadgjinEC8FEj2Gdd+enOQmCnqNcTZ2875M1lKb?=
 =?us-ascii?Q?v97okXJRwyM+3dxK6Gciu3jXrwwKJrK2zZhurloyvGoMk+bONFnFdUuB4IrF?=
 =?us-ascii?Q?GujR5SKao696Q01Y28g4vSQktFd6bKtFH2E+szgEf7DOb4v89H4F9lzJ//pp?=
 =?us-ascii?Q?hmLd+zutJHZRKbQ+NORik9qcFTeYJUUy6ti4agkGfOip55PM1Dik1IV7d22r?=
 =?us-ascii?Q?n7Z09W534Gcefea4f+WtlVoizWtQQi10v5uMSR9IaptwZKrn6An3318AACLU?=
 =?us-ascii?Q?mJboKeCeRDKWuD0K6zot5aNH4ffDtOIv5z2JctfsQBeAWx+DMZk/8N8Ir3D8?=
 =?us-ascii?Q?h8HoT9zEdw/V5lanTX+BRXanjM/MR1jCLpTDnJAsaliCfjDV9+AGN1EjmMPU?=
 =?us-ascii?Q?Ok7fndKruO5A2MYANrCAo4QQLwyeNpJ16la6kT8XRZ90n4SXyE40ewlps/0x?=
 =?us-ascii?Q?WDHGV389jG2SX1Rnsga6gqHml8mSeaDfMyeMYV+dRJ8iT8Dlwr4Ol+syd88A?=
 =?us-ascii?Q?5N1743AI7WXzu6cU57051AR3MoTnW05YhBZHquUfShe+5eZLeIMBz6u5KY+u?=
 =?us-ascii?Q?0mrQDUYyeTlzEi4V11L1on17S7dsZKLXmZqpTWyu+kqjjX/N92UdyL31jrLH?=
 =?us-ascii?Q?nBy6QSTdRqQ7MNJhKxpwi5vsNUHlow0mAX2Oo01VNd30XbsJ96MGRZ5fZgoP?=
 =?us-ascii?Q?83mCDR3WPDxX+NxxF63SHZHYDOFUtm+9/IDeGuiexipG/JcEwc+MEKvQ3/aP?=
 =?us-ascii?Q?D4WI5QIOqpgEkhSKdIrGLJRMfiSLVgUHkBE5UzQ7bC8HLIL9YhiOwvOq7vNT?=
 =?us-ascii?Q?P6boLp4i6sY/dXFGi651xeU/oBwdGdLFicRM1aHxOwEjoktFPHKv4tv8ybYR?=
 =?us-ascii?Q?dEITtEaC8r5nwjySAoejwyEoEi2FAZFCrceyfwYPAjuKksUZUmsY8lgP74Sg?=
 =?us-ascii?Q?RbS9JtVEr8hhy13Uo2xSSrT3gtFEV6IgE/Mo1zbkLm5Lc7t0/C96l0wnMp/S?=
 =?us-ascii?Q?PC2Q9R/d6CC2MdRKRe6WfukZTS7nGJCYcXECnzyR+jbdmpZREgNn/A54Iic/?=
 =?us-ascii?Q?w+69wUzZwuyA29VFp3t257XUn8syhZ9kVHo64rWW0aapwBf37+VYV9iu2hFO?=
 =?us-ascii?Q?+wcQfeKxLlKsrkLz1vFN5VjSBixW5IErLYwDfkRPUXaWOymXV5uPh4euT8VU?=
 =?us-ascii?Q?GKROXWqdVXRYB1nqs1VRiNXd3Z8LQ7/83eXYtTlgAR/krozKN94emg3lsBYH?=
 =?us-ascii?Q?OBddU12k00iAjDOdOYXkpLa7xaYFvkJPXJBkqSMNwCPqew7ub9G17DgSLJW6?=
 =?us-ascii?Q?0ZnGQWhpkpADlYMnntfaiJiWkCkPraKeDCyQW5M3oTVCaXyDfMSn9yRWRep5?=
 =?us-ascii?Q?YMeUIKJkYO4jWozIC1Vd3UZEMNQgPFYwSe3aecb41EmkHWo2n6pjNd3fdq3c?=
 =?us-ascii?Q?/SqOyiS6OBFlx/7SFEGs5OvqLUEamiFMdMUSmo+N18EiFxhjBzPRm+MhteHP?=
 =?us-ascii?Q?c9BgAVSedNACZs2ts6CpWiGL9xnt20gsmEOyv2x8l053ZeI4e2A2D4iQ3xdl?=
 =?us-ascii?Q?9rp3FcVTdunEE23CUzuiYTW5YwkDUDS3+o5AsZkZYw85KQiaNIg/aEtZhyWB?=
 =?us-ascii?Q?YjhFammkoc8xYnSPVF0El0BwQh34XAn5TBCCmhw+X6r9+YfwRT3Uvnw/mcXp?=
 =?us-ascii?Q?f0jTrSMnDQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 80cfac6f-521c-4d61-85a3-08df59d5604b
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:28:28.9144
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1vnKHleRhJpEjpe/vgAyQgHcjtGVD/wftvN8E9ay5jIubcQCSddKTrYkANhQ+p5JSEmkT+EtADUlYZRFRwN42Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB5930

This series fixes the mock poison mailbox handling in the cxl test code.

The first patch corrects the Get Poison List length unit conversion
so that all injected poison records within the  requested range are
returned.

The second and third patches address malformed raw mailbox requests
that can cause range underflow or invalid memory accesses.

Best regards,
Richard Cheng.

Richard Cheng (3):
  tools/testing/cxl: Fix Get Poison List length unit conversion
  tools/testing/cxl: Fix range underflow in mock Get Poison List
  tools/testing/cxl: Validate input size for mock poison commands

 tools/testing/cxl/test/mem.c | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)


base-commit: 6b178a07f250df126d1d2f156e6918d6bf166321
-- 
2.43.0

