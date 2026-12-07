Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682559;
	b=CfJ8N32hGWJy3haOcw44NPqpIzm88tfHCKjINncSbvZfNohYJgxaqwPvONCNwkTAdLu2
	 jXm8R73ljukKy5rNEDXr8yglr4PrxpOeTINZZ03HPFL0sv6tiCGgj1+sqCdClcwhN/qGa
	 GRyVmvV20c3WKXBOca8148SI2mb9qXBRibSj+FavhV/bJoxoeA0yiQurmJ3CJeh+ckXED
	 wDFrPpVxQXe+bFnBZGjJVuAEjHped7UmSQiZAYcT43uKM2kkqIrIx42TfijU8KNnr54Rz
	 DRoZ1s8Lx+YHBRU4RLaNfzGAPpS9R97A3NmXGue0PnOoF+X2az3BGIBtWzj8W6rOulQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682559;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9m5UlxcOQ5c6BgrVp2q5YEL11/UXO2voKQ9B4E/zjRg=;
	b=dqFaG85eYTZWcVGZrIUWWnMnhPcxnI37llUPTq7pEthaa2D2iLK0zMgsnl6QYNaP/nFT
	 gfXwuospfdiS6rQ/5Coywe8f8DxTRmG88UQo9eY4/PkbVf8/UsYzGwQzFh9vhN3luA4Rf
	 AUoFoaH2xu7rBXTDKEWO2Ijpt3o8AdrPrdQNFD1rp+kqcH366qKKMzgHCJFY/GKsJRoFf
	 G1zQ3MG7x3SkayG2wlrTvtO31BmdP+b+j4rXyVB1T/e9t2EhMgM3F6e6HU+FOn5nF8yHY
	 zUIqUjtD8OWsnqTxCu8DHTeZbTcsQ8T6WoJ/R/gEUelP22vLnacdmQZO1CzfoL1Sedw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PNknTsF7;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88EDF606A32F
	for <linux-cxl@vger.kernel.org>; Mon,  7 Dec 2026 22:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88EDF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PNknTsF7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796682559; x=1828218559;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=9m5UlxcOQ5c6BgrVp2q5YEL11/UXO2voKQ9B4E/zjRg=;
  b=PNknTsF7wGESfRIEzszwhC26h5G8e5wcFYpUzS4oJ5a7hkisBp45SAcf
   dD7PmUbVf8YcA76JhKUsOpC3Ji0hvDA0glKjGETfeIcKkbgPDmELLMEnU
   FfGnP/netnav86O7kxVUJ1QpNuYQqluQwR3qhCrpi9RaY+TXHQ9BUXzFX
   bpxQNMDT7BCPQRPd4EsIQSb91Ns3wfzUaEhMxWlMlkI7CYChsiQx6PFsD
   ReVOtNuiNIEJu3dZ9s824aIIuV4d+Q6rAE24mjmk6BOos2xgbXdcRespg
   IPU5pqtR+eDj+OJ/aRpy4sNmeHg+EugZqw30bXaul7tfWmPY533sJ090w
   g==;
X-CSE-ConnectionGUID: vdHMjtFES2qDr1qZvPTmGA==
X-CSE-MsgGUID: COWZ36sQQQuaXZHRQ38a8g==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5621128"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5621128"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 14:29:18 -0800
X-CSE-ConnectionGUID: gcNLU3MgTOq4eZmiIhb1FQ==
X-CSE-MsgGUID: /ZCw53HDRc6fqRgVqtTIuw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14951541"
Received: from aschofie-mobl2.amr.corp.intel.com (HELO localhost) ([10.125.108.140])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 14:29:18 -0800
From: Alison Schofield <alison.schofield@intel.com>
To: nvdimm@lists.linux.dev,
	linux-cxl@vger.kernel.org
Cc: Alison Schofield <alison.schofield@intel.com>
Subject: [ndctl PATCH] test/cxl-region-sysfs.sh: test a mode change of an allocated decoder
Date: Mon,  7 Dec 2026 14:29:12 -0800
Message-ID: <20261207222913.669774-1-alison.schofield@intel.com>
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

A CXL driver fix in upstream review [1] makes a write to an endpoint
decoder's mode attribute fail with EBUSY when the decoder has a DPA
allocation in a different partition. Without the fix, the write succeeds
and the decoder's mode no longer describes the partition that holds its
allocation.

Add a test case to backstop that fix.

[1] https://lore.kernel.org/linux-cxl/20261207221547.669415-1-alison.schofield@intel.com/

Signed-off-by: Alison Schofield <alison.schofield@intel.com>
---

Adjust check_min_kver() based on when kernel fix merges.


 test/cxl-region-sysfs.sh | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/test/cxl-region-sysfs.sh b/test/cxl-region-sysfs.sh
index a7b7268c9d41..6bd6c6afb6d1 100644
--- a/test/cxl-region-sysfs.sh
+++ b/test/cxl-region-sysfs.sh
@@ -36,6 +36,16 @@ readarray -t mem < <($CXL list -M -d $decoder | jq -r ".[].memdev")
 readarray -t endpoint < <($CXL reserve-dpa -t pmem ${mem[*]} -s $((256<<20)) |
 			  jq -r ".[] | .decoder.decoder")
 
+# a mode write that would move an endpoint decoder's DPA allocation to
+# another partition must fail and leave the mode unchanged
+if check_min_kver "7.5"; then
+	ep="/sys/bus/cxl/devices/${endpoint[0]}"
+	if echo ram > "$ep/mode" 2>/dev/null; then
+		err "$LINENO: mode change of ${endpoint[0]} with DPA allocated succeeded"
+	fi
+	[ "$(cat "$ep/mode")" = "pmem" ] || err "$LINENO: ${endpoint[0]} mode changed"
+fi
+
 # instantiate an empty region
 region=$(cat /sys/bus/cxl/devices/$decoder/create_pmem_region)
 echo $region > /sys/bus/cxl/devices/$decoder/create_pmem_region
-- 
2.37.3

