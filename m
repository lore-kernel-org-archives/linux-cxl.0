Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796820940;
	b=kQjZoRst76qnbFcouWgeMj/3DNfO5jEkNwFiMpN9UA81BDmg4kXlntbYb2PRlDRhYAi5
	 PAM6yL9SsRlUnDtQUDBkkmnJ75VSqrU1K44Sta1j4hqF8jji+3U1rw3hF3W1NuQHTBzWR
	 fkwUZ4ZO3qCm6qmnbruLOG4rjZmy6XuwMxVKYNZDCdrHyVdtzIVTuLOg2Jh7Qx034/k5y
	 0JpevtbpScr2LFgscopKGn+XjTfnNwQyhAwduz5Soy+hyFxD0XCxwO48hJbl6lLrzWWUs
	 yknKzTwsd/Je/ZJgUi3w5z1GQDJn7KnidM0uPsPydJEOY54u6MusNY2XLWxz6ckSGew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=kIgtMfSk3goYUyGlg+8dT2ez1Gp0KLm8ChL+cgJKh/s=;
	b=muH2fF+Dq7NrzRCp1GjAr9axSP5i3Kxl5lk0mbEtDXoU/ae0IeaZhKJyJlPr02YfqiL0
	 U3Yz0KBCjAY8Hg0K37vccO1nFu5FO46Rt664J8//3sHAdMCMxrFaIGuHvDlBBmvnqQ0KF
	 1dz2uGxrGciQD+lzV/r0M822ehVQCHQcycFZfWhBft5MXxIBYSKts5wf5pkUrtz11fnwC
	 MAFq7ZKwL3nItwnrWOvOxLDpQm3vvQlXuxG5zWOmwb3z7wFhfm02OBAiAPUEGk7MK32zr
	 mm7Z/CQyALsEUT9f6hU4bYsCy9AU0jU1DoD7EmAMCN6RgexQy9F0v3uZCfNzBQDeytA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A+rHBwkZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F52606A31D
	for <linux-cxl@vger.kernel.org>; Wed,  9 Dec 2026 12:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6F52606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A+rHBwkZ
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8b2382bf051so487288b3a.3
        for <linux-cxl@vger.kernel.org>; Wed, 09 Dec 2026 04:55:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796820939; cv=none;
        d=google.com; s=arc-20260327;
        b=ESxa+Wgbgcjw2ykfEnxcPgUIf4rOM1ENpiQ0x7EDrwRQYIMI3ooa+PD2/QofHHbExw
         jpfKn7cPomSdI2PTO/O2/WYAislMzcbnYc4ka3yT9RFdWszjhIc6NGXlPFha7Qj6iHN7
         x8BBxMrlpme5meKDgnMvT/OV3AZ5trqT4Y757B7vtH5osWwHxfbhiW4WIJ/UPBdJjEC7
         JK5HqMCTeJqqvKRvsVbA8fa56+DaShHZ9OmBC1xItdjOxqR1jpdxPDsR3kwSoR/tyJHf
         gXBDeolfXUqTFSc4k0WT8Bk5wMlLxUzzajLW8g6alogVI5vEpacDC8m8WaDaU6+oJ2Xr
         0bGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=kIgtMfSk3goYUyGlg+8dT2ez1Gp0KLm8ChL+cgJKh/s=;
        fh=PXCw45OXghhJ3AJC31MNn+Ve0x7euJ0zoL03wKkN/4E=;
        b=VJEgqf4L4h1D4xRAANlS4hBAFlyX2D42UPQ5+HenqL0lWuyaAOD0g3JFd/4W8z8v+j
         HF9UVFXK69twN30yZ+0bq8AzEniIhv7JDHhDCDFv5eSP139KQLGYazicCxz5Lqz+wuKl
         LOlkgXfZoYF+5M0Rj/j0whoO5B2bReZq4Sp1QVvU+S8hRfK0bKx7i/XTisP4HBkcI43c
         w1DprbL2c9llw0twOoj/bdmVjx7GO+8dmriUK6O7dDTDddgbkDNAKVFuQHGS9XmbJm4V
         UPKJ0+vv30eDhVSU/zx4ov2dP0/6BwYr1Emsp4eYagHYX4udXhIeEDpCrpUfDwbztfmC
         kH0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820939; x=1797425739; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kIgtMfSk3goYUyGlg+8dT2ez1Gp0KLm8ChL+cgJKh/s=;
        b=A+rHBwkZ3xpMEbbC6cWWQylk4tmLBRQg4k12AAVImKPBBNM2urcYtmJQ6d8QzqxwCA
         UJ3jpr1+dm8U7eLRIlLyTGg9fcmOAgVFPcfBvZprXRZDX/LPtiKCBIFSGegMWX73E3Uo
         yjAc8CAlKgqRRs5N8/hAg2hy9XWwmFQ7RhbFQk0p/ZgUgciYs4RKUo/QGAmzyghQFW0B
         iO+DuX/BJA5aKx+B1NmMl9Fs2p2qkbapNrPB3C8nHKzw1nPqc7N7X4+L7ZOoGET00gbT
         j5xdnsKNk6vpIJUMjyNE7SbgUjfVmUakuIcvY+CHFQ67FQKIUfJleDXhxf3iDKVivf2y
         90xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820939; x=1797425739;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kIgtMfSk3goYUyGlg+8dT2ez1Gp0KLm8ChL+cgJKh/s=;
        b=Xln5fMJN2LSKU3IhQs8EX8LcUStkFzMUIWFX6r0BLDq/IhjYO1Wa9x2TwUpBpHBwwf
         5QHSpb1jr0qigalBEy+cJWOpXGYZ6JYrBxhWHi8BdWzGMoGt1usRNwTL4MKRV1kIcEaw
         P78NjBNXRjLYJT7utg5yZVdJ8jgz7TIN5LFZn5Jwp0Ty0uZNcvXBCvGGtki1fc3uT5H4
         bphVU4tj2M7qQpDP7IrjJfOvPxCakots8I9t2ALtYn2PwdyPMy+xGVlLdDyUfSMfm544
         pbWtDtIgg3dhZ83t0FtQJvD0lBE6L8POgAshensYqMD5GmlPSy5p70RgJQE3vr0x1Bdo
         oIDw==
