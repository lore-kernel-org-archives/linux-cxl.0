Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484151;
	b=cFI/yFipJADueov00EOx7jS12kwXsi+Z5rJnKGhhlEiNjL5NclHiuCqmcrBSA7hROjaD
	 RzJwxmM0bilKXRWf2GthIYmmVIVdimg2zz4z6E/iFfhroiyFg4xxEoUdKNuDXKIX31oj8
	 AqjPzLooT32uCqthGKg/rC9iWlVbY0vHf/54BduL7hX01AVQ+TqfBFDhblJ4aFlPT4oXL
	 l8TBAx8FOYqmGAC55otZjN/2qIXylVBsIsQrsK3uVA7fYKY/uK/WEiAU4zs7p68I5PjNE
	 ZRYoygAAwtuBOJxD5KBeRZPjC+28uq4zeMGEZqB2eEWkPQVs6exFK9RdK8RdheULM6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=6EBWTAmh34EI9bmXy780Q8vbCnE0/abTB6Q02wbSmJw=;
	b=ITw6bilgY7LczlDHX3mk0SVooW3SsA5jzVUdNirDh7YokbcPI4qD7kPLnah75pRG4zla
	 O5pZRmMR4h/TKnH+LEDaypp6lU0XEtnjGIJAGpwTtW5y55gP16Ot9+wQN7h3p0fiSWghE
	 85tDUS/7lq7YfhmsWq2D4o4ViYVr08hFKQ5Juoh3uDxfv+BWyKIERI+vGZV0r+hnt/AkF
	 btyD/yb+9UtwcGH8EQv+1y/9iHd1NwKnO5kTjqqEjjMw4VX3ea4FmIuQWO5lEfVezNfTA
	 yVDmLawW1ssisAL2yDcnboNo74WNjc8CKvLTcbnAocD2tNJBKr4J7sJMjafwnSwerHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=jvzEiYz6;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D5F606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 05:09:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57D5F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=jvzEiYz6
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94c649bfee7so28804485a.0
        for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 21:09:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797484150; x=1798088950; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6EBWTAmh34EI9bmXy780Q8vbCnE0/abTB6Q02wbSmJw=;
        b=jvzEiYz6WxuQFOWQ6DQVWKy4gSrCtOfMGQiORN8FZ/6faochwmy2BMh/GqPwjlcISE
         HPIOu+K4PO7CRhxVuRxAtQPFwaXEJVscz6pXWkFuQtJct4EoikT1Rn9FnJFkvz2iIYT8
         jo5IAD11VfZrN1QADhiWftpj09Tl0PzVuXKzxYaK1CCps3yQ2Syre1QIxOxR+PExL5kw
         mD3iguu2skWpfuji1t9SlSU0PvdCk+/3saQIlL6IHffgQ6AoGH/L8vWPnNYWZA+GvBXW
         0QjhcsQCy7n5/0ddURWN1frcKdM+c+GpSve8PNoR/+7osyhvFFRwaTI9xcW5uxK/eA5u
         keUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797484150; x=1798088950;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6EBWTAmh34EI9bmXy780Q8vbCnE0/abTB6Q02wbSmJw=;
        b=f2fIanc4ofKHq3nqdf/bQBtLPL9QFUb0OuUf81cH5d2oh/7Xi3NwTALBWteqU6U7o2
         pe7963mzUFvV7HVzCNvJU57+CqZSM4qhmpf7T+qYYOkGDu8ebEdgyHxd18ZsYHI8x9E9
         eRxfahEc3t5EpF81WWoxfP1/mkJC7lSr9Ax9lLiBWNtZwacptZg7Kj1EvVRsh3Qvu0uA
         1gS9sC5u9LdDCI4srjv9I98sIrOA0Nb4361JjusTcK/3/Xkxgi3BlUpv/Jx4PQPmPOc8
         Gjzf1mYo1HrnQnVef5T2BrkxDk7Y3ToDTo87xB+SZKPzzJBN2z7Uz52am0L01L/sqw+9
         tPNQ==
