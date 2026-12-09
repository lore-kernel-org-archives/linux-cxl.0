Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849436;
	b=a5sJ1f/YiR7bAE3FylBR5BP9rpO4hu8d8FVo8BmHsB2B70HG7n6oLccDK+I9IKWlFWkV
	 LZmy48nYhh4F8HJ4E4m+tlgvE5okWrUs0+6RPT0A0nADBMjnmygEXxrAELVfNPFxHvO43
	 8uMGU0qVd1Fow3GNA5rTzucMhSnZCMMqcCsl2lTR+yivZxfiEYoK5pQZAoG+0DVwkm7PX
	 aSXjnEalLvWEJhXprbaTBEzRPGht6AupQ6rAkErmUo9FBLPHE5XbvtIMRY5CeKbYuWCkU
	 GvPLQIXjQdnjkTsKy8NUhGw6S4/iNkTkxXq1gJ1lk0XS0KgVBJDomWSjberSNmGOw5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=29otjhiY1Zm84ynEaqnY0r3G10kGgykgRzwN1Ehvawk=;
	b=aMLeKTECDrLDHIn7MHwfVrBxIKGCvyqG/QNlIoqoNwXumGHiEbcpIJnOj7JRsAp3Py8F
	 5P+PMK89pZbgXTcIioakUSxXjr1gTTsZcj8gNF4t7CVIyByYXi2hlAny2R+SAER3dYGTI
	 RIUx2sUxVQ8q91gEYB5eVgdqxHOG5hTFN5KuZByR03BwWj6EIlInDo51wXhTyYjAhjlfs
	 /Uj4FKEjcbjL5aiL1Qn+R3PRVNRLizo8QPfh8YruN7YjLj+dlQt7eKWyyJxlbrfQrZCik
	 mZpdTGqMrFOJ9wwVT1xQekRZ6aa7ox4sfXLjvs+NyIRUM/Sr007sE1cd9W2Ephx/vTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zFc1pSy8;
	arc=none smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53489606A33C
	for <linux-cxl@vger.kernel.org>; Wed,  9 Dec 2026 20:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53489606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zFc1pSy8
Received: by mail-yx2-f11.google.com with SMTP id 00721157ae682-8b731e992daso2441127b3.0
        for <linux-cxl@vger.kernel.org>; Wed, 09 Dec 2026 12:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849435; x=1797454235; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=29otjhiY1Zm84ynEaqnY0r3G10kGgykgRzwN1Ehvawk=;
        b=zFc1pSy8Di7cLDO/6srJxeXhDBA+hoTjMlr82lioScPMoO9njHtMXf7iZpMcwafc7o
         ZDo2NHms1NqgKHHcX2pHMmc/IK597FuL/+mJiHZMsVjiczZeRX2jhuFzf/TyLy2cH/OO
         jAdiJJUAdwqNXtMYS14a3IZJ4ENEZxDhc6F78C3b9Vk41BFdel9f5GTbbl+6wJgZRvzO
         V1/HIS7w0eTjmT2n99/ML+pfXp/84knT17Jr2JzRpYnYBcOMk/6cA93SRjsn02/ljEH3
         IGq0uCzjQsxZGTl1HeXLZikKbbe3BzYX5elLh5gBLG5YQG7oOAZTVq8OoojCC6UyhTIl
         +GZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849435; x=1797454235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=29otjhiY1Zm84ynEaqnY0r3G10kGgykgRzwN1Ehvawk=;
        b=T2bMB67B5y+FIkAQDlVvno7uUVmzndBZpGQ8Y1yJNnQ8YoUrbkhKLOD/dOeDWBycZA
         s+V3dINdyWpzQf+pq/6DKzplyvmOTnVc37AxEtOniFcqdj/MWgKZuktNAmUbua6CFUpk
         /XsQB4N0K7oPsCd+46SwJwvkUFmo70D4Mf+Lfbh3Uy7QCVeWmGe3AEFugk2WBLbUbf73
         d9lsYnBo8KcXoSP80PC5g9ABLx2T0OjNDi0WGsgVKcXGsM9VFMV85dDcsUMZiOX1ygYl
         Fj1eIQfryEssgxX6Td4YgYyGm8Sa2JGf9shes7iSA5Ei9xarNvAV+cEUzcXWSlRkRlWF
         npiA==
