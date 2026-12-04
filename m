Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392683;
	b=fovebMFZIXl/BTNxEKCHDvoyUjbTEp//4k0o7LCfnLNjh9jhnPsuy0Senc6tB2dZjJms
	 XVIHgA3Jg5vUi1gdn6xFZ5sEQ0WsLo7xlvZ6Nd1vuv7whuoxmYZZosn8VOgMM0BEcPBaG
	 wt2xO22FkAqg1cToT1Bnru8peBJX9Q+PR+eDUYgdQJd7i92hvd9LKqj0tZw/wttHZPxHp
	 PZbUR831uEwLc10DinSX6ls4ka8fEJGRqEj1ycXR5eQFNYAIaJ8FNvyPw6SiwizlSHlmN
	 JfCPBBriWPDGvoP1YJiEH0B6+OIoVN59l1BWtWrktMLBfs6RVe6V3/K1ofJY7fVY20w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=O0B4FqWa6vE42BcoRuqUDZjCKP+W7CZbq96kBh64pRg=;
	b=gItqPE53roCNw+kwQ4eq8HF8OlNsWWsH14RWEqJqFBZZZ0uX25mVrd2W94f2Itc90AFp
	 IEKGT4g2T2KBe/CADrmw6FOSxoTatG2Dv0pNmbX+y6IEYRCkeSBHUDCOkharqVKK33Sar
	 TC7NLVna89e1TtrjRUimcmtwbOf+PtLl5M3AysLiI5RORlVZTe5z+RKrdt2VohQakECBp
	 yTzF6+LZYpqA2FmcHeNeTKHx5hsIFqAfRIf6L2KqDXKOpZ0AmfQJHktmWQI13eZvXn8mB
	 NSx2d/SR2RDaR2VvTcFUVUVMYb+sCkv3H6CV2vwh6V7zgNPpnKAXFuvgaE9tvt+ZX0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZlccMe0;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15CFF606A682
	for <linux-cxl@vger.kernel.org>; Fri,  4 Dec 2026 13:58:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15CFF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZlccMe0
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b5a6f2f27fso501295b3a.3
        for <linux-cxl@vger.kernel.org>; Fri, 04 Dec 2026 05:58:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796392681; x=1796997481; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O0B4FqWa6vE42BcoRuqUDZjCKP+W7CZbq96kBh64pRg=;
        b=fZlccMe0l2C51FrqtafuFV/k9ZzpkBQNkzHMQ1YTzI/0AyrXgpQsjbq5u9ldx3/xpl
         y4M7H9krZGl9Dwxdc+6EZHr4iajnTUzeplS4jVaXbehACxxpytpXFvvLSOa0/eFOEBL+
         27zXL22rQrvCG9URBWiafzQ7c05uB/aNvGqQBaLwqJDhb0+1+E7B8e2C0RXtPSUXfO65
         U0in+j2vuUW20Au9nIKHKkdc+p0je2h7xMQtfw8a0kyZNf7spkgiORcqBwlr5D186oCo
         r+kgnSE7VUJCNrbdJo5Y4c431b/i9h4Oo7Tj6uhz9wo+gCv8EgV4E5xF0xL2pY5sATgA
         VXTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392681; x=1796997481;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O0B4FqWa6vE42BcoRuqUDZjCKP+W7CZbq96kBh64pRg=;
        b=DHMj5kSrSZx2/BJm7NchPQ5A3RaJaianZ6Pw1GQj9yWOnnfuh1AUUW/C6ACDiLNku5
         F1oQBvNF7u7DYITTZWWM+1XW9uYRMe31TbQ871dV9XxJNU9rOTEeP7NCZrj4hf44CNom
         W0U9mpFZv/D6fgFLmh4++Jiy7dQE7eJ67Nnx+z6U4J4k7UaEYZRuQagHVSfSwNsBU81p
         hIXjSRyg4O2wLqs0sSnNkeg/I/no5FAjlxAbOXYgQqdMEdwQ0ZwXkzO4W5+MJNquxdyz
         1re2LdtowbiHNMkhqv64KKZXoRKmVZXnEHpURbHVE1Llba2UZDixU+aEm+XeAVt7czg+
         SgEA==
X-Gm-Message-State: APuU4Z+6qh05Hoy+69fWSlwT20GRVfifIEkLgr0ue+UnQKcMl+lv3Svj
	P96xr0yjAFddvU8wVaScMb6CgPVHWhoL3gdmKyORhjcTaOFTidabkwvwFP/JKmDW
