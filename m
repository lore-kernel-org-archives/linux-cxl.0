Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796174347;
	b=X2EPEyziUc0jvHw8XK8BOqbmwLAV1xLrryELD/UUPDfU8Zv6Ko2RUyvt3/0tNy3qpZae
	 MeyBBVStw3xj4uKqJmGhtZ+9E7bY2+mdXmcQD0TyLs7G6hwPyyWnUGbjJsnNJpecpoxed
	 Pbn3T1USnmumP0uRGzg9xPWeH8eQuI/3rZTffCkr/hEhNXNMfIyaH9r2ojt/Ohj+5IOtx
	 yYAJWe6YhkZx7a3UwkOW6Ovuy6fVyQhnEXhgVaCK6vjU3CvE9ivelZ1/BjPpOT3U5t59u
	 xQ6spJaTBuqpg3wvy4JW7kjaL0O/J8ek/l95smYyeNzFjFLtY0hPqO5yRQuif0cjCQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174347;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ba7+pWSkTHbrk7QrSbVfke9X73YkqdTa/WWwNcgGpoM=;
	b=ibfTJ46N9CUaBT4ltGKbfQ0Zw5rv5zvy0EaF1EcUpuMSRxs1U3R4h/dVzzbbVyqPVZcI
	 tHvEM5zK4W8OBEMxLrEwdYVdXlrxyo7fwKdpBWDsFdHz4n4kY9ktqfHE0I+sC8m5dNvrN
	 D6CQyYC8uU5azQrDtbeHfT/cxqehQnMTRIr0/ok52BqalqXh3LJnliLQu+AaLnYfXUGRY
	 CuTVD139CrI1yQyBRj6z8UJ++mBO0r9YnjmWjSW1UVN8ytP4gG+Fka3VLZhAJ+BoJ52Ot
	 OyXmV9xOZo2fSgAO//CRhvuRuHW9wk0tPitDp7peplfTwv7GFUE56CGJR03fnjwTTkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T4dsffpE;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EDFB606A322
	for <linux-cxl@vger.kernel.org>; Wed,  2 Dec 2026 01:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EDFB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T4dsffpE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796174346; x=1827710346;
  h=date:from:to:cc:subject:message-id;
  bh=ba7+pWSkTHbrk7QrSbVfke9X73YkqdTa/WWwNcgGpoM=;
  b=T4dsffpED+Wx7UL4vKvySoOJsdUmZTTurYsrSQ/XI3aX58HqNLM0LbL5
   3djLFKZAqEfLTVo8749SY9yA+sz09+zroGyIHgMF6uQf7eWEOshP1RfDk
   sYojeYx/1eAcJn0eMAU90SMPHTOKC/jEz9YE/T14zMt0t/5/gDtzpzflQ
   z+hvo4jADhwiZXKML5uFeRokekXXuCTKPdF7HrDf6Jgn/iOWQTHhMSarS
   uzUFsT8+8+rX0qdKf1CxrBEGpFP/XJpWgsX8Tn+q3di34nPOgSbCBvQ2S
   4GwIXaDOA5v6wTjxKWNUceHvuO/q+eDRr0bju5nMz+jb1IMlLcN+bEyfd
   A==;
X-CSE-ConnectionGUID: XXvOuF4CTiuEt0B52vLyUQ==
X-CSE-MsgGUID: 0tpztutOSDCw96I8EaFwHg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5115918"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5115918"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 17:19:06 -0800
X-CSE-ConnectionGUID: d0DiNs0gSWG4w8158LP3YQ==
X-CSE-MsgGUID: 7ICemYMYTrGriWaGXrNChw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="15137393"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa011.fm.intel.com with ESMTP; 01 Dec 2026 17:19:04 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYYzs-00000001eDt-46u8;
	Wed, 02 Dec 2026 01:19:00 +0000
Date: Wed, 02 Dec 2026 09:19:00 +0800
From: kernel test robot <lkp@intel.com>
To: Dave Jiang <dave.jiang@intel.com>
Cc: Alison Schofield <alison.schofield@intel.com>,
 linux-cxl@vger.kernel.org
Subject: [cxl:next] BUILD SUCCESS
 767500222fc2877f7688f8cfc17fbe8260df0efc
Message-ID: <20261202091900.mZ0jhbMJ-lkp@intel.com>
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
branch HEAD: 767500222fc2877f7688f8cfc17fbe8260df0efc  Merge branch 'for-7.5/cxl-fixes' into cxl-for-next

elapsed time: 822m

