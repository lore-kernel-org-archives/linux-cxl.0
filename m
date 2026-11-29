Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795982132;
	b=QCUb3n42uIMsYGr10o1te6IVBkUHcurZu/5qfEXE0kYPIGthPAUzn7gPydNMEs7CbTde
	 ocZodzT3RCJ7811s7VBxsxsL9uLiSCRCTWeLkfbgT7n5mDT45KCWEkBlnCo9NR1sImwsh
	 AaS4xKpVbKiKry2g1Se0tyBTaPkANJeyodeo2X1pE+Wp+N7mdzzYGvo8UmukKCzk9x1uv
	 o1RWK8rMwJQCzaEXEuJxquKTWsmgfbyEwvTrpAdAfqR+QTCdSeE4QurzWC0ena6V7Mkj8
	 /LRd055eWqltH+80ATIp7OSBSauygAo0MgeyX8tNjA5CNvz8xT4awBdD/atB/89CoBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=10lIXH+ug9JyJ9Q2jEr15V5UxJ7Xq2lKcnYCfQtSLj0=;
	b=FdNYcn2yA7iRKhE8AePyIWPAO7royUj8zTvJK6TGHNsYRlWmqybuvDJEPXw4trQ5uJm6
	 jF60vV+0CQBYF37sL23SotB1taMA3W7XaRYNCdfFmrMaGphCADaOyGFrlNtwmzw9zT4eO
	 aJoLG7Mmi1DQokLvIApwZgSNgUcG4+nv/IAqnJ8w5EOk80JI9wZw9IP2WUj0oEjuM2ce9
	 UTKW9agJ1Rg/9q7nkXCZvyvwekgr6vE1GRdFXDxNoeZikBwxU3k491NF+Mv5r+fw8vEpP
	 K5CfyM2Jet13EGr9Hw20JTnMqUUYJcIU0AMYT7j4qb1VVCNatLb6A92iVmkgfTbWCuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xd0VurdK;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0B7D606A329
	for <linux-cxl@vger.kernel.org>; Sun, 29 Nov 2026 19:55:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0B7D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xd0VurdK
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so6043769f8f.0
        for <linux-cxl@vger.kernel.org>; Sun, 29 Nov 2026 11:55:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795982130; x=1796586930; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=10lIXH+ug9JyJ9Q2jEr15V5UxJ7Xq2lKcnYCfQtSLj0=;
        b=xd0VurdKpcISSvjMfQBhBaMEKo5GSeSIivjCm3BFHCsgUCR3ys3TlepQm+5m8mdOov
         hkRXt+XoQjjMDc00yskX/LN4bZAzmeVikAkcVPbHFsyBVG9XUUB/GambMXyDsgoGD4rP
         n3oLx+Aqg3jRjwEO9kizVG/Q19syoI8stiS4CoSAUtqR1xpdLIANWajOqLHlujNERskm
         XJ6Ju0f5zILBrT07sIBW+2pskOIH7HIyx01zoyp4eUSQ+zilzSXabmVUUIeo7D8HT6kD
         2fEV9eFbFs2U8QGSUFjuoDlzZswYi0jVff/xgKVj2TuhBeP+KYGq7HTAs4t7aQfXkP3K
         8zug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795982130; x=1796586930;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=10lIXH+ug9JyJ9Q2jEr15V5UxJ7Xq2lKcnYCfQtSLj0=;
        b=xNH5/IKwdevjmVt8SYB14S0PZDG4JsHyCbATnXCakiKrXEKNOMjiJqmh63ZTLFpB2p
         4+jlKDmmnf8Zp+cUyjdwnOpBAvyam/tO/1ExVTlYgtLjkcoet7bW4ORlyAcoTOW1k3j/
         OMgI/gmTwdPqLPge5izI4WCvfw4Gdq3QsR6v/4pJu91t4qdAAp0/Fz7AUFxLebL3Q5UT
         IRg23+4gejOsFP2De2m+3xaU63jOcWm/R/RfMmly4wt6z4dyJRXph+S8R2IyxLqcG0x9
         hVRdJ6bnJQsp6D9zl4xMvzbNO0ByEb0XuwK9lXY2lus08VID9jsda+J/WAGlXiusM1G6
         UAQA==
