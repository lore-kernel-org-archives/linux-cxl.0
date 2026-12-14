Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274076;
	b=vdAMrsWCew1lDPLvgE97z76f0aCIIngrF6w2TgJIcuqDDxjmbdlKPfsIcJEgihorGA53
	 cnHIYdy4s/1DxhxS6M6U1IZPbRSycMP59C97z8gVtrBL5jxI1x78vf/FesfB73nJNEVKK
	 7ppTIeWo4zYp+k4SoPL5+AD6cSRrprSjxxoVVI0uauaoKoE6sfEMNKkTlQMEp0102Jbk+
	 r3JN744Co2pCh5Gz9TJ7TKMiOzjDA7Y8O8ghc/myNB1PrUvxQdqSunmKp5mp951+5qa8R
	 F7pzBC5Ldkw2Ody+UP48xbcZAsuHJuab9glNq4a4mpwarclKzsiUeQCh2YV1VjtLDxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274076;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=S2BdoHaDJIu7/diIHznJPPuWTBFw01HijVF2CUvkpmU=;
	b=GAiqfwE0vHL5d1+EOUXpTqbemlm/oP3Lw1M+Qs3vat6mPq9Kxyk7SDcNwRY0dIdYCEh1
	 iWRtCSg5UwWFI4T5LTwkJjY7t9VIcoSVn/IUYZ+f/DQYTIlNcO/horjbHRhoS4TYk5icn
	 J9uxXSYOZ85OEIV3GmXmZscRs+8VTiNKzif9wJvu6PWLJqExjutoy0GyQ0bdu0AtXmAa8
	 lQt1Cpol4be9y9Zu6cWvVndZI1orD0ILHm5zbKmYry8mCUyrp6+hkBqNXeptg0Z/hwsy5
	 FRGjGxPIY6ZG+5hinYdcqOqkkqA8u+BiEdVR5Dginw2xfQs7xwhe/V/f0crTfE2IDjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lxSpvc+0;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC5D6606A31F
	for <linux-cxl@vger.kernel.org>; Mon, 14 Dec 2026 18:47:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC5D6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lxSpvc+0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797274076; x=1828810076;
  h=date:from:to:cc:subject:message-id;
  bh=fVWhvYdX0vohpjZ/HE9jL8398BJfC74xtDsPbXZZIo8=;
  b=lxSpvc+0esJvF/M/eU8zDIsLSgmFmNXCTG++if/8JgqlPUaT35+dRhfU
   BRDT5kdncscDW8FNQlSMzOHACazNn81qLKXUsJHQHY8Mzvzc3mVtqHHUb
   9yczYCCoDr7RMGv/p05pNvnCECTq+BvYqpqSCMHDyArg4I8VnBwSQBdmg
   xVszEuvnpRaFgAooHsOAECCI/2x/fwCZonX95T76GuSMFWHMdSzhUZ9F1
   JsJ4T0pLsdePYl64pAJuW7UhK2q4Pzhl8VpKsZPVoFrE2axvVrYPYX/rV
   Vsor3VjfKmZYNsEHQuJf9ej/rT92m4hv1p7WJuAFRbXYRtMblDoU7FrPl
   w==;
X-CSE-ConnectionGUID: yhuJmvaVSsWpfyWxRjMH3w==
X-CSE-MsgGUID: Vk1RJgCiS/ubP6Qul6IhCQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="1072613"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="1072613"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 10:47:56 -0800
X-CSE-ConnectionGUID: jIQUSuXWSJir4c4vqwh2wA==
X-CSE-MsgGUID: vpUP6haIRPOec7fCFZHSqA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16931303"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa007.fm.intel.com with ESMTP; 14 Dec 2026 10:47:54 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdB5T-00000000HWB-28hK;
	Mon, 14 Dec 2026 18:47:51 +0000
Date: Tue, 15 Dec 2026 02:47:43 +0800
From: kernel test robot <lkp@intel.com>
To: Dave Jiang <dave.jiang@intel.com>
Cc: Alison Schofield <alison.schofield@intel.com>,
 linux-cxl@vger.kernel.org
Subject: [cxl:next] BUILD SUCCESS
 6b178a07f250df126d1d2f156e6918d6bf166321
Message-ID: <20261215024743.zf0tEx8b-lkp@intel.com>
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
branch HEAD: 6b178a07f250df126d1d2f156e6918d6bf166321  Merge branch 'for-7.5/cxl-fixes' into cxl-for-next

elapsed time: 1532m