configs tested: 812
configs skipped: 16

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261201    gcc-8.5.0
alpha                 randconfig-2001-20261201    gcc-8.5.0
alpha                 randconfig-2200-20261130    gcc-14.4.0 smatch
alpha                 randconfig-2200-20261201    gcc-16.2.0 smatch
alpha                randconfig-r2101-20261201    clang-24   cocci
alpha                randconfig-r2103-20261201    gcc-15.3.0 cocci
alpha                randconfig-r2103-20261201    gcc-16.2.0 cocci
alpha                randconfig-r2104-20261201    clang-24   cocci
alpha                randconfig-r2106-20261201    gcc-14     cocci
alpha                randconfig-r2106-20261201    gcc-8.5.0  cocci
alpha                randconfig-r2108-20261201    gcc-14     cocci
alpha                randconfig-r2301-20261201    gcc-16.2.0 sparse
alpha                randconfig-r2304-20261201    gcc-16.2.0 sparse
alpha                randconfig-r2305-20261201    clang-24   sparse
alpha                randconfig-r2307-20261201    gcc-12.5.0 sparse
alpha                randconfig-r2307-20261201    gcc-8.5.0  sparse
arc                               allmodconfig    clang-24
arc                               allmodconfig    gcc-16.2.0
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                               allyesconfig    gcc-16.2.0
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261201    clang-24
arc                   randconfig-1000-20261202    gcc-12.5.0
arc                   randconfig-1001-20261201    clang-24
arc                   randconfig-1001-20261202    gcc-12.5.0
arc                   randconfig-2000-20261130    gcc-16.2.0
arc                   randconfig-2000-20261130    gcc-8.5.0
arc                   randconfig-2000-20261201    gcc-8.5.0
arc                   randconfig-2001-20261130    gcc-14.4.0
arc                   randconfig-2001-20261130    gcc-8.5.0
arc                   randconfig-2001-20261201    gcc-8.5.0
arc                   randconfig-2002-20261130    gcc-8.5.0
arc                   randconfig-2002-20261201    gcc-8.5.0
arc                   randconfig-2003-20261130    gcc-8.5.0
arc                   randconfig-2003-20261201    gcc-8.5.0
arc                   randconfig-2004-20261130    gcc-8.5.0
arc                   randconfig-2004-20261201    gcc-8.5.0
arc                   randconfig-2005-20261130    gcc-10.5.0
arc                   randconfig-2005-20261130    gcc-8.5.0
arc                   randconfig-2005-20261201    gcc-8.5.0
arc                   randconfig-2200-20261130    gcc-14.4.0 smatch
arc                   randconfig-2200-20261201    gcc-16.2.0 smatch
arc                  randconfig-r2101-20261201    gcc-16.2.0 cocci
arc                  randconfig-r2101-20261201    gcc-9.5.0  cocci
arc                  randconfig-r2104-20261130    gcc-15.3.0 cocci
arc                  randconfig-r2107-20261201    gcc-16.2.0 cocci
arc                  randconfig-r2300-20261201    gcc-15.3.0 sparse
arc                  randconfig-r2303-20261130    gcc-8.5.0  sparse
arc                  randconfig-r2306-20261201    gcc-14     sparse
arc                  randconfig-r2311-20261201    clang-24   sparse
arc                  randconfig-r2311-20261201    gcc-10.5.0 sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                               allyesconfig    gcc-16.2.0
arm                                  defconfig    gcc-16.2.0
arm                          nhk8815_defconfig    clang-24
arm                             qcom_defconfig    clang-20
arm                   randconfig-1000-20261201    clang-24
arm                   randconfig-1000-20261202    gcc-12.5.0
arm                   randconfig-1001-20261201    clang-24
arm                   randconfig-1001-20261202    gcc-12.5.0
arm                   randconfig-1002-20261201    clang-24
arm                   randconfig-1002-20261202    gcc-12.5.0
arm                   randconfig-1003-20261201    clang-24
arm                   randconfig-1003-20261202    gcc-12.5.0
arm                   randconfig-2000-20261130    gcc-14.4.0
arm                   randconfig-2000-20261130    gcc-8.5.0
arm                   randconfig-2000-20261201    gcc-10.5.0
arm                   randconfig-2001-20261130    gcc-8.5.0
arm                   randconfig-2001-20261201    gcc-10.5.0
arm                   randconfig-2002-20261130    gcc-8.5.0
arm                   randconfig-2002-20261201    gcc-10.5.0
arm                   randconfig-2200-20261130    gcc-8.5.0  smatch
arm                   randconfig-2200-20261201    clang-24   smatch
arm                  randconfig-r2104-20261201    gcc-8.5.0  cocci
arm                  randconfig-r2106-20261201    gcc-13.5.0 cocci
arm                  randconfig-r2107-20261201    clang-22   cocci
arm                  randconfig-r2108-20261201    gcc-8.5.0  cocci
arm                  randconfig-r2111-20261201    clang-24   cocci
arm                  randconfig-r2303-20261201    clang-24   sparse
arm                  randconfig-r2304-20261201    gcc-8.5.0  sparse
arm                  randconfig-r2307-20261201    gcc-15.3.0 sparse
arm                  randconfig-r2309-20261201    clang-24   sparse
arm                  randconfig-r2310-20261201    gcc-9.5.0  sparse
arm                         spear3xx_defconfig    clang-20
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261201    gcc-16.2.0
arm64                 randconfig-1000-20261202    clang-20
arm64                 randconfig-1001-20261201    gcc-16.2.0
arm64                 randconfig-1001-20261202    clang-20
arm64                 randconfig-1002-20261201    gcc-16.2.0
arm64                 randconfig-1002-20261202    clang-20
arm64                 randconfig-1003-20261201    gcc-16.2.0
arm64                 randconfig-1003-20261202    clang-20
arm64                 randconfig-2000-20261130    gcc-8.5.0
arm64                 randconfig-2000-20261201    gcc-10.5.0
arm64                 randconfig-2001-20261130    gcc-8.5.0
arm64                 randconfig-2001-20261201    gcc-10.5.0
arm64                 randconfig-2002-20261130    gcc-8.5.0
arm64                 randconfig-2002-20261201    gcc-10.5.0
arm64                 randconfig-2200-20261130    gcc-13.5.0 smatch
arm64                 randconfig-2200-20261201    gcc-8.5.0  smatch
arm64                randconfig-r2103-20261201    gcc-14     cocci
arm64                randconfig-r2103-20261201    gcc-16.2.0 cocci
arm64                randconfig-r2105-20261201    clang-24   cocci
arm64                randconfig-r2107-20261130    clang-22   cocci
arm64                randconfig-r2109-20261201    gcc-16.2.0 cocci
arm64                randconfig-r2110-20261201    gcc-8.5.0  cocci
arm64                randconfig-r2111-20261201    gcc-8.5.0  cocci
arm64                randconfig-r2302-20261201    clang-24   sparse
arm64                randconfig-r2306-20261201    clang-24   sparse
arm64                randconfig-r2307-20261201    gcc-15.3.0 sparse
arm64                randconfig-r2308-20261201    gcc-10.5.0 sparse
arm64                randconfig-r2310-20261130    clang-24   sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    clang-20
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261201    gcc-16.2.0
csky                  randconfig-1000-20261202    clang-20
csky                  randconfig-1001-20261201    gcc-16.2.0
csky                  randconfig-1001-20261202    clang-20
csky                  randconfig-2000-20261130    gcc-12.5.0
csky                  randconfig-2000-20261201    clang-22
csky                  randconfig-2001-20261130    gcc-14.4.0
csky                  randconfig-2001-20261201    clang-22
csky                  randconfig-2200-20261130    gcc-16.2.0 smatch
csky                  randconfig-2200-20261201    gcc-16.2.0 smatch
csky                 randconfig-r2100-20261201    gcc-16.2.0 cocci
csky                 randconfig-r2101-20261201    gcc-14     cocci
csky                 randconfig-r2102-20261201    gcc-16.2.0 cocci
csky                 randconfig-r2107-20261201    gcc-9.5.0  cocci
csky                 randconfig-r2108-20261201    gcc-11.5.0 cocci
csky                 randconfig-r2109-20261201    gcc-9.5.0  cocci
csky                 randconfig-r2300-20261201    clang-20   sparse
csky                 randconfig-r2300-20261201    clang-24   sparse
csky                 randconfig-r2302-20261201    clang-24   sparse
csky                 randconfig-r2302-20261201    gcc-15.3.0 sparse
csky                 randconfig-r2307-20261201    gcc-10.5.0 sparse
csky                 randconfig-r2310-20261201    gcc-10.5.0 sparse
csky                 randconfig-r2310-20261201    gcc-12.5.0 sparse
hexagon                           allmodconfig    clang-24
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261201    gcc-9.5.0
hexagon               randconfig-1000-20261202    gcc-8.5.0
hexagon               randconfig-1001-20261201    gcc-9.5.0
hexagon               randconfig-1001-20261202    gcc-8.5.0
hexagon               randconfig-2000-20261130    clang-24
hexagon               randconfig-2000-20261201    clang-22
hexagon               randconfig-2001-20261130    clang-17
hexagon               randconfig-2001-20261201    clang-22
hexagon               randconfig-2200-20261130    clang-19   smatch
hexagon               randconfig-2200-20261201    clang-24   smatch
hexagon              randconfig-r2104-20261201    gcc-14.4.0 cocci
hexagon              randconfig-r2108-20261201    clang-24   cocci
hexagon              randconfig-r2111-20261201    gcc-9.5.0  cocci
hexagon              randconfig-r2302-20261201    gcc-10.5.0 sparse
hexagon              randconfig-r2302-20261201    gcc-13.5.0 sparse
hexagon              randconfig-r2305-20261201    gcc-16.2.0 sparse
hexagon              randconfig-r2308-20261201    gcc-8.5.0  sparse
hexagon              randconfig-r2309-20261201    gcc-10.5.0 sparse
hexagon              randconfig-r2310-20261201    clang-24   sparse
hexagon              randconfig-r2311-20261130    clang-24   sparse
i386                              allmodconfig    gcc-14
i386                               allnoconfig    gcc-16.2.0
i386        buildonly-randconfig-1000-20261201    clang-22
i386        buildonly-randconfig-1000-20261202    gcc-14
i386        buildonly-randconfig-1001-20261201    clang-22
i386        buildonly-randconfig-1001-20261202    gcc-14
i386        buildonly-randconfig-1002-20261201    clang-22
i386        buildonly-randconfig-1002-20261202    gcc-14
i386        buildonly-randconfig-1003-20261201    clang-22
i386        buildonly-randconfig-1003-20261202    gcc-14
i386        buildonly-randconfig-1004-20261201    clang-22
i386        buildonly-randconfig-1004-20261202    gcc-14
i386        buildonly-randconfig-1005-20261201    clang-22
i386        buildonly-randconfig-1005-20261202    gcc-14
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261201    clang-22
i386                  randconfig-1000-20261202    gcc-14
i386                  randconfig-1001-20261201    clang-22
i386                  randconfig-1001-20261202    gcc-14
i386                  randconfig-1002-20261201    clang-22
i386                  randconfig-1002-20261202    gcc-14
i386                  randconfig-1003-20261201    clang-22
i386                  randconfig-1003-20261202    gcc-14
i386                  randconfig-1004-20261201    clang-22
i386                  randconfig-1004-20261202    gcc-14
i386                  randconfig-1005-20261201    clang-22
i386                  randconfig-1005-20261202    gcc-14
i386                  randconfig-1006-20261201    clang-22
i386                  randconfig-1006-20261202    gcc-14
i386                  randconfig-2000-20261130    gcc-14
i386                  randconfig-2000-20261201    gcc-14
i386                  randconfig-2001-20261130    gcc-14
i386                  randconfig-2001-20261201    gcc-14
i386                  randconfig-2002-20261130    clang-22
i386                  randconfig-2002-20261201    gcc-14
i386                  randconfig-2003-20261130    clang-22
i386                  randconfig-2003-20261201    gcc-14
i386                  randconfig-2004-20261130    gcc-14
i386                  randconfig-2004-20261201    gcc-14
i386                  randconfig-2005-20261130    gcc-14
i386                  randconfig-2005-20261201    gcc-14
i386                  randconfig-2100-20261130    clang-22   cocci
i386                  randconfig-2100-20261201    gcc-14     cocci
i386                  randconfig-2101-20261130    clang-22   cocci
i386                  randconfig-2101-20261130    gcc-14     cocci
i386                  randconfig-2101-20261201    gcc-14     cocci
i386                  randconfig-2102-20261130    clang-22   cocci
i386                  randconfig-2102-20261130    gcc-14     cocci
i386                  randconfig-2102-20261201    gcc-14     cocci
i386                  randconfig-2103-20261130    clang-22   cocci
i386                  randconfig-2103-20261201    gcc-14     cocci
i386                  randconfig-2104-20261130    clang-22   cocci
i386                  randconfig-2104-20261201    gcc-14     cocci
i386                  randconfig-2105-20261130    clang-22   cocci
i386                  randconfig-2105-20261130    gcc-14     cocci
i386                  randconfig-2105-20261201    gcc-14     cocci
i386                  randconfig-2200-20261130    gcc-14     smatch
i386                  randconfig-2300-20261130    clang-22   sparse
i386                  randconfig-2300-20261201    clang-22   sparse
i386                  randconfig-2301-20261130    clang-22   sparse
i386                  randconfig-2301-20261130    gcc-14     sparse
i386                  randconfig-2301-20261201    clang-22   sparse
i386                  randconfig-2302-20261130    clang-22   sparse
i386                  randconfig-2302-20261201    clang-22   sparse
i386                 randconfig-r2102-20261201    clang-24   cocci
i386                 randconfig-r2102-20261201    gcc-14     cocci
i386                 randconfig-r2102-20261201    gcc-16.2.0 cocci
i386                 randconfig-r2104-20261201    gcc-13.5.0 cocci
i386                 randconfig-r2105-20261130    gcc-14     cocci
i386                 randconfig-r2109-20261201    clang-24   cocci
i386                 randconfig-r2111-20261130    gcc-16.2.0 cocci
i386                 randconfig-r2300-20261130    clang-22   sparse
i386                 randconfig-r2300-20261130    gcc-14     sparse
i386                 randconfig-r2300-20261201    gcc-16.2.0 sparse
i386                 randconfig-r2303-20261201    gcc-8.5.0  sparse
i386                 randconfig-r2304-20261130    clang-22   sparse
i386                 randconfig-r2305-20261201    gcc-10.5.0 sparse
i386                 randconfig-r2307-20261201    clang-24   sparse
i386                 randconfig-r2309-20261201    gcc-11.5.0 sparse
i386                 randconfig-r2311-20261201    gcc-14.4.0 sparse
loongarch                         allmodconfig    clang-19
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261201    gcc-9.5.0
loongarch             randconfig-1000-20261202    gcc-8.5.0
loongarch             randconfig-1001-20261201    gcc-9.5.0
loongarch             randconfig-1001-20261202    gcc-8.5.0
loongarch             randconfig-2000-20261130    gcc-10.5.0
loongarch             randconfig-2000-20261201    gcc-16.2.0
loongarch             randconfig-2001-20261130    gcc-10.5.0
loongarch             randconfig-2001-20261201    gcc-16.2.0
loongarch             randconfig-2200-20261130    gcc-16.2.0 smatch
loongarch             randconfig-2200-20261201    clang-19   smatch
loongarch            randconfig-r2100-20261130    gcc-16.2.0 cocci
loongarch            randconfig-r2100-20261201    clang-24   cocci
loongarch            randconfig-r2100-20261201    gcc-15.3.0 cocci
loongarch            randconfig-r2102-20261130    gcc-8.5.0  cocci
loongarch            randconfig-r2103-20261201    clang-24   cocci
loongarch            randconfig-r2104-20261201    gcc-16.2.0 cocci
loongarch            randconfig-r2105-20261201    gcc-16.2.0 cocci
loongarch            randconfig-r2106-20261130    gcc-16.2.0 cocci
loongarch            randconfig-r2110-20261201    gcc-14     cocci
loongarch            randconfig-r2111-20261201    gcc-16.2.0 cocci
loongarch            randconfig-r2300-20261201    gcc-16.2.0 sparse
loongarch            randconfig-r2301-20261201    gcc-13.5.0 sparse
loongarch            randconfig-r2302-20261201    gcc-16.2.0 sparse
loongarch            randconfig-r2307-20261201    gcc-10.5.0 sparse
loongarch            randconfig-r2308-20261201    gcc-9.5.0  sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                              allyesconfig    gcc-16.2.0
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261201    gcc-8.5.0
m68k                  randconfig-2001-20261201    gcc-8.5.0
m68k                  randconfig-2200-20261130    gcc-11.5.0 smatch
m68k                  randconfig-2200-20261201    gcc-9.5.0  smatch
m68k                 randconfig-r2102-20261201    gcc-16.2.0 cocci
m68k                 randconfig-r2102-20261201    gcc-8.5.0  cocci
m68k                 randconfig-r2103-20261201    clang-24   cocci
m68k                 randconfig-r2103-20261201    gcc-16.2.0 cocci
m68k                 randconfig-r2110-20261130    gcc-15.3.0 cocci
m68k                 randconfig-r2111-20261130    gcc-13.5.0 cocci
m68k                 randconfig-r2300-20261201    clang-24   sparse
m68k                 randconfig-r2301-20261201    gcc-16.2.0 sparse
m68k                 randconfig-r2303-20261201    gcc-10.5.0 sparse
m68k                 randconfig-r2307-20261201    gcc-14.4.0 sparse
m68k                 randconfig-r2310-20261201    gcc-15.3.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261201    gcc-8.5.0
microblaze            randconfig-2001-20261201    gcc-8.5.0
microblaze            randconfig-2200-20261130    gcc-14.4.0 smatch
microblaze            randconfig-2200-20261201    gcc-12.5.0 smatch
microblaze           randconfig-r2100-20261201    gcc-14.4.0 cocci
microblaze           randconfig-r2101-20261201    clang-24   cocci
microblaze           randconfig-r2101-20261201    gcc-14     cocci
microblaze           randconfig-r2101-20261201    gcc-14.4.0 cocci
microblaze           randconfig-r2101-20261201    gcc-16.2.0 cocci
microblaze           randconfig-r2102-20261201    gcc-15.3.0 cocci
microblaze           randconfig-r2103-20261201    clang-24   cocci
microblaze           randconfig-r2300-20261201    gcc-16.2.0 sparse
microblaze           randconfig-r2301-20261130    gcc-14     sparse
microblaze           randconfig-r2301-20261201    gcc-10.5.0 sparse
microblaze           randconfig-r2305-20261201    clang-24   sparse
microblaze           randconfig-r2306-20261201    gcc-10.5.0 sparse
microblaze           randconfig-r2306-20261201    gcc-15.3.0 sparse
microblaze           randconfig-r2306-20261201    gcc-8.5.0  sparse
microblaze           randconfig-r2310-20261201    gcc-10.5.0 sparse
microblaze           randconfig-r2311-20261201    gcc-11.5.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                      cu1830-neo_defconfig    clang-24
mips                      eyeq6lplus_defconfig    clang-24
mips                           malta_defconfig    clang-24
mips                  randconfig-2000-20261130    gcc-16.2.0
mips                  randconfig-2000-20261201    gcc-16.2.0
mips                  randconfig-2001-20261130    gcc-16.2.0
mips                  randconfig-2001-20261201    gcc-16.2.0
mips                  randconfig-2002-20261130    gcc-16.2.0
mips                  randconfig-2002-20261201    gcc-16.2.0
mips                  randconfig-2200-20261130    clang-20   smatch
mips                  randconfig-2200-20261201    clang-24   smatch
mips                 randconfig-r2101-20261201    gcc-16.2.0 cocci
mips                 randconfig-r2103-20261201    gcc-8.5.0  cocci
mips                 randconfig-r2104-20261201    clang-24   cocci
mips                 randconfig-r2108-20261201    gcc-16.2.0 cocci
mips                 randconfig-r2300-20261201    gcc-15.3.0 sparse
mips                 randconfig-r2303-20261130    gcc-14     sparse
mips                 randconfig-r2304-20261201    clang-24   sparse
mips                 randconfig-r2305-20261201    gcc-13.5.0 sparse
mips                         vocore2_defconfig    clang-20
nios2                          10m50_defconfig    clang-20
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261201    gcc-9.5.0
nios2                 randconfig-1000-20261202    gcc-8.5.0
nios2                 randconfig-1001-20261201    gcc-9.5.0
nios2                 randconfig-1001-20261202    gcc-8.5.0
nios2                 randconfig-2000-20261130    gcc-10.5.0
nios2                 randconfig-2000-20261201    gcc-16.2.0
nios2                 randconfig-2001-20261130    gcc-10.5.0
nios2                 randconfig-2001-20261201    gcc-16.2.0
nios2                 randconfig-2200-20261201    gcc-8.5.0  smatch
nios2                randconfig-r2101-20261201    gcc-16.2.0 cocci
nios2                randconfig-r2102-20261130    gcc-11.5.0 cocci
nios2                randconfig-r2103-20261130    gcc-8.5.0  cocci
nios2                randconfig-r2104-20261201    gcc-14     cocci
nios2                randconfig-r2104-20261201    gcc-15.3.0 cocci
nios2                randconfig-r2105-20261201    clang-24   cocci
nios2                randconfig-r2107-20261201    gcc-13.5.0 cocci
nios2                randconfig-r2109-20261130    gcc-16.2.0 cocci
nios2                randconfig-r2304-20261201    gcc-10.5.0 sparse
nios2                randconfig-r2307-20261201    gcc-14     sparse
nios2                randconfig-r2310-20261201    gcc-8.5.0  sparse
nios2                randconfig-r2311-20261201    gcc-10.5.0 sparse
nios2                randconfig-r2311-20261201    gcc-12.5.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261130    gcc-16.2.0
openrisc              randconfig-2000-20261201    gcc-16.2.0
openrisc              randconfig-2001-20261130    gcc-16.2.0
openrisc              randconfig-2001-20261201    gcc-16.2.0
openrisc              randconfig-2002-20261130    gcc-16.2.0
openrisc              randconfig-2002-20261201    gcc-16.2.0
openrisc              randconfig-2200-20261130    gcc-16.2.0 smatch
openrisc              randconfig-2200-20261201    gcc-16.2.0 smatch
openrisc             randconfig-r2100-20261201    gcc-13.5.0 cocci
openrisc             randconfig-r2101-20261130    gcc-9.5.0  cocci
openrisc             randconfig-r2102-20261201    gcc-9.5.0  cocci
openrisc             randconfig-r2105-20261201    gcc-13.5.0 cocci
openrisc             randconfig-r2106-20261201    gcc-9.5.0  cocci
openrisc             randconfig-r2108-20261201    clang-22   cocci
openrisc             randconfig-r2110-20261201    clang-24   cocci
openrisc             randconfig-r2110-20261201    gcc-16.2.0 cocci
openrisc             randconfig-r2302-20261201    gcc-15.3.0 sparse
openrisc             randconfig-r2306-20261201    gcc-11.5.0 sparse
openrisc             randconfig-r2309-20261201    clang-24   sparse
openrisc             randconfig-r2310-20261201    gcc-14.4.0 sparse
openrisc             randconfig-r2311-20261201    clang-24   sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                            allyesconfig    gcc-16.2.0
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261202    gcc-11.5.0
parisc                randconfig-1001-20261202    gcc-11.5.0
parisc                randconfig-2000-20261130    gcc-10.5.0
parisc                randconfig-2000-20261201    gcc-16.2.0
parisc                randconfig-2001-20261130    gcc-10.5.0
parisc                randconfig-2001-20261201    gcc-16.2.0
parisc                randconfig-2200-20261130    gcc-12.5.0 smatch
parisc                randconfig-2200-20261201    gcc-10.5.0 smatch
parisc               randconfig-r2100-20261201    gcc-16.2.0 cocci
parisc               randconfig-r2100-20261201    gcc-8.5.0  cocci
parisc               randconfig-r2102-20261201    gcc-16.2.0 cocci
parisc               randconfig-r2104-20261201    gcc-9.5.0  cocci
parisc               randconfig-r2105-20261201    gcc-16.2.0 cocci
parisc               randconfig-r2105-20261201    gcc-8.5.0  cocci
parisc               randconfig-r2106-20261130    gcc-8.5.0  cocci
parisc               randconfig-r2110-20261201    gcc-11.5.0 cocci
parisc               randconfig-r2301-20261201    clang-24   sparse
parisc               randconfig-r2303-20261201    gcc-13.5.0 sparse
parisc               randconfig-r2303-20261201    gcc-15.3.0 sparse
parisc               randconfig-r2306-20261201    clang-24   sparse
parisc               randconfig-r2306-20261201    gcc-10.5.0 sparse
parisc               randconfig-r2311-20261201    gcc-15.3.0 sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                      ksi8560_defconfig    clang-20
powerpc                  mpc837x_rdb_defconfig    clang-24
powerpc               randconfig-1000-20261202    gcc-11.5.0
powerpc               randconfig-1001-20261202    gcc-11.5.0
powerpc               randconfig-2000-20261130    clang-24
powerpc               randconfig-2000-20261130    gcc-11.5.0
powerpc               randconfig-2000-20261201    clang-24
powerpc               randconfig-2001-20261130    gcc-11.5.0
powerpc               randconfig-2001-20261201    clang-24
powerpc               randconfig-2002-20261130    gcc-11.5.0
powerpc               randconfig-2002-20261130    gcc-9.5.0
powerpc               randconfig-2002-20261201    clang-24
powerpc               randconfig-2200-20261130    clang-24   smatch
powerpc               randconfig-2200-20261201    gcc-13.5.0 smatch
powerpc              randconfig-r2102-20261201    clang-24   cocci
powerpc              randconfig-r2103-20261130    clang-17   cocci
powerpc              randconfig-r2103-20261201    gcc-13.5.0 cocci
powerpc              randconfig-r2105-20261201    gcc-14.4.0 cocci
powerpc              randconfig-r2107-20261201    clang-24   cocci
powerpc              randconfig-r2107-20261201    gcc-11.5.0 cocci
powerpc              randconfig-r2108-20261130    gcc-16.2.0 cocci
powerpc              randconfig-r2108-20261201    gcc-8.5.0  cocci
powerpc              randconfig-r2301-20261201    clang-24   sparse
powerpc              randconfig-r2305-20261201    gcc-15.3.0 sparse
powerpc              randconfig-r2307-20261201    gcc-9.5.0  sparse
powerpc              randconfig-r2308-20261201    gcc-14.4.0 sparse
powerpc              randconfig-r2311-20261130    clang-24   sparse
powerpc              randconfig-r2311-20261201    gcc-8.5.0  sparse
powerpc64                         alldefconfig    clang-24
powerpc64             randconfig-1000-20261202    gcc-11.5.0
powerpc64             randconfig-1001-20261202    gcc-11.5.0
powerpc64             randconfig-2000-20261130    clang-24
powerpc64             randconfig-2000-20261130    gcc-11.5.0
powerpc64             randconfig-2000-20261201    clang-24
powerpc64             randconfig-2001-20261130    clang-21
powerpc64             randconfig-2001-20261130    gcc-11.5.0
powerpc64             randconfig-2001-20261201    clang-24
powerpc64             randconfig-2002-20261130    gcc-11.5.0
powerpc64             randconfig-2002-20261201    clang-24
powerpc64             randconfig-2200-20261130    gcc-10.5.0 smatch
powerpc64             randconfig-2200-20261201    gcc-15.3.0 smatch
powerpc64            randconfig-r2100-20261201    clang-24   cocci
powerpc64            randconfig-r2101-20261201    gcc-8.5.0  cocci
powerpc64            randconfig-r2106-20261201    clang-24   cocci
powerpc64            randconfig-r2107-20261201    gcc-8.5.0  cocci
powerpc64            randconfig-r2300-20261201    gcc-13.5.0 sparse
powerpc64            randconfig-r2301-20261201    clang-20   sparse
powerpc64            randconfig-r2303-20261201    clang-24   sparse
powerpc64            randconfig-r2305-20261130    gcc-14     sparse
powerpc64            randconfig-r2306-20261130    clang-24   sparse
powerpc64            randconfig-r2307-20261201    gcc-8.5.0  sparse
powerpc64            randconfig-r2308-20261130    clang-24   sparse
powerpc64            randconfig-r2308-20261201    gcc-8.5.0  sparse
powerpc64            randconfig-r2309-20261130    clang-24   sparse
powerpc64            randconfig-r2309-20261201    gcc-12.5.0 sparse
powerpc64            randconfig-r2310-20261201    gcc-14     sparse
powerpc64            randconfig-r2311-20261201    gcc-15.3.0 sparse
riscv                             alldefconfig    clang-20
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261202    gcc-12.5.0
riscv                 randconfig-1001-20261202    gcc-12.5.0
riscv                 randconfig-2000-20261130    gcc-15.3.0
riscv                 randconfig-2000-20261130    gcc-9.5.0
riscv                 randconfig-2000-20261201    gcc-8.5.0
riscv                 randconfig-2001-20261130    clang-22
riscv                 randconfig-2001-20261130    gcc-15.3.0
riscv                 randconfig-2001-20261201    gcc-8.5.0
riscv                 randconfig-2002-20261130    gcc-13.5.0
riscv                 randconfig-2002-20261130    gcc-15.3.0
riscv                 randconfig-2002-20261201    gcc-8.5.0
riscv                 randconfig-2003-20261130    clang-24
riscv                 randconfig-2003-20261130    gcc-15.3.0
riscv                 randconfig-2003-20261201    gcc-8.5.0
riscv                 randconfig-2004-20261130    gcc-13.5.0
riscv                 randconfig-2004-20261130    gcc-15.3.0
riscv                 randconfig-2004-20261201    gcc-8.5.0
riscv                 randconfig-2005-20261130    gcc-15.3.0
riscv                 randconfig-2005-20261201    gcc-8.5.0
riscv                 randconfig-2200-20261130    gcc-8.5.0  smatch
riscv                 randconfig-2200-20261201    gcc-8.5.0  smatch
riscv                randconfig-r2101-20261130    gcc-8.5.0  cocci
riscv                randconfig-r2102-20261201    gcc-13.5.0 cocci
riscv                randconfig-r2102-20261201    gcc-14     cocci
riscv                randconfig-r2103-20261201    gcc-9.5.0  cocci
riscv                randconfig-r2104-20261201    gcc-16.2.0 cocci
riscv                randconfig-r2108-20261201    gcc-13.5.0 cocci
riscv                randconfig-r2110-20261201    clang-22   cocci
riscv                randconfig-r2301-20261201    gcc-8.5.0  sparse
riscv                randconfig-r2304-20261201    clang-20   sparse
riscv                randconfig-r2304-20261201    gcc-13.5.0 sparse
riscv                randconfig-r2305-20261201    clang-20   sparse
riscv                randconfig-r2305-20261201    gcc-16.2.0 sparse
riscv                randconfig-r2305-20261201    gcc-8.5.0  sparse
riscv                randconfig-r2308-20261201    gcc-11.5.0 sparse
riscv                randconfig-r2308-20261201    gcc-15.3.0 sparse
riscv                randconfig-r2310-20261201    clang-24   sparse
s390                              allmodconfig    clang-17
s390                              allmodconfig    clang-24
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261202    gcc-12.5.0
s390                  randconfig-1001-20261202    gcc-12.5.0
s390                  randconfig-2000-20261130    clang-17
s390                  randconfig-2000-20261130    gcc-8.5.0
s390                  randconfig-2000-20261201    clang-24
s390                  randconfig-2001-20261130    gcc-8.5.0
s390                  randconfig-2001-20261201    clang-24
s390                  randconfig-2002-20261130    clang-24
s390                  randconfig-2002-20261130    gcc-8.5.0
s390                  randconfig-2002-20261201    clang-24
s390                  randconfig-2003-20261130    clang-24
s390                  randconfig-2003-20261130    gcc-8.5.0
s390                  randconfig-2003-20261201    clang-24
s390                  randconfig-2004-20261130    gcc-13.5.0
s390                  randconfig-2004-20261130    gcc-8.5.0
s390                  randconfig-2004-20261201    clang-24
s390                  randconfig-2005-20261130    gcc-8.5.0
s390                  randconfig-2005-20261201    clang-24
s390                  randconfig-2200-20261130    gcc-11.5.0 smatch
s390                  randconfig-2200-20261201    clang-19   smatch
s390                 randconfig-r2102-20261201    clang-24   cocci
s390                 randconfig-r2105-20261201    gcc-15.3.0 cocci
s390                 randconfig-r2108-20261201    gcc-9.5.0  cocci
s390                 randconfig-r2109-20261201    gcc-8.5.0  cocci
s390                 randconfig-r2110-20261130    gcc-16.2.0 cocci
s390                 randconfig-r2110-20261201    gcc-9.5.0  cocci
s390                 randconfig-r2111-20261201    gcc-11.5.0 cocci
s390                 randconfig-r2111-20261201    gcc-8.5.0  cocci
s390                 randconfig-r2301-20261130    gcc-9.5.0  sparse
s390                 randconfig-r2301-20261201    gcc-15.3.0 sparse
s390                 randconfig-r2302-20261201    gcc-8.5.0  sparse
s390                 randconfig-r2303-20261201    gcc-16.2.0 sparse
s390                 randconfig-r2304-20261201    gcc-15.3.0 sparse
s390                 randconfig-r2306-20261201    gcc-8.5.0  sparse
s390                 randconfig-r2308-20261201    clang-24   sparse
s390                 randconfig-r2309-20261201    gcc-8.5.0  sparse
s390                 randconfig-r2311-20261201    gcc-14     sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                allyesconfig    gcc-16.2.0
sh                                   defconfig    gcc-14
sh                             hp6xx_defconfig    clang-24
sh                    randconfig-1000-20261202    gcc-12.5.0
sh                    randconfig-1001-20261202    gcc-12.5.0
sh                    randconfig-2000-20261130    gcc-12.5.0
sh                    randconfig-2000-20261130    gcc-16.2.0
sh                    randconfig-2000-20261201    gcc-14.4.0
sh                    randconfig-2001-20261130    gcc-14.4.0
sh                    randconfig-2001-20261130    gcc-16.2.0
sh                    randconfig-2001-20261201    gcc-14.4.0
sh                    randconfig-2002-20261130    gcc-16.2.0
sh                    randconfig-2002-20261201    gcc-14.4.0
sh                    randconfig-2003-20261130    gcc-16.2.0
sh                    randconfig-2003-20261201    gcc-14.4.0
sh                    randconfig-2004-20261130    gcc-16.2.0
sh                    randconfig-2004-20261201    gcc-14.4.0
sh                    randconfig-2005-20261130    gcc-16.2.0
sh                    randconfig-2005-20261201    gcc-14.4.0
sh                    randconfig-2200-20261130    gcc-16.2.0 smatch
sh                    randconfig-2200-20261201    gcc-16.2.0 smatch
sh                   randconfig-r2100-20261130    gcc-8.5.0  cocci
sh                   randconfig-r2100-20261201    clang-24   cocci
sh                   randconfig-r2100-20261201    gcc-14     cocci
sh                   randconfig-r2100-20261201    gcc-9.5.0  cocci
sh                   randconfig-r2103-20261201    gcc-14     cocci
sh                   randconfig-r2103-20261201    gcc-14.4.0 cocci
sh                   randconfig-r2104-20261130    gcc-8.5.0  cocci
sh                   randconfig-r2105-20261201    gcc-16.2.0 cocci
sh                   randconfig-r2106-20261201    gcc-9.5.0  cocci
sh                   randconfig-r2107-20261130    gcc-16.2.0 cocci
sh                   randconfig-r2107-20261201    gcc-8.5.0  cocci
sh                   randconfig-r2107-20261201    gcc-9.5.0  cocci
sh                   randconfig-r2108-20261201    gcc-9.5.0  cocci
sh                   randconfig-r2109-20261201    gcc-11.5.0 cocci
sh                   randconfig-r2110-20261201    gcc-13.5.0 cocci
sh                   randconfig-r2306-20261201    gcc-12.5.0 sparse
sh                   randconfig-r2306-20261201    gcc-9.5.0  sparse
sh                   randconfig-r2309-20261130    gcc-16.2.0 sparse
sh                   randconfig-r2310-20261201    gcc-15.3.0 sparse
sh                           sdk7780_defconfig    clang-20
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261201    gcc-14
sparc                 randconfig-1000-20261202    gcc-13
sparc                 randconfig-1001-20261201    gcc-14
sparc                 randconfig-1001-20261202    gcc-13
sparc                 randconfig-2000-20261130    clang-22
sparc                 randconfig-2000-20261130    gcc-16.2.0
sparc                 randconfig-2000-20261201    gcc-13
sparc                 randconfig-2001-20261130    clang-22
sparc                 randconfig-2001-20261130    gcc-14.4.0
sparc                 randconfig-2001-20261201    gcc-13
sparc                 randconfig-2200-20261130    gcc-14.4.0 smatch
sparc                 randconfig-2200-20261201    gcc-8.5.0  smatch
sparc                randconfig-r2102-20261201    gcc-14.4.0 cocci
sparc                randconfig-r2106-20261201    gcc-16.2.0 cocci
sparc                randconfig-r2107-20261201    gcc-14     cocci
sparc                randconfig-r2109-20261201    clang-22   cocci
sparc                randconfig-r2300-20261201    gcc-8.5.0  sparse
sparc                randconfig-r2301-20261201    gcc-15.3.0 sparse
sparc                randconfig-r2302-20261130    gcc-14     sparse
sparc                randconfig-r2302-20261201    gcc-16.2.0 sparse
sparc                randconfig-r2304-20261201    clang-24   sparse
sparc                randconfig-r2304-20261201    gcc-16.2.0 sparse
sparc                randconfig-r2305-20261130    gcc-16.2.0 sparse
sparc                randconfig-r2305-20261201    gcc-16.2.0 sparse
sparc                randconfig-r2306-20261201    gcc-14.4.0 sparse
sparc                randconfig-r2309-20261201    gcc-9.5.0  sparse
sparc                randconfig-r2310-20261201    gcc-8.5.0  sparse
sparc                randconfig-r2311-20261201    gcc-8.5.0  sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261201    gcc-14
sparc64               randconfig-1000-20261202    gcc-13
sparc64               randconfig-1001-20261201    gcc-14
sparc64               randconfig-1001-20261202    gcc-13
sparc64               randconfig-2000-20261130    clang-22
sparc64               randconfig-2000-20261130    gcc-13.5.0
sparc64               randconfig-2000-20261201    gcc-13
sparc64               randconfig-2001-20261130    clang-22
sparc64               randconfig-2001-20261130    gcc-8.5.0
sparc64               randconfig-2001-20261201    gcc-13
sparc64               randconfig-2200-20261130    clang-24   smatch
sparc64               randconfig-2200-20261201    gcc-9.5.0  smatch
sparc64              randconfig-r2100-20261201    gcc-14     cocci
sparc64              randconfig-r2103-20261201    gcc-16.2.0 cocci
sparc64              randconfig-r2109-20261130    clang-20   cocci
sparc64              randconfig-r2109-20261201    gcc-8.5.0  cocci
sparc64              randconfig-r2110-20261201    gcc-9.5.0  cocci
sparc64              randconfig-r2111-20261201    clang-22   cocci
sparc64              randconfig-r2302-20261130    gcc-8.5.0  sparse
sparc64              randconfig-r2304-20261201    gcc-15.3.0 sparse
sparc64              randconfig-r2304-20261201    gcc-16.2.0 sparse
sparc64              randconfig-r2307-20261201    clang-24   sparse
sparc64              randconfig-r2308-20261130    gcc-15.3.0 sparse
sparc64              randconfig-r2308-20261201    gcc-10.5.0 sparse
sparc64              randconfig-r2308-20261201    gcc-12.5.0 sparse
sparc64              randconfig-r2308-20261201    gcc-15.3.0 sparse
sparc64              randconfig-r2309-20261201    gcc-14.4.0 sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-14
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261201    gcc-14
um                    randconfig-1000-20261202    gcc-13
um                    randconfig-1001-20261201    gcc-14
um                    randconfig-1001-20261202    gcc-13
um                    randconfig-2000-20261130    clang-17
um                    randconfig-2000-20261130    clang-22
um                    randconfig-2000-20261201    gcc-13
um                    randconfig-2001-20261130    clang-22
um                    randconfig-2001-20261201    gcc-13
um                    randconfig-2200-20261130    clang-17   smatch
um                    randconfig-2200-20261201    gcc-14     smatch
um                   randconfig-r2100-20261201    gcc-16.2.0 cocci
um                   randconfig-r2101-20261201    clang-24   cocci
um                   randconfig-r2101-20261201    gcc-13.5.0 cocci
um                   randconfig-r2104-20261201    gcc-14     cocci
um                   randconfig-r2105-20261201    clang-24   cocci
um                   randconfig-r2106-20261201    gcc-11.5.0 cocci
um                   randconfig-r2106-20261201    gcc-8.5.0  cocci
um                   randconfig-r2109-20261201    gcc-13.5.0 cocci
um                   randconfig-r2109-20261201    gcc-14     cocci
um                   randconfig-r2111-20261201    gcc-13.5.0 cocci
um                   randconfig-r2111-20261201    gcc-14     cocci
um                   randconfig-r2111-20261201    gcc-9.5.0  cocci
um                   randconfig-r2300-20261201    gcc-10.5.0 sparse
um                   randconfig-r2303-20261201    clang-20   sparse
um                   randconfig-r2304-20261130    gcc-14     sparse
um                   randconfig-r2309-20261201    gcc-15.3.0 sparse
um                   randconfig-r2311-20261201    gcc-9.5.0  sparse
um                            x86_64_defconfig    gcc-14
x86_64                             allnoconfig    clang-24
x86_64      buildonly-randconfig-1000-20261201    clang-22
x86_64      buildonly-randconfig-1000-20261202    gcc-14
x86_64      buildonly-randconfig-1001-20261201    clang-22
x86_64      buildonly-randconfig-1001-20261202    gcc-14
x86_64      buildonly-randconfig-1002-20261201    clang-22
x86_64      buildonly-randconfig-1002-20261202    gcc-14
x86_64      buildonly-randconfig-1003-20261201    clang-22
x86_64      buildonly-randconfig-1003-20261202    gcc-14
x86_64      buildonly-randconfig-1004-20261201    clang-22
x86_64      buildonly-randconfig-1004-20261202    gcc-14
x86_64      buildonly-randconfig-1005-20261201    clang-22
x86_64      buildonly-randconfig-1005-20261202    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261201    clang-22
x86_64                randconfig-1001-20261201    clang-22
x86_64                randconfig-1002-20261201    clang-22
x86_64                randconfig-1003-20261201    clang-22
x86_64                randconfig-1004-20261201    clang-22
x86_64                randconfig-1005-20261201    clang-22
x86_64                randconfig-2000-20261130    gcc-12
x86_64                randconfig-2000-20261130    gcc-14
x86_64                randconfig-2000-20261201    gcc-14
x86_64                randconfig-2001-20261130    clang-22
x86_64                randconfig-2001-20261130    gcc-14
x86_64                randconfig-2001-20261201    gcc-14
x86_64                randconfig-2002-20261130    gcc-12
x86_64                randconfig-2002-20261130    gcc-14
x86_64                randconfig-2002-20261201    gcc-14
x86_64                randconfig-2003-20261130    clang-22
x86_64                randconfig-2003-20261130    gcc-14
x86_64                randconfig-2003-20261201    gcc-14
x86_64                randconfig-2004-20261130    gcc-14
x86_64                randconfig-2004-20261201    gcc-14
x86_64                randconfig-2005-20261130    clang-22
x86_64                randconfig-2005-20261130    gcc-14
x86_64                randconfig-2005-20261201    gcc-14
x86_64                randconfig-2100-20261130    clang-22   cocci
x86_64                randconfig-2100-20261201    clang-22   cocci
x86_64                randconfig-2101-20261130    clang-22   cocci
x86_64                randconfig-2101-20261201    clang-22   cocci
x86_64                randconfig-2102-20261130    clang-22   cocci
x86_64                randconfig-2102-20261130    gcc-14     cocci
x86_64                randconfig-2102-20261201    clang-22   cocci
x86_64                randconfig-2103-20261130    clang-22   cocci
x86_64                randconfig-2103-20261201    clang-22   cocci
x86_64                randconfig-2104-20261130    clang-22   cocci
x86_64                randconfig-2104-20261201    clang-22   cocci
x86_64                randconfig-2105-20261130    clang-22   cocci
x86_64                randconfig-2105-20261201    clang-22   cocci
x86_64                randconfig-2200-20261130    gcc-14     smatch
x86_64                randconfig-2200-20261201    gcc-14     smatch
x86_64                randconfig-2300-20261130    clang-22   sparse
x86_64                randconfig-2300-20261201    clang-22   sparse
x86_64                randconfig-2301-20261130    clang-22   sparse
x86_64                randconfig-2301-20261201    clang-22   sparse
x86_64                randconfig-2302-20261130    clang-22   sparse
x86_64                randconfig-2302-20261201    clang-22   sparse
x86_64               randconfig-r2100-20261201    gcc-16.2.0 cocci
x86_64               randconfig-r2105-20261130    gcc-8.5.0  cocci
x86_64               randconfig-r2105-20261201    gcc-14     cocci
x86_64               randconfig-r2106-20261201    clang-22   cocci
x86_64               randconfig-r2110-20261201    gcc-8.5.0  cocci
x86_64               randconfig-r2302-20261201    clang-20   sparse
x86_64               randconfig-r2302-20261201    gcc-16.2.0 sparse
x86_64               randconfig-r2303-20261201    gcc-15.3.0 sparse
x86_64               randconfig-r2303-20261201    gcc-16.2.0 sparse
x86_64               randconfig-r2308-20261201    clang-24   sparse
x86_64               randconfig-r2308-20261201    gcc-14     sparse
x86_64               randconfig-r2309-20261201    gcc-15.3.0 sparse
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
xtensa                   audio_kc705_defconfig    clang-24
xtensa                randconfig-1000-20261201    gcc-14
xtensa                randconfig-1000-20261202    gcc-13
xtensa                randconfig-1001-20261201    gcc-14
xtensa                randconfig-1001-20261202    gcc-13
xtensa                randconfig-2000-20261130    gcc-8.5.0
xtensa                randconfig-2000-20261201    clang-22
xtensa                randconfig-2001-20261130    gcc-12.5.0
xtensa                randconfig-2001-20261201    clang-22
xtensa                randconfig-2200-20261130    gcc-8.5.0  smatch
xtensa                randconfig-2200-20261201    gcc-10.5.0 smatch
xtensa               randconfig-r2101-20261201    gcc-15.3.0 cocci
xtensa               randconfig-r2104-20261201    gcc-16.2.0 cocci
xtensa               randconfig-r2105-20261201    gcc-9.5.0  cocci
xtensa               randconfig-r2108-20261130    gcc-11.5.0 cocci
xtensa               randconfig-r2301-20261201    gcc-16.2.0 sparse
xtensa               randconfig-r2305-20261201    gcc-15.3.0 sparse
xtensa               randconfig-r2306-20261130    gcc-13.5.0 sparse
xtensa               randconfig-r2306-20261201    gcc-15.3.0 sparse
xtensa               randconfig-r2307-20261130    clang-24   sparse
xtensa               randconfig-r2307-20261201    gcc-11.5.0 sparse
xtensa               randconfig-r2309-20261201    gcc-10.5.0 sparse
xtensa               randconfig-r2309-20261201    gcc-8.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
