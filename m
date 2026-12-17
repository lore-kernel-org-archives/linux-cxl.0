Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797483307;
	b=gcHSM6e7yI38AQ6mtnyJM1v2tzzu6Cmzu06YmsEcXbKVegOm9XsTx35d3YwvmMK33qrt
	 OdSH5hK9WUcNOmB3l3qzVb8MR11q9TUw+jymLN3BOZOApoEDCxtAldPMwPrHxTGMDr1co
	 QYApRTCBej6itHB+hh9rx9iMDe/teCmnhgBOU6YMxbtUGyEs4EteMPB7I5IYnQdAPItoi
	 Y/Ammh+JHjORkmL55+7xH/Ny/c26qEjC7R1vBGkQ2B8ijvwWWrpexzfmqlU+NL7R0pSva
	 7eHqIE4z4JjGN7tDa7TsN95GB1+YMcXwMdIqthgqC9P5qiZwRKCA1+ziaWWPHIXcFuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=0TsCdJdrQvHionUJl5Hq1OMpaVY8/CRUo5edZR5nOJg=;
	b=umukszMOBDZCQgOv5pOZHncI62WUdR/DAwjTUOjdSeHQjiBLw1RGt8whB368tOorZhg/
	 25gZjiNc9/osHlZpe7tF6JG2m4+HXKYg08O7lqXuyt3VZl9LbWRma4G1SUpI6YpUOgvYn
	 TttYKc2Py+zQds9JDltGelrG7i6gFA5e/NYT3scF4EB5aOArY0B2avl/Z8NUqHQr6e7c+
	 gywYYrRltC2p6lpnhIe8Ew32Jv2mIQDnoJ+KV/UVtzh7+CXpDqxzuLEsJXa65iwCyNBIf
	 XRbojUL8U5fp53fdYt0MJS3FnK0HNY9IKqOA388sTed2IVfEaIJGKmFfa0ILg7Jp/xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=XOTQewkh;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60E67606A320
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 04:55:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60E67606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=XOTQewkh
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-945e6d9ceeaso38873685a.0
        for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 20:55:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797483305; x=1798088105; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0TsCdJdrQvHionUJl5Hq1OMpaVY8/CRUo5edZR5nOJg=;
        b=XOTQewkh31LQKZoOoj3ywq5INqPKHeXinTnAwKy60+Sa6g6CqmfaFGXO6h8p5HYChf
         47n2plW4qhpN/45NUyVk9N85gGV9f433Pbu0RHOPSfLdAFJuL8Yyi0Cc4FFg8EDVyK+N
         0Ikzr/WMHTI9t8kmOWtU0mOZImpE0l7sqzJrWqZXbMFCps6Q8ucdkpquCHkWcX65lkkU
         IMmq75XRVKVNnHqc8EYtaoeX6lQ8zvvEifTw3mXrq3aiwIe5X0t0+A7n6rwHrCsUIXQ8
         HVNQURv9ZygPquaKGyC/VTRXc1/ETwv6Szrqb3phspNKuaIqEclReEYY2bv/fgZib2h0
         cmpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483305; x=1798088105;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0TsCdJdrQvHionUJl5Hq1OMpaVY8/CRUo5edZR5nOJg=;
        b=Xf+jjkxSWMisB2HeGKscxyulblfdgNH5wumVs8pw3/wQn8giXGzoH0a6DMLIBcrAMH
         oj2b666rJEYGb2m3kGw4JSSBoqnvwlqCW2G80DmbnBELs2YLBXiKy1ybJAyjSSgi+GcM
         lCoggYveF2tXzndKKNUprhMqrXgij/f55FL9hAeiWHIKdjg9bvMWMJMGG7+3xzyGXRGm
         oOR+/WImn+mLfuAuUs4F7ULCR2E92pxgiz/k3m0sHLC63GNn/2uzB6sAgAjvle4R7oCt
         64+vAtky18cvdvU5+4CssFxjFT9f5ihr9lfH7V2JPzOMGUh3JV1fCg2torvJQSEt2GTf
         sAxQ==
