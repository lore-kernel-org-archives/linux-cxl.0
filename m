Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797049166;
	b=ayW5OqIX/uCkAxjbj6rB5Hc5arlUqX47p/O4TbFZ5j8/YOLUayYG84XpvXpyplYxFnb3
	 3YjEhUSCcoeF8mAQH7P94/kCC08YMQETDfLHRTQaZPfRrpaeZ4zMV1qrC9VN3ylqwfx9B
	 GO8AKra2XNHpX5PjT05SDX1aj/qly024yMT40IkeAiGDethMN5jcCrwdzVmPgRvCVqBI7
	 QHpI8+Z0TuNgbgtkYZS8kxAcSF9W0T1EmjI1sQkpempTfVdV3elzMWoJSxWlAB5pmGmLv
	 TSFpigZow/cq+zAGqnjw5a1TsO6n/toF9zC1DT3nyV8XBK+MGSL6W0Mgm851n24SJSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CChjZOTANgUbuA4GGBbNJLFxZkXsBsxgQHmxLqbQL/Q=;
	b=pUdl8KWhqjq83en3F0Szst/j8Nkkc7VwCJUFDrxzW1xSZ4HgJwWBH2rHZ+1s/M/wy8s5
	 qciHrT//K0lIQ6bBzuXb3GipRNnAptq+cvd6s64Hgp2ZskDVKmkwNQ7LQzjB9yTEjg0HJ
	 0YFVNDRV9z3Ha/RyIUO8phUVRF4tOmpWotGWF9L966Qxp986mCDBtoMULV/sMBOlqvlbq
	 6kL6JZzu4NaFZLW8VqCGWcPY3zo0EU+Cr4NgSfQNb6kyTAZgobxecDOE1pjWRzSjxFC2Z
	 CUb7N9JgiiuIZRwDJ6H4DCjeAsXDdVu660wAT/KBGCXEyl8di5xZcdm/TSA74XrxD0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MOAm8MTP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA1E4606A31A
	for <linux-cxl@vger.kernel.org>; Sat, 12 Dec 2026 04:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA1E4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MOAm8MTP
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce14634f546so574735a12.2
        for <linux-cxl@vger.kernel.org>; Fri, 11 Dec 2026 20:19:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797049165; cv=none;
        d=google.com; s=arc-20260327;
        b=p3pD0putk3K4gTA+hBbc3OFES2aRLVTfgxxRMilvx347q+6RsYn92UQL7+8AkDsTsR
         cIWrl0IC/9y/UrXOKMPjym9pVFxknu0Jw3G3DbRRZSsJySedEl4SMOZ4THTNBPMu63Iq
         FX4QC2Gf2TP41O+fjDsyohPXBhub4CoA5YxoCQWgZAmaBW2bkbjSFrdP/0wz3dTmvyVM
         3p+vM44QHDWs5n/MBuYWLe8msEY6/LxdkqULmMp1j9ztQXogOswnTGQqPpOfzzNaqBkh
         WmO70PaaT/PP+uGlC4L7jRmVoXPvxJ+SeCXi5V9Iy3iVjO4/VdYk3O0uETwaFPDSov5a
         bUqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CChjZOTANgUbuA4GGBbNJLFxZkXsBsxgQHmxLqbQL/Q=;
        fh=b5mBkxoiPXEFq4lAdqXX+zsTUGkzqS9pPC6Wtqj4o1Y=;
        b=YG9XdbZQKB94bsMU/kb6M88idzh/UHblG1e2eclilEFPDYg8ytPTXmUeYA9uyDCMSy
         GT7LFWRl0t65OBJUkDtzJd9vPQP+O178d5CAfKPD30rM+ARdem947X7Wsk+JThkd3ETO
         C2X52xBBaly6XXNldeswzaIV/LUd2OYDy3x4Du+qEZ7nA4CVRbrItXo99qWS+6sJraPd
         gsfZazuT9PKSFCj9wwh5M4lr0kx8glR68jbgDKdwYfkfXGGAUYZK0lLGax2kF/+PJUq3
         x4k7TV0r9PrSDCywjytIVlSEw50W6oHDqoPqT2RdjnKnISLwatRLPXsg1rwu3EM1Dilv
         X0gw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797049165; x=1797653965; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CChjZOTANgUbuA4GGBbNJLFxZkXsBsxgQHmxLqbQL/Q=;
        b=MOAm8MTPKvzHxCmA7AB1NtI+5A6Twv+r8yDfqgA8U4WWULmbDlOmNvCfmUrfxfHeDt
         bjsfiug9POzvkp8EOLQlbTXjooWVaj6DH2Ve/r2adLneBtFT+vUwI9a9MdQv91l1U9VT
         btzBZcyvAE96lnqPQH6IKw9i1pLJ5li9YmzkxwSL+HHmDYPkmIJnrv0ftjYOgC8aihXw
         5jvUXqu9HXnqLkC+McK0csT1Pk9xWt+fEfAVM8qVlA222ECMzL5/xNXgxeobbzxZHmm2
         IYK2XT6qJZoAkMr58GT2/PmsWl15FgAKTYRWLFSuUDU6iPJrOb/Yz+bvmMq0QsQamE8N
         R7sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797049165; x=1797653965;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CChjZOTANgUbuA4GGBbNJLFxZkXsBsxgQHmxLqbQL/Q=;
        b=1gz/jGj29BXN2Wi581CyH/HPzw5peLJmsq0qhyvrLz4FYO/lN6itYkiZk5MK3iIYvj
         G3o1ytP0/RNFyBwZO64nqHpEy+7RRoQT/rztZZNERl3VgdjLJ37/IGKNlIDLqJCgj13Q
         vSbZdpAoJCKO5N0e1BpahYXPLsI+TT27JmNP9WLPvRCipz/k/P8TVyoReMdRT5ywzkxW
         ukRqiG33vBhWqvhu9LhzeoakZIyVJqNs7EEzikpmUKkWop+Tiy/DCafUYB3ruD3axp2P
         ea8Z9ST5WSiZ8X7ddo7RQUCTwWi8YdTsKolUI3jEASn5xz6NsxmV9DY7LuavMhVNIsF3
         dgCg==
