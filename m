Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486863;
	b=NeKEX0Su2TjAcuMwol9xzAcP705PL0LpDobv5nmqhP64nhn/bTg3oRImo4pKWJ0Ae/Hw
	 8G3dE2U6ppznyyD5BH4/RHosTYxuM8G3pbwNJqh8ObxAAbj/puYJXIrMydatbRA/PB2Vf
	 2wZ45nhFShDvCPfnXLs5FcHiTXT1OD1kRE1TIFGykevwDsBQglOwyU0e5G6rgNaaX7C46
	 eFzTVvRaJ1Ndf0ICjmBSXVaEXs5TcPjejasZKXmUNA3E8nZ1OJkpGyBcdmjp2OhbOtWFL
	 w+9AmUgTz65F9vhJwQ2whflB/xLsnmzhtK37Jw10ZSC63GUs8N8tV0038uQEea9ezVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=sYYoNH7NcMUmwlMYE7YXpAqhEpBVmBXsqf6kNKjfnGM=;
	b=mbepLCyXjwjHfVeLlcKcbq+LtMF/TWk+4dNFh6vnPAxu605u3y0H7AXZ29clBHGzsOVi
	 HB9ldOnLWSbrZ4dIKfX+pFywCs6VY9cVkTVcvvcnKa7ezUfg/+VRVRlua70VBYyvPcXOv
	 npVeIW2sudn68nKK+2kgfLXc/b0By2qBEGo08XmfTkHxSoPfO06uaRhToeob7A3kJXaAM
	 7a34pNGuQ8b8FaAYlaAerCo0SwCZKRtD7dDSAxjrD3PyJl5SZcvZq34ZtbjW6TcibIjZE
	 hF/DrdkYyhgiudjGx4Fe7ghVgSFmWpmDsdDJIZLJzHmo2Jxp6jRLtzJX3eR+2WRJ+jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=F82iuaqc;
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC701606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 05:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC701606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=F82iuaqc
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-50a3033c316so239119fac.0
        for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 21:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797486861; x=1798091661; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sYYoNH7NcMUmwlMYE7YXpAqhEpBVmBXsqf6kNKjfnGM=;
        b=F82iuaqcti/+aJQrxblweMkWz2Shp57Yvktu7D7bU1YikvTkQRx7SrrZr04IdRmIAu
         YDqXVGuvSfbzPS6F6vX62p1dluJEfmZxZdWRad6ICkI17dQ6vaxoB6VHfdBUCa5hyCDU
         o81wH3RTmvB9hpKHSQbS5qpDcWEKDhidJPONtekM7qgADwQzg5CeQlv/VNbrd9jy5fjc
         aUxAZhZU12MdisrBB18D7CsOKAVbqFymcgVuINYawKHNFF3UNjCfc//n8a+j4HOPuj+I
         LdLnuEcKFztqf3dWTsU7DUiGj6zRCWPhnl4mzcjn+/sB+Lf2NdZWPr1aWkiYMakRR+7T
         L3LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486861; x=1798091661;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sYYoNH7NcMUmwlMYE7YXpAqhEpBVmBXsqf6kNKjfnGM=;
        b=cED+6N4dtXVnPznxSLLnCi7Iz/2Na6IrATgkwZSUyZzRek8rrY4XyoEjCiLrGrqn1V
         Kt8UQxYp+YvomMIkMtMgNmOgQWXyYLihuxj5yXhrTQC22S+jBDE1E+euCsc1KY+cf/YU
         /wn8J5x4pFVcvMy8FevE96NiflMYf4BjILYILO1mCEI5omzDBkexmcQO6lkZYV0RkOr1
         kl2uADOz5TzeoD3mLBMRdVoRbuZgAvF74+525mDUpXHrCyypCO52xdWDe1A/BJgTaCNM
         hwBl6b7ccPGyG7Iky7Kf04wwCf7lZ2yBoQ43bKWAOtsXhKyPqTUgP+dK7zwNH/6BK9VX
         9M4w==
X-Forwarded-Encrypted: i=1; AL+hErGEk+soVgqQbxajMTyRP6mZwdOusVvEW11CtHgDwjFus8eK7K1CKSJL6X/lGVBrqLO0xrSZgfub9Tg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNP2XCbXuGJs/jTz5kbYCP/tlp/QIYZ65Xdn7Ex+NttyGSnepF
	WZJNfK1GrKWsa7YMvDQ0bXF05z0OVCRAWm/E4LJ/XmyFguvW/S1xnK+ht/whDOHBW4EjN5NFpc/
	tDEki
X-Gm-Gg: AZFdTZcYzdrVmxgr3OYNR2xSURhQVTLBGL9LCAJCKrW9zyYwLsWXTbUjbrqhBY9TjVz
	ky0CvSQHc02jDL60fuvQVcGQp92F0Pc9/KRMNnPaU3S26oJ4IFbNTDcZalVCKSq8eRrQI/A01WG
	nVpKN++jtK6AC4Br6qam6nUYCamSiMFHoyAshbwvhcSu0qx8JDi9jC/O0+iyUSGtuDWOow6IZPN
	4JELjOkbNnJXJymDcSlstPCGd6qrB3UwKC4bKX3iwF6m2tOTQ34W5QWxC6wOjLPc1F2LgjNB/CL
	u1+c2mHoiAs6pWvKMhV9WL/pu1VLVBq/Z5u9Ag3p5qwQxcj3ESLNpDf+3yyQosVDRJcmADRSaCn
	geVi1ZpLBqbm6I8vRGuQ8Pd1HXi+N0ge7Bx+b2g6L8AMX65Smzwlb4FDL9s4r0EG+suE86JdNCl
	DBZoDrCWNDW27pr8BgjoDpmhesRFEXWtMs11U1gv3SO6wE1bk4jX4PblFeAx9yfD3OHAq9pqWVG
	s/bJrNvMmpur7+Hxb/dp53LbA2CVboF9h6GrzoVbyM1aE1piv8IxgVOai2NTuCahNG+KksPowC+
	ej36qcn7ht4uyM4vJoVhl015hepDYuh2YsSUL2g0wb7ro46TMMLPB6uToWu8OuT/C0CRZp9V0dM
	RTviuVsIwNC2AAN/vqmFtdMt01BfcsmcAL2h+6+FC4g85g8ML
X-Received: by 2002:a05:620a:4407:b0:949:caf1:48d2 with SMTP id af79cd13be357-94f11ffa43bmr109984585a.45.1797486488200;
        Wed, 16 Dec 2026 21:48:08 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3de6aeabsm347008185a.7.2026.12.16.21.48.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:48:07 -0800 (PST)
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
Subject: Re: [PATCH 13/28] mm/gup: stop populating on a fatal signal
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-13-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-13-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:48:06 -0500
Message-Id: <179748648671.2329398.3708916195913146178.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> __mm_populate() ignores errors when populating if ignore_errors is set, and
> simply continues processing the next VMA.
> 
> That includes -EINTR, which is returned on fatal signals. Consequently, a
> killed task continues with all remaining VMAs, getting -EINTR for each of
> them.
> 
> Let's just stop on -EINTR even when ignoring errors.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
