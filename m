Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497108;
	b=u9Euf4xfpU59m90dZByZ6bPtefyFe5OBNYLX9sAo1zw8tjB/VP39jkB6YeAhO6upcSxw
	 7SiJZH9/8XK4qRtqiHnMe1ZgHhlU+Ck13Stlt2khE6WPjR4ueIahGah8/farxyCf+8F0N
	 hOmnp+I3lKHAnGFeYMChpPCQxV034d6pkr6lKFw6fEprXZvNe6I7dhPkQk4m9JFIbORaZ
	 TB8YjEPXNa/hgyiwqVc7Dc0xMXJFT10lZdVq6Ylv7z0qILEj7srJlyBseSnH46dNuHOad
	 Gg9ZeeLJobnG5nx/fZjlh6SkFNpoaE/FWPhBuGWhi2mIoxQ/kSFcE32c/Hgk8jUliVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=UOUISoSbiTlM3MSJnZ5rkcOS1NY013JTilGa4QAyA9A=;
	b=VwABYMkAkmEUbYcaKiFivp7hTL18crs5uDmRPWP+G1iuu7W6NAcq5wftMIcEJMXl5vKP
	 S2f95OoeLAc9ztB5E9mlzovDT4Pmf11lb7/lKPly347p616I82t26CgpM774jan70T8qy
	 NsSgYWvhp4xp493HageEHiDBaTw5Gv8QT4Vl68q7eEyKvm5nXeq+rWIiZQvSt+AFytpU+
	 d/ycmbuH2I/HmvkG6cbp6EK+JadY1MhLKuXf/pfPTPvHqNVU2qjc0MprnpClHI4sEtNXg
	 Eibj8v/bOaeCQWZ4vM/kt13EErXHGQl2ENvagg4JHP1IvmWzrhNwfbyqWgVca05h+hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Q5x1ULqZ;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4E8606A69C
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 08:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E4E8606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Q5x1ULqZ
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-93f22a8515eso45088685a.2
        for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 00:45:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797497107; x=1798101907; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UOUISoSbiTlM3MSJnZ5rkcOS1NY013JTilGa4QAyA9A=;
        b=Q5x1ULqZwr9kkLsaPwhEK4VcIznj8fdtSo/nnN6azuJTtDxXut605nLarsHHeHUWxE
         Xvia6nZ9jyKpofEJTEA50rLGRDS9uFS6YZbnMePe2RCRQ/4JlIBLRGpi+OxMA5RMt8BK
         MJEokl5urIEFIfd3D7qb+R9vBasnLjzgLPC2+a9Ax2mv1sJmVuMKDf+YhSh35fP1Bn4x
         zj3CzqdLu1+bFf02hWtL6ehkkce4EwBJT581zQwT8ekB0yfHjKkCrkpTrOr6Hbnen8lz
         AisU4LSEtgyFChpHR/2lxpWnfd4DVn1rdYQhUdQYBLtR5Rua2ueVyp3Keqm1Si9NlnlK
         T+rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497107; x=1798101907;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UOUISoSbiTlM3MSJnZ5rkcOS1NY013JTilGa4QAyA9A=;
        b=WOqaUc43zM3W93qyEYM4mmHAj8ylWneF0HaXgcPurhOx+Mn2Qe1pHwgTR9wohgTq9I
         NmkswqVy0lK+3ef8zec35pCxnOALUNwZg0zGwznTZQN0tyQmf/SBkP3SDntQlvLxbH0B
         BTAOYiTAhscutArxedNSQHTB5RUPS3qEOiTYQukP6wxSbjFu3TxSkS98s2rJ1KWsvqr4
         Yu9YN0ykOnCMfDIN7Btoc7rGi+2eH9wU9gH1r7vdUTVY//IuPYSQ6S1QiikmqAoL5fug
         s/ny8tGhBF89lQNY/1jIkVdZOg+MzNk6CUu2zG03l/IEFVGGgORz4Nbkoi9IbzF34/ym
         2wHQ==
X-Forwarded-Encrypted: i=1; AL+hErGYXQH2YNWsk7zmiy21FcEXg3luEPiYMsM4sB0wmDZK8bnHnlHePbqeXRGyuMpUmu/A4/aetpYXdNE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1OyEq3QCdGzzNBEm4UAfdU3aFJGFAiuwDRu8W9tcCct+wXjiQ
	K4pWF0i6y7s67//KvGVBGn7NmdVTy4j0eaR2+VzjBA8e1lgYdPRSq5zg7m26tb4B5O4=
X-Gm-Gg: AZFdTZe0SAZD10OIaF41Y7hkYoCr45a9JhJCnhn/4BbzfXSjK0hLUXK/oeJwXWpc/gD
	kovDUotkofzRvC2ECvDKAZwU/HEzZOYFtp0FAmZR80CFyiH5DRq/0bmUKl1gEQ2RUqv0YOQPcdO
	pfUK40oNI0kN7GOg1hhpEYv8TcOBuuosH68EOedX4gNpaRXCORuNOwpKWmtu1fKWAcuC6DWn4IW
	sb1zyyRIPa5e0XTkXq841FQKe57UKGo3LrK4YXUkJ6czrk4Ogix/hiM5GiAJJyXzRR5cFBG95Bw
	N2CMd6iR9GkLN0WRUIjysi3DR+8MoqDCXhFQoJiv4vyWRIgShLG3ixLaqNdew/SWdQx7M5b9Hhp
	AQ8VeQoIm5clYc/ftc33P9BxKrgxsfxQf8bQyJh9yr7a2xadZtJpLhwRSyJhEHrfiPa5lmZYZZj
	0u0czcMrAKYv++muO5MgbQVtl+dsqKot5FkL24QoNXOSEh6aFWvUp991OksjgZcMnQuoKVu/hmG
	DIVj9jLcTlk8mCNKq2fJ62cXt8q/+zZK4ErMNNRXziVtMZkdamtwNnZZPD6c2lOk0OonXPFhdmW
	ma3Cq5NMWsgryTWXnyQenT9hlAee4hBNkQyzsik87ECRsxHfDMSNqURyHbW5NBzuyUjFdxiKimD
	IS5THKkcojBdM1T6sPPHwG7mxedDlI+Pt3kI1bIrZNCzrgNQ+
X-Received: by 2002:a05:620a:2947:b0:94a:7665:6ea3 with SMTP id af79cd13be357-94f12aa89a4mr161271885a.48.1797497106732;
        Thu, 17 Dec 2026 00:45:06 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3df63e14sm376234085a.13.2026.12.17.00.45.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:45:06 -0800 (PST)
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
Subject: Re: [PATCH 15/28] mm/huge_memory: deposit page table before
 mapping the PMD in UFFDIO_MOVE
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
In-Reply-To: <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 03:45:05 -0500
Message-Id: <179749710507.2329398.4667158629337819311.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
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

reproduced and validated

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
