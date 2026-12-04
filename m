Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796424364;
	b=o99Aw0txHtj7otxeknQVLRZbtD+Gg2Y7f+iiPg9hBT3EQ7dXB/EL9u23NzCTN7d37ZL9
	 zI2HIj4fxS3TmnF+QaOJ1oy8pMtu9WpuBeQ5n+ApNUvYKh7dBc7mZ/qYz/XV58CPLOWrl
	 zQHYmJXZHbxK3lVledjTgVoKl8pbdsb6vkkAUtMg9LNCHvMeSPEZnYYB9Kasw0SO7Jqe9
	 RLYb0fa7zKg7Ies9G+ssfbMv7W5RU1S98WpmIbpu7JQ8gdyrSpjJ9qmhlSm33jcdfOXbc
	 41iH+sm5nqzuNnEhyp9tXUQYwv7z5dXoJKzUII1LFn2XW/5kNFT0A3p5UtveXYcVMPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Q3QddpQzLsKOY77Z9XYRc5QiAPvPTZgavDAIPsPVmgo=;
	b=2fnsvZVQklcRmd14HAzT6bdA2BtLrKP92Mdwk2m/ZjBwqL9QcV9sTRXkmv6T8cFiizkZ
	 P1fCZnsPx0WX++6NJhGecf9pLokd54I8lbaInmy5UEburcbBrsMeLtTdZTUfsEPbwNFcm
	 /jrQvug4h78/IIr2BUYiT+Xd29BGFOCFykpy+oHCVkak440Zmm+zq5V66iCM4xpoXjLPi
	 VKgRvGpHuxh+YTU5sF1bTgizbPSx9mEryhWjDIDmYvkezyLdcAsNdomVTccSP6lgjNE87
	 nLdj/JXu4oiUuxoC0m6ij6uXVA0xnCtAEJQTidF6snezicRHD0/6ZVTyqE51kwPh4RA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ufyc6RDb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4769606A32D
	for <linux-cxl@vger.kernel.org>; Fri,  4 Dec 2026 22:46:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4769606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ufyc6RDb
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cddc597d062so869168a12.3
        for <linux-cxl@vger.kernel.org>; Fri, 04 Dec 2026 14:46:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796424363; cv=none;
        d=google.com; s=arc-20260327;
        b=ca7WRr6FR+igIS133RMXD+IEYuGVPB9utUw+EQWbAqPlkEqy8Q38jbNa5xmC6Tsjx7
         GZ2sN0RvYHJNteddmiBmPDvxvn8W20LrMXo0QyTAAWHp7ka/N7Br8s4V30Gh5emwZcsF
         xAKzy56x8mp6fY0FBwsybC/jPKj0Xn+icSWNAlVYRpiLUBN7Kb7pjOTDG2uVL8QRCe6u
         RN7nSR6nNv2dLqY/H62XABxwgd98ZAuYu0LHYdti/Yc+GrKFa7jYwAByzI/AM4/QfcHy
         X88NRjGsmdZ6soPXecAANn/ZeGrvYxeHtNhzCKk4EYqcWinArPO5uhshUL3dF3WHsfO/
         e1vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Q3QddpQzLsKOY77Z9XYRc5QiAPvPTZgavDAIPsPVmgo=;
        fh=A5o5gli67HPbmV+KK6sbmWkBhQDWBZK/JhYWWN9bQko=;
        b=cjGQrhDRimNS+X6QH3fYWwOrsriJbe4YqurXycNUgN39im9IV881f/lkKaXZiXc8zT
         DE4txsqSm22FK/0HgD6oYQZXWfbXAfPSatkD9+JPII3HjrKy0aURNc0jGmu+Z7xUvTJk
         bT4s4g09jpcXzoFJ054XRUMkfL4rdWDBu7/qJ0W8kTHL2oiK/4c9rrOe1KfMqLt//4mY
         Tvm8H+FQlcaATP4b4k9u1jAmHnW1La6WLAj088moMf9Om602no8CvysoMuA6ySUTH3w/
         I2Tfbst+/GqKPam7qeen28FS8HDnf1Fby98lG4N2VBBienou97lQGJOJqem6Dropvlt4
         pxlA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796424363; x=1797029163; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q3QddpQzLsKOY77Z9XYRc5QiAPvPTZgavDAIPsPVmgo=;
        b=Ufyc6RDbzDWoiiQEvqDpYPp2NibKykj1rYL4jEQEiMni/bzCHF5zrMi04Hxfbm6GIB
         RDA6LyYzreiz2CNFtTgN6U6qvMAQiv+5gusS9+dhZZrKsRbWxcoobRglbCEvPExHsUCF
         XAZw6peH7cMFk3wwPOjHMh0+SuqQUtrz9e/ltNvBYngrzw2eK25qHltYXhBLIPDSAZ+k
         Mv0u9F1ET1UMsp3DEvJZRiotFQRu1/5jJ2DH1XIKXg7xo9JBcSel7Jf+sVLgMVJtNQEP
         l3rletAqxMdfxRSeqOQgdrwMA58jtXBEb5iApHw9Dnz5v0VycRflmUYdzmqgjDB7euRN
         2Pkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796424363; x=1797029163;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Q3QddpQzLsKOY77Z9XYRc5QiAPvPTZgavDAIPsPVmgo=;
        b=z6Y8tYAGHS8Z4v8YXP1OyrNr83Q7aa9B0JXFAquVQNw2+v+YkHx35V4GPcDutUoA3z
         speAGnhNcgwjB+CfB706vJCKGSJ1tPmakQNXeaetgpqmnoPZgEUl+oIC7vZmorZmfGgH
         rpeDFwHQkjAeaxigUckadAQzJcfc8iWpb6YWf/hPDs36lr0wcUXxSX9TiwYUSurh3PlC
         KHdpJSaiIGdqDMF0NMn8HjmwmMBgbUhD7zVNEgF3wJVY6xDEqPH87+3w7ZedXfuPMSva
         Awf2qvBJdtOk9RraVmG5sNRniFT+RWq3Qp6jmcj32voAXxXg5FAbeWEE8mTE7r4PqF20
         B6aw==
