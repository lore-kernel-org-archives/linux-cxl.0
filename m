Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037578;
	b=yIyJ9aF/tAeUR9AdPSomRC6jYu4NmrT3efXPXEwdXj44Uu2RPfu37Kpv8wQzOdcHBOB5
	 epW1Wocx7xHYAgX7gpO4E4FzbtpWM3uqYjc5+MVlwhKMGy/j41muepJvaO3qU1XTXZS7A
	 icjo3aT/bu8++QG3Mjeo2kBhgAREfDUE5O2c33ok0BFdLqWFBMhu/nkEWuQFcW14XcAzL
	 jHTKyPoRLwDHq2EXmngmwOv4rBrhOb/4xFW/6PaGDLgWAAPmH1aJNv0rq+paDB9L4dqos
	 e7qdlyKShGGOX70zv/MjfFcs76XlGSTz+OJ8JzZjmE/19lRdJdsZ9HoQpItaxPikUUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3mxVZ1vw8wdKH/Y5fNbrDIK1m7FSO/esP3dcPczPusw=;
	b=RburUvi/A0su15mwV9asfBiWDg4EpWJU0Hyeks1CnO4dzrhWeLCX80lbqfqHCsvq7oAh
	 ZN9jxFuwLi53GpntPneVmQTDTnSHjjeS26cG+TUyAFlXu8qB8/x9nHxHZLsqyJR+lEERl
	 EHT1YPMQklCMRAABNH+5gN5OkeuBBP5M4U1lBGYmMhT2oZrjci4MJNbl8WnlPw59IIifI
	 WEzWk9QJRihLHcIOE2g8hoEM+FQU6TfwYk2nhLFbJlTXQGFcfbt84RsNmYne97iDDtRIs
	 2PI3B3NEG+Yq4pcdCVgiP8dK/lSU/FVXzhnIUiLMzBnjUUJQ4paL3F4B8UGsV/WOOmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VQfjvGbD;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A0A606A31D
	for <linux-cxl@vger.kernel.org>; Sat, 12 Dec 2026 01:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3A0A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VQfjvGbD
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3282db206d3so3221689eec.0
        for <linux-cxl@vger.kernel.org>; Fri, 11 Dec 2026 17:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037577; x=1797642377; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3mxVZ1vw8wdKH/Y5fNbrDIK1m7FSO/esP3dcPczPusw=;
        b=VQfjvGbDqppEd9KMTC+z3+cVWB49dPOE1HL3HQBxfDCRrA+1a+bzEVvQLTeKSQSvpd
         Bt6OPiMj8cgoQ/mrp5nKhPUl7F9BEIlaJ/rURV7+nptoohbB0ZVfxvCQJhlsPW+iOMwC
         0mgiRDmMgybcBOGNJCJ5rLPzmZAy35vm5VG9gFhyg1i8hDSMDF3zLXOje7oAaaXBIPuh
         8gpbbE0ZhJLvA5sOVlMN0TGDHWINrPqJAMtaZOWwE2xG+XFLH9EHZGIMpCG71fSl2Uhe
         9kKX2ZJJNHiQdJc5hFJF4mpe2LN5FB7VejvpW31f1HKwZdHT7D+0hyLTm5ynnyatH119
         G7Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037577; x=1797642377;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3mxVZ1vw8wdKH/Y5fNbrDIK1m7FSO/esP3dcPczPusw=;
        b=h3275oOdDH8eYio0zRepS5jaQTrU8CP7I3m2tWvGYtKGTqG8lhkSPHx28MqlwY6Trd
         vKsY7BWWpBhOYXC1AkuV9x+E8R+eX8lC3gN/VQS/9GJDuEroaKFyOZzVJYED7pa7otir
         R8vLPV+/DVsjY/JCO1ozZC9AiUp6BF2gBj1kKvpZ/SkSkJVQozmZ4fsQwEFwA8UmqWPC
         KdGq2nu2Hbkz5Iirfffidl/5eu3sQOiQw8Ze326lLXL9ci/TZQE4MU+GOUVC7I5cn8kF
         qvfcJgVxz5v0OuY//0f6thRie65NIWmTaOjc5vNoBjMYpF1mYiAjKMPhxoaUV0xMeKvW
         1LKA==
X-Forwarded-Encrypted: i=1; AL+hErHtEiE8PU7glsN4oV1k+sxARDk42OgqQojQx51KqCBgGFp9rTtP1zmisgb23KaukqDuAvxS9ePDttU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMp5KUgydMheCKBbOqBI2bKyVyK74BrcpPegHuCb/Pbn93RGrX
	Wlqi9GBysXT+1aEQ289L2jRA/65+TdeMQvsxDZpUgEirkn+6igbn5ZJ7
