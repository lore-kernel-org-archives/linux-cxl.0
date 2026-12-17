Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534972;
	b=FhDw7+CH0BTwzyZ8eFXPAG3boHV49ckt+F+1cqeZOZLMwsus82ZwCGOnDY1XBqzbcO1u
	 QQ3mIWmBN5jswfMrewsCTIdIPc3k0ih3mYXowrdTgQH7hkRaWoJEqG09PMRJEAA0NXkWo
	 IZ2QMNfohTvQ5lL6uwysRSRM0ymO1eMBRuqsLvjObzScjbi7G+DUYP4S7wWLpjhuQbaq5
	 mmkjg+f3yCkMa/uUDg6v3OjZ7spUc8vgY2u7eLsxr/B4XhQ1xerFvoSgD7PL5FsUcC8FP
	 +uSRrxvbjbb4HStpIq3ZySBo91usyEWuIu/63wMMHEA7FmMCIKbwKPWPsaFKhgNPXGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=33u5J41O93/d6gyhXrMrCim79SYEG1RW/rI+bJbXr5g=;
	b=gazzOejDqQjG1q9rOypG9oUNNPuvyOXzF2dRig7snkUNe7oturvYOFc7AxtOPZlFfMBa
	 T0sNMQyDHreIDLA0Jvo0kq9jXu/NrQ4Q3ohT0j3vxI2zQL/zN3mgUXdcOCswZMxFMnpie
	 22bzRdW72Kg/GSDzbA9pq6KNFhqgr+UTBjJ8T3PaDSMBhd7NrWV4r5/QBrmLr+5hctJ8p
	 e2Y2VmeUdcV2xmGppgtDUr+5MB6DVLwzFyUdNEDEZVhLKBfzYa1VVeGWOzuwPTEpm+6Zo
	 447eqaEiKMkcEIVP+Ptz6g6LO21ohquy1ViIt3E//4J2XQkV5GEV1BOwIEOJQY27mgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GdV2VeWr;
	arc=none smtp.remote-ip=209.85.210.197
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E8E606A68E
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 19:16:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3E8E606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GdV2VeWr
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8df6e0c8d9bso711324b3a.2
        for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 11:16:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797534971; x=1798139771; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=33u5J41O93/d6gyhXrMrCim79SYEG1RW/rI+bJbXr5g=;
        b=GdV2VeWrWZ7hTDA5Xg7GJb7dGr6FpNbSoZeiEuzdixWpVz7Xj4rSXUYdyXgxBEO9bT
         pLra2K8QDJuyKlzP5acrKFMXv0HI4b1+uT8MrH+Hq9C2P3FdFrY5PFaroZJf+V2EZVo1
         VepZOYVkGqy6cLBFNCC0IFoV+/bOO5Z+8suSu3BVjIbKPjhoJ74Cqq1h//VjKUfBEj67
         y6aWJDbpQerSS2Pi9KKEWucseuwjH7xx6OCrylQk4lqO8dF6/huVfhO+Akq8bRs+hXkZ
         ZwW4GF7iiUc9TUQFdeICsJRk4F4146/e0J4VciF7nhzDL8ahO+BD9Q4dXD6HTkrqCmR5
         Qm+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534971; x=1798139771;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=33u5J41O93/d6gyhXrMrCim79SYEG1RW/rI+bJbXr5g=;
        b=Xgl1iO73x8f5j01HN+gU3a+OHgXc94gjhUoZp6pJKSApwro5vAykDrO+hJ1Q+5k1wU
         0Ce5XhhrET3ufZPLSfqKjexe1QyIivELt79P0BHOgCA1sqank6+Fqt3t51WA/Tm6SAba
         f7Wsu7ypp/7P10p2fky4DR5DYreMhUCLRkGLYVnQkqzOaxV1MlD/GJMN26YEWJoPadS5
         KyaI4WAgMDujOS05gugeYpD308ikjlS6fG9B3QVCTpgeZzQbhEizJfN0zd3RRddEMqrI
         WP7L1IL2VtgyObEsKat8P9uT5mp26JMyX0Q4FOP2HZEEdFhoGJhOnq/s9vDJ5e+zdukq
         YlNg==
X-Gm-Message-State: AB4q+uETOdMKnScLFMJ3kzkRsOu9byf9ujWLk3DYBV0RbOqx3eTaJ/m+
	Zbsek2lpuTon+LlGWxM366B3nBqFJtlNYkS3ULwNe4YORI1WO7Uo61/HtTx4u2SRYBngQ5M1+9v
	h//OuNRdAEkxNT9OgmPslMQvSbV/2u5BCmQ==
X-Received: from pfbig2.prod.google.com ([2002:a05:6a00:8b82:b0:8e0:a61:6ec7])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:1898:b0:8e3:671d:c37b with SMTP id d2e1a72fcca58-8f210ef0a24mr2195157b3a.34.1797534970873;
 Thu, 17 Dec 2026 11:16:10 -0800 (PST)
Date: Thu, 17 Dec 2026 19:16:10 +0000
In-Reply-To: <20261217092430.1332832-1-huanggaobin23@semi.ac.cn>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217092430.1332832-1-huanggaobin23@semi.ac.cn>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217191610.1479025-1-rathodpriyank@google.com>
Subject: Re: [PATCH] cxl/pmem: release device locks before put_device() in devm_cxl_add_nvdimm()
From: Priyank Rathod <rathodpriyank@google.com>
To: Gaobin Huang <huanggaobin23@semi.ac.cn>
Cc: linux-cxl@vger.kernel.org, dave@stgolabs.net, jic23@kernel.org, 
	dave.jiang@intel.com, alison.schofield@intel.com, vishal@kernel.org, 
	djbw@kernel.org, iweiny@kernel.org, ming.li@zohomail.com, icheng@nvidia.com, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Gaobin,

On Thu, 17 Dec 2026 17:24:30 +0800, Gaobin Huang wrote:
> Commit 96a1fd0d84b1 ("cxl: Fix race of nvdimm_bus object when creating
> nvdimm objects") added two function-scoped guard(device) declarations
> in devm_cxl_add_nvdimm():

Tightening the lock scope fixes the put_device(&cxl_nvb->dev)
unlock-after-free, though keeping `goto err_alloc` / `goto err` inside
`scoped_guard()` still mixes `goto` with cleanup.h guards, which
include/linux/cleanup.h explicitly advises against. Factoring the
locked registration block into a small helper (or dropping the gotos)
would keep the cleanup order clean and avoid repeating the 96a1fd0d84b1
pattern.

Thanks,
Priyank