X-Gm-Gg: AZFdTZdkv1VHr00G072uhBw+LdF+Nz7wqL1oOm174jy8D+DlkPN1po/BrvBm/SM/i+c
	4go9BciYzNqA7gUZ32kvj8GrijYpP7etFBjWCdzZH8Lx2XSQXoyVOITWxagCK6i1Eok8yl+gyyh
	1VzTf436WFAEW2/zjOCBjFha1eZyvROhjxcL8rRspxoTT13cVV34Wvwu3zMvvZk3E32cKyvsm+e
	SwOz4LY7s1BSGEfXs5G1wiIZP+PsqidXW/hWYAdVMr+YlLdpqPhSeb7S0XSKvZb5JugiKYymAIE
	0asJDMQNd2PA/NfoSOxqiEy4gqwsYqqeLZxMrV02G9Ks70upF180wCy9fa5/s3XU2GG/+Sy3ij0
	SaakpjcNBsRnDl5wnCTYdGmjHTcVe0HV2pDb0AlB8/GAoJ2UpQ8PS5xYQj6kLxPPB/ivMESMW2i
	XRRx0JuRIH28zNFcOsPLnpvkSCfF7/rqE3DozyLiBn+SAUm4o9azsfleDZOvJxyyClOBgCfph8d
	6OOLF0KIHQ5er0VFHlyN2yQuwWLEBOs7vONc5RY8yfAe4aURLYWokxWC+JCwczgyqsPduCELq9l
	jRKOFjIPxp3Hn6yUaO7Y9i28rrncrUhNv+aFsSjjD+Nr
X-Received: by 2002:a05:6a00:ab86:b0:8dc:85d4:56b with SMTP id d2e1a72fcca58-8de2deefbc5mr2230527b3a.38.1796392681240;
        Fri, 04 Dec 2026 05:58:01 -0800 (PST)
Received: from localhost.localdomain ([121.134.184.225])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1388210asm1532296b3a.53.2026.12.04.05.57.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:58:00 -0800 (PST)
From: Unsung Lee <unsung0317@gmail.com>
To: linux-cxl@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dan Williams <djbw@kernel.org>,
	Ira Weiny <iweiny@kernel.org>,
	Li Ming <ming.li@zohomail.com>,
	Richard Cheng <icheng@nvidia.com>,
	Ben Cheatham <benjamin.cheatham@amd.com>,
	Unsung Lee <unsung0317@gmail.com>
Subject: [PATCH v2 0/2] cxl: Fail region creation for a root decoder without a CXL window
Date: Fri,  4 Dec 2026 22:57:52 +0900
Message-Id: <20261204135754.639574-1-unsung0317@gmail.com>
X-Mailer: git-send-email 2.34.1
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

When add_cxl_resources() trims or removes a CXL window, the window's
root decoder stays registered without a resource, and creating a region
under it oopses. Patch 1 rejects region creation for such a decoder and
logs the decoder when it is left unpaired. Patch 2 corrects the
add_cxl_resources() kernel-doc.

On the kernel-doc question: the trimmed tail is not usable, and has not
been since pair_cxl_resource() was added in 0f157c7fa1a0, because a
root decoder is only paired with a window that covers its whole HPA
range. Making the tail usable would need a different pairing and HPA
allocation, which is beyond this fix, so patch 2 changes the comment to
match the code.

Changes since v1:
- Shortened the commit message; setup details moved below --- (Alison)
- dev_dbg() for a root decoder left without a window (Alison)
- New patch 2 for the kernel-doc (Alison)
- Rebased on cxl/next 5ee57f66c2

Test details are below the --- line in patch 1.

An AI coding assistant was used to analyze the bug, draft changelogs,
and automate the QEMU testing. I reviewed the text and the results.

v1: https://lore.kernel.org/linux-cxl/20261121105714.1542859-1-unsung0317@gmail.com/

Unsung Lee (2):
  cxl/region: Fail region creation for a root decoder without a CXL
    window
  cxl/acpi: Correct the add_cxl_resources() kernel-doc on a trimmed
    window

 drivers/cxl/acpi.c        | 18 ++++++++++++++----
 drivers/cxl/core/region.c |  2 +-
 2 files changed, 15 insertions(+), 5 deletions(-)


base-commit: 5ee57f66c2cc4565b35967ef64a02de2df1fe0ab
-- 
2.34.1

