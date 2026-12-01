Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137026;
	b=hH+PA8xELuQ+i1xjPh87EVlaBbIQFBH/itzc447fz+K5FljudhEYxloPN1kr3rjH0Wit
	 OmnKKq0KETxHeRcmHxVl3g3KASqXExLJr/X0npOqiQmmRE8UXjisiCv3DAUADXEH8m+NU
	 jaOW6mT03m32N5wK3oGGqy4CKH59NjShVaSzr70R2iCrSwglE66HCPloBnsdW0oTANeV/
	 dVE0zDKan+TYOm+vDj/S43GM1aHoh/Dc3kmT7Vogr1HSzTV0Uj0C5sHf+p8zU0GFhoUS5
	 fLtRzZeyj5a3iIP29je8+8zvrZD5MYXrayqsdPocmX5tiu6Vj4VFU+85fbHQ5joD35A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=XEfF+0S01mFizWwmMDSGUtkkqNWT9IjeYcaH6xu72wo=;
	b=Ey/VZNckvqyemNqM0LlQXyedb5VOXESU88eb3c94L7ZciGebLsORyG14Rqg0pG3ZJCjW
	 wQPoYuJ55PZctU8/V35MjhmDxWL8iCpRVff7XYuCnr8B0IFWeLVeiiTvashVuQoQvjznr
	 xPW6ZUsasRAEAXtSCiLK6cej3MGbMmhrEoqV7h33v32SMrDwTbbGKp0p6QySDovPDIi+A
	 qhADG76q+6q80+LNwv8oLwKSvPFJMhsBzUbJ3rfPORHoABlCH7gG9N2ESMHfuXhvS6MkR
	 HOCT+fivkfGuEg4mTZGJdLad23CkhOmduaSWpfvRk0V8fvzx3D+Hhf/YkMZjBvDsw8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=kpF2Mq7n;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78278606A322
	for <linux-cxl@vger.kernel.org>; Tue,  1 Dec 2026 14:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78278606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=kpF2Mq7n
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-949680e6d83so1101310485a.3
        for <linux-cxl@vger.kernel.org>; Tue, 01 Dec 2026 06:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796137024; x=1796741824; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XEfF+0S01mFizWwmMDSGUtkkqNWT9IjeYcaH6xu72wo=;
        b=kpF2Mq7nESFFrj74IhLObCUH7qlCca2WINP+WZJWkdpfBr6uQuP3vlF7RMVGL64sFg
         XdxxUWRYb7NcrBYPmAFw6RApsIvx+0Flb5QAgGtIQeQ8d44HU3NhHPBSCyPK1/CplHqW
         BgVfSlL+jYP2rXgCyI7WTHBYkHP6QBd66X1b5FDMEKo5BqpNgXgyiYanuB7ngBN/DXli
         zKRfKJsg2NJvU6Mo95ToID07XfoPA0ztjpKWkBnKarwnkEEh7SlK0KtVxcmdt3V5iKpF
         lGrRQnrcZElfK35+kDu9qAuas90PP8nGvAwcQFvUsYILPSSM7HmZREykX0jSAwSUWq0p
         A1zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137024; x=1796741824;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XEfF+0S01mFizWwmMDSGUtkkqNWT9IjeYcaH6xu72wo=;
        b=H+MbuzP+WB6HtJQI0dI/kLTUGiyW4ljIr/OSYT91MUMWEoDVUdgnSEwacUJVn/GPnd
         iN30ntBu7f21ERIWiFZQlezVXKovJmWU64l35JTTK1u7f30tkflrv2eIw0NIwdPwNzcQ
         AWN7KchB9J9oNYzTO8Bv4ToiNm3qU0/6mVoRBFCJRdX1J7RznWTwn9mCPKEfsxb5C4b/
         8OLnZznetDgmRbXAPH2fZgcsC8dtIN9gZk84haflima6s0lgVZwqHZy+2C0SZyn2l217
         60foOqASMFkP0x2HDaSq6TdRuADWaRdTveuWYjmCMG6zyckhSIS2FKINuvSTdF3OAZyM
         Nz0w==
X-Forwarded-Encrypted: i=1; AL+hErE/B8cQa/74ljfjG2jX9ILEweYuHUK0CHceg9c7k5W0HGSPFKDQ0k3dcfOusA8sQtKpHMEt35v0LNc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+w5OdCgct16KcbfxM5RiYjNvJWNdnmu8F5tjLNiZDgVVYPSvho
	VoetuOVZ03k6319416M8CkSlNrozX6A3SVlD6AxsoBf0tDKlcII2RiHg1V86FWBbIe0=
