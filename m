Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500894;
	b=YieEVAEEOSkyAG9mzH9fKVqFRY534FC61f8S9UNwrBO6U9IR7dHwji8KUfRL/lujzW6w
	 j/+GIXKjT3xPfuaB1dOind1dUjo/PT1cWSzDln6yGJTkbqADKTx7qAMBqEndKLR+FYq3u
	 bVpIA2aC0ijI7b0QDCaxnbmiOaq6oxgGzRD6msIxY6FqUkDhPrbgQh0gFby+scRepPy4B
	 NnViwQ3uR5dA/KDXvhu1HpApkHyEv7i/Eu6CG503enf2PW3Jk/j10JAauSmjGLff+YTTN
	 TwyVI10Pf3BMK+3IMqxvgwjqpYbL5saMx2MJkM5BdgjfEUiTdLE/fK5yIcWcNxdB4TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9UxuA7SyIdrprXbbWT5PJZjTz9OuknmQrwDkL4xo8EY=;
	b=LRyd5UXdGU5ccjCxnQJ/+rRG+DVNTZl15U5ksvG/gdBBczFgGpoNd9uiyS6/0WGrDhee
	 5vEoC3bG03wfX1Xzg9kLrrxhqXsEDNynrr+INz3lSHNxLREqH5OVKsA2wVMQ5Rf0G3ZKj
	 HOgw24r1VUsi4JtUE0OkY2NVLJNahyrkkUpDaU2NE10uZ4G3sakJz/N6iqohOz2o45cyl
	 f/kavko8EqN97DRNTWk12Heu7QH5SEznGupNessfcbjG3nMlhlhqVhZEssfUHTs2S08YS
	 kb7jzNdqxHN7743pjrbnPXH/0w35NJJNxJ+6akLeY5rRkZSvwX+WcSpL/HMqd0Pj4CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bOPAPXL8;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9965B606A329
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 09:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9965B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bOPAPXL8
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso273616f8f.0
        for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 01:48:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500892; x=1798105692; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9UxuA7SyIdrprXbbWT5PJZjTz9OuknmQrwDkL4xo8EY=;
        b=bOPAPXL8viTBiaxtImVuUAF4e/2y0xe08PS/P+RwJ56Op54KI4E7OXXbKSXZbB/k8n
         wHTmaUdzLEAFHGodu71U8K9zzlFhPgJ3E9RSTjcU7zjSmlLprm9Z+yRaT/BcfNmr5pfz
         EwsSzXfFFn6E8hATOTj9cTHg1vCADHXeFRtUohOgsWWmyX/VOt9E2cOssC2OC5rdBBTA
         3LSIsyKwrNwz6S4HmgnCblO8NNW+fbCe93zgIWsvW2sEIkdlfLLpRjUtoZoaY+aB5QOx
         hOygwyjENm9/tNJvXTvbDZl22vnxkVZ4Bb/R5oS8H0y9GM6lfqvtuySFRWSG9e6bWeQ4
         IAmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500892; x=1798105692;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9UxuA7SyIdrprXbbWT5PJZjTz9OuknmQrwDkL4xo8EY=;
        b=wqv8dSD+ixM1SqR36fMC2No+f2sGIPQLXMT1D7QT+hlL9bn+D/zCpRQyS866BnnG/H
         zNdiquQCBF4lk6UvVjYdGFHr1Fx0Jv1NyHRBnOwpWT+l5E+Rlc4cjdkd8a1CMvfNCNXh
         NmJxiM/MWDUs4HX0eibwfBxJ7adqy+q7fic+Fys2zFVbcBkjl6wVnBJcfI2jJupi+aWs
         NTWzPebC/aMGM9JcX6Hc7O2tgDD9fywo7a/xQ0iYwxjTbtRDLIIbINizkASPANRHdVb/
         qFC66gU6T2wHMNXWrpg/VJHrhR2dZtmYVEbQOA0Djcne6EPe9Mwubp4sFu5/m7RTobkq
         pE/A==
