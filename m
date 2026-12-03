Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308756;
	b=Fp1cwgsxYUNu+TBjF4acMbhCwVyvop6uFCLyD+P6DuHecS2nc3whWh91/cmtm5qLaT2S
	 igSlvp27yihYOH+ZajGCuiJOIAFYzV2PZw1vmmQxKbVMZ3R8i/cXEo2L4lNx8uJW22ENR
	 xi/EZ79Kfo05nhrOGfEddOxOkNL5HZa6/Tojj9icSgpHTLCITyHQNDL716bHjcotx3afM
	 ULYdDT283LTNAM5su0rGA0/8xu22BUmsOzYravzPIgeTYrWZP+zGGBfEkVa5ulp6yz4t2
	 2ZMnhPT0OwlhQb5jLcWHRqq9eTo16V5xwO5UVofnH8KTlAmy+VT37klbuPyEsxkYn5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308756;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=y6p85GQ3VXl2gWEzyTfzBhLKusnQI8a2g+DncwYCO1Y=;
	b=15VNp16WIcxY9bW+Irihb8f2ILXWxfnUeei5fX+hDGj9nrFjsKRcg7neLmvoaSFffti5
	 maoxfT2YtEyJCdUwyrzeJBQoMPjLKrQOBu8HYpH/KZV7q+lNWpKyDQT+m7jk7L4d9k1AN
	 UAu7YKK1gqevhpJXIhEVqRzh8HdUyCz1tmVRCCv7lAg3gu9ipmKIHz7DK9FWW+Q5X41hW
	 cyVC2tqRYd9evcl2W7LeR+O6DQcXRfM/AbzB1vOgcUqY6cLo3y9Sm7obOQ1j3ebuGnn5V
	 WsK96ABnM5G5EI111VEU1Oo39/uqj0WnfLKgbjQO8gDWmeCnz6vX2pXlmIHkpjBMmmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jRkMaCaY;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92247606A33A
	for <linux-cxl@vger.kernel.org>; Thu,  3 Dec 2026 14:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92247606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jRkMaCaY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796308756; x=1827844756;
  h=date:from:to:cc:subject:message-id;
  bh=y6p85GQ3VXl2gWEzyTfzBhLKusnQI8a2g+DncwYCO1Y=;
  b=jRkMaCaYcBnWQ/tjsL2PofPI24qgHKPQ5oF+lqTnRYLJ9D5Z02eSJuDc
   N1wBZz/KNoqhF2YlS291e2/aTdo9APykS9xb7UWlUiyOLeifV8MEAA/mB
   JJZjzD2QYK4fhgIW3u0WZveUHJcNQJJp46TKu4u4A/iX5P8105wq4THz9
   nQIMD3rB9F2bsWTYuRexBKnhgNAPNzRNZ4S5QYmK3biI/OFFSp3U5ZXwd
   whsHDwmDcaAVNmi4NThrrdzwnrqBX/Iekkv0v3+ZJZSqJ+535VSHWv2SG
   YjM5RoYK2KMQ+tyfg3eyWAWzazyNArx+5NW4s/jMqjsmgnmELx8yPPECY
   A==;
X-CSE-ConnectionGUID: 2kWxvELKQPekC+JKqHfEvw==
X-CSE-MsgGUID: +FKyhdAnR36VDzRdlTy0xA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5181602"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5181602"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:39:16 -0800
X-CSE-ConnectionGUID: sjnp6oC5TbOvmPfYjyUmcg==
X-CSE-MsgGUID: sPUuGGcWQjSHGEtf00RIfw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13659374"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa004.jf.intel.com with ESMTP; 03 Dec 2026 06:39:14 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ7xn-00000001hvz-1g2l;
	Thu, 03 Dec 2026 14:39:11 +0000
Date: Thu, 03 Dec 2026 22:38:53 +0800
From: kernel test robot <lkp@intel.com>
To: Dave Jiang <dave.jiang@intel.com>
Cc: Alison Schofield <alison.schofield@intel.com>,
 linux-cxl@vger.kernel.org
Subject: [cxl:next] BUILD SUCCESS
 5ee57f66c2cc4565b35967ef64a02de2df1fe0ab
Message-ID: <20261203223853.sqItgSGA-lkp@intel.com>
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
branch HEAD: 5ee57f66c2cc4565b35967ef64a02de2df1fe0ab  Merge branch 'for-7.5/cxl-fixes' into cxl-for-next

elapsed time: 830m

