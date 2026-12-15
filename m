Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356653;
	b=1skIfYzK0GYawmHURs+670mLBuCxLmK1ypA7LyroMI6DL2gL5j6nUkn1Nq2si1l9yxaO
	 FkR1sI6BpRrMvjEo/qCbXANWkSRZ6c+9aGEhVe/7EpCKjJWFaJFlqjz/ld0Oxzrqux0uQ
	 8aAFoes74603eKBHzCdwY8U+ANv6FFfA5WMSfcKIiOLxADm9FUrPa61XA4GyFBXToffKw
	 xPO2b3QHlHnPb3Dft2suyni6INtiBtjH9ur0myqVh+jj+Ndz0WMCFd2HFqi09SWBEgDQ0
	 1Vn4ur8/JIoEVIXzSgnBHNaM9LMb+814ZF10tPCG8UbjZqz4REQy8rj8eATPgRis0fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=J/gU7Z0ZztW4wlE3aAwjOqHTiQa3OfT3hYVe+qxzRxU=;
	b=3QqY/0dl818t5fsPzuTIdpFHI9XjUnnCYI7vKpySOAozQG086E9FNYGAyc7jmfSKoMOj
	 s5MIFwf1WKuESohkGhTaJGDpytz6cl93Kvia2rThff8t/BUrxrOKqHoclegCTGT8p+gBo
	 BSMKkxja7K9kOUxzoh9IgGSfFWm40mknt0qbP5Tsw2tcqELnbBlBWZboIJwLS0byrjCow
	 A+hjahN9ltDdk8M9Qa+aU2cDnWLl2g2f5JQE+7KPK6oq8tHIJ4COINgvycW9KxbtAavYo
	 UeMM3SdxR7SXf/uCDgeNcianlgydamNQCcK0Kn6g5GieKwr8l9hteqMYMw98LZBRgTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b="U/NN866Z";
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EED8606A33C
	for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 17:44:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EED8606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=U/NN866Z
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55f19d45cf4so10493251cf.0
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 09:44:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797356647; x=1797961447; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=J/gU7Z0ZztW4wlE3aAwjOqHTiQa3OfT3hYVe+qxzRxU=;
        b=U/NN866ZwPqfBrHLOQAdRfPj+4dSfF+JxNEZNTXDgKaUjGMK2tglnJb1Y0b5xTXXZP
         wCVN5021GT1z1xI3P19OlsQ+A3bbWN2oItOHOA1ysPL6GOV2Uq34w9Mn8zrAssohyxEp
         teZOgiV6MfZGsJ3dQf16nlPgHxBgejdvHMNB0fgxErnrYvMQLu0HMt2GBLV+i7uAqpFU
         8vTYBncciShh/3p4RrhBZjFsnhhtTZjyMJQ3wNnVuFUXwCk6c8+eySUYOE69qtxD4WvT
         DA3NpcJefI8IeH2i7XDwhcFrxJGPqjJFBAbKpfhXdKVxThKukaFFnaq1E4S/DiEHM/ql
         HAsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797356647; x=1797961447;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=J/gU7Z0ZztW4wlE3aAwjOqHTiQa3OfT3hYVe+qxzRxU=;
        b=GN+2+I5XUe3MIUZzoUqLjEr1aSmAmP938U8c75z2gs9UQOHhX3Ww/yGrO6vejF8mmh
         RVQ0vGXG2Sv82KaWohW/DgwEWikx9yIkOPfSNg0GF2ldpHSI5YzsXs8w3Nc6lgNj+SDL
         5yW/JENUwN0zr3YL7FThUUhb0UiisqecVcS8/ESWrlvI8HKwt3fnrHvPqeyalb/5BfHI
         tr/OmZy66GCJuUadeg3vG4Q7nGrwJ2TS19JNveNgDCF/enTHV+dQteIv0K0N9xAp+Ana
         4qCOXy6I02Ut3r/alT7hI0CaeAySfegZVQW/S60wrrmDXYkLbaN3/+RMxCT6ye/aD0ih
         LB9w==
X-Forwarded-Encrypted: i=1; AL+hErFk7NJ2m4fGOO8DvF6MxkpZehwdYUVfwZmISspdGPousPh+KDEaUzJ+YMWzEZtOy9CpAXer/h764to=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/KE3Hg/8zQTaiuKMWD0jG8HomVSBVjZbsfGSEyvtf+kHnVwjb
	E7386DJz8hfS8VJEhfi9waL7ueRSd9YYp4aRnCno0FqTveniT4XijXV19x3tAS5J/LA=
