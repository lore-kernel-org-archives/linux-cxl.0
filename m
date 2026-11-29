Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795985911;
	b=dc0GsKUFSh5tRTMiJuHKLsb4mf3h7QfsFnVNZ/yWq+n/nqvoPJI3MzWuy5rLfdxcUyLB
	 0Lk7+OZlaF+wBVKXff7ioO4Ji43C9h14qv0iO/RTLxyWZoGX9zSUppbZow4vdHkjnX0hO
	 5jP7kvZW2gv1CFKb+7OM2ZMVtc4fVKEu1IF87PxvSzLoL/MvGtFfEwr+I/8aQx69AnqIt
	 0SJBm1+gJv2QpGAZQRtlLGz+8hm8E64VRgPlD2vqHyWg0IU67HaoXJNW1ISvFxuyha1uR
	 2vhlzfMlNd2qlMBodz0S3vSzMicRmQBXRf0Cqok+7u8DQFRteThT6dJKpXSFA97qsUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795985911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EtOP1vdwfxryVb/tJEfCPKft4mqde4nAMMOSFL6/wvw=;
	b=jWTLhW+kw6wP10rS8ulHl13/CznuXBkeUTdJu5GlJOl2VVbVL94eazAChSsj65IsfRSa
	 yyq6PPvZ1YY5li+ExWjPtcwbXKZKMXBFzUuMaIzSRlzLXzhNensfU4TOUI1q1WpGvednZ
	 YNG44qVD7KqB1Elm7VzdepONPjM4WJS+Q7c2Q9nBYFHO/GIRCNt8a+1xg8kypHpWs4sVj
	 u9hOMArpgkGqsRwnTqfoT2iNPDpdzY1Zdtqgk2+tplzhsEZZ3LejWdzl8j+tnfh6BgKRG
	 peOYiA3XTHAGIIqyJtZg6IUKv7TcxCts/54lo6RCiR4q5qPOw8eQFQJiex0jpeWfIhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mmJ+4CZF;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E30D606A329
	for <linux-cxl@vger.kernel.org>; Sun, 29 Nov 2026 20:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E30D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mmJ+4CZF
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a32576da88so5612093f8f.3
        for <linux-cxl@vger.kernel.org>; Sun, 29 Nov 2026 12:58:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795985910; x=1796590710; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EtOP1vdwfxryVb/tJEfCPKft4mqde4nAMMOSFL6/wvw=;
        b=mmJ+4CZF1p28FSjbt6fClUvWUjjPMLgt9HmLl6sHfpnrdx13GYHJ0Nx8d/dGUFMZ3m
         TzZJH6V/5oIAnnwXh0RI0/RUEv3KqokdZJuyHfoPAaQsGtAfaW8zCQQUuri9fcVG4hDF
         La1GfkTCJM9srP6Vb2thmjNwi8Oh0PdpCHXHJL907y3l6nquLdFkZYCORVyXxIBXVd0B
         k6Ej+7qmd3zuesI/fcxU/EEeSkRNxm4/nE3yyxhuq8Zxv++breQZ+Nf9gMYuaenk6TDV
         9X6Wu65RyXENrKpHqmx6ytmuO4MprJnrtXYRGrlA0jkHUjEFrp3iwR4ceY9ikrubI+0C
         9CGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795985910; x=1796590710;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EtOP1vdwfxryVb/tJEfCPKft4mqde4nAMMOSFL6/wvw=;
        b=kmNg/sbyd/AHarqJjPy6rzJiOJrrsVsYqdJJK6dATsefyHN726J4pgSf6d0BmS3c4Q
         zH5HSAvU/cpW+DTd1N2Nkw0/VrGHeCLqsopNZ1xHqy0BQ6t9ovRL1ZX0+9gBC/Snv7hI
         /GXoeVfxHtAcanira6oc2bICCkKdDsyVvyRfklgn9yr1mLfMH3dIeSgVnH/B/cd0rxcp
         MPq8IzS1nenOZpkF3t/E+YKa31YWmf7hxv3A2g8lO68/aSIuOnAj8JK2xsjnMFkSazQk
         eATZFASkg3YwOKuUqe0rwSp29FTNLFhr7XdyPi+3xdFrTFKNm9k1SZgN0kNQU5uNZIRi
         nU0w==
