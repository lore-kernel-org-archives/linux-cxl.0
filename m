Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797272308;
	b=qKGLtp+DVlP8TBeqoTRt/1PtPkj/yMikVf/3bGYcNAj3xP+OauajY52m67KeBti++52Q
	 NN8wo66LDxX8gfrVltxJc+fg8nVeImECzcbxVst1Zrg0VxlgVTKy9dTpsF8YIyISbVSwg
	 OeNJvPxPkxjbFfPSYDkh+iSv1QoMK4/GlHTw0ILuMjX70+Lxxw2swip0UKRx3/XUjfGfw
	 A+8aPe4Nzt58PaKyHRaFGywk6hLdIU5S4EwrOrbwo0bNJR9GnHh+ThFjaLS8WHjeehbyE
	 aRwaMD96OOFSg4UhSNnQfQvjU3japVZSgmlBdh8znwRjn2FukhHdYlUgPyWuaBf78iQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NRTQZSdQMiLv84qB85COD0/p6qwBWlwCSL+Lb4Ke2X0=;
	b=R7GoBE/dOEqs8e//kHdxdPMqraDpq2thNE/4J4d3sIzs3/5KDcvc25hAf9iabvFbLfW6
	 vW2xQ3hNS8ciCbUJJ9RQXLsd5FyjgdBSy/7G7yLyu7ZwAjeN551W4Q1H/Q666BAXKjd/T
	 mwAIxJjy2oSoY98Qn9AUQ1NSY6a6i6WaJ5mKCJvjkWWEVFuJukm4ugRIxx3Kdto+XCRMe
	 2bKg+1N1GucAZBNA4IrrDG3AnLgKdVTDt74l85qEyeCD3Nr/BVbmT7WHyltzaHv5BNVQU
	 W0lt+RZMcRw42F+9zfem7d/dtC6z1Lk1Gnv+mNqP5IIAX8EgyVz38a4dt3xDa5U+cxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I8YZabhi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE696606A321
	for <linux-cxl@vger.kernel.org>; Mon, 14 Dec 2026 18:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE696606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I8YZabhi
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55c7445cf85so10471cf.1
        for <linux-cxl@vger.kernel.org>; Mon, 14 Dec 2026 10:18:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797272307; cv=none;
        d=google.com; s=arc-20260327;
        b=RfeXG0N+HKNU/wu0rOOo6GtTykPSidVHC+HTBdBRVZ0O0lpi+Ivf84MOHIeQvXKtKp
         CXCRsLMMnXOiHHpMZZol/6MX4nNGlElkLXwdfA7NjwguyffD9mBWVjzNLch7mOrVCwyY
         BXGPgHYthJQ7KEUWwLJw/1FMTk/8KyJ7gsGOQHBlrxWPxKWJ8zR1dyXTro8k6XE7qTEV
         lMaX5nh1QFv2jU++OPP71i96bC0zIPOV+FVmn8UOSy7veNgCZJrOf2lcsgAQ21hwqldq
         2ZUWvAymO4BE9ki1x14C4sT1RB1SV+DUVasf+LViHF8D6KSB9Irt3BwRS6rH4fgJDJ95
         R0Uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NRTQZSdQMiLv84qB85COD0/p6qwBWlwCSL+Lb4Ke2X0=;
        fh=v7LFyxzVOD/+zjJ47/QMqhIG4r3f6UnleKDFL37ZPpM=;
        b=mv0lobOm0aQctzx205lUkbMjiS0LuDGbFd/N0tfsWlobVjSuVM+xLDr2uWHqFR+iXv
         jqZdJG4/1ehzxjxDiM+ykOdiZM9uaB75O+VG2ZqZvBGJBxj8wJitvH5CgrDRBDA9Mwdv
         +7e+pGNXpk3H0z01nHNJg/PM4feUBeoTIWzrV45QjipDX9OGZwdYtV5mVs85lRuIXAf8
         sIFlD91M/mUWl6ydL2a/6PCzvEEBxsG002yoEMGCWGMZ/fZeRw9Kz+Ntxb0PcX5P6nJC
         Ca9hRuBFhhaupc9C659n8+Vcn1wBYLXbnGpCIIGNCm55fHseLwawegz13cwkjLXRTFqB
         2eQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272307; x=1797877107; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NRTQZSdQMiLv84qB85COD0/p6qwBWlwCSL+Lb4Ke2X0=;
        b=I8YZabhiTAu4ZL93CTpox+/p7SoWhjbi7WXVSHYOCS1dqldlrDcp9ucDae3uXk+vP6
         7oiPRJIGHmCiG+8NBaX9OkPjf9bMdh3RL3lq/JeDV1X4IYv3tUnbSpSt4uuaVwSI9XIX
         z0kbgkP9gcf3TjJpGFWXPoWlF4yPy4/gS6SzwZmOBX1vVZv7wiVokIaGKEAxQ6q184A0
         6tFXS1dlIXTz7MBt/ZOBMsp0Z46wREqrPhwu+HfdxeeC4Wks1gGPo7rCevdwVMMEWt5A
         XO1HYyF+4xG/2+U2kdEhAGhC4W/E72sND03RKRgztvE1P8L/mbkO7deAS+OvHkHdvocH
         ct6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272307; x=1797877107;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NRTQZSdQMiLv84qB85COD0/p6qwBWlwCSL+Lb4Ke2X0=;
        b=ArQoWmoZ0pZ5DperNndcHRz4FbKWyW1yyds60NJiWMqP13mAbyavEnRyhB/AlDn3FI
         EYE1FHrOApDF980uRNp+PRNlmrOk/NaQ03nhBEfx0y4aJj+7L36HZkKclrMUXn4dRusJ
         4cv2tTCITHhZEx19oC43jz3AYNi6L/vrX51L+3ixbWFO5zjEcOA1J714LFcMbjEslEtV
         M5J1iDey58rnO59H7bQ9yzfh5Ypk5l7GK2A/kMBA/g2WjPzEcIoGlLJ7Ev5wdAlooD4R
         NvNKcKd1W5l+XC6t7F2ldTSfW0SkNKmcCrHOHOV+18AJY5uNmT9W7Q09hs7dcBcKeBI1
         lZJw==