X-Forwarded-Encrypted: i=1; AL+hErHPkxjnUWiL3Chc1wMHTbB0x+gKI05D+n0YyPO1MGPWspH2hCChCb/veq7hTiw7J9O/iWThlA1SD9A=@vger.kernel.org
X-Gm-Message-State: APuU4Z+yO9p/kpoGQ+tdC1QmXMWwxdM0Q1z2HmlE5qDF+H1Pg03UNGLC
	zOiZNT5JaYf09SB+F6lujHYId1M5pWsCB2KYCBTQhipSEnkkqu1YBNoi6QmD2jboUpWQfgFgEKq
	2W584Z4RGfN2LwRUUQ6N/bXnRJ+Q3eOX5GuGoBEw=
X-Gm-Gg: AZFdTZf2TYvXt0xtcWZXgipaJtadq45KV7GWDzWZh8mUa23MGW8OT6p68uTFn0BkC3m
	F0L5Dc2VoZInaHB9z5Bl1XQwZ+WFwde++2pyaTBS+qP42QvBFodGeBaKAnqnA12ejI1aKDI/fIJ
	lIKOM3qC1fbuiHWDiFkctIqd6UbZu07Tg9ShxH7g6A8nHj2W/M819jPueTA0cOUjgeAFWDHgJeE
	96Ms3bwHRm+o+U/cj3ys0Wo0oF5cMFlg8k6cDFzEz/TQzHF+De8chR15cM6a/jrAiluyyf3le/B
	SexGenXn0TQz4gBYztXYCrTPk8jRHK3BraGIf3IsQ3nTRSPvaMakLcKeOjK7OVUuvDzMwoKIiZh
	t5tGz/p6LdpU+8+PHiQCFNKEK6qr+oMJNUXNkiOWLN4ASu94zRMkSuYSTc/OM
X-Received: by 2002:a05:6a21:328d:b0:3e1:5858:36c4 with SMTP id
 adf61e73a8af0-422f4038356mr356392637.34.1797049164813; Fri, 11 Dec 2026
 20:19:24 -0800 (PST)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CALX8JfR2cBZtMyX=KJ28mX0r6u2LLUrsiC6xzfNVgAy6811Cyw@mail.gmail.com>
 <20261203082837.238868-1-seven.yi.lee@gmail.com> <axycNedbx0LgH4kg@aschofie-mobl2.lan>
In-Reply-To: <axycNedbx0LgH4kg@aschofie-mobl2.lan>
From: Yee Li <seven.yi.lee@gmail.com>
Date: Sat, 12 Dec 2026 12:18:42 +0800
X-Gm-Features: Aa3M54qWCEDFNjzXK3SDqmHIiDi3UIIZRl6oI_vr60zSL6WUbcPuxTrgFUT6p3c
Message-ID: <CALX8JfQMfQYdd4epzNr6tH66y8wYLmAeMunqWrqY2ocz3vd6=A@mail.gmail.com>
Subject: Re: [ndctl PATCH v2] cxl/filter: reject trailing characters in identifiers
To: Alison Schofield <alison.schofield@intel.com>
Cc: nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Alison=EF=BC=8C

> Thanks for the v2 updates!
>
> Applied to NDCTL pending branch for v86
> https://github.com/pmem/ndctl/commit/58368eb

Thanks.

> In the future, when you send a new version, send it as an entirely new
> email. Do not thread it under the previous version. Adding a link to
> the previous version in the Changelog is helpful.

Got it, thanks for the reminder! Sounds like it follows the same workflow
as Linux kernel patches, so I'll follow that going forward.