X-Forwarded-Encrypted: i=1; AL+hErGvtnSb+kPTLZAKlxJDZ788Ixs4i1cpmGruRXa8ZjCH8iKcdx/KxMyBCXKPR1ye2j+bvGkto2RYrrc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MKMDP89AJyWimtE+ez88yUlD0lpFCcxCIjk106Gtn02eHxO/N
	Hb/oGN5j2l6Wow4vjqwuK0ilrOQe6yYgA/r3NI3u6ZwGaQ94IPhVSvo=
X-Gm-Gg: AZFdTZfm8N+UmDMm37OqnPQ5hk5j9BbLXKrsic84aEpVV48BhbP5qVZACRkahRMKu8i
	gts44bSJVVXYBvIP45HUGYzTTyEU6tjtUUh/8RbtobDIz11mLKopXzW/KMONyew5ToD+vaniKLT
	lKSSDpJV1ndA8edM/SZz5qwtAQMGaBKNXNu5GAVPuc42jn0tXImkRi3wMKaOAPfkvrbXnQQcFb9
	aMKLPfoBG6xwn/aTP6NZMBzp2tT1lwbHYWxGP284LvsGQ6Uz2rFs7HmkZYKcHVi1fQYybOJOngP
	4ZyJdMYU7bDikM8PNnDWLAbpEe6GxHUhqocrSiQgV8gyoKjQUoQe01TpK/2Fu+GdAnydbQV38yY
	6GeJ6GI32Wzq0/jauYdjofpQF1u0fMZcwPaTrbD9lCKoi5tJ5xBHS6oeHkpHcjwEUTszg+oiBXa
	L8WKzjYo5vfXQyn1RU/YCkOvPLbtYbnbgl1yv/WtcRP/fhISLDieBgM4G6dV77UJy4ywTPAtCjk
	U1ZblMt2SE1b/tj95P+4aou9jfe3ZTelQqB0fkb2CT/ui96bsnMkdoiMuw7xFt1RWqa5Ovt1QRb
	yIbqeLcGSvAx4JbkMjP5di0iJT3Xj52lU1b4dazmsBVS3bzk5yPeUy25SnwX6mFC8rGikg==
X-Received: by 2002:a05:690c:5716:b0:8b4:a76a:f628 with SMTP id 00721157ae682-8b735aa5fcbmr14556667b3.20.1796849435340;
        Wed, 09 Dec 2026 12:50:35 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:9881:7b8:66b4:e3c])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366dec83sm15029727b3.36.2026.12.09.12.50.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 12:50:34 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: Davidlohr Bueso <dave@stgolabs.net>
Cc: SJ Park <sj@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Kunwu Chan <kunwu.chan@gmail.com>,
	Lian Wang <lianux.mm@gmail.com>,
	David Rientjes <rientjes@google.com>,
	Fan Ni <nifan.cxl@gmail.com>,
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
Date: Wed,  9 Dec 2026 12:50:32 -0800
Message-ID: <20261209205032.95343-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209153911.ri6bt5hhdmnetwu3@offworld>
References: <d229982e-2d9e-6a05-daea-935c39ecb350@google.com> <20261209054944.88433-1-ravis.opensrc@gmail.com> <20261209153911.ri6bt5hhdmnetwu3@offworld>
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

Hi Davidlohr,

On Wed, 9 Dec 2026 07:39:11 -0800, Davidlohr Bueso wrote:
> What changes in my approach is is underneath the hardware control
> (config, enable, hotlist read, interrupt) is split out of the PMU
> into a small per-instance core, and the PMU becomes one user of
> it. Then other kind of user is an in-kernel client, which gets
> the hot units as HPA ranges with the count the device reported
> for each.

Thank you for walking through the design in detail. Keeping perf
AUX available for userspace there keeps the perf record path open
for CHMU in the same way it is for SPE today.

> My series has a DPA range to HPA ranges helper in cxl/region that
> does this in process context; it would fit on the drain side of
> your path as well afaict.

That looks like what the cxl_hmu_dpa_window() path needs; I will
have a proper look at it once your RFC is up.

Looking forward to the series.

Thanks,
Ravi
