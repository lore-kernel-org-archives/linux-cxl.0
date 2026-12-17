Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493171;
	b=r+eOMvGXnhvpFz36hKX7OsbRMcgtx7zECWqDBG1BDZPDOMndTwOJaZCc4okbMBPQHvFC
	 TwYtbEv2d4qDwVazPt8D/RMLoxp4+NI9Um5iospMyaX8IDSBsPza7Mf7bAVzLsYsvKsl2
	 CenNYa//ay1Cey/uL9ecTGkOEkE+0YJ43yp3G9FUJI+z7croAkF+r3O5451ZNBrERsomF
	 LDHXe33Kl67BAZT5YrRrmYUu8G1CR/d9Bwo6IK9SAsGuBTXkasiHLvTTBIbaB6wid012/
	 h5I5zXR3DWHiPdfEvUnVF4c7/mduJzrn61k3fW6YpV6XGNaytyvxiKgZsVjE477DzVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=9Q2Tnmv8uwwiIdstefy/3r6j23B3v8boA33dMd+JrDA=;
	b=wEcsrbXPGz0fs3sQBRhqILI0YIaK4gucclF0vwUITyrhB5vuQO8CBCvcFvdqQUiUORZH
	 g8Sr3Xos/BEc8DN1YgCc6mgq1haJ/TbONlGGTYxx/qR60nfkhzY1yVQx3frYl8WC1Ny2g
	 z7PmWlJXAi3PTIFzvxkRm6JYnSDH4zEZkl3UMWQxHj+fHGFhBW8opwumxRFSl1+VMvJBF
	 G7xY3wmdH6291lNrAVNoOlXQjuvQkIRmy+hU/7vLhnR2vlqms89VVQJUw39zjUvuBFHB0
	 VxQqLl0OBqZRXUKJTBoCZ8mEForsY9+g+4ZIoyOt3Xwn9XW9sOHeUA35eJ1tLIyxxSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Yn7jR6mB;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56322606A329
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 07:39:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56322606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Yn7jR6mB
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5364d86f7f0so6997381cf.1
        for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 23:39:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797493169; x=1798097969; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9Q2Tnmv8uwwiIdstefy/3r6j23B3v8boA33dMd+JrDA=;
        b=Yn7jR6mBV+pKWG8rcrCNd+ai8bGWakSEpZgox0VEpL87kzGZSM3CKxGQquAX7A5gzB
         DZkrYsA8XSNu7HHQsNqjNBLvf9Rb/2rqu0vN5dV0wObHqZOVees2iqSVM3+m2w3lATie
         CN/BzZMeI/iQ49F6vPw8+WvBwwRoUuKJPoUv8M0DhfpIOs70if24zESldU64Bl+5H3LH
         URvvbz67a8YalRQt0feE5qC5lNO+7Uzh7rG207CWjEtI4B0oO6jRBT3ORO/6LcaE0mJt
         asV7wMTAso2/5LGF5qSJbw7jcc9LSOBNuegh8Sqwvyrmc/OMtARjD/wMt6pZw0Q7aIMz
         3+ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493169; x=1798097969;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Q2Tnmv8uwwiIdstefy/3r6j23B3v8boA33dMd+JrDA=;
        b=iDRXWGYnWplAt7XDV11K52jrLu0EeD6oxiD6B6a37z32MB5QEJLQUCmQnewudPU4aU
         7inF0AUHnmHMbdIQiQAT+tXvYwy03vB4BKWiGod0bWeS62Gw/EyOHzBzUaV6zelIzQuX
         pW3X0yfR6chBgoJE+3N0CaYfla/FdYY4WeSFx+fGF6tuDz/33yYhq7cUEeUz+hcXprbw
         TinXM6UUx581Ysh+SUYrBj3PlNgwdrVeaVhJMj6lyxjqI4wrnQUQs8TlGqCa3h+A8/Hm
         L7JUOroNMc2U3AYzGxDAh4+25+GG1xrfbTMOtSHzej/qifUaHOVbTr1yk97JZKCpsRwf
         8eHw==
X-Forwarded-Encrypted: i=1; AL+hErEsfE9xe8dJtlfPxr7nV2CpSH0U89vjvpSAFZNirXpfXDrJrXD+bvetWLMTud7G67cVKrby5BSMap4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJYlynr5pRrucWNFODHHeIbzpUaHQWMQnxV0BjUeypvUwkr6Pt
	zMlpNoVfzaZbc8raiRic/fXgEsGCU6xrnYO0nwwb+7Oqig60TfGFlibEbXK5evdO92c=
