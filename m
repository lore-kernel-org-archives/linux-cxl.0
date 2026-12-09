Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795886;
	b=CFnu/lgNJF8KyoaZ8UshGFWoRX3w4xioa7BQXEnaqv2Dn3LY13enxZ3iBPXZvy+vaYCy
	 HVancAbxQXikRkNXe0oR2yfrcZufmU9tm+8nSRIAMJzGQdE0CZEjYRnwBzTDDw4Le4VUr
	 8WCZ2njkZsxyxyfx0rGVQEM4w8eH4bE9zNaofsqTvHSISkxOKViW4MUqc7CAGQw2bmCYl
	 Veot7svo58rdqJ01s4pIPZCbWeqk7rl61o1sqtfZMPyg/9rhv+N+LYLI93shvUj3RvOXv
	 QYSzdFDxrbwxriuuJzc8L+iyXuvlj6Kuxg54PD8KUdZN00qFwXLw2QssiudgcJdGfDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795886;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ZLxDZ3B5teMD2hg6nf8fRCBTjlcX5C4rGkn5RGUD3ug=;
	b=E/ce2m1ywtDlOcJ53TGxqScS+ElCOmQsj7MoX6WVTRLTcN8yWjvrwOFH+vs634VfhNw/
	 GyMhBNb+thhCdm06EVbBt8HS9xUBcnt1scFLfiMQoorCz9iwnKBKjW5nalhOrdztpXU7H
	 N1cU37T9jd6v/NVxalsBLpKhQ/JQDlSXmIr3caTDscV6IckK0mbwPFiGbkCLYUNixHK+7
	 U228SsWqD0lu+xTH9eRiZ7QJT0pLLJlsREhcR8vHAXdfEWDniBYwPJ33rOV5kpcsOykdd
	 ymIG5YtacW6uOfWSCVuyH8aOgPDy9+R0VqhzpJeeLh09jJV4ERTxA51Q6L3BAOVUBYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kajjNM+U;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A0E606A320
	for <linux-cxl@vger.kernel.org>; Wed,  9 Dec 2026 05:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56A0E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kajjNM+U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796795884; x=1828331884;
  h=date:from:to:cc:subject:message-id;
  bh=ZLxDZ3B5teMD2hg6nf8fRCBTjlcX5C4rGkn5RGUD3ug=;
  b=kajjNM+UZmEF48yQpsfx4SUKhaEllc3KC+Cv31C7sQUN7YdhqeTfdyih
   R3IIydZ+rzybGF6wdzzpo8ijXafxw7xp/Lsj+QFl2si+JdGZq15yxhCFb
   hDt4M1zBuU9GFfL/Ng8Y749vEgmEKBcFgwP9a+FYzHITlTNvoKHRTRt8h
   OOXwvNfORCm11fNJwqRQmznAT0JcZ/pHIhY5b9/W7DhrXK0NWXQHQxthW
   /sPl2l0s7Cc1/D/XN+l9tDaIFJ+WU43OEdfbETpYEDrZKa6+FGMpXDfau
   3ky65poq5JgIgAgwyIEN8qgzRbhZ99W/jmA2JaPtVjakT1vvD/frf6Wt3
   A==;
X-CSE-ConnectionGUID: aB8qubUETjaYfotDTojPfg==
X-CSE-MsgGUID: nq6cFVpCRmyFI1IXg1UJ1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5760494"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5760494"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 21:58:04 -0800
X-CSE-ConnectionGUID: Mx5nApftTJaT6NawlD1Hyg==
X-CSE-MsgGUID: gOgGfebGTUesmZvjv3bAGg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15389384"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa001.jf.intel.com with ESMTP; 08 Dec 2026 21:58:02 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbAgi-0000000023z-08fI;
	Wed, 09 Dec 2026 05:58:00 +0000
Date: Wed, 09 Dec 2026 13:57:38 +0800
From: kernel test robot <lkp@intel.com>
To: Dave Jiang <dave.jiang@intel.com>
Cc: Alison Schofield <alison.schofield@intel.com>,
 linux-cxl@vger.kernel.org
Subject: [cxl:next] BUILD SUCCESS
 7aeb96b44bccbf8394ff847ba7b21bffa7e63610
Message-ID: <20261209135738.GPzWR9UV-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/cxl/cxl.git next
branch HEAD: 7aeb96b44bccbf8394ff847ba7b21bffa7e63610  Merge branch 'for-7.5/cxl-fixes' into cxl-for-next

elapsed time: 795m

