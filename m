Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797483718;
	b=kdxRntPsSikPsA6YUkFBb35UtwCP8xHljTiqjjMhPAXPWRxD9YHqyrU/hnMGpa9FdBl+
	 pD5pC8T0QPVNyYMwkbi2XklaEj/NSKsdJCxvgyau288W0fFTcTCwjyfZ+1vsyjBVMb0zk
	 +dsbGmkTBtq1xLWro905HiifPtzz2uZy8L1vEKDi0noSc+tOBoenYx3XalG+PEPRU2gZN
	 WYy5Fed3dARY2NPk0RkJhh/L94qHmdhIS7HYAfBVqYeD9j+sfFGdT1c/LDc+0uehmYKuD
	 rB7Ii63SrIlET5Ix3DVW8+6MvDvs6tOesLSZVVft6gyEPQZbYifimRnFfTLZAI2BmHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=gpYTgew4SJeNwRkWfm8ENvFhT3nQ9btRpThQUV3aaOs=;
	b=zbp8JeAImXCFx3bn7XszOT7V7svb13I8HOH9TFw+Zq/iQbyWT3Hv+TPRy2cWtbjO1WmH
	 c9J0+CyKC1+ZlTGiMC2ZubP77SJYF1mw8o4xaj1Gg9zILXiBZd813JfJbqkz0vEVZJSYo
	 e/iyzPMP+mWxCH1fEHpViN0y3hkXkoDRaUyONpinldFKVHeu/d5zxEVFH25SMTheNeOdo
	 9GGDhs6sPxMqbPSw9S+XSYFlOQDmsn09ZIhHcdfDeBCyerZ8d/fXQ5lxj86AxuQTA/4Pg
	 B1vE1VcNImEgVyVJesAOu+aDjVTcjHdFfARVT8V4EVTXhlr+tZG17N1HmKULj7k6GtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=f0elHlR5;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D98E606A320
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 05:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D98E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=f0elHlR5
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5364d86f7f0so5464081cf.1
        for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 21:01:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797483716; x=1798088516; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gpYTgew4SJeNwRkWfm8ENvFhT3nQ9btRpThQUV3aaOs=;
        b=f0elHlR5GVpP2Sv8WgenVFf7RfXxBKqPSJsMIJAbrwzoNVYlEpYO1p5u9YYKW9J0XI
         46AyFFDHTPqwKBO1yyK9Lpaag5BEOisPKhQ7KFizcGZRmceOKZ6OuaRwJlc/wcZPymSH
         B1kjS21VRPbJOhGSucxfSPPfHTgY276+8fSz+0gkvscOk80dwauoI9bMzZNBfhvLjWSX
         TT/fHOmUYZ15i82aho0sM3bzCZWm5LiUIa3GHgXyyxxfpDjAflzCzpt8LqW9SGe/C0EV
         udsGkDYJLfEyFYPTDt9FMckVp7os0J3spSOW2Y5S4SfWW3XHwd4+BfbmcJJ+A7Mc7B6A
         YvMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483716; x=1798088516;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gpYTgew4SJeNwRkWfm8ENvFhT3nQ9btRpThQUV3aaOs=;
        b=TtZEN/f3PbzCLaD7GdmLaURmoK1j1WXX3Y8RVltQmwCi91wyRZ8/iKACvloHyA+pUU
         vL7ujTM6rHuPnaRy2Lt1qUc//0mpY4l6VRgwPn7S/DU2be/YOc70L6LTiDGEQiqj+Xx9
         3XseJhSIqBbwl2HUvGaW3JqL268M8947wBYvgz9q6iai90zk83pVgqD0UJvjpeGYHR4S
         1dBGSoO3OJM+CFBGkck+K6SIsi0Bre2Pxe0x5dJi5xFKv3FO3OIDgYE0DVZFxAzZv96W
         9Ff2GHxiTVKz70Zt6oDQCUb2wMwAeKb2HjQNyjn5G8pBT5xhr1kdUpvqiVMszDme5i4k
         xXPg==