X-Forwarded-Encrypted: i=1; AL+hErHHzCwUPCaiI5DWzRmsX5rLinHFdXtkYr7thhhT8o2qo2JzCivvSNQVMmmgkHGyExQyING9JMpt13M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKWWRwI6WOhQ0si1M+urxgmwujyvg9y97AFDcjl6yvw1pjy4so
	jVNuHNr8PcwB2RDDliXkQsTC3tToDHIGEcbbqcvo4U5wqwLyRjrjuDnzJgVBwzRl3hk=
X-Gm-Gg: AZFdTZcdaRDmAkq9plX4EHOq6r4h20e8WyDS2Jlxhd04iwsQpDBnVu8fN1KuY1470AX
	SEo0al8BxcM+xmPrAwItKNUir4qmpPbqJVQhYuiQSJH/wGSC8Df9PzrGwCfDkQEE/jJgxedYcuO
	PB4OvfcAdFQUvDUBaLoUXrAmYMwi1iemlXzfvqehvAhHZZbmrVSo5ctMfBsufPJBiUAXNq7v5F7
	Xcp9PpVxizB/nguwy/4l1ATrFsUFXmUXe9ljU0RLmZXGZ5RgJJ27L0nXJoCWwBm9OiLkkeh9Fqg
	fSTe7jfs+kTm7tpqMZCtdwmZczLOBX6fu+CROrVvciI9ur/7eGTcPF/wJRQkbMQGLsSnurPcqds
	prozOgmMeEDJ9ipWin31GpzOzhPWZf9ukCrw/GmRP2qhW+wnMg8FeylZ1VooivGDNPZ3aShwqml
	TjeAnWI1XszYoESPNXp0Ya5b295cUFcfnpWYxldJsaGNZWOx4A+is5c6TGRHblpQPj7bEer2SBK
	grwBe/tU3vQbaOUyk/VytxT+O8d901vvdteMK4nVnW9JJuVCV6NW0o0lft8wfjZif3YCBC1fk6H
	OpjTKY6neS4+2MGOj6BTOqBjgURD9lOEXBCMPjs+L0J4kN0r4XrtAt6DUxW4JRhxbheBPGu+4QD
	24pnTp+qhIP5nXBoFrwqFy6WoKZY=
X-Received: by 2002:a05:620a:2308:20b0:949:6193:acc2 with SMTP id af79cd13be357-94f129afadcmr71206685a.69.1797484150264;
        Wed, 16 Dec 2026 21:09:10 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f5a6ac2sm335844985a.42.2026.12.16.21.09.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:09:09 -0800 (PST)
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
Subject: Re: [PATCH 21/28] mm/memory: fix marker drops in
 unmap_mapping_folio()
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261216-fixes_core_4-v1-21-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-21-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:09:08 -0500
Message-Id: <179748414845.2329398.6883312153432095563.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> Guard markers belong to the VMA, so we must only drop them when unmapping
> the VMA. In contrast, uffd-wp markers of file-backed memory must persist
> until a page gets truncated.
> 
> However, unmap_mapping_folio() currently sets ZAP_FLAG_DROP_MARKER and
> ends up dropping both, which is wrong. As it is used when truncating and
> invalidating folios that are still mapped, we can silently remove guard
> regions, and when invalidating, also uffd-wp protection.
> 
> Reproduced by mapping the first page of a loop device twice, faulting it
> in through one mapping and installing a guard region in the other:
> BLKDISCARD on the loop device removes the guard region.
> 
> Let's fix it by splitting ZAP_FLAG_DROP_MARKER into ZAP_FLAG_DROP_UFFD_WP
> and ZAP_FLAG_DROP_GUARD, and only dropping uffd-wp markers when
> truncating, using the new unmap_mapping_folio_for_truncate().
> 
> To reduce churn, keep ZAP_FLAG_DROP_MARKER for unmapping the VMA and in
> hugetlb. For hugetlb this is fine, as it does not support guard regions.
> 
> This has low urgency, but as it can silently remove guard regions, do
> CC stable.
> 
> Fixes: 999dad824c39 ("mm/shmem: persist uffd-wp bit across zapping for file-backed")
> Fixes: f807123d578d ("mm: allow guard regions in file-backed and read-only mappings")
> Reported-by: Chris Mason <mason@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

reproduced and validated the fix, though there are pieces of the zap
code here i'm unfamiliar with so will circle back around with an R-b
later.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
