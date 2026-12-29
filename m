Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507597;
	b=e6HEOjGfHd0OSB/87w98ho3VH183IPc4QOoUWl05qVncPMhAx/s2V56DMuvjAUqTKewX
	 nYRlFafFE8pGCTxYmlrj7ufhHc5K6e3WY/3KUXdydInuyiciEZt2mZhegmJpeZ6r3Ixqf
	 oY4wM8PW3rHTd6HQtIXqU1l5lcJBZLXiAa77WcTfg9hTmjf8UIx7LQ9fPPR7YEKeWhiKH
	 Jqw0U+r7XHapiufEYk8gho/5cs7ZF7BnJ+JnkZ8f33j2EYkG5q6Eta2tETPEBkS/ypQIb
	 ogVv+24vSOkPjfiYRm5WkL/HrcQ5yXvsseEBFaPKWGDIpFL3GaXRHVN9NlZpXEJ8tcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507597;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:Sender:
	 X-CM-SenderInfo;
	bh=FwQpf/wr3VgpJkglKWQ61EOrm4sIBJWlgHs4z4/VoWU=;
	b=mbsJe8nFPE8XRJPWYSqHtAcdXEMSPywpnP9FCOxc7PTYN1n5BgksNUAJQ1YORmoy32iB
	 gE158V3VxtWT8vJ+z1+NsIRvfmk0CUc6/MDbR5ONF7DiaYeVIQGnNK+XnMh/djWm7A33y
	 hbwp33v2SzMmG77YOcDfYSy2tUmO8BrLWE39MUcheHktKBPfMvvqS9z6ltJQiGfNBmOwZ
	 sMBkRDFMOhxaxiGDEKeHe2LT/LM+1j/AhvaRPzXvoSJ99N6Ps67aj2058e7egJ5jhZ6F2
	 xuF13pkFzvJil9r81NGdrK0jccrfue4JSlpsfi8I0pi9AtNIQjN2w7zdqt4hOIAbw8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GxytB8ZB;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EB32606A31F;
	Tue, 29 Dec 2026 01:26:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EB32606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GxytB8ZB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version:
	Content-Type; bh=FwQpf/wr3VgpJkglKWQ61EOrm4sIBJWlgHs4z4/VoWU=;
	b=GxytB8ZBzmzsUeJ2Kut6GC+1Lfkphw5+4TId1NLvY3A/HzmBoIeyJ/0PpQPFbD
	lw9/Xgw9AjQKuKKI6weVqULokbikycgaRdLn0oFg16aO8nGe0M+KEdcHwpQFZ9UO
	6i98DJGgNq6w+j/T8Jb/tZ8Z+PQ3tpmJeVdOouPZxFJB0=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDHpiMPDDNrqdHqRw--.21950S2;
	Tue, 29 Dec 2026 09:25:40 +0800 (CST)
From: Yongxin Yang <yangyongxin@kylinos.cn>
To: Dave Jiang <dave.jiang@intel.com>,
	Davidlohr Bueso <dave@stgolabs.net>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Alison Schofield <alison.schofield@intel.com>,
	Vishal Verma <vishal.verma@intel.com>,
	Ira Weiny <iweiny@kernel.org>,
	Dan Williams <djbw@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Priyank Rathod <rathodpriyank@google.com>,
	Richard Cheng <icheng@nvidia.com>,
	Tony Luck <tony.luck@intel.com>,
	Borislav Petkov <bp@alien8.de>,
	Hanjun Guo <guohanjun@huawei.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	Len Brown <lenb@kernel.org>,
	Li Ming <ming.li@zohomail.com>,
	Robert Richter <rrichter@amd.com>,
	Ben Cheatham <benjamin.cheatham@amd.com>,
	linux-cxl@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v12] cxl/core: Create EINJ debugfs files when EINJ is initialized
Date: Tue, 29 Dec 2026 09:25:35 +0800
Message-Id: <20261229012535.596928-1-yangyongxin@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261215024813.710553-1-yangyongxin@kylinos.cn>
References: <20261215024813.710553-1-yangyongxin@kylinos.cn>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDHpiMPDDNrqdHqRw--.21950S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Jw4UKrWfuFyxtryUJry7Wrg_yoW3GrXEv3
	W0yrWDKw4I9FWxZayxWryDXrZYka10q34UWry5Ary3KFWfAa4xJwn7Zas7Ww18GrWq9r98
	Jrs8tw47Ar1UujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUjyCJPUUUUU==
Sender: yang_yongxin123@163.com
X-CM-SenderInfo: 51dqwsp1rqw5tlqrjji6rwjhhfrp/xtbC5BSvTWszDBSXegAA3-

Hi Dave, Davidlohr,

A gentle ping on v12.  Priyank reviewed it on Dec 17 and gave his
Reviewed-by; his only comment is a non-blocking nit about moving
debugfs_lookup() below the RCH/root-port check in
cxl_debugfs_create_dport_dir(), which I can fold into a v13 if you
prefer.

I noticed the series wasn't in the cxl-for-7.5 pull.  Is it on your
radar for 7.6, or could it still make a 7.5 follow-up?  It still applies
cleanly to current linux-next (20261221).

For context, the patch fixes the built-in case where cxl_core_init()
runs at subsys_initcall and einj_init() at device_initcall, so the
is_initialized() check in the debugfs setup always reads false and
einj_types is never created (Fixes: 8039804cfa73).

Thanks,
Yongxin

