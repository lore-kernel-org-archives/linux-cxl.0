Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486149;
	b=gShUKgD3iuYEkq/NKKsPyHvAXEnrXcpmSpj7U403XOoVKgG1QHvLewU9fO/5Q6jkqnGj
	 rEDyDIL9pWbXYTld4+VQvYwx5LMuftUK5FGfV5VshemgUUfgzuhvttlYJIAu5kLSnczOr
	 vXBBN5msWxpXSveCclvnJPwJ0V4Gv4Z737jiwpZ12wyNxxzgfKOrUaemv6KLnTfDQWYtA
	 WmjncjvFyi/UWYcYmG8cSapWGsmyUNL6HrbgvipFyCpJMdkVU59ZFFNmu2Mr5vr8Yz8WA
	 kTePR2yO9N6vfPfrC9IwXqZvPf4MQ4g6UCVoNUa6cYNpVn/29UCpnpywLpm1pPqsWVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=qAHjfpM0Y207sLKVl1h8t1dM3eb9e2NX3DVjeQiAPGs=;
	b=lOSkiGUJEgvAX+fEcKOAIgDW5Sjbt+t6cueLn8Vpwjv/mqirYy2Xh2LbMls65jX/fnpB
	 P3g3XpyWduJdON5wAb+P0REPLGfJqEDGDAOcjE5naF8EjWU1n3zQixEdtzM351hqKSLNr
	 LtnYOu7THKzfxJDfuSm/kyj2XhxQW63BaFGuiYMl5VptM8YWeRCq6gmSxAG25lV9QBLj1
	 ssPziTeZJsUJwovt477qfKDKTxk/ooG+Hv3pTC3Y++eWEBT7krpNhkC2F9csL9a1/6+R3
	 ad7Y9B42XHL3vQdItbYjaNwlZx3w6Rkm4I66KqrEl8TjmQ5L+d8scmwf58zY87BakEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=PZ5r3ZZS;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E2B606A321
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 05:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57E2B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=PZ5r3ZZS
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-56031b4d70eso3389031cf.1
        for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 21:42:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797486148; x=1798090948; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qAHjfpM0Y207sLKVl1h8t1dM3eb9e2NX3DVjeQiAPGs=;
        b=PZ5r3ZZSbdebPLuZxtGCyMU6XBE/fkISuLEvuHv5OS5qm7lV0Eq1AAF5W4DeYU2FOJ
         6GgePkdr5tCCjfOdEhsaiS06zuSVSrM0rG2CnqNTo9zITSvbotZ7SG+Wq3U1Hdf+XkWt
         54yoNljiwwRDccyINuzi0t33rO03cZ92baSUD91Wv2Eo+0crKQy9kQzx70ownh2heYEF
         IjNJouKsOhEg/hgpI0CjX4kIXMClWLH50p1c+xFbkT4BkVizKN987wHwBUsJ8ATUYQdY
         1SdPsqoUY8J8K6HPwDiGoJKVhUhe5iXVOGalcLFtudkZuNjg03ww/yJa3r99YhRRb05Z
         IH5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486148; x=1798090948;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qAHjfpM0Y207sLKVl1h8t1dM3eb9e2NX3DVjeQiAPGs=;
        b=hmP0OwneOfuGDLX3CICf8/QPuKLIJiFlM58khZhn0MD0vH1nm3ILXNMxjVdjiP5Hun
         /mJh/Uh4e1rEkU74wowuI7G493LXbNTIp02v/2tNHyRVmuvS/nx/RHkgQ3bcnfqQfS0x
         h8mcQ2wej9NqGdiBASVBCW6sIcGN/LOp+QLUby1/cuWnpqwXpMvLLKZ1SBJc2X84vfnM
         QDMPFNRWVYbDWHxj7qIdASjzZxkmOcaP05pN+4bE6eJVDO+G7TYvYnaU/WhBrSd+tVi4
         YSRoS8Nmpk7ZJnNdsmYxSbRKasCxNoKZjDzTj9dNWG1vF1GVwInXQqQ8E2NM+aUR4Z7m
         uJLQ==
