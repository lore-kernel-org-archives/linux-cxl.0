Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495604;
	b=b3jWI5iqUBPbObS+T8ALPbCtik9Gp2dU5ILZX0bsZ7BDYucxTGjZakckBERqe7TliO36
	 NIR51NOlBdTVjh7Sm+Zfv7i3kJTElZLYgQXW0Sdc96USuC9V7Wd4o25vyfgLYRDa5nh+W
	 oTNXCU6XnpRgzfPxtI4BzSt3r07Z4eShUY+1OX2MQY12IroO2YN026c81bRNB0u379w6/
	 dex4fnwLOHpm26dZ+iL2yRTnnc+CqvNdO0Ub9W0D1ZYrKDE34PTX9aJwpJCx1VQnXdubA
	 6RFkAD47RPVr1JQTzhuuPzsnkZ6B0rk2KXpm4G+kctDZXb0hnFi+DlZXfANR9uNFYcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=u45Qdq03RX6fHt1Sa7+v5Tgeg/xiDJWf2JxP6QSewtE=;
	b=e82h0Gk2fJfOG/yoX/0FdCaI/25eNiRkF4H19eU/BdH0Bugo2uIAsAcdAYRpaV9MFLnN
	 bjxUMXlcQ7v7kDtKo3gJ3hgbx2FRl/7Pn0xqXLIyJmCT/6npk1qbt+Ytcx1UGe0Tjw4qf
	 +XU0QHChfYqXqbZjGfNzQb8cwRZmfyLVOxjy8huwOT+zzk3TncxBp8+fV+pciwrA4/qSy
	 EE2CLXR6OO/Q9Z/o9Kw7TiZw1VjzvGM9r7MjQaX89W7/m7CfobSt1GB4e0vu3v2+cv0qd
	 NX2N+b1susaMpUxrrQ/jln+cDML2zVihoAvsEeuugMsD4jzlekcoTxGGVmglrMKykeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=pLbbN9Ti;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F40AD606A33A
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 08:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F40AD606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=pLbbN9Ti
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55eba406428so6180611cf.0
        for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 00:20:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797495603; x=1798100403; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=u45Qdq03RX6fHt1Sa7+v5Tgeg/xiDJWf2JxP6QSewtE=;
        b=pLbbN9Ti61plHQ2B1eOKXi+l8AcL7Rr+4GN0zcT8txAgkn8TyJgzOGrazChdadUhsp
         JVO5YEzZZ6FHBt0SKIIOY9zL1CCcgM0S403hUz7fgg/amHjZO4enyKdW3UJFjYDjICcS
         D48/ViCsWdMXtRsve+CLtsK/Vcq6LKMCu0XPTtc7Eq+RLNQwL/0IqmdazE1znyMkCD6U
         0lhXuJ95LJgdwd8XyHjUBgoeD0LNukb8FqsLBw1flwkNz7NfOJYvbn5n3469WF6VLez/
         XYq12gmvL+I+aASV0DrcCFP6v9oajE8HEdxQ9v6t2eyTBGsIwvUsLhcb6mdw0sh4RigR
         9LsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495603; x=1798100403;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u45Qdq03RX6fHt1Sa7+v5Tgeg/xiDJWf2JxP6QSewtE=;
        b=ozEplcxOg3VxtLmWK66GAU1z86pZcK9ZkfsR6SvPWuXwkFhaoScjRD15zMbXDLUHi+
         dr7LKT3QcqZocW9FzqScW13Oa2iUQnPf7Ck/Ha0M4uazx4ce7HpOSELHdi6oV+dY4Urr
         vpdFO4VmllB506uro3u0VeE/fzqEEPY1QZTDynLm+sTIAkXxs1zrsieNCwvxizzBU8bM
         xAgVYxbF2qE/t0bB+2GnoAMIxSc9CvrPzFaoExX2M0XnbDQCeanbWbvK1SJfJE1MtBhW
         m5EjNKapFXnazs6BOciD9Sr3HhdoRWOz7IbSAdme/2HvhuzoGjEZATPtx60v7H1wkYHF
         a+LA==
X-Forwarded-Encrypted: i=1; AL+hErGIK0zrrzfYFYy7thsy40cfA6hLyfRHnAe85wWG3NEs7facuqt/YHPnfjBTRNYfaPB0iFTaJy74scE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFMtZUNMsK08772GD227t8I3/Ears5rRD85XhSP1JMGksMkeBo
	w2I5IhPX8X8NjJZWPkXciloThK5qh3kdK1CwlGjXdtZjjmgOGEO7i9fS0QD/HpRe5QE=
X-Gm-Gg: AZFdTZdg5yFDT+YhkspPx8RCGPdqQIymn/r2jk5l+6hpJimTqljXCmBXIUIbOITHgqh
	MoxsjICgfVhzkavSP20XI3gooUDBuKMhu7XTOYJLF1NltGIGTTfd40wedEpwjkD+9dJhLYgJ8Rl
	5a+/bUZ+FSWmLPLb9MpGJNeO97N2+9eUbwS9EOe50ByJJY6CAIw0ylmOv8ZsVsiFW3C1y2SzUEZ
	y31rRxe1RtNRo2YC5xERENUaTnMgA3suJUR78w1BBIyJHyl/H6NuygHXweABUE/A7TOGqnIEDo3
	4kdTsUBz0M6FNLBA2FB8sB5f8nJA/aMQSiMI7GaTjZ9W3UOpsL7TPX+7fnjWuDJp9AYOp7AN1Ds
	MgsPiyG8Zl4UjL4uf3fXRAtvgj7FtJB5blQ6CVSoydFkSymtKL4k2unL1HLuOXuF3cD41+QCuCn
	6xObeH0kDdYSsqTGin2VHnNOYm8iKtm0HSoFr5WYKJb+ib33VwOZkC17s7nbxVCcFT1CoKYmyfx
	PeOz8sCZovNYo7nyNhpAXD81Hr3dBOVR80C8U98Az1OfqKNhMiWTkVLnWYpxG9kyY9TaX77/EII
	ZGRYGQ+e6dSPuc35D0z/GUT56gCivxPyPuOS7U90QaUgj9TTrSzJUK7xs8Ho3LS+nuB/DJoSYoK
	VLLL8t/PzKczZvdgBq01cEeftNLU5fmDFpjynf8AbJ/g7ilj+
X-Received: by 2002:a05:622a:1a8f:b0:55d:2e70:a950 with SMTP id d75a77b69052e-56050ad3a3dmr14532391cf.45.1797495602776;
        Thu, 17 Dec 2026 00:20:02 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b01f9sm40095611cf.16.2026.12.17.00.20.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:20:02 -0800 (PST)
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
Subject: Re: [PATCH 04/28] mm/migrate_device: reject unaligned ranges in
 migrate_vma_setup()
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
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
In-Reply-To: <20261216-fixes_core_4-v1-4-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-4-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 03:20:01 -0500
Message-Id: <179749560111.2329398.988813997079993008.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> migrate_vma_setup() computes nr_pages from the unaligned start and end,
> but then rounds both down to page boundaries.
> 
> If "start" is not page aligned, the rounded range can cover one page more
> than "nr_pages", and things will start to go south when filling in the
> array, as we would write past the end of the caller's src and dst arrays.
> 
> All in-tree callers pass page-aligned ranges. Let's make sure nobody in
> the future stumbles into that by just rejecting unaligned ranges.
> 
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I don't know the stable rules for out-of-tree issues given this
is EXPORT_SYMBOL, but i'd assume any OOB write like this would
be stable fodder?  You know better than I do :P so -

reproduced and validated

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