X-Gm-Gg: AZFdTZf06V8qaymlNMStmqXKvLobBekmbL1Gwvxc4UxfCy+jkFLL0+FlNhlGNk28Zi6
	veNl7h/uiPB56WR8g6Y830Rq8GZ+Jb3hwNxGlKnPO4zaxZRlWmvzBNKgGnqp0kVJI+J9Ok3tAeJ
	sgMz4djaVlKZOvyTyuqNxwtfCwmEUtFgg/oxILlv+PGc98W8ZBpiu6TYvtwSqWydqJmYG+kqULE
	xZTik/oD4Y4tAXX4aDKkvYx/GnZmg2rzU52a6hBccp1rPIr49gwStQswjFjiUSOjpDPBw/qb1uL
	DijJhLHeAK8FHnRudOKhata3uxHDDNb4Qc8KyxlxiTS9AFt/0CxAr/QFCR58xbApGKiAoMRiefF
	t1FTPHptzfQLDMpbWSQ8JMY1eqDG8LLr16JZ8iG9bxzP3XdetW1vdrPPou0rlxwtOweXxUWPrnn
	q5S8+ul9+7hXGwoMOPnBeCoNK2QI2Pc6JvoYe6mgtz6gLtUDvqmtjN9ULlG/toxnlw/RQxRf4oK
	m9iTok7GqqXr0TToxZxco59Bt1S+y7rdiyJqF9P+p1bl+y0JsTO7NiJDJIY6b6Bw2gcuRX6QLyu
	tZQc25RUTzvP0E08XXvKN/uHsAVWK2H5+aNxXk3Ykj7gwYnDvycUvKivyf0iaopClW065ZzjvUd
	Fcm2ORI9busfDMgr8T2zw7Fj6lZk=
X-Received: by 2002:a05:620a:29cf:b0:949:7069:3fa6 with SMTP id af79cd13be357-94f1384b239mr150974785a.75.1797493169069;
        Wed, 16 Dec 2026 23:39:29 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243581b1bdsm38132986d6.25.2026.12.16.23.39.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:39:28 -0800 (PST)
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
Subject: Re: [PATCH 19/28] mm/shmem: don't splice zeros for a hole filled
 by a racing write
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
 Chris Mason <mason@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-19-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-19-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 02:39:27 -0500
Message-Id: <179749316743.2329398.6992676448439197861.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> When shmem_file_splice_read() finds a hole, it splices the zero page up
> to i_size. It runs without i_rwsem; therefore, it re-reads i_size after
> looking up the folio. If the file was truncated concurrently, it will
> not return zeros beyond EOF.
> 
> However, a concurrent write can fill the hole and grow the file after
> the folio lookup. Consequently, we splice zeros up to the new i_size,
> within the hole's page, instead of the data that was just written,
> although these bytes were never zero: they were either beyond EOF or
> contained the new data.
> 
> For example, if a file was grown using ftruncate(), a reader racing
> with a write that crosses the old end of the file can end up with zeros
> instead of the written data.
> 
> Let's fix it by limiting the zeros for a hole to the i_size we read
> before the lookup.
> 
> This has low urgency, as it requires racing with a write that both
> fills a hole and grows the file. No need to CC stable.
> 
> Fixes: bd194b187115 ("shmem: Implement splice-read")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I was really confused reading:

shmem_reread_isize(...) {
   if (folio)
       return i_size_read(inode);
...
}

I was thinking there had to be another race condition here where the
folios get replaced in the middle of an operation.

Found a truly contrived scenario:

   Reader                   truncater
   get_folio(folio_A)
   folio_unlock(folio_A)
                            ftruncate(...) # detach folio_A
			    pwrite(...)    # attach folio_B
   i_size_read(inode)

if folio_A has i_size=1 and folio_B has i_size = 4096, then
we'll read beyond folio_A's i_size and get 0's, when folio_B
would have had data.

The race condition is so stupidly narrow it can only happen
inside VMs - but i did reproducie it w/ a kprobe to simulate
a vmexit.


I think you can get rid of shmem_reread_isize() and just do the i_size
read just before you drop the folio lock and put the min() case in an
else block.

have to do it in both shmem_file_read_iter and shmem_file_splice_read
annoyingly, i don't see a clean way to generalize.  So this probably
replaces both commit 19 and 20.

-- 
Gregory Price (Meta) <gourry@gourry.net>
