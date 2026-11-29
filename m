Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795981628;
	b=suqYYD5b6lrmbg9qMRjwQpKkr94fbbnHJvBOjXgrbBdukIAbqKnw1PJZRijXrGMh6Zs6
	 +b+O8kHvk//szQ88EA/PJzbqkhAySUPsjxMuaiAt5VL7myq1LH1cBZTczumWwfoSL8+YR
	 dOMPTMniNp09CGKalMbug4z2tzXdRdmKN4bOUl2vH/OM7r8e1uuWOafdCiPI8j4PnkpQr
	 1hpQGmjovsuDDNklp1qjo36n5wRNVFM1T3j6xTFOFMaCzOLtl3MKqgDXjEFbBN3dKl6p1
	 v0z114OlKJE8AC63IzShVDQRowt+j1TswRwzXWqFlpMzEdzJSV4FRgpeffcZyJsDLUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795981628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=aHsnc2BjhZGn+bM57eTJQD/5QDT5VlnlJgB6tACww90=;
	b=Fu5uYYDYuX5Tb0kNiFzxbaU/W3SAWwiiwhbqjQrOzWCXveafTZPWDLWfd8BX5k7AoaB+
	 RXo/2WiAtwj8i475TViZL/fQKX01wSwJtR6b+uGNZ/+V/kqjr3N+i5tXhf6W5FytWdogp
	 dMTzu0TkB1wPPb5XViezn+EHS23ogkw0T5jdja2LwbSnRz7nlTw88uSH0u9j1bJbYsk4P
	 1NRVHomXqlmbnSAG44H7v2wMGs+KKs5Y/NiYT9d8lcDbHtfCgjh/rNuw778+GsRfaNytZ
	 MjTC2bsdrbWHUAAcpMCCvhbeQjNALhY9ruwkULikmLPeRVF2KV/CBzIQcI+3NDICMug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NCEAj1Iq;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6FF8606A329
	for <linux-cxl@vger.kernel.org>; Sun, 29 Nov 2026 19:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6FF8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NCEAj1Iq
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so92084255e9.2
        for <linux-cxl@vger.kernel.org>; Sun, 29 Nov 2026 11:47:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795981626; x=1796586426; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aHsnc2BjhZGn+bM57eTJQD/5QDT5VlnlJgB6tACww90=;
        b=NCEAj1IqzcJEcDnLAzBTXjfuYI149+2o3MnfNcNwYnIlfjp9F63R3F9okw3AKlFKXN
         ukxAxyo9tqESZHKCGok5pU5U0+2PqhkrTuYwLe7wxLmt+BR+8dL0w+63crRVm9gL/TTW
         vt01JW+HrVXgUPACszhdBOgNCIhqBiJua3wpgodSSDZGuuUONlEdZwFZqIWaeQoaWRXY
         50cRjyQSwGymLLdKBNHREkE13toASJii2SgBaJwuCdYHyBEkVRhW9VgK22pSowHbZzpB
         EZ2t6i8ZRwjZ9uMq95LYRzsJnQWt8UKWOvQlgCCzNql3DE6rkRSd/eoW1+D0RZgZU31C
         nuJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795981626; x=1796586426;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aHsnc2BjhZGn+bM57eTJQD/5QDT5VlnlJgB6tACww90=;
        b=PruYo+3dzvU7yrHwk0fI0LavBgkb3HTmyYJ0xAxziqyYlNLf7YYmPeLbfJzPkrf9dA
         1s1n0soR8qkDZMTQKNpom5PslWY1ZUl5kg66dhgCKzrLxjahvP5nXzKgZE1+UWIJqAX6
         qWYQifb4kq5/essGrjbvtrFy6MP/2g1LBZ3iEAxaBfiCvDrRS3h5LG7yKbPOysDoTNcI
         aA6vJsDSPOJX4w+sCZqhUBV+Lmkhxd4j3L67MegxuRAjgkt8MecxwdsXQkKkBFPAAskS
         KhwPG8yt9VGuj44VOfQ6SVDK3x66FUdMBGJm0z2G3ffBvNN4zQok3vmSvH913s0jTvk2
         CXvA==
