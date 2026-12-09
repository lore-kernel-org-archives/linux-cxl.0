Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796821756;
	b=AHL8wMBeg1g+PHqGaGCpWsnm0/AAFcDhsWdeBoXFb9izC1gPG8vHN2JHwQs5D37X7j/4
	 cTqZ9hee4n5dpW+MGzj8g6WwZOfXMTvX6C96P6R8/3L7qNyfvrexcx05T6yclqaaGPgaV
	 SRmyuSOHw3CPpXoEx/+Nnp1po7XwmWi8UloAoSXXjUHCJXl/TYVbeocgtUgnKEw5a34lp
	 NG0bwDo3Tyg9jBECEi/3bZrWFveRhi7sAmAuwsEe0vbJWipXPQGuBJPMx+3aMufonHMHQ
	 7E4hVKKi3lZLcd9ovZUbW8l4br6Tz+4id+KvpS9aEz8X+5ESLqWpIq2yHI5mgUHz4tA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=99zHxT2Pm9KDwEJw4mkhuH/VvC9lwP1BQj5O/b+F3ZQ=;
	b=qeLdVYciBkUFDyoDIWOinkBlG9F6SEEzseEmp0r81h79GPdvh0ouFCssH8CJZ9LkLM84
	 AynpvFK71JZpLvK6ynsJ24yL38GiH0c4q7RobBjvrISN5QkrA6nopQ31TlH5olT6tuaiw
	 mGzq+MjIIKpUqTwcD7LbtXWqQENXxTraC0DFDTV0DPSJRX70Nn2bLYIKSSHvt4YbAiPah
	 QoASrNLLEEDT+VVSwqONAFML1SbVKpBP0v9C+xYQ5KWYEzI9Q2VBkXjH8ayw5iw2PqMbk
	 7GKhw1rdJDYvtDxOsY8TGyXiLJ+pg234xVkEuChUuYYs1wJ5TEPf3fKuuXiYp6JhGHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kn6DW1E0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB58606A31D
	for <linux-cxl@vger.kernel.org>; Wed,  9 Dec 2026 13:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DB58606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kn6DW1E0
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so421853a12.0
        for <linux-cxl@vger.kernel.org>; Wed, 09 Dec 2026 05:09:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796821756; cv=none;
        d=google.com; s=arc-20260327;
        b=ePhH0gBymmXP4Dzb+gxfvQ9MGq8mplc/SLPwZiH+zMCvzBQxPzorN7CYMtAEZ7lB23
         w6cfpJXWSNwmMwcBbpcMKUnRo/zd8iMHdddbSoNdTbbqcRUqdpSWUXHKKHQ2W/sUS48D
         7NkogTNOzhzSiY29AUuXdM4BqEVeK6TLD9xfIk8fqtCzU33Nqq96DG+xnOuqqOUZeu4r
         Ywd4wnfriRQpThRnGTAfCxMqlBDAa6iVOWYdDl2g4AYbkeDACRnJadp/kSpnrp33F0ql
         DuUDPFYsqrdulP9LE0ptFE74/05SaI1kfAjzNxiCxiUkk4r49y0W0v44bO90lCWRyQrJ
         FGsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=99zHxT2Pm9KDwEJw4mkhuH/VvC9lwP1BQj5O/b+F3ZQ=;
        fh=V5eIbtShM68/t5igQJ1KoJZB6YJDRucxq4PEYteSieM=;
        b=p+lZ/KvPFls5HVG2p6ZjHK3+lQZYIVLCgg1n2ZsiMMTSDBy0+A3AvDcGz5eKPyp+rL
         +rACo5Uo8MCHJ2Zwcn3HtLvMFsuPX1TMgd0FYoijV5PpzvAvie0Gc76hKZf88rN1neyP
         74Y5PAtrj0MLMJF0jd8qHla3HKDM1vzsnfx7efksedzzlXJ1fWu5YqqBWuXEuMUifQpB
         i/Vx6wOG6MV9t/RyMJTPkGcdae1j/HSYgdo3nqe0YJ9IDZi65wGIKaI6lUil2Tkc57zR
         qSVvTOQm2m5ll+K7T6f+aGZYPriS7CItSkF6u4KjMIAprV8mvXzkinMllPWNQEQznzAp
         eNlQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796821756; x=1797426556; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=99zHxT2Pm9KDwEJw4mkhuH/VvC9lwP1BQj5O/b+F3ZQ=;
        b=Kn6DW1E0LSZ5MMZprWFWHFMZRwpaqdBi3sGyOGwwBZ7rv7hK3soeLXmUcaD2w7YQSg
         FtPJKOqjuSmxsoUVZOXq3d12rMs8uHNrCcrf3m1GpsvA3YcUYwAqdfALBToz/F83YO3c
         FwYmkSfY1Nl6TM5/vThQHPqtkQfQrpf9HFsPbamI/PNB8+hbdhK7RqOm+X4U+5DW1hCi
         KtNFf1Ea/Mg0VC3NVJvE2D9UL2SmRR3JplbQ4x5qOSXU58uIW6LGLAdOGxprh0aZX7hJ
         2B+aPsE8yCnWQNwKvdCiWKBVgswxpbAllWKZtr796C8+d7Ip/ou2aHXgkaNQuN/99koD
         BEhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821756; x=1797426556;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=99zHxT2Pm9KDwEJw4mkhuH/VvC9lwP1BQj5O/b+F3ZQ=;
        b=itpWQAoDhLJqcXlcxwxLWghwBSN2oemoUSosUy82+0eQ0cEwzm2ehOIz4xRq1iIlvC
         xPu1Ltc6Pk1oIbbQOLL2ypUVr8rhKdfZ4C5l0zCp/009qwIvREKxPWVtq6AyeqRroU3a
         sNqrWlvjD20yPrOnfUHDVqSu4Mqlv15T/15bp2rEuLz79By7ilKoz4yjCppl+eyJPSKh
         T8T1BeMUB4pWzTtJZPy6d99pS65i3crSDrhUISpPplEq7FzeGA6L2fpWPlYAncHu8c2K
         XdCDuKJ7kmeh72n16rKOAfmruIu0yPDnGQQ0+nepFoc/AdjM+loDS+5ANW6fSHpSq6NN
         GH0g==
