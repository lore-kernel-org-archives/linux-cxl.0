Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347486;
	b=FDKRIbv/MFFVPujhe64TliOi+d9MS35w//cLAAGAjQm2okGhNTJRSIOZelviznkl2DDJ
	 jQgOc5AKmiZMjuooM4iQtglA8gPQwDs7Yr34Mh8VA3NzIIH0CZvUKxwfgAi8GRTsJIN8N
	 WdP8d7rez9/OjL0hZ2IKPtDmTnAutSCjODHfCuHd86otNi3HVuIYkBzsBFJjfjV+onRbR
	 jtzCfg96KktQNT2wERMWVRS6HreITEOtOyh8xHNoG2/KRxfj+asrJTWJLaI3KZhD8hEpk
	 BcZEjfRqZ7ohFicFgMyb2kq40As0/UernJXRPm1DgeRLGXJoZJLGpx5JcMEI/tWTzQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=x+sOwGigx3vJK8Wvht7PePX6DpIpkI+kKH3tDWKXWwU=;
	b=GaQk0WfCyb/3QV5+rBzISxAWTWoepkuLBCJgY2WmDwSDPIuGzZmZEEZgMgif3HpleZ6R
	 4LQWNymUfOLE/eFhOIK4HiL2aJlCbXZoHa4ckusaLcih/6Yr3xm1pv9L/ykLGs2ZgHH2z
	 5HRr8zAALbFLw89a8eEQBGLV4/ksfHY667dPQL8laW1ClrYEEoI9LarLhzZAxGDyBZJ7I
	 IpopRFigsXD18B/snIJEmXZKr2ePqI/i0EomiC/uoV61av68qa2fS+Qsftl2tLkIfkSYK
	 Q3VF6kYN4vSsoWmygjJQynBhnBiCvOtl2lJDgr4EkGHOQW4Qd4XkJDO/0tWXxzz2wmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ko3p2HFr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC51F606A31D
	for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 15:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC51F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ko3p2HFr
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67db23d8892so886286d50.2
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 07:11:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347485; cv=none;
        d=google.com; s=arc-20260327;
        b=bas7IdFLXBns1RtYPdrPJCdBtQiW/QbcQVU0QqhlEIKISGfBhHtHzEbytxeTRdHsSz
         Zr9eSVBRisbMn7a4AXQBbh3Oghyc0t78Ctkk2MyqMQdmEavDgEsI2e3SpSbZK6o77zi6
         rMk12u4Hj+WyhV6B4HE+5+UgFeEz1iphER/c3aQcf4iM2KIt7i7isqn8hW40Ljl2A/is
         LFmVLiT98c1Am8lwOpUBvV8zdj8WsYbZ40fg7mt7L38rtIlrMsf213ArMnbAScQPhL6N
         SvpmgqLA4xFsuZVhBFs5eTrkvcQUHKn9plvelMEbOMyP8//jfLUNiTaCytV7RFpG2uf8
         KIOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=x+sOwGigx3vJK8Wvht7PePX6DpIpkI+kKH3tDWKXWwU=;
        fh=56f/sB6Ao3Wm6hHlzgzvrpjIXSOLlBPUg4XW7kvqG3o=;
        b=sX2bV2dzARdmi2vs2hXdoYBDwrlpKknP+i9w5FCMFrolMWe60j/gICe98PLNfnHG2L
         yNIDvycYltahX7M2ZDhplTtL1viZuQk9fekkdVeNKKLCh0AiPDYh7J66zEsi0Rsv1t3i
         XaVAVfDmVG4VxOgdUxbFUzsx+1iAjomFk9QHksHofGkGy0aSNFqwFOa4g59ee/HAl79t
         goR31eUjzrAX9mPegk46dta/afynXK052SenpC3s/UOhkU85WmqbPUyPJt5Toplk4yie
         U6GN+qLnKkfm0R0T5qpYLpw/3R/R3Eg4HLpoa75Sk087ht7Y/AKntZelUkHLUTyO7T50
         /OcQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797347485; x=1797952285; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x+sOwGigx3vJK8Wvht7PePX6DpIpkI+kKH3tDWKXWwU=;
        b=Ko3p2HFrc5nvKhWOTBgbmnCDbLtOxiN+tFD7AHeAakfrO2/t8ySedI+jOGCvoAzYZH
         0cSHZXUl4RGwxWz41UdeAqPgGjC8Rg0uT/VWC6Rwb5ReJZdz3i2LV31zfFf4vjpRuAbD
         KDiqVauW8FF40JfXxlvVoG0Sc2Myuz7NCIFDSolPUAvRuzNgc31gdKbmJ44VbJzebF+n
         A2vCcBRB9gMG32P431uY4XMYGuNVkDvlJR5oPPdrbyj0kz91q7c6NByXANdIVFN702sS
         Cy6JnwhL1H2fwxNFSjc40Bh3r6BzHvBOKy2omG1OCUXu94xlV+IvmQXkOL3Qh//EcXde
         KrZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347485; x=1797952285;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x+sOwGigx3vJK8Wvht7PePX6DpIpkI+kKH3tDWKXWwU=;
        b=d6dboTWGCg/jKk0dYyEWr6EuDVx1Vlhlp/v4JdojNKMyrwRWfTPN23EvetA5Au4gtD
         b7U5mOsE3qeP/xPUp3w9GR3ErT96u8hD9uIMK9ZDyfW3lOu9Nz+k7T5m9ZqDIPrjQXYT
         YuJdPEJ7YKlu/k53h+fVMzDL2HF4HaBDkG/VNENCf06Qb4sx5ai6o4HzwHRlus/ZdbR2
         6TFz5wJR5OuRHljh9EPbcHsVh/y1ws6fYknaJUA1up/oPP6bEkoDryBSWzRK/NkUXtXN
         Aw2H5qXSAOTrOyc91jlfmTRMZVXZ3UKUooYb1LGcRe+yi2Ihc/5O9oEV34G0eoh2wKpr
         zbAA==