X-Forwarded-Encrypted: i=1; AL+hErFkYwxItpLxPF46skopmKVPw2b+81i/pTkDD53/Qu89QfmMX5oupWgYHqL0etdNFA+2hz0PDi9c/D0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9FnEwvSH+i1DKW6YpfcDTn4jUgQ5SOr+yE16PwFJnCwFaz+EK
	RPtiR7UWdHp9fpFgoKb0/5b93qXOIIXqB4oEhzpo+4dHtyAoGw4hij4SBt1338QSG04=
X-Gm-Gg: AZFdTZduibtCiCr2gmygUfIpTrfdIDpKna+GCxB04qfo/Yy9d4k+rj8K/2Kf9s95Vg2
	E00Md1dBNsfN9NBCUZoXxv6qHObVk4dMi2FEf7sBD2TWAqhIYXmelnNR/sNGfki78+p5X0hX1JK
	1OdTRjMS2D2BIoPe6I9E8UT2z/+vxVnnObIvC1N8fxoFP0vb3ALdJ+A9QKtxvv4KNZq6lMK60zu
	KXAGzu+S6G8fOg2OSTF6xeCs/2q2/LnWnXsnItPrJkW2CateyWqg7t8BZ1ExKrJmyIwv/vbrTZ7
	9UJU3P/feRBqxR5bMQ/Emc1EyseARbQdoS3pKZ56/ej7lZrAuSCED+0VU/IUrFr3xQxH4vBrLkv
	K7Bdl0TyG2prTwd+s2by3ez5e5/llmcE5+8th1T/RWCszcuou+1uzhTyI9ZVqxN1H9rkQmhhFyq
	k6Fq0U+6DpEj33MwGKm1yBmTVlfvMgClHvAiHyfRltQCCOJUXJzZ2gt9pEwSp6gbvLKdqoIXHDA
	g6rHauHVrVLJIT2psOI/cZ2TyrOBnfYesx62bRcvT6AuKuTd5L4aF1Vr7th1AkEB7d/Xoo2p1Kh
	4LyX0NKRTmmzqXv+WaK84vBVDotfFsxlh9+pxgWa70x+kz/RDmywUiNwfdES0aAZ3E7F3Xil1tb
	7GhKPaM2ctFS2zJCJISo/jXtrvooN2UYpvS5+i0YKUcEkwBqP
X-Received: by 2002:a05:620a:288d:b0:94c:9063:a9ed with SMTP id af79cd13be357-94f0b74d5acmr111958985a.0.1797483305294;
        Wed, 16 Dec 2026 20:55:05 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9244fc4d319sm10399336d6.37.2026.12.16.20.55.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:55:04 -0800 (PST)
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
Subject: Re: [PATCH 02/28] mm/migrate_device: split PMD migration entries
 of all processes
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261216-fixes_core_4-v1-2-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-2-294d43c772ab@kernel.org>
Date: Wed, 16 Dec 2026 23:55:03 -0500
Message-Id: <179748330376.2329398.4656512806978071581.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> Ordinary folio migration allocates the destination before unmapping
> the folio, which installs migration entries. If it fails allocating a THP,
> it splits the source folio while it is still mapped, and only afterwards
> unmaps the source folio.
> 
> Device migration, however, installs the migration entries first, and
> the driver allocates the destination pages afterwards. If the driver
> falls back to small folios, migrate_vma_split_unmapped_folio() splits the
> folio and the single PMD, but leaves PMD migration entries in other
> mappings in place.
> 
> If the THP is shared with other processes, for example, after fork(),
> remove_migration_ptes() then finds PMD migration entries with a folio
> that is not pmd-mappable, triggering the VM_BUG_ON_FOLIO() in
> remove_migration_pte(), and installing a PMD that maps a small folio.
> 
> Let's fix it by splitting the PMD migration entries of all processes
> through an rmap walk.
> 
> Reproduced with test_hmm by migrating a THP shared with a child process to
> device memory with HMM_DMIRROR_FLAG_FAIL_ALLOC set:
> 
>   kernel BUG at mm/migrate.c:377!
> 
> This has medium urgency, as it requires migrating a THP shared with a
> child to device memory and failing to allocate a destination THP.
> 
> Fixes: 4265d67e405a ("mm/migrate_device: add THP splitting during migration")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

reproduced and fix validated

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
