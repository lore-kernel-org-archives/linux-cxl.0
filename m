Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530112;
	b=Q6y7NFgVQXPzI0A9a2Cw4+8E4NmE4cNm5gPlLRVgVDNWQu3jtXp8iDUc4cDaHakpNJYD
	 P8Gub15tgWaAUryUeh7k8k9+hZVPgIwyft1dNMXtKDyy0UzDIerQ4+s1ZQjeOEv/FfIyj
	 6nplw27S2JaAMnHp+rnqZFz7Tb2u4ZizANzQWe9njfN6nJW2qqYddOLF+cX+hTZ8y8oUu
	 lhChHPbgPf/+11bOhH62v2RKUgK7BwJ2XpZop7Rud784o47ILb0m19oRsdeFSO088gQP3
	 Hlzht/89DPMT+oHOxyUv9Q4wMZmHC0WnR82xQkzgu5epLZSC5tL8DASO3d2JlSCYXhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ki8+0vew3fTjfgYjmTCtPwH5R8IuXZTM0rqM4UYxEec=;
	b=rRwMzSsjwROgX2AUeH66YfiHZmZACBgpXbVvLllV6NX3dQLOyEJOsX2FT2m6nKLYxdA9
	 NiFOwRZzUnxvZaCD8+ixgMr5Gc1V4TeI1cTTPYPVuwjY1VZkA1HaO6+BlBL2WTik8z9N0
	 P3x2nzL/zq7/VGE4zFXBY78F1OYJYO08kFrfrBRWUx12spqcgXYpYKaT5XPcgO9BFeBtL
	 qN2eBFZ278NhHBRkFjDB4pmDBHyPGmKXD80YCnIa2x/xXT2/JZNk2ZysDXMQOEDF/Nm39
	 TOvdAf55QVjYBZlJgVk1EWeCxnrcaLoAhw7OH/DewRWPJ4wZ6oKcjHOdKVfbFAMwgTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U1n0COhy;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7371C606A329
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 17:55:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7371C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U1n0COhy
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so946594a91.1
        for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 09:55:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797530112; x=1798134912; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ki8+0vew3fTjfgYjmTCtPwH5R8IuXZTM0rqM4UYxEec=;
        b=U1n0COhytx5+4jySyX8zhbx4RS3iK17x5PE7Je9Lq+MuTHh9SY3cQxgiVd1EQYHhNu
         weuDcLQvRy6KEFGYOFJE6JvvAo6BWplhWD0UKXTvdeBLOvANbHxsGnHUTreeifJzwRgo
         /EX8an8Bnolt1aKKkJK4vutnPuMBaDRvvPGXvN23qa8PYDMTTagfYp+tzMYk4akHDkPR
         3absiMwHGNeMVs+qfM7j45G508r7sa9sxk7tF7zB1pSQ54YO4n5FGLZchrjltVDIvbHX
         oj4bYzAaNtdg5BAisrnpAu4KusRy4/a0+DuSWJ7aQ3pmUXzUNvsp5oyJbsHjQp5b+sAS
         Rc1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530112; x=1798134912;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ki8+0vew3fTjfgYjmTCtPwH5R8IuXZTM0rqM4UYxEec=;
        b=qM0Y+tiQqcdR51y1r74hk4zZqnTwX0s61t7B+qFpiQiWMcZRmmnGkkyUQBBlhYzFDl
         7f1PagGC6aqK+w3HuO3pgw/8h93IhzkdBUrf9CELAm3Um/K9UgCAtUPzYvTotP5NfexV
         7C9L0Flz2tgIeKsEj9qMcjTnveu4V9xX5MtCjfd/gd8OPAJ5UjfxkaF0O844LOm41ro3
         a2sSfWyu8ZXbvCFRAuW7dsAcMUx/WZrieqOC2PfajkuJP75VQpyUD/c8T8MIP2qKb3hz
         xUTmQf12e4dVwzSI2ztEOOHNgmcyF4NUcL3tUkuBPx5GeCvL3A04PZEupUIXgl3sYp8O
         QlRw==
X-Forwarded-Encrypted: i=1; AL+hErEgnaj5gqewaU2r+KRB39uG3tFMru3j0h1bLFiDRJQbjGakuyjBoJv2LTmQnIVfKxaq2xMDvRU/1oM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEet7cPwGo3ow3I+dP6Rz1BTxieR8NfCOTU7K26EttwqPbc5c3
	aHNKNdfD2bs3Fc8r7lOGz1kgM4tOlOEkLdiHAhDNTYliRvT0HiWzItApRif1E9uTy2zZSpqqht9
	GvAHd449KBOLy7wa+BssAj7ZSuphsfXrGUA==
X-Received: from pjha21.prod.google.com ([2002:a17:90a:4815:b0:3b1:cec2:5b9])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:35d2:b0:3b3:b750:d2ed with SMTP id 98e67ed59e1d1-3b96fad1254mr2064077a91.8.1797530111578;
 Thu, 17 Dec 2026 09:55:11 -0800 (PST)
Date: Thu, 17 Dec 2026 17:55:10 +0000
In-Reply-To: <20261215024813.710553-1-yangyongxin@kylinos.cn>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215024813.710553-1-yangyongxin@kylinos.cn>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217175511.1114308-1-rathodpriyank@google.com>
Subject: Re: [PATCH v12] cxl/core: Create EINJ debugfs files when EINJ is initialized
From: Priyank Rathod <rathodpriyank@google.com>
To: Yongxin Yang <yangyongxin@kylinos.cn>
Cc: Davidlohr Bueso <dave@stgolabs.net>, Jonathan Cameron <jic23@kernel.org>, 
	Dave Jiang <dave.jiang@intel.com>, Alison Schofield <alison.schofield@intel.com>, 
	Vishal Verma <vishal.l.verma@intel.com>, Ira Weiny <iweiny@kernel.org>, 
	Dan Williams <djbw@kernel.org>, "Rafael J . Wysocki" <rafael@kernel.org>, Richard Cheng <icheng@nvidia.com>, 
	Tony Luck <tony.luck@intel.com>, Borislav Petkov <bp@alien8.de>, Hanjun Guo <guohanjun@huawei.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Shuai Xue <xueshuai@linux.alibaba.com>, 
	Len Brown <lenb@kernel.org>, Li Ming <ming.li@zohomail.com>, 
	Robert Richter <rrichter@amd.com>, Ben Cheatham <benjamin.cheatham@amd.com>, linux-cxl@vger.kernel.org, 
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Yongxin,

On Tue, 15 Dec 2026 10:48:13 +0800, Yongxin Yang wrote:
> With cxl_core built in, cxl_core_init() runs at subsys_initcall and
> einj_init() at device_initcall, so the is_initialized() check there
> always reads false and einj_types is never created.

Looks good to me =E2=80=94 splitting the readiness handoff under
einj_cxl_ready_lock cleanly handles the built-in init ordering without
racing on dport teardown or module unload. One tiny nit: moving
debugfs_lookup() below the RCH/root-port check in
cxl_debugfs_create_dport_dir() would skip unnecessary lookups on switch
ports, though either way works.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