X-Forwarded-Encrypted: i=1; AL+hErGpwjmCeXaTQTh2nra6r+uXpwISlS9nWwYDkhZYyshzYrZLLp06qpJp3Xakg5+UU+OHxkiSxUDBGRw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQYtk0BF+zn1RKg7OZMwnHZOe7j7lA6kUdk2Z2V6YZjxIrQvhc
	Vt4NUU8hmXQY2lSD8wFJ/VGVk7lBXx+LCBtxt8kwfyTmRu2X1uBomi72iAr8hjGIruUc6ffFG+T
	HLJfhKb3pJtsWzzKZL+2up3BAPmLRyEo=
X-Gm-Gg: AZFdTZfLc+TscdqrR2alLUSLs5i40v2Fv1Y2/9HOu6JgV+v5Byzxq2ke01IjyzdfBix
	4Osoj212/qO/QPrizLvVG3oTn9bqW8YhjT2ruJsCQjcuP/cngAFrpp7jGmdGML8DEThVTSbQ50R
	lSJLA8GUq53gO6d/T4eYWE1OU0kcV4QBuwFm/z1RXyrTfyJ89yXi/49AHH1nt+0DPYNx3E2eTTd
	NoL8XdshhTrdoAta2/G0lRpobZ+jIVOLclIY5gFijvWdb/lOktqtP/nzVvSl2+LqWwWDxokrnaU
	Cp5TMsu9l5ZrqYyVU7p8OsQYT/7tsYpv0PPYtx04h3h4kvIgObkDQB5MxAp646ro6IIlQJSnUgK
	fpxS0XFFiH/xxVUOZoGY480mxx5ZtKLz8vw==
X-Received: by 2002:a05:690e:1202:b0:679:9e0b:dc48 with SMTP id
 956f58d0204a3-68093de3518mr1316741d50.102.1797347484511; Tue, 15 Dec 2026
 07:11:24 -0800 (PST)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
In-Reply-To: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
From: Jin Jo <jinjooo0321@gmail.com>
Date: Wed, 16 Dec 2026 00:11:13 +0900
X-Gm-Features: Aa3M54qldcl-ta08nJnA46qCqWd9fqbAsMl9thY2oKiLtubBjLWN7sXN85PoXo0
Message-ID: <CAJBmuSge1pyBKs1xBDC6Fz-u6tacw=sPJG2fck6y69uGXhsgAQ@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] mm/damon: migrate pages to a specific zone within
 a node
To: georgi.djakov@oss.qualcomm.com
Cc: sj@kernel.org, akpm@linux-foundation.org, damon@lists.linux.dev, 
	linux-mm@kvack.org, david@kernel.org, jgg@ziepe.ca, jhubbard@nvidia.com, 
	peterx@redhat.com, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, 
	mhocko@suse.com, tatashin@kernel.org, pratyush@kernel.org, 
	linmiaohe@huawei.com, nao.horiguchi@gmail.com, osalvador@suse.de, 
	gourry@gourry.net, ziy@nvidia.com, joshua.hahnjy@gmail.com, rakie.kim@sk.com, 
	ying.huang@linux.alibaba.com, matthew.brost@intel.com, byungchul@sk.com, 
	apopple@nvidia.com, hannes@cmpxchg.org, surenb@google.com, 
	brendan.jackman@linux.dev, harry@kernel.org, kasong@tencent.com, 
	baohua@kernel.org, qi.zheng@linux.dev, shakeel.butt@linux.dev, 
	axelrasmussen@google.com, yuanchu@google.com, weixugc@google.com, 
	baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, 
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-cxl@vger.kernel.org, sudaraja@quicinc.com, sukadev@quicinc.com, 
	pdaly@quicinc.com, obabatun@quicinc.com, djakov@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Georgi,

> Figure out if "ceiling" the right exposed semantic, or should it be an
> exact target that fails rather than falls back

I think an exact target would be more appropriate for the
ZONE_NORMAL -> ZONE_MOVABLE use case. If allocation falls back to
ZONE_NORMAL and the migration succeeds, we incur the cost of copying
the folio within the same zone. With an exact target, if allocation
in ZONE_MOVABLE fails, the folio stays in place and no copy is needed.

Is there a DAMOS use case where falling back to a zone below
target_zone would be useful?

Thanks,
Jin Jo
