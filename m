Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500930;
	b=IaT7dRW+n+GfebqEC3hm4v/nNYu7UZNGVZsMOdoKp0QzDmot3PcTGyjWQ+2c/3ycjbRk
	 AVFQgJMv/q25RXjS72pjbHmOE7tJ17J/WXu2MayyUT6xnaQLKNP5rZkxKUpGP4gwauoYQ
	 cRqb2ejsNCXvt62IyIRL9okjkFnf9rTq26KY73hExvZb6TqY09d/vEeGMlouxK5PXyIKO
	 qkPY9Cq73JDkPbHrUSzT0VujWTs2U9qdjj8QewtD+QCfyq+Afq3z4w98nIfhXhBpIdYsc
	 aGCX4h0u6c7o/3eW2Eb+5fmcBAmVoX4ybLP/4HBL3t2r9oc6Gc58dDwA5fCb3Bm3uxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RZJc7epQMEbJys6pV9s/77Uq6So5WU4nTpZ9Y48aCkI=;
	b=Gh0wFH3FuKC7VQPPoHPK2tIt71SD/LK1yJVSHxRnSWMIm5H7YoooiYqU5BckBuPQG6w/
	 ODgFyfSm+74c+WnUOebvCcr22DvGMjickugJLbONtDAbbQrEZMGaxNEegorI6DdEOR913
	 bH5cDkjr3cu0xWHxXVfiCH5O/tWo6EtjMaloAWadMOAiXQY6Pk+NWf3Vl5vE2G5+/841K
	 VgP2mfi9mfwi/jnOfSD0QS6gm77maOxT4ej42v6O2OLHFDfxhyRfoC/MRXNHcu1Eo4/3g
	 tngWH5uZvSHnhV1lpeX7nyz2SaqgE7q+uwjli+PdBOshl3W+pM1OE+BQ+YhddtRD+bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qd/SqtcG";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2456F606A32C
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 09:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2456F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qd/SqtcG
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a32576da88so290557f8f.3
        for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 01:48:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500927; x=1798105727; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RZJc7epQMEbJys6pV9s/77Uq6So5WU4nTpZ9Y48aCkI=;
        b=qd/SqtcGqLZ1MPsSDYz27VUStgbgTjY9Mny1pZW/X+bxxYZBbvsMYW9MjvxZ4X4ow6
         NrHDoyjF6oBchZ+7GfHfwW/7qALDGK0el/EJUWKxnD/psUsWDI+TBkYQILgOGeNECjuz
         xHkLbFZle2rrXpuA3Dy98pcKeKrKI1qzfhGagnfBb+B23M493lw9mKUAsMGq6nZjC+V7
         2w4GpR9ye2qQPb7qf0zfGqb1CfuINeP25/XdQlkQEOd153d9va2Iqun7VMlgLVzrfHav
         VCVFLdbTyS65b2s80MIyHtRxR7ScXng4U4Jwq8PtU4NFvdeANWq6Pi0PJ8E0REFBmpp2
         3+4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500927; x=1798105727;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RZJc7epQMEbJys6pV9s/77Uq6So5WU4nTpZ9Y48aCkI=;
        b=asLGNPLeipqy3GxKwQDRLKYrAd5otPl83QCwAXU9hV62nR3icVnAomh8obqjQJeSI2
         gBdADPNfZjEaqqZrDBp9Q20IX71Hg2W2HAyLUpntlzE3cYRPZWSeUJcOO9HGaIT3efn8
         UYmhxcnjszMLdRY7S+yVgVyaG3mgocwYZWnxZUBpaCCo137SXeHPvr2bj3Ur03ahJh/A
         zRT2PGIDF7EPp0uQWa/R+7qn7mDhZqpIEzPaT9Ked83/I00qbUk4gYFdDFXg6jpYYeEl
         eOhv1JcOcyNBGxwkwiqLPOPRtBqWW7mvYUBqVR3JqS/aL11ut6hflP0u4yq928oI5tPe
         tn/Q==
