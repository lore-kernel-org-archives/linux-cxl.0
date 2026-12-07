Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681750;
	b=A9G82YGU6py3sdZD5RK5RDGXZt3Cve7XCZnjDTnE/iEl6+EKlmFEh9TU+QyOyhJk56Ph
	 5aoqt0rLKBHcYDFlRICXueuJFr7YcUTn8bjn/c3uWvF5tWw2ARZqIVL1nJ1FN5zTbZ4Ak
	 QdBwTB/cXVFX8Jj3eVu0UjLrtYPbNNWWgSt+BcgZXVV3fNHzn4bXP/2yLlDdvbhrSvbIj
	 ffZkR65On9j4z806MF+8hOuOi46pd9o9pQH2/mI4M5pVQnLBKT18j5ja1psBTYKXvMD/8
	 BCeV/+Gb2IZW4IoLYHyYfuvLWuHUPJ58Bf+6upQLEc2hMmzkZDoPOpIEz4Cf1tTqb8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681750;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OMlbNg4JEo37lcCaOyCWg4zrdVQi7Ri/UeEETtGlTiw=;
	b=RzjFHi5Gbw9BBR1JgC5idJySxc5Rlhw4rrUCQOKacux0jvYNjfCycGtpHU2gxBxBqYpn
	 BUc9o+PX4yTgSIC33ovzQxw+rxbEbuAn/Tt+LlMEsWCzr3+AqhzdjkimD0neqhUXlh3iL
	 sUyoKCxQ1lbS+Gho/zYDGqjf9bKLDLlxDdpO2X+x+3PhNf0J2ciS0VxyvOoHsPo1n0e6i
	 b7Qxbg5i3kboYEwudTYEYoVy/PPcvJOIFEg2oErngnvnhSlvGbuaVSTwSXCtq5xx3A12v
	 /7XJ2vEG0nOs2VdHk0EBpIOLDTXaz/7VWBaBHC/BSRQMHMoJBhNMnHxktvEa604JkKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VRfQWuuw;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37020606A31D
	for <linux-cxl@vger.kernel.org>; Mon,  7 Dec 2026 22:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37020606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VRfQWuuw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796681750; x=1828217750;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=OMlbNg4JEo37lcCaOyCWg4zrdVQi7Ri/UeEETtGlTiw=;
  b=VRfQWuuwzXrahAGxnzdoe6NQyn8OpbtCrFn4pqByJiwGzyNOqlI3qoPx
   jN0s+zqT4wWogNaF7w89RvDXzaWnqT4Lz1Fs+inEO+sp/P3kgxk6Hgk01
   a2p4S8Quom/k/wtn8z4TKWyhL1+mesmsyYMr2h/9Cn02wuncJ8FR8GUsa
   C/rFRNamoeIRVOSHzvnITmPwcYcE4SXOLr8d7Ptk8IkxdPeBxnd+cmzsp
   xyRStDWleyu78aim6bCrBsvyvO0vTo58jxdQNvufOKKJEXxeE3apYvu8B
   6Bhvr5GMuFPdcCO1Oj8paJ3enz1B0yIubM6cdifJ06sgjqap8gn5T+TaI
   g==;
X-CSE-ConnectionGUID: rYMbll49S0mH7QU5gcy/wQ==
X-CSE-MsgGUID: QBzfkkNnQ/GCDLW96RbanA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5494456"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5494456"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 14:15:50 -0800
X-CSE-ConnectionGUID: r2wmYgDFSmSLq2KhkjsOlg==
X-CSE-MsgGUID: qW+U0Y3tTJSByHuVOQICEg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14731161"
Received: from aschofie-mobl2.amr.corp.intel.com (HELO localhost) ([10.125.108.140])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 14:15:49 -0800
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
Subject: [PATCH] cxl/hdm: Reject decoder mode changes while DPA is allocated
Date: Mon,  7 Dec 2026 14:15:45 -0800
Message-ID: <20261207221547.669415-1-alison.schofield@intel.com>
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

Changing the mode of an uncommitted endpoint decoder leaves any DPA
reservation in the original partition. This can leave a pmem region backed
by volatile capacity, so data written to it can be lost on power loss.

Return -EBUSY when a mode write would change the partition while DPA is
reserved. To change modes, first release the reservation by writing 0 to
dpa_size. Clarify this in the ABI documentation.

Fixes: cf880423b6a0 ("cxl/hdm: Add support for allocating DPA to an endpoint decoder")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/linux-cxl/sashiko-outbox-253530@kernel.org/
Signed-off-by: Alison Schofield <alison.schofield@intel.com>
---
 Documentation/ABI/testing/sysfs-bus-cxl | 8 +++++---
 drivers/cxl/core/hdm.c                  | 3 +++
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-bus-cxl b/Documentation/ABI/testing/sysfs-bus-cxl
index 7352dbd70bc7..f0520075d6e7 100644
--- a/Documentation/ABI/testing/sysfs-bus-cxl
+++ b/Documentation/ABI/testing/sysfs-bus-cxl
@@ -352,9 +352,11 @@ Description:
 		not actively decoding, or no DPA allocation policy has been
 		set.
 
-		'mode' can be written, when the decoder is in the 'disabled'
-		state, with either 'ram' or 'pmem' to set the boundaries for the
-		next allocation.
+		When the decoder is disabled, write 'ram' or 'pmem' to 'mode'
+		to select the partition for the next DPA allocation. Changing
+		the mode while DPA is allocated fails with -EBUSY. To change
+		the mode, first release the allocation by writing 0 to
+		'dpa_size'.
 
 
 What:		/sys/bus/cxl/devices/decoderX.Y/dpa_resource
diff --git a/drivers/cxl/core/hdm.c b/drivers/cxl/core/hdm.c
index 6329eb3b9214..ba3cf2170ff8 100644
--- a/drivers/cxl/core/hdm.c
+++ b/drivers/cxl/core/hdm.c
@@ -645,6 +645,9 @@ int cxl_dpa_set_part(struct cxl_endpoint_decoder *cxled,
 		return -ENXIO;
 	}
 
+	if (cxled->dpa_res && part != cxled->part)
+		return -EBUSY;
+
 	cxled->part = part;
 	return 0;
 }

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.37.3

