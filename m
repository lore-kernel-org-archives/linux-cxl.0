Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331528;
	b=ArDm0Mn1qyFbMKfBLw2bK6fGK9UsFc0Y8Rz1Zq4h79D/NOxv+hzc0SeMQElW62NkYsI1
	 NbZ1YZp3h4fhdWlsaTqNBEFNPD+jTP0vpfkWF4IJoXfrpw0k+94mL+NF0UfkmR0NqETeM
	 8jkh9ZKCisbDqH99pLM+YWnVDA56hzt6fQSRsnLswy1i6Y/JZ43k1PLpyvWHx/nx+lrsx
	 a0iRqx48Xgsu46fi8FFfus4Fw+PyjRM2Z+qlZvu3wOQMfk+lnBeZDOisfonD5yJAwfase
	 y4K6X1oxy0ywobMcPhMhcLSqICJUcFLXD1gZ32PQJVKPYaxq39nerTU3/1Z2DvxT3rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331528;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=44PfJqDEHtfV6Nr2vc5eSTD4IXdUT5FOv0Q04/rQJi4=;
	b=JzpYt7n7dX8gOXdk353WhA8PrIH4Ms+BRMTZLV+O9+rbZxX3SkgXsBxRi7tBAYl9Y6la
	 ndN4bQZ88wCrHIJdOtbwWhDsR2AEtten6esgt/yXJ7Va4TGmhYkw7cAzE6A9Oi/tZ+CdQ
	 0/aGysTuxZmVwGajGWtpotpzXki7R7CUmribEg9yS+m+/x4cilsaK4POkuNxf9nl3tqVG
	 fHpBqK6wu8cDxa+ut8ziofugdIKqbPIXMXUKrYUbLqrRlIkeTr6IRJWYs7E8NYObt6Qyu
	 /pEKG1K16c3amENx16u3i1SZx/S52YaurYkPanRxMiPr6WfgNS95Ys2TQ627YX8NkcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D4GnmnbR;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4573E606A32C;
	Thu,  3 Dec 2026 20:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4573E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D4GnmnbR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796331529; x=1827867529;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=44PfJqDEHtfV6Nr2vc5eSTD4IXdUT5FOv0Q04/rQJi4=;
  b=D4GnmnbRwzfQFScdu6Trz2qtx017KPznh1QuEcA+2H10OJ5qKP+9pp8c
   tJ6aKYV8fGeADvnhfs2sWz8R3952Drxk+eKEIpqEOh57H0tBFRr4C+0HZ
   IQkLVCxVzEzyZxP7SUmnX7LrcLOZp5OrWCSzazf0cgL6RPGVWfwTPSc8y
   WPR26ADpLiPbV7CNpqYbN3f9uDySMbT3+H5oTos5SMtGFyQuN3sYLt11Y
   9E8fzw+5IAbUJ/sQWGf7DLOQmHe+81Fod/xnlX8CATvIz2OUVJZwKPYS0
   10TaGbA2FZhi4LJS675QTOadiN2fy0fadswY+H2LX/XtDSaa1rywgCM7y
   Q==;
X-CSE-ConnectionGUID: hlI8ACiQT/GjujL74KpIpg==
X-CSE-MsgGUID: dAET0XSGReKTkpMiK2s9hg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5279892"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5279892"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:58:48 -0800
X-CSE-ConnectionGUID: R7ACDxyjTG+20dUdclBjRQ==
X-CSE-MsgGUID: T1/X7/mYTre879NnKclrqQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14215790"
Received: from dwoodwor-mobl2.amr.corp.intel.com (HELO [10.125.108.55]) ([10.125.108.55])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 12:58:47 -0800
Message-ID: <0a6ac470-ee5d-44d4-a266-9425c6f0e637@intel.com>
Date: Thu, 3 Dec 2026 13:58:45 -0700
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
Subject: Re: [PATCH] EINJ, CXL: Use PCI domain for CXL root port error
 injection
To: Alison Schofield <alison.schofield@intel.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Tony Luck <tony.luck@intel.com>,
 Borislav Petkov <bp@alien8.de>, Hanjun Guo <guohanjun@huawei.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Shuai Xue <xueshuai@linux.alibaba.com>, Len Brown <lenb@kernel.org>,
 Ben Cheatham <benjamin.cheatham@amd.com>
Cc: linux-acpi@vger.kernel.org, linux-cxl@vger.kernel.org,
 Pei Gao <pei.gao@intel.com>
