Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796190741;
	b=lonl3ls0WWGmuYdLmdnLyo90o10AupC+avAhX+nz0riUpWrvREE9w6GyW/U6MKjB2Tj7
	 AZPX0r3Lps+Br/I01rNvs4Gw97ttTeQM0qVg4gfCW4YfhW82QydGoH3XPhFSA1WQWwk+A
	 MNPscPBftPKluw5UcZLtnyfd/jiJi7OBGp/mgrterH+//UOPwzm8Cr5i3DYOJfy56AB2O
	 LBY1JnfCCZ3GrRtwdU8GCI4484xAFpIhLIw7jfB4k0Nm2Mn35ZKhSh3tIugNd5Bhquc4n
	 JR7+fmCoJJV0KlN9tnVUdbjHbX+oDC8icFQBVGx0i/7FmPgiVMCx90uhSJBDe+OJFkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796190741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=D/3iPfUBJ9Rx0Z7IQs5t98wpsQCkB0muBdCTGnjJDZE=;
	b=4ro8S/v91LA4a0QVeMdPxbNe67bEGOysAyWlWKwL66Bx27v5wGhu/FXJ5X1+Zpw1eRb6
	 5amYRMZzqt8o373gL/pzqEbiuTRsVRuBn1ogqQKbeL9lx4qo5Ql9ekwCIQ82e+4hWbZmo
	 bsoGmGsxSvbCcBzsUso1V5Sv1l9xgouL94OCa0tUcE1qc6ZbVr6qGssMfpfw+lwbKxNtz
	 5Yml+k1ny+Zf/N8ItuM50f1I4bMAOvDYkQxETB7+p6kzxVHf7qhVOaBChF2UX3rqBo83A
	 P46HZ3mQipzBHnzObw1c8kEb0k1gidI1dz0BsU1T2256MpTBPs1bghJ1lGs+nMAPwCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=QIxwpamE;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D466606A327
	for <linux-cxl@vger.kernel.org>; Wed,  2 Dec 2026 05:52:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D466606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=QIxwpamE
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-53664b4860bso135759321cf.1
        for <linux-cxl@vger.kernel.org>; Tue, 01 Dec 2026 21:52:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796190740; x=1796795540; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=D/3iPfUBJ9Rx0Z7IQs5t98wpsQCkB0muBdCTGnjJDZE=;
        b=QIxwpamEG+bNwwVloOK76WgjrCqkpEDrej+q8tzEqexr9aYt/VzDhlsU4lx8FeGPma
         rVoZGRBpW7ocB63x0atoGGAuLhz8//pc+HhtXJAjXiklueKh6mMq9KtM4Tvac0J/vwOj
         VjFtB2fc2HqVw36B2yLR+/0ostw9/j8+aWjTLOTEFkQOHzVSM0H0+G6wfsF75KSyb/aH
         EUm5vGTJjMPRXTsJyocpDE68OhXINZUQkg5Sd7d/HRSh5jjxR+h3S9lrPfLdtBdjGQG/
         5T2CVxqn9RA/HjB+k+9v2INquFwrU0IsEJNFfRUnPVweqj79VaAkaFAAX3gqm6/rrvFq
         gsMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796190740; x=1796795540;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D/3iPfUBJ9Rx0Z7IQs5t98wpsQCkB0muBdCTGnjJDZE=;
        b=F4U7sYDqAwdKapDVpQSuwxCN5dwoBp5a6rTQbTy1bAN52+5JuSIzswNK8ne5zBaFnk
         3tIQmfhwkB7AkL+0Tb9JoNsQLLY9bCqWHquUks4QKfeCKao4ck5E6EWM7pRMCJU1pZ8d
         Jk8xD95Uu3MIHAB7ThM/zOsFgd8e/qjj78ipmVPvkHkTmq4XnlDvkFtg4HDt8Dv/lz1R
         k1Gkm7oBgl3zzJGH3mKlHjRoAmcCRHdMpaZ8B+p7XyvmZAlXcBkMDbNxfZ/BHVnd+CCr
         hylKdcYUi1p6X61FUiYyLHGkZi7CbW1mT54V+ZA05vRxGx7J2yx9fZpOpFKS4jfbSzdC
         AdKQ==
X-Forwarded-Encrypted: i=1; AL+hErEaXkAwyNUsFe9m/fNjlx8UAjc/bZOZP60JmtkjRx9v0vU1wF+dIsFcYVw6pD8N8KNc9wmI25u3ETw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MaHfwoB0Bdh2WygeosB3o0VTiOOi3NJDCZnUxHVjEqRrSCg+9
	ill8SNXvQBAVWMtk6D3tHGJJGnmegL6XJnWHUAfZUfefkM29RnwBC5XywC5pvQtTWCs=
X-Gm-Gg: AZFdTZe6WxkEBdUS5DmsR1uUe4fvWSAixiYOZIQyTC5F7t5hK9aYT0iEzzyj6PdH+YU
	VnSPs2K5MTKFnP7vqN4WurJ3WQLvQe3rnqNaddC0jDo6/QVe0aLgAfvP9ltiwQebgBG1dQZcrzN
	NAoPUpvsub/BdrEJ8jPbFSKwlVNmX8j6QEyyPs/1/ZPwVqXJCQlx/GtKzsMrRZB+sg1CSfCNa1M
	0Z+8p42IkuxFIdPAnSVC9Lp0k7ZTtQkqjR4KVF4fJRFl0clA+FeSAAiWkYB4CWVd5Qu1C6OVYUi
	EvIi4NWp0H1Xd1wwI4XghasKUoyUS7lBnGFCc0v5v9wQOXmF++BTEfJ0ZHXBHwNMn9VQig0ShaC
	/djNaCurrk4muQeWOFMqzLjfrvxD7DkHitXDgLaBb05rPdgLQ3lx+21KP8eaoEx7HBMN4ts1jrX
	Tc3UOLuedpN3fUzKWKlpd6HXK6/NvNS2ym+DvT/49y7ckYrrnmGvvCO8NPTJ34IxylClW4w8B2L
	j5gxYMq1dZxzHzyAdxCMuxmobj33joXjRSUSi5evXocyFGmV5JCP/W+7LPeicEScqxMzFT9NKgq
	zom6L0sACwfbe4pQoR88qVnoW4cOSE/hExmB7OgespITO1DTnS46T+kljYSMHeUEBpfYNk+ABva
	fQZBaJUk=
X-Received: by 2002:a05:622a:22a9:b0:55d:2b01:4047 with SMTP id d75a77b69052e-55d76aa9838mr760721041cf.59.1796190740296;
        Tue, 01 Dec 2026 21:52:20 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7889ea4csm327952981cf.26.2026.12.01.21.52.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:52:19 -0800 (PST)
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
Subject: Re: [PATCH 19/32] mm/gup: check for fatal signals in
 memfd_pin_folios()
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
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
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-19-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-19-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 00:52:17 -0500
Message-Id: <179619073763.1767256.8999634988260104802.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> memfd_pin_folios() retries on -EAGAIN until it can isolate all folios
> that are not longterm pinnable, which can take an unbounded time.
> 
> Consequently, as it never checks for fatal signals, UDMABUF_CREATE, for
> example, cannot be killed while it holds the inode lock of the memfd,
> blocking a fallocate() of the file.
> 
> Let's fix it by checking for fatal signals before each attempt, like
> __get_user_pages() does for __gup_longterm_locked().
> 
> This has medium urgency, as permanently failing isolation, as recently
> seen with hugetlb, makes the task hang forever.
> 
> Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning memfd folios")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

