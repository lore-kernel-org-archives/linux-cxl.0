Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796190908;
	b=3rRm+1sqhCtylAYCQrAOuutRTVq77DD30zOIfoI/epX5v8/MAT9MN49MJq2IGM1DraqG
	 7ULuj3mhEB+lC8JF31Yw3OjGYQ/YyC9qMwOC5mWVysaVFudlMsFEjLTq2rLP1EWDMk7v8
	 0lO299051fKtIzfGsBgXzYMM6v9EXN4j7773RjcNyuUxqy4KWJa/EMdTVg+nYsCS7QoHw
	 j29RvwVAy46hzEfbn9ONGgxF0RoyCHlrJIps3Z8ESEZ0FWhM//qUnZNHozmXDfZ03Zz2R
	 r9W7h9LUgtfXWyKHZw0eEAlN0Z+CxBBF2ccRhNQLGj8ptovbCSQY8H+SFzzn6zfos3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796190908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=h4VLsHrjHvKiOH4gJn8QoYhhEdUPahF7NNhS7tTRSvk=;
	b=EzKCDPIdPDAoiw9+5KVkRpO+sJo/2YwTHDnEiPsTMTRFxhR03xbwhcQO/ko+0eEmjopz
	 KkNeqFEPjUeNMwB7AjDUy7d8cqLLo6VVSJzVMQ5il8XMRBctAMxFCMWw4pUjCiEkz2NSB
	 jSmlHoLWneMiv4refp/eCIRyz134cABGhLfrRmZ04bNcjHPS3SUzJEDeROlkY6iCZ1Z/u
	 Uxl19n18SXMU/W7v7DuJ/k/5thnCTLC/RiLrsFqVi/XGwh+4UvMzsua2tinIQC9NvRTHB
	 tYV2RXIida6keqWAPYw0dRgi+HVDN0KHn4UzJ8AgZoSB1brNL4eYgsfgCv1c6xRJwYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=uYewq2iR;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F10E606A327
	for <linux-cxl@vger.kernel.org>; Wed,  2 Dec 2026 05:55:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F10E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=uYewq2iR
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-949589c1495so1134570985a.3
        for <linux-cxl@vger.kernel.org>; Tue, 01 Dec 2026 21:55:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796190907; x=1796795707; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h4VLsHrjHvKiOH4gJn8QoYhhEdUPahF7NNhS7tTRSvk=;
        b=uYewq2iRc4AIL6+a5cMFfAzjWNraBEyU1+k9JIgkQLaFDVXAR+LtNau48mnsLQmTTi
         mnaX0k04YnAPR4OdOdAvC0vy8fij70ar9dZTSoAwmrACWUAehAvm1yQNHhndg6A6k85P
         Iyml3CD2dDyc4Xr1lE2zK26KExAIqcuA+A0OOMH10eqmdNx59HQU8F5LTOuWSZBZg06k
         OtuyxmV9S3/QanwGJpG2lRL26it1x8V1AzjgadfwSAA5gBaoSpFy+eM2jGb54v7lDX5V
         VbqfwVUpo2qL3WYz1/TnNx74GKKe5zc4Kt1bcXmrSSe3sY/IiZ7151lmQT3jhF6/e1r8
         Y9Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796190907; x=1796795707;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h4VLsHrjHvKiOH4gJn8QoYhhEdUPahF7NNhS7tTRSvk=;
        b=05EVAQzhCSfnN/GXlGn8QhbuhReHP2Vws/psbpM012kqMucwVUSNqj3X1tPQ33LM6C
         LdLbCpBc1qgkdcDVxGtUHlx7TEhltpaIZRTewWgySaA3cRWIOrfL+xetW0MF0Ly6QEE1
         +IipVALLGIV/xfPcCUe+THLW62zntQD21YeUFD09nJw0KJinAY9VHzp1VE8JTFALJHbK
         emjHANuoCv39CVVp5fHrFT1Ds7k7RUsPWVcFSlBcJPcw3h+bjftIj1DJfA1tMWHLoBUV
         O3DhSQtSmfALnGyJdj+tTSDdUPuap6XhxahMkv2rRoTXOdIltk2QACEirixvlHYLuSPS
         YFAA==
X-Forwarded-Encrypted: i=1; AL+hErHcJWpQ9MAQqmfB0GeO3aC8n3HaEzq74LFpc9AuZYluYGrf/veIVALTwi6sRsV+kj3YAsXlrlg3KpQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+IysPYCAd27ybXVzUWaG+t6fHSdKhSVn6BVD6VS5+evrD5vu3T
	b8D7wwjm9iRHRz31UGIQiYolBC6T12aAB9XLgkEbhcFV+Nsr3laf9lLRAWF9hC16LZo=