configs tested: 789
configs skipped: 16

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261201    gcc-14.4.0
alpha                 randconfig-2000-20261201    gcc-8.5.0
alpha                 randconfig-2000-20261202    gcc-11.5.0
alpha                 randconfig-2000-20261203    gcc-8.5.0
alpha                 randconfig-2001-20261201    gcc-8.5.0
alpha                 randconfig-2001-20261202    gcc-11.5.0
alpha                 randconfig-2001-20261203    gcc-8.5.0
alpha                 randconfig-2200-20261201    gcc-16.2.0 smatch
alpha                 randconfig-2200-20261202    gcc-8.5.0  smatch
alpha                 randconfig-2200-20261203    gcc-8.5.0  smatch
alpha                randconfig-r2100-20261202    clang-24   cocci
alpha                randconfig-r2100-20261202    gcc-8.5.0  cocci
alpha                randconfig-r2102-20261202    gcc-10.5.0 cocci
alpha                randconfig-r2104-20261202    clang-24   cocci
alpha                randconfig-r2108-20261202    gcc-16.2.0 cocci
alpha                randconfig-r2109-20261202    gcc-16.2.0 cocci
alpha                randconfig-r2300-20261202    gcc-14     sparse
alpha                randconfig-r2303-20261202    gcc-8.5.0  sparse
alpha                randconfig-r2304-20261202    clang-24   sparse
alpha                randconfig-r2305-20261202    gcc-9.5.0  sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261203    gcc-8.5.0
arc                   randconfig-1001-20261203    gcc-8.5.0
arc                   randconfig-2000-20261201    gcc-8.5.0
arc                   randconfig-2000-20261202    gcc-8.5.0
arc                   randconfig-2000-20261203    gcc-12.5.0
arc                   randconfig-2001-20261201    gcc-8.5.0
arc                   randconfig-2001-20261202    gcc-8.5.0
arc                   randconfig-2001-20261203    gcc-12.5.0
arc                   randconfig-2002-20261201    gcc-10.5.0
arc                   randconfig-2002-20261201    gcc-8.5.0
arc                   randconfig-2002-20261202    gcc-8.5.0
arc                   randconfig-2002-20261203    gcc-12.5.0
arc                   randconfig-2003-20261201    gcc-16.2.0
arc                   randconfig-2003-20261201    gcc-8.5.0
arc                   randconfig-2003-20261202    gcc-8.5.0
arc                   randconfig-2003-20261203    gcc-12.5.0
arc                   randconfig-2004-20261201    gcc-10.5.0
arc                   randconfig-2004-20261201    gcc-8.5.0
arc                   randconfig-2004-20261202    gcc-8.5.0
arc                   randconfig-2004-20261203    gcc-12.5.0
arc                   randconfig-2005-20261201    gcc-16.2.0
arc                   randconfig-2005-20261201    gcc-8.5.0
arc                   randconfig-2005-20261202    gcc-8.5.0
arc                   randconfig-2005-20261203    gcc-12.5.0
arc                   randconfig-2200-20261201    gcc-16.2.0 smatch
arc                   randconfig-2200-20261202    gcc-8.5.0  smatch
arc                   randconfig-2200-20261203    gcc-8.5.0  smatch
arc                  randconfig-r2100-20261202    gcc-12.5.0 cocci
arc                  randconfig-r2108-20261202    gcc-16.2.0 cocci
arc                  randconfig-r2109-20261202    gcc-16.2.0 cocci
arc                  randconfig-r2110-20261202    gcc-14.4.0 cocci
arc                  randconfig-r2111-20261202    clang-19   cocci
arc                  randconfig-r2302-20261202    clang-24   sparse
arc                  randconfig-r2303-20261202    clang-18   sparse
arc                  randconfig-r2304-20261202    gcc-10.5.0 sparse
arc                  randconfig-r2305-20261202    clang-18   sparse
arc                  randconfig-r2306-20261202    gcc-15.3.0 sparse
arc                  randconfig-r2308-20261201    gcc-14.4.0 sparse
arc                  randconfig-r2308-20261202    clang-24   sparse
arc                  randconfig-r2309-20261202    gcc-8.5.0  sparse
arm                                allnoconfig    clang-17
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                          orion5x_defconfig    clang-21
arm                   randconfig-1000-20261203    gcc-8.5.0
arm                   randconfig-1001-20261203    gcc-8.5.0
arm                   randconfig-1002-20261203    gcc-8.5.0
arm                   randconfig-1003-20261203    gcc-8.5.0
arm                   randconfig-2000-20261201    gcc-10.5.0
arm                   randconfig-2000-20261201    gcc-16.2.0
arm                   randconfig-2000-20261202    gcc-13.5.0
arm                   randconfig-2001-20261201    gcc-10.5.0
arm                   randconfig-2001-20261202    gcc-13.5.0
arm                   randconfig-2002-20261201    gcc-10.5.0
arm                   randconfig-2002-20261201    gcc-16.2.0
arm                   randconfig-2002-20261202    gcc-13.5.0
arm                   randconfig-2200-20261201    clang-24   smatch
arm                   randconfig-2200-20261202    gcc-8.5.0  smatch
arm                   randconfig-2200-20261203    clang-24   smatch
arm                  randconfig-r2101-20261202    gcc-16.2.0 cocci
arm                  randconfig-r2103-20261202    clang-24   cocci
arm                  randconfig-r2104-20261202    gcc-10.5.0 cocci
arm                  randconfig-r2104-20261202    gcc-8.5.0  cocci
arm                  randconfig-r2105-20261202    gcc-8.5.0  cocci
arm                  randconfig-r2106-20261201    gcc-8.5.0  cocci
arm                  randconfig-r2106-20261202    gcc-16.2.0 cocci
arm                  randconfig-r2106-20261203    gcc-13.5.0 cocci
arm                  randconfig-r2301-20261202    gcc-8.5.0  sparse
arm                  randconfig-r2302-20261202    gcc-14     sparse
arm                  randconfig-r2305-20261202    clang-24   sparse
arm                  randconfig-r2307-20261202    clang-22   sparse
arm                  randconfig-r2307-20261202    gcc-9.5.0  sparse
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261203    clang-24
arm64                 randconfig-1001-20261203    clang-24
arm64                 randconfig-1002-20261203    clang-24
arm64                 randconfig-1003-20261203    clang-24
arm64                 randconfig-2000-20261201    clang-24
arm64                 randconfig-2000-20261201    gcc-10.5.0
arm64                 randconfig-2000-20261202    gcc-13.5.0
arm64                 randconfig-2001-20261201    clang-19
arm64                 randconfig-2001-20261201    gcc-10.5.0
arm64                 randconfig-2001-20261202    gcc-13.5.0
arm64                 randconfig-2002-20261201    clang-17
arm64                 randconfig-2002-20261201    gcc-10.5.0
arm64                 randconfig-2002-20261202    gcc-13.5.0
arm64                 randconfig-2200-20261201    gcc-8.5.0  smatch
arm64                 randconfig-2200-20261202    clang-19   smatch
arm64                randconfig-r2101-20261202    gcc-12.5.0 cocci
arm64                randconfig-r2107-20261202    clang-19   cocci
arm64                randconfig-r2110-20261202    clang-19   cocci
arm64                randconfig-r2301-20261201    clang-17   sparse
arm64                randconfig-r2305-20261202    gcc-8.5.0  sparse
arm64                randconfig-r2309-20261201    gcc-9.5.0  sparse
arm64                randconfig-r2309-20261202    gcc-15.3.0 sparse
arm64                randconfig-r2310-20261202    gcc-9.5.0  sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261203    clang-24
csky                  randconfig-1001-20261203    clang-24
csky                  randconfig-2000-20261201    gcc-16.2.0
csky                  randconfig-2000-20261202    clang-24
csky                  randconfig-2001-20261201    gcc-16.2.0
csky                  randconfig-2001-20261202    clang-24
csky                  randconfig-2200-20261201    gcc-16.2.0 smatch
csky                  randconfig-2200-20261202    gcc-16.2.0 smatch
csky                  randconfig-2200-20261203    gcc-10.5.0 smatch
csky                 randconfig-r2102-20261202    clang-24   cocci
csky                 randconfig-r2102-20261202    gcc-10.5.0 cocci
csky                 randconfig-r2103-20261202    clang-24   cocci
csky                 randconfig-r2103-20261202    gcc-14.4.0 cocci
csky                 randconfig-r2107-20261202    gcc-16.2.0 cocci
csky                 randconfig-r2109-20261201    gcc-9.5.0  cocci
csky                 randconfig-r2111-20261202    gcc-16.2.0 cocci
csky                 randconfig-r2300-20261202    clang-24   sparse
csky                 randconfig-r2302-20261201    gcc-16.2.0 sparse
csky                 randconfig-r2307-20261201    gcc-14.4.0 sparse
csky                 randconfig-r2307-20261202    gcc-8.5.0  sparse
csky                 randconfig-r2309-20261202    gcc-16.2.0 sparse
csky                 randconfig-r2310-20261201    gcc-10.5.0 sparse
csky                 randconfig-r2311-20261201    gcc-14.4.0 sparse
csky                 randconfig-r2311-20261202    gcc-8.5.0  sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    clang-24
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261203    gcc-11.5.0
hexagon               randconfig-1001-20261203    gcc-11.5.0
hexagon               randconfig-2000-20261201    clang-18
hexagon               randconfig-2000-20261202    clang-24
hexagon               randconfig-2001-20261201    clang-22
hexagon               randconfig-2001-20261202    clang-24
hexagon               randconfig-2200-20261201    clang-24   smatch
hexagon               randconfig-2200-20261202    clang-17   smatch
hexagon               randconfig-2200-20261203    clang-17   smatch
hexagon              randconfig-r2100-20261202    clang-24   cocci
hexagon              randconfig-r2100-20261202    gcc-14.4.0 cocci
hexagon              randconfig-r2102-20261202    gcc-8.5.0  cocci
hexagon              randconfig-r2104-20261201    clang-24   cocci
hexagon              randconfig-r2105-20261202    gcc-14.4.0 cocci
hexagon              randconfig-r2106-20261201    clang-17   cocci
hexagon              randconfig-r2107-20261201    gcc-8.5.0  cocci
hexagon              randconfig-r2109-20261202    gcc-16.2.0 cocci
hexagon              randconfig-r2110-20261202    gcc-16.2.0 cocci
hexagon              randconfig-r2111-20261202    gcc-16.2.0 cocci
hexagon              randconfig-r2301-20261201    gcc-14     sparse
hexagon              randconfig-r2302-20261201    gcc-14     sparse
hexagon              randconfig-r2302-20261202    gcc-10.5.0 sparse
hexagon              randconfig-r2304-20261202    gcc-14     sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-14
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261203    clang-22
i386        buildonly-randconfig-1001-20261203    clang-22
i386        buildonly-randconfig-1002-20261203    clang-22
i386        buildonly-randconfig-1003-20261203    clang-22
i386        buildonly-randconfig-1004-20261203    clang-22
i386        buildonly-randconfig-1005-20261203    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261203    clang-22
i386                  randconfig-1001-20261203    clang-22
i386                  randconfig-1002-20261203    clang-22
i386                  randconfig-1003-20261203    clang-22
i386                  randconfig-1004-20261203    clang-22
i386                  randconfig-1005-20261203    clang-22
i386                  randconfig-1006-20261203    clang-22
i386                  randconfig-2000-20261201    gcc-12
i386                  randconfig-2000-20261201    gcc-14
i386                  randconfig-2000-20261202    gcc-14
i386                  randconfig-2001-20261201    clang-22
i386                  randconfig-2001-20261201    gcc-14
i386                  randconfig-2001-20261202    gcc-14
i386                  randconfig-2002-20261201    gcc-12
i386                  randconfig-2002-20261201    gcc-14
i386                  randconfig-2002-20261202    gcc-14
i386                  randconfig-2003-20261201    gcc-14
i386                  randconfig-2003-20261202    gcc-14
i386                  randconfig-2004-20261201    gcc-14
i386                  randconfig-2004-20261202    gcc-14
i386                  randconfig-2005-20261201    clang-22
i386                  randconfig-2005-20261201    gcc-14
i386                  randconfig-2005-20261202    gcc-14
i386                  randconfig-2100-20261201    clang-22   cocci
i386                  randconfig-2100-20261201    gcc-14     cocci
i386                  randconfig-2100-20261202    clang-22   cocci
i386                  randconfig-2101-20261201    gcc-14     cocci
i386                  randconfig-2101-20261202    clang-22   cocci
i386                  randconfig-2102-20261201    clang-22   cocci
i386                  randconfig-2102-20261201    gcc-14     cocci
i386                  randconfig-2102-20261202    clang-22   cocci
i386                  randconfig-2103-20261201    clang-22   cocci
i386                  randconfig-2103-20261201    gcc-14     cocci
i386                  randconfig-2103-20261202    clang-22   cocci
i386                  randconfig-2104-20261201    clang-22   cocci
i386                  randconfig-2104-20261201    gcc-14     cocci
i386                  randconfig-2104-20261202    clang-22   cocci
i386                  randconfig-2105-20261201    clang-22   cocci
i386                  randconfig-2105-20261201    gcc-14     cocci
i386                  randconfig-2105-20261202    clang-22   cocci
i386                  randconfig-2200-20261202    clang-22   smatch
i386                  randconfig-2300-20261201    clang-22   sparse
i386                  randconfig-2300-20261202    gcc-14     sparse
i386                  randconfig-2301-20261201    clang-22   sparse
i386                  randconfig-2301-20261202    gcc-14     sparse
i386                  randconfig-2302-20261201    clang-22   sparse
i386                  randconfig-2302-20261201    gcc-14     sparse
i386                  randconfig-2302-20261202    gcc-14     sparse
i386                 randconfig-r2103-20261202    gcc-16.2.0 cocci
i386                 randconfig-r2104-20261202    gcc-10.5.0 cocci
i386                 randconfig-r2105-20261202    clang-22   cocci
i386                 randconfig-r2105-20261202    gcc-10.5.0 cocci
i386                 randconfig-r2105-20261202    gcc-8.5.0  cocci
i386                 randconfig-r2111-20261201    gcc-8.5.0  cocci
i386                 randconfig-r2111-20261203    gcc-13.5.0 cocci
i386                 randconfig-r2303-20261202    gcc-14     sparse
i386                 randconfig-r2306-20261201    clang-22   sparse
i386                 randconfig-r2306-20261202    gcc-8.5.0  sparse
i386                 randconfig-r2307-20261202    gcc-14     sparse
i386                 randconfig-r2308-20261202    gcc-16.2.0 sparse
i386                 randconfig-r2309-20261202    gcc-9.5.0  sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    clang-20
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261203    gcc-11.5.0
loongarch             randconfig-1001-20261203    gcc-11.5.0
loongarch             randconfig-2000-20261201    gcc-16.2.0
loongarch             randconfig-2000-20261202    clang-24
loongarch             randconfig-2000-20261203    gcc-16.2.0
loongarch             randconfig-2001-20261201    gcc-16.2.0
loongarch             randconfig-2001-20261202    clang-24
loongarch             randconfig-2001-20261203    gcc-16.2.0
loongarch             randconfig-2200-20261201    clang-19   smatch
loongarch             randconfig-2200-20261202    clang-18   smatch
loongarch             randconfig-2200-20261203    clang-24   smatch
loongarch            randconfig-r2103-20261202    clang-22   cocci
loongarch            randconfig-r2106-20261202    gcc-16.2.0 cocci
loongarch            randconfig-r2108-20261201    clang-24   cocci
loongarch            randconfig-r2108-20261202    clang-19   cocci
loongarch            randconfig-r2300-20261202    gcc-9.5.0  sparse
loongarch            randconfig-r2301-20261202    gcc-9.5.0  sparse
loongarch            randconfig-r2303-20261202    gcc-9.5.0  sparse
loongarch            randconfig-r2309-20261202    gcc-12.5.0 sparse
loongarch            randconfig-r2310-20261202    gcc-16.2.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                        m5249evb_defconfig    gcc-11.5.0
m68k                  randconfig-2000-20261201    gcc-15.3.0
m68k                  randconfig-2000-20261201    gcc-8.5.0
m68k                  randconfig-2000-20261202    gcc-11.5.0
m68k                  randconfig-2000-20261203    gcc-8.5.0
m68k                  randconfig-2001-20261201    gcc-8.5.0
m68k                  randconfig-2001-20261202    gcc-11.5.0
m68k                  randconfig-2001-20261203    gcc-8.5.0
m68k                  randconfig-2200-20261201    gcc-9.5.0  smatch
m68k                  randconfig-2200-20261202    gcc-8.5.0  smatch
m68k                  randconfig-2200-20261203    gcc-11.5.0 smatch
m68k                 randconfig-r2101-20261202    gcc-8.5.0  cocci
m68k                 randconfig-r2103-20261202    gcc-8.5.0  cocci
m68k                 randconfig-r2108-20261202    gcc-11.5.0 cocci
m68k                 randconfig-r2109-20261201    gcc-8.5.0  cocci
m68k                 randconfig-r2301-20261202    clang-24   sparse
m68k                 randconfig-r2303-20261202    gcc-10.5.0 sparse
m68k                 randconfig-r2306-20261202    clang-24   sparse
m68k                 randconfig-r2310-20261202    gcc-8.5.0  sparse
m68k                 randconfig-r2311-20261202    gcc-12.5.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261201    gcc-10.5.0
microblaze            randconfig-2000-20261201    gcc-8.5.0
microblaze            randconfig-2000-20261202    gcc-11.5.0
microblaze            randconfig-2000-20261203    gcc-8.5.0
microblaze            randconfig-2001-20261201    gcc-8.5.0
microblaze            randconfig-2001-20261202    gcc-11.5.0
microblaze            randconfig-2001-20261203    gcc-8.5.0
microblaze            randconfig-2200-20261201    gcc-12.5.0 smatch
microblaze            randconfig-2200-20261203    gcc-8.5.0  smatch
microblaze           randconfig-r2100-20261201    clang-24   cocci
microblaze           randconfig-r2101-20261202    clang-24   cocci
microblaze           randconfig-r2102-20261201    clang-24   cocci
microblaze           randconfig-r2104-20261202    gcc-16.2.0 cocci
microblaze           randconfig-r2109-20261202    gcc-11.5.0 cocci
microblaze           randconfig-r2110-20261201    gcc-9.5.0  cocci
microblaze           randconfig-r2304-20261201    gcc-12.5.0 sparse
microblaze           randconfig-r2305-20261202    clang-24   sparse
microblaze           randconfig-r2308-20261202    gcc-8.5.0  sparse
microblaze           randconfig-r2310-20261202    gcc-8.5.0  sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                         bcm47xx_defconfig    gcc-11.5.0
mips                         bcm63xx_defconfig    gcc-11.5.0
mips                            ci20_defconfig    clang-21
mips                      cu1000-neo_defconfig    clang-21
mips                            ip30_defconfig    gcc-11.5.0
mips                  randconfig-2000-20261201    clang-20
mips                  randconfig-2000-20261201    gcc-16.2.0
mips                  randconfig-2000-20261202    gcc-13.5.0
mips                  randconfig-2000-20261203    gcc-16.2.0
mips                  randconfig-2001-20261201    clang-22
mips                  randconfig-2001-20261201    gcc-16.2.0
mips                  randconfig-2001-20261202    gcc-13.5.0
mips                  randconfig-2001-20261203    gcc-16.2.0
mips                  randconfig-2002-20261201    clang-24
mips                  randconfig-2002-20261201    gcc-16.2.0
mips                  randconfig-2002-20261202    gcc-13.5.0
mips                  randconfig-2002-20261203    gcc-16.2.0
mips                  randconfig-2200-20261201    clang-24   smatch
mips                  randconfig-2200-20261202    gcc-8.5.0  smatch
mips                  randconfig-2200-20261203    clang-17   smatch
mips                 randconfig-r2100-20261202    gcc-8.5.0  cocci
mips                 randconfig-r2101-20261202    gcc-10.5.0 cocci
mips                 randconfig-r2105-20261202    clang-24   cocci
mips                 randconfig-r2106-20261202    gcc-11.5.0 cocci
mips                 randconfig-r2109-20261202    gcc-16.2.0 cocci
mips                 randconfig-r2109-20261203    gcc-13.5.0 cocci
mips                 randconfig-r2110-20261202    gcc-16.2.0 cocci
mips                 randconfig-r2111-20261202    clang-19   cocci
mips                 randconfig-r2301-20261202    clang-24   sparse
mips                 randconfig-r2306-20261202    clang-24   sparse
mips                 randconfig-r2308-20261202    clang-24   sparse
mips                 randconfig-r2311-20261202    gcc-16.2.0 sparse
mips                           rm200_defconfig    clang-21
nios2                             alldefconfig    gcc-11.5.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261203    gcc-11.5.0
nios2                 randconfig-1001-20261203    gcc-11.5.0
nios2                 randconfig-2000-20261201    gcc-16.2.0
nios2                 randconfig-2000-20261202    clang-24
nios2                 randconfig-2000-20261203    gcc-16.2.0
nios2                 randconfig-2001-20261201    gcc-16.2.0
nios2                 randconfig-2001-20261202    clang-24
nios2                 randconfig-2001-20261203    gcc-16.2.0
nios2                 randconfig-2200-20261201    gcc-8.5.0  smatch
nios2                 randconfig-2200-20261202    gcc-11.5.0 smatch
nios2                randconfig-r2101-20261202    gcc-10.5.0 cocci
nios2                randconfig-r2103-20261202    gcc-10.5.0 cocci
nios2                randconfig-r2105-20261202    gcc-16.2.0 cocci
nios2                randconfig-r2106-20261202    gcc-14.4.0 cocci
nios2                randconfig-r2110-20261202    gcc-11.5.0 cocci
nios2                randconfig-r2110-20261202    gcc-16.2.0 cocci
nios2                randconfig-r2111-20261202    gcc-16.2.0 cocci
nios2                randconfig-r2300-20261202    gcc-10.5.0 sparse
nios2                randconfig-r2301-20261202    clang-24   sparse
nios2                randconfig-r2308-20261201    gcc-8.5.0  sparse
nios2                randconfig-r2311-20261201    gcc-11.5.0 sparse
nios2                randconfig-r2311-20261202    clang-24   sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261201    gcc-16.2.0
openrisc              randconfig-2000-20261202    gcc-13.5.0
openrisc              randconfig-2000-20261203    gcc-16.2.0
openrisc              randconfig-2001-20261201    gcc-16.2.0
openrisc              randconfig-2001-20261202    gcc-13.5.0
openrisc              randconfig-2001-20261203    gcc-16.2.0
openrisc              randconfig-2002-20261201    gcc-14.4.0
openrisc              randconfig-2002-20261201    gcc-16.2.0
openrisc              randconfig-2002-20261202    gcc-13.5.0
openrisc              randconfig-2002-20261203    gcc-16.2.0
openrisc              randconfig-2200-20261201    gcc-16.2.0 smatch
openrisc              randconfig-2200-20261202    gcc-15.3.0 smatch
openrisc              randconfig-2200-20261203    gcc-16.2.0 smatch
openrisc             randconfig-r2100-20261202    gcc-10.5.0 cocci
openrisc             randconfig-r2106-20261202    gcc-16.2.0 cocci
openrisc             randconfig-r2107-20261202    gcc-16.2.0 cocci
openrisc             randconfig-r2108-20261202    clang-19   cocci
openrisc             randconfig-r2300-20261201    gcc-11.5.0 sparse
openrisc             randconfig-r2300-20261202    clang-18   sparse
openrisc             randconfig-r2303-20261202    gcc-16.2.0 sparse
openrisc             randconfig-r2305-20261201    gcc-14     sparse
openrisc             randconfig-r2305-20261202    clang-24   sparse
openrisc             randconfig-r2308-20261202    gcc-12.5.0 sparse
openrisc             randconfig-r2308-20261202    gcc-9.5.0  sparse
openrisc             randconfig-r2309-20261202    gcc-8.5.0  sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261203    gcc-8.5.0
parisc                randconfig-1001-20261203    gcc-8.5.0
parisc                randconfig-2000-20261201    gcc-16.2.0
parisc                randconfig-2000-20261202    clang-24
parisc                randconfig-2000-20261203    gcc-16.2.0
parisc                randconfig-2001-20261201    gcc-16.2.0
parisc                randconfig-2001-20261202    clang-24
parisc                randconfig-2001-20261203    gcc-16.2.0
parisc                randconfig-2200-20261201    gcc-10.5.0 smatch
parisc                randconfig-2200-20261202    gcc-9.5.0  smatch
parisc               randconfig-r2102-20261202    clang-24   cocci
parisc               randconfig-r2103-20261202    gcc-8.5.0  cocci
parisc               randconfig-r2107-20261201    gcc-13.5.0 cocci
parisc               randconfig-r2109-20261202    gcc-14.4.0 cocci
parisc               randconfig-r2302-20261202    gcc-9.5.0  sparse
parisc               randconfig-r2305-20261202    gcc-10.5.0 sparse
parisc               randconfig-r2311-20261202    clang-24   sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                  linkstation_defconfig    gcc-11.5.0
powerpc                  mpc8313_rdb_defconfig    gcc-11.5.0
powerpc               randconfig-1000-20261203    gcc-8.5.0
powerpc               randconfig-1001-20261203    gcc-8.5.0
powerpc               randconfig-2000-20261202    gcc-8.5.0
powerpc               randconfig-2001-20261202    gcc-8.5.0
powerpc               randconfig-2002-20261202    gcc-8.5.0
powerpc               randconfig-2200-20261201    gcc-13.5.0 smatch
powerpc               randconfig-2200-20261202    clang-18   smatch
powerpc              randconfig-r2103-20261202    gcc-12.5.0 cocci
powerpc              randconfig-r2104-20261202    gcc-14.4.0 cocci
powerpc              randconfig-r2106-20261202    clang-19   cocci
powerpc              randconfig-r2107-20261202    gcc-16.2.0 cocci
powerpc              randconfig-r2301-20261202    gcc-16.2.0 sparse
powerpc              randconfig-r2303-20261202    clang-24   sparse
powerpc              randconfig-r2304-20261201    gcc-14     sparse
powerpc              randconfig-r2304-20261202    gcc-16.2.0 sparse
powerpc              randconfig-r2304-20261202    gcc-8.5.0  sparse
powerpc              randconfig-r2306-20261202    gcc-8.5.0  sparse
powerpc              randconfig-r2307-20261202    gcc-8.5.0  sparse
powerpc              randconfig-r2310-20261202    gcc-15.3.0 sparse
powerpc                     socrates_defconfig    clang-21
powerpc64             randconfig-1000-20261203    gcc-8.5.0
powerpc64             randconfig-1001-20261203    gcc-8.5.0
powerpc64             randconfig-2000-20261202    gcc-8.5.0
powerpc64             randconfig-2001-20261202    gcc-8.5.0
powerpc64             randconfig-2002-20261202    gcc-8.5.0
powerpc64             randconfig-2200-20261201    gcc-15.3.0 smatch
powerpc64             randconfig-2200-20261202    clang-17   smatch
powerpc64            randconfig-r2100-20261202    gcc-10.5.0 cocci
powerpc64            randconfig-r2101-20261202    clang-24   cocci
powerpc64            randconfig-r2102-20261202    gcc-8.5.0  cocci
powerpc64            randconfig-r2104-20261202    gcc-12.5.0 cocci
powerpc64            randconfig-r2106-20261202    clang-19   cocci
powerpc64            randconfig-r2107-20261202    clang-19   cocci
powerpc64            randconfig-r2109-20261202    clang-19   cocci
powerpc64            randconfig-r2111-20261202    gcc-16.2.0 cocci
powerpc64            randconfig-r2301-20261202    gcc-14     sparse
powerpc64            randconfig-r2304-20261202    gcc-9.5.0  sparse
powerpc64            randconfig-r2306-20261202    gcc-9.5.0  sparse
powerpc64            randconfig-r2307-20261202    gcc-15.3.0 sparse
powerpc64            randconfig-r2311-20261202    gcc-8.5.0  sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261203    gcc-13.5.0
riscv                 randconfig-1001-20261203    gcc-13.5.0
riscv                 randconfig-2000-20261201    clang-17
riscv                 randconfig-2000-20261201    gcc-8.5.0
riscv                 randconfig-2000-20261202    clang-24
riscv                 randconfig-2001-20261201    gcc-13.5.0
riscv                 randconfig-2001-20261201    gcc-8.5.0
riscv                 randconfig-2001-20261202    clang-24
riscv                 randconfig-2002-20261201    clang-17
riscv                 randconfig-2002-20261201    gcc-8.5.0
riscv                 randconfig-2002-20261202    clang-24
riscv                 randconfig-2003-20261201    gcc-13.5.0
riscv                 randconfig-2003-20261201    gcc-8.5.0
riscv                 randconfig-2003-20261202    clang-24
riscv                 randconfig-2004-20261201    gcc-8.5.0
riscv                 randconfig-2004-20261202    clang-24
riscv                 randconfig-2005-20261201    gcc-13.5.0
riscv                 randconfig-2005-20261201    gcc-8.5.0
riscv                 randconfig-2005-20261202    clang-24
riscv                 randconfig-2200-20261201    gcc-8.5.0  smatch
riscv                 randconfig-2200-20261202    gcc-14.4.0 smatch
riscv                randconfig-r2101-20261201    clang-24   cocci
riscv                randconfig-r2110-20261201    gcc-8.5.0  cocci
riscv                randconfig-r2110-20261202    gcc-16.2.0 cocci
riscv                randconfig-r2302-20261202    clang-18   sparse
riscv                randconfig-r2303-20261201    gcc-13.5.0 sparse
riscv                randconfig-r2304-20261202    clang-24   sparse
riscv                randconfig-r2306-20261202    gcc-12.5.0 sparse
riscv                randconfig-r2307-20261202    gcc-12.5.0 sparse
riscv                randconfig-r2310-20261202    clang-24   sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261203    gcc-13.5.0
s390                  randconfig-1001-20261203    gcc-13.5.0
s390                  randconfig-2000-20261201    clang-24
s390                  randconfig-2000-20261201    gcc-8.5.0
s390                  randconfig-2000-20261202    clang-21
s390                  randconfig-2000-20261203    gcc-11.5.0
s390                  randconfig-2001-20261201    clang-24
s390                  randconfig-2001-20261201    gcc-13.5.0
s390                  randconfig-2001-20261202    clang-21
s390                  randconfig-2001-20261203    gcc-11.5.0
s390                  randconfig-2002-20261201    clang-24
s390                  randconfig-2002-20261201    gcc-8.5.0
s390                  randconfig-2002-20261202    clang-21
s390                  randconfig-2002-20261203    gcc-11.5.0
s390                  randconfig-2003-20261201    clang-24
s390                  randconfig-2003-20261202    clang-21
s390                  randconfig-2003-20261203    gcc-11.5.0
s390                  randconfig-2004-20261201    clang-17
s390                  randconfig-2004-20261201    clang-24
s390                  randconfig-2004-20261202    clang-21
s390                  randconfig-2004-20261203    gcc-11.5.0
s390                  randconfig-2005-20261201    clang-18
s390                  randconfig-2005-20261201    clang-24
s390                  randconfig-2005-20261202    clang-21
s390                  randconfig-2005-20261203    gcc-11.5.0
s390                  randconfig-2200-20261201    clang-19   smatch
s390                  randconfig-2200-20261202    gcc-10.5.0 smatch
s390                  randconfig-2200-20261203    clang-17   smatch
s390                 randconfig-r2101-20261202    clang-22   cocci
s390                 randconfig-r2102-20261202    gcc-14.4.0 cocci
s390                 randconfig-r2102-20261202    gcc-16.2.0 cocci
s390                 randconfig-r2103-20261201    clang-24   cocci
s390                 randconfig-r2107-20261202    gcc-14.4.0 cocci
s390                 randconfig-r2107-20261202    gcc-16.2.0 cocci
s390                 randconfig-r2108-20261201    gcc-8.5.0  cocci
s390                 randconfig-r2108-20261202    gcc-16.2.0 cocci
s390                 randconfig-r2111-20261202    gcc-11.5.0 cocci
s390                 randconfig-r2300-20261202    gcc-8.5.0  sparse
s390                 randconfig-r2301-20261202    clang-18   sparse
s390                 randconfig-r2301-20261202    gcc-10.5.0 sparse
s390                 randconfig-r2302-20261202    clang-24   sparse
s390                 randconfig-r2305-20261201    gcc-8.5.0  sparse
s390                 randconfig-r2305-20261202    gcc-16.2.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                         edosk7760_defconfig    clang-21
sh                    randconfig-1000-20261203    gcc-13.5.0
sh                    randconfig-1001-20261203    gcc-13.5.0
sh                    randconfig-2000-20261201    gcc-14.4.0
sh                    randconfig-2000-20261202    gcc-16.2.0
sh                    randconfig-2000-20261203    gcc-12.5.0
sh                    randconfig-2001-20261201    gcc-14.4.0
sh                    randconfig-2001-20261201    gcc-16.2.0
sh                    randconfig-2001-20261202    gcc-16.2.0
sh                    randconfig-2001-20261203    gcc-12.5.0
sh                    randconfig-2002-20261201    gcc-10.5.0
sh                    randconfig-2002-20261201    gcc-14.4.0
sh                    randconfig-2002-20261202    gcc-16.2.0
sh                    randconfig-2002-20261203    gcc-12.5.0
sh                    randconfig-2003-20261201    gcc-14.4.0
sh                    randconfig-2003-20261201    gcc-16.2.0
sh                    randconfig-2003-20261202    gcc-16.2.0
sh                    randconfig-2003-20261203    gcc-12.5.0
sh                    randconfig-2004-20261201    gcc-14.4.0
sh                    randconfig-2004-20261201    gcc-16.2.0
sh                    randconfig-2004-20261202    gcc-16.2.0
sh                    randconfig-2004-20261203    gcc-12.5.0
sh                    randconfig-2005-20261201    gcc-14.4.0
sh                    randconfig-2005-20261201    gcc-16.2.0
sh                    randconfig-2005-20261202    gcc-16.2.0
sh                    randconfig-2005-20261203    gcc-12.5.0
sh                    randconfig-2200-20261201    gcc-16.2.0 smatch
sh                    randconfig-2200-20261202    gcc-15.3.0 smatch
sh                    randconfig-2200-20261203    gcc-10.5.0 smatch
sh                   randconfig-r2108-20261202    gcc-14.4.0 cocci
sh                   randconfig-r2300-20261202    clang-24   sparse
sh                   randconfig-r2308-20261202    gcc-14     sparse
sh                   randconfig-r2308-20261202    gcc-8.5.0  sparse
sh                   randconfig-r2309-20261201    gcc-14.4.0 sparse
sh                   randconfig-r2309-20261202    clang-24   sparse
sh                            se7206_defconfig    gcc-11.5.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261203    gcc-14
sparc                 randconfig-1001-20261203    gcc-14
sparc                 randconfig-2000-20261201    gcc-13
sparc                 randconfig-2000-20261201    gcc-8.5.0
sparc                 randconfig-2000-20261202    gcc-14
sparc                 randconfig-2000-20261203    clang-24
sparc                 randconfig-2001-20261201    gcc-13
sparc                 randconfig-2001-20261201    gcc-16.2.0
sparc                 randconfig-2001-20261202    gcc-14
sparc                 randconfig-2001-20261203    clang-24
sparc                 randconfig-2200-20261201    gcc-8.5.0  smatch
sparc                 randconfig-2200-20261202    gcc-11.5.0 smatch
sparc                 randconfig-2200-20261203    gcc-14.4.0 smatch
sparc                randconfig-r2100-20261202    gcc-16.2.0 cocci
sparc                randconfig-r2104-20261202    clang-24   cocci
sparc                randconfig-r2105-20261201    clang-24   cocci
sparc                randconfig-r2105-20261202    gcc-10.5.0 cocci
sparc                randconfig-r2107-20261202    gcc-16.2.0 cocci
sparc                randconfig-r2302-20261202    clang-24   sparse
sparc                randconfig-r2306-20261201    gcc-14.4.0 sparse
sparc                randconfig-r2306-20261202    gcc-14     sparse
sparc                randconfig-r2311-20261202    gcc-8.5.0  sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261203    gcc-14
sparc64               randconfig-1001-20261203    gcc-14
sparc64               randconfig-2000-20261201    gcc-11.5.0
sparc64               randconfig-2000-20261201    gcc-13
sparc64               randconfig-2000-20261202    gcc-14
sparc64               randconfig-2000-20261203    clang-24
sparc64               randconfig-2001-20261201    clang-24
sparc64               randconfig-2001-20261201    gcc-13
sparc64               randconfig-2001-20261202    gcc-14
sparc64               randconfig-2001-20261203    clang-24
sparc64               randconfig-2200-20261201    gcc-9.5.0  smatch
sparc64               randconfig-2200-20261202    gcc-8.5.0  smatch
sparc64              randconfig-r2104-20261202    clang-22   cocci
sparc64              randconfig-r2104-20261202    gcc-8.5.0  cocci
sparc64              randconfig-r2105-20261202    clang-24   cocci
sparc64              randconfig-r2105-20261202    gcc-12.5.0 cocci
sparc64              randconfig-r2108-20261203    gcc-13.5.0 cocci
sparc64              randconfig-r2110-20261203    gcc-13.5.0 cocci
sparc64              randconfig-r2301-20261202    gcc-14     sparse
sparc64              randconfig-r2304-20261202    clang-18   sparse
sparc64              randconfig-r2306-20261202    gcc-8.5.0  sparse
sparc64              randconfig-r2307-20261201    clang-20   sparse
sparc64              randconfig-r2307-20261202    clang-24   sparse
sparc64              randconfig-r2310-20261202    clang-22   sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261203    gcc-14
um                    randconfig-1001-20261203    gcc-14
um                    randconfig-2000-20261201    clang-17
um                    randconfig-2000-20261201    gcc-13
um                    randconfig-2000-20261202    gcc-14
um                    randconfig-2000-20261203    clang-24
um                    randconfig-2001-20261201    gcc-13
um                    randconfig-2001-20261202    gcc-14
um                    randconfig-2001-20261203    clang-24
um                    randconfig-2200-20261201    gcc-14     smatch
um                    randconfig-2200-20261202    gcc-12     smatch
um                    randconfig-2200-20261203    clang-18   smatch
um                   randconfig-r2100-20261202    clang-22   cocci
um                   randconfig-r2101-20261202    gcc-14.4.0 cocci
um                   randconfig-r2103-20261202    gcc-10.5.0 cocci
um                   randconfig-r2111-20261201    clang-24   cocci
um                   randconfig-r2111-20261202    gcc-14.4.0 cocci
um                   randconfig-r2302-20261202    gcc-14     sparse
um                   randconfig-r2303-20261201    gcc-14     sparse
um                   randconfig-r2304-20261202    clang-18   sparse
um                   randconfig-r2304-20261202    clang-24   sparse
um                   randconfig-r2305-20261202    clang-18   sparse
um                   randconfig-r2307-20261202    gcc-16.2.0 sparse
um                   randconfig-r2310-20261201    gcc-14.4.0 sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261203    gcc-13
x86_64      buildonly-randconfig-1001-20261203    gcc-13
x86_64      buildonly-randconfig-1002-20261203    gcc-13
x86_64      buildonly-randconfig-1003-20261203    gcc-13
x86_64      buildonly-randconfig-1004-20261203    gcc-13
x86_64      buildonly-randconfig-1005-20261203    gcc-13
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261203    clang-22
x86_64                randconfig-1001-20261203    clang-22
x86_64                randconfig-1002-20261203    clang-22
x86_64                randconfig-1003-20261203    clang-22
x86_64                randconfig-1004-20261203    clang-22
x86_64                randconfig-1005-20261203    clang-22
x86_64                randconfig-2000-20261201    clang-22
x86_64                randconfig-2000-20261201    gcc-14
x86_64                randconfig-2000-20261202    clang-22
x86_64                randconfig-2001-20261201    gcc-12
x86_64                randconfig-2001-20261201    gcc-14
x86_64                randconfig-2001-20261202    clang-22
x86_64                randconfig-2002-20261201    gcc-14
x86_64                randconfig-2002-20261202    clang-22
x86_64                randconfig-2003-20261201    gcc-14
x86_64                randconfig-2003-20261202    clang-22
x86_64                randconfig-2004-20261201    clang-22
x86_64                randconfig-2004-20261201    gcc-14
x86_64                randconfig-2004-20261202    clang-22
x86_64                randconfig-2005-20261201    clang-22
x86_64                randconfig-2005-20261201    gcc-14
x86_64                randconfig-2005-20261202    clang-22
x86_64                randconfig-2100-20261201    clang-22   cocci
x86_64                randconfig-2100-20261202    clang-22   cocci
x86_64                randconfig-2101-20261201    clang-22   cocci
x86_64                randconfig-2101-20261202    clang-22   cocci
x86_64                randconfig-2102-20261201    clang-22   cocci
x86_64                randconfig-2102-20261202    clang-22   cocci
x86_64                randconfig-2103-20261201    clang-22   cocci
x86_64                randconfig-2103-20261201    gcc-14     cocci
x86_64                randconfig-2103-20261202    clang-22   cocci
x86_64                randconfig-2104-20261201    clang-22   cocci
x86_64                randconfig-2104-20261202    clang-22   cocci
x86_64                randconfig-2105-20261201    clang-22   cocci
x86_64                randconfig-2105-20261201    gcc-14     cocci
x86_64                randconfig-2105-20261202    clang-22   cocci
x86_64                randconfig-2200-20261201    gcc-14     smatch
x86_64                randconfig-2200-20261202    clang-22   smatch
x86_64                randconfig-2200-20261203    gcc-14     smatch
x86_64                randconfig-2300-20261201    clang-22   sparse
x86_64                randconfig-2300-20261201    gcc-14     sparse
x86_64                randconfig-2300-20261202    gcc-14     sparse
x86_64                randconfig-2301-20261201    clang-22   sparse
x86_64                randconfig-2301-20261202    gcc-14     sparse
x86_64                randconfig-2302-20261201    clang-22   sparse
x86_64                randconfig-2302-20261201    gcc-13     sparse
x86_64                randconfig-2302-20261202    gcc-14     sparse
x86_64               randconfig-r2102-20261202    clang-22   cocci
x86_64               randconfig-r2106-20261202    gcc-16.2.0 cocci
x86_64               randconfig-r2107-20261203    gcc-13.5.0 cocci
x86_64               randconfig-r2110-20261202    clang-19   cocci
x86_64               randconfig-r2302-20261202    gcc-8.5.0  sparse
x86_64               randconfig-r2303-20261202    clang-24   sparse
x86_64               randconfig-r2305-20261202    gcc-14     sparse
x86_64               randconfig-r2309-20261202    gcc-14     sparse
x86_64               randconfig-r2309-20261202    gcc-8.5.0  sparse
x86_64               randconfig-r2311-20261202    clang-22   sparse
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                randconfig-1000-20261203    gcc-14
xtensa                randconfig-1001-20261203    gcc-14
xtensa                randconfig-2000-20261201    gcc-12.5.0
xtensa                randconfig-2000-20261202    clang-24
xtensa                randconfig-2001-20261201    gcc-10.5.0
xtensa                randconfig-2001-20261202    clang-24
xtensa                randconfig-2200-20261201    gcc-10.5.0 smatch
xtensa                randconfig-2200-20261202    gcc-9.5.0  smatch
xtensa                randconfig-2200-20261203    gcc-12.5.0 smatch
xtensa               randconfig-r2101-20261202    gcc-8.5.0  cocci
xtensa               randconfig-r2102-20261202    gcc-12.5.0 cocci
xtensa               randconfig-r2107-20261202    gcc-11.5.0 cocci
xtensa               randconfig-r2108-20261202    gcc-16.2.0 cocci
xtensa               randconfig-r2110-20261202    gcc-16.2.0 cocci
xtensa               randconfig-r2300-20261201    gcc-14     sparse
xtensa               randconfig-r2300-20261202    clang-24   sparse
xtensa               randconfig-r2300-20261202    gcc-16.2.0 sparse
xtensa               randconfig-r2301-20261202    clang-18   sparse
xtensa               randconfig-r2302-20261202    gcc-16.2.0 sparse
xtensa               randconfig-r2303-20261202    clang-18   sparse
xtensa               randconfig-r2306-20261202    gcc-16.2.0 sparse
xtensa               randconfig-r2307-20261202    clang-24   sparse
xtensa               randconfig-r2307-20261202    gcc-8.5.0  sparse
xtensa               randconfig-r2308-20261202    gcc-8.5.0  sparse
xtensa               randconfig-r2309-20261202    clang-22   sparse
xtensa               randconfig-r2309-20261202    clang-24   sparse
xtensa               randconfig-r2310-20261202    gcc-12.5.0 sparse
xtensa               randconfig-r2310-20261202    gcc-8.5.0  sparse
xtensa               randconfig-r2311-20261202    gcc-9.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
