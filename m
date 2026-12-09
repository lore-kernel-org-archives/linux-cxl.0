Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796846352;
	b=i4NPMB5z8aWY5Xn/JJRyqIHhL4c3pqHrNhEbYTcCjDOTSyiUB4KlQIgeSr9QfKkGW8S4
	 JSmroCjw5LTh1kijg74mROmDYyPt5hEbHtcNneYg8oEamSTNZCvwfMNCrMIO0wJQ6f5WY
	 UZzsDdWwGZTcQhrQx7LShDOyoNY2UcdC/XL4CdZkQ3ughfJetDPFC1oOlrLv2F5niyKg2
	 jC24jyNz3t3fVSXng5Pxd7y5VE0AkGw6BJtn2+bXEmdGrzaY9D+TdPuGdUHcOtstct/gN
	 dC/3lLzcgVBjvtRT3ni5xZOB47B0XcahHLNaMVyLDYcX7awlepmXWAwMV9FxPQmlGIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846352;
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
	bh=BMkNhuhI0QKgIOvoBTW/BzguwHClvtuw6Se/V9cku1k=;
	b=A8PLRkwxymkYudI15ikElPbaon9gGXj8nOkHT7ZJwypUfAVux5GdHjDMWrMBHdPXJnnS
	 BWDAsUGBOiCLov2bdiZ3HdTRTXFBI8r4vDsQcf0/2vXmHot5DAfUaOco3u9Yv9uYx8Xg4
	 28SJCMxR6oyvW0V1RZcoe33tQqqj75OUCjLTJNQaR+4gsXPe/pIjxGfwmbJo4NO90eYao
	 QZzbU1mQOSgjtD1QJt2YgPb2oW/WDWtgvFAJtPx6cw9DIPizHOMSFYXszz1gwBtpKEwDD
	 epcTv9kbK94Lqxc/aa6gcfo3X3WnK07ljCrPPeUQskrqfvXKZWxrs0Q9GWmxPOXpguw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AaE7q3rD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.11
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011011.outbound.protection.outlook.com [40.93.194.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 993F4606A31D;
	Wed,  9 Dec 2026 19:59:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 993F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AaE7q3rD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZZgyE69e83nclLpM4WsalieqJvufr3P6y5x5mlmYS1Ud+XQLJn9URekd3ThvBA/QFL8jFeUQ1TalSwNoNX1tA6BT1LYO5krpDl3qyKC9XncHtWzhdTUD2Oj56ULEOzt5hOVPKoUGLUT0rKCBP+rnrWFLlBppBqMpp2G0mb7WrC6Z5Iy+DUYy6c0XkehcukVKRjqcsqcR+FcHW2w8F1JN0v3ZZb1XIdZy+wDOiS0HPSSIhm1W7kbmchdCZGpF5g5mecrWWbev4rwFBs73R2T6JwOk36f0amwyx+U7fr9+yYoc0gf+e2uZKrQNFoaaYGEcDogXrDoYms30IW/HUG15ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BMkNhuhI0QKgIOvoBTW/BzguwHClvtuw6Se/V9cku1k=;
 b=qmJJ7HedVsRyMBzO8CfQ2FqKUdv8dUwkAWerw/g3T3o/HzDeW3QtV9k4uM4bgB/Lcdbn2L5v55layHapKClvf9wQrM7AhLLQHCyjeWOivfvZGdOFOrZkok92TE4VBhU8IxsC/wPHMpOs4z5h07ezVRyRPAUiblK5NBshsbE6p8cG1r02DqKFRZmMFE6FPnqoOQyS8kkCSCdvVl7jNWD0FYKYGNDVq41QFsyK4i20+bYEaFLUcDfvcnssTC9RGOyRKqDes82Ati5kfJPAKdQ0ud4VHlR0C+yUOfxbquSuRKRFn4sQ1WEjbAGxsIvv5m6AwCQ2AqeXJmEpBi0qYfbUpQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux.beauty smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BMkNhuhI0QKgIOvoBTW/BzguwHClvtuw6Se/V9cku1k=;
 b=AaE7q3rDkTtcdjs0xU4DI68mOIa1Mfx2rEa9uJFHwETJe7qBwgLDZQhTEc6Py52a6+0nZtYA0dc4IatJxS/BBXE1PUt5jHpw8vdYdKbWVIWVHIHQI+/SLQ92VMo8K0D073k5FNr6AO9GCAcI+w0Zg040IiNRrusfHIT2RqFmWCY=
Received: from BL1PR13CA0265.namprd13.prod.outlook.com (2603:10b6:208:2ba::30)
 by CY1PR12MB9603.namprd12.prod.outlook.com (2603:10b6:930:108::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:59:03 +0000
Received: from BN6PEPF00000071.namprd03.prod.outlook.com
 (2603:10b6:208:2ba:cafe::2) by BL1PR13CA0265.outlook.office365.com
 (2603:10b6:208:2ba::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.1 via Frontend Transport; Wed, 9
 Dec 2026 19:59:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN6PEPF00000071.mail.protection.outlook.com (10.167.248.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:59:03 +0000
Received: from [10.236.184.29] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:59:01 -0600
Message-ID: <26290177-052e-4765-be2d-26fc380781cd@amd.com>
Date: Wed, 9 Dec 2026 13:59:00 -0600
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
Subject: Re: [PATCH] cxl/edac: Reject patrol scrub cycles above the device
 maximum
To: Li Chen <me@linux.beauty>, linux-cxl <linux-cxl@vger.kernel.org>
CC: Davidlohr Bueso <dave@stgolabs.net>, Jonathan Cameron <jic23@kernel.org>,
	Dave Jiang <dave.jiang@intel.com>, Alison Schofield
	<alison.schofield@intel.com>, Vishal Verma <vishal.l.verma@intel.com>, Dan
 Williams <djbw@kernel.org>, Ira Weiny <iweiny@kernel.org>, Li Ming
	<ming.li@zohomail.com>, Richard Cheng <icheng@nvidia.com>, Shiju Jose
	<shiju.jose@huawei.com>, stable <stable@vger.kernel.org>
References: <1a25996f0f2.251cce27595568.2377007315698467094@linux.beauty>
Content-Language: en-US
From: "Cheatham, Benjamin" <benjamin.cheatham@amd.com>
In-Reply-To: <1a25996f0f2.251cce27595568.2377007315698467094@linux.beauty>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN6PEPF00000071:EE_|CY1PR12MB9603:EE_
X-MS-Office365-Filtering-Correlation-Id: 4d2c2418-f1f0-437d-2fbb-08df562edff9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|7416014|36860700016|376014|82310400026|22082099003|18002099003|10067099003|56012099006|261021123027099003|261028144727099003|261022105027099003|261026140227099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	QL+VB5w7UaeRNITnZlWXGdlRX97E+P5zrxEa1Al+Z9lHLaH5xyqy5pfyaI7pwfdY2e+DTYu2P9o4/Zz5F0GSk0TKdofhcKNr6i1rAFBJ2aRCuBcBJ46m082iR0StUQ0RmKLEnl3F3b7RCNg1PnETYi2vHEG2iq0lww9NeL5mSe10MBYDJ//4d63vtvy9kgTG3YBi4ZbG6Dyl5XGZqcOF69Ywbhy765ZdmRNgJJLpxSF6FJ6W+JGgETPo6ktIOzFQtVYgL8avzhIZ9+dnXMD5onLP65wjvrhNbtrq+2+IvV5Ct0Z8WvIzdA5T329mF5BFrwDR8vO14fYA4iE6T7FwiSbfrvOt7epADe2AdmVcniolm+lqQY02OQLUfj9sYOCqy9173m+45+BBe+naRvhGohObmB21xH+KQ/JQafYLKo7Go3id/FpgdJ1KVApO3MWKR5NgfqDp3iMuMfIr2aCQuo+SaBulu7CjV7p9rnAN3MkKn2pkYSDT/qgkq2Iwc09KocSWJxkDUn+bzYDJ5aV6xO718CcVaGUgwqgXsF4vHIwTZShoD0OqU2RDDVBNgW7MLhclOcnndiE81VhQ+EDHGEGS3nLOnqVpXyOShwkAZhzKV8oONnLE/gR/lpGCYZRUYTILLubpTATeFMI+FL3jIvt0KDw+mTHiEPsCzCkCEeokFDlnDis5Js0J3zInlEuS682Bx8op20+6Rg401HX14g==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(7416014)(36860700016)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261021123027099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	TG6FReIH3cTs4TNqkupfRr18Sf2fVApVhTr9fVLpVfba1tsEQVnJWnSJWnbYBJtsf3u3H7KET0nJQj71TVe9lBgn7c96HCXtc5q93cmIIl50MgD5E4yiHdgvA9CoA+KEbWv/L3cRtIQwwfAHfMbMFo2CpQuJZMlEPskksqu043a6zHCv0MR+G+LPCiOhCW5BOWU3nJFg+Xk6fahWQ7KqzJHPYaUI+x4PH2EEJ7LVsjArSzZTm/CY3kdusqCTqKZTdLXBUHQ1Sg+AJcts5ojXGyMGHzNF5/Zadd6FNrrYMFyaKG7NuIxqW71Ft6OAqToLGU/n7YTrovmmR9oRb/LVqm2c5HVsJq63hi5YpVdjALj48PIf/n53Q3YQmFtfbnixCInL6GOy6nRouGrIqAHCU8snUzMvzxPlRk3ycRFi7G9qiHS64BW0ZQlY+Apx9sT1
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:59:03.5606
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4d2c2418-f1f0-437d-2fbb-08df562edff9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN6PEPF00000071.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY1PR12MB9603

On 12/9/2026 12:56 AM, Li Chen wrote:
> The CXL patrol scrub feature encodes the cycle as an eight-bit number
> of hours. Converting the sysfs value to u8 before validating it lets
> an out-of-range write program a much shorter cycle. On a QEMU CXL
> Type 3 device with a one-hour minimum, writing 925200 seconds (257
> hours) succeeds and reads back as 3600 seconds. The advertised maximum
> is 918000 seconds.

This can get cleaned up to remove the part about the minimum, it doesn't have anything
to do with the actual change.

> 
> Keep the hour count in u32 and validate the upper bound in seconds
> before encoding it. This rejects even one second above the advertised
> maximum and preserves whole-hour rounding for in-range requests.
> 

First sentence isn't needed (see below), and second sentence can be shortened
to "Validate scrub_cycle_seconds against the device advertised maximum".

> The issue was found and the fix developed with OpenAI Codex while
> testing patrol scrub controls. QEMU tests covered both cycle limits
> and verified the stored value after a rejected request.
> 
> Fixes: 0c6e6f1357cb ("cxl/edac: Add CXL memory device patrol scrub control feature")
> Cc: stable@vger.kernel.org
> Signed-off-by: Li Chen <me@linux.beauty>
> ---
>  drivers/cxl/core/edac.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/cxl/core/edac.c b/drivers/cxl/core/edac.c
> index 2eceee68c..1f88a2adb 100644
> --- a/drivers/cxl/core/edac.c
> +++ b/drivers/cxl/core/edac.c
> @@ -327,7 +327,7 @@ static int cxl_patrol_scrub_set_scrub_cycle(struct device *dev, void *drv_data,
>                          u32 scrub_cycle_secs)
>  {
>      struct cxl_patrol_scrub_context *ctx = drv_data;
> -    u8 scrub_cycle_hours = scrub_cycle_secs / 3600;
> +    u32 scrub_cycle_hours = scrub_cycle_secs / 3600;

I don't see the point of this change. The change below uses scrub_cycle_secs directly, and the pre-existing
check works with this as a u8 since min_cycle is also a u8.

Thanks,
Ben
>      u8 cap, wr_cycle, flags, min_cycle;
>      u16 rd_cycle;
>      int ret;
> @@ -342,7 +342,7 @@ static int cxl_patrol_scrub_set_scrub_cycle(struct device *dev, void *drv_data,
>      if (!CXL_GET_SCRUB_CYCLE_CHANGEABLE(cap))
>          return -EOPNOTSUPP;
>  
> -    if (scrub_cycle_hours < min_cycle) {
> +    if (scrub_cycle_hours < min_cycle || scrub_cycle_secs > U8_MAX * 3600) {
>          dev_dbg(dev, "Invalid CXL patrol scrub cycle(%d) to set\n",
>              scrub_cycle_hours);
>          dev_dbg(dev,
> 
> base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
> 
> 