configs tested: 709
configs skipped: 7

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                      alldefconfig    gcc-16.2.0
alpha                         defconfig    gcc-16.2.0
alpha          randconfig-2000-20261213    gcc-15.3.0
alpha          randconfig-2000-20261214    gcc-13.5.0
alpha          randconfig-2001-20261213    gcc-15.3.0
alpha          randconfig-2001-20261214    gcc-13.5.0
alpha          randconfig-2200-20261213    gcc-15.3.0 smatch
alpha          randconfig-2200-20261214    gcc-12.5.0 smatch
alpha         randconfig-r2109-20261213    gcc-8.5.0  cocci
alpha         randconfig-r2109-20261214    gcc-14.4.0 cocci
alpha         randconfig-r2110-20261213    clang-23   cocci
alpha         randconfig-r2110-20261214    clang-18   cocci
alpha         randconfig-r2111-20261214    gcc-14.4.0 cocci
alpha         randconfig-r2301-20261213    clang-17   sparse
alpha         randconfig-r2303-20261213    gcc-12.5.0 sparse
alpha         randconfig-r2306-20261214    gcc-16.2.0 sparse
alpha         randconfig-r2307-20261214    gcc-16.2.0 sparse
alpha         randconfig-r2308-20261214    gcc-16.2.0 sparse
alpha         randconfig-r2309-20261214    clang-24   sparse
alpha         randconfig-r2310-20261213    clang-23   sparse
alpha         randconfig-r2311-20261214    gcc-16.2.0 sparse
arc                axs103_smp_defconfig    gcc-16.2.0
arc                           defconfig    gcc-16.2.0
arc                  nsimosci_defconfig    gcc-16.2.0
arc           nsimosci_hs_smp_defconfig    gcc-16.2.0
arc            randconfig-2000-20261213    gcc-11.5.0
arc            randconfig-2000-20261214    gcc-8.5.0
arc            randconfig-2001-20261213    gcc-11.5.0
arc            randconfig-2001-20261214    gcc-8.5.0
arc            randconfig-2002-20261213    gcc-11.5.0
arc            randconfig-2002-20261214    gcc-8.5.0
arc            randconfig-2003-20261213    gcc-11.5.0
arc            randconfig-2003-20261214    gcc-8.5.0
arc            randconfig-2004-20261213    gcc-11.5.0
arc            randconfig-2004-20261214    gcc-8.5.0
arc            randconfig-2005-20261213    gcc-11.5.0
arc            randconfig-2005-20261214    gcc-8.5.0
arc            randconfig-2006-20261213    clang-24
arc            randconfig-2006-20261214    gcc-8.5.0
arc            randconfig-2007-20261213    clang-24
arc            randconfig-2007-20261214    gcc-8.5.0
arc            randconfig-2200-20261213    gcc-15.3.0 smatch
arc            randconfig-2200-20261214    gcc-16.2.0 smatch
arc           randconfig-r2104-20261214    gcc-11.5.0 cocci
arc           randconfig-r2104-20261214    gcc-9.5.0  cocci
arc           randconfig-r2106-20261213    clang-23   cocci
arc           randconfig-r2300-20261213    gcc-12.5.0 sparse
arc           randconfig-r2301-20261213    gcc-14.4.0 sparse
arc           randconfig-r2303-20261213    gcc-14.4.0 sparse
arc           randconfig-r2305-20261214    clang-24   sparse
arc           randconfig-r2306-20261214    gcc-14     sparse
arc           randconfig-r2310-20261213    clang-24   sparse
arm               davinci_all_defconfig    gcc-16.2.0
arm                           defconfig    gcc-16.2.0
arm                    exynos_defconfig    clang-24
arm                     h3600_defconfig    clang-20
arm                     h3600_defconfig    gcc-16.2.0
arm                 imx_v6_v7_defconfig    gcc-16.2.0
arm                  keystone_defconfig    clang-20
arm                  keystone_defconfig    clang-22
arm                   lpc18xx_defconfig    gcc-16.2.0
arm                 multi_v4t_defconfig    clang-24
arm                  multi_v5_defconfig    clang-22
arm                  multi_v5_defconfig    gcc-16.2.0
arm                   mv78xx0_defconfig    gcc-16.2.0
arm                    pxa3xx_defconfig    gcc-16.2.0
arm            randconfig-2000-20261213    gcc-12.5.0
arm            randconfig-2000-20261214    gcc-11.5.0
arm            randconfig-2001-20261213    gcc-12.5.0
arm            randconfig-2001-20261214    gcc-11.5.0
arm            randconfig-2002-20261213    gcc-12.5.0
arm            randconfig-2002-20261214    gcc-11.5.0
arm            randconfig-2003-20261213    clang-24
arm            randconfig-2003-20261214    gcc-8.5.0
arm            randconfig-2004-20261213    clang-24
arm            randconfig-2004-20261214    gcc-8.5.0
arm            randconfig-2005-20261213    clang-24
arm            randconfig-2005-20261214    gcc-8.5.0
arm            randconfig-2006-20261213    clang-24
arm            randconfig-2006-20261214    gcc-8.5.0
arm            randconfig-2200-20261213    gcc-13.5.0 smatch
arm            randconfig-2200-20261214    gcc-8.5.0  smatch
arm           randconfig-r2104-20261214    clang-24   cocci
arm           randconfig-r2105-20261214    gcc-16.2.0 cocci
arm           randconfig-r2106-20261214    gcc-9.5.0  cocci
arm           randconfig-r2107-20261213    gcc-11.5.0 cocci
arm           randconfig-r2108-20261214    clang-23   cocci
arm           randconfig-r2304-20261214    clang-24   sparse
arm           randconfig-r2305-20261213    clang-17   sparse
arm           randconfig-r2309-20261213    clang-24   sparse
arm           randconfig-r2309-20261213    gcc-12     sparse
arm64                         defconfig    clang-17
arm64                         defconfig    gcc-16.2.0
arm64          randconfig-2000-20261213    gcc-12.5.0
arm64          randconfig-2000-20261214    gcc-11.5.0
arm64          randconfig-2001-20261213    gcc-12.5.0
arm64          randconfig-2001-20261214    gcc-11.5.0
arm64          randconfig-2002-20261213    gcc-12.5.0
arm64          randconfig-2002-20261214    gcc-11.5.0
arm64          randconfig-2003-20261213    gcc-11.5.0
arm64          randconfig-2003-20261214    gcc-16.2.0
arm64          randconfig-2004-20261213    gcc-11.5.0
arm64          randconfig-2004-20261214    gcc-16.2.0
arm64          randconfig-2005-20261213    gcc-11.5.0
arm64          randconfig-2005-20261214    gcc-16.2.0
arm64          randconfig-2006-20261213    gcc-11.5.0
arm64          randconfig-2006-20261214    gcc-16.2.0
arm64          randconfig-2200-20261213    gcc-16.2.0 smatch
arm64          randconfig-2200-20261214    gcc-8.5.0  smatch
arm64         randconfig-r2103-20261214    gcc-11.5.0 cocci
arm64         randconfig-r2108-20261213    gcc-8.5.0  cocci
arm64         randconfig-r2108-20261214    clang-18   cocci
arm64         randconfig-r2108-20261214    gcc-9.5.0  cocci
arm64         randconfig-r2109-20261213    clang-17   cocci
arm64         randconfig-r2109-20261214    clang-18   cocci
arm64         randconfig-r2111-20261213    gcc-8.5.0  cocci
arm64         randconfig-r2304-20261213    clang-24   sparse
arm64         randconfig-r2305-20261214    clang-18   sparse
arm64         randconfig-r2306-20261213    gcc-16.2.0 sparse
arm64         randconfig-r2310-20261213    gcc-16.2.0 sparse
csky                          defconfig    gcc-16.2.0
csky           randconfig-2000-20261213    gcc-13.5.0
csky           randconfig-2000-20261214    gcc-14.4.0
csky           randconfig-2001-20261213    gcc-13.5.0
csky           randconfig-2001-20261214    gcc-14.4.0
csky           randconfig-2002-20261213    gcc-11.5.0
csky           randconfig-2002-20261214    gcc-16.2.0
csky           randconfig-2003-20261213    gcc-11.5.0
csky           randconfig-2003-20261214    gcc-16.2.0
csky           randconfig-2200-20261213    gcc-16.2.0 smatch
csky           randconfig-2200-20261214    gcc-12.5.0 smatch
csky          randconfig-r2102-20261213    gcc-16.2.0 cocci
csky          randconfig-r2102-20261214    gcc-11.5.0 cocci
csky          randconfig-r2109-20261213    gcc-11.5.0 cocci
csky          randconfig-r2111-20261213    clang-17   cocci
csky          randconfig-r2111-20261214    gcc-9.5.0  cocci
csky          randconfig-r2300-20261213    clang-17   sparse
csky          randconfig-r2301-20261213    gcc-16.2.0 sparse
csky          randconfig-r2305-20261213    gcc-16.2.0 sparse
csky          randconfig-r2306-20261214    gcc-16.2.0 sparse
csky          randconfig-r2308-20261213    clang-23   sparse
csky          randconfig-r2311-20261213    gcc-12     sparse
csky          randconfig-r2311-20261214    clang-24   sparse
hexagon                       defconfig    gcc-16.2.0
hexagon        randconfig-2000-20261213    gcc-13.5.0
hexagon        randconfig-2000-20261214    gcc-14.4.0
hexagon        randconfig-2001-20261213    gcc-13.5.0
hexagon        randconfig-2001-20261214    gcc-14.4.0
hexagon        randconfig-2002-20261213    clang-17
hexagon        randconfig-2002-20261214    clang-18
hexagon        randconfig-2003-20261213    clang-17
hexagon        randconfig-2003-20261214    clang-18
hexagon        randconfig-2200-20261213    clang-24   smatch
hexagon        randconfig-2200-20261214    clang-24   smatch
hexagon       randconfig-r2102-20261213    gcc-13     cocci
hexagon       randconfig-r2102-20261214    clang-24   cocci
hexagon       randconfig-r2103-20261214    clang-24   cocci
hexagon       randconfig-r2106-20261213    gcc-11.5.0 cocci
hexagon       randconfig-r2109-20261213    gcc-11.5.0 cocci
hexagon       randconfig-r2110-20261213    gcc-11.5.0 cocci
hexagon       randconfig-r2110-20261214    gcc-9.5.0  cocci
hexagon       randconfig-r2300-20261214    clang-24   sparse
hexagon       randconfig-r2304-20261214    clang-24   sparse
hexagon       randconfig-r2307-20261213    clang-24   sparse
hexagon       randconfig-r2309-20261213    clang-23   sparse
hexagon       randconfig-r2309-20261213    gcc-16.2.0 sparse
hexagon       randconfig-r2309-20261214    gcc-16.2.0 sparse
hexagon       randconfig-r2310-20261214    gcc-14     sparse
i386                          defconfig    gcc-16.2.0
i386           randconfig-2000-20261213    gcc-14
i386           randconfig-2000-20261214    gcc-14
i386           randconfig-2001-20261213    gcc-14
i386           randconfig-2001-20261214    gcc-14
i386           randconfig-2002-20261213    gcc-14
i386           randconfig-2002-20261214    gcc-14
i386           randconfig-2003-20261213    gcc-14
i386           randconfig-2003-20261214    gcc-14
i386           randconfig-2004-20261213    gcc-14
i386           randconfig-2004-20261214    gcc-14
i386           randconfig-2005-20261213    gcc-14
i386           randconfig-2005-20261214    gcc-14
i386           randconfig-2006-20261213    clang-23
i386           randconfig-2006-20261214    gcc-14
i386           randconfig-2007-20261213    clang-23
i386           randconfig-2007-20261214    gcc-14
i386           randconfig-2008-20261213    clang-23
i386           randconfig-2008-20261214    gcc-14
i386           randconfig-2009-20261213    clang-23
i386           randconfig-2009-20261214    gcc-14
i386           randconfig-2010-20261213    clang-23
i386           randconfig-2010-20261213    gcc-14
i386           randconfig-2010-20261214    gcc-14
i386           randconfig-2011-20261213    clang-23
i386           randconfig-2011-20261214    gcc-14
i386           randconfig-2012-20261213    clang-23
i386           randconfig-2012-20261213    gcc-14
i386           randconfig-2012-20261214    gcc-14
i386           randconfig-2100-20261213    clang-23   cocci
i386           randconfig-2100-20261214    clang-23   cocci
i386           randconfig-2101-20261213    clang-23   cocci
i386           randconfig-2101-20261214    clang-23   cocci
i386           randconfig-2102-20261213    clang-23   cocci
i386           randconfig-2102-20261214    clang-23   cocci
i386           randconfig-2103-20261213    clang-23   cocci
i386           randconfig-2103-20261214    clang-23   cocci
i386           randconfig-2104-20261213    clang-23   cocci
i386           randconfig-2104-20261214    clang-23   cocci
i386           randconfig-2105-20261213    clang-23   cocci
i386           randconfig-2105-20261214    clang-23   cocci
i386           randconfig-2200-20261213    gcc-13     smatch
i386           randconfig-2200-20261214    clang-23   smatch
i386           randconfig-2300-20261213    clang-23   sparse
i386           randconfig-2300-20261214    clang-23   sparse
i386           randconfig-2301-20261213    clang-23   sparse
i386           randconfig-2301-20261214    clang-23   sparse
i386           randconfig-2302-20261213    clang-23   sparse
i386           randconfig-2302-20261214    clang-23   sparse
i386          randconfig-r2101-20261213    clang-24   cocci
i386          randconfig-r2101-20261214    clang-24   cocci
i386          randconfig-r2101-20261214    gcc-11.5.0 cocci
i386          randconfig-r2103-20261213    gcc-13     cocci
i386          randconfig-r2103-20261214    clang-24   cocci
i386          randconfig-r2105-20261213    gcc-10.5.0 cocci
i386          randconfig-r2105-20261214    clang-24   cocci
i386          randconfig-r2303-20261213    gcc-14     sparse
i386          randconfig-r2306-20261213    clang-23   sparse
i386          randconfig-r2307-20261214    gcc-16.2.0 sparse
i386          randconfig-r2308-20261213    clang-24   sparse
i386          randconfig-r2310-20261214    gcc-16.2.0 sparse
i386          randconfig-r2311-20261214    gcc-16.2.0 sparse
loongarch                     defconfig    clang-22
loongarch      randconfig-2000-20261213    gcc-11.5.0
loongarch      randconfig-2000-20261213    gcc-16.2.0
loongarch      randconfig-2000-20261214    gcc-8.5.0
loongarch      randconfig-2001-20261213    clang-24
loongarch      randconfig-2001-20261213    gcc-11.5.0
loongarch      randconfig-2001-20261214    gcc-8.5.0
loongarch      randconfig-2002-20261213    clang-17
loongarch      randconfig-2002-20261214    clang-18
loongarch      randconfig-2003-20261213    clang-17
loongarch      randconfig-2003-20261214    clang-18
loongarch      randconfig-2200-20261213    gcc-16.2.0 smatch
loongarch      randconfig-2200-20261214    clang-18   smatch
loongarch     randconfig-r2100-20261214    clang-24   cocci
loongarch     randconfig-r2101-20261214    gcc-9.5.0  cocci
loongarch     randconfig-r2102-20261214    clang-24   cocci
loongarch     randconfig-r2104-20261214    gcc-16.2.0 cocci
loongarch     randconfig-r2105-20261214    clang-24   cocci
loongarch     randconfig-r2108-20261213    clang-23   cocci
loongarch     randconfig-r2109-20261214    clang-24   cocci
loongarch     randconfig-r2109-20261214    gcc-9.5.0  cocci
loongarch     randconfig-r2303-20261213    gcc-14.4.0 sparse
loongarch     randconfig-r2305-20261213    gcc-14     sparse
loongarch     randconfig-r2306-20261214    gcc-16.2.0 sparse
loongarch     randconfig-r2308-20261213    gcc-16.2.0 sparse
loongarch     randconfig-r2308-20261214    clang-24   sparse
loongarch     randconfig-r2309-20261214    gcc-16.2.0 sparse
m68k                   amcore_defconfig    clang-24
m68k                    amiga_defconfig    gcc-16.2.0
m68k                          defconfig    clang-22
m68k                 m5329evb_defconfig    gcc-16.2.0
m68k                 m5475evb_defconfig    gcc-16.2.0
m68k                    multi_defconfig    clang-24
m68k                      q40_defconfig    clang-24
m68k           randconfig-2000-20261213    gcc-15.3.0
m68k           randconfig-2000-20261214    gcc-13.5.0
m68k           randconfig-2001-20261213    gcc-15.3.0
m68k           randconfig-2001-20261214    gcc-13.5.0
m68k           randconfig-2200-20261213    gcc-8.5.0  smatch
m68k           randconfig-2200-20261214    gcc-13.5.0 smatch
m68k          randconfig-r2104-20261213    gcc-8.5.0  cocci
m68k          randconfig-r2302-20261213    gcc-11.5.0 sparse
m68k          randconfig-r2302-20261213    gcc-14.4.0 sparse
m68k          randconfig-r2303-20261214    clang-24   sparse
m68k          randconfig-r2310-20261213    gcc-14     sparse
m68k          randconfig-r2311-20261214    clang-24   sparse
m68k                  stmark2_defconfig    gcc-16.2.0
m68k                     sun3_defconfig    gcc-16.2.0
m68k                    sun3x_defconfig    gcc-16.2.0
microblaze                    defconfig    clang-22
microblaze     randconfig-2000-20261213    gcc-15.3.0
microblaze     randconfig-2000-20261214    gcc-13.5.0
microblaze     randconfig-2001-20261213    gcc-15.3.0
microblaze     randconfig-2200-20261213    gcc-11.5.0 smatch
microblaze     randconfig-2200-20261214    gcc-12.5.0 smatch
microblaze    randconfig-r2107-20261213    clang-23   cocci
microblaze    randconfig-r2108-20261213    gcc-11.5.0 cocci
microblaze    randconfig-r2300-20261213    gcc-14.4.0 sparse
microblaze    randconfig-r2300-20261213    gcc-16.2.0 sparse
microblaze    randconfig-r2301-20261213    gcc-14     sparse
microblaze    randconfig-r2302-20261213    gcc-12.5.0 sparse
microblaze    randconfig-r2302-20261214    clang-24   sparse
microblaze    randconfig-r2303-20261213    clang-17   sparse
microblaze    randconfig-r2304-20261213    gcc-12.5.0 sparse
microblaze    randconfig-r2307-20261213    gcc-12     sparse
microblaze    randconfig-r2310-20261214    gcc-16.2.0 sparse
mips                    ath25_defconfig    clang-22
mips                     ci20_defconfig    clang-17
mips               cu1830-neo_defconfig    gcc-16.2.0
mips                      gpr_defconfig    gcc-16.2.0
mips                     ip32_defconfig    clang-22
mips                     jazz_defconfig    gcc-16.2.0
mips                loongson1_defconfig    clang-24
mips                maltasmvp_defconfig    gcc-16.2.0
mips                  qi_lb60_defconfig    clang-17
mips                  qi_lb60_defconfig    clang-24
mips           randconfig-2000-20261213    clang-24
mips           randconfig-2000-20261214    clang-17
mips           randconfig-2001-20261213    clang-24
mips           randconfig-2001-20261214    clang-17
mips           randconfig-2002-20261213    clang-24
mips           randconfig-2002-20261214    clang-17
mips           randconfig-2200-20261213    gcc-9.5.0  smatch
mips           randconfig-2200-20261214    clang-24   smatch
mips          randconfig-r2100-20261214    clang-24   cocci
mips          randconfig-r2103-20261213    gcc-8.5.0  cocci
mips          randconfig-r2105-20261213    clang-24   cocci
mips          randconfig-r2106-20261214    clang-18   cocci
mips          randconfig-r2304-20261213    clang-17   sparse
mips          randconfig-r2304-20261214    clang-18   sparse
mips          randconfig-r2306-20261214    clang-24   sparse
mips          randconfig-r2307-20261214    clang-24   sparse
mips          randconfig-r2307-20261214    gcc-14     sparse
mips          randconfig-r2308-20261213    gcc-12     sparse
mips          randconfig-r2310-20261214    gcc-16.2.0 sparse
nios2                         defconfig    clang-22
nios2          randconfig-2000-20261213    gcc-11.5.0
nios2          randconfig-2000-20261214    gcc-8.5.0
nios2          randconfig-2001-20261213    gcc-11.5.0
nios2          randconfig-2001-20261214    gcc-8.5.0
nios2          randconfig-2002-20261213    clang-17
nios2          randconfig-2002-20261214    clang-18
nios2          randconfig-2003-20261213    clang-17
nios2          randconfig-2003-20261214    clang-18
nios2          randconfig-2200-20261213    gcc-11.5.0 smatch
nios2          randconfig-2200-20261214    gcc-8.5.0  smatch
nios2         randconfig-r2100-20261214    gcc-16.2.0 cocci
nios2         randconfig-r2101-20261213    gcc-10.5.0 cocci
nios2         randconfig-r2104-20261214    clang-24   cocci
nios2         randconfig-r2108-20261213    gcc-11.5.0 cocci
nios2         randconfig-r2110-20261213    clang-17   cocci
nios2         randconfig-r2302-20261214    clang-24   sparse
nios2         randconfig-r2307-20261213    clang-23   sparse
openrisc             de0_nano_defconfig    clang-24
openrisc                      defconfig    gcc-16.2.0
openrisc       randconfig-2000-20261213    clang-24
openrisc       randconfig-2000-20261214    clang-17
openrisc       randconfig-2001-20261213    clang-24
openrisc       randconfig-2001-20261214    clang-17
openrisc       randconfig-2002-20261213    clang-24
openrisc       randconfig-2002-20261214    clang-17
openrisc       randconfig-2200-20261213    gcc-11.5.0 smatch
openrisc       randconfig-2200-20261214    gcc-16.2.0 smatch
openrisc      randconfig-r2100-20261213    gcc-13     cocci
openrisc      randconfig-r2105-20261213    gcc-13     cocci
openrisc      randconfig-r2106-20261213    clang-24   cocci
openrisc      randconfig-r2106-20261213    gcc-11.5.0 cocci
openrisc      randconfig-r2107-20261214    gcc-14.4.0 cocci
openrisc      randconfig-r2108-20261213    clang-17   cocci
openrisc      randconfig-r2110-20261213    gcc-8.5.0  cocci
openrisc      randconfig-r2300-20261213    gcc-16.2.0 sparse
openrisc      randconfig-r2302-20261213    gcc-16.2.0 sparse
openrisc      randconfig-r2305-20261213    gcc-14.4.0 sparse
openrisc      randconfig-r2305-20261214    clang-24   sparse
openrisc      randconfig-r2306-20261213    gcc-12     sparse
openrisc      randconfig-r2307-20261214    gcc-16.2.0 sparse
openrisc      randconfig-r2310-20261214    clang-24   sparse
openrisc      randconfig-r2311-20261214    gcc-16.2.0 sparse
parisc                        defconfig    gcc-16.2.0
parisc         randconfig-2000-20261213    gcc-11.5.0
parisc         randconfig-2000-20261214    gcc-8.5.0
parisc         randconfig-2001-20261213    gcc-11.5.0
parisc         randconfig-2001-20261213    gcc-8.5.0
parisc         randconfig-2001-20261214    gcc-8.5.0
parisc         randconfig-2002-20261213    gcc-16.2.0
parisc         randconfig-2002-20261214    gcc-8.5.0
parisc         randconfig-2003-20261213    gcc-16.2.0
parisc         randconfig-2003-20261214    gcc-8.5.0
parisc         randconfig-2200-20261213    gcc-13.5.0 smatch
parisc         randconfig-2200-20261214    gcc-10.5.0 smatch
parisc        randconfig-r2101-20261213    gcc-13     cocci
parisc        randconfig-r2104-20261213    clang-24   cocci
parisc        randconfig-r2107-20261214    clang-23   cocci
parisc        randconfig-r2107-20261214    gcc-9.5.0  cocci
parisc        randconfig-r2111-20261214    clang-24   cocci
parisc64                      defconfig    clang-22
powerpc              adder875_defconfig    gcc-16.2.0
powerpc              amigaone_defconfig    clang-24
powerpc                bamboo_defconfig    clang-22
powerpc             currituck_defconfig    clang-17
powerpc                 ebony_defconfig    clang-22
powerpc              gamecube_defconfig    clang-20
powerpc                katmai_defconfig    gcc-16.2.0
powerpc                mgcoge_defconfig    gcc-16.2.0
powerpc             motionpro_defconfig    gcc-16.2.0
powerpc           mpc834x_itx_defconfig    clang-24
powerpc               mpc83xx_defconfig    clang-20
powerpc                pcm030_defconfig    gcc-16.2.0
powerpc               rainier_defconfig    gcc-16.2.0
powerpc        randconfig-2000-20261213    clang-21
powerpc        randconfig-2000-20261214    gcc-8.5.0
powerpc        randconfig-2001-20261213    clang-21
powerpc        randconfig-2001-20261214    gcc-8.5.0
powerpc        randconfig-2002-20261213    clang-21
powerpc        randconfig-2002-20261214    gcc-8.5.0
powerpc        randconfig-2003-20261213    gcc-16.2.0
powerpc        randconfig-2003-20261214    gcc-8.5.0
powerpc        randconfig-2004-20261213    gcc-16.2.0
powerpc        randconfig-2004-20261214    gcc-8.5.0
powerpc        randconfig-2200-20261213    clang-24   smatch
powerpc        randconfig-2200-20261214    gcc-9.5.0  smatch
powerpc       randconfig-r2102-20261213    gcc-10.5.0 cocci
powerpc       randconfig-r2102-20261213    gcc-8.5.0  cocci
powerpc       randconfig-r2102-20261214    gcc-16.2.0 cocci
powerpc       randconfig-r2107-20261213    clang-24   cocci
powerpc       randconfig-r2110-20261213    gcc-11.5.0 cocci
powerpc       randconfig-r2111-20261213    clang-24   cocci
powerpc       randconfig-r2300-20261214    clang-24   sparse
powerpc       randconfig-r2301-20261214    clang-24   sparse
powerpc       randconfig-r2302-20261213    clang-17   sparse
powerpc       randconfig-r2311-20261214    gcc-14     sparse
powerpc               taishan_defconfig    gcc-16.2.0
powerpc               tqm8560_defconfig    clang-24
powerpc                   wii_defconfig    clang-17
powerpc64      randconfig-2000-20261213    clang-21
powerpc64      randconfig-2000-20261214    gcc-8.5.0
powerpc64      randconfig-2001-20261213    clang-21
powerpc64      randconfig-2001-20261214    gcc-8.5.0
powerpc64      randconfig-2002-20261213    clang-21
powerpc64      randconfig-2002-20261214    gcc-8.5.0
powerpc64      randconfig-2003-20261213    gcc-16.2.0
powerpc64      randconfig-2003-20261214    gcc-8.5.0
powerpc64      randconfig-2004-20261213    gcc-16.2.0
powerpc64      randconfig-2004-20261214    gcc-8.5.0
powerpc64      randconfig-2200-20261213    gcc-12.5.0 smatch
powerpc64      randconfig-2200-20261214    gcc-11.5.0 smatch
powerpc64     randconfig-r2100-20261214    gcc-9.5.0  cocci
powerpc64     randconfig-r2101-20261213    gcc-8.5.0  cocci
powerpc64     randconfig-r2104-20261213    gcc-10.5.0 cocci
powerpc64     randconfig-r2104-20261213    gcc-16.2.0 cocci
powerpc64     randconfig-r2107-20261213    clang-17   cocci
powerpc64     randconfig-r2107-20261214    clang-18   cocci
powerpc64     randconfig-r2108-20261213    clang-24   cocci
powerpc64     randconfig-r2110-20261214    gcc-14.4.0 cocci
powerpc64     randconfig-r2301-20261213    gcc-14.4.0 sparse
powerpc64     randconfig-r2302-20261214    clang-18   sparse
powerpc64     randconfig-r2303-20261214    clang-18   sparse
powerpc64     randconfig-r2306-20261213    clang-24   sparse
powerpc64     randconfig-r2306-20261214    clang-24   sparse
powerpc64     randconfig-r2307-20261214    clang-24   sparse
riscv                      alldefconfig    clang-20
riscv                         defconfig    gcc-16.2.0
riscv                         defconfig    gcc-16.2.0
riscv       nommu_k210_sdcard_defconfig    gcc-16.2.0
riscv              nommu_virt_defconfig    clang-17
riscv              nommu_virt_defconfig    clang-24
riscv          randconfig-2000-20261213    gcc-8.5.0
riscv          randconfig-2000-20261214    clang-20
riscv          randconfig-2001-20261213    gcc-8.5.0
riscv          randconfig-2001-20261214    clang-20
riscv          randconfig-2002-20261213    gcc-8.5.0
riscv          randconfig-2002-20261214    clang-20
riscv          randconfig-2003-20261213    gcc-8.5.0
riscv          randconfig-2003-20261214    clang-20
riscv          randconfig-2004-20261213    gcc-8.5.0
riscv          randconfig-2004-20261214    clang-20
riscv          randconfig-2005-20261213    gcc-8.5.0
riscv          randconfig-2005-20261214    clang-20
riscv          randconfig-2006-20261213    clang-24
riscv          randconfig-2006-20261214    gcc-13.5.0
riscv          randconfig-2007-20261213    clang-24
riscv          randconfig-2007-20261214    gcc-13.5.0
riscv          randconfig-2200-20261213    clang-24   smatch
riscv          randconfig-2200-20261214    gcc-8.5.0  smatch
riscv         randconfig-r2100-20261213    gcc-10.5.0 cocci
riscv         randconfig-r2104-20261214    clang-24   cocci
riscv         randconfig-r2105-20261213    gcc-8.5.0  cocci
riscv         randconfig-r2105-20261214    gcc-11.5.0 cocci
riscv         randconfig-r2109-20261213    clang-23   cocci
riscv         randconfig-r2110-20261214    clang-24   cocci
riscv         randconfig-r2111-20261214    clang-18   cocci
riscv         randconfig-r2301-20261213    gcc-12.5.0 sparse
riscv         randconfig-r2304-20261213    gcc-16.2.0 sparse
riscv         randconfig-r2307-20261213    gcc-16.2.0 sparse
riscv         randconfig-r2309-20261214    gcc-16.2.0 sparse
riscv         randconfig-r2310-20261214    clang-24   sparse
riscv         randconfig-r2311-20261213    gcc-14     sparse
s390                          defconfig    clang-20
s390                          defconfig    gcc-16.2.0
s390           randconfig-2000-20261213    clang-17
s390           randconfig-2000-20261214    clang-24
s390           randconfig-2001-20261213    clang-17
s390           randconfig-2001-20261214    clang-24
s390           randconfig-2002-20261213    clang-17
s390           randconfig-2002-20261214    clang-24
s390           randconfig-2003-20261213    clang-17
s390           randconfig-2003-20261214    clang-24
s390           randconfig-2004-20261213    clang-17
s390           randconfig-2004-20261214    clang-24
s390           randconfig-2005-20261213    clang-17
s390           randconfig-2005-20261214    clang-24
s390           randconfig-2006-20261213    clang-24
s390           randconfig-2006-20261214    gcc-13.5.0
s390           randconfig-2007-20261213    clang-24
s390           randconfig-2007-20261214    gcc-13.5.0
s390           randconfig-2200-20261213    clang-24   smatch
s390           randconfig-2200-20261214    gcc-13.5.0 smatch
s390          randconfig-r2102-20261213    clang-24   cocci
s390          randconfig-r2103-20261213    gcc-16.2.0 cocci
s390          randconfig-r2103-20261214    clang-24   cocci
s390          randconfig-r2105-20261214    clang-24   cocci
s390          randconfig-r2106-20261213    gcc-8.5.0  cocci
s390          randconfig-r2111-20261213    gcc-11.5.0 cocci
s390          randconfig-r2300-20261213    gcc-14     sparse
s390          randconfig-r2305-20261213    gcc-12.5.0 sparse
s390          randconfig-r2307-20261213    gcc-14     sparse
sh                            defconfig    gcc-14
sh                  edosk7705_defconfig    gcc-16.2.0
sh                    lboxre2_defconfig    gcc-16.2.0
sh                    r7780mp_defconfig    clang-17
sh             randconfig-2000-20261213    gcc-13.5.0
sh             randconfig-2000-20261214    gcc-10.5.0
sh             randconfig-2001-20261213    gcc-13.5.0
sh             randconfig-2001-20261214    gcc-10.5.0
sh             randconfig-2002-20261213    gcc-13.5.0
sh             randconfig-2002-20261214    gcc-10.5.0
sh             randconfig-2003-20261213    gcc-13.5.0
sh             randconfig-2003-20261214    gcc-10.5.0
sh             randconfig-2004-20261213    gcc-13.5.0
sh             randconfig-2004-20261214    gcc-10.5.0
sh             randconfig-2005-20261213    gcc-13.5.0
sh             randconfig-2005-20261214    gcc-10.5.0
sh             randconfig-2006-20261213    clang-24
sh             randconfig-2006-20261214    gcc-13.5.0
sh             randconfig-2007-20261213    clang-24
sh             randconfig-2007-20261214    gcc-13.5.0
sh             randconfig-2200-20261213    gcc-16.2.0 smatch
sh            randconfig-r2100-20261214    gcc-11.5.0 cocci
sh            randconfig-r2101-20261213    gcc-16.2.0 cocci
sh            randconfig-r2101-20261214    gcc-16.2.0 cocci
sh            randconfig-r2102-20261214    clang-24   cocci
sh            randconfig-r2103-20261214    gcc-16.2.0 cocci
sh            randconfig-r2105-20261214    gcc-9.5.0  cocci
sh            randconfig-r2106-20261214    clang-24   cocci
sh            randconfig-r2107-20261213    gcc-11.5.0 cocci
sh            randconfig-r2108-20261214    clang-24   cocci
sh            randconfig-r2108-20261214    gcc-14.4.0 cocci
sh            randconfig-r2303-20261214    gcc-11.5.0 sparse
sh            randconfig-r2308-20261213    gcc-14     sparse
sh            randconfig-r2309-20261214    clang-24   sparse
sh            randconfig-r2311-20261213    clang-24   sparse
sh                    rsk7201_defconfig    clang-22
sh                    sdk7786_defconfig    clang-24
sh                     se7343_defconfig    gcc-16.2.0
sh                     se7619_defconfig    gcc-16.2.0
sh                     se7751_defconfig    clang-20
sh                     se7780_defconfig    gcc-16.2.0
sh             secureedge5410_defconfig    gcc-16.2.0
sh                       sh03_defconfig    gcc-16.2.0
sh                     sh2007_defconfig    clang-24
sh                      titan_defconfig    clang-20
sh                      titan_defconfig    gcc-16.2.0
sh                        ul2_defconfig    clang-22
sh                        ul2_defconfig    clang-24
sparc                         defconfig    gcc-16.2.0
sparc          randconfig-2000-20261213    clang-20
sparc          randconfig-2000-20261214    clang-20
sparc          randconfig-2001-20261213    clang-20
sparc          randconfig-2001-20261214    clang-20
sparc          randconfig-2002-20261213    gcc-14
sparc          randconfig-2002-20261214    gcc-14
sparc          randconfig-2003-20261213    gcc-14
sparc          randconfig-2003-20261214    gcc-14
sparc          randconfig-2200-20261213    gcc-15.3.0 smatch
sparc          randconfig-2200-20261214    gcc-12.5.0 smatch
sparc         randconfig-r2100-20261213    clang-24   cocci
sparc         randconfig-r2100-20261214    clang-24   cocci
sparc         randconfig-r2103-20261213    clang-24   cocci
sparc         randconfig-r2106-20261214    clang-23   cocci
sparc         randconfig-r2110-20261213    clang-24   cocci
sparc         randconfig-r2302-20261214    gcc-11.5.0 sparse
sparc         randconfig-r2304-20261214    gcc-11.5.0 sparse
sparc         randconfig-r2308-20261214    gcc-16.2.0 sparse
sparc         randconfig-r2311-20261213    gcc-16.2.0 sparse
sparc64                       defconfig    gcc-14
sparc64        randconfig-2000-20261213    clang-20
sparc64        randconfig-2000-20261214    clang-20
sparc64        randconfig-2001-20261213    clang-20
sparc64        randconfig-2001-20261214    clang-20
sparc64        randconfig-2002-20261213    gcc-14
sparc64        randconfig-2002-20261214    gcc-14
sparc64        randconfig-2003-20261213    gcc-14
sparc64        randconfig-2003-20261214    gcc-14
sparc64        randconfig-2200-20261213    gcc-10.5.0 smatch
sparc64        randconfig-2200-20261214    gcc-8.5.0  smatch
sparc64       randconfig-r2105-20261213    gcc-16.2.0 cocci
sparc64       randconfig-r2106-20261214    gcc-14.4.0 cocci
sparc64       randconfig-r2107-20261214    clang-24   cocci
sparc64       randconfig-r2111-20261214    clang-23   cocci
sparc64       randconfig-r2301-20261214    clang-18   sparse
sparc64       randconfig-r2301-20261214    gcc-11.5.0 sparse
sparc64       randconfig-r2304-20261213    gcc-14.4.0 sparse
sparc64       randconfig-r2305-20261213    gcc-16.2.0 sparse
um                         alldefconfig    clang-24
um                            defconfig    gcc-14
um                       i386_defconfig    gcc-14
um             randconfig-2000-20261213    clang-20
um             randconfig-2000-20261214    clang-20
um             randconfig-2001-20261213    clang-20
um             randconfig-2001-20261214    clang-20
um             randconfig-2002-20261213    gcc-14
um             randconfig-2002-20261214    gcc-14
um             randconfig-2003-20261213    gcc-14
um             randconfig-2003-20261214    gcc-14
um             randconfig-2200-20261213    clang-20   smatch
um            randconfig-r2100-20261213    gcc-8.5.0  cocci
um            randconfig-r2101-20261214    clang-24   cocci
um            randconfig-r2301-20261214    clang-24   sparse
um            randconfig-r2302-20261213    gcc-14     sparse
um            randconfig-r2304-20261213    gcc-14     sparse
um            randconfig-r2306-20261213    gcc-14     sparse
um            randconfig-r2308-20261214    gcc-14     sparse
um            randconfig-r2308-20261214    gcc-16.2.0 sparse
um            randconfig-r2309-20261213    gcc-14     sparse
um            randconfig-r2309-20261214    gcc-14     sparse
um            randconfig-r2310-20261213    gcc-12     sparse
um            randconfig-r2311-20261213    clang-23   sparse
um                     x86_64_defconfig    gcc-14
x86_64                        defconfig    gcc-14
x86_64                            kexec    clang-23
x86_64         randconfig-2000-20261213    clang-23
x86_64         randconfig-2000-20261214    gcc-14
x86_64         randconfig-2001-20261213    clang-23
x86_64         randconfig-2001-20261214    gcc-14
x86_64         randconfig-2002-20261213    clang-23
x86_64         randconfig-2002-20261214    gcc-14
x86_64         randconfig-2003-20261213    clang-23
x86_64         randconfig-2003-20261214    gcc-14
x86_64         randconfig-2004-20261213    clang-23
x86_64         randconfig-2004-20261214    gcc-14
x86_64         randconfig-2005-20261213    clang-23
x86_64         randconfig-2005-20261214    gcc-14
x86_64         randconfig-2006-20261213    gcc-14
x86_64         randconfig-2006-20261214    gcc-14
x86_64         randconfig-2007-20261213    gcc-14
x86_64         randconfig-2007-20261214    gcc-14
x86_64         randconfig-2008-20261213    gcc-14
x86_64         randconfig-2008-20261214    gcc-14
x86_64         randconfig-2009-20261213    gcc-14
x86_64         randconfig-2009-20261214    gcc-14
x86_64         randconfig-2010-20261213    gcc-14
x86_64         randconfig-2010-20261214    gcc-14
x86_64         randconfig-2011-20261213    gcc-14
x86_64         randconfig-2011-20261214    gcc-14
x86_64         randconfig-2100-20261213    clang-23   cocci
x86_64         randconfig-2100-20261214    clang-23   cocci
x86_64         randconfig-2101-20261213    clang-23   cocci
x86_64         randconfig-2101-20261214    clang-23   cocci
x86_64         randconfig-2102-20261213    clang-23   cocci
x86_64         randconfig-2102-20261214    clang-23   cocci
x86_64         randconfig-2103-20261213    clang-23   cocci
x86_64         randconfig-2103-20261214    clang-23   cocci
x86_64         randconfig-2104-20261213    clang-23   cocci
x86_64         randconfig-2104-20261214    clang-23   cocci
x86_64         randconfig-2105-20261213    clang-23   cocci
x86_64         randconfig-2105-20261214    clang-23   cocci
x86_64         randconfig-2200-20261213    gcc-14     smatch
x86_64         randconfig-2200-20261214    gcc-14     smatch
x86_64         randconfig-2300-20261213    clang-23   sparse
x86_64         randconfig-2300-20261214    clang-23   sparse
x86_64         randconfig-2301-20261213    clang-23   sparse
x86_64         randconfig-2301-20261214    clang-23   sparse
x86_64         randconfig-2302-20261213    clang-23   sparse
x86_64         randconfig-2302-20261214    clang-23   sparse
x86_64        randconfig-r2107-20261213    gcc-8.5.0  cocci
x86_64        randconfig-r2109-20261213    clang-24   cocci
x86_64        randconfig-r2110-20261214    clang-23   cocci
x86_64        randconfig-r2111-20261213    clang-23   cocci
x86_64        randconfig-r2303-20261214    clang-24   sparse
x86_64                         rhel-9.4    clang-23
x86_64                     rhel-9.4-bpf    clang-23
x86_64                    rhel-9.4-func    clang-23
x86_64              rhel-9.4-kselftests    clang-23
x86_64                   rhel-9.4-kunit    clang-23
x86_64                     rhel-9.4-ltp    clang-23
x86_64                    rhel-9.4-rust    clang-23
xtensa            cadence_csp_defconfig    gcc-16.2.0
xtensa         randconfig-2000-20261213    gcc-13.5.0
xtensa         randconfig-2000-20261214    gcc-14.4.0
xtensa         randconfig-2001-20261213    gcc-13.5.0
xtensa         randconfig-2001-20261214    gcc-14.4.0
xtensa         randconfig-2002-20261213    gcc-14
xtensa         randconfig-2002-20261214    gcc-14
xtensa         randconfig-2003-20261213    gcc-14
xtensa         randconfig-2003-20261214    gcc-14
xtensa         randconfig-2200-20261213    gcc-13.5.0 smatch
xtensa        randconfig-r2100-20261213    gcc-16.2.0 cocci
xtensa        randconfig-r2102-20261214    gcc-9.5.0  cocci
xtensa        randconfig-r2103-20261213    gcc-10.5.0 cocci
xtensa        randconfig-r2103-20261214    gcc-9.5.0  cocci
xtensa        randconfig-r2104-20261213    gcc-13     cocci
xtensa        randconfig-r2106-20261213    clang-17   cocci
xtensa        randconfig-r2109-20261214    clang-23   cocci
xtensa        randconfig-r2111-20261213    gcc-11.5.0 cocci
xtensa        randconfig-r2300-20261214    clang-18   sparse
xtensa        randconfig-r2300-20261214    gcc-11.5.0 sparse
xtensa        randconfig-r2303-20261213    gcc-16.2.0 sparse
xtensa        randconfig-r2305-20261214    gcc-11.5.0 sparse
xtensa                   virt_defconfig    clang-17

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
