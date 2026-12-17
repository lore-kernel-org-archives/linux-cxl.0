Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486320;
	b=L0sA9NXstE7R6R7CC6td1JkZrDAdI60HX4Z5/fNOwHTIw0bwyGZ7IwCVrJJ+dEqWnFHp
	 v4m2Ps6JAyCwfPT/1hiTX8Os7xNCoE4df/ngFGcI5IOVk8VbAlWIY5IOPy0GiacU5bERt
	 nM/xAtplkeuk3GIH+/WFTqdE0sJ9n2RZtkt5QUz1P9dkSvL89et8/yjaYCt81DCEM+AZd
	 qwSJ8ao1an7Kg0karaz6qifZx4En/WqsjyFGwYtVmddwnTCfNNQB50qrFo2pXd+21GkQw
	 11CWUAhOnkkguglgU4ecGuo/Vk8ssiBdjOIdEq33vG9cPhx7ddIOShZBq9xeZQmKa/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=eHnsVAPD9NZTk8F445KoF2SrXWZTG5EqnbEmmoXExb0=;
	b=rD5eWFJuCiqDwxPBQkfnjskwkvapvrdrteUIyZU/fL4uhi+ny62yULAbzlMkpvm9lR7N
	 Ek0uy5BeNmAWrB7ozqxr/LFQbEnzf1ZjrXLyCybxKxfSnos4Zij6YFWw9R4+NpQhgBgfX
	 +M58WDpF9IUavJ8hrSd12D86oSxfqoIkKl7HAXEJYoM8CBN7O0CHeOFGJKe4E2G90Lqu5
	 yRcWqDCoy7+6fCO+bynqL9dV5LyTU3AISsoUn9KMkinlWJxR00bnVJ7IGYtjOiTitXz4b
	 6M3cCRtROPkxBy79f/DJTCvSdBy6KorIiJT/CbTb5DzoGrYe7Nxq3YKVoSP4QupP49g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b="bf/jgkrE";
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2FE1606A321
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 05:45:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2FE1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=bf/jgkrE
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-930c0f9c1b1so48332885a.1
        for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 21:45:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797486319; x=1798091119; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eHnsVAPD9NZTk8F445KoF2SrXWZTG5EqnbEmmoXExb0=;
        b=bf/jgkrEmjreufuIRKDAZ2SxE71Zse7ZG7xQfzs6sgr/hVI1kD9cV2Elp7C554nkcj
         6BTsj/yEycJU80r2GtP/h6RgTGmxyII5Y5J/NdGqXwhxPbYmv3jEEdKRkfuUMSXVCgrp
         QTIxYXZAZxvOgdbVuDeXiA1YKj/P69Ck0X8SncYo2m16vlqWNN5WcuS0nmXf6a0iS390
         0WTK4B+xcFSPjrpaBIfCl+tff7gaTfCRHQRFPZDDkhrv45HA//qtdvCJJX5aMYIQ2Kc1
         Bs1UbRtERD4g5+srWjUU791C4iGL9FPh2a59/jKm5hVYhYXcRzDTsy0bX7MQI9Uyhoyj
         KkbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486319; x=1798091119;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eHnsVAPD9NZTk8F445KoF2SrXWZTG5EqnbEmmoXExb0=;
        b=0EvOgcdN56omdewPN8N1Q1Ck3xFUELA7H5eQMzQhaMfhlJEn1o1Bk8S573bDc1Tj4r
         lk6vqXvYwGb9MjRwf6I4ICCOFYHPDVAhQ6OQSWyefuuCOFZtuEfiyv9l/A85U0OAEQBh
         sni0sejv1LP1XEgk+zAlUW3/yLAOd+pBAWlXZ/4J36hnqrANES+A0CsLd6IJZceWKRPT
         vvvaVXxP6Jwhs9QVmOgXrBNAKNQp+r0JcLvIK9nmBpJcxANOqvs+k6jqJiWanHU2Z17v
         jhSPqOVfkrRbEZXHcm1YuYy0qXvhc99qsfnyXGPEQhGJvqBFfIYJIQEZ1nghz3d4RhqK
         CXxg==
X-Forwarded-Encrypted: i=1; AL+hErEKD/GDo6q/qmLeyKjVR1VCgVw/SNT6SaU1esb2D6z1XEzG4wneLrTL34+ulRck+cOonxk10e0pEU8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDmJ0Xtg0o8I9n6otoVqwcsY0t9Zlt/ZLK1wiBDLZxhAVdKvUX
	yA6qyv9O9C4Fe/zQ3uWPiz2vY1syqYjlyBsgBIyN6KcDSsYeSMpYzurvFyX8DqYztzY=
X-Gm-Gg: AZFdTZfU96qlihPYk5l+uG+RHsgSfYc/5Xa0ksUiPDaaBnIWScCR0fGiBWE8YqhLGtv
	o5u9g6jrf9zfK++DG6PBrrBCkqj2HM33jqv5foX7t5RK4TXAU0CpzD+Dq3dV6hvHo3c6YlPYAP4
	P/rwxjKE70GXK1cFW+j1SgUIjw6yQNaVdVb2ImBUa18TKqIArt8ucFf5EiIhnLMCB9rpKCicjlT
	InEUxVIeyxW2wyU8BYx+vuJy2ZwJ1XrT3/Yxd/nNVaCX4x94oGv9NOi8E4mjMZPf7y5wvSi8Yle
	Kyc0gKBdkR0NCkTS+XipiX5C95klY3+QWaXpE3XYW0R2Dt3SOE0Lr0X2qgUNAHGgRozzmQAJYbT
	qvCtXkUplKqGqT9wFKqelIFT6zqrqsBk5ECR4/tAt35x9ZVAYvhAsqWZXNGFqMwD131GtnIvguP
	qSBWYAvW+6wNVO0NZxh+KEE8xWBMWwVvpC/GtKedf7BOvu/COaSWpC9slssZRpnPJObpT90kDcP
	TcMScTM5PboXjBx9e8jT6N5JrNX9hSuYAe7eAiDZGnDB3XvIkD1S/r7O5g+AcLCBODI0U4nPDDx
	62LfyBAuo3wT1idTPHhCHP4SF71bKrI0WdaGGx2Oc7nRN3cF8rLwQoUYlXwNq9qUm3K598NtVmc
	2i2aXnXMo8WhoIQf8O2iMTg5Ykywi
X-Received: by 2002:a05:620a:440c:b0:949:b9db:f736 with SMTP id af79cd13be357-94f11c0e532mr114988885a.25.1797486318648;
        Wed, 16 Dec 2026 21:45:18 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94e9290be89sm134552385a.0.2026.12.16.21.45.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:45:18 -0800 (PST)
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
Subject: Re: [PATCH 05/28] mm/migrate_device: account KSM zero pages that
 get replaced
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
 Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-5-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-5-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:45:17 -0500
Message-Id: <179748631706.2329398.2388310753287058594.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> migrate_vma_insert_page() can replace a PTE that maps the shared
> zeropage. If KSM placed that zeropage, we don't decrement the KSM zero
> page counters.
> 
> Let's fix it by calling ksm_might_unmap_zero_page(), like other code
> unmapping / replacing such PTEs does.
> 
> It's a shame that migrate_device code duplicates core-mm code in broken
> ways ...
> 
> This has very low urgency, as only statistics are affected. No need to
> CC stable.
> 
> Fixes: e2942062e01d ("ksm: count all zero pages placed by KSM")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
