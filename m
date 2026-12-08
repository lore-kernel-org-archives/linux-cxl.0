Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746476;
	b=nUm3hjoXhJy1Qpuz0P4rA034xqtJjjuqBrKxRz+AF3bJTlLpMPXJAEa9biR8tSH2e4No
	 +sG+ZmCAyTcMyYm1wyY30wg8Rm+eHYWMvEv0YhclWyd8AOm6DXUyT0Gh31rkxhgVKIzdO
	 N34vyrsEqHT0sHwqXYBFp+9k1dNYFsfr5Zd6cfqL4VkdWC5jtVHKd14J7vxipKc9jSp4L
	 wBuBE2ylkF/SVcSVXmfMTcv2LM03b8exMrOIXanS7BrubbQundnoj/qnxYskk4Nok6sit
	 zk7p/ZexXAMnRCMEp64qMNYFnkZhWi13wWHnCP6ibGUKIIKK3m2NdaFTXgO0DEhoLlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746476;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=76wKDQj6lvwMDK+cqL9orhHf7NWxfLM4Xf9HJkk0vTk=;
	b=nTGLFbPVYHUr4dk2HsYiCyUklLQ609tLvj0ZTNjy7nwyI1+a+3D7Ops5qeZRtEm56Yao
	 i5PuzZXLrVZsy2RFENTqLiKVjuNKd7nW+NWH2QTWFlHhuPJ/rC9SAB4/HaATz9GJgIMD4
	 zm/R21lx1OcW/DI2P8DH6M0Ct01onx+jv4xLjx227SwhWTEehfw8hjNTlbnzTdRAd2fAQ
	 coB17AhQmCROGhtcwXMLRqDcoJSeY0ayJdTCww4WrIXb/1dut5mbUM568IQRiNO5TflhV
	 ofC53FzKW1GhhZC40HX6I14oJZE4I8cBjzZ9Yl2lVfTp8oHh/pEw0gYyqBp6Ro3sc0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YGk6HQm3;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC23A606A32F;
	Tue,  8 Dec 2026 16:14:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC23A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YGk6HQm3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796746476; x=1828282476;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=76wKDQj6lvwMDK+cqL9orhHf7NWxfLM4Xf9HJkk0vTk=;
  b=YGk6HQm3hUuYTvJ7dHiNSebKi1rSMlmMJFwhH0bjmxqoXqdhy0vEA53b
   k0lQrSUM5D0ksczFZaZRKLr7hs5S7t5MzzADykmTeqpkgO9dOOzFyEjcK
   kpiA1Ui/uQ3DKJ0PC4UawVMSYoaHpMQv8VN+KqkpJ2jKwjKR1fseQ0zVQ
   jYy42IYEQyuOJrqR+UAlJUduczKo3Fn+KUQJGLTdTlt31QCAg4c7UcYKd
   lE3xDt+xLhIuzqWIxOneIcGF3NwqXL+B5OThQKgItDCCmlrJptieKv7Ut
   N5Llw2/lcifKP5qabzxY6AxFSlz7BQbMbL6G1Gn1QmKB9nD0BLwnFRHyV
   g==;
X-CSE-ConnectionGUID: iETk52edR6eqaX/HhPsa6A==
X-CSE-MsgGUID: WvmxI9BUR66CeZbvQ+yydA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5704610"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5704610"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 08:14:35 -0800
X-CSE-ConnectionGUID: TaeLD4HpRU6kOG1Y/LEhLg==
X-CSE-MsgGUID: Vl4BmG+USm2AlwXsmIr1Cw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15411974"
Received: from rchatre-mobl4.amr.corp.intel.com (HELO [10.125.108.191]) ([10.125.108.191])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 08:14:34 -0800
Message-ID: <63bdf0de-8424-49b5-8b0c-beb25980d544@intel.com>
Date: Tue, 8 Dec 2026 09:14:30 -0700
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
Subject: Re: [PATCH v2 0/2] cxl: Fail region creation for a root decoder
 without a CXL window
To: Unsung Lee <unsung0317@gmail.com>, linux-cxl@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, Davidlohr Bueso <dave@stgolabs.net>,
 Jonathan Cameron <jic23@kernel.org>,
 Alison Schofield <alison.schofield@intel.com>,
 Vishal Verma <vishal.l.verma@intel.com>, Dan Williams <djbw@kernel.org>,
 Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>,
 Richard Cheng <icheng@nvidia.com>, Ben Cheatham <benjamin.cheatham@amd.com>
References: <20261204135754.639574-1-unsung0317@gmail.com>
From: Dave Jiang <dave.jiang@intel.com>
Content-Language: en-US
In-Reply-To: <20261204135754.639574-1-unsung0317@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/4/26 6:57 AM, Unsung Lee wrote:
> When add_cxl_resources() trims or removes a CXL window, the window's
> root decoder stays registered without a resource, and creating a region
> under it oopses. Patch 1 rejects region creation for such a decoder and
> logs the decoder when it is left unpaired. Patch 2 corrects the
> add_cxl_resources() kernel-doc.
> 
> On the kernel-doc question: the trimmed tail is not usable, and has not
> been since pair_cxl_resource() was added in 0f157c7fa1a0, because a
> root decoder is only paired with a window that covers its whole HPA
> range. Making the tail usable would need a different pairing and HPA
> allocation, which is beyond this fix, so patch 2 changes the comment to
> match the code.
> 
> Changes since v1:
> - Shortened the commit message; setup details moved below --- (Alison)
> - dev_dbg() for a root decoder left without a window (Alison)
> - New patch 2 for the kernel-doc (Alison)
> - Rebased on cxl/next 5ee57f66c2

Hi Unsung,
Preferably I'd like patches based on Linus kernel tags and not cxl/next. But if you have specific functional dependencies, please call them out in your cover so the patch series can be handled accordingly. Thanks!

DJ
> 
> Test details are below the --- line in patch 1.
> 
> An AI coding assistant was used to analyze the bug, draft changelogs,
> and automate the QEMU testing. I reviewed the text and the results.
> 
> v1: https://lore.kernel.org/linux-cxl/20261121105714.1542859-1-unsung0317@gmail.com/
> 
> Unsung Lee (2):
>   cxl/region: Fail region creation for a root decoder without a CXL
>     window
>   cxl/acpi: Correct the add_cxl_resources() kernel-doc on a trimmed
>     window
> 
>  drivers/cxl/acpi.c        | 18 ++++++++++++++----
>  drivers/cxl/core/region.c |  2 +-
>  2 files changed, 15 insertions(+), 5 deletions(-)
> 
> 
> base-commit: 5ee57f66c2cc4565b35967ef64a02de2df1fe0ab

