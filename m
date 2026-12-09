Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796828345;
	b=XcKj/xtzt1x1MeooseQxEFXmXgPi2G1aQ4U3V01UQm5VtDMYblVelySXW1dadp6GWMkH
	 ebaU9T4YoWoGOI7AKItODwRKwF+spE/od80a43lM0SwMxbHnqUo9eEXThyY60jf/X2jI4
	 3aZi+r8P3LKmjRoGD9F1M8e4KdZWD8GE0s6JdNW+U+KvUe2WE8Jj093A6T5ysqPM7HAAi
	 gRbnt+pFRwEZSt+fyOQexZB6zUlA36UOsankjU6Uy6L/8ibC2JQFw5IgsENFsQJUwmjPi
	 0fOrfsWwLNL64XEPPaAZKLCN5/GUKX+eoCRY3Xx/u30EKsK+uw32ee21Ry853/6Pbqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828345;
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
	bh=koHe6LnaPjZ6CUUkOldHhGw90yRjTg+kQobTWFYZqO8=;
	b=YN3hSz6XyCqVaNc5muZi6vNAmpgR/EWsLsU+Vz0aow17yBGdr24NtU3FYJ7HEqYdJS9r
	 V7r3/YHzHDvYxw9AWI8yxGYc/0jn7WMuzreuFWnLgVBeMh3qy2pgpULxYWqczK7CCIJeD
	 4pz4Gxbd/UKVVV/MvWhRDJIbgjklFzd030kbltB3empePold83gFHUsQ9iXTJbmBRzV+H
	 /GTEKOxduW5p38ub5EydYsRXojO3wvVDZ2MvTVzk9ZfT7Phte9s6/6Q++kQnFkz9Q353P
	 n1CVQyicNX9e2Ih7v3eIFS3edDSHwWo3CsHefDOKzrmjCt4BYqHnxrDTtXx06lClTaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=f4hrv1ia;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.55
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010055.outbound.protection.outlook.com [52.101.56.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 377CD606A336
	for <linux-cxl@vger.kernel.org>; Wed,  9 Dec 2026 14:59:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 377CD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=f4hrv1ia
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SUW2wYkPu63Nypc6omla88QB4pmeh5xaEyRqzGFW4xl6kNfHW80nHLBVEu5r95xFJJ/fGZN/3BP9eJ1szVPdMjlDc1Nz2G0EmpjXfZP1WRhgRXJcRauCyn3e1eEAEWbkumlbdKkrM36qSU1CpSz0STXSyc24nKTjQxsactYToL1LsU1KSpUGAxUDHdUVDGUbQrjiPf2JEfriIsT72axbD8UVmhlYJ/lq8t7nNQ7o53DL5N2ap0HAlarcJciKaHxUQIjA2Ad+cC8SUCFGVgUco+ZQReBgz7A9ZcFAzT+hTJ6GBGXfroZpTl+8p8ICTHdL+z7HruX2OxJ+IMOm52FHmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=koHe6LnaPjZ6CUUkOldHhGw90yRjTg+kQobTWFYZqO8=;
 b=T5iCo/NFxrnd9VDj6T8PGW7r5FkoT1GzUK2J74dTHSbgeYf1BMZ90TpArHHy5LK7DifG3d9ROAzphwi9PXhc9X2orN6vcW0s3XLx4KU9l1df3MJGQQ9ufLMeYj434PiEkb43a7PhA+7x+Qtqh/j/NjTKbVVOKEMeB3L+XlT8ieKzvpf482wkklRugCUzU7IzsNOsrAU8KrQcxuGa+IAOd5bFnuuei/FZa6PUt5L2aqb6b/6hfAdOMXP9uqrqSzZrA1q8cH6NajBK7kaVjLHzFwusoKwefB1i1Se4jGUZUqfLbPNwuJd9lfYAt5nSVs+chQvShZfU2cdozhLYe8IuUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=intel.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=koHe6LnaPjZ6CUUkOldHhGw90yRjTg+kQobTWFYZqO8=;
 b=f4hrv1iaAFV/gqlQ0rpyL78jUZUEfmbXzdamG8GDviGo4EGN0w6eFE2vbimovJKCm1zA+fEXhzsuUTvdDpkyGsG3h+4+SJI8fqXijkhkMH7pfK2C+qTOKBVCUe9TBzcWmedFXijdGmJv0txDZDIi5vvHXlAX7Y1UzV02kQdEMco=
Received: from BN0PR08CA0006.namprd08.prod.outlook.com (2603:10b6:408:142::26)
 by MN2PR12MB4205.namprd12.prod.outlook.com (2603:10b6:208:198::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 14:59:00 +0000
Received: from BN7PEPF000000AB.namprd05.prod.outlook.com
 (2603:10b6:408:142:cafe::91) by BN0PR08CA0006.outlook.office365.com
 (2603:10b6:408:142::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 14:59:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN7PEPF000000AB.mail.protection.outlook.com (10.167.245.235) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 14:58:59 +0000
Received: from [192.168.86.148] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 08:58:58 -0600
Message-ID: <54c2da86-9c9d-4e15-a4c0-f2e55e7c56e1@amd.com>
Date: Wed, 9 Dec 2026 08:58:57 -0600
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
Subject: Re: [PATCH] cxl/memdev: Avoid divide-by-zero in cxl_fw_write()
To: Alison Schofield <alison.schofield@intel.com>, Davidlohr Bueso
	<dave@stgolabs.net>, Jonathan Cameron <jic23@kernel.org>, Dave Jiang
	<dave.jiang@intel.com>, Vishal Verma <vishal.l.verma@intel.com>, Ira Weiny
	<iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>, Richard Cheng
	<icheng@nvidia.com>
CC: <linux-cxl@vger.kernel.org>, Sashiko <sashiko-bot@kernel.org>
References: <20261208232600.710265-1-alison.schofield@intel.com>
Content-Language: en-US
From: "Cheatham, Benjamin" <benjamin.cheatham@amd.com>
In-Reply-To: <20261208232600.710265-1-alison.schofield@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000AB:EE_|MN2PR12MB4205:EE_
X-MS-Office365-Filtering-Correlation-Id: 593885f4-9088-4083-6f35-08df5604f4fb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|376014|1800799024|82310400026|7416014|18002099003|22082099003|261022075727099003|56012099006|10067099003|261021135927099003|261026140227099003|261022105027099003|261021123027099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	uUAJcyzBSOZi2C+mUU3MShqIUlF+PgzhY/QypAmxzUKcZ9NwujLvLS+XLacw/SBXxQbJY2zuh5IQwOjSD9Smg63k0koxYOpHBbKMiJYANingVnakoJpkHVzNQJee/jMhGKJoEZIW6wu+Xn/lFYWcstFiPAFNFEzXy5AGJHrDDojwbLp5ZPvjCbGfhOVmraV6Bm8nlAhDXd36a+795uQ49DMvLkpL3M7i35u4gjxHFV6aFtnbXB6qs9L5om59bkpqSnl0B5tx7R4jEM2xtLawOjlGmZubrX5AxvbwJg/7cAkFbgviMSuXrNCYdak5wVj+k6DLK52ode23hNEzg3Y0+cKpae7JWE5iTwat2QILimhsKSl/U4BzLQjw7agWWBDFtru4hx6V/GXfMd4NeqLxQie27q4p/m00IADao3L1Xr93p8PuMU/0rhfxfFW0wkTT76PT95CR2kSivQDVXZz92M1NW3/okeh3thuyi0L+HHeSqYxPTXZemV/+aUYCM+reLytrmjFeB7ewadvX2Zp6Mn4CGjVzRxEhVpcwdRd7avwyPqxJvEGiMkqAVUmLdP35bcsM/c1haUtVw3Uof3ALZl8reMY7V+EhkW+zntdYPkxlKexLJQ0cnhUetCvaVCMzgHnlyawUXf36WC7vB9Hd0g==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(376014)(1800799024)(82310400026)(7416014)(18002099003)(22082099003)(261022075727099003)(56012099006)(10067099003)(261021135927099003)(261026140227099003)(261022105027099003)(261021123027099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	af/0m+XY7VKM5J5PuOCA8ftB41afwVHABGB/gY2lcpbDFzHA2Mb3iXsA2GcuZeAqcOVCfJZWmhelNlLJOcKxdR9yEHA+2H2LdWTJb8DT4mzPPxtS9mX4k7kQmd7GOoxr32QXYP4ZBWvkInqyB//SseKZ9a2sNO4XFbNDeh3OmkYZef2JSpL5u+rReXwXJPDn4+sKd6fiWf25WwS4FaI2idkLtsCQTUewuXqRXTTk9Lb2cbg/ei278lW15/JELuR+JqtRHbfquAnzM3klkNnYkhGHzXrQIDh4bEjoAUm9w5WJhSL7LgBiTzepSX3+Cr6cCHCm8qneuZz8Fd7QKksBQMqQbCijWuIvHCvRA0OcXz+6sgx+o4h3K2ynP6dFlzw+y+fLQ29uZXou/l1FgF+SFZfysr/AfPmLX3u+Yo55s5T7c5yREJC/T7/hdfLlk66x
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 14:58:59.9451
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 593885f4-9088-4083-6f35-08df5604f4fb
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF000000AB.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4205

On 12/8/2026 5:25 PM, Alison Schofield wrote:
> Firmware upload uses the slot count from Get FW Info as the divisor when
> selecting the next firmware slot. If the device reports zero slots,
> cxl_fw_write() divides by zero in the upload worker, causing a kernel oops
> or, if panic_on_oops is set, a panic.
> 
> Reject a zero slot count in cxl_mem_get_fw_info() so the upload fails
> during preparation with "preparing:hw-error" before any firmware data is
> sent.
> 
> Fixes: 9521875bbe00 ("cxl: add a firmware update mechanism using the sysfs firmware loader")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-12d8d0ce-1cfd-4890-a5da-6f902e768a83
> Signed-off-by: Alison Schofield <alison.schofield@intel.com>
> ---

LGTM

Reviewed-by: Ben Cheatham <benjamin.cheatham@amd.com>

>  drivers/cxl/core/memdev.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/cxl/core/memdev.c b/drivers/cxl/core/memdev.c
> index 787988e92965..b9947fcf3f45 100644
> --- a/drivers/cxl/core/memdev.c
> +++ b/drivers/cxl/core/memdev.c
> @@ -901,7 +901,8 @@ static int cxl_memdev_release_file(struct inode *inode, struct file *file)
>   *
>   * Retrieve firmware info for the device specified.
>   *
> - * Return: 0 if no error: or the result of the mailbox command.
> + * Return: 0 if no error: or the result of the mailbox command, or -ENXIO if
> + * the device reports no FW slots.
>   *
>   * See CXL-3.0 8.2.9.3.1 Get FW Info
>   */
> @@ -922,6 +923,11 @@ static int cxl_mem_get_fw_info(struct cxl_memdev_state *mds)
>  	if (rc < 0)
>  		return rc;
>  
> +	if (!info.num_slots) {
> +		dev_err(&mds->cxlds.cxlmd->dev, "device reports no FW slots\n");
> +		return -ENXIO;
> +	}
> +
>  	mds->fw.num_slots = info.num_slots;
>  	mds->fw.cur_slot = FIELD_GET(CXL_FW_INFO_SLOT_INFO_CUR_MASK,
>  				       info.slot_info);
> 
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364

