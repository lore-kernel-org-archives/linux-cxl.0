Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765323;
	b=2U0ske/F7GpSaBZlxht0MjBh8cEmSKGB3kGTWIjUCizDcoc5IpsxhGf6g98i3NHY7N+l
	 PXibBejnZgWVXrf3ZOc6GzaS4GDQKCkKd7WlAScE1ifDH7zdBHy7dCALbY3OvEWp67qpZ
	 i8ZzEU4h7YFtRXqkx3spj7jKz2OSJOk7fjXFgl7ahpFva6qroFWRUFWYfG4jMJ3eO+36W
	 YH0OzqJPYrN/8VTGQxK2avBHowM/8M0TFzVhYF5RsJE6frWPE+u78tGtrlW6Mn5FROujq
	 1AZ+ZLQZd3AFCFIH2yoUHIx9LFer7kQFgZdP1OdBPU3/2JEW/9utwP4RsF9vjEe5n1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765323;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=GCxcnpyJOkhkCnFTSDXAWaoaYklrYlGkAc5QZu77HWw=;
	b=h5uP0SfzICebr/e6M5apDU2JOsChxHk3UDag5BgIWg5Y2t3OunYlDFOEXrEmiNf28p75
	 6LEXVKhqDyp8AVn9BuNsSL5ER9ViDbD4NoagVXv+uOXMADxsut4+mBTo086x4ExbELm6G
	 vufnYAOGWwVqVp4UJIbnxJ+rj5oFT3ojrRc6P24bhfvwifw4nhNC4GNamVd20vzDSl492
	 v4iwp8NlQ1BYGo6zg5Um17ImADvqpTAFRn3AsERjLIZgHBXRDaYNq+hOmD2N37PhYnYQA
	 dtR7UqpQrD0/W4QzVy9CLAUxesssjoclpnnpxN0tr8t5cbNOicWOM+rsOtL2svqigUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="HmG/N+IM";
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2927B606A32D;
	Tue,  8 Dec 2026 21:28:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2927B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HmG/N+IM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796765323; x=1828301323;
  h=from:subject:date:message-id:mime-version:
   content-transfer-encoding:to:cc;
  bh=Bv+KzTZ7ajWXaAJYrISPUVby8tYrRRd91UqawHuu8Wg=;
  b=HmG/N+IM8Tmms4w8UYjm8eEHKkbOTT0YfP/0AtK2aJSMyp3Qnm+4auag
   ivcq0h61wLwlp6J5luTqGn4blNO0zbLr/6tQ71IgF9MLFKQ28tdhaxJ7E
   hESKqNH68os65qC6ueiYN9FJDc/qlkWGr63MxPUCBjCU22CO8yytlwmpo
   2MAFrAX0+V+22rs03c/HgO/9L+yglVMq+uLYP+XnV3R1eVg1EbUU89i8B
   F7IIh6CZ/a4GhTCVmJX3fxyS0/i4HyxjLbrioVbJdi/1RAUzYT3vZQYCI
   bKbZ9ojq/3Mn6f6NRHLED12x+ZCfGWdPqGjo/2c7K3EDUKLvJMU0dkUhQ
   w==;
X-CSE-ConnectionGUID: AnbAV0YDSf6nmzDxjNwQXA==
X-CSE-MsgGUID: 88FNyXWFS/Go6U3Karo3XA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="70071"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="70071"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 13:28:43 -0800
X-CSE-ConnectionGUID: m2hyJS4VQR2tQxFDYE5vAA==
X-CSE-MsgGUID: 4yEFIo75QmG+me3T0iJwMg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15227665"
Received: from vverma7-desk1.amr.corp.intel.com (HELO [192.168.1.200]) ([10.125.108.202])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 13:28:43 -0800
From: Vishal Verma <vishal.l.verma@intel.com>
Subject: [PATCH 0/2] Update Vishal Verma's maintainer entries and email
Date: Tue, 08 Dec 2026 14:28:28 -0700
Message-Id: <20261208-b4-vishal_maint_update-v1-0-0ec55310424b@intel.com>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0QqEIBCF4VeJuU4wWyJ6lYgYdaqJslCLIHr3d
 bfLD875bwjkmQI02Q2eTg68uYQiz8BM6EYSbJNBSVUVStZCf0RaTbj0K7KL/bFbjCSMrC1WpUa
 rB0jn3dPA1z/cdq/DoWcy8VeD5/kClKbg1XoAAAA=
X-Change-ID: 20261208-b4-vishal_maint_update-c08da63badbf
To: nvdimm@lists.linux.dev
Cc: linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Vishal Verma <vishal@kernel.org>
X-Mailer: b4 0.17-dev-e5168
X-Developer-Signature: v=1; a=openpgp-sha256; l=717;
 i=vishal.l.verma@intel.com; h=from:subject:message-id;
 bh=Bv+KzTZ7ajWXaAJYrISPUVby8tYrRRd91UqawHuu8Wg=;
 b=owGbwMvMwCXGf25diOft7jLG02pJDNkSZS369+us3PYK8HOufPkquKGUOcGiT+BWU99r8yjOA
 6H/6ks7SlkYxLgYZMUUWf7u+ch4TG57Pk9ggiPMHFYmkCEMXJwCMJE1LYwMv3InRws8O9w1aYWD
 pHxFS+0F1/7ETMs1ccybXm75On0BG8NfkQfCy7lrhV5IOYr8T4wKmG0SOyWy8anxuX79196PkkP
 4AQ==
X-Developer-Key: i=vishal.l.verma@intel.com; a=openpgp;
 fpr=F8682BE134C67A12332A2ED07AFA61BEA3B84DFF

My Intel email will stop working soon.

Update .mailmap to point at my kernel.org address. Move myself from M:
to R: roles for NVDIMM, DAX, and CXL.

I expect this can go in via the NVDIMM tree with acks from CXL.

Signed-off-by: Vishal Verma <vishal.l.verma@intel.com>
---
Vishal Verma (2):
      mailmap: Update Vishal Verma's email address
      MAINTAINERS: Move Vishal Verma to reviewer for CXL, DAX and LIBNVDIMM

 .mailmap    |  2 ++
 MAINTAINERS | 10 +++++-----
 2 files changed, 7 insertions(+), 5 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261208-b4-vishal_maint_update-c08da63badbf

Best regards,
--  
Vishal Verma <vishal.l.verma@intel.com>