X-Forwarded-Encrypted: i=1; AL+hErGdG0Z+eFSpVaj9VBxxI5hCWtj2tNST4DTgExK1RltYJAZWUmy5WDECOJhwGtJry9spcQzgVI79A+c=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4DBkJnya9PXO/5Wz2l40fkQAVzoxu+lKlB+GWaf8x76XE/8aY
	sb3cjkg5/JXfCf5QLfGZ/+arMZZIGiiM9vNn2JOU2NwPD7vmYjcDoY/r
X-Gm-Gg: AZFdTZejsAxy2CC+/QLX2C99SxAJOkOVLQlsV+ScgkOPWfgMDAgaQlMb76V180n53mE
	lrTrc7uoQAnZEuOm2vRpmHKh+og3DEJoUx3di7qEJokJbAZK8S7YFYV6j8ZLCVOyAjsrNmR4sWf
	ZkqCvMavfgeMh8TiLuTSDl2eHdZigBqRpO2oVq5ylO81duD3pfzl+SDOwJmjZtgeM9TjX7BvhWs
	pigFmFILeT/YIGvC91P0CrZFTja5+j2wgUDFxLnMCCx32+vCMF92nN0kO4G9El6q1eds0aK35gF
	9DdesvV+aHikImpPsQx92sYWJIH/rIKBeugjwqYZgBqYgTIev2jnEc4oO5N3A0CltB46J53j+/W
	waph+TwS+XhGGUptjIKWHpDIRIbSWRkBineGXohP09QpGrWktwB4AtFg1ZPaOKxYimB7LChbzk0
	hjyOOWQ2MNWx/Nko0s5OzcdlgdUmn8BOWGTuAMpV9yFzyZqoSFe5wzSMcWwaU4SKiViUGA2IrkT
	q51SDQcTQCr/pGVqfL8nek7yGzQZAnG5JzfX/zR02JBTNF36pMcWpmMPIg9I4ux2xxtOoup61np
	az3X7KZZTEh2NfPdEND9PyCG7+5ayEfMhYFwQ/iRK9WGJXj/IQRgtHuG0lDaPRmKfYOpmTAZFae
	V2g==
X-Received: by 2002:a05:6000:26d0:b0:4ec:b7a9:efa5 with SMTP id ffacd0b85a97d-4ecb7a9efccmr39715f8f.23.1797500927451;
        Thu, 17 Dec 2026 01:48:47 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e7695sm12067465f8f.51.2026.12.17.01.48.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:48:47 -0800 (PST)
Message-ID: <e1bcb601-112e-4fe1-aaab-1bf6dc346035@gmail.com>
Date: Thu, 17 Dec 2026 10:48:44 +0100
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
Subject: Re: [PATCH 24/28] mm/memory: compute vmf.pmd after checking the PUD
To: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Balbir Singh
 <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>,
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
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-24-294d43c772ab@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261216-fixes_core_4-v1-24-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 9:03 PM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> In __handle_mm_fault(), pmd_alloc() computes vmf.pmd from the PUD entry,
> and we only afterwards check through pud_trans_unstable() whether the PUD
> entry actually points to a PMD table. Commit 625110b5e9da ("mm/memory.c:
> fix a huge pud insertion race during faulting") added the check, but only
> after computing vmf.pmd.
> 
> However, as page faults and some other operations (e.g., MADV_DONTNEED)
> only hold the VMA or mmap lock in read mode, a PUD leaf (e.g.,
> device-dax) observed by pmd_alloc() can get zapped and replaced by a PMD
> table, for example, through a racing page fault, before we call
> pud_trans_unstable(). Consequently, we would treat memory mapped by the
> PUD leaf as a PMD table.
> 
> Let's fix it by computing vmf.pmd only after pud_trans_unstable()
> observed a PMD table, which cannot go away while we hold the VMA or mmap
> lock.
> 
> This has low urgency, as it is very hard to trigger and requires PUD
> leaves. Still CC stable, as the fix is simple.
> 
> Fixes: a00cc7d9dd93 ("mm, x86: add support for PUD-sized transparent hugepages")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify code and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
