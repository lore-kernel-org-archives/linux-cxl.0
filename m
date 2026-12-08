Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772368;
	b=OR7W5DQlAF6RNQYFKvdMDm7oK97TYBOrkRXAJbzXKe5+OM/IeHqeNY19OfqQzNoHbNB2
	 +KFhevcCXypglcQ7kJqHb6zOtN8KBjIaoVwY2ffx5sS8v+HK3l2G7XLvQovZx1uqpkdlj
	 p0nWY17q/OeBiMB9wK/5uzf706sC4Tpqw6Hpc//NcRxvtsVtvrQALYAI6NdKKU7M8Dwbg
	 9fyLrJ76gpBFqXlz7VdLxO23IM/DdM954UyXLDKHe3j0tbiVjAgNBbCrABowR1GE9Kw1q
	 8jtKi9bpI8voWjqbqb2dx7QUVnOTcdovlgvmhplIuOYIcNK8i7CuLwRSO5Fa1DGnSxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772368;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Tr/WFEOtHZPyQWkaZDqBLR+l7atUprU+x7ZJWODo2UA=;
	b=t26meFCwV12xbn0Evjo9k2Su0c0r+4NgnL3QAH/6cmygVzPUZsn+G5zXQm0NIVvtw9c6
	 utmi4ICKxev/0eEE0yBXLxknzQTmbi3hNN2j7OYoDAD174SmNYLKDREDuzxsu/z6qKUBM
	 rMmyrpfZGYT6q8wsheI2LtBiYgKI1CGuSfddidw/mSeQAZGKo7noLHceHKx8oJyoglXNF
	 VapQXx+8PEBiWNkif+7WqvCAF+SElsypy6MXTU8VUA3qIKpMU1/TlNrjY8Uo3Dco2ENKu
	 yEQdoOjV6InAY47ZoHFKrn8SJAKHDicMLC7ozsSuYloFloXPV/uwiv2e0XqPgqZbxJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XVSItJ3T;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE21606A31D
	for <linux-cxl@vger.kernel.org>; Tue,  8 Dec 2026 23:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DE21606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XVSItJ3T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796772368; x=1828308368;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=XVuQeTsE7UqIUDkRYggA//3tA8a3Ujkqb897xGIN2DE=;
  b=XVSItJ3TBOVGZxxcXSW297PAq4+iJ0V+FEgZZKrKwcnouLPm6ODLrNN0
   s1QQI40V9NKQznHhzz8yY3Ox9Cjp5DEgMWjwISLIfBqivr2kMh+FwKyPB
   cfND/5/tbBWUq51ZieQiZKRCvf7qK3Z82l4emshrQZQPNlJhWF7ecMmd2
   0f38DUOvpAujsw6dV4MZ5IR0RBWcd48fJja4mlktuk3CaY/hI1x32ry3Q
   CjueTDMuUlexYaVeAa0Lr7vORteTYVjttCei3y0v7NzEjOtzY+WGjbxCh
   wESfbs99qWMVqXCF9KKcsbFo4HTLfihbhmPfGsZn77txvlCI5wBr9Cn0h
   w==;
X-CSE-ConnectionGUID: 5NZv6pJqSGGFNrNhbfgYLw==
X-CSE-MsgGUID: yYG1GNXQTSa0uzz+KcXjnA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="486813"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="486813"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 15:26:07 -0800
X-CSE-ConnectionGUID: inNLq704Qyy5X3TfIuQ8jA==
X-CSE-MsgGUID: bI1bRwVZSbWDdE88Fqo/lA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15320271"
Received: from aschofie-mobl2.amr.corp.intel.com (HELO localhost) ([10.125.108.205])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 15:26:07 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Ira Weiny <iweiny@kernel.org>,
	Li Ming <ming.li@zohomail.com>,
	Richard Cheng <icheng@nvidia.com>,
	Ben Cheatham <benjamin.cheatham@amd.com>
Cc: linux-cxl@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH] cxl/memdev: Avoid divide-by-zero in cxl_fw_write()
Date: Tue,  8 Dec 2026 15:25:48 -0800
Message-ID: <20261208232600.710265-1-alison.schofield@intel.com>
X-Mailer: git-send-email 2.47.0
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

Firmware upload uses the slot count from Get FW Info as the divisor when
selecting the next firmware slot. If the device reports zero slots,
cxl_fw_write() divides by zero in the upload worker, causing a kernel oops
or, if panic_on_oops is set, a panic.

Reject a zero slot count in cxl_mem_get_fw_info() so the upload fails
during preparation with "preparing:hw-error" before any firmware data is
sent.

Fixes: 9521875bbe00 ("cxl: add a firmware update mechanism using the sysfs firmware loader")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-12d8d0ce-1cfd-4890-a5da-6f902e768a83
Signed-off-by: Alison Schofield <alison.schofield@intel.com>
---
 drivers/cxl/core/memdev.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/cxl/core/memdev.c b/drivers/cxl/core/memdev.c
index 787988e92965..b9947fcf3f45 100644
--- a/drivers/cxl/core/memdev.c
+++ b/drivers/cxl/core/memdev.c
@@ -901,7 +901,8 @@ static int cxl_memdev_release_file(struct inode *inode, struct file *file)
  *
  * Retrieve firmware info for the device specified.
  *
- * Return: 0 if no error: or the result of the mailbox command.
+ * Return: 0 if no error: or the result of the mailbox command, or -ENXIO if
+ * the device reports no FW slots.
  *
  * See CXL-3.0 8.2.9.3.1 Get FW Info
  */
@@ -922,6 +923,11 @@ static int cxl_mem_get_fw_info(struct cxl_memdev_state *mds)
 	if (rc < 0)
 		return rc;
 
+	if (!info.num_slots) {
+		dev_err(&mds->cxlds.cxlmd->dev, "device reports no FW slots\n");
+		return -ENXIO;
+	}
+
 	mds->fw.num_slots = info.num_slots;
 	mds->fw.cur_slot = FIELD_GET(CXL_FW_INFO_SLOT_INFO_CUR_MASK,
 				       info.slot_info);

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.37.3

