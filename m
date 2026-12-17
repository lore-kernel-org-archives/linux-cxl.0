Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484403;
	b=H6BtIPUSH+FpjkkVvcXLhgOC63RzyIl761GtGQPNhUknvorLl+3o7g4QevlXeUNQPqz3
	 mt8x3sN9/DfwVIPLHJVP38uATzbvbRG7frVNw0H8+3JZT1CmBPq+eEwM1pEMDxLvRoRj+
	 +dHS+oPWlt9H4v5vEumHENRljPQX+WiX8VUe2X/M2HBkTLe1FTFK0rSywCi33TzJg1rfN
	 OEWv0OPXww78LCXFMTKw5ZozoCGjGUVDEvakaIT4xfFEYtUVgpN7VNyw4b/egpvOYCutr
	 4pvjotl7v3M96S0EG+19HYAnrWcsUe/2hIRBNMJ/haKKkY7Y6nntbni9DundW3fVh9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=yFzVu7c2F1kqMEdV+yyhRZYy9b40plvcnh8TvwybuCg=;
	b=Zmj/Sme6vllOdFkb/IsJ5ZPilD0UbE6Y3UkbZnoBJeo+qviqPkadA/tc0PpeoEr2kwSy
	 W3Yx5UxpZaKNsAh9Xuxsyn25Pq1uiKqNuKg0JHNkseff+OWjfrBP9kad9DCLL729/Piy0
	 xJRTlmoS4Oexz+OwCrlKDu8TU4joe3AW5Xv3ALW6EHf+TSPZj72qkRW+c0MIR3m0wAXcC
	 EYFvFnPoB4nvABXlvnDqsUDFtNuJUCo/CPL041WVVIR4l5KrBD2ulMFHH1GkUtTmu/SRS
	 3N3sEVjllFOwSo+4ffUGxjDjunA5mOD8SqfqPBIKWm8itsD/MTEuLeCtT+ERrvCjhSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b="UgBPG/4H";
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68DDD606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 05:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68DDD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=UgBPG/4H
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5604077255bso4415421cf.0
        for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 21:13:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797484402; x=1798089202; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yFzVu7c2F1kqMEdV+yyhRZYy9b40plvcnh8TvwybuCg=;
        b=UgBPG/4HKMB62smoHQloP2lOwQpIMPo+OFFCeAUR7p7h6JJDPj/AlDRjD5pGI7xisQ
         bkDaud7V5HGLrKYcAuAUU2ByHXoAtNAbvtv9gIFgDGymmm/g4q4mZNNQZQYp4kK3knN+
         rJl5Y9Cgv1FE9vjdwprjEysE4nGGrnSRCZOkOaPlgiz3Nh38bxyb1KMl3So9THD+u3VP
         kbOdCiPSp3hFtRmHmSOyuvnmqlO06bNB4Lf0diKfYoAQcUaB8RWDiTCCItkfp6rNUT0z
         ifgXWrPg4sajxVAO/xBII8ATAOL6pCZtBH/vRS6SH7HwMd3nYyhbiSGm1L8QxzO/Y3+d
         K0nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797484402; x=1798089202;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yFzVu7c2F1kqMEdV+yyhRZYy9b40plvcnh8TvwybuCg=;
        b=aQYZRv+0tU1aVMdMUgEfK1WCF+dfbuH6M1xjRHLCJfeh0rKLyTWKvmpHrRPimLlAPR
         MIaun/uwdM6v5Y53v7OoRqfe8ySdXBtOZr7gsVYL8cP/QsX17+4aBQ8lPhR0y/XVmWr/
         JyVFXVNVyLF1T+XDJUjMvxSPS2DLgsQZFndvlDovQFJuRCZoW4IGftV14jmTlvVs09RM
         K7h9m8aM+T4nzmqz54jV0HHunYQ6+TjUSmJSFbYJ/3TkA6pkpjxypRMIPQberrlZkgtG
         NPuYeVgkFJ1WsXNTJBHm6x7Mrtky5S4JooqCj638FJqf09fzQLrN8Oc3d+9CyoUVXVmJ
         aTjw==
