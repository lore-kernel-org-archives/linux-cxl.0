Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796628965;
	b=rcndWctD/UOZYHKZSSzlekJwPWk3w9IA4jWEFfou87rvwo1DDaMfFGZj3JZ0C6rB4/br
	 Owy3BgF4foOVcMbJ381LvXtNxg8ix0pSLfyBx/PBVfhQ9m4z9S/HDd5I0Arn+Gl/7GGzf
	 GxWMRcr/ySqCap9b0zQFbH+6Hkvl1BK/dCl0oJrWdGToY6IVsiv6rRE2T47VHUCgbcmdN
	 q8R5jwx5yvMIqP5S9Io3lJk73Ni3uf/DvNfXZrvVCDEFG8Wh1fhGB2YhaW4uFtS6aXqeQ
	 nNF/DM1v0Rnzz8PLJ1fCMwB5bDmKIjHmmOjgHE5AHuEer2LG1WNHsSdH9tg4EGYzlcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628965;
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
	bh=5SoCvG31oJxA4hUIIDZViKzlPL4lObTrR1jHV+KuSGY=;
	b=W8A901uLt0qjGoPQUygdpn7Wj6RuQXiNVqEfbqJZrr9htQZgD4FOn1IJf0Ypz9B6FQNr
	 gmtzhHdm+1jlu78WF3r4hTWrwMOCMlEELKws9nihAgVrW3L24mNBcQ4wlPo9WY0P9lBXz
	 3rwqRP8t4pRdlWzGPsvp73+dkoHi7BlCewAK/xW7eRdsfxA9Czx0Otqaj5jq1ZNseYGzQ
	 7tP8bIPH1S0phvhKd64es/0t0WfztLJoYgEw/uv4H20wh8gf/LI9MSPO5uwbd3EgP1/ve
	 lV8cZEi1mLcX5Da6BC3oua/n6CKjcvInXUZwcYI8KzhNMVbkTENHfOIaJytZFYU9rFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=eXNdPIHV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.56
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011056.outbound.protection.outlook.com [52.101.57.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F532606A324;
	Mon,  7 Dec 2026 07:36:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F532606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=eXNdPIHV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w0Mfqn526sEmHfke/yP4I4/jbEov5ZcFBSdKNBEJSWWKN0SvlqHGd2eWsayILDmlkvc21081NPIHLvmAM+2BXpTxVIozG0ndrMyB7I97oq6094fdkZNWawm8jJFOYX7rZuyP+B4w469mKT1xcTBx2zQGKu4vkrSBxYGmj1qaUHVAOVoyruuy5yZP0QzBQx5eaThqm6OvRx6x8kSJiCoulXn7pZvxmHziRHDZ6WvR/79Rd+MG/1TapupYz0t+4nBVNLm+jXP7r3As+oggvKH3VGtwdyWsgn6ncjDU4tzTEolqTF1EjGsvi/2C+v1C7cbqh9xVN2YevbGdtBZP6CB8iQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5SoCvG31oJxA4hUIIDZViKzlPL4lObTrR1jHV+KuSGY=;
 b=oLDsB/QPkVWwmDAa5aJFJ3U6HXxW468jQUadT2c24X1UuB0rWGtW7CR0Dvz1rZdIgQa9bcbQv2/qMWryepA5J9+z+4fsEkEaqCdobrA+6sPQNywnd6p6nO6D+ESRya+GplFvF0LuapSgfe5ung006XzlXozEfv/myLInbGmOPtuiewFJCqkhljWbMQ+GjTdTJpajheNtA8EMLzBR5fUnVo3MMLOabRJjDHj/CpAqrfsTQ35LiTHLirtLo+5VX+CY0H/LtEoCfG5XvkgsLOoNpP9MTtDbjPBzt8ZYMFQlk5HWnpMH9jlpuxWvTtdChmP8dXiN9L/hYcFpYvgCvrOL5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5SoCvG31oJxA4hUIIDZViKzlPL4lObTrR1jHV+KuSGY=;
 b=eXNdPIHVlIzlJLHTF9AOfwo/wdbbEThPztPDjb37y1vhEJGdRo/nSv2LmvMYvMY1ouZbiccaRKDT85zWrxRsFuXSlrooK5Vjxwp1x6T+6/+IE3DaPqm5RN3wAyUDE/3RCsx2wWOkZhxla1rUG28mguCUeyv30ySlRWp4FDOTheRVnHapqXvwGIg3jt2TIvKGaNkglo3Vgd3qlEEcbcPW/g6FjXEnfKGWBkYwJWQXMmtjIMcnlICZhNEZsTEpfYFrrGTEm1pffLEiNr0ekzuB2pJdv1Ny/wxBZ7YlLJ4ySiUmKTC1xwFd88AtldKSmWz/eUi/JKdfIqJp1DU670+NDQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by PH7PR12MB6441.namprd12.prod.outlook.com
 (2603:10b6:510:1fb::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 07:36:01 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 07:36:01 +0000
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
Subject: [PATCH v11 4/4] cxl/memdev: Don't overwrite the error from an earlier partition poison query
Date: Mon,  7 Dec 2026 15:35:19 +0800
Message-ID: <20261207073519.66191-5-icheng@nvidia.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261207073519.66191-1-icheng@nvidia.com>
References: <20261207073519.66191-1-icheng@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR03CA0001.apcprd03.prod.outlook.com
 (2603:1096:4:297::16) To LV2PR12MB903269.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV2PR12MB903269:EE_|PH7PR12MB6441:EE_
X-MS-Office365-Filtering-Correlation-Id: b7dc64db-7696-467e-1118-08df5434bdec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|7416014|23010399003|376014|18002099003|22082099003|10067099003|56012099006|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	UdFr0yatNip91/dG8Lj8BRQxWy87HfCtREGUh97m+OTRix7ktq2u9Qy+h2/wsZzt/KP0ePbzVjIgA2gxHc76sGNgJQcgmTp6fIUJY2YCpFusn093LzsT/UEvzAtzN36cZsX2EZXH83W6ZrZhlASa2eKGhj9xSuh7aKQBalPZZneiLyZNcQsCH/5aYUD79ABfaxFhb2xjCxULlDso5kJQjvgfjaXdIjplYM41N5X0Ravliv4FInD3NdXiHIfodnQmFRIQ5I+SuKHJpHM2FKHFhOYtkFDcR+dvXz6gn+BIb8MQwzocvF0aQ5Vgqy7kFoYda3gJ4L24W2CGvZrdjWtNovEXUV7ut99xu7y3k1TOXBKCQIfas/8i5jkbpbl2ICNOGPthZX7euBeO9syXKH/dIcJ+xjOtxjo06IZB/apjFAosasHeFh9bCbiRuNtWgNvYrVkFNKx7zKFt3pQtUBBpD9Y37iJLckopOs9bVey7u4dlAPHJMXTNUid5jNHQ3BcL8VVCzTHjZZAd7FCoPB4w7tzQY84LmVjPxi25NuEWM4N+LqByAlbaHBOp42XMTmtOeMp+Xf1VKM61Bi0iEcfI2iEjkoiPJNl7ntGgH6keWGuU+TrSsRc/atNjdlOBTRKS8KkqHThbL1Z/uZx26eJVB0VMflZ8YAyA1soMhYv7/TQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB903269.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(7416014)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?v8HP2o1tKv/orEjhBfGtRgQeWedAzXaG5ea2VqbIc25YqO4GqGK9aCMlu1Bc?=
 =?us-ascii?Q?8FbW35UDbtydCiz/Z6OPbU8liKIS8O5BQuwl/VUZoPLMGIqpjW6DjhA8wGFJ?=
 =?us-ascii?Q?f1anz0hRFFxntd24+MroPiBSFo+ubHP0367EWJTplbWTijkrHfBTKYwlYBn5?=
 =?us-ascii?Q?hEwh+8GunVWCa+atAB4gcpZ1YDkkAiw/MjVDwiE4ARaVtIXQLSltd2RQukqi?=
 =?us-ascii?Q?EGHqOKfIXhBjkHO3suH4aHi4cXG7VtKggW1ZnLfSPQ9IZQbq7poUhonj344K?=
 =?us-ascii?Q?Il9Jfth0+GdDK803bR4eB3DBsR4URJt9VXbjU+5Pn6ma7EXM0+1e6hlVwzUq?=
 =?us-ascii?Q?es0Ouksx6/a90CFdRrkkA3H+nST4SVC0l9vAZ3EiVH9EEjaxfn7YE7CG+sRB?=
 =?us-ascii?Q?TLO2w/fxDSub75w3uds68n7HO5v/4dUFAL/UGKkerjrzj2HUnJQr8PDu7kXM?=
 =?us-ascii?Q?LfrFOEKpMiV8mzEa2jIVbiOc/kDVokYzOFYZlWjT/kBQZohOwWwql+Ji1W2V?=
 =?us-ascii?Q?qe2XyI7vDzlN9xu3cbJMkFE1q6x8FXsqwAwUm9RAXDpHSH9aG+jAgej+Rz0u?=
 =?us-ascii?Q?iz9zGFbDX3+p9k/4Qggk8AjuE4nRQlRjtJDPj6l7hcbbVv+TU0+p3QWV6qF0?=
 =?us-ascii?Q?V01MNt6zhNMDztveLEkUrtKMQFdXTobcm/dwrBBVoNkNE3bpN2gTnjMRH6QG?=
 =?us-ascii?Q?oFQWJy3JiXbGNe0roBnJ7XIMsQc4kWhS1lVqfTx3XxjRsVF1rsLXVBG24OI/?=
 =?us-ascii?Q?GKDOB8RDsSRQLBqWy80HMiY5c7JxjBXkTUtNMqsXWD57pGC+87EBotVfUz/D?=
 =?us-ascii?Q?Hjd8lQy/gSO8lpRgmRKodi7CuC7MLR8M9CaybwqTDUme00uT4ahVQZKK4upl?=
 =?us-ascii?Q?qpMNc8xZhOC1A+5nQwn2vJiYPw+JFbV8FxoY4wsakehI2I8Am+RA0J1t9IGY?=
 =?us-ascii?Q?gVZqar5JA4v8NCI3s8mp3nwAKlT4k4bUNtrOfb3IbxRTYBV2RP/2mC9ufn5g?=
 =?us-ascii?Q?HouljrmFJOS/+GapJCd90Lo1+q47QJtVs7zBMdQE8quNy32REZO65EPks3By?=
 =?us-ascii?Q?MEuwxcAwt8WPDFh7yP48/FlAmw/+s023kADrCgS2HiqdC5n4XYfD9732Gw+Y?=
 =?us-ascii?Q?1vJZK8Lx0AyMf1ZPyp4cVUh2MJKHFR1VkQgMDqWMR3c7SboSjKL1TuOn3L37?=
 =?us-ascii?Q?CLiK/Na7pmtqqWgWRpH2+9xLyY8vGVr2WN3d4XLWIwFzykYINVafBnmcQpBZ?=
 =?us-ascii?Q?LAyM3q1iCieTUfYijvPjI5uB0Fmwyr8jPoyelfL4AHOhY8WmIkLG8BcPkGcC?=
 =?us-ascii?Q?Np3DYvefxYLdmgOGJJd0bwbgsO3BK4RfFW5+y05CBp9ebISuPxIXkLDTEtic?=
 =?us-ascii?Q?+NDaKHodD/Z2hxtouWfVqL6wBaOisy8cugHB9ZgKdTsMGy4O4fyYr1BSocvo?=
 =?us-ascii?Q?Uo12d5ss/DvsON4G1WZTt4GjTA/jvQzamRH8rdyvfYOx0+bELQTV27KUYBt7?=
 =?us-ascii?Q?mbud5VFY3W1QRjFvi1fe82yU/Y9AZqi2/S+iP8YzK2Gkl+MqtD47RgGgtLVm?=
 =?us-ascii?Q?ENVgSbD5vJuYO7Oca4vLXG6K8dKYQAOgc0vRe+8C5uROE6qHZOqOHAxoHiQX?=
 =?us-ascii?Q?+y0b+lcNODII0/R7zaznxOLLw30eRHlrVGuI+8mhanWdnu8soOvkhoxVw+RA?=
 =?us-ascii?Q?Z0K4iHG2nNRgRXyEQ4yPVLwV7jW3hYRAVFoUw3HTyQxRaetmmi5VLokAvZAX?=
 =?us-ascii?Q?xBUDVuk1Zg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b7dc64db-7696-467e-1118-08df5434bdec
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 07:36:01.4068
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tQcU4Mg8qWjydike2qAFE7MILYGAfkK6XH6BVgGCd5c4LiQToCZycxVdoKKdx6G/8E4A2T9JUPixBPGNdICIiw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6441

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
index f4d63c3b1a34..cf20d18ad329 100644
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