X-Forwarded-Encrypted: i=1; AL+hErGPVQ3fCBnc/5TnT7q7T6THCJUmZDAbFkm44SpNeOLjBqVIpd5/0Moq1x25ZxelPV2+/xah6iR9AwI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/99qRuUslbZyHf9j0s6RhSlrlE49LMXw943Cz0X1TBjabjPfbd
	nDD4fd4CJSaltGtsoXN/ibaHAtfENj1CMEYANYSPtNpD8j6wbIIyV100ZF3ZLo5HhKupm4O69sN
	dfE/eBFUx05ilB/umHBASyAKVQkEL665/okOL3xx3
X-Gm-Gg: AZFdTZc6Kjn78ZOahgE2mEk6bo7TtGUB+hO0l0Nhs+sGIIdLEaZjPls2ILLGsBVRkAD
	7C6khK9KWIPHgR9zfGEuOKpBlpKazO7LXZFicqcMJo6JncHRHwX6epuUC7bN1k3aBjVPCE7L+e2
	h/10Ue69lBvjsuaosxPwhWTxMFc9Yex47PMqihPY/RuTPaV1t+Ybyj/+cHn4fDbEMAdqYvN9YWG
	7DHj2hBGf14KPqgtzhu8W00sTY400wHXssuqxgJBw/fVRSg36NNw8xkwgfAsIsCrXOpmbwI9gJF
	gWRHHK5h3NLFZ/z9SKyOl/7WAY3ExYFiYHALexlgqlntKguBFu8UdVCrvASlZOHnM9tFLENesYo
	an6FP7Aea35yRPgMuGaPcnJRN+OyALtybtjMV2Jwf4U7omDEP39FkDro5Fe0ptuJjH5R93dU1Rg
	u5SghrHJDr/eDhu8BDLrHDzpR+/dA3DiHAnvyg/KclvSzWV1M=
X-Received: by 2002:a05:622a:2516:b0:534:313:9b4e with SMTP id
 d75a77b69052e-5602f37f410mr121191cf.5.1797272306312; Mon, 14 Dec 2026
 10:18:26 -0800 (PST)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130012354.1894611-1-souravpanda@google.com>
 <20261130012354.1894611-4-souravpanda@google.com> <n46owf63uad6fg6bk5c7c4vgshp53lef4axpffr2u25zzq34rw@ktwndrysdldi>
 <CANruzcTZZhrkmczVD_gEG89odJ7ahBBOZEr_nsd+R+2vyvPJLA@mail.gmail.com> <20261214-punkrock-befruchten-wahlgang-bd0d71b822a2@brauner>
In-Reply-To: <20261214-punkrock-befruchten-wahlgang-bd0d71b822a2@brauner>
From: Sourav Panda <souravpanda@google.com>
Date: Mon, 14 Dec 2026 10:18:15 -0800
X-Gm-Features: Aa3M54qU0SJax-iiARVMTNrJ95TjJzyWW9RUB9VjDdMaG4o3iqsgPsjUC90ay74
Message-ID: <CANruzcRKnGVyHQ+A_hKrvOSstpTALKveT0Z+-_R7=pLREQAyTA@mail.gmail.com>
Subject: Re: [RFC PATCH 3/5] vfs: allow fallocate() on character devices
 implementing ->fallocate()
To: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, djbw@kernel.org, vishal.l.verma@intel.com, 
	dave.jiang@intel.com, alison.schofield@intel.com, 
	pankaj.gupta.linux@gmail.com, mst@redhat.com, jasowangio@gmail.com, 
	eperezma@redhat.com, viro@zeniv.linux.org.uk, iweiny@kernel.org, 
	xuanzhuo@linux.alibaba.com, shuah@kernel.org, david@kernel.org, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 3:38=E2=80=AFAM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> On Mon, Nov 30, 2026 at 10:08:28AM -0800, Sourav Panda wrote:
> > I was trying to keep the errno unchanged for existing character
> > devices, but being consistent with block devices makes more sense.
>
> I'd keep what you had. I'd rather not change the error for all other
> character devices. EOPNOTSUPP might cause userspace to "emulate it" and
> that makes no sense for e.g., a tty.

Gotcha! I just posted v1 yesterday; it diverges from your comment
here, so I will fix that in v2.

https://lore.kernel.org/linux-mm/20261214030448.2826328-6-souravpanda@googl=
e.com/
