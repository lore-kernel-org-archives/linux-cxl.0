Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856344;
	b=5nohOk5PvZ0xyjJ1fcqWWiFbsapFa9F/aUlXKTvK+4RV+ZkAVZDCYV30gdj0+CmAr6af
	 UIaOjRRxmUiSDi8wvNhe2YrwiZnfqLSpvhC6uYCH++YhXvKF8CP2HtaobKgV5Ipe83XmV
	 6RTSkW+92tTHt7I92FQ6nB16AhlpWZj2ekSut52jInWRuiexR97O8PLaJtWcvTA/W2r4P
	 tj2NOGxa0qu0N8bcSnFbGowu2DJE+CXKE11wXZdouOPi3Wrb1aorgRmcc1KnIAAEQReiK
	 VI7Qno3hWDG0ulEXVcYPgZWYbC4QgVbxAI+8cYEhiH3FRVKd0K2ESlsfaLTZQInx0nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=ounY2iWxU8c8rD6R25UMkMnyDq8uEFyZLU4k6oZpOUg=;
	b=BRdorV0sVQ6Ro10ML+6vtWLrxoNfmqq+Jwho3pm8teSNTUzRR8Ys2oJnOZMVP6u1x2GQ
	 doNPd6fVhU+kGVclTkpCJbQ9kmvvE0HDhX7LmcouvwtzUfZ2GgWhmlXC4Jue/7d0HvGpX
	 zAn23Mn5YlD3W+dtPzxg/Kjb39S4CcsUAQB8h8C2UxoVEEcjd1G3DyxW+DNn5VhrFDaU3
	 Lk3KlSGjzojNAeFrAGf9U62IUySRWBeB/KtdZS2edwCCse/YaDsyjrt6jcZsq0i008VmI
	 dNLy5d5wtmzWjwdTQ3AW+jZsodbWulWgE1wZAZCoINaj9atyjXI6sa5t7Be7EQ/KwxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=l08XslbD;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E953606A325
	for <linux-cxl@vger.kernel.org>; Wed,  9 Dec 2026 22:45:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E953606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=l08XslbD
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55e31e33b00so13908131cf.1
        for <linux-cxl@vger.kernel.org>; Wed, 09 Dec 2026 14:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796856343; x=1797461143; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ounY2iWxU8c8rD6R25UMkMnyDq8uEFyZLU4k6oZpOUg=;
        b=l08XslbDOPhicQI8Q7N6Pqu7hdHNKxs3hk2x5d7DrW04U8onqbiJpGIfawe3wG1/1u
         /AVNz0cabHt/6Un6yqioKxxoRPr+8o/Ao325nSorhYapgU25ZKMRkcDtLthA1i9D2pwm
         OeNEIHMcMkFmL1gbJj57IuGvviXETzOjhIrsbUMsr3JWR5oP8+SKurvXeT3RS8jOZ67J
         7gNJ8Aqjh3y9EuRiKoQmVt4KGXRzjg7qGUPNEGeS9yKdoeFaemhyVLLlol8UuQCg/4rp
         2eg/IzxbAUBKEjPmP8uAelhX0MlmkdSDF5jVs1ccMpfTvcK+kr9QnbfImhBl/V8iSf9Y
         bDow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856343; x=1797461143;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ounY2iWxU8c8rD6R25UMkMnyDq8uEFyZLU4k6oZpOUg=;
        b=LNlEoWIfN3FxL8P48bbCvp8PbTpHr7cW/P6y3r42Mg1Rn5qGIFJ0Laj6ySrNW2KUGp
         mhComYBTJpWoQV727JyZI8/5r3Fl4VJvQBb0OFOeoardFXBGC0G+zGfPNetAhvswpL3S
         ceBmarsaQgl9s0HBgvwa/mhySjyvpPzlFxRo3TU5Dy3SOgDQOsbp23iNgQVGRtoJMEsN
         wx1gWTI0OWIdnsyUr6925KMohsBHA5xqfNNoMg3M916v7qAjX8cN5U9bSY8ln+coakow
         Bral1sM2Fj2KuOZ+c1LAlvPGqlkcNgKI91TklbopGVCsUdkXH4lhCQO8pDfJxf58w9GL
         yTvA==
X-Forwarded-Encrypted: i=1; AL+hErFd2PthUL7JrbNM40bfuhHXHLHurFpmpBjmIYfLxa9PDNRt+ZmoY3alBj2tchbrVDzq5q6/OFKOA64=@vger.kernel.org
X-Gm-Message-State: APuU4Z+m874XeCPd7IZEzklqZ52/VvraSVMGOqNntbMk/kws6xXZUBLw
	itk5UnlNDuxz/m6SwOlpbwfkV05zvmRWL0E6ozI6oB3KpKY3/D8QjfLJpnko7pvb50s=
X-Gm-Gg: AZFdTZcq2ZJExp0TMZGBsCqAojZgA9r+2VT+EDkjiyOgo7t5HweA2/igH+YHtC2OcyB
	8xoZkBJPy7KXX6P8kBea/kAE+vIeZwCAwInqOC0XLa5kXAxJxpQBWvhm0ld2g4ZRlYiNkTXkKSn
	iXt6zx+zhgS5fvtYTGaf6c4hvEqaJVUrWewL6blwe/AYGGGHQ2wYh4DnMvjFN1IcE3CZE6mizQq
	8GA3vz7GlvmIyTUh1YuZBy8Z0+hECLd8Ajke0YN4xyOVGgqv66g5ayI/mlvxDwNlWGx+4/qqTYE
	HALECwkuCBPWvKF4SKxFDLQMOpOrZYMbx+xzPN4oJZKfXFukXm2tIGzmf1nRFMzTepyoSWlGdsW
	zXFLSLSP/wQIlm7dWrO7zY9lK24Fr8TS/cxqhAWo/2/GhqsWK67lDrLvCXcb9U1bEhmCRPAX+So
	3YgdmYcmaUZec4Kc9EHndPq2dG27FaV1zWUhzYOZH8TE2Ww9J77jRxWgqfT/R3g8t9Xk/annXor
	9hORAN+rQWoqEWNH+TRISsCs6jd7fNUypwXCROZDW/IW/FTv3fPzzvHpWLdMKzPI0cdBPxjmYsa
	COTY+D4A4KfnE97K4NTMDJN+ir0cPUSqeqp5Wj7mXE8GUDa26TH+LuxLW6Jujq4WeiLe5EMNClX
	WiQzhRXQ=
X-Received: by 2002:a05:622a:2296:b0:536:5004:6347 with SMTP id d75a77b69052e-55e7da43065mr62012671cf.25.1796856343196;
        Wed, 09 Dec 2026 14:45:43 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318bc62sm28111496d6.40.2026.12.09.14.45.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:45:42 -0800 (PST)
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
Subject: Re: [PATCH 2/4] mm/compaction: call set_page_refcounted() after
 preparing the new page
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
 linux-cxl@vger.kernel.org, Chris Mason <mason@kernel.org>, 
 stable@vger.kernel.org
In-Reply-To: <20261209-set_page_refcounted-v1-2-9608eebc4f7d@kernel.org>
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
 <20261209-set_page_refcounted-v1-2-9608eebc4f7d@kernel.org>
Date: Wed, 09 Dec 2026 17:45:41 -0500
Message-Id: <179685634185.3270528.1208161136593763430.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-09 21:20 +0100, David Hildenbrand (Arm) wrote:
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

Reproduced with a bunch of concurrent allocation, free, and compaction
with probe that explicitly does a bunch of speculative references.

LGTM

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

