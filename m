Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.215.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797767796;
	b=U6J71SqnF2Dkt8wVefVYFUFoAGfGYi1cw02IoLEygOEQLDgnh+NgBWCZb0GAvGuk0ZDQ
	 kpOiKL1ANFONz7lcKOkALTyezQ9Hoj1sjHnM7EyOi5rJVklNoQmiA6QmfWGSbkoT4aLfC
	 Dlk0o1b0oUY0Q1h2uqkuYDUUyz9fH3jvMsTSgs9C/bChnSV+FA9E5Aluk08EjKcVgc0jT
	 fbk9OY5BLmuO318oCOUVan5WDmebbIzgrnBgW2sh/8ZYI7rAfw7DoBXWwoc7LRPTqYcrE
	 yzKNnWDSW6cEGZD/z4vaSgRpLz56FZ2/jH3/pU+ZlldvREFF8Cz/RqMijOcDp3dE7Vg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797767796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=i2SmXJYWGRz9LUn/WEHBFwZoUERhdgcXhqRG6MtPSEc=;
	b=P+gEkp1+YWCdtVPsFKDrh4aQvPesU7MElS7pexKbEqMHte/ka/p5xLJOcJroC0VM76pO
	 XzcQEI9o6mGKlKNksx6tbMeZwi2iGnM+QE00aIwGg5obgRCE2kyZRhz909N6bSeVu2o9B
	 Ro7D6B1tNUJjTNxDXjHQWK8S+1k37r39CAzDQGS5DAzbooFwAENtKXEGzpOJbTyK6BrND
	 vB53AbnPU5587eI1+CjvBIFaOXh1zoVZ9qnv1/KO+RT2uIj3o5ukJiNcBSh/81sMtejwA
	 LJI3wz8yptX3mFdnQza/MUzgX38mlzYAh00ovNq+q0g3iYmo8nwCbWBc9QAO1+kEEjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TZ2N3RaG;
	arc=fail smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC9F606A325
	for <linux-cxl@vger.kernel.org>; Sun, 20 Dec 2026 11:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BC9F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TZ2N3RaG
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1ded16011so1973041a12.1
        for <linux-cxl@vger.kernel.org>; Sun, 20 Dec 2026 03:56:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797767795; cv=none;
        d=google.com; s=arc-20260327;
        b=AoGq8uCtFYGnBiEK4Xp4KWujTx7HKVeY/bGgTQ+/EjMQ0oemogM4UaXYp35K60LRvV
         TqlBl2eBOLb7FBEW8Jms5U8VOVZ3u1BYao4MOXT+/eR1+Nha5mlsQPCUsu+ZaL499Pnj
         tgZ9uoci3XZDlO3jpIZdUl3A9c4wL1XN3BUXjzr8NYf00smCALe1LNPucX8eu35G0Qy0
         pkgnlT1NarpkEMIGf5rJ/dYIisBBPyVPG+A8v/hHYn5oLF6cs4GtYF+ElA0hQaGu3QK5
         mz90hxGzhnk8P8f6P3quMiBBvLvEDAqIkc/rz1JpBB9cl77WbumcipaU5irCbEH4PiIk
         3R3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=i2SmXJYWGRz9LUn/WEHBFwZoUERhdgcXhqRG6MtPSEc=;
        fh=ftppXEDqZR7uKdeP/vqTx4prKQ+XChbi1io2kSoeDVw=;
        b=CSPVMoOFo56PvMwLZxunCNmtPVwMoZAkeDZOMm+VEm+nyGZT+746oOFDc+EMhDfaRB
         9ngjd7EkVySpjOFCuWEds22rGsQrSJre4t6uFXznHtZEhEYlnjtRyqn/wbW+ePVhgUSF
         59VZjcZSoN3EdWBZBmBV8iLTHjzo0UrHDvVMS3SCci7S19nU1N3dMljQDuNcdvklsCWK
         Bj80h2BAq9VtX8lxKORDnt52Ho3kjvGLYvwNYMvW25xSFP22CGjv+txmPBCorZr26ZYo
         2myfIr1vNh9xDC/47VXRE80lFgvRSzWYzMZdKshd8RrA3k1cnKwaIwlgH7+FUsRKqv0R
         uRbw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797767795; x=1798372595; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i2SmXJYWGRz9LUn/WEHBFwZoUERhdgcXhqRG6MtPSEc=;
        b=TZ2N3RaGT8ASKZKvcKWVhCf1U5ggme5Ezn7pW/0NNKi/3cp5hbdrjgObrTkwq1pC4M
         /2oI7nh1nHF5XG1oLWR/K1N3c2GcuVspZdjDGg/UpwReLNiwNLlY0k+q9Dhl3r3zoNj0
         i1KS55LISyQpKRL3g26OXhE59EeZN5AQkEHvE3sUIUnJ4GRVUeljXaTrdZzFjufgVXBK
         ret5l7mKLHjj0rfa0x35NYLaihT5qm8vHJE3d4cCrwR6h8mSRM6O6jH5jU2+VnfkWIya
         W/tSCsBdt2gvggzXK2C223Yr9Re44ZYzNWKUNFgvvzW5iIDIDyLsph1UwEi9mQ5olnAv
         bnCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797767795; x=1798372595;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i2SmXJYWGRz9LUn/WEHBFwZoUERhdgcXhqRG6MtPSEc=;
        b=Rewa+Chjhj6rNe8OSSlnmYXjHKzig9lkaVTRlXSNeDyljePvLbNsnUp8gFPaONuaQj
         +kodBVw+ECSEtmkrBOFJdBTmLSMCl5IRh/nTF/MF85HUR9tsabTFOVi7jg+iCtBpyaVs
         0JmockcrNrGnRX+FcnD6HAcdHUizHJRefxZvnOPzsKrp1g1f9ICbCYkRL64CjlCgGEk1
         P0uN0b2gkRcVP1J/MCsYIO5zbHKczrGR6SJveOtFO+oTTm13TliedJC5JBdz4n+5R40o
         JtE5fl3P66q5qBNTnAizT4vMCWFrohfRgUpiFl9lesxcVMmyeTGe/XhXQ4dZG2Bv2VRc
         Ewlw==