X-Forwarded-Encrypted: i=1; AL+hErFPhad+0NspM/a/Iq/bfbidaNsCjrntqp/FWnlcWKp8OXSWVfSlQuCAs9onQ0N4YQGpteiOOx0bxCM=@vger.kernel.org
X-Gm-Message-State: APuU4Z81Q4QH2sw6pgkz/1I8d5aflpa2+6kuv+ePj+AYcozBPq3HGWRW
	Nv2DTT7yp7w9uUxhxRoZlvwBJVadHgnqa9z8nDiimTq1LhkzUaYWEB/J
X-Gm-Gg: AZFdTZenh/lnyHpP1L9CzSyNaQbmYofD0I1Gh1HqVdOEZqYjxQ9F2kb2GeAulpkMFOf
	YezSqBatHZuXMz+43tFsOGgEOPg9bbqXar+WdPNHj5etFT0Mr3T58c8qLBMYeKXXJCc3UJnjppf
	kKViaHffBs1VrZ1tlmdv0OJjEMgt0OPyst6zFPQ9ncI5/H9ofvcZanuHssYRuYgYyd8tz4Il9pw
	6s23UJWJHs4HZe9tSF1zxMBDagcL+qa9FR6RmfdPVwu5doE4snfzEVr6FT6KcKdlZgRJfPIHt9t
	74QIEScb6ErUB5UEQASmXiQEBbtyeeBJXxDOraoSTYGMVjdpMSmhNDsSkGxIctHJLeps6mhKe0F
	J7vfJq7mTPVX34Vf1vFsSqdODcYCQ1PiDcjk2XWaDLt16P2ycIZPTYuzFCgPPXBxRtvWxFe/XRx
	XCIxjWqTirfWJyzlo/yM4IxZKcNV3j30U38CouCfVypHUqJC6KvEdBvXQb+fF8iNCNvFvexN8cB
	RFAMaTd97Or6NLmJ0t4wtU7oNFJSP3TkwUDPvMblSqYbxDLVlgpk90S2mWCp4lGSB++i7Zg0Apt
	+4D1m5hZoYwYP2F8voa3Xxc8
X-Received: by 2002:a7b:c5c1:0:b0:4bb:b850:15ba with SMTP id 5b1f17b1804b1-4bbb850174cmr118843285e9.11.1795982129986;
        Sun, 29 Nov 2026 11:55:29 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a68048esm62984965f8f.29.2026.11.29.11.55.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 11:55:28 -0800 (PST)
Message-ID: <99ebb6f3-1647-4067-b6aa-198b54ff556c@gmail.com>
Date: Sun, 29 Nov 2026 20:55:24 +0100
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
Subject: Re: [PATCH 07/32] mm/khugepaged: check the VMA before walking page
 tables when collapsing
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>,
 Manfred Spraul <manfred@colorfullife.com>,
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
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>,
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-7-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-7-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> MADV_COLLAPSE and khugepaged can end up traversing page tables of a VMA
> through find_pmd_or_thp_or_none() before verifying that the VMA is still
> as expected.
> 
> Calling find_pmd_or_thp_or_none() on a mapping with PUDs
> (hugetlb/dax/PFNMAP) is invalid, as it treats every present PUD entry as
> a pointer to a PMD table.
> 
> Consequently, we can end up interpreting the memory mapped by a PUD leaf
> as a PMD table.
> 
> Let's fix it by performing the thp_vma_allowable_order() check before
> the page table walk.
> 
> Further, let's also make find_pmd_or_thp_or_none() harder to get wrong
> by rejecting any pgd/p4d/pud leaves.
> 
> This has high urgency, as unprivileged users can trigger it, although
> getting relevant PUD mappings (e.g., hugetlb) should be rather uncommon
> in most setups.
> 
> Fixes: 58ac9a8993a1 ("mm/khugepaged: attempt to map file/shmem-backed pte-mapped THPs by pmds")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