X-Gm-Gg: AZFdTZdD+lbCx3aJCowNjSanR8yxDgoTnNQBMv6i2dDp03jg4Z9dTE2ufsYSjiBQhP3
	I+uP3ui6l9vaa96pQPSl5bszcha6aSiSgTHDx4DPUxUcm72TbI+NLsgs2D9lbp16P4wNmANEiX4
	1+3aDzr3s2DZeM7mAn84Eh+Kh9VXy1VZjUYWfcRS62cywmdLwON5G9xiYk+mRfnavjfmrhev3jf
	rY8f+lwsKGtL6kIJDz27HZ5Siw67g+clS9WiVuCDeoKf1NRu3xq4m8URF5P3sduw9ACbrQzBJxF
	H0QFe08yIxh/ijMDXJP3j2UsZYhV9EHpG2ddOTstDgLA21Sqv5T6JFI6QPLS6jnEBqe7wpj5Cki
	ircKItUnIZyzUJ44/qp5IsfthEkkv/6Lc0mHWCP5F3KeZolXjfR+85Eeevbs0PgbnPxb03eWPv5
	8a38dA0ZU2BUycmjetzeoLq3VpYk06vVCTVSCfquJn1wO0MqrqupWvv+Deyx7f4O6kLJdunZks4
	l3c+DT8/GO9ePyEwZqHkJJ52dABpdTMfLn9icyDqVQw5khZXlAqSZH/WkUk+KgUUksCDDKEzcQX
	cIvtNMMN4Em8v/9IPyOl4Eq4qbaeGgGWXb5Fd1jLGOtyPtOCuJJnWT9//yFjBdpiIKlwRRlEF8C
	eUycpGw==
X-Received: by 2002:a05:622a:1a86:b0:533:1038:ad50 with SMTP id d75a77b69052e-5603dd2bc65mr1746231cf.45.1797356647228;
        Tue, 15 Dec 2026 09:44:07 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56033122d27sm16263081cf.4.2026.12.15.09.44.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:44:06 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Subject: [ndctl PATCH v2 0/3] libdaxctl: check the zone of onlined memory
 blocks
Date: Tue, 15 Dec 2026 12:43:54 -0500
Message-Id: <20261215-libdaxctl-check-the-zone-of-onlined-memo-v2-0-c7d888523365@gourry.net>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWOsW7DIBRFfwW9Oc8yD2qwp1ZdOmbIVnWw4Tkmt
 aHCJEoa5d8rp8NdzhnOvcPKOfAKnbhD5ktYQ4rQCdoJcFMfj4zBQyeAamokyRecw+D7qyszuon
 dN5aJ8TdFxjRiinOI7HHhJWHrjbat14NyDewE/GQew/WZ+oToXZk3un87vH/A179fz8OJXdl6m
 xtzWrBMmfvnBWlaRUTaKmkrpVprtamk0qS1VGqboUbXtXk9pnPOtypygcfjD6FeOaHjAAAA
X-Change-ID: 20261215-libdaxctl-check-the-zone-of-onlined-memo-9d7489d4b3c6
To: nvdimm@lists.linux.dev
Cc: Alison Schofield <alison.schofield@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, linux-cxl@vger.kernel.org, 
 "Gregory Price (Meta)" <gourry@gourry.net>
X-Mailer: b4 0.17-dev

The zone scan after onlining is skipped whenever daxctl onlines a block
itself, so blocks another agent onlined into the wrong zone go
unreported (patch 3).  Patches 1 and 2 fix two --no-movable issues that
would turn into false -EBUSY failures once the scan runs: blocks in
ZONE_DMA32, and "online" letting the kernel choose ZONE_MOVABLE.

Changes in v2:
- Count DMA and DMA32 as kernel zones (Alison)
- Use "online_kernel" for --no-movable (Alison)
- Patch 3: shorten the changelog and note the return value change
  (daxctl_memory_online() now returns the number of blocks it onlined);
  fix the stale "not in ZONE_MOVABLE" comment above the zone scan.
  No other code change, Reviewed-by kept

---
Gregory Price (Meta) (3):
      libdaxctl: count DMA and DMA32 as kernel zones in the zone scan
      libdaxctl: online with "online_kernel" for --no-movable
      libdaxctl: check the zone of onlined memory blocks

 daxctl/lib/libdaxctl-private.h |  2 +-
 daxctl/lib/libdaxctl.c         | 31 +++++++++++++++++++++----------
 2 files changed, 22 insertions(+), 11 deletions(-)
---
base-commit: 1a23dd595ab1398b227b9fa359a51a6a8f927984
change-id: 20261215-libdaxctl-check-the-zone-of-onlined-memo-9d7489d4b3c6

Best regards,
--  
Gregory Price (Meta) <gourry@gourry.net>