X-Gm-Gg: AZFdTZdFa7JLvHTjcFE9ZqBnqsUMU35NDl+TsNCK1aWnr1qiEPfvve10KQ0Ulh7TmjE
	D9YVEFCN7ak9Ctzcz7Diya73xch0wEpW7o8a3AB4TLy8xcF673iNyBh1tu7U1lTLuMEAkIp9Vef
	GxFiQEyOBZDDU4nERatbIL7BAsjK7otpVrKK9QANKtDx3fjExnu2KvSwu1WE7BSbQ3S7d2eaPf1
	1fAfjEDPrcJEDCv49qdmtFnuujMEYvPJMkXJY79/Fjx8q0mBbrIj+FBcr+LsxqVKx0k8M55+sVS
	ezGwNRk+Ydd1B0N4qnnLepOvNzursBljkc5Pt10uESQGfkzovUOLbRjM/bXmys1Jtkk9HDB2f8w
	oN1Uob+Mnbpj+garezpUlff6DMPxhb+F2HAq8Y/RReKJg1csKA15we+65NCIKmYw6IXhFYqK1W4
	X5ffyMifWpz5pSc7gp3JBOY/ycjJ9gnUeX74RsrS+own461B+9afj0n1d6QskgC2HUWsKoBazRw
	H7XDtlvtRxy0X31bed2pijQwq4OJTjrnkC5PFZ7wFMBbbvAfT7LCY2Zj2lNZz4fAryllwfkdvQW
	dzifySTxCjhVyhHTi083GFs1WyQMtMIHVDvVetxBXGphxTnDPoE+PYiTlF6L2o6Fl2EgISd8Tsp
	Jdc+8QUs=
X-Received: by 2002:a05:620a:1a0e:b0:93f:5754:4eb6 with SMTP id af79cd13be357-949bab0dc04mr7318426585a.49.1796190907214;
        Tue, 01 Dec 2026 21:55:07 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb34ad6dsm3012489485a.12.2026.12.01.21.55.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:55:06 -0800 (PST)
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
Subject: Re: [PATCH 24/32] mm/mempolicy: reject an empty set of allowed
 nodes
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
In-Reply-To: <20261129-fixes_core_3-v1-24-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-24-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 00:55:04 -0500
Message-Id: <179619090494.1767256.4287449844580326358.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> Installing a mempolicy with MPOL_F_RELATIVE_NODES can trigger a division
> by zero when racing with memory offlining. I managed to reproduce this
> in a small VM with excessive set_mempolicy() calls while offlining
> memory:
> 
>   Oops: divide error: 0000 [#1] SMP
>   RIP: 0010:bitmap_fold+0x43/0x60
>   Call Trace:
>    ? mpol_relative_nodemask+0x26/0x40
>    ? mpol_set_nodemask+0x43/0x90
>    ? do_set_mempolicy+0x5e/0xe0
>    ? __x64_sys_set_mempolicy+0x6c/0x80
> 
> mpol_set_nodemask() intersects current->mems_allowed with N_MEMORY, and
> mpol_relative_nodemask() folds the user's nodemask modulo the weight of
> the result.
> 
> If memory offlining just cleared the task's only allowed node in N_MEMORY,
> but cpuset did not update mems_allowed yet, the intersection is empty and
> nodes_fold() divides by zero.
> 
> do_mbind() and mpol_shared_policy_init() call mpol_set_nodemask() as
> well.
> 
> Let's fix it by failing with -EINVAL early if there is no allowed node
> with memory, just like ->create() would later fail for an empty nodemask.
> 
> The same division by zero was originally reported by syzkaller for
> mpol_rebind_mm() [1]. The discussion of Yury's fix attempt [2] also
> identified this path in mpol_set_nodemask() [3], but only the rebind
> path got fixed, by commit b983c5642638 ("cgroup/cpuset: rebind mm mempolicy
> to effective_mems, not mems_allowed").
> 
> This has low urgency, as it is extremely unlikely to hit in practice.
> 
> Fixes: 8fe23e057172 ("mm: clear node in N_HIGH_MEMORY and stop kswapd when all memory is offlined")
> Cc: stable@vger.kernel.org
> Reported-by: David Hildenbrand (Arm) <david@kernel.org>
> Closes: https://lore.kernel.org/all/fe33c767-ea11-43e2-8732-f752c9c1205c@kernel.org/ [3]
> Link: https://lore.kernel.org/all/CA+0ovCgxbZkXa+OU8w3s84R3KNPNxxRfmsNR-udh+afQBbGNmw@mail.gmail.com/ [1]
> Link: https://lore.kernel.org/all/20260528190337.878027-1-ynorov@nvidia.com/ [2]
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: update description and comment; add reproduction details ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

fwiw also reproduced finally

Tested-by: Gregory Price (Meta) <gourry@gourry.net>

while looking at the test, I wondered whether we could fix alot of these
issues by figuring out how do all this work *BEFORE* dropping the node
bit (N_MEMORY) and having people check something like node_has_memory()
instead - but this seems like it'd be a pretty big lift.

I've been learning that node_state[] walks race bigly with hotplug in
non-obvious ways, and I don't like it.

-- 
~Gregory

