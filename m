Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497192;
	b=Gtdp1CLkqioSOTzUMgjSxgmx8LYO5IGiItb+dTUbtf5UI0/34YOXKzgWKWwTRkYxtnxy
	 mz3rj/OCBwEF6A30y0Vp79ynx3Jn6t42x60c4XzWjmBmP3AHSgonJrc8xprDTTCMm2nS/
	 g8MGY5VVLiYh77pOQUqIAyGoG94I3MQ28f1py1u79+wOkzcQ92hUajWw+Relq/TVaOpng
	 fLPrPO/T/c+oCuyHmQP4A91hQMI3uq++iXcWpFkFfNG7RtKGCmapdK0qMfNUajgVkjR+k
	 cG2kM29ybykbZusI7SoJCgBDptEvOkyiVKL8UHlM84UEH+37+aWUIEHeFR3RtWurEtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=YLhgqHa6CZtl6HEi40OTHdN5NFt16czUoXkd5+y35sA=;
	b=lA9BJd7n9IbGVe/Fje5vbPQ1Fzp5uabTe66pPh3B19fNCu28HcXVT2ViuimMGfDcCwl4
	 mHqbMegLHEgFJ/fivhshG5OFBZHDaBnKF84Wofbw4Ej6ixM4A2E5NPml+5IUM9B6FkZAK
	 IVfcOh1dJ1e+LpgHBDSdUxQuwJQBxQUeffOo1enEX9zwTKe5ruHGZPfa6XWuIpPZ4NTwd
	 6wdHVU4vM6xahS1RsgGI6Ol72YYfIkyMBoh9K0mo4DbwkMwt7ObOCN8fuJ9bV7eURi1Qc
	 fqg35Wt9XvxtfJqbSp+3a8ofU1UYtmFbywQTyhDUxbVbwsCUi0c7WJlY/T0OFlLyHeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=FjdX9lwc;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 775CE606A68F
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 08:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 775CE606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=FjdX9lwc
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55ece5e9717so6867781cf.1
        for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 00:46:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797497188; x=1798101988; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YLhgqHa6CZtl6HEi40OTHdN5NFt16czUoXkd5+y35sA=;
        b=FjdX9lwccTxk87Tir3EHpwXgk2G/LAg0DU3h2oNwR4Jd69SGw5lx2SMf8CvlCZktQj
         eKumvg1Xied19jtwompqwmP92AdUxQ3F9cZujVSV95/+NX4C44jW4ukG+AOm6cgByGVt
         LUVI4mH8qfTfoxWhQZ3haxkHDwxQ6mg1LLhspgtmDHkc3w3c2UTWM4YuQvKtG0EyyAbl
         4hLUukEOUXEvmzozycUVVhdozxgqvRfHBxtBA1s49MYC+yvPHytmwXbEeDxgU0vhMv6q
         RMl/ZsZFXv2v11xrzNuX7OSMPFm0VjR/7rM53Ikw+GVcJ08Szwj+xenO+Ll4rv0pJ1IN
         VloQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497188; x=1798101988;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YLhgqHa6CZtl6HEi40OTHdN5NFt16czUoXkd5+y35sA=;
        b=f5EvWpReQRdWRLQRtxcDmiIktZxM9I2qR4vDj1cil6P8TmAfpY47nJw1+Nt7ZGTO4Q
         1BwQQ/logoNPGDkNj47gC9MiZtqR9bV6XG+WDeTCoAIxKNsECKGpHLKgcvgDebFO1svu
         adqzlJ5eS3c/nMCyKTzbhCPefqy6H33IBV8vFDpmZhkiiBjshyl0zIQ4+ZQVGPLfWQx/
         wMHK4G/KMutXb6xl/jomNm11n5MabA3gIGtbrp0DTzhu9778QUVpgSuHNq3lpjSYNaOg
         6S5ecEBiLzT3hqmGkQsUS5ghm36+SoajJV22kmfpDdsp8MEUHyLjLA8R2WNDcNo0XOrj
         BLUg==