X-Gm-Gg: AZFdTZfFrdYH1JJhoJNzps7tWqmQOhx+zs3CK65fRm0FZyE9wFDr2Q9WtIVBBkxFvza
	oI2rKwY2+wK6C258/C1z8S9P79XtXWCSqOfMuadLObUtciSE2zHGke/XOaETlRzCOWWXUvucQKK
	/k3zLJUj3Eiu6lFe5W88sTcpJ6VoUfdHLOZ5dm7GVwrMELAFJW54JIcGhjVxnpbvffwLi3ntm5b
	HgKqP1TIMduX/7CxVMHxLwzmONtAVysZCykDD1sqj2QrEyPAaQ/aBl3Re48iBn4ddLiCKqZiqO1
	VE5yLLtNYjiVWVrCGEqvfxHW94bK7eo9SolE9d4eF6TnIboNrdox93KcGO5CcUVZmPtP1L04Pra
	GTinLYjztO7FGtkCRNAxJDKDH6Kun3lG9D6T9XB6QtsxktSJCwzN+7v1ANSkUL2HQuuda4kB40u
	8401Zk1Pemsqv5tLWZ8o1/qJUO2D6TmdRJnNwP0MTnoo4Vf6orkmCprCIOIu1sgjh2ZRyoDa9Xc
	kGFrQ18ia6jtYY5C42ASNB5tU4BGoyGkG8lUANnoZsNkQmtDcBkGNx/oTI/9q/XDjxWAr9wGGQW
	REp0bgwEL07RAhpAERrPrqzs79CclVtvZy2SmtqEPSoyQ80VNCgxhHUREvU74AfC3sL1gV63EZ5
	VmcK9WX1TwB6BqeABBohV3QmVVErG
X-Received: by 2002:a05:620a:700e:b0:949:735c:90c4 with SMTP id af79cd13be357-949bab1df97mr6514796685a.70.1796137024391;
        Tue, 01 Dec 2026 06:57:04 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm1824728485a.31.2026.12.01.06.56.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:57:03 -0800 (PST)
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
Subject: Re: [PATCH 27/32] mm/ksm: copy KSM folios at swap-in without
 VM_MERGEABLE
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, 
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
 David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261129-fixes_core_3-v1-27-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-27-f66094116801@kernel.org>
Date: Tue, 01 Dec 2026 09:56:54 -0500
Message-Id: <179613701470.412063.16914787842119276918.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> So far we were under the assumption that only VM_MERGEABLE VMAs may
> contain KSM folios, because we unmerge when clearing VM_MERGEABLE, and
> KSM only merges within VM_MERGEABLE VMAs. Various infrastructure (e.g.,
> rmap walks) relies on related properties: for example that a KSM folio
> is always mapped at rmap_item->address, also in child processes.
> 
> We ignored one scenario: when unmerging, break_ksm() skips swap entries.
> If the KSM folio is still in the swap cache, swapping it in after
> clearing VM_MERGEABLE will map the KSM folio in a VMA without
> VM_MERGEABLE.
> 
> Consequently, rmap walks can miss such folio mappings, resulting in
> the KSM folio no longer being reclaimable or migratable.
> 
> Worse, until ksmd notices that VM_MERGEABLE was cleared and drops the
> rmap_item of the process, rmap walks still look for the KSM folio at the
> old address. If the rmap_item belongs to the parent process instead,
> that will never happen. If the process calls mremap() while the kernel
> is migrating the KSM folio, mremap() moves the migration entry that
> try_to_migrate() installed, and remove_migration_ptes() will not find it
> at its new address. Once migration frees the source folio, the moved PTE
> still holds a migration entry that refers to the freed, and possibly
> already reused, folio: the next access through that PTE will hang, or
> worse.
> 
> Let's fix it by copying KSM folios during swap-in if the VMA lacks
> VM_MERGEABLE, like we already do while KSM_RUN_UNMERGE is set.
> 
> Note that mremap() in a VM_MERGEABLE VMA can similarly move a swap entry
> of a KSM folio, as break_ksm() skips swap entries. But in that case,
> rmap walks will find the KSM folio again once ksmd scanned the new
> address, and we cannot end up with a stale migration entry, so we'll
> leave that for another day.
> 
> This has medium urgency, as an unprivileged process can trigger a
> use-after-free if KSM is enabled.
> 
> Fixes: 5ad6468801d2 ("ksm: let shared pages be swappable")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: code cleanups; clarify comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I could reproduce a stale KPF_KSM flag through some convoluted
interactions with vmsplice, swap, and toggling ksm.  This patch
does fix that.

In theory this could generate a UAF or the hang as suggested, but
I couldn't find a way to reproduce that.

This otherwise does seem fine.  I am now a little worried that
toggling KSM can generate some other degenerate race conditions
that aren't otherwise covered (haven't looked at the other ksm
patches yet).

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

