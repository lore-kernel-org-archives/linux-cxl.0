Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923570;
	b=C08IZ4o7ycg2VWKaanj+QYAntGjeINhpaVhVshW9hjA/5raGmRsgpfSYVTWBinClIrY4
	 GMWa5KflU4ksJeSyO4eZ4aPKQu7V/wxCDOYgCCEScG8U9DV/FJp3hhYy7WM/39T5TSstl
	 SE7IOYFLGXgNMS0I0d+ZhCxZh8LDP07dDBjdWikpyfNou2IrYrYQWRkqhPtk0r+733K7t
	 Llkx4pUx6msdN7TdGSCFwZakoSiRjAQH0fLdvKopAWwVd1lKALZqi8H4sWEMvWuXGN3CM
	 bNS/D893didMWzITqaYRXSuDFO8tpZyifd+rAAaT0DTETnR/spgSkyTbanQf1OK+9Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923570;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Nywh7utjIm45Hw1Z+K8T+k7FCdPGHYJHVDoUQN53Tqw=;
	b=xwlYEhyrndLK2N6MMEwyWWGtnwDgB9m8INv0XRGNtfdWDjPd9oRzxxhSmGo6E5SEOFXa
	 ecaUqR5uWCz5zJcX+tTcOxh1C6QHkrS9/I05aU1ug4rCZmyTHYL1FZp5q0MerntivYf/o
	 TILhsOXGcaVxdA1ySgxeNlDd1j2KqqVFlMwbFAGZQi7E4WT3dNnQYpIBRh5ACq06V1in6
	 JQzamYyq2oR8ojZ/D7E1i5IZr5b813k8taiywm8dHjb9kw/Z7+A9JkIOqxq4OLRG1isRj
	 kPuZG4PVBV2CULDMLOKCUMPdl0s9pkwe5LbRIlC4q25iEQW1p8DcItgNTBgym7TF9Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=usmwVoPn;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6844A606A681;
	Tue, 22 Dec 2026 07:12:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6844A606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=usmwVoPn
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797923567; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=Nywh7utjIm45Hw1Z+K8T+k7FCdPGHYJHVDoUQN53Tqw=;
	b=usmwVoPneU6EKRzh6zwgOi4XaFzDBhc+XQfv/6dsWc6rq1nTefk1liImWx3+HpV/BT1RxLWzogku6XVScrNsSVJ50nhMjCQwk480XrIUQwmAVA6nZKRbMkXRWrLa8dmYwScq2+3ahk9qWLpWzmn+4zw/lijM8QKQ6Ts2KGcN1HU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033032031034;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=61;SR=0;TI=SMTPD_---0XI2swzJ_1797923558;
Received: from 30.74.144.130(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XI2swzJ_1797923558 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 15:12:43 +0800
Message-ID: <8eefdba2-9534-4964-a08d-295ba540d21c@linux.alibaba.com>
Date: Tue, 22 Dec 2026 15:12:37 +0800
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
Subject: Re: [PATCH 19/28] mm/shmem: don't splice zeros for a hole filled by a
 racing write
To: "Gregory Price (Meta)" <gourry@gourry.net>,
 "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Alistair Popple <apopple@nvidia.com>,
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
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org,
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 Chris Mason <mason@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-19-294d43c772ab@kernel.org>
 <179749316743.2329398.6992676448439197861.b4-reply@b4>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <179749316743.2329398.6992676448439197861.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/17/26 3:39 PM, Gregory Price (Meta) wrote:
> On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
>> When shmem_file_splice_read() finds a hole, it splices the zero page up
>> to i_size. It runs without i_rwsem; therefore, it re-reads i_size after
>> looking up the folio. If the file was truncated concurrently, it will
>> not return zeros beyond EOF.
>>
>> However, a concurrent write can fill the hole and grow the file after
>> the folio lookup. Consequently, we splice zeros up to the new i_size,
>> within the hole's page, instead of the data that was just written,
>> although these bytes were never zero: they were either beyond EOF or
>> contained the new data.
>>
>> For example, if a file was grown using ftruncate(), a reader racing
>> with a write that crosses the old end of the file can end up with zeros
>> instead of the written data.
>>
>> Let's fix it by limiting the zeros for a hole to the i_size we read
>> before the lookup.
>>
>> This has low urgency, as it requires racing with a write that both
>> fills a hole and grows the file. No need to CC stable.
>>
>> Fixes: bd194b187115 ("shmem: Implement splice-read")
>> Reported-by: Chris Mason <mason@kernel.org>
>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> I was really confused reading:
> 
> shmem_reread_isize(...) {
>     if (folio)
>         return i_size_read(inode);
> ...
> }
> 
> I was thinking there had to be another race condition here where the
> folios get replaced in the middle of an operation.
> 
> Found a truly contrived scenario:
> 
>     Reader                   truncater
>     get_folio(folio_A)
>     folio_unlock(folio_A)
>                              ftruncate(...) # detach folio_A
> 			    pwrite(...)    # attach folio_B
>     i_size_read(inode)
> 
> if folio_A has i_size=1 and folio_B has i_size = 4096, then
> we'll read beyond folio_A's i_size and get 0's, when folio_B
> would have had data.
> 
> The race condition is so stupidly narrow it can only happen
> inside VMs - but i did reproducie it w/ a kprobe to simulate
> a vmexit.

Good catch.

> I think you can get rid of shmem_reread_isize() and just do the i_size
> read just before you drop the folio lock and put the min() case in an
> else block.

Yes, looks reasonable to me.