X-Forwarded-Encrypted: i=1; AL+hErGb3GJIoZM2RIbQxxEPyAearncSJ5BVUqwnxgh0tMw+C3DW+9jj8oG8okjWZVKHQLi3aI8uDccITz4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhjVaXMrkn/qll+yBuBQeRzAkVc8Y4tmuuLNkrjEs//8aLCDjY
	8HlOg1G5UkxnqgE+i7M0BT06aTBjQusOiUdnUlPrhsHLD2FWzLkJIneeetaDYVmv2vM=
X-Gm-Gg: AZFdTZfMM3N375pVl4lSaz+79j5w00hsU/4ugCefPPWgEuF7mTzC2H/imrNoJ1uM6zT
	prZx4O0Eg7qQi/67yS1ffuRJAqGWHPc3T9laSEaZkyTQ86ErPUs662XLL2J09JSS1k92XqbGjFh
	wW1UbN9DzBpFqXmf2m+/QNEBVKqPPewev4lmFOphlOwqXkhbvUdPrWxmH1mS831IEmZzS880k3J
	YJ2FrTHNEDTgzCOfLvT5njUcTvilXnMOTyPNqCEgXZ3QqFvvc9tZNcecc9R5sxB+iqWgCJzNtet
	B4hJ9nix8/zV2OnsdHDMvYNg/DDuLv44O8nMcM/wgXgFrRXfCjAXZN+oudU8z4vmazevaGUbjVf
	yFz+23HLTj3sv14TaBd3+NxsA0b1nfcBx04CLp8e1B0+vOxgN3wS5dfnoIkWhzkPfSxAOMJQNpF
	DNtrwovAeq/1gEqROOtw8cbzvLi0r/A3CPVQMcvcsH/Ff6Oq0ESdARmnbMa/oIoCmJ9osrFbNDm
	7nh+tloYR+zgSDun9qSlJoELxBoNB0TZNInCD56xkGqpPHshfl0XzzLMXTHhrIIbTmG6Fm6uL/7
	fMXOact+zT3vjfvy360Kdey7Wiz3yKsklpM8RvBUR+UVLCEc0/fZmT9Ea7rg/ZN3yOKuI/8hJGC
	CGcKLj9RLyNNi9jeS/ws/h4yqBeIe6QlsexKrSLXInHTOkfrj
X-Received: by 2002:a05:622a:1a95:b0:560:2999:ed49 with SMTP id d75a77b69052e-56050acb4b7mr8490871cf.38.1797484402437;
        Wed, 16 Dec 2026 21:13:22 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9244fc4d319sm10673036d6.37.2026.12.16.21.13.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:13:22 -0800 (PST)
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
Subject: Re: [PATCH 27/28] mm/migrate: reject move_pages() of more than
 INT_MAX pages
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
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
In-Reply-To: <20261216-fixes_core_4-v1-27-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-27-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:13:20 -0500
Message-Id: <179748440089.2329398.10969677620995808648.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> move_pages(2) accepts nr_pages as unsigned long, but do_pages_move() uses
> int for the page indices and for the number of non-migrated pages.
> 
> However, we never check nr_pages. Consequently, with nr_pages > INT_MAX,
> move_pages(2) can return bogus values without updating the status array.
> 
> As we only access user memory through get_user() and put_user(), this
> only causes trouble for the caller.
> 
> Let's fix it by failing with -E2BIG for nr_pages > INT_MAX when moving
> pages, as documented in the man page.
> 
> This has low urgency, as it requires an absurd nr_pages. No need to CC
> stable.
> 
> Fixes: a49bd4d71637 ("mm, numa: rework do_pages_move")
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
