Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797911088;
	b=ErFFV4t4ZVc+82Ghu89wZaVR2tBQz/sr/dxyR34NMcApeGNx2qDZZHpRguzQWIqo/Jq3
	 JhmvC73wDkQiGDWk9EADzN3HN4Nsbl+L9sD2hPgFfghLiCXUnaJcxrHEszfLHQEevZWOp
	 I7JvNC13olkCznEeZ/tqe3J2jgwIWBhuKSfrPZADLV/xOgd0z5v8OOFM0icdbDdBwCucU
	 g7jBOw9t4y4ZSvgzFx9rQA760UVQQ/PwBBbVqshPyVdilyEpVjVWN3voEJB8qY6TKO5kh
	 5mdFZyat4Fkny7RrVaYlj5H8ffOtJcYJadjHZHu/YKnF/pY2LIyNvBb/2h45tKkEm9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911088;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=pjMMrWZd74CJy2NueJ2cHxiHlusqsqNgvcHEGc2OOvw=;
	b=PsAWNL+5EIdmyLyeVZumXpO/k62fKCPbrHdMIM4AP7sEpDgBZPbsc5qwss5JT2Pj0Bd3
	 7GIPnAklQZan1wENFBYTJAxLJ1dzd0QexI/2AR9WtcnLDZj2eCril9OE+s3Yer5zcG0Iz
	 tcCcUvJ1WecXHbSVfJv62V5hWFExcgccVBnsnL7QZcPlJXVorWhygvRq5NgU7ZfN4lpxS
	 GX3iFN3IEb/SaQbLuHhvhP63E+4jWpD6xCpHppu42YWyTjEA7znWrIEGyAXg1Ppf1vojn
	 vNc+NUbqaxfxk6ZJLThigLZAErmB4neeBrfNm8nDAh30mh+KbbLeuQvONMqpzP0B8GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=xYauDtSJ;
	arc=none smtp.remote-ip=115.124.30.112
Received: from out30-112.freemail.mail.aliyun.com (out30-112.freemail.mail.aliyun.com [115.124.30.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABDE9606A31A;
	Tue, 22 Dec 2026 03:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABDE9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=xYauDtSJ
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797911079; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=pjMMrWZd74CJy2NueJ2cHxiHlusqsqNgvcHEGc2OOvw=;
	b=xYauDtSJuJEAgay9rB25MbU1lbCg+3NfL/65e5Ylno2E0NF2GGtXMy95I62BcEzG8tlMFgKA1f2rfFW/EFyhsFlfJKFViD4AjPXS2ieBcu4HljJwlkIITvlF1JBNzxIl54Te/KbB5UI7GKgvv6zbOufRPEeYzQ2TUS+ZjBjzZK8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R881e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068157011;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=62;SR=0;TI=SMTPD_---0XI0tfwe_1797911071;
Received: from 30.74.144.130(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XI0tfwe_1797911071 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 11:44:35 +0800
Message-ID: <6996b103-8d3c-4fcf-a80f-bb9f8608c7c3@linux.alibaba.com>
Date: Tue, 22 Dec 2026 11:44:31 +0800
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
 Gerd Hoffmann <kraxel@redhat.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>,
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
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/17/26 4:03 AM, David Hildenbrand (Arm) wrote:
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
> ---

Make sense to me.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