X-Gm-Message-State: AB4q+uFoBQgndBesxusoGIpyVF7w5Q9M5pJ/FqUAsWjPyPSBWxHl0gQQ
	qxQko3j15C9W19YAccT4HC8LBls76Ip5Y7PH6zhg9x6SaAy7upTsk59xbQcsnHjo0k/xQ2cVmqI
	mtvEOKHHwtbtMHOeaSmLy4SK70p6ktwA=
X-Gm-Gg: AZFdTZejLoKuXpnE1H31GKLRBvsLTQlhWk0dNSPjYh11hJKrqzcIeUSYyl2t1yFDGVL
	RO1G/BJDECcowPEIhn5DvTxCba1B+43ZjwXGVUjF0ND6ge1xBta9DBxfB60yRGvpLmcY/KsIPLp
	E+0u+jT2CCoSXLigl9OKdVsSCkB2+qqAk9kDG7x4irrdfQpAACAZZQAxsA0utHO1dIAdnbDFePL
	8LfiQQN5u/RsCxn5b1eXFzCyW2XcPzsCS1BKVEpDeSDmCJw2f/6ykjP/Z8gAamnWHThpL2BKGv8
	AT7/d5TG8YtFejgMiplInnPsMBcrUAtmjfVlzhYOcNL6LST7uH+5xbzriG3DwUjaA8mChf7rjus
	HMgTwU4yLL9IujGR65wD/Ja+WHmsp1wXxEDY3ayA=
X-Received: by 2002:a17:90b:2b4b:b0:3ad:1b31:92d8 with SMTP id
 98e67ed59e1d1-3b86f7330f3mr2796167a91.60.1796821755722; Wed, 09 Dec 2026
 05:09:15 -0800 (PST)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204135754.639574-1-unsung0317@gmail.com> <63bdf0de-8424-49b5-8b0c-beb25980d544@intel.com>
In-Reply-To: <63bdf0de-8424-49b5-8b0c-beb25980d544@intel.com>
From: us l <unsung0317@gmail.com>
Date: Wed, 9 Dec 2026 22:09:03 +0900
X-Gm-Features: Aa3M54r_z9UmPA3tHOLEmXtCzyL7SdQeVjjBEE0UhB58k75TdnIr2nC5ZRrVvk4
Message-ID: <CAKKLb67ava3zXYccQzSv06YZL00gboYpbuGk6j4+PuCgoDviMQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] cxl: Fail region creation for a root decoder
 without a CXL window
To: Dave Jiang <dave.jiang@intel.com>
Cc: linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Davidlohr Bueso <dave@stgolabs.net>, Jonathan Cameron <jic23@kernel.org>, 
	Alison Schofield <alison.schofield@intel.com>, Vishal Verma <vishal.l.verma@intel.com>, 
	Dan Williams <djbw@kernel.org>, Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>, 
	Richard Cheng <icheng@nvidia.com>, Ben Cheatham <benjamin.cheatham@amd.com>
Content-Type: text/plain; charset="UTF-8"

Hi Dave,

Thanks. There is no functional dependency on cxl/next: the series
applies cleanly on v7.4-rc6 and on the current mainline, and builds there.
If a v3 is needed, I'll base it on the latest Linus tag and say so in
the cover letter.

Thanks,
Unsung