X-Forwarded-Encrypted: i=1; AL+hErE6MA/txKXFCgkxU03EgrrTfSKTc7LOKXtTFoFRY+wGeJO4j6bEJ4+h6BatYwKCQRqOi+jv2U1TWmQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wEjVmQSqltNaK07nSBm+eYelz8WjodjtMKUj0Ggtl/rd+aBt5
	bkAeeq3T2Xgt6xdrdKSI6quKL3SaQ6BXmKob4W970GapY9HzHezW1/rK
X-Gm-Gg: AZFdTZf0dzVDzgc3fNKmI2OfhkmMxczFcXX7/PvbQoPTaq7YmEzOCm5sTTBD4JlNdMP
	2v4i/yBZGVoq41XOLgeNVCzz/w1HQccZbz9Ycuk2m/W9A1KNoTiWNSibDD2a6oIsRki4P63R60E
	44YrGz8GuCI+0m9RYrSkG4Rt10BQaa1wSxjCpH7tMPW3UV3H9VGULfzNFUZxLB1UAk+7+P6FKIy
	4X7DhGGxKX7/1zA4PrherzTwOABYi5Iwd9UGFlihJ1jg2BlIIejulRXMhD9NJfAQ1pDn5s6a9Ig
	2afwCP8Sbl3IG+nWMWtzAOwaX5mQZGX/Rsl5/BKM/+6gEE0wtSjvHJG5vCMkKfqc0OnY7TEI3L2
	OUD4CnlatHxoBCZ5zaIcSODTeV4jYHxFPGWBY/bgqcXlMVaBVjrR4CaCSJ6g+x95jp6yAn4TPja
	8ebNRO48lJefJwyXwCtPvIfY670c157vC1OmdPYN9HDF7vJiWFgeUK0TMOZz5D0e8/HgMIggfdq
	YtubBJQ/8ZNU6r3vebVgr8BKe9usawDzpxnps8tBCwwOWND5OI13kDHIG0Qt1TJ3Ojn4UGxdjBi
	yu8zMGem66aBn9Sr+qAAF7E9
X-Received: by 2002:a05:600c:34d0:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bb889428eamr632363045e9.34.1795981626001;
        Sun, 29 Nov 2026 11:47:06 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm938688665e9.12.2026.11.29.11.47.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 11:47:05 -0800 (PST)
Message-ID: <5172b365-1e9f-45ee-a091-c5692c80b940@gmail.com>
Date: Sun, 29 Nov 2026 20:47:01 +0100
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
Subject: Re: [PATCH 03/32] mm/shmem: reject userfaultfd fills during hole
 punch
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
 <20261129-fixes_core_3-v1-3-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-3-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> While punching a shmem/tmpfs hole, regular page faults in the range wait
> for the hole punch to finish, but UFFDIO_COPY, UFFDIO_ZEROPAGE and
> UFFDIO_CONTINUE keep mapping pages into it. The hole punch must then
> repeatedly walk the file's VMAs to unmap these pages, while holding
> i_rwsem.
> 
> Consequently, punching a hole can become very slow if userfaultfd keeps
> filling the range, blocking other writers. Any user that can read the
> file can trigger that through a MAP_PRIVATE mapping and UFFDIO_CONTINUE.
> 
> Let's fix it by making UFFDIO_COPY, UFFDIO_ZEROPAGE and UFFDIO_CONTINUE
> return -EAGAIN when faults in the range are blocked, so user space can
> retry, instead of waiting in the uffd code.
> 

the -EAGAIN approach looks good to me.

[snip]

> +/* Disallow placing folios while hole-punch or a pin scan is in progress. */
> +static bool __shmem_faults_blocked(struct inode *inode, pgoff_t pgoff)

to me this reads weird. I would drop the pin scan part, since only the
hole punch sets ->waitq.

otherwise LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
