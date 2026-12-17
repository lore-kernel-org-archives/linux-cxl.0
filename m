Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500921;
	b=TSAcFa9ImI2r2wnPm7ICqaggdFA/6e+Ff1roG8HKFe26WzpmBsQkv90yMXAXqAfRLTjA
	 rsIQTK/OrTVDZgBOpVpTIK7dOM4bsPH4kwej9IP4vNJd2ezYWQwLdVo9dWnFEucs+vRPd
	 cgbI5BucR3NCw15zmDNWcWiz8ER4NojKGBz7y96XTgfSNVCiF0QhNsgIpwkh/3udz5w7N
	 RidnB27OgBCk6SsfFSzVBOe0xWktO+lWhC+YtTsp3q9/SM+as9kGzrenwJA3SUCKVa3dq
	 g4Fi4NSm8GAbz0ErQABYa7Eead89+A5TDssgcyBMhOUYKRXDIvCXN4wj3hz/TmkrtOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=MTjC8y7AxrYeh/gJPDBUINo/ZZ/8Ai/DmWQJ3zHox28=;
	b=wMHJzlCEVNdjhZ+aEcv0BApMSdC9pK0MHL87UZqXnzQ73nWTwAs/vphGki1JSfn+PLFH
	 C+RJ0keDHi+HkAdYyyqd0ZLb3IJ8CTb5eXipRgZKYfPV68hUoiiRy0kPMAvysS7lfO1Bf
	 B6rww/Ajsg6zXDDVgtrUij3NjrR7BlHpkKfDV5p02/VFgFyp01kW/rOlKGUC3Sg2cIRqW
	 ysNfFYTamB7zeVJ2Ir2DkD1IE0Ffam2/9mmZavz14+43zFtvH1HKC4lOp/Q9Miid2aCCQ
	 20/El5CVAzDFLqFF3kUQ8cjI8mrzCNQ+xm39UhfIc9ZvwxO4VAesYgx3XUlgpPWyO7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kna2u5NA;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18766606A32C
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 09:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18766606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kna2u5NA
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-492690dd5daso372860f8f.1
        for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 01:48:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500919; x=1798105719; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MTjC8y7AxrYeh/gJPDBUINo/ZZ/8Ai/DmWQJ3zHox28=;
        b=Kna2u5NASSce7qTzCsZJZRB5Df7pnoxWkCQQLH438uCKzbNa6sgM9ry+qMM+S6eaeA
         ZAMPbHjxW+/pu1dR65Irv8oFtreBf162WcZzhLIaQpqUyETLSN3OcQP98E4CAogjeQKk
         Fb2aq2yO9xbh5hR4VjAfHl4GEmj8em+IhjWq4h24vtTYxFS8vBH6FKcN7tCWkCj3SrR0
         alF2FH8QxKdx8XoIhkUivIvsDHNg+ZoceWZlep8DqXxk6e5+SCoTl8W3ISMfuzmS3sdt
         ktnlWOM8VUTIWVq06zCN8UFHwjgYKdazACSHOBtSMzZrPIxVKliT+dF0r5Uqw121AMtV
         B71Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500919; x=1798105719;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MTjC8y7AxrYeh/gJPDBUINo/ZZ/8Ai/DmWQJ3zHox28=;
        b=tnsdDgYQlLRHnH/uP3AxslkeiU2H9UEkKCiNkVPs1V9qi+NPRM3bddet7338PmTIGT
         KKT4Jex9FsbNkaWIeL+r+h7TXQANhgFWFNH3lgG+pk4ZFxMVwTQvZ+PzkcaBIvmw1j1k
         U2EFMjgHr7CkvtG72lKyLd4Ap91vspbXGHYwv0Ur4kZnRRoZZLffNONl+Koi+BKHCJR+
         Jm/oAnFMZLv+AjM1DLvO7vr0ZkP77XlEUShyJUqRrhi4ZBoJTlsEMx1/EJ76Po5LAI6b
         2l/NBZNX/CFfuX/0NUau9a46xQ8O5QupAzmAb5TKxbJclVKceWR4jZqpCUZlM7bCqXl6
         Wl3Q==
X-Forwarded-Encrypted: i=1; AL+hErFDj8mNhSoULT2RCnuJFf4iMlJzQL39JNkNa6FCDIxBXlDQ+6hJw+Er1xuPzSIUqGWj1YzvL0PUkbE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWuUJksw2jp5GY69H7BSKiMVLmmKIPxzcbyv6iBlwjVECbi1td
	1+JryTppPVfRzQ+F7MaV8ODMXPun8KQJfQ2sdLy3XqZ2dJA9e8/S6CHa
X-Gm-Gg: AZFdTZeE9+PjVR1pLwEfbTPBXJuMM3FJMTTVmmwpB57GxpDNWair5A9VNB3cccnupEJ
	SOTE3rjo0aHTzZaniZKXRhvR6tkFqWxYAQDC4Y+9Khqq+hoZyh7Met4dzvlXZta1dQGzYnaN4lC
	KmcVmTZNKqOUocbvej39Cv+6cPW/Pharm04FTw6EytEMXKXwaBNSsTxwGWJd69AVPGuNFDT/Tlp
	PVhHVW/OatdFFOl6TlfsWGmbtKx8HZIoCN4uuEwpuxzDJgRIpHHjGAPdAk8593OGim+SCHubUvC
	SCKsFVfZqFvBv+/edkdrvg/rHSpK375bJ7KzxJPZee5tiMPvmBqE/T83PVZFljjQf+2K7Zl8o+1
	gTDU+3BNHqEY/fBfZEBvXIjY9ErlxlpB0qXVJDpbPCyLftFtDfJ0XQsltaxQ6oq5IRSTkbTdL3U
	n9G4zP70nVSKHmB0C5BMU9UdM+mY8d9Egy7IKmIlUJa44s/ZQaGJd+1PM5CoMHKnUILTkw4wupp
	wgO+uKvvFQXRypbdpoN1RE3WPoP7vDRLCaIvZVPopzwDmPZNwJOPdvsT602BoxePqEUeBnpgaa1
	wPayOARiCZOoA4MrNYyzaBWJ9f51A1b/Tky0qryrcvmbswcG3o+9BZzg7lLPoQYBrGTvw+wK2fz
	RdSo9rVKeNLtwxTX60MG2JDU=
X-Received: by 2002:a05:6000:45ca:b0:49f:eb4b:faa3 with SMTP id ffacd0b85a97d-4ec1e6125cbmr1395327f8f.9.1797500919119;
        Thu, 17 Dec 2026 01:48:39 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e7695sm12067465f8f.51.2026.12.17.01.48.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:48:38 -0800 (PST)
Message-ID: <89129ba9-3032-44d8-8d96-25c611199b8c@gmail.com>
Date: Thu, 17 Dec 2026 10:48:35 +0100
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
Subject: Re: [PATCH 21/28] mm/memory: fix marker drops in
 unmap_mapping_folio()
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
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-21-294d43c772ab@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261216-fixes_core_4-v1-21-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 9:03 PM, David Hildenbrand (Arm) wrote:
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

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
