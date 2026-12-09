Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858254;
	b=u9Bh53ZhK1WoTJonzCfq+4pQ09s4k0XPq35WNHR5OnL0vjTrYgFmdhj3+qSXhjJ8W+hy
	 R9wvfsb5JdccEGbjUPPE28VlGcU3saaN93EAM510qjGEMBGV6x0CqindBowhpWFy3IBXT
	 /Vvhg2U+d7/0tI09cLZG0g6ibaGlEBXJAE6c5JtKR/no8WkX4fz0Eh0qB2DlzG1j7Lz+5
	 GBjEi39IJ4pRNrA/27KVVyfNTsUXPmQY4dSTXV7xefbNe7qYQHK1JKDrBS7vUoydmhrUa
	 L9Kix4QT9cXPlhwHhquQhFITfmGD/tH/d28auvv6O6z5uhTC5XD2fcSYadRHwHnb4XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h/Amdc7l2yn40DSyQuOXrjHbIHHAVCt70dqO0Vaw/L4=;
	b=GrdBB0mI7jsr5P9M/Wf3xd4gn/kgZd+oGsi+LCEEcj4jdZAJpIOAETLWLR0AdHL6KCw+
	 QOhiHy8EIVrYRtnugVZk/PjtR5owFhsn2oSc50EkNU7irjLQ0YZbpxpxSJlmNEjwduTOh
	 umimDNUSPPCT5CpDr1Jl1pStV2pjL7BlPioOByH9KPsg9t7UgnJERUU3fOtwyGI5IaD74
	 d2Q+cHUApIxvD6qfW6bTNDCWIcMruWT4d3DymRM2TuqT1P007w/u9ETlKbiM7uyZsVKxp
	 pwY5r5b8Z4+pBCapgthptejhEJC01NJB/6M4xZW3H/9AIxBCH6kCsLbEZ6lBjasEI2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QSZg7Ay1;
	arc=none smtp.remote-ip=74.125.224.130
