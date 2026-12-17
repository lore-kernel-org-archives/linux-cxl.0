Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489673;
	b=zowailveWYKBgIxuDyhwzj0l5KVgVIINPCVzKaca3o0qKXvsV3xUUfrzu1K/cxLwZz8/
	 2OQP2lg90lywM+RLHjMSEv/FAeVxVEBGp/J6LIzsUW54E8vOEvEw1peDe45ShusXuHEye
	 ipIVJN7cc3AjGeJyE1KLChqdV6u51ILFKuw07piP7jmvle5nquzRuk4su4HFxTkd+5prl
	 ssrkEBR6MLa1v1LgiI2Yd4ofF7fFG38CKoFJZilQAG7azPMvDecK2ZP9aZs3ySLwrCn1I
	 7T1l+OydmK2774yQ9u/PCVI93PtNh/pz6c5RZN3N+tW7cvIzRv2Zg+Iz0eLCPdoKxew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=EgGoOwQcjqS+jWSSOYIqz3wbsEJv2Uu89x/agHcNJJw=;
	b=DM438UnSyeC+QpGTFMsuFE7ou8fkkrO4WKW2tDUhDK2psn1ndrCWUrnMxWKwxgwzeoup
	 q3N7QSQv+8+fCfprtOJfqrK8X23Sf+gM6NA+PByhU/3nHnz/ILhWTkrhMPTk5y5rgcKZE
	 /7Y5fpYmoGWlx2KPxGHxsfwgV0ox0A0lCqGlaZnMU2Ui4hFCRNHhAZQXyrBt9mjCV37gC
	 NAT5lhHr3nZ71Dqoxy4b54tijyys6aWz0TEGw9c0r724kisRIQYVHVFuAY2ckKW7ADi0a
	 VkjdpB3wa9nyfeBScN3wplu0EHtQfAFJcKpsVyIeNl0QLCunhVZAGT1vFvlvzWd9yAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=gcpifb66;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA7B606A320
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 06:41:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DA7B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=gcpifb66
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55f19d45cf4so5730731cf.0
        for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 22:41:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797489671; x=1798094471; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EgGoOwQcjqS+jWSSOYIqz3wbsEJv2Uu89x/agHcNJJw=;
        b=gcpifb66KvrD4RiyXRZwTanuxH08+hwadbo6G//0/wIsihRJ1mRj8ylPoQ66ceyoKL
         uWwyS72ubfcvYAwavOp0TppqnJ3O/9a5nCGiBu1NWfgsHuIYkxFnF3HTC3AqFQ1qtZbW
         HgZxQ/vZwcMZYVXUC6Fbq4vKLbEl0IqYX9AuQLAIiEhL8i2C9JNs4XEVY4bZV2t8BzRH
         GQe4QmGMgd1oecP0yZ1mGjwCYXuMM6NJhrLnhfyLF+Rzhpbmr3WH823ntRvFL0LDXMjn
         wTm9vSfoGsB74mppyfEXLiCMnCAeYbfPJi1NNkdKEzPDfpLhiY3f+uuQqxy7i8Y5iYDR
         TcBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489671; x=1798094471;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EgGoOwQcjqS+jWSSOYIqz3wbsEJv2Uu89x/agHcNJJw=;
        b=fIFrn3vmkwLkwOJ9SIuWG0XXNHdWyPOtlBHf1jbYmC3Ih8gfMdL1wVxGCb65nhgR+W
         Rcl2Wbsjll4T88aofIZjj2rWTDod7vJxNHKZiWYguqlgRTdp9KDMM0whryhC5HTXTop8
         YYY5uTHMknCa2zfNJRrs1Av+D2EcHRDEWvuWaV9wI5SwXt2l78o84uARPm6OJFflQNta
         po3Pu5KXx6gGE1TJ7Aze6ACIDQvedD50NKv/zhUXYzdOmYD7wBqlg33d6IsrS4J4OcyL
         Pz/DGqKM/vGFpyT+1wuiweMDayNk7ff8/e3WlbUECZasNOl/nXWSosjwZyByeqQSssTp
         xBlw==
