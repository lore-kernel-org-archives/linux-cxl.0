Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856403;
	b=wB8B2KvFUqH6/o1IO4tejgBcT2AAgsutMA3VS12ar+LsTg31QvslsttHMj2ppowaEm0L
	 YWFoAOGDlfHBsmfNDVUzDtUrTSuxvcgm1FuTgIkNfj9OAOyeYYI/1C2gQL1gQX7sXLKLF
	 B2Zd2zxi+lljUlBE9tnE4vDcyV+O1GJlayMeSJs4ryrDY1ug1Oupamzv2mhBT9ABhjDfT
	 L0E9/e1hkupuZeHdThnDsdATl6bAZrQwXQ6z3eDy1pZ98dJG7JAg0LY+JJmgeLk31oNYK
	 qRF0ziJQAOwTXePMa/5crCc0wgatChMtwf0wrOFV8UyPUey6S+bxEzYfH5auHlwGO7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=AVXrm4BYHmPCTtgAc5gH9M8i3tyzjYHXrOXXUlN0rGg=;
	b=xflfYEF9vyie7IQ0CI+ceov/W8L9hI5wfDwrag7Bnog/7DpzbmbITbNaO97scCtohCpx
	 7v5N/cS0hLDlhz8OII2am7HCEsQqG4fAy03XgiZhnJY+1m8RptbI1u8OFYowQmLFQdyUI
	 HwYQwmMZDuPheQqFnFJf2TVqs5pKa++PmlIIFDfi/la5+oEPK+6aPE5GGQ4ak8/9l6wWV
	 uoL5MZhMJfS1uv3mNdvgql+vYrnXlyPUMYrkqTMwLe08gsfjwSl+KWldeWFgdV688EqaD
	 ycvzL/Vl2Q4ZDSUBMRZvtMI3DQVFMzqCDJUhCSyTSQ2o3+JR3qJUKdgHaYuSPm7hU8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Yfuui68W;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C0FF606A323
	for <linux-cxl@vger.kernel.org>; Wed,  9 Dec 2026 22:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C0FF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Yfuui68W
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-9495f083657so160376685a.0
        for <linux-cxl@vger.kernel.org>; Wed, 09 Dec 2026 14:46:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796856402; x=1797461202; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AVXrm4BYHmPCTtgAc5gH9M8i3tyzjYHXrOXXUlN0rGg=;
        b=Yfuui68WKp0UiHZJiI4YQ/ufx4jiv/HkDVXGEWEN45xQLTZslh5PlqchozWgT8D98M
         dOk3y7pbvtMTvSgm7A0g80aSHUhraGHh7UuztLVBfIr4w+sqNdVWEahzw2iP9r+qipH5
         LkWsHHHQih7Kt0LeNj2BOCX0drRdvZwy3VMlpcajfyxoZMKueMVdBdLruRKtPVNBLbr1
         8Gm23xE5hGI0gh8qA1pf/lHufhzjQQiNs7nXq5nPoBy1lAWxcQRfFSo5W6TqgasIhD1M
         idcbwV6kme7hJ9m+eiui06ta9LdfeopGEb7LF7a7xt4HH3h5RjAWWvOv0ykAll8Z4Ats
         e9VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856402; x=1797461202;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AVXrm4BYHmPCTtgAc5gH9M8i3tyzjYHXrOXXUlN0rGg=;
        b=r/r11sFNmZBwV2KvZiJoV+otKs5e0RUVchpPS4e37rB78nJxsGjGYWcruiE0Ra5U/Y
         q2zm1tN60AArVV6oVHTqr1gXqEM5aXM9NOreOjM+BbLi7d/A5wAKmM7VKYv+/n8So95O
         RJjJZYnIubQwV7yRCJMsQaGsv6vHd7HWmCWc8vDyKafMhxw005W7gWpBlVid3KF7JPhh
         d6VI0K1lXk/8f/MqLEMCscZL5x80ZC/Y918sksdMYF2GJU+05yStC5cEksNbaMYf3Sm8
         bmK9rw234GzTYVK12BzSx03SywDrscrG/fo1xcY8zuR3kS++f84RW2icOWlA7sNhK4oi
         peoA==
X-Forwarded-Encrypted: i=1; AL+hErEt5BWewmmjYOERlU+84fNkMow0+Vgw4YZeLGVhc3w0l14LWcIL3vgzBHo7bxJjxqoFaijYHLaKEUY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Nh3C56Mr1D5WhTfkm/vlgI6F9OLUh9A1yzstPCv4vSH9r3u/d
	2pIHhelFZaQrugke9pLmLfPofkBZdkU83Y3hV15E7oPE7cNlpFX6VFGEnL3TOuBxtlo=
X-Gm-Gg: AZFdTZdkW0yIkHj7QQBlZdDWx6IofFD+q2taNsKRI3IsqpOLQEUzQQnk0vD/uPWe68n
	5o0tVfUBHc8iseq4WBzbcZjjnAiFMvq31R5XuRN3tJkbR9RbvCbXylQr1aU+vuUysOQXjoUzwVB
	bCc0FHId6qJLXbqgI1cF+C5RoHqfvL0ZNOOnj9gO2mRYNLPG2F/bV4/iKMu1e+ZYUl4RWy9Vzyx
	HhPNH9MF1+hbtqJENr2F8WM5pqE/0+gYhAY1LsBV2SQiJr+F7GnvM2kZs17bkM1WAHAaznlv87L
	/lH3cmML5v5FvLVfokHuNO4UhFpODICSdMZ0F7XgRcJo7h9vPIB7wib/WuuxDe8M2LLkbKRJGHo
	fREYHl1srlv7yiBRdRwn2BDc+Wl9ntqmPwvD6BrqDZTzMraMKPBT1HZx1w1Z3G2DyLGrKxxcmvJ
	0VKoVXQ++XjwEhUoM3MKW14I81Ww0xJnjTmhWXodfP8R5A7rZSDTHZxPOIqIiJ5tIwFBqMaL/gj
	celUnbYR/Z8+oEiSb9N6vSCpid/rTSpvQqJAcyFXLHMXTotf3FM0LxPqWFkNwHc0rCTviZDaoXg
	dGR1RD/S3mi3a33zCqNRWHTt8kTHXJxpb0idhTAcI9eOIqbXzTAoCChZq5wg5+NLkABRvxoQ13P
	tpKC+4apoIRnpT0eAAaEd7BZim5YX
X-Received: by 2002:a05:620a:4397:b0:93e:9292:1b96 with SMTP id af79cd13be357-94ac2ca94b6mr808461085a.3.1796856402092;
        Wed, 09 Dec 2026 14:46:42 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac41e0fa5sm291495885a.0.2026.12.09.14.46.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:46:41 -0800 (PST)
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
Subject: Re: [PATCH 3/4] mm/page_alloc: call set_page_refcounted() after
 preparing the split pages
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Jan Kara <jack@suse.cz>, Kiryl Shutsemau <kas@kernel.org>, 
 John Hubbard <jhubbard@nvidia.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org
In-Reply-To: <20261209-set_page_refcounted-v1-3-9608eebc4f7d@kernel.org>
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
 <20261209-set_page_refcounted-v1-3-9608eebc4f7d@kernel.org>
Date: Wed, 09 Dec 2026 17:46:41 -0500
Message-Id: <179685640101.3270528.5564176171911291679.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-09 21:20 +0100, David Hildenbrand (Arm) wrote:
> Let's just be consistent and prepare the pages before exposing them
> to speculative refcount users like GUP-fast. Nothing should be
> broken right now, so this is not a fix.
> 
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