X-Forwarded-Encrypted: i=1; AL+hErGxSf03tfL4AN+MJlLxll7ybd2miPLQdnf14yo+vY5UFCwtugm90ml2ATPRqjqPkS/1hUb9/GWCJ/s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/yQ39yZt5/f0vCUtox87cqkdqa2pdngiBkwtRVQgik3l6fjJhT
	t+ckOOHjIProlb+uV2TcKNMk/nnvRsC3xITyyZANl2f3iWwTJaATkP8KlPIBUdlqkWRsLC7Fz3i
	DnZg4uyRImgYzIOTc+gdxvLeYUm22/yY=
X-Gm-Gg: AZFdTZcjBCkcbi9Ogj+llQJW1sCHLJ3WgRbduxIvphHsm1yCbW31V/tghcb4RoqbQan
	NN5GJwdDwdGvby1ZAX6KhWY2y8peVB0n1IlNxnN6viO5fJvVGvExq2OfpCQS30iBAgS5Mlcpi9o
	cquHoBaQhVC8tMi5I0XySJ7LCYZrARsl+PHfJTey5DOTibziNzHA+7PZBLztnHnbjE3H1CQNpvr
	xw9brFjHRgD3EaaFos7mUOVFz3oVoLiMRkUfmOMCnruOI6f+DHn/r1BfElCWJCYlDn1P5R+fLR3
	YKqz4qlNFhCIWa7HCVkPcxgZc2+HqG+awHlZanrrPDFwaGyFnKwdXBcdRXQR2Iz80sNfzn7Igzk
	AL1/0RdZK9Rd4EQLoOnqmk6wRLAsjGaVgFtZGOKA=
X-Received: by 2002:a05:6a21:3282:b0:40a:50b3:f8a9 with SMTP id
 adf61e73a8af0-4156174435fmr3611387637.14.1796424362997; Fri, 04 Dec 2026
 14:46:02 -0800 (PST)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204125028.540278-1-unsung0317@gmail.com> <20261204205645.xzbzx5eg5ngfx7sp@offworld>
In-Reply-To: <20261204205645.xzbzx5eg5ngfx7sp@offworld>
From: us l <unsung0317@gmail.com>
Date: Sat, 5 Dec 2026 07:45:51 +0900
X-Gm-Features: Aa3M54pb0_CXqbIkgLCC0cNzSIDEF-ZBvcCu8Rum0odWJ6wyGp8n6hHT1GLIlxs
Message-ID: <CAKKLb67=FjQxBzZBt+5a-_gBUWQ9sHAw-a9VpMkBc1VS+P_A1Q@mail.gmail.com>
Subject: Re: [PATCH 0/2] cxl/memdev: Fix firmware upload with a background
 Activate FW
To: Davidlohr Bueso <dave@stgolabs.net>
Cc: Jonathan Cameron <jic23@kernel.org>, Dave Jiang <dave.jiang@intel.com>, 
	Alison Schofield <alison.schofield@intel.com>, Vishal Verma <vishal.l.verma@intel.com>, 
	Dan Williams <djbw@kernel.org>, Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>, 
	Richard Cheng <icheng@nvidia.com>, linux-cxl@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Davidlohr,

That makes sense, and I agree it belongs in the spec rather than in
another ad hoc timeout. I don't have a device that runs Activate FW in
the background either. I was going by 8.2.10.3.3 not distinguishing
online from offline there, but that alone isn't a good reason to add a
wait to the driver.

I'll drop patch 1. Patch 2 doesn't add any timeout. It only reports
-ETIMEDOUT from Transfer FW or Activate FW as "timeout" instead of
"hw-error", since the device may still finish. Would you be OK with
that one on its own?

I'll also hold off on online activation until the spec covers the
activation time. Thanks for the ECN draft, by the way.

Thanks,
Unsung
