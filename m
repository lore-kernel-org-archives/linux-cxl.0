Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500908;
	b=dNZuAakjkK6QjYvrC/orfsSKafGpZ/ZHMZtCXYjAsnfT+V5g32ajizGeeQaU+96KdRjM
	 fLDsliR8XW8G1RxgcoSQoOkkrxC67XIl+drW15M7FCx3qjOqS+39m7SP7yckuv6sCr6yq
	 eMeJxRad5jj4P6Sq1wkdRF1GI1Sg69s1Z+R7+PW7O21CQKVXDWAOmHt+RDwhf4f1QeWjJ
	 hlBeyuNu0fx8c4U9i90XPVMri6tdPDqo1zq8WbHvMjJ5tUiL2p0y8ylszWb+yDbyg5CRV
	 Lt3/NVVrDy5lDs8grDc7izOjXZwP+m5QDYkUtuvS2ELKpxDFVfZdt/7/EoikOURwN0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=L64gGTQzKyzfGrNWEjiC2aGJ8BtyTaxyGqx2QtEoY60=;
	b=Utbk+r2+8kIJW4kdSsGX12n2L/VQHn2h+TKKy8hbtaAsjpOIMEDxlklV6NKaROn5mXGw
	 WRtTtZ1DLLCd32fnkowukDknlrEYhiKSXZjflk4dvrEyFgGDL0ao3rUzcLGXWJ/RGp9YC
	 P6BlAjy11DyrztiJcJ4i0EbrTXQWQYzee97n4RhseLOYyTmz/Zw7npOlh7VcYmQYxT5Ij
	 4TYx4IdxoHtOISPVLxN+OEGMEXlIjnyy3tvgbiDf8tAXpNY3s9SlDWMj45x2PeiUfD2Su
	 s2Zg9RZl/TISI6AvtYnn5MxX5KtsCa6QSPEnF5vvlMgqLP9E1hsT8QOkG+N6JEUcROA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bz3lnfTv;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DB0F606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 09:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DB0F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bz3lnfTv
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so3775145e9.0
        for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 01:48:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500907; x=1798105707; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L64gGTQzKyzfGrNWEjiC2aGJ8BtyTaxyGqx2QtEoY60=;
        b=Bz3lnfTvcLXrfDZnECmRQqZOpTisqIwGmB+B0cLAL7zOkSgJoqxmas3NHtppnSMrBA
         NJH47ln+S89aFrI52Ig1+D1k9SvCZyPXmAdBifogCC2RJ+krgbZqaB16nt73aFNay1F0
         4tjGYF0mtaKTlrmhxv2vZDBXQaIYImORPGaCIke3oqUwXPMlLDeK+aFpq9tKpP5HP01Q
         gIpMGU7KZaFsViVzSQlQ4HQPPINIVP8yC3Cac3lLzIr/kLEd0Vw0RPSNmi92BJVsI4Ax
         SCerd9Ch2nz+8U9kOt/KWzx51+1tDJUamgx2gkoP91vTerdtKCs2APZF3Sj20SRg4PEF
         meYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500907; x=1798105707;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L64gGTQzKyzfGrNWEjiC2aGJ8BtyTaxyGqx2QtEoY60=;
        b=1Fbr3EAM9rWF0kQNQVJcRDngyoO85iRkmDkxLjL2ImJh1VtZLvWDzBtq962Xop7V9G
         VnA7h3G+rfLlZa/aNTeZRU/fM/fvAJZwAtQbuzcoO1zicL/+C6KZQ3Oei7BLyIulcJ7/
         CxsUDmjCzVHjooEnIlJ/adihlcsRSEKLSKPadiowuZxQp4U2VyOQ27dx5V/fYynOw+vz
         K4A48se2u0xVYNkh/nK13ACI3kS4gJkQL/dFbmJOiPSQTJhSbJHSFIkUqfs4NjWa/oJi
         g0NUPP7pD3oZ56NWeEicq2pjjGOrVm5tywdKXDaPowT2XtLbM/bJbpkACM8J8DFKOwYv
         oQFw==
X-Forwarded-Encrypted: i=1; AL+hErGHGD5N+iPP3mapeYnnFhT/Ww7ul/McDXcFpxxiiNjCqX/SwRWAbX0LNhb9MuVMrFvM+IQRQh8I4NI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFu6Q3wVl6U13nx+dy68hcDPWn8JJ5xpHZhK1Tk92EIf+2ibvP
	wsjYpJh0BSriCFPlqv8n/9GQszBUgf8SJP1zcQQrtaO/BX7Kc1IyU/OM
X-Gm-Gg: AZFdTZd/1abtoDbTx9bIojGkgsTAq35YH9/Vu7m0JHO/amY+cXaybG3y6vV6+yHLIvA
	H6SazoL1rjazI1xqx+azu7I7JQEF2crKE23I4Aow7qGjH3/LBqYWG+FTaL7hMrvzGNJt3uUxzx6
	U2mHtL2dGYBanhbSaVAX+6x9G+1vSunWCC04ppEoaDL7OLIRuYznQrndCHVwOzT4qV1389T6Hl3
	bwL8DXKiiZtpbC5EjTyLqa5KubHTIPaU06SSGyxXcA95xBW5GGh1eU+HubNWB4MSRazHAJkCx3x
	bF4WtWyqpzLKeo9/drGO4NPItFKw6O5FxhZROZgB58uBtFNFr2sD5oJ0aLJ2wWztThA4/fYXgvy
	H752PVD+ZRquJrOuC7+S7g8zIGdaBwF0JYQBZJuEF92/3kGM8Q4xEJk/Vwhx78lcpEVfYwFHajY
	0ULwu8mvFuS+RMFgr7nLPMAzsA2p5J/0Wvh3pSxvC2tqAF/DB//zpykbCaKpvsLpvZ8yn/AW4Yv
	IoWXCufdH+qAEE4B+x2sBlMoJSgvhA3My2dfX+j8QPv2f4BTdjhSyLT7UPCsxuzA9cM4HrLnH7Y
	KBhr1+8o0RKVubT2RpXHyuDrKMCQoMIhZ8G2E+E/rPJnA3edmB9jfZKs6Tqd2aoBLISdfhPFvw3
	OZA==
X-Received: by 2002:a05:600c:a09:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bd9e0db92bmr23836645e9.26.1797500906729;
        Thu, 17 Dec 2026 01:48:26 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm201507605e9.13.2026.12.17.01.48.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:48:26 -0800 (PST)
Message-ID: <4464e3dd-d204-4e68-82d6-7c0840dfdd75@gmail.com>
Date: Thu, 17 Dec 2026 10:48:21 +0100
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
Subject: Re: [PATCH 15/28] mm/huge_memory: deposit page table before mapping
 the PMD in UFFDIO_MOVE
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 9:03 PM, David Hildenbrand (Arm) wrote:
> When mapping a THP through a PMD, we must deposit the page table before
> setting the PMD. On ppc64 with the hash MMU, the lockless hash fault
> handler relies on that, as it will use the deposited page table once it
> walks the PMD. Note that ppc64 has proper memory barriers in place to
> make this work correctly.
> 
> However, move_pages_huge_pmd() sets the destination PMD before
> depositing the page table. Consequently, a concurrent hash fault can
> dereference a NULL page table. An unprivileged user can trigger this
> through UFFDIO_MOVE.
> 
> Let's fix it by depositing the page table before setting the destination
> PMD, like move_huge_pmd() does.
> 
> This has medium urgency: it can crash the kernel, but only on ppc64 with
> the hash MMU and 64K pages.
> 
> Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