X-Forwarded-Encrypted: i=1; AL+hErHRLrUZbLgNxjpx8NyH070lJ3irPLuHhH5U1HGbGHlhBD4ktI06e6H1V3YWFU0ciWuUhwETx9KPC8c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlxYQe6z4sFSLDCmqZNpl2q1ursUy5KuXO/zD2mki7mF6LmQtg
	wxyFbhn4yEU4YkYCducNBYwC+dlG3/3ousHH3Sp9gJipMKCZM//F7k/2bjy4u6EDcm8=
X-Gm-Gg: AZFdTZfT1q1NscQY6bQz1aohTsrzcPNj3I1WaKxY+HJcLNwSApCLhM7iBkLdi4mVCu/
	h29niDaRR9JacUsJdnp9e4/3c48HR0DIZtlzWnMZXvup0w8nOctW0qB9r+6yT6teT9vtecBxmGh
	kMo9K7fRn/qjWQiDPkQbOoCafYAoo2TJmAGW1RdViM5W6/dHTBK24uPutKUoBBdSf6ETewT3nwc
	DREMUR649GGEJhaVXd+CTKEDG7plOB5Gmwodrse3bLFk2f8XDwpcdOR3DkrajNhy+4Wl3PcJsyh
	dF/bQpEaY+r5KgjCueOr2pK2q4Z+IRgt0nHkPkjXCedDWP6OFeXhBF0UbGL/z49+BvZwBuKSCnM
	m/5W3QCERVbZWdsePGXlS+r/GWhhYN1hh7yDh3HwM23vpnFwsF7XWzIbpPkvbaACc94WyeOpUuG
	v/h2IPiC/tRjoH4dYx76OjjU3m0yBeQR18uHOL31dDol78US6EOkTJINnmfd3qypx+fp60qfL2v
	xG8FDySa3D+YswQS/NE1jOyqKTn3AMGEiZsWACCLHINJwygTpk/nHr1Ht2cWRscymvt6yPMdCcy
	+jXYwDQezRzD0b+xYjmpggDyLNAay+KzW8dPKYJ2hYAPnLDyKdADSjCPzl8w7v+H78QDHc6PLdX
	/Wa6UWDWbLDSTz0G5Yv9NsIcLx7Y=
X-Received: by 2002:ac8:650d:0:b0:536:691f:b7a7 with SMTP id d75a77b69052e-56050a346aemr7310651cf.29.1797483716171;
        Wed, 16 Dec 2026 21:01:56 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b01f9sm36876321cf.16.2026.12.16.21.01.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:01:55 -0800 (PST)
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
Subject: Re: [PATCH 06/28] mm/zone_device: clear stale page flags on reuse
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
 Chris Mason <mason@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-6-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-6-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:01:54 -0500
Message-Id: <179748371445.2329398.18221404190271996307.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> The page allocator clears the page flags when freeing a page.
> For ZONE_DEVICE folios, however, zone_device_page_init() only clears the
> lowest flag bits when a driver reuses a page.
> 
> Consequently, some flags can survive. Even though ZONE_DEVICE folios
> don't participate in LRU, we can still inherit some flags, for example,
> during migration.
> 
> For example, migration only ever sets PG_swapbacked on the destination
> folio. So if a device folio that was previously an ordinary anonymous folio
> (PG_swapbacked) is reused for a MAP_DROPPABLE folio, the folio becomes
> swapbacked when migrating it back, and reclaim swaps it out instead
> of dropping it.
> 
> While setting some of these flags on ZONE_DEVICE folios is nonsensical
> and should be cleaned up, let's fix it by just clearing the same flags as
> the page allocator when reusing a page. Note that we have to keep
> PG_reserved set.
> 
> Reproduced with test_hmm by migrating an anonymous page to device
> memory and unmapping it, followed by migrating a MAP_DROPPABLE page to
> device memory and back: according to /proc/kpageflags, the MAP_DROPPABLE
> page is swapbacked afterwards.
> 
> This has low urgency, as it only affects device memory. No need to CC
> stable.
> 
> Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reproduced and validated the fix with test_hmm and kpageflags.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
