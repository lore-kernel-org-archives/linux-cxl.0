Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496223;
	b=lSa6cYKd0nuKbfDoBYgNw1Zll4zht5B/t2Ov0QXS8K4/FdldFmDbAx10nxScxK9+UEX/
	 gkCjDlIVHyNYCmYrS+qt2tuxTVKThefN4Xr29Neg+zNcTqpDb3gmO5kE0Mc/B2IFjSY0O
	 FLOucFjCfy7pa/sygY2wjovTcqwTa+JpMJ2c+rCzi6QPmDXHTY7Tn+FGujUjY3r/9B3ZK
	 XzdAtJcVo627pbB/hZb+ce/lajqX1uMn7PNb6XKEdakzwoyfQcWbc3WK3E0Ezcz9tbwmq
	 lVMYx/ZO545LI5DSEnFyyf77IbJ/tCKTbdBOagFSQWsO3UjVNjgPkTefS+y60LfFlGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=KbVyjZVb/cXTRtpl9sVPJ+N2aPhXnO/w0+hDzZ0C4s8=;
	b=kihyHu0ErUu07QRGQlXV10kV7YzPFz62FoOKwClBJD+jtCfAFbkknVrcCF64/pHAbaFS
	 S0qbRR1ryeqLAfkaUxtTukwO9aXbbJHYxhQA1etBK/9/8+F/h6Q0lDSRfScAdYKs/CX4I
	 GdL2IhYIOY7lttjR215GyQP+gBWPhIcrmGfcvX+btG5X5r7RimhmKQlQLCVl+DrVFAp0R
	 it3/qYjZ7K2k2E9q4izInOkQCGSPsu3QcJjK2uDIJEgyKnY9NzLF1EJVzHXG43SfG6StD
	 UwfbVFef4WnW8zkiht8ERe5PLL2jExXfNu5Cp8a5Ri5JXXtH6726M7HoYPXqstZgaXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=h0szk4tb;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0ECE606A32F
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 08:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0ECE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=h0szk4tb
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-560211b9935so5832671cf.2
        for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 00:30:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797496222; x=1798101022; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KbVyjZVb/cXTRtpl9sVPJ+N2aPhXnO/w0+hDzZ0C4s8=;
        b=h0szk4tbAeEGDOobAIBHf/Gw97ZSWevAWGDbgGrk3GqhwHQjyQak+UTYYiyOgdOTNc
         z2lKTBIqdgrin/7y9mv8g98FPx5gSuAm2f+lG6f4VqfaN7gFBRqHryWV4SwhuKaOMTh2
         1ZotOm6zec9ToUWiIlucMvccqqO3JxW+Mg6bC1tkjtZ5xwp0hNVn9CCc40xEdDRUfpmv
         SkVDlEuOiKpid7/MagvExRBqzq0IeKmc3dEjGE6goE7Zqh1IqQDG4U8KzIOawAK5giCb
         w4IONg6/8XGNaj5LyLChVZrseJrjr9htIl4/WStsmJ0hWcVXfznj4/0+Ai4uG3fryvQC
         s+eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496222; x=1798101022;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KbVyjZVb/cXTRtpl9sVPJ+N2aPhXnO/w0+hDzZ0C4s8=;
        b=WZC8ZOe8B/Mrz0UheGqf4f/u9+sTRngtOFB3CekrduuS8eww/XRB3ETPZebdjRr9Dv
         9gy/0Q9TfucdSzkWAZ0G1rIJcTkGa3fBXa452cR6K+UZMcy5TyVlEVMKSgjVjSyLG5no
         n7DNGSAknDPmFz4w/PYqlPebUu+Gci6d9/0lt8o+0xV3A+ngBwoLgKSHBCMQ9asYwj3I
         9DPc/edbE/Ue4lD2N2bNEPSr9k91/saWdWDXks53L++47ebVpFNf0pKZorNTkgKAQx00
         PzAK5pvGDGIJbjR48dTG0iI7OOJExVZcKraw8NqfmLVg5axRffRMusnnojF8hMGWhe6/
         GGKg==
X-Forwarded-Encrypted: i=1; AL+hErEpbNIeXVayMQiwommbRZgBd/b9Napuc7DYX5H4OU/C1FB/2DdivvrHigMnEZEt0JVUu25t7itYNGA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqhw336259XetXvXiNdwJ0PTW0JPWjFZ0cUHqhfJSD1M4WB3xH
	Wembv8HIjDFJ58bmw0E4/oDWbD2KVu4pkVEYfXNkHejl5nc5n3VOdT1EswqEuXDC9TQ=
X-Gm-Gg: AZFdTZfYEQM/cgZsA9/RDF0rWRya6HdkPRB8jR0QUl7Hjzlw7Dsh5GBZxg163iAWwHq
	GTp0ud8Gsmr7M+FYw30mpq3OOblzIdkW8+c09WPhwhGDmU2zcZZ1dCzBVOi5S0FXnZjBYsRXYIm
	8gp1MGVPuWXHCwIVZ2WeRSYLpye04F7Q1BXOCZLrkl3KsIMZ6aKuEDbDx7fwKCWPhmmja4solx4
	ef6zVYpTr7X4TjYCRlXLB43vUY4LfFkdYOBLrbqUyKnCcIzXSMWYUTQzBrHwQRJO2i7a3RAdijK
	of9S27Z+s3o65tVlfoDUKuLJii/LBFsr3koQ/4q8XHvOqABDbKsAN/Ut4IAAnkjsJ+uxe7BVnNB
	FVli6mxwYyD9Sfmizi/b8+i4Ww0ziGloyfdPL0o7YYe+pzpqM09neLlYJmVLTn9HTJf1QspnFHX
	fVvPPNbZdD79XNOyHMPV4BQq3UPq7ggXwkzLSjCBrUyujNKwL3+sVRLpZJmEhgysuO5FjfP+WsO
	mfLU11NAHeaC8SYMlaOo24VWeL6pat8Qb3Yi+s+sjeUlwJCUhH4EhLk2oTZcUjj2vl64Tah593l
	myVEBh86Nt/GliQ0NnMym+TyskEljHxk8jbhYiRkRdDyBVtiUBnzMdZsRWJtvQD/sbJLRjVTbRb
	1rVF7b1J2djlAFFLotLyZAa6WDcw=
X-Received: by 2002:a05:622a:313:b0:560:3e17:2d50 with SMTP id d75a77b69052e-560508e93edmr13182151cf.2.1797496221608;
        Thu, 17 Dec 2026 00:30:21 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243584536esm38513086d6.38.2026.12.17.00.30.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:30:21 -0800 (PST)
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
Subject: Re: [PATCH 12/28] mm/gup: fail memfd_pin_folios() if folios
 overlap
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261216-fixes_core_4-v1-12-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-12-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 03:30:20 -0500
Message-Id: <179749622008.2329398.9076644073235406422.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> memfd_pin_folios() returns contiguous folios: each folio starts where
> the previous one ended. Existing callers (udmabuf and iommufd) require
> that we neither return holes nor overlaps.
> 
> However, a racing truncation (e.g., hole punching) can remove folios we
> already pinned from the page cache, and a large folio can fill these
> holes. If we then also pin that large folio, we return overlapping
> folios.
> 

this hurt to read

> Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning memfd folios")
> Reported-by: Chris Mason <mason@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Otherwise, i was able to reproduce this with some targeted kprobe
nonsense that shows it's possible - though not easy.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