Received: from mail-yx2-f2.google.com (mail-yx2-f2.google.com [74.125.224.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E891606A323
	for <linux-cxl@vger.kernel.org>; Wed,  9 Dec 2026 23:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E891606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QSZg7Ay1
Received: by mail-yx2-f2.google.com with SMTP id 00721157ae682-8b74e870988so5087b3.0
        for <linux-cxl@vger.kernel.org>; Wed, 09 Dec 2026 15:17:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796858253; x=1797463053; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h/Amdc7l2yn40DSyQuOXrjHbIHHAVCt70dqO0Vaw/L4=;
        b=QSZg7Ay1azjb3zgrkxi4Jtaoi9dUoBeaqDLP47khCjvHyqaHQFnkIdLhwDwQjSDoa5
         EB4wnq8hl2Ji+WrZ78iEf9TXsSKWc5dsmGL7gaSfE3SwDgvDc9QRPEKedHfyczPlxdMc
         381sq7CkAagTARh4U93wcQdLqxpsU1VDwmnsl6pcGPaKsoYZEgN+CkNdK5YZ+AWLpWFB
         hqcmtlHlySA10MVGjheTnq712ExMM4scZ1Jxo3Kj95bztwkT6NMcrR4WbxyOaP8Q8RKe
         Si7L3OcPtlOlzY7k610T2tShqJMyy2Qm4HGUHN9wm48xAGlciU9mgeJKzFqmdUhnNYH4
         rwWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858253; x=1797463053;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h/Amdc7l2yn40DSyQuOXrjHbIHHAVCt70dqO0Vaw/L4=;
        b=SIFpVdE6yYB3wLjRxMXAtQFIsy2ks2I98ZzjKvFvmvNCHZChXUWE8shFyoaUuRMo4k
         9Ms+1bht/LSmNJt6v9O3yIhNQFskVQd+6mae5xtjG0h2o+IsnA+u79rPSD+pYtKthS3O
         4jyP9Rfyu1fejXN9w2T0CA2Zs4EK2i/e1v1c6YwEcXzr2oPamzSObOMiI5rMrWsKU0zB
         CNAdQpOrLmCkUZjIyJX9nNYXf70JWiNumoWN6xJ2yM0grifwuC5w0He1hUsCtY0k2leG
         2qr7L49X3ON8fr17hhkOUeIcsMFin0etuMC/f5iQ2ZDXCavRIaMuyDjtI2i3K0fwH05Y
         eoQw==
X-Forwarded-Encrypted: i=1; AL+hErH1+gfLixsNvwtC8ZPuRlKhKXadgVeQfr0ynwtN7Sw4bQfi60obJ3JC5nUgxONppEzTHI48kP2lA3c=@vger.kernel.org
X-Gm-Message-State: APuU4Z+bL4avX9hn22FQbllnW5uhs3unjF8NlBBmq8abpnS5cx6YqfpT
	PfDlMfRy/G5IxXSlHCwTsXAKokYf/9WNcCEqrUnCLTC9Q38Of1bB/TA=
X-Gm-Gg: AZFdTZeSt+RimJpR4yaK38e57sgzVNoUSoTZDI2rI4+V6ZfcdAB216R9kfgIZ6sR6PZ
	EZsJTaOaAhJ2giv75y1fD7da0GXmtlGnEu4Dbz09DFJrzlHTpw1stJ0FPWeV1acZe89gXb0ng6c
	hh0kYOqPDV0TGyJPT+ttGOFFExq7oIJLN/CMi3cQXPzB+07UzwfrM5KTREsHBUQXLn9aPVXdV9b
	wmCZpq/4c4cfeUfT5FBwmWLwFTQ4f1jwNrgkc4bbuGRnaPlZtNNZ2il7HA1LtJ1bxf2naO004ew
	ijec0IRUJzkzZJwInPxwf7dA15hvljqQkr8d6UBlMPf+MHsw/js7CEYio9Uvi8ZSosbJHKpiDcH
	iEUWmUIwTSGjEBFeVeNtHK6E1ywZNmLC9lN5vfLCPXcQVm+eA26R5m+9RKAnfkHKQElIveaBlhx
	tCYoD/pyts4QJmvru/XJYc8KTg2RSenOZpG3+2GMEvM/LpBfmsSCmEOWsh2Y4cEBDanvxu5Ek8+
	ZLMGpQFhyyytwu6gUHhPztANhYQZ7R9y3djShQsItAOVTd7L23rYWEf7NwnK9fyAkF+KzdCdUZH
	JXFM4Gxp4yY6C3DTeX4ZpMwcArQ67hoAT9pduiOH+O5g7qYunX0rCDdmjqmVmtG3MKX93BU=
X-Received: by 2002:a05:690c:e3ef:b0:8b0:d646:95ae with SMTP id 00721157ae682-8b735a49126mr16599697b3.18.1796858253191;
        Wed, 09 Dec 2026 15:17:33 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:9881:7b8:66b4:e3c])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73664d40esm16157477b3.7.2026.12.09.15.17.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 15:17:32 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Kunwu Chan <kunwu.chan@gmail.com>,
	Lian Wang <lianux.mm@gmail.com>,
	David Rientjes <rientjes@google.com>,
	Fan Ni <nifan.cxl@gmail.com>,
	Akinobu Mita <akinobu.mita@gmail.com>,
	Andrew Paniakin <apanyaki@amazon.com>,
	Frank van der Linden <fvdl@google.com>,
	Gregory Price <gourry@gourry.net>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Raghavendra K T <rkodsara@amd.com>,
	Bharata B Rao <bharata@amd.com>,
	Wei Xu <weixugc@google.com>,
	Xuezheng Chu <xuezhengchu@huawei.com>,
	Yiannis Nikolakopoulos <yiannis@zptcorp.com>,
	Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	damon@lists.linux.dev
Subject: Re: [Linux Memory Hotness and Promotion] Notes from December 3, 2026
Date: Wed,  9 Dec 2026 15:17:29 -0800
Message-ID: <20261209231729.96509-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209062805.92250-1-sj@kernel.org>
References: <d229982e-2d9e-6a05-daea-935c39ecb350@google.com> <20261209054944.88433-1-ravis.opensrc@gmail.com> <20261209062805.92250-1-sj@kernel.org>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue,  8 Dec 2026 22:28:04 -0800, SJ Park wrote:
> So I'd suggest you to continue prototyping and RFC implementations
> of the extensions for you, without waiting for milestone 2, as
> needed.  Nonetheless I'd suggest to develope non-RFC versions
> after milestone 2, on top of the infrastructure that will be
> delivered by the milestone 2.

Hi SJ,

Thanks for the clear sequencing. I will follow and review the
remaining milestone-2 patches as they land, and plan the non-RFC
hardware-sampler versions on top of that infrastructure once it is
in, with the open points from [1] in mind.

Thanks,
Ravi

[1] https://lore.kernel.org/20261126020416.87656-1-sj@kernel.org/
