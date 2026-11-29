Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795984177;
	b=JBS4Jn28pHvExih9mpEpA/nI0icPRmWRX99j2MjykEe2fI4sq9s+rsZCMjmbhH6Fidi0
	 OkrN9BMX4YaeaB9aa2TrvB69mZ8cc0l2SZbW4PkW1UJv7+hUB/exzt4uALdwEnyL8xMJw
	 YJQe9oD8RQsSMW6e9ioTkTn+Svi5qPN0o4GI96vx0WZlsjpPZG4s8srwChBvroDiyxpDp
	 sB2hJpIdzr8xGsL03PLGfJNKVdp8Xlni0vkj0RbRdPZ40FicMuCUyJur0YmNvaG9POlB2
	 h8pnBSPn39lEKkkh1x9kABiEJNHoayszRjcQStiC4qnpc0duWTLp/AKmmP35lwtPs3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795984177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TNboyudNu0fBR8wqDvgFEIhig6kvxylklVzDkKClRBA=;
	b=TyRlhin9SUg4HTrOS/cGZEDrTxruW+WaYtT6EprDCTOp+V+GfzpXu2ebWkIfQn6dUyRQ
	 oVwedTBM9SGEgVT3fFWc0nD6UioIvUEMo8VztjORfoQAOaSwyKFeAKdFgGz094WFNUahX
	 mtG5V1W+y8XPgo8LkZ3enyvVnsbOcRFc2VGO37eVQoFYoWKBS6fQEKZGDkJn5a9ttWMsU
	 R2PG39SB0SzicjV6ASrCMcs1Zzi79IG5mKfGgViJ3xFVeNQ7y+3+tC85F+JFycTJvM9Ld
	 CQ/RsXE9m8HPCQPqfrkFdvCLMoDlukJ3FRPHxI9DqOQuG0JfCTC4NEW0s3poelY+XVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z58pQDRb;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A34C606A31C
	for <linux-cxl@vger.kernel.org>; Sun, 29 Nov 2026 20:29:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A34C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z58pQDRb
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a3e706b5dfso6126209f8f.2
        for <linux-cxl@vger.kernel.org>; Sun, 29 Nov 2026 12:29:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795984176; x=1796588976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TNboyudNu0fBR8wqDvgFEIhig6kvxylklVzDkKClRBA=;
        b=Z58pQDRbARREsUCu+3K4zrj9lGqfF4smcbj8+MQTHmq/zBm+ZPM2QhsvS1jeGq/tnf
         J6FPyLlrwJtSkGT4xY4U6XhSxjTDrM2tTkZtC3LpwgPTDwzS5yB6ivyzvFOwk2FD4ijT
         WD4Q8rlw+4lgA49/xHmrI5iKedue4texHT0VowNglixMa5H6nYerH6MqcjeMV2W8tEsq
         wKWMos6+2fEHZU+6S1FfOm9yj0IJBT5I+m5ZoQUxTaMStSGXu2jRLT4UDabLKECV5Z4M
         gAPVQkDjRZBEWY/Z7cdZqa5d+MbNeFExkfI8hgdigho8WUePm9yJuaj88ZheRhUU0xIf
         yN4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795984176; x=1796588976;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TNboyudNu0fBR8wqDvgFEIhig6kvxylklVzDkKClRBA=;
        b=tKQaPtyxBy4OGmPuublqaDPxd6glgb3F7E5wrvjJn4ishDyxR/NdyGOr8QpDcr3joR
         W+cnsSiOhV0mz1bR+4ZbfXc5yf+Pl12eQVgstdaiSswnfFky9/LfWR4xwHHzUdKCnaE3
         uA8Qyvn72aF7WesbIi+EcrSZT01aQqgklsHcJGJdGdy/jmRzYdau4VzVr7uruVjMkzWz
         gXkO48rJ+bgHZ5sVO+H27snmszlhodGr3KAnblri42UbGnif4TTH3WBAKoVqerdrn7xY
         EwxP8iNi/Y/QeDh0lhfS2zRPbuIYJkw/QOAzCuBuW3cqTORi0T4Qe3cqwBUtb7EYAPg5
         xIqQ==
X-Forwarded-Encrypted: i=1; AL+hErHKm94zsDTMR1wAFNpXJE90kGfOFlhbyytoP0nlBBGtrUrYjgmcsMRcLT0ZqbiPolxeHZ2nj38WdvI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+QY+K5w58Fmc3NdYM4My3gUySNj5Wv2DwpAT5QWvRw/3lpXIqH
	VQMcVxAnonjr90l6djCV3/81HvstSRywaA5OK+VdVyIrQpe8+pAWplLN
X-Gm-Gg: AZFdTZeUJ9cDocyVAmV62burbc1j66Rv4IYrRsz/+QAInep3VFF9SoddzUVUdc1lZ87
	McXwPjGBe7v7nWWZpEMuWMIw486DzlV2gqibm6rPLhkzqcuIsy9N1Zfv1KAngsskfBRzGKEUnyn
	02tUF8Z+QHwxAgEUgtQPclipIl34RhbrAqtjOfoHEz+FS0HNyKAN5AubA96to/OXtAtqbqFy3UZ
	a+JXUY09fgQNiuilWVhJf++Q3g7X9LvO2MPel2sDA/7WV4aJF9Rx5vyMgh9L0WOD9QHF25UGQjp
	Q/ofhk1jgCZLGoziowXn3cSKc7Pn3BCLGd6Voa4OCUCbB8SUQcoBfe5w+SrcraQrHJzolv59buY
	Ax+v94tIs1VpcMKrm4szsjrlTXGWShsgUo4DkTmlTXvsRb4uhPYX+ZrSuAnJD2/Zprvm9w94i6B
	Mhchiqt/Jnts4M7q3nJhiKNzOefV77BIEdWvzBKq/flUYdYIh0LUZtvIbyKu1TT6st4I2Gmj7i2
	FXxGZiPBiLW4QiXZkbLkPZerxD/ngt58Wehurxwvk5p58giQhUX9YzkmBUmw9QzQUyBE3sAmkDu
	PVkZkNXOBmgk1Nitr1iszXaj
X-Received: by 2002:a05:6000:481c:b0:4a6:d298:832e with SMTP id ffacd0b85a97d-4abb6d04fbdmr57320250f8f.45.1795984175656;
        Sun, 29 Nov 2026 12:29:35 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b5f6sm56593387f8f.34.2026.11.29.12.29.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:29:34 -0800 (PST)
Message-ID: <834f8d8e-902f-433d-8cae-bc543fb2a457@gmail.com>
Date: Sun, 29 Nov 2026 21:29:29 +0100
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
Subject: Re: [PATCH 13/32] mm/khugepaged: stop MADV_COLLAPSE on a fatal signal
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
 <20261129-fixes_core_3-v1-13-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-13-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> A task that gets a fatal signal during MADV_COLLAPSE keeps collapsing
> the rest of the range. Consequently, the exit of the task can be delayed
> for a while for a large range.
> 
> Let's fix it by checking for a fatal signal before each PMD, simply
> breaking out of the loop. User space will never see the return value,
> so no need to return -EINTR.
> 
> This has low urgency, as it only delays the exit of the task. No need to
> CC stable.
> 
> Fixes: 7d8faaf15545 ("mm/madvise: introduce MADV_COLLAPSE sync hugepage collapse")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
