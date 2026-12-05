Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464507;
	b=MqGN1CB+13lbYAKy6mvy+bQmqUwr92WTw7LTBUO+s+dZ2JYZbQRuRMamtu186CUO1XEa
	 vSbk461jhB/Y2sp6zDZA2p2eY6dc/GCIxpoMSG2AQuRREQdnJXMr+EAWIeWH5JtTdHBNj
	 B7MS6Qx2cHAFy9Fbe26hKlDTVmy3wz2m+YGfElhoSMJqPIV4Qm/05S5+KPODt86KDvOrx
	 fL1GVHOUfHYvso4GvB6UHrWjUsszJGOpHnASfLgOPhCvmLn/StzSSA/cD6lrqJbSDhFTg
	 dfom/WNR8b36melwhghXyXeOaYONjWGDacBafjCvOaviVxLXPfAHToc23CgbqXWes5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464507;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=IR0FO3NFU8/Wd8eMTzy1HV/BWWxHvNm5/r3Q7rIajUY=;
	b=VOZbnia+lNbrBksUrdz13DxsKKezqgmsh+13SXDhUGPROSH4yav687hNRImBxVVJtWOr
	 Yr7GmdlEoy6/LvF2WqTP4mCuDrJm4lERZnnlc8uQHmRgOeAr4TTzVvJmThB0l4LvVTp7v
	 8WAifgyFcbOaKdCCvGruvIV/er3WzpjTw0cctBnWlk7ei8qzF9qL5HZ699tNFwKMiXq+B
	 gaD+mPfALJbLtsRmrG04TOPQzQiACjWTiGM8VCDAfZGr+1pASZEfvtkaprdKXsi0MQW66
	 uluApvDXcysgMFdX9wQrtvxY9CtJB2HtBlcfqMttbyYf1QUJVZNYHh0hFmurlESy3sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sp2swiH7;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0239A606A32F;
	Sat,  5 Dec 2026 09:55:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0239A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sp2swiH7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464507; x=1828000507;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=IR0FO3NFU8/Wd8eMTzy1HV/BWWxHvNm5/r3Q7rIajUY=;
  b=Sp2swiH7jCfHNYCoUv2OD8c1unIrc/waS/oiyBzWONDoP2BdGTW11cUG
   GFg7cf4qt41wVE9I4BgORRSe0IHqEG/AAfuxiwJk9dNE8oXshg10IiEAj
   ddF40WzzpfNq4HsCQR85XcVTiWGrAFEUkkjLwAwkGu/UKSsG0Lh+FUfi5
   BUp62WG61taPngQ+AMwSXnW0eZudjJNPuPED223uGeVLXUV8nUh0AzZKo
   drLL1Tm8rVSweQ54xYWmRhNLikcT650ZRwBK7cWKxsGziSFPA7pAhOqQS
   2KnnsK0BetJeMREFkHaatunSwT/PRupKgoPTvuU9gbpQrT80q+Dol6pYA
   Q==;
X-CSE-ConnectionGUID: iDu7QRfaQDet0YY/y/fuow==
X-CSE-MsgGUID: V/M23gEATFSVbZTYWk8xbQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5378796"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5378796"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:55:06 -0800
X-CSE-ConnectionGUID: 7CuXEl+/TMOfHSLxd2CPuQ==
X-CSE-MsgGUID: gyJONDBMQCmeN9NyJ84NgA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14700287"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa009.jf.intel.com with ESMTP; 05 Dec 2026 01:55:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmTo-00000001m0z-2X6x;
	Sat, 05 Dec 2026 09:54:56 +0000
Date: Sat, 5 Dec 2026 17:54:47 +0800
From: kernel test robot <lkp@intel.com>
To: Ahmed Tiba <ahmed.tiba@arm.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Tony Luck <tony.luck@intel.com>, Borislav Petkov <bp@alien8.de>,
	Hanjun Guo <guohanjun@huawei.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Shuai Xue <xueshuai@linux.alibaba.com>, Len Brown <lenb@kernel.org>,
	Saket Dumbre <saket.dumbre@intel.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>,
	Mahesh J Salgaonkar <mahesh@linux.ibm.com>,
	Oliver O'Halloran <oohall@gmail.com>,
	Bjorn Helgaas <helgaas@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-acpi@vger.kernel.org,
	acpica-devel@lists.linux.dev, linux-cxl@vger.kernel.org
Subject: Re: [PATCH v8 22/22] RAS: add firmware-first CPER provider
Message-ID: <20261204162703.D5ogdaSI-lkp@intel.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-22-157aac88560b@arm.com>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-22-157aac88560b@arm.com>

Hi Ahmed,

kernel test robot noticed the following build errors:

[auto build test ERROR on fe6ff8d5d675c01793b9f051d16055dd4aa75244]

url:    https://github.com/intel-lab-lkp/linux/commits/Ahmed-Tiba/ACPI-APEI-GHES-wait-for-RCU-readers-before-unmapping/20261203-134006
base:   fe6ff8d5d675c01793b9f051d16055dd4aa75244
patch link:    https://lore.kernel.org/r/20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-22-157aac88560b%40arm.com
patch subject: [PATCH v8 22/22] RAS: add firmware-first CPER provider
config: riscv-randconfig-1000-20261204 (https://download.01.org/0day-ci/archive/20261204/20261204162703.D5ogdaSI-lkp@intel.com/config)
compiler: riscv64-linux-gcc (GCC) 9.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204162703.D5ogdaSI-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204162703.D5ogdaSI-lkp@intel.com/

All error/warnings (new ones prefixed by >>):

   In file included from drivers/acpi/apei/ghes_cper.c:42:
   include/acpi/acpi_io.h: In function 'acpi_os_ioremap':
>> include/acpi/acpi_io.h:13:15: error: implicit declaration of function 'ioremap_cache'; did you mean 'ioremap_uc'? [-Werror=implicit-function-declaration]
      13 |        return ioremap_cache(phys, size);
         |               ^~~~~~~~~~~~~
         |               ioremap_uc
>> include/acpi/acpi_io.h:13:15: warning: returning 'int' from a function with return type 'void *' makes pointer from integer without a cast [-Wint-conversion]
      13 |        return ioremap_cache(phys, size);
         |               ^~~~~~~~~~~~~~~~~~~~~~~~~
   cc1: some warnings being treated as errors


vim +13 include/acpi/acpi_io.h

652261a7a86c884 include/acpi/acpi_io.h  Mark Salter       2015-03-24   8  
652261a7a86c884 include/acpi/acpi_io.h  Mark Salter       2015-03-24   9  #ifndef acpi_os_ioremap
2d6d9fd3a54a28c include/linux/acpi_io.h Rafael J. Wysocki 2011-01-19  10  static inline void __iomem *acpi_os_ioremap(acpi_physical_address phys,
2d6d9fd3a54a28c include/linux/acpi_io.h Rafael J. Wysocki 2011-01-19  11  					    acpi_size size)
2d6d9fd3a54a28c include/linux/acpi_io.h Rafael J. Wysocki 2011-01-19  12  {
2d6d9fd3a54a28c include/linux/acpi_io.h Rafael J. Wysocki 2011-01-19 @13         return ioremap_cache(phys, size);
2d6d9fd3a54a28c include/linux/acpi_io.h Rafael J. Wysocki 2011-01-19  14  }
652261a7a86c884 include/acpi/acpi_io.h  Mark Salter       2015-03-24  15  #endif
2d6d9fd3a54a28c include/linux/acpi_io.h Rafael J. Wysocki 2011-01-19  16  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