X-Gm-Message-State: AB4q+uHDv4fGad/Li97eNEtWMj9b97QOOxjB0sy8fWJYIc7V0u/67Ak4
	IaxvZsWupXNoL8t8ZVqhaBFT5b0pRJJxkWeI5zoaVtU6Q8X9NIHUT3xMl7U7bEEgnOIKNfy9X/T
	1f1RyZpXdXc07wBBFu0tva4TM21z+msNEgSTe9ug=
X-Gm-Gg: AZFdTZfWzQ7CUEXitO5Kb+F3xnwmkdhVJZGgU+me4f3rOhTnEjnRtxOCbvrQURl3OuS
	bWUyGByHk+kaKPVNnXaJZa4Up+qhUWnlLOpeGIyU10pTUxvDnmF7b4oV+oZirwdmGPJnMRfOLOm
	8O2KNdHi/1vX0XI+6RqFOeel5fVv/gnx47CjOO413D/nR27wrQPeLVTNiN4wkWNILx9OitrUSuc
	TZbWnALV7ymJwrY/p6z9ZE54HRXVxyf24xExrX2fND3cWt4/ZQweYtMuRAWK/uE0qfrIYF8nAfU
	NCdPHrxzFRWHst3m9WPF1XmX/s74HIcjxhDsG8A+ceCzlaVNCde6ZSaHCZtfiroTIR/W2vwije5
	tGjXGFa7P4H+eQiJDxuLVb6P6/sbAu6j13Bgp5l/0GpkVSeZMoj/XoDJFeBVx
X-Received: by 2002:a05:6a00:4b54:b0:8a0:1dab:fd50 with SMTP id
 d2e1a72fcca58-8e4feffd747mr2944979b3a.20.1796820938903; Wed, 09 Dec 2026
 04:55:38 -0800 (PST)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208081927.11259-1-unsung0317@gmail.com> <20261208191441.3c31196e@jic23-hlaptop>
In-Reply-To: <20261208191441.3c31196e@jic23-hlaptop>
From: us l <unsung0317@gmail.com>
Date: Wed, 9 Dec 2026 21:55:27 +0900
X-Gm-Features: Aa3M54pp2_YAodRrwKN02LRGJELTt9CILEko5ZRNVtOIyjedBXAEQM4uSoKrTTU
Message-ID: <CAKKLb64Jd4y9yFETK3m9u2957QPk+Ur1nLNExNnkJ8WsZzer-w@mail.gmail.com>
Subject: Re: [PATCH v2] cxl/memdev: Report a firmware upload timeout as such
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-cxl@vger.kernel.org, dave@stgolabs.net, dave.jiang@intel.com, 
	alison.schofield@intel.com, vishal.l.verma@intel.com, djbw@kernel.org, 
	iweiny@kernel.org, ming.li@zohomail.com, icheng@nvidia.com
Content-Type: text/plain; charset="UTF-8"

>> When Transfer FW times out, the device may still complete it, yet the
>> upload reports read-write-error. Report timeout instead.
>
> Seems reasonable but is there anything we can add as to what the
> tooling above this sees?   Are we dealing with an error print from
> cxl tool or something more substantial?  Either way seems worth
> improving this, just a question of whether it counts as a fix that
> needs to move quick or a nice useability improvement.

Nothing more substantial. cxl update-firmware does not read the
fw_upload error attribute, so only memX/firmware/memX/error changes,
from "transferring:read-write-error" to "transferring:timeout". So a
usability improvement rather than an urgent fix.

> I'm confused.  If the patch is changing activate FW it should be mentioned.

Agreed, sorry. I'll follow Davidlohr's answer: either mention Activate
FW in the changelog or drop that hunk.

Thanks,
Unsung