X-Forwarded-Encrypted: i=1; AL+hErE+7tCPj3LR8GuA6AkVcd5j9KFiqXxBVBtIsGHGth9eUsGTjEFq8Klqr8+7FtsEgRBJzdC8i8rJWf8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXp2dm4csj3AXSiw3UUW+c4eiPPEZ26IEKpHgooj7ts3x3WL+T
	ibJccPHfRxMuxCloBoQrcxN3Jkv6mMcd4mXSu0TPZsKt4qRwE9lv6xQL/xryRkfipqY=
X-Gm-Gg: AZFdTZfkerT5BIsc4xA98PxXC1S9shbQjD20p2xP/e3FEEdwFlQr1cKQxYA0KMDXd4n
	uaDoxRvcV+ym+Gtnwr8O00Sdwp9Cdg9x8EcnN7Ndg4vSrvNjNz3PsCbL4lVK78s4mVUtu9wHnhx
	iXlpa1j9TQOpwRVSAU9P52bl0kywvQKZHaey0KJVBiDTcJkrZfI2cI6unuAQWMlpI9oArW1ILHm
	8FGOkv5m19+l8iWTUMmH0VpIFG4BfZVBAxecoQ+FQoSLwTtfPRihA6YVDZrO9+PQYRVeT1W9C7j
	6DFbZ/8XdWphAMpZl8owvwn0meD91rryDYI3IFxTaypcEtmyw9Jwv6OXXUHe1PwTnOjjLCrRjnd
	+BS6B2IHMES2kA/P0ZivAod+ea4/cAOq+vbs/eqzyZOxR3zdBOXfmg5YieWtZFZfcU8hsQuQXkC
	1NpLrgSElQWMRem7Emvlwd7O6N7g6ndddl0On4lw2iq/LxVBL2T7jhzR6brWqA4P3Q1Wfa7ZA/V
	hlEHgVmLTdmQJPUxGL5h28TMZ52n5eWiRyXaEPdPWnLUCR8685uX63YB17WA17G+Aj33sz4mCbV
	BMIEKvxr0zrH+Y19IP/4Pwv+mpf2u7C8szzx7XhFv2ymzVyHqVYAA5bRfUQSCGF9AtWrcx87Y31
	dKnhTSrE+km6LiY96SKB1fuhILwc0uQU1Rpf2pKe8hqqLzZkV
X-Received: by 2002:a05:622a:1391:b0:55e:636e:cd20 with SMTP id d75a77b69052e-56050ac7024mr9030041cf.32.1797486148035;
        Wed, 16 Dec 2026 21:42:28 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09dd98sm37194361cf.10.2026.12.16.21.42.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:42:27 -0800 (PST)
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
Subject: Re: [PATCH 03/28] mm/migrate_device: fix splitting the fault folio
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
In-Reply-To: <20261216-fixes_core_4-v1-3-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-3-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:42:26 -0500
Message-Id: <179748614639.2329398.5198446038531129366.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> When migrate_vma_collect_huge_pmd() cannot migrate a PMD-mapped
> device-private folio as a whole, it tries splitting it.
> 
> However, the fault handler already holds a reference on the fault folio,
> so if we take another one, split_folio() will just fail. And even if it
> succeeded, the lock and the reference of the fault handler would not move
> along with the fault page. We really must use split_huge_page() on the
> fault page instead of split_folio(), like migrate_vma_split_folio()
> already does.
> 
> Let's fix it by splitting through migrate_vma_split_folio(). Then retry,
> so migrate_vma_collect_pmd() looks up the fault folio again. Retrying after
> splitting makes the check for pmd_none() unnecessary.
> 
> In migrate_vma_split_unmapped_folio(), drop our reference temporarily
> around the split; the lock and the reference of the fault handler stay
> with the head page, which is the fault page for a PMD fault.
> 
> Factor out lookup of the fault folio from the fault page in
> fault_page_folio(), so we can reuse that.
> 
> Reproduced with test_hmm by faulting in a device-private THP with
> HMM_DMIRROR_FLAG_FAIL_ALLOC set: folio_split_unmapped() fails with
> -EAGAIN.
> 
> This has low urgency, as no in-tree driver migrates only part of a
> PMD-mapped device-private folio on a fault, and only test_hmm falls back
> to order-0 destination pages. No need to CC stable.
> 
> Fixes: a30b48bf1b24 ("mm/migrate_device: implement THP migration of zone device pages")
> Fixes: 4265d67e405a ("mm/migrate_device: add THP splitting during migration")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reproduced as described, otherwise this lgtm
the additional cleanup is nice too

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