X-Forwarded-Encrypted: i=1; AL+hErEwu53XRmT4AVtMPhkT3UVLGcnO/YSC1si8cgltX8YXjwqC2nsBwKhCbBttp4QjLE8tr+LoDw/wgiE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZ5Tk50zPtDhmxMDIdCauiJippn8QCcGmTwZg9rwZOdpcIOMsn
	LyO3hRZZ0XIlJixm/1Bosz4v4QhCIQJQH9qd66hHB41Y9slS0q/0Mo5V
X-Gm-Gg: AZFdTZf5pLEtnYy8IcY5TE81b+UMQFpz50CrSeMfyWO7Hi+KrFsL6ZdshZObVXo9fus
	ziRNQOKL2n14w3iLiL1rAuq5mFLwau/CxcdPh8oli3nbkbadaucJcwLDaaV9J9bLBfyGznvNvLm
	VZays3PSzm/h4Jtq2IxYh7SaLNTTRGb/kTJBKupBJu062zX+VKnTb6qJT+BVIVCIzzMcbCIFcfU
	JIsL850UTqtQuqOlx6e0G/ZKhvwUsv24OBboHlQ6uIP63v1Sm5/3Y5E6QZZNhJb04owDkA67mOq
	MolvvvIldoMcKEF9WfM0/gMJ6Mk/wk2WywyX9gFIhBJj6ScvImuC4fqsjlhhjnBVukXAH33moDB
	l3IiX/zKpeZR1hq0/M/4Dbmx9gDIotIEZW85+AoatCK36QAXmZmjfmmGpL3/z73ptB9X8zoCd2q
	/+s7Sp8yhXj/2qNe4Rv991uwBXzcEyX897pKfd6z41CTrXnZUhOIsw/aJRaZMVi1bpROv8tXK7a
	yb+DPr5tpBDNbFjdiY20zTF4B/n/+KvfkGB1RMxl9EamkLlxl2eUqiosXPVQpl7x/SbwFkvEzsT
	M89C8aBsbg53ZWkOqGetPtRB8DTnzbYjv4QHVGE1y6ILlP0AQHw01i+qY7xafjM=
X-Received: by 2002:a5d:5f46:0:b0:4e9:36a7:f96a with SMTP id ffacd0b85a97d-4ec1a883b98mr2652744f8f.4.1797500891647;
        Thu, 17 Dec 2026 01:48:11 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm11602596f8f.33.2026.12.17.01.48.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:48:11 -0800 (PST)
Message-ID: <766c8e00-d913-4d2e-b702-7105e75859d5@gmail.com>
Date: Thu, 17 Dec 2026 10:48:07 +0100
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
Subject: Re: [PATCH 14/28] mm/khugepaged: don't collapse anonymous memory in a
 reaped mm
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
 Chris Mason <mason@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-14-294d43c772ab@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261216-fixes_core_4-v1-14-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 9:03 PM, David Hildenbrand (Arm) wrote:
> We recently taught various places to check for unstable address spaces
> before populating empty page table entries in CoW mappings.
> 
> However, collapse_huge_page() doesn't check MMF_UNSTABLE yet.
> MADV_COLLAPSE can currently collapse in a completely empty PTE table,
> effectively placing a zeroed THP. Consequently, anybody still accessing the
> MM reads zeroes instead of failing.
> 
> Let's fix it by checking vma_may_populate_pgtable() in
> hugepage_vma_revalidate().
> 
> Note that checking under the mmap lock in write mode is sufficient.
> Collapsing file mappings already checks under the PMD table lock in
> do_set_pmd().
> 
> This has low urgency, as the target MM is about to go away anyway. No
> need to CC stable.
> 
> Fixes: 62b98015d988 ("mm: enable khugepaged anonymous collapse on non-writable regions")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