X-Gm-Message-State: AB4q+uE+Gfx+pPj5HT8F4SUM7Cd9cShXQVmBRg5I3j3ZPPPTDguM4LHx
	L9pXY/PQIXqsFTHhhq63p/MmcK1h3J/4u7ZA1suRez4vzVXFKLezEsf8RNOgIwefUbWcyRkWrfz
	G6FQyZj0DWZHOpJYiVXXa6f+efwAVUSFQs4sUXss=
X-Gm-Gg: AZFdTZeiTt5MlAuLYOWIrBo6biXEEXc1ouXprNOrM2upGEBaZQDkAdrCH3ptO9JTh1n
	nli3fYLs3E3ZzKfIvWPsZc/Cg0Feb5AzsEDMLX+FF60gksa2EjHByOTCJcsSG1ywKoD4HTJQrxh
	ng5om7VFz/INLdN6ubsFi8zK6AbEBAWbiwGYhCQai9l+36vtHsE4RjDajNKCnfT+7QzD4TCpR2c
	9fUfqp30TOW58kf4HcITLHAf59v36DQQvi7gc38NP5BizpMayJy6vNNNSZtB8YuFhiV3slNZfzQ
	8as6foL1bf8ifAFxTGN5hnLkH3KidnUFDYl1LFuPNEDS+m1jfi7wO9d1QSZLZSYjYrSi6MrBwNe
	YZZ+5nro26jPP+mmKCJiW1eXQ/W6qpQzTQDq2dASd5QkfEgrRC3OUtbJtBZlv
X-Received: by 2002:a05:6a00:9284:b0:8e1:3062:d2b1 with SMTP id
 d2e1a72fcca58-8f246d51ee2mr3048196b3a.11.1797767795462; Sun, 20 Dec 2026
 03:56:35 -0800 (PST)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261122122014.2194208-1-unsung0317@gmail.com>
In-Reply-To: <20261122122014.2194208-1-unsung0317@gmail.com>
From: us l <unsung0317@gmail.com>
Date: Sun, 20 Dec 2026 20:56:24 +0900
X-Gm-Features: Aa3M54qVylUgQxs4DxTn_wiztRaPfAklY1Ik9GepDoZBOJTB9dql_9O0K3BH-8Q
Message-ID: <CAKKLb66bUTXGQNLRhVzxbO4VXB7=1_-=C5LQdV_EQrR+tRfsqQ@mail.gmail.com>
Subject: Re: [PATCH] cxl/port: Do not queue a memdev detach when the memdev
 unbinds itself
To: linux-cxl@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, Davidlohr Bueso <dave@stgolabs.net>, 
	Jonathan Cameron <jic23@kernel.org>, Dave Jiang <dave.jiang@intel.com>, 
	Alison Schofield <alison.schofield@intel.com>, Vishal Verma <vishal.l.verma@intel.com>, 
	Dan Williams <djbw@kernel.org>, Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>
Content-Type: text/plain; charset="UTF-8"

Hi,

A gentle ping on this patch from Nov 22. The question below the
"---" line is still open: is the detach meant to be queued on a
cxl_mem unbind too? Any guidance would be appreciated. I am happy to
rebase it on the latest tag from Linus' tree and resend if that helps.

Thanks,
Unsung