configs tested: 790
configs skipped: 11

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261208    gcc-8.5.0
alpha                 randconfig-2000-20261209    gcc-16.2.0
alpha                 randconfig-2001-20261208    gcc-8.5.0
alpha                 randconfig-2001-20261209    gcc-16.2.0
alpha                 randconfig-2200-20261208    gcc-9.5.0  smatch
alpha                 randconfig-2200-20261209    gcc-8.5.0  smatch
alpha                randconfig-r2104-20261208    gcc-14     cocci
alpha                randconfig-r2107-20261208    clang-24   cocci
alpha                randconfig-r2108-20261209    gcc-14     cocci
alpha                randconfig-r2109-20261208    gcc-9.5.0  cocci
alpha                randconfig-r2110-20261209    gcc-14     cocci
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                           axs103_defconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                             hsdk_defconfig    gcc-16.2.0
arc                         nsim_700_defconfig    gcc-16.2.0
arc                   randconfig-2000-20261208    gcc-8.5.0
arc                   randconfig-2000-20261209    gcc-8.5.0
arc                   randconfig-2001-20261208    gcc-8.5.0
arc                   randconfig-2001-20261209    gcc-8.5.0
arc                   randconfig-2002-20261208    gcc-8.5.0
arc                   randconfig-2002-20261209    gcc-8.5.0
arc                   randconfig-2003-20261208    gcc-8.5.0
arc                   randconfig-2003-20261209    gcc-8.5.0
arc                   randconfig-2004-20261208    gcc-8.5.0
arc                   randconfig-2004-20261209    gcc-8.5.0
arc                   randconfig-2005-20261208    gcc-8.5.0
arc                   randconfig-2005-20261209    gcc-8.5.0
arc                   randconfig-2006-20261208    gcc-15.3.0
arc                   randconfig-2006-20261209    gcc-8.5.0
arc                   randconfig-2007-20261208    gcc-15.3.0
arc                   randconfig-2007-20261209    gcc-8.5.0
arc                   randconfig-2200-20261208    gcc-9.5.0  smatch
arc                   randconfig-2200-20261209    gcc-8.5.0  smatch
arc                  randconfig-r2100-20261208    gcc-8.5.0  cocci
arc                  randconfig-r2104-20261208    gcc-8.5.0  cocci
arc                  randconfig-r2104-20261209    gcc-12.5.0 cocci
arc                  randconfig-r2105-20261208    gcc-8.5.0  cocci
arc                  randconfig-r2106-20261209    clang-17   cocci
arc                  randconfig-r2109-20261208    clang-24   cocci
arc                  randconfig-r2110-20261208    gcc-16.2.0 cocci
arc                  randconfig-r2303-20261209    gcc-11.5.0 sparse
arc                  randconfig-r2304-20261208    clang-24   sparse
arc                  randconfig-r2310-20261208    clang-24   sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                          axm55xx_defconfig    gcc-16.2.0
arm                                  defconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                           ep93xx_defconfig    clang-24
arm                    milbeaut_m10v_defconfig    clang-24
arm                           moxart_defconfig    clang-24
arm                           moxart_defconfig    gcc-16.2.0
arm                         multi_v5_defconfig    gcc-16.2.0
arm                         mvebu_v5_defconfig    gcc-16.2.0
arm                         mvebu_v7_defconfig    gcc-16.2.0
arm                        omap2plus_defconfig    gcc-16.2.0
arm                          orion5x_defconfig    gcc-16.2.0
arm                           pxa910_defconfig    gcc-16.2.0
arm                              pxa_defconfig    gcc-16.2.0
arm                   randconfig-2000-20261208    gcc-15.3.0
arm                   randconfig-2000-20261208    gcc-8.5.0
arm                   randconfig-2000-20261209    clang-24
arm                   randconfig-2001-20261208    gcc-15.3.0
arm                   randconfig-2001-20261209    clang-24
arm                   randconfig-2002-20261208    clang-20
arm                   randconfig-2002-20261208    gcc-15.3.0
arm                   randconfig-2002-20261209    clang-24
arm                   randconfig-2003-20261208    gcc-15.3.0
arm                   randconfig-2003-20261209    gcc-8.5.0
arm                   randconfig-2004-20261208    gcc-15.3.0
arm                   randconfig-2004-20261209    gcc-8.5.0
arm                   randconfig-2005-20261208    gcc-15.3.0
arm                   randconfig-2005-20261209    gcc-8.5.0
arm                   randconfig-2006-20261208    gcc-15.3.0
arm                   randconfig-2006-20261209    gcc-8.5.0
arm                   randconfig-2200-20261208    gcc-8.5.0  smatch
arm                   randconfig-2200-20261209    gcc-10.5.0 smatch
arm                  randconfig-r2103-20261208    gcc-8.5.0  cocci
arm                  randconfig-r2107-20261208    clang-24   cocci
arm                  randconfig-r2108-20261209    clang-17   cocci
arm                         realview_defconfig    clang-17
arm                           sp7021_defconfig    clang-24
arm                         spear3xx_defconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261208    clang-21
arm64                 randconfig-2000-20261208    gcc-15.3.0
arm64                 randconfig-2000-20261209    clang-24
arm64                 randconfig-2001-20261208    clang-22
arm64                 randconfig-2001-20261208    gcc-15.3.0
arm64                 randconfig-2001-20261209    clang-24
arm64                 randconfig-2002-20261208    clang-24
arm64                 randconfig-2002-20261208    gcc-15.3.0
arm64                 randconfig-2002-20261209    clang-24
arm64                 randconfig-2003-20261208    gcc-10.5.0
arm64                 randconfig-2003-20261209    gcc-11.5.0
arm64                 randconfig-2004-20261208    gcc-10.5.0
arm64                 randconfig-2004-20261209    gcc-11.5.0
arm64                 randconfig-2005-20261208    gcc-10.5.0
arm64                 randconfig-2005-20261209    gcc-11.5.0
arm64                 randconfig-2006-20261208    gcc-10.5.0
arm64                 randconfig-2006-20261209    gcc-11.5.0
arm64                 randconfig-2200-20261208    gcc-10.5.0 smatch
arm64                 randconfig-2200-20261209    clang-24   smatch
arm64                randconfig-r2101-20261208    gcc-8.5.0  cocci
arm64                randconfig-r2102-20261208    gcc-14     cocci
arm64                randconfig-r2106-20261208    gcc-14     cocci
arm64                randconfig-r2107-20261208    clang-24   cocci
arm64                randconfig-r2109-20261208    clang-24   cocci
arm64                randconfig-r2110-20261208    clang-24   cocci
arm64                randconfig-r2110-20261209    clang-17   cocci
arm64                randconfig-r2300-20261208    gcc-10.5.0 sparse
arm64                randconfig-r2300-20261209    gcc-11.5.0 sparse
arm64                randconfig-r2301-20261208    clang-24   sparse
arm64                randconfig-r2311-20261208    clang-24   sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261208    clang-24
csky                  randconfig-2000-20261208    gcc-15.3.0
csky                  randconfig-2000-20261209    clang-24
csky                  randconfig-2001-20261208    clang-24
csky                  randconfig-2001-20261208    gcc-13.5.0
csky                  randconfig-2001-20261209    clang-24
csky                  randconfig-2002-20261208    gcc-10.5.0
csky                  randconfig-2002-20261209    gcc-11.5.0
csky                  randconfig-2003-20261208    gcc-10.5.0
csky                  randconfig-2003-20261209    gcc-11.5.0
csky                  randconfig-2200-20261208    gcc-13.5.0 smatch
csky                  randconfig-2200-20261209    gcc-12.5.0 smatch
csky                 randconfig-r2103-20261208    clang-24   cocci
csky                 randconfig-r2104-20261208    gcc-8.5.0  cocci
csky                 randconfig-r2106-20261208    gcc-10.5.0 cocci
csky                 randconfig-r2107-20261208    gcc-16.2.0 cocci
csky                 randconfig-r2107-20261209    clang-17   cocci
csky                 randconfig-r2109-20261208    gcc-16.2.0 cocci
csky                 randconfig-r2111-20261208    gcc-16.2.0 cocci
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    clang-24
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-2000-20261208    clang-24
hexagon               randconfig-2000-20261209    clang-24
hexagon               randconfig-2001-20261208    clang-19
hexagon               randconfig-2001-20261208    clang-24
hexagon               randconfig-2001-20261209    clang-24
hexagon               randconfig-2002-20261208    gcc-9.5.0
hexagon               randconfig-2002-20261209    gcc-11.5.0
hexagon               randconfig-2003-20261208    gcc-9.5.0
hexagon               randconfig-2003-20261209    gcc-11.5.0
hexagon               randconfig-2200-20261208    clang-24   smatch
hexagon               randconfig-2200-20261209    clang-24   smatch
hexagon              randconfig-r2105-20261208    gcc-8.5.0  cocci
hexagon              randconfig-r2110-20261208    clang-24   cocci
hexagon              randconfig-r2110-20261208    gcc-14     cocci
hexagon              randconfig-r2111-20261209    gcc-14     cocci
hexagon              randconfig-r2300-20261208    clang-24   sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261209    clang-22
i386        buildonly-randconfig-1001-20261209    clang-22
i386        buildonly-randconfig-1002-20261209    clang-22
i386        buildonly-randconfig-1003-20261209    clang-22
i386        buildonly-randconfig-1004-20261209    clang-22
i386        buildonly-randconfig-1005-20261209    clang-22
i386                                 defconfig    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-2000-20261208    clang-22
i386                  randconfig-2000-20261208    gcc-14
i386                  randconfig-2000-20261209    clang-22
i386                  randconfig-2001-20261208    gcc-14
i386                  randconfig-2001-20261209    clang-22
i386                  randconfig-2002-20261208    gcc-14
i386                  randconfig-2002-20261209    clang-22
i386                  randconfig-2003-20261208    clang-22
i386                  randconfig-2003-20261208    gcc-14
i386                  randconfig-2003-20261209    clang-22
i386                  randconfig-2004-20261208    gcc-14
i386                  randconfig-2004-20261209    clang-22
i386                  randconfig-2005-20261208    gcc-14
i386                  randconfig-2005-20261209    clang-22
i386                  randconfig-2006-20261208    clang-22
i386                  randconfig-2006-20261208    gcc-14
i386                  randconfig-2006-20261209    gcc-14
i386                  randconfig-2007-20261208    clang-22
i386                  randconfig-2007-20261208    gcc-14
i386                  randconfig-2007-20261209    gcc-14
i386                  randconfig-2008-20261208    gcc-14
i386                  randconfig-2008-20261209    gcc-14
i386                  randconfig-2009-20261208    clang-22
i386                  randconfig-2009-20261208    gcc-14
i386                  randconfig-2009-20261209    gcc-14
i386                  randconfig-2010-20261208    gcc-14
i386                  randconfig-2010-20261209    gcc-14
i386                  randconfig-2011-20261208    gcc-14
i386                  randconfig-2011-20261209    gcc-14
i386                  randconfig-2012-20261208    gcc-14
i386                  randconfig-2012-20261209    gcc-14
i386                  randconfig-2100-20261208    clang-22   cocci
i386                  randconfig-2100-20261208    clang-23   cocci
i386                  randconfig-2100-20261209    clang-22   cocci
i386                  randconfig-2101-20261208    clang-22   cocci
i386                  randconfig-2101-20261208    clang-23   cocci
i386                  randconfig-2101-20261209    clang-22   cocci
i386                  randconfig-2102-20261208    clang-22   cocci
i386                  randconfig-2102-20261208    clang-23   cocci
i386                  randconfig-2102-20261209    clang-22   cocci
i386                  randconfig-2103-20261208    clang-22   cocci
i386                  randconfig-2103-20261208    clang-23   cocci
i386                  randconfig-2103-20261209    clang-22   cocci
i386                  randconfig-2104-20261208    clang-22   cocci
i386                  randconfig-2104-20261208    clang-23   cocci
i386                  randconfig-2104-20261209    clang-22   cocci
i386                  randconfig-2105-20261208    clang-22   cocci
i386                  randconfig-2105-20261208    clang-23   cocci
i386                  randconfig-2105-20261209    clang-22   cocci
i386                  randconfig-2200-20261208    clang-22   smatch
i386                  randconfig-2200-20261208    clang-23   smatch
i386                  randconfig-2200-20261209    gcc-14     smatch
i386                  randconfig-2300-20261208    clang-22   sparse
i386                  randconfig-2300-20261208    gcc-12     sparse
i386                  randconfig-2300-20261209    clang-22   sparse
i386                  randconfig-2301-20261208    clang-22   sparse
i386                  randconfig-2301-20261208    gcc-14     sparse
i386                  randconfig-2301-20261209    clang-22   sparse
i386                  randconfig-2302-20261208    clang-22   sparse
i386                  randconfig-2302-20261208    gcc-14     sparse
i386                  randconfig-2302-20261209    clang-22   sparse
i386                 randconfig-r2110-20261208    clang-22   cocci
i386                 randconfig-r2111-20261208    clang-24   cocci
i386                 randconfig-r2301-20261208    gcc-14     sparse
i386                 randconfig-r2303-20261208    clang-23   sparse
i386                 randconfig-r2309-20261208    clang-22   sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-22
loongarch                            defconfig    clang-24
loongarch                 loongson32_defconfig    gcc-16.2.0
loongarch             randconfig-2000-20261208    clang-24
loongarch             randconfig-2000-20261208    gcc-16.2.0
loongarch             randconfig-2000-20261209    clang-19
loongarch             randconfig-2001-20261208    gcc-16.2.0
loongarch             randconfig-2001-20261209    clang-19
loongarch             randconfig-2002-20261208    gcc-9.5.0
loongarch             randconfig-2002-20261209    gcc-11.5.0
loongarch             randconfig-2003-20261208    gcc-9.5.0
loongarch             randconfig-2003-20261209    gcc-11.5.0
loongarch             randconfig-2200-20261208    clang-18   smatch
loongarch             randconfig-2200-20261208    clang-21   smatch
loongarch             randconfig-2200-20261209    gcc-15.3.0 smatch
loongarch            randconfig-r2102-20261208    gcc-13.5.0 cocci
loongarch            randconfig-r2103-20261208    gcc-13.5.0 cocci
loongarch            randconfig-r2108-20261208    gcc-14     cocci
loongarch            randconfig-r2301-20261209    gcc-11.5.0 sparse
loongarch            randconfig-r2303-20261208    clang-24   sparse
loongarch            randconfig-r2305-20261209    gcc-11.5.0 sparse
loongarch            randconfig-r2307-20261208    clang-24   sparse
loongarch            randconfig-r2308-20261208    gcc-13.5.0 sparse
loongarch            randconfig-r2310-20261208    gcc-11.5.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                          apollo_defconfig    clang-24
m68k                                 defconfig    clang-22
m68k                                 defconfig    clang-24
m68k                                 defconfig    gcc-16.2.0
m68k                         m5272c3_defconfig    clang-24
m68k                         m5272c3_defconfig    gcc-16.2.0
m68k                        m5282evb_defconfig    clang-24
m68k                        m5329evb_defconfig    gcc-16.2.0
m68k                         mvme147_defconfig    gcc-16.2.0
m68k                             q40_defconfig    clang-24
m68k                  randconfig-2000-20261208    gcc-8.5.0
m68k                  randconfig-2000-20261209    gcc-16.2.0
m68k                  randconfig-2001-20261208    gcc-8.5.0
m68k                  randconfig-2001-20261209    gcc-16.2.0
m68k                  randconfig-2200-20261208    gcc-8.5.0  smatch
m68k                  randconfig-2200-20261209    gcc-8.5.0  smatch
m68k                 randconfig-r2101-20261209    gcc-12.5.0 cocci
m68k                 randconfig-r2103-20261209    gcc-12.5.0 cocci
m68k                 randconfig-r2106-20261208    gcc-8.5.0  cocci
m68k                 randconfig-r2108-20261208    gcc-11.5.0 cocci
m68k                 randconfig-r2309-20261208    gcc-13.5.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-22
microblaze                           defconfig    clang-24
microblaze                           defconfig    gcc-16.2.0
microblaze                       mmu_defconfig    gcc-16.2.0
microblaze            randconfig-2000-20261208    gcc-8.5.0
microblaze            randconfig-2000-20261209    gcc-16.2.0
microblaze            randconfig-2001-20261208    gcc-8.5.0
microblaze            randconfig-2001-20261209    gcc-16.2.0
microblaze            randconfig-2200-20261208    gcc-9.5.0  smatch
microblaze            randconfig-2200-20261209    gcc-12.5.0 smatch
microblaze           randconfig-r2102-20261208    gcc-8.5.0  cocci
microblaze           randconfig-r2103-20261208    gcc-8.5.0  cocci
microblaze           randconfig-r2302-20261208    gcc-9.5.0  sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                         bcm47xx_defconfig    gcc-16.2.0
mips                         bcm63xx_defconfig    gcc-16.2.0
mips                          bigsur_defconfig    gcc-16.2.0
mips                       bmips_stb_defconfig    clang-17
mips                          cobalt_defconfig    gcc-16.2.0
mips                      decstation_defconfig    gcc-16.2.0
mips                       fuloong2e_defconfig    gcc-16.2.0
mips                            ip28_defconfig    gcc-16.2.0
mips                            jazz_defconfig    gcc-16.2.0
mips                        lemote2f_defconfig    clang-24
mips                      loongson2k_defconfig    gcc-16.2.0
mips                         maltaup_defconfig    gcc-16.2.0
mips                       pic32mzda_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261208    clang-22
mips                  randconfig-2000-20261208    gcc-15.3.0
mips                  randconfig-2000-20261209    gcc-10.5.0
mips                  randconfig-2001-20261208    gcc-15.3.0
mips                  randconfig-2001-20261209    gcc-10.5.0
mips                  randconfig-2002-20261208    clang-24
mips                  randconfig-2002-20261208    gcc-15.3.0
mips                  randconfig-2002-20261209    gcc-10.5.0
mips                  randconfig-2200-20261208    clang-17   smatch
mips                  randconfig-2200-20261208    clang-24   smatch
mips                  randconfig-2200-20261209    clang-17   smatch
mips                 randconfig-r2101-20261208    gcc-13.5.0 cocci
mips                 randconfig-r2102-20261209    clang-22   cocci
mips                 randconfig-r2104-20261208    clang-24   cocci
mips                 randconfig-r2308-20261208    clang-24   sparse
mips                 randconfig-r2309-20261208    clang-24   sparse
nios2                          3c120_defconfig    clang-24
nios2                             alldefconfig    gcc-16.2.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-22
nios2                                defconfig    clang-24
nios2                                defconfig    gcc-11.5.0
nios2                 randconfig-2000-20261208    gcc-16.2.0
nios2                 randconfig-2000-20261208    gcc-8.5.0
nios2                 randconfig-2000-20261209    clang-19
nios2                 randconfig-2001-20261208    gcc-11.5.0
nios2                 randconfig-2001-20261208    gcc-16.2.0
nios2                 randconfig-2001-20261209    clang-19
nios2                 randconfig-2002-20261208    gcc-9.5.0
nios2                 randconfig-2002-20261209    gcc-11.5.0
nios2                 randconfig-2003-20261208    gcc-9.5.0
nios2                 randconfig-2003-20261209    gcc-11.5.0
nios2                 randconfig-2200-20261208    gcc-11.5.0 smatch
nios2                 randconfig-2200-20261209    gcc-8.5.0  smatch
nios2                randconfig-r2100-20261208    clang-24   cocci
nios2                randconfig-r2105-20261208    gcc-8.5.0  cocci
nios2                randconfig-r2105-20261209    gcc-12.5.0 cocci
nios2                randconfig-r2108-20261208    gcc-16.2.0 cocci
nios2                randconfig-r2109-20261208    gcc-14     cocci
nios2                randconfig-r2109-20261209    clang-20   cocci
nios2                randconfig-r2311-20261208    gcc-11.5.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc          de0_nano_multicore_defconfig    gcc-16.2.0
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261208    gcc-15.3.0
openrisc              randconfig-2000-20261209    gcc-10.5.0
openrisc              randconfig-2001-20261208    gcc-13.5.0
openrisc              randconfig-2001-20261208    gcc-15.3.0
openrisc              randconfig-2001-20261209    gcc-10.5.0
openrisc              randconfig-2002-20261208    gcc-15.3.0
openrisc              randconfig-2002-20261209    gcc-10.5.0
openrisc              randconfig-2200-20261208    gcc-13.5.0 smatch
openrisc              randconfig-2200-20261209    gcc-12.5.0 smatch
openrisc             randconfig-r2104-20261209    clang-22   cocci
openrisc             randconfig-r2306-20261208    gcc-13.5.0 sparse
openrisc             randconfig-r2309-20261208    gcc-11.5.0 sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                 generic-32bit_defconfig    gcc-16.2.0
parisc                randconfig-2000-20261208    gcc-16.2.0
parisc                randconfig-2000-20261208    gcc-8.5.0
parisc                randconfig-2000-20261209    clang-19
parisc                randconfig-2001-20261208    gcc-11.5.0
parisc                randconfig-2001-20261208    gcc-16.2.0
parisc                randconfig-2001-20261209    clang-19
parisc                randconfig-2002-20261208    gcc-13.5.0
parisc                randconfig-2002-20261209    gcc-12.5.0
parisc                randconfig-2003-20261208    gcc-13.5.0
parisc                randconfig-2003-20261209    gcc-12.5.0
parisc                randconfig-2200-20261208    gcc-8.5.0  smatch
parisc                randconfig-2200-20261209    gcc-8.5.0  smatch
parisc               randconfig-r2105-20261208    clang-24   cocci
parisc               randconfig-r2106-20261208    gcc-16.2.0 cocci
parisc               randconfig-r2304-20261209    gcc-11.5.0 sparse
parisc               randconfig-r2306-20261208    gcc-16.2.0 sparse
parisc64                             defconfig    clang-22
parisc64                             defconfig    clang-24
parisc64                             defconfig    gcc-16.2.0
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                      asp8347_defconfig    clang-24
powerpc                       bamboo_defconfig    gcc-16.2.0
powerpc                       cm5200_defconfig    clang-24
powerpc                      ksi8560_defconfig    gcc-16.2.0
powerpc                    microwatt_defconfig    gcc-16.2.0
powerpc                      mpc512x_defconfig    clang-24
powerpc                  mpc837x_rdb_defconfig    gcc-16.2.0
powerpc                   mpc885_ads_defconfig    gcc-16.2.0
powerpc                       ppc6xx_defconfig    gcc-16.2.0
powerpc               randconfig-2000-20261208    clang-24
powerpc               randconfig-2000-20261208    gcc-10.5.0
powerpc               randconfig-2000-20261209    gcc-13.5.0
powerpc               randconfig-2001-20261208    clang-24
powerpc               randconfig-2001-20261209    gcc-13.5.0
powerpc               randconfig-2002-20261208    clang-17
powerpc               randconfig-2002-20261208    clang-24
powerpc               randconfig-2002-20261209    gcc-13.5.0
powerpc               randconfig-2003-20261208    gcc-13.5.0
powerpc               randconfig-2003-20261209    gcc-12.5.0
powerpc               randconfig-2004-20261208    gcc-13.5.0
powerpc               randconfig-2004-20261209    gcc-12.5.0
powerpc               randconfig-2200-20261208    gcc-12.5.0 smatch
powerpc               randconfig-2200-20261209    gcc-9.5.0  smatch
powerpc              randconfig-r2101-20261208    gcc-8.5.0  cocci
powerpc              randconfig-r2102-20261208    clang-24   cocci
powerpc              randconfig-r2107-20261209    clang-20   cocci
powerpc              randconfig-r2108-20261208    clang-24   cocci
powerpc              randconfig-r2108-20261209    clang-20   cocci
powerpc              randconfig-r2109-20261209    clang-17   cocci
powerpc              randconfig-r2111-20261208    clang-24   cocci
powerpc              randconfig-r2303-20261208    gcc-14.4.0 sparse
powerpc              randconfig-r2307-20261208    gcc-13.5.0 sparse
powerpc              randconfig-r2311-20261208    clang-24   sparse
powerpc              randconfig-r2311-20261208    gcc-13.5.0 sparse
powerpc                      tqm8540_defconfig    gcc-16.2.0
powerpc                      tqm8555_defconfig    gcc-16.2.0
powerpc                       tqm8xx_defconfig    gcc-16.2.0
powerpc64             randconfig-2000-20261208    clang-24
powerpc64             randconfig-2000-20261209    gcc-13.5.0
powerpc64             randconfig-2001-20261208    clang-17
powerpc64             randconfig-2001-20261208    clang-24
powerpc64             randconfig-2001-20261209    gcc-13.5.0
powerpc64             randconfig-2002-20261208    clang-19
powerpc64             randconfig-2002-20261208    clang-24
powerpc64             randconfig-2002-20261209    gcc-13.5.0
powerpc64             randconfig-2003-20261208    gcc-13.5.0
powerpc64             randconfig-2003-20261209    gcc-12.5.0
powerpc64             randconfig-2004-20261208    gcc-13.5.0
powerpc64             randconfig-2004-20261209    gcc-12.5.0
powerpc64             randconfig-2200-20261208    gcc-10.5.0 smatch
powerpc64             randconfig-2200-20261209    clang-22   smatch
powerpc64             randconfig-2200-20261209    clang-24   smatch
powerpc64            randconfig-r2100-20261208    gcc-8.5.0  cocci
powerpc64            randconfig-r2101-20261208    gcc-14     cocci
powerpc64            randconfig-r2301-20261208    gcc-14.4.0 sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-2000-20261208    clang-17
riscv                 randconfig-2000-20261208    clang-24
riscv                 randconfig-2000-20261209    clang-24
riscv                 randconfig-2001-20261208    clang-17
riscv                 randconfig-2001-20261208    clang-24
riscv                 randconfig-2001-20261209    clang-24
riscv                 randconfig-2002-20261208    clang-17
riscv                 randconfig-2002-20261208    clang-24
riscv                 randconfig-2002-20261209    clang-24
riscv                 randconfig-2003-20261208    clang-17
riscv                 randconfig-2003-20261208    clang-24
riscv                 randconfig-2003-20261209    clang-24
riscv                 randconfig-2004-20261208    clang-17
riscv                 randconfig-2004-20261208    clang-24
riscv                 randconfig-2004-20261209    clang-24
riscv                 randconfig-2005-20261208    clang-17
riscv                 randconfig-2005-20261208    clang-24
riscv                 randconfig-2005-20261209    clang-24
riscv                 randconfig-2006-20261208    gcc-10.5.0
riscv                 randconfig-2006-20261208    gcc-11.5.0
riscv                 randconfig-2006-20261209    gcc-16.2.0
riscv                 randconfig-2007-20261208    gcc-11.5.0
riscv                 randconfig-2007-20261208    gcc-12.5.0
riscv                 randconfig-2007-20261209    gcc-16.2.0
riscv                 randconfig-2200-20261208    gcc-12.5.0 smatch
riscv                 randconfig-2200-20261209    clang-17   smatch
riscv                 randconfig-2200-20261209    clang-24   smatch
riscv                randconfig-r2102-20261209    gcc-12.5.0 cocci
riscv                randconfig-r2107-20261208    gcc-10.5.0 cocci
riscv                randconfig-r2108-20261208    clang-24   cocci
riscv                randconfig-r2110-20261208    clang-24   cocci
riscv                randconfig-r2111-20261208    gcc-10.5.0 cocci
riscv                randconfig-r2302-20261208    clang-24   sparse
riscv                randconfig-r2304-20261208    gcc-14.4.0 sparse
riscv                randconfig-r2305-20261208    clang-19   sparse
riscv                randconfig-r2310-20261208    gcc-13.5.0 sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    clang-18
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-2000-20261208    clang-17
s390                  randconfig-2000-20261208    clang-24
s390                  randconfig-2000-20261209    gcc-13.5.0
s390                  randconfig-2001-20261208    clang-17
s390                  randconfig-2001-20261208    clang-24
s390                  randconfig-2001-20261209    gcc-13.5.0
s390                  randconfig-2002-20261208    clang-17
s390                  randconfig-2002-20261208    clang-24
s390                  randconfig-2002-20261209    gcc-13.5.0
s390                  randconfig-2003-20261208    clang-17
s390                  randconfig-2003-20261208    clang-24
s390                  randconfig-2003-20261209    gcc-13.5.0
s390                  randconfig-2004-20261208    clang-17
s390                  randconfig-2004-20261208    clang-24
s390                  randconfig-2004-20261209    gcc-13.5.0
s390                  randconfig-2005-20261208    clang-17
s390                  randconfig-2005-20261208    clang-22
s390                  randconfig-2005-20261208    clang-24
s390                  randconfig-2005-20261209    gcc-13.5.0
s390                  randconfig-2006-20261208    clang-21
s390                  randconfig-2006-20261208    gcc-11.5.0
s390                  randconfig-2006-20261209    gcc-16.2.0
s390                  randconfig-2007-20261208    gcc-11.5.0
s390                  randconfig-2007-20261208    gcc-8.5.0
s390                  randconfig-2007-20261209    gcc-16.2.0
s390                  randconfig-2200-20261208    clang-17   smatch
s390                  randconfig-2200-20261208    clang-24   smatch
s390                  randconfig-2200-20261209    clang-24   smatch
s390                 randconfig-r2103-20261208    gcc-14     cocci
s390                 randconfig-r2103-20261209    clang-22   cocci
s390                 randconfig-r2104-20261208    gcc-13.5.0 cocci
s390                 randconfig-r2105-20261209    clang-22   cocci
s390                 randconfig-r2106-20261208    clang-24   cocci
s390                 randconfig-r2106-20261209    gcc-14     cocci
s390                 randconfig-r2108-20261208    gcc-10.5.0 cocci
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                                   defconfig    gcc-16.2.0
sh                         dreamcast_defconfig    gcc-16.2.0
sh                                j2_defconfig    gcc-16.2.0
sh                           kfr2r09_defconfig    gcc-16.2.0
sh                           lboxre2_defconfig    gcc-16.2.0
sh                      magicpanelr2_defconfig    gcc-16.2.0
sh                             migor_defconfig    gcc-16.2.0
sh                    randconfig-2000-20261208    gcc-11.5.0
sh                    randconfig-2000-20261209    gcc-14.4.0
sh                    randconfig-2001-20261208    gcc-11.5.0
sh                    randconfig-2001-20261209    gcc-14.4.0
sh                    randconfig-2002-20261208    gcc-11.5.0
sh                    randconfig-2002-20261209    gcc-14.4.0
sh                    randconfig-2003-20261208    gcc-11.5.0
sh                    randconfig-2003-20261209    gcc-14.4.0
sh                    randconfig-2004-20261208    gcc-11.5.0
sh                    randconfig-2004-20261209    gcc-14.4.0
sh                    randconfig-2005-20261208    gcc-11.5.0
sh                    randconfig-2005-20261209    gcc-14.4.0
sh                    randconfig-2006-20261208    gcc-11.5.0
sh                    randconfig-2006-20261209    gcc-16.2.0
sh                    randconfig-2007-20261208    gcc-11.5.0
sh                    randconfig-2007-20261208    gcc-9.5.0
sh                    randconfig-2007-20261209    gcc-16.2.0
sh                    randconfig-2200-20261208    gcc-13.5.0 smatch
sh                    randconfig-2200-20261209    gcc-12.5.0 smatch
sh                   randconfig-r2100-20261208    gcc-13.5.0 cocci
sh                   randconfig-r2105-20261208    gcc-13.5.0 cocci
sh                   randconfig-r2106-20261209    clang-20   cocci
sh                   randconfig-r2107-20261208    gcc-14     cocci
sh                   randconfig-r2111-20261208    clang-24   cocci
sh                   randconfig-r2111-20261208    gcc-16.2.0 cocci
sh                   randconfig-r2305-20261208    gcc-14.4.0 sparse
sh                           sdk7780_defconfig    clang-24
sh                           sdk7786_defconfig    gcc-16.2.0
sh                            se7343_defconfig    gcc-16.2.0
sh                            se7721_defconfig    clang-24
sh                            se7722_defconfig    gcc-16.2.0
sh                            se7751_defconfig    gcc-16.2.0
sh                      sh7710voipgw_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261208    clang-17
sparc                 randconfig-2000-20261208    clang-20
sparc                 randconfig-2000-20261208    gcc-15.3.0
sparc                 randconfig-2000-20261209    gcc-14
sparc                 randconfig-2001-20261208    clang-17
sparc                 randconfig-2001-20261208    clang-20
sparc                 randconfig-2001-20261208    gcc-13.5.0
sparc                 randconfig-2001-20261209    gcc-14
sparc                 randconfig-2002-20261208    gcc-11.5.0
sparc                 randconfig-2002-20261209    gcc-10.5.0
sparc                 randconfig-2003-20261208    gcc-11.5.0
sparc                 randconfig-2003-20261208    gcc-8.5.0
sparc                 randconfig-2003-20261209    gcc-10.5.0
sparc                 randconfig-2200-20261208    gcc-16.2.0 smatch
sparc                 randconfig-2200-20261209    gcc-8.5.0  smatch
sparc                randconfig-r2110-20261208    gcc-10.5.0 cocci
sparc                randconfig-r2300-20261208    gcc-14.4.0 sparse
sparc                randconfig-r2304-20261208    gcc-8.5.0  sparse
sparc                randconfig-r2307-20261208    gcc-11.5.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    clang-24
sparc64                              defconfig    gcc-14
sparc64               randconfig-2000-20261208    clang-17
sparc64               randconfig-2000-20261208    clang-20
sparc64               randconfig-2000-20261208    gcc-8.5.0
sparc64               randconfig-2000-20261209    gcc-14
sparc64               randconfig-2001-20261208    clang-17
sparc64               randconfig-2001-20261208    clang-20
sparc64               randconfig-2001-20261208    gcc-16.2.0
sparc64               randconfig-2001-20261209    gcc-14
sparc64               randconfig-2002-20261208    gcc-10.5.0
sparc64               randconfig-2002-20261208    gcc-11.5.0
sparc64               randconfig-2002-20261209    gcc-10.5.0
sparc64               randconfig-2003-20261208    gcc-11.5.0
sparc64               randconfig-2003-20261208    gcc-8.5.0
sparc64               randconfig-2003-20261209    gcc-10.5.0
sparc64               randconfig-2200-20261208    clang-24   smatch
sparc64               randconfig-2200-20261209    clang-20   smatch
sparc64              randconfig-r2100-20261209    gcc-12.5.0 cocci
sparc64              randconfig-r2102-20261208    gcc-8.5.0  cocci
sparc64              randconfig-r2109-20261208    gcc-10.5.0 cocci
sparc64              randconfig-r2110-20261209    clang-20   cocci
sparc64              randconfig-r2305-20261208    clang-24   sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    clang-24
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-2000-20261208    clang-17
um                    randconfig-2000-20261208    clang-20
um                    randconfig-2000-20261208    clang-24
um                    randconfig-2000-20261209    gcc-14
um                    randconfig-2001-20261208    clang-17
um                    randconfig-2001-20261208    clang-20
um                    randconfig-2001-20261209    gcc-14
um                    randconfig-2002-20261208    gcc-11.5.0
um                    randconfig-2002-20261208    gcc-14
um                    randconfig-2002-20261209    gcc-10.5.0
um                    randconfig-2003-20261208    clang-24
um                    randconfig-2003-20261208    gcc-11.5.0
um                    randconfig-2003-20261209    gcc-10.5.0
um                    randconfig-2200-20261208    gcc-14     smatch
um                    randconfig-2200-20261209    gcc-14     smatch
um                   randconfig-r2100-20261208    gcc-14     cocci
um                   randconfig-r2101-20261208    gcc-8.5.0  cocci
um                   randconfig-r2102-20261208    gcc-8.5.0  cocci
um                   randconfig-r2104-20261208    gcc-8.5.0  cocci
um                   randconfig-r2107-20261208    gcc-16.2.0 cocci
um                   randconfig-r2108-20261208    clang-24   cocci
um                   randconfig-r2111-20261208    gcc-14     cocci
um                   randconfig-r2306-20261208    clang-24   sparse
um                   randconfig-r2308-20261208    clang-17   sparse
um                            x86_64_defconfig    clang-24
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261209    clang-22
x86_64      buildonly-randconfig-1001-20261209    clang-22
x86_64      buildonly-randconfig-1002-20261209    clang-22
x86_64      buildonly-randconfig-1003-20261209    clang-22
x86_64      buildonly-randconfig-1004-20261209    clang-22
x86_64      buildonly-randconfig-1005-20261209    clang-22
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                                   kexec    clang-23
x86_64                randconfig-2000-20261208    clang-22
x86_64                randconfig-2000-20261208    clang-23
x86_64                randconfig-2000-20261208    gcc-14
x86_64                randconfig-2000-20261209    gcc-14
x86_64                randconfig-2001-20261208    clang-22
x86_64                randconfig-2001-20261208    clang-23
x86_64                randconfig-2001-20261208    gcc-14
x86_64                randconfig-2001-20261209    gcc-14
x86_64                randconfig-2002-20261208    clang-22
x86_64                randconfig-2002-20261208    clang-23
x86_64                randconfig-2002-20261209    gcc-14
x86_64                randconfig-2003-20261208    clang-22
x86_64                randconfig-2003-20261208    clang-23
x86_64                randconfig-2003-20261209    gcc-14
x86_64                randconfig-2004-20261208    clang-22
x86_64                randconfig-2004-20261208    clang-23
x86_64                randconfig-2004-20261209    gcc-14
x86_64                randconfig-2005-20261208    clang-22
x86_64                randconfig-2005-20261208    clang-23
x86_64                randconfig-2005-20261209    gcc-14
x86_64                randconfig-2006-20261208    clang-22
x86_64                randconfig-2006-20261208    clang-23
x86_64                randconfig-2006-20261209    gcc-12
x86_64                randconfig-2007-20261208    clang-22
x86_64                randconfig-2007-20261208    clang-23
x86_64                randconfig-2007-20261209    gcc-12
x86_64                randconfig-2008-20261208    clang-22
x86_64                randconfig-2008-20261208    clang-23
x86_64                randconfig-2008-20261209    gcc-12
x86_64                randconfig-2009-20261208    clang-22
x86_64                randconfig-2009-20261208    clang-23
x86_64                randconfig-2009-20261209    gcc-12
x86_64                randconfig-2010-20261208    clang-22
x86_64                randconfig-2010-20261208    clang-23
x86_64                randconfig-2010-20261208    gcc-14
x86_64                randconfig-2010-20261209    gcc-12
x86_64                randconfig-2011-20261208    clang-22
x86_64                randconfig-2011-20261208    clang-23
x86_64                randconfig-2011-20261209    gcc-12
x86_64                randconfig-2100-20261208    gcc-14     cocci
x86_64                randconfig-2100-20261209    gcc-13     cocci
x86_64                randconfig-2101-20261208    clang-22   cocci
x86_64                randconfig-2101-20261208    gcc-14     cocci
x86_64                randconfig-2101-20261209    gcc-13     cocci
x86_64                randconfig-2102-20261208    gcc-14     cocci
x86_64                randconfig-2102-20261209    gcc-13     cocci
x86_64                randconfig-2103-20261208    clang-22   cocci
x86_64                randconfig-2103-20261208    gcc-14     cocci
x86_64                randconfig-2103-20261209    gcc-13     cocci
x86_64                randconfig-2104-20261208    gcc-14     cocci
x86_64                randconfig-2104-20261209    gcc-13     cocci
x86_64                randconfig-2105-20261208    gcc-14     cocci
x86_64                randconfig-2105-20261209    gcc-13     cocci
x86_64                randconfig-2200-20261208    gcc-14     smatch
x86_64                randconfig-2200-20261209    gcc-14     smatch
x86_64                randconfig-2300-20261208    clang-22   sparse
x86_64                randconfig-2300-20261208    clang-23   sparse
x86_64                randconfig-2300-20261209    clang-22   sparse
x86_64                randconfig-2301-20261208    clang-22   sparse
x86_64                randconfig-2301-20261208    gcc-14     sparse
x86_64                randconfig-2301-20261209    clang-22   sparse
x86_64                randconfig-2302-20261208    clang-22   sparse
x86_64                randconfig-2302-20261208    clang-23   sparse
x86_64                randconfig-2302-20261209    clang-22   sparse
x86_64               randconfig-r2101-20261209    clang-22   cocci
x86_64               randconfig-r2105-20261208    gcc-14     cocci
x86_64               randconfig-r2106-20261208    clang-24   cocci
x86_64               randconfig-r2109-20261209    gcc-14     cocci
x86_64               randconfig-r2111-20261209    clang-17   cocci
x86_64               randconfig-r2111-20261209    clang-20   cocci
x86_64                                rhel-9.4    clang-22
x86_64                                rhel-9.4    clang-23
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    clang-23
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                           rhel-9.4-func    clang-23
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                     rhel-9.4-kselftests    clang-23
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    clang-23
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    clang-23
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-23
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                   nommu_kc705_defconfig    clang-17
xtensa                randconfig-2000-20261208    clang-24
xtensa                randconfig-2000-20261208    gcc-8.5.0
xtensa                randconfig-2000-20261209    clang-24
xtensa                randconfig-2001-20261208    clang-24
xtensa                randconfig-2001-20261208    gcc-8.5.0
xtensa                randconfig-2001-20261209    clang-24
xtensa                randconfig-2002-20261208    gcc-11.5.0
xtensa                randconfig-2002-20261208    gcc-13.5.0
xtensa                randconfig-2002-20261209    gcc-10.5.0
xtensa                randconfig-2003-20261208    gcc-11.5.0
xtensa                randconfig-2003-20261209    gcc-10.5.0
xtensa                randconfig-2200-20261208    gcc-11.5.0 smatch
xtensa                randconfig-2200-20261209    gcc-10.5.0 smatch
xtensa               randconfig-r2100-20261209    clang-22   cocci
xtensa               randconfig-r2101-20261208    clang-24   cocci
xtensa               randconfig-r2103-20261208    gcc-8.5.0  cocci
xtensa               randconfig-r2106-20261208    clang-24   cocci
xtensa               randconfig-r2107-20261209    gcc-14     cocci
xtensa               randconfig-r2109-20261208    clang-24   cocci
xtensa               randconfig-r2302-20261208    gcc-14.4.0 sparse
xtensa               randconfig-r2302-20261209    gcc-11.5.0 sparse
xtensa               randconfig-r2306-20261208    gcc-11.5.0 sparse
xtensa               randconfig-r2308-20261208    gcc-11.5.0 sparse
xtensa                     xip_kc705_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