References: <20261105184643.907678-1-alison.schofield@intel.com>
From: Dave Jiang <dave.jiang@intel.com>
Content-Language: en-US
In-Reply-To: <20261105184643.907678-1-alison.schofield@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 11/5/26 11:46 AM, Alison Schofield wrote:
> CXL protocol error injection identifies the target root port to firmware
> using its PCI segment, bus, device, and function (SBDF).
> 
> The segment is taken from the PCI host bridge's domain_nr, which is
> only populated for emulated PCI domains. On ACPI systems, firmware
> receives segment 0 even when the target root port belongs to a nonzero
> segment, identifying the wrong PCI device for error injection.
> 
> Use the PCI domain of the target root port to obtain the correct segment.
> With the host bridge lookup removed, cxl_dport_get_sbdf() can return the
> SBDF directly.
> 
> Reported-by: Pei Gao <pei.gao@intel.com>
> Fixes: 12fb28ea6b1c ("EINJ: Add CXL error type support")
> Signed-off-by: Alison Schofield <alison.schofield@intel.com>

Reviewed-by: Dave Jiang <dave.jiang@intel.com>

> ---
> 
> The ACPI EINJ SBDF field limits the PCI segment to 8 bits, while PCI
> segment numbers can be 16 bits. A segment greater than 0xff would be
> silently truncated, potentially targeting the wrong device.
> 
> I'm unsure how likely systems are to use segments above 0xff. Is this
> a practical concern? Would a range check to enforce the ACPI limit
> be warranted in a follow-up patch?
> ---
>  drivers/acpi/apei/einj-cxl.c | 29 +++++++----------------------
>  1 file changed, 7 insertions(+), 22 deletions(-)
> 
> diff --git a/drivers/acpi/apei/einj-cxl.c b/drivers/acpi/apei/einj-cxl.c
> index e70a416ec925..4c8f014378bc 100644
> --- a/drivers/acpi/apei/einj-cxl.c
> +++ b/drivers/acpi/apei/einj-cxl.c
> @@ -47,25 +47,12 @@ int einj_cxl_available_error_type_show(struct seq_file *m, void *v)
>  }
>  EXPORT_SYMBOL_NS_GPL(einj_cxl_available_error_type_show, "CXL");
>  
> -static int cxl_dport_get_sbdf(struct pci_dev *dport_dev, u64 *sbdf)
> +static u64 cxl_dport_get_sbdf(struct pci_dev *dport_dev)
>  {
> -	struct pci_bus *pbus;
> -	struct pci_host_bridge *bridge;
> -	u64 seg = 0, bus;
> +	u64 seg = pci_domain_nr(dport_dev->bus);
> +	u64 bus = dport_dev->bus->number;
>  
> -	pbus = dport_dev->bus;
> -	bridge = pci_find_host_bridge(pbus);
> -
> -	if (!bridge)
> -		return -ENODEV;
> -
> -	if (bridge->domain_nr != PCI_DOMAIN_NR_NOT_SET)
> -		seg = bridge->domain_nr;
> -
> -	bus = pbus->number;
> -	*sbdf = (seg << 24) | (bus << 16) | (dport_dev->devfn << 8);
> -
> -	return 0;
> +	return (seg << 24) | (bus << 16) | (dport_dev->devfn << 8);
>  }
>  
>  int einj_cxl_inject_rch_error(u64 rcrb, u64 type)
> @@ -87,7 +74,7 @@ EXPORT_SYMBOL_NS_GPL(einj_cxl_inject_rch_error, "CXL");
>  
>  int einj_cxl_inject_error(struct pci_dev *dport, u64 type)
>  {
> -	u64 param4 = 0;
> +	u64 sbdf;
>  	int rc;
>  
>  	/* Only CXL error types can be specified */
> @@ -98,11 +85,9 @@ int einj_cxl_inject_error(struct pci_dev *dport, u64 type)
>  	if (rc)
>  		return rc;
>  
> -	rc = cxl_dport_get_sbdf(dport, &param4);
> -	if (rc)
> -		return rc;
> +	sbdf = cxl_dport_get_sbdf(dport);
>  
> -	return einj_error_inject(type, 0x4, 0, 0, 0, param4);
> +	return einj_error_inject(type, 0x4, 0, 0, 0, sbdf);
>  }
>  EXPORT_SYMBOL_NS_GPL(einj_cxl_inject_error, "CXL");
>  
> 
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4