X-Forwarded-Encrypted: i=1; AL+hErEOIRfhWyFWM6y6K5dyWiSUz5DKZIaPdYfJPEsDJZmJ8MHt5FJUVjqvBe7k+KRaQ5HyCkXmdl5NDSg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTrlSYOLQG0RMN3aSRQu1v0KiH1V5XH6iD0dA1vtIZX9gSk5Ir
	mvXSIRVW0n2/Somk44hMcL6732dco49CNnSTSUunxZzO5WLb4HjK9vxxYnzRMNB5cnw=
X-Gm-Gg: AZFdTZcQZgZgeAuxDqJcupYG7iVS/GR4KBp2vJPJ6Y8jibuAah2lTH+3bBjTeaDkANE
	csytYLZ0P7qlaCou39p/Ul6b/6TqgKIvKc+Zc9TFUSCmNj9Y7c0q2RtDc5KEelxR7WiP/2+gqYj
	8O0/EPyKV5X/ajYH80w4L9h/tTudFgM8dRbXHdeVSEzK4yujSdi7CVT+hmeR7H3uDX0TEA1w+UC
	G1yBwCpxubhiyKhLlJ7B5g/MjAvFUepWmJVyrdrULZUC7NZaIcXtDS1KIcUf6ztS+xyNtZudJpK
	bZkTV9sCHUvLf0VbLk5fCgkEsjdcjIsuO5/sCJvN5vjT2bDvhoMBj8ELnSi2Rt4tH/JJqumDB0B
	t75ALk9hptp/W97KZML2BCTMxRM/ucVrK5T+CctqXck2cV9jnBZh2vKyLRxnPTBaR8H0G08QMf9
	pCvlEloZVbZ7j2zrj6TxQJcpBILlTqnCzy2ew3o5LZOflaF8Kk2x3ZoAIlJuOc0zaOPcnOwTO7K
	4+QU10Ql6DdQ6ChKrn/DiE0Jm/QgJiygp/fLIIyUlBopII7i1Jq/YQUwbgY7z1k5YHegLqqAkOh
	AMM9k9Y7QtLOsCE61ioi59h6YziNe0Nh662mZNdE1xe4pj4WxVURrBMzNVZEba+Iv0A6EgaBsuK
	bkiVyx+TnyrJYYyIfFsZaq0RW7tY=
X-Received: by 2002:a05:622b:307:b0:560:44f0:a902 with SMTP id d75a77b69052e-56050ad2684mr8927321cf.60.1797489671500;
        Wed, 16 Dec 2026 22:41:11 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b1e4dsm37479981cf.19.2026.12.16.22.41.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:41:11 -0800 (PST)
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
Subject: Re: [PATCH 26/28] mm/mempolicy: make mmap_lock waits for write
 killable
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
In-Reply-To: <20261216-fixes_core_4-v1-26-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-26-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 01:41:09 -0500
Message-Id: <179748966985.2329398.7316982823145222031.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> The OOM reaper reaps the mm of an OOM victim after grabbing the mmap_lock
> for read using mmap_read_trylock(). With a writer waiting for the
> mmap_lock, mmap_read_trylock() fails.
> 
> However, mbind() and set_mempolicy_home_node() wait for the mmap_lock
> for write using mmap_write_lock(), so killing the OOM victim does not
> stop such a wait. Consequently, if an OOM victim waits there while
> another thread holds the mmap_lock for read, the OOM reaper fails to
> grab the mmap_lock, and eventually gives up without reaping the mm.
> 
> Let's fix it by using mmap_write_lock_killable() instead, like most other
> syscalls already do.
> 
> This has low urgency, as it requires an OOM victim waiting in these
> syscalls while another thread holds the mmap_lock for read. No need to
> CC stable.
> 
> Fixes: aac453635549 ("mm, oom: introduce oom reaper")
> Fixes: c6018b4b2549 ("mm/mempolicy: add set_mempolicy_home_node syscall")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

was trying to figure out whether we could make this exit even more
cleanly because do_mbind() is already kind of a mess, but i think this
will do for now.  Not a big fan of `if (!err)` but it's good enough.

fwiw i was able to reproduce this pretty cleanly with
set_mempolicy_home_node and SIGKILL, but it's very narrow so yeah no
point in stable here.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Acked-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
