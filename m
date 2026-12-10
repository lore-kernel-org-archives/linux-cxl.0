Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884355;
	b=Ad+cwvan6hiF29nypzflLTUObrBCAMDXKX/2Hxfv56yHCNZ1zubvbTCul+WhUebjEzK7
	 q0X3+OGTO34kugH2rbF1ApgYNpGpav+uMuB2pWumU5skygZzMa20+XDRHTu0KyPcXoVzD
	 zXMZpWhO2Pe7DCjdlLRc6ZsSE2nRpenomMXCF9gnjXI+eEweCRJj/VO9ykW+hOP4HM4U0
	 dko4BgKAQhX1GE4jTzucpIgyBhnABeXWoBpl0bqWrdQlhCbXVF/lWHK/Hz3WAPpq9LcUl
	 lt3upnVoaPzl0X5opFTark6ODMJHP6u3p/oOO31qxgqp6ptkmQV/xnPOgJTNa2jBmNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884355;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=kYTs4cBCu/U69wSfFFkvuUdlSNGstUD/wu1jkZomCJg=;
	b=J6lMhAcv49sIFlXWh9JfJgpFjc0sqRjSzj0RYU0/KBs3E36LN4v/gYnz9groRT12WOJy
	 9njfDLQOOSYWj7JMY0EPKtywyryZ+Vw5l3a8bMrpd+zI9kZx6aml27Lw186lrPRz3GCk+
	 ViFaHqk/f/FYF6cqT8+pmKrE1LaFMR0cE4gJfEPTN4ai7Ivn5af7xjkP3bd6DkUKhePbW
	 NMEYIj7qIa36psSFeAba87UBLrIFKpuw+ZS2QvZAOVxJJsdOhKnJ+Dcon2DBdcQphYuoU
	 QFr64x5OBRS0XdTNn1P1oJRXdeVvjy/eNFmhrW/ZolZ7s5fFCviD27VpWw+hIC/5Dhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=l39LoCDV;
	arc=none smtp.remote-ip=115.124.30.101
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3193B606A31A;
	Thu, 10 Dec 2026 06:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3193B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=l39LoCDV
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796884352; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=kYTs4cBCu/U69wSfFFkvuUdlSNGstUD/wu1jkZomCJg=;
	b=l39LoCDV6r32mRkknRv9OSGViNIXURmevctExuFOX1hhWvmjLf+k1J9cW21QfZcSLmLujV2X6ROIK/B6hvspyMLp/kRaiDif3Br/ZcaA6XnQU9OclqBQO/yRi4FdMFC05c4Krz+PCALQxg8jvqzPAMeXSXqfVdxNY6CcWfuCYME=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R881e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=19;SR=0;TI=SMTPD_---0XGvioBD_1796884349;
Received: from 30.246.177.88(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGvioBD_1796884349 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 14:32:30 +0800
Message-ID: <48be372d-3615-4c06-8e27-984305332916@linux.alibaba.com>
Date: Thu, 10 Dec 2026 14:32:29 +0800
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
Subject: Re: [PATCH 2/4] mm/compaction: call set_page_refcounted() after
 preparing the new page
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Andrew Morton <akpm@linux-foundation.org>, Jan Kara <jack@suse.cz>,
 Kiryl Shutsemau <kas@kernel.org>, John Hubbard <jhubbard@nvidia.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
 <20261209-set_page_refcounted-v1-2-9608eebc4f7d@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261209-set_page_refcounted-v1-2-9608eebc4f7d@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/10/26 4:20 AM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> Speculative references, such as GUP-fast through a stale PTE, must not
> succeed on a page that is not fully prepared yet. For this reason,
> we changed the buddy to set the refcount to 1 (unfreeze) after
> prep_compound_page().
> 
> compaction_alloc_noprof() still sets the refcount before
> prep_compound_page(). Consequently, GUP-fast can pin a large folio while
> compaction is still preparing it, which can corrupt the _pincount and
> leak folio references.
> 
> Let's fix it by similarly unfreezing the folio through
> set_page_refcounted() after prep_compound_page().
> 
> This has low urgency, as the race window is tiny. Still CC stable, as it
> is rather unpleasant if hit.
> 
> Fixes: 733aea0b3a7b ("mm/compaction: add support for >0 order folio memory compaction.")
> Cc: stable@vger.kernel.org # v6.14+
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

LGTM.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