X-Forwarded-Encrypted: i=1; AL+hErFgaz9WllpNcNiv4VyMaR3YLmHNJViuL30djMZ45yb4AK5CckC+C3aM1WTlT0sCxqpH8hbFowuRpgQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEu5O/68AOrftLOtoduU6unhVOD3mdjnsH/MbS8HR7WIb17q//I
	6G7K99O57N5KdiffXhS8lkF70xw+2vgMDwHYzsnNIJG5dqRBuhIYAJOfXGZRmPDlqDY=
X-Gm-Gg: AZFdTZfKHROH8ejsAHu1sP55Vb3Pb9ef8XFHWp/26s5p3tT4mT9ELGk0Edxpx/O11DI
	vlFDZw9mNsBzFwFyevFXvlwGTkqyJz4PkXmU4X8YjULTgKM6+bFsMDo/GJ4bDbkr85MWGNTN1Ws
	nmwm0k4InhwMYx1+/ybE2U1nlfm7rLvgSEKwC1VKcyG/31/97tcCV+d0GyGMOOvU/g8dUBGE/I+
	6tIuWDcIadfi9cQxRKY9Xg2Hha9MRQQJmT27ZyELAhPH0EFWYMjvHBHGfiK95yrF15xEX7O363Y
	cV4mBMBqe4vLp8Jd8qeoqvYApsuWB8cf+uEZBLfC9y758UgrBQoe+eetWDrv25Z61VHzPKM52gs
	LfadGG4+p8SKvJapUhVxm398Wl7Rtb2xwIdN2jCazGTCMRiTJID6Ym4MQnzHQtU83nVDrgZsMZL
	CHKcAAx11CJWv4h6fcS5dy6r/3GAwdM8/BxORjODMdnBlaaOQZPj9DwTbK8BGyYs4fOHZ69qgx4
	X+kiGmXBzkxhNpKx40TKrGcwxIn3UvmvNuzZ1bBr2ckwLSTgJCC71ugvj8sj4TwqGTfz9mRtw9K
	3sWr1F17QSAxsLMXX8bpJncFSifSrx8aPj5kh5LhMhjF9Tcj+X2JSjQK2eg/STaIUIZyoMNxEN+
	ZCfxPM0P+vKde2MQSjrH+jljwLXQ=
X-Received: by 2002:ac8:5dc7:0:b0:560:48fb:8c8 with SMTP id d75a77b69052e-5605084a67cmr12977431cf.1.1797497188256;
        Thu, 17 Dec 2026 00:46:28 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e08703asm39810261cf.5.2026.12.17.00.46.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:46:27 -0800 (PST)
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
Subject: Re: [PATCH 25/28] mm/pagewalk: only walk PTE tables we observed
 without a VMA
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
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
 Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <179748815160.2329398.14679420506482638529.b4-reply@b4>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-25-294d43c772ab@kernel.org>
 <179748815160.2329398.14679420506482638529.b4-reply@b4>
Date: Thu, 17 Dec 2026 03:46:26 -0500
Message-Id: <179749718675.2329398.13515338342003952986.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-17 01:15 -0500, Gregory Price (Meta) wrote:
> On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> > Without a VMA, walk_pmd_range() reads the PMD multiple times to check
> > whether it points to a page table, and walk_pte_range() then reads it
> > again to walk that page table.
> > 
> > However, ptdump only excludes page table freeing, not vmalloc clearing a
> > huge PMD and installing a new one. So the PMD can turn from none into a
> > huge mapping in between, and we walk the huge mapping, such as an
> > ioremap'ed PCI BAR, as a PTE table.
> > 
> > Let's fix it by reading the PMD only once when walking kernel page
> > tables, and retrying if it does not point to a page table, like
> > pte_offset_map() does.
> > 
> > This has low urgency, as it requires ptdump racing with vunmap and vmap
> > of huge mappings. No need to CC stable.
> > 
> > Fixes: 488ae6a2b933 ("mm: pagewalk: allow walking without vma")
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> 

with some nudging, got this one tested as well.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