X-Forwarded-Encrypted: i=1; AL+hErHs3XX19Nk0CYN77zb1+KqxdqKwrCdtZJf43yQnEik4PnLM8lLNdepYvgNd9DPD6IY6eOu/GmewzME=@vger.kernel.org
X-Gm-Message-State: APuU4Z8v6NW2Obak583GGsj4ZQJY+ODkVfw3IkISHwOW/lsZZf59yvUk
	3yOoxcaTuFXYGI3oQPzACl9tS2s9Klml50CgNhQwUb7CX6O5ZzLNsqMi
X-Gm-Gg: AZFdTZexUisDbuE9MsYaD2V7DIOsXc9HZ/sgY6QIiyxfesk1ZvSH5/dxtDzthVMqwt4
	m+W3Qu4YEpsAZ9JQ6pUfc1/YDuAfafmFwuECQLE8vVv1+KN7Fn0SyynY5H2G3josWisdzppoQOn
	1bhjowJaAkMukDwV/EWZ078PWtvYSSAN5RcmqE5FxW6xuv2BpzGFS12xyKCh9G1YySYmI13w2Jt
	TCfpztQzqtRbJ+8JNqAuXo7oE4qoiLsyFrRWrJdgeNQ2MkUfjcHPmaffWeCAzfWwctK33HuT1FO
	qssQkpymksJnyPvnewkl4rQbKcYebM1RnDjokzeiS7J1LyNFS5mJyyl8owZDz59Oqj7/qeNvSMK
	M7i3FkuM6Z3qr53SdO74m5n12JuOy6rMPd4VjHciQIfMgau/B2qcyfOgm8psKreY54KxOnf8Fwy
	VZzau3WZr6orFvzp6P92qXUaqC19QtcT3yf+nI2+JQ2ulsyRJ4pGnleDe5KgIP1hNzDZKOR3BRp
	3f0tJzQAwzi4PQ6WpTYuCT2uZAwaxcNcjSAycy6P0rZfIpZdlxV8tCzZ2y3oyMMbT48JpPIeOpp
	ujDxjNpDVcCQtCLkwAsQ3pl8
X-Received: by 2002:a5d:5f52:0:b0:4b7:adf9:409f with SMTP id ffacd0b85a97d-4b9384f26cemr29868229f8f.49.1795985909477;
        Sun, 29 Nov 2026 12:58:29 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989e3sm61751180f8f.52.2026.11.29.12.58.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:58:28 -0800 (PST)
Message-ID: <3593414a-266e-452d-9725-f7699f6976e3@gmail.com>
Date: Sun, 29 Nov 2026 21:58:25 +0100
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
Subject: Re: [PATCH 18/32] mm: consistently check MMF_UNSTABLE when populating
 in CoW mappings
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
 Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-18-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-18-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> The OOM reaper and process_mrelease() zap private mappings of a target
> MM, including CoW'ed anonymous folios. Re-populating these page table
> entries is bad: it will look like a memory corruption to anybody still
> accessing the MM. For example, a read fault could map a pagecache folio
> where the process previously mapped a CoW'ed anon folio.
> 
> We must consistently disallow populating page table entries in CoW
> mappings if MMF_UNSTABLE is set, and we must check under the page table
> lock.
> 
> We are still missing checks when populating empty page table entries
> in CoW mappings in:
> - filemap_map_pages() (fault-around)
> - do_set_pmd() (fault-around, MADV_COLLAPSE)
> - the vmf_insert_*() helpers (fs DAX, drivers)
> - UFFDIO_COPY, UFFDIO_ZEROPAGE, UFFDIO_CONTINUE and UFFDIO_MOVE
> 
> Let's fix it by adding these checks. To avoid duplicating code, add
> vma_may_populate_pgtable() and document it properly. Also extend the
> documentation of check_stable_address_space().
> 
> Also fix the check in finish_fault(), which must really happen under the
> page table lock to handle races with the OOM reaping correctly.
> 
> After reaping, populating page table entries in CoW mappings now
> consistently fails (e.g., with SIGBUS or -EFAULT).
> 
> At some point we should probably consistently just use
> vma_may_populate_pgtable() when populating; also, we can think about
> checking for the existence of an anon_vma instead of checking for CoW
> mappings. We should also make __oom_reap_task_mm() check for
> vma_is_cow_mapping() instead.
> 
> This has low urgency, as the target MM is about to go away anyway. No
> need to CC stable.
> 
> Fixes: aac453635549 ("mm, oom: introduce oom reaper")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