X-Gm-Gg: AZFdTZceJDV748vDDefh4bXa6TteB8rMjSupBuSpE3qwwF4Z2GjS7VkLctH2vTt6yOX
	/EF4R67EmFyB0XaQjemC81LD7M+cxW2+tnG6Z0dPLw2Ekt8G3hInq5dDYE3CUu9U2y/DusX81TN
	Yuof6V+GndrTRKnjZe7ZjVaf1UE9H5BO9q5cixo2hW9hJ/VmH55NtuAse6eVyPqVBx26FSkYB8Y
	A9iO3UpgVBAzxNWvZZFH+ilMIaoQUqZejaSmiTsk/eqg9NdFNFFIfNsHnwHi6uRuROWORewsNbA
	MEOIY8TD1bT8oGT6gURkXNt3aTLHVV93MZ1f6ELcfH1XhJUN9Q1UscK+pZGRF0kfBnToWyVvJyk
	FMi7gEI1P/UmgWYEpaii+AhqN6S+hMiahANgZWb+uozZkJDQ8FgPywS3zO+gCMVXsrwWlUHdc2h
	Qz8UrvRoo27GkFK0qorYSHGtTlbuKXp8rGNhG7daxeHc659ejEntqQOL2KkBhHHr/gedyhEidF8
	66aGgufr9Ez5T0wdKJrjI7I4zdDI7ZInnL2gx5jkWvm9gnx4U/OpUezmB/xkVsrQhUIJtAWNIDe
	CU46rOmNwIxDfx4bhpT2yUOPdo9RuRCA4gwsLASGtonWR/a9kU1xQJFGoSs=
X-Received: by 2002:a05:7300:3b28:b0:377:678:2309 with SMTP id 5a478bee46e88-389e35ee342mr4616155eec.15.1797037576576;
        Fri, 11 Dec 2026 17:06:16 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm1794023eec.14.2026.12.11.17.06.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:06:16 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Sat, 12 Dec 2026 10:07:56 +0900
To: Alison Schofield <alison.schofield@intel.com>
Cc: Anisa Su <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org,
	nvdimm@lists.linux.dev, linux-kernel@vger.kernel.org,
	Dave Jiang <dave.jiang@intel.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Davidlohr Bueso <dave@stgolabs.net>, Ira Weiny <iweiny@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Fan Ni <nifan.cxl@gmail.com>, Li Ming <ming.li@zohomail.com>,
	Benjamin Cheatham <benjamin.cheatham@amd.com>,
	Gregory Price <gourry@gourry.net>,
	Richard Cheng <icheng@nvidia.com>
Subject: Re: [PATCH v1 07/14] cxl/mem: Drop misaligned DCD extent groups
Message-ID: <axyebG7JRqs6bqk-@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-8-anisa.su@samsung.com>
 <aw3VbRx9lB6kHsNA@aschofie-mobl2.lan>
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
In-Reply-To: <aw3VbRx9lB6kHsNA@aschofie-mobl2.lan>

On Mon, Nov 30, 2026 at 11:58:37AM -0800, Alison Schofield wrote:
> On Thu, Nov 05, 2026 at 08:02:31AM +0900, Anisa Su wrote:
> > From: Ira Weiny <iweiny@kernel.org>
> > 
> > Add an alignment gate, cxl_validate_group(), that cxl_add_pending() runs
> > before realizing a tag group: every extent in the group must have its
> > start_dpa and length aligned to the dax region's mapping granularity.
> > A misaligned extent makes the resulting dax device unusable, so drop
> > the whole group rather than accept a partial allocation that would
> > surface a broken dax_resource.
> > 
> > Based on patches by John Groves.
> 
> With one tiny cleanup below,
> 
> Reviewed-by: Alison Schofield <alison.schofield@intel.com>
> 
Sorry, dropped your rb because v2 uses HPA to check alignment with the
dax region. The check is moved into cxl_validate_extent(), where the
endpoint decoder for the extent is resolved, so we can get the HPA.

Thanks,

Anisa
> 
> > 
> > Signed-off-by: Ira Weiny <iweiny@kernel.org>
> > Co-developed-by: John Groves <John@Groves.net>
> > Signed-off-by: John Groves <John@Groves.net>
> > Co-developed-by: Anisa Su <anisa.su@samsung.com>
> > Signed-off-by: Anisa Su <anisa.su@samsung.com>
> > Tested-by: Wonjae Lee <wj28.lee@samsung.com>
> > Tested-by: Junhee Park <jh9934.park@samsung.com>
> > Tested-by: Heesoo Kim <habil.kim@samsung.com>
> > ---
> >  drivers/cxl/core/mbox.c | 46 +++++++++++++++++++++++++++++++++++++++++
> 
> snip
> 
> > @@ -1395,6 +1397,19 @@ static int stage_pending_extent(struct list_head *pending,
> >  	return 0;
> >  }
> >  
> > +/*
> > + * Extents need to be aligned to dax region's mapping granularity.
> > + * Use PMD_SIZE, since cxl_dax_region_probe() calls alloc_dax_region with
> 
> s/alloc_dax_region with/alloc_dax_region()
> 
