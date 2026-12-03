Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796286055;
	b=tt71VD3uxndTUsInTjAXaN6pMw0fOOE6JUgVUNmXBvVb2qdRScx6I+HtJICiQ62oBLGl
	 YKCElVe6AH/wWF83gr1kGyWNui97s0Voa2Vij3NH2PY7RLkS82TlnUeFs1k/L6sSwvpf5
	 EWDfzkdRUBcmCRMnFDTxYkdVNhuECFoU60ILr7VfUXlFb1J/QYEqutQX874Gs8Oe/i0iP
	 71hS3S9ZmIafCk6oaxE8AV2ajLftNZ0Ard1JkljotGrzYX+ULCTCxb2UKwiY8Erq9tpqN
	 QDdwSTulqUcfpXpeQ0KQcl31311bbmb28ng3U+kf+q1cMCOevVgtTUb460iW1lUMfyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Q3AZPhaRkxp40taiJ/xUrgblcLhmdWJ1OfMPeySsInY=;
	b=ZWckAaP5JB/MopGcmNWr2MIbR2oYHk+F9as8CxQuNDb/Ql/VvzHOf8uKAoNw6kjq2j0S
	 CvQKKjT4EYhL/UTg3UL+fqMsLYdhcGa7hsVjqaYtnLUcs460iGQcQsiRFSDlVzzeqEeOB
	 PvXlj+ApRFstkwkRmbmxPB1bLd+VsPzcpO18x13UfThF0KOj5E2IjkzxJ+jyhll1fZmqe
	 ooNHrvi9uInMluamhjUrkRoqKoRHTtVVwv+xP8cbRGd1tvIN+/ONUUv5U1rdB2A2OpxL3
	 tMaq6m1jRsaHwL0c9hQh43kK6KP8yHmUbkkrHZiOEV+4uTiU79jPW7ASczxZ3mBYbxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0YCF+hOc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24CC6606A322
	for <linux-cxl@vger.kernel.org>; Thu,  3 Dec 2026 08:20:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24CC6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0YCF+hOc
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f037bc348dso110000785ad.0
        for <linux-cxl@vger.kernel.org>; Thu, 03 Dec 2026 00:20:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796286054; cv=none;
        d=google.com; s=arc-20260327;
        b=Wpn0KVucawgbdprY2RbP6pPNr7dDgUUc0LLBySYugOeT1hXllaPIaT25Ka/q2qsaSG
         jlM1d8ionruFlp4GujB1eHdpYRy1/Aqw+jFFFRqVUMtiezD7e58lTNa54RCaCAt2gch0
         By9T4XB0t87wRkkiu8YMblYCG6zOUcyN37O/G826Ij6jQyH9h3qkP66Ak0OJRu2y9AzM
         6C14inX5mg5gv92Wj3xGeslmOPgxP2zePJ34/FtqTQuTDyFM+hrtzR7YHdTAd9Y7moVt
         XbAxaHQ7zHIFKOaLDhTEgmLR2D9BbNBGng8ggL+0V/8pKTqTIAAGffJ/tK6Ax4hRXTVI
         Pjzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Q3AZPhaRkxp40taiJ/xUrgblcLhmdWJ1OfMPeySsInY=;
        fh=El7qGVFDMWPXxfJbDVQOMC8EPy8RGKn06lQfwK0+mB0=;
        b=A4ue0s0LeO2gjZRrg0E7sqp66Mz0NPy1VKXLLuFshwxRc0UsBq/CN8dEYl1jcixbmZ
         78eRuk77oK02OKEb/pdwfRkf9TDjcR7JdrUEeCCAYTiL5h02FsdbLFk+vY/2qk1DIy2k
         nJFrozUeN7As3SHPiMxoKMS0sNI7s1zkc5hBXi6B3h+EbXQL+YEFDSyF0/NDkjxJ9qxK
         XwwQ0PZspg7jR+Cf0OhWqEtnSlMd1SSFSmq/gRh+DRE/PJRmbXCu5pfjXFsZknUIGE1U
         VXdk9CxypHULJecy8Q4mUpUTvdgOWO/g0oBGg5L+s85+EZ6kTpW/ttZcPVHNtDzHtZHE
         WzNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796286054; x=1796890854; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q3AZPhaRkxp40taiJ/xUrgblcLhmdWJ1OfMPeySsInY=;
        b=0YCF+hOc+yeOzPlZ7ou/mmDdUdvECjfybSkHo864lHJHJmSFsjhKcZfFU0hGmVlXsL
         Ign5gDDHQ5f/KDcPLePuyVokMnODk+G0uuhEgpWDTwDNkqIbwT4ApUHnBtwin/6qShgO
         0yWHpU2QVOnw5ggcztNsyEFUdFi27ScryvAv4H6mYcfZNIEyJLKH+ukXunOl4Hs18vou
         ONooLFUqbQe/1TpgEQALdRW4sbWNc3AS0+X1k0fngGg8toGX/SS6AneKR8h/pwq4/Vf/
         LQvGu9tfY+wewp08lci97JKwHZqFx+8+o9qBEMi0Y4SwKqRq44pT61lYVoqLrVmKrBVG
         ersg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796286054; x=1796890854;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Q3AZPhaRkxp40taiJ/xUrgblcLhmdWJ1OfMPeySsInY=;
        b=est1DB6u5ml7X1FV0JYg6koQSUU/JXX7xjJZ8huHfpNbvEWvaQX7cB0sF0aC82PyXq
         D2uRcWecnk2OAMKafeT4QyNpouOHzDsrzEKPHUWtiV6PxA3ow6JPVqn/zxuGBfuMmiRm
         YwyNeR++ZRb8Df04JkczHixgY9nOg6nIkNiBw8jOfz7Hax8vQ37FNFOvHIIhI/RFWsvT
         +SMAbW711pxg0MgZeE0K1g6x60pCg0HZdI/gM1niStqoLp1AV1KReV7tpRye60IuhPVp
         5Xtyq8VzeUa8gRqgkPHMPfAvzW84Pbtm42ZiK7u0oAd1y/t8zZ4j1eybtemIQDePyueU
         oFcQ==
X-Gm-Message-State: APuU4Z9v5/OLODSCOrkyJu3RYPIqI32iMr8Y1WAFEZVcA294Bo0jwhXa
	DZm3NEX5UuBBHtoIIzh1tvKLqVnQTPQU/M1iXarhPz8QNSw9rKtBOxzSkrQO/WxJZToAsYxBXY0
	Fnb4TwyVfN84PqezOl+t2zrWc0B+LqkHQAn6P0kXcdGTPurc=
X-Gm-Gg: AZFdTZfHOmxjeG5+/SjWWiqeAXxTbJ4bBymv90iQDYyAnc55Jt5fgHw7Sb7nlzluKDo
	0hcdNBYZj+25eKlcLhLuVxcpsu1X5as1paRv9pdkkniugjOzHeS9Pczx2Tycu4QQ0N1kxxp9nE8
	sOnXjP0UIDQwQlXaUtK14BQke/GSDUP4Fpg+PF+NdVK1i7JT16wLxaFF+bqWdid6LFxF0KXxT4z
	oyXJ/JRphF+rXyn30w1eZoqVUzv/RdApcUqtGB6GXj7/lL7VAJeGs/PJr7YzAL7HL0/Z03IAKBC
	DzwadeDi3cN+PE8k+587mKEZoZtX19IaiDijm4pVExv9CptM+SFTpGJ9jJQ1jmJ0swwnityym1N
	bZBUp93P1IaJ+dZLEx36iIxwPzqv6uzXt0iJU4M7VhsVwZOxWYrqsog3qBX4=
X-Received: by 2002:a17:90a:e705:b0:3a0:9640:803a with SMTP id
 98e67ed59e1d1-3b41c7e118emr43890677a91.5.1796286054241; Thu, 03 Dec 2026
 00:20:54 -0800 (PST)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <av9cAB4OckjjCQF_@aschofie-mobl2.lan> <20261203080856.214351-1-seven.yi.lee@gmail.com>
In-Reply-To: <20261203080856.214351-1-seven.yi.lee@gmail.com>
From: Yee Li <seven.yi.lee@gmail.com>
Date: Thu, 3 Dec 2026 16:20:18 +0800
X-Gm-Features: Aa3M54oR6kVbhVXFQ8TTt9uoznVIZMixqtM1lZ9c0ThDSBlVeCcFMLCdCMr8YpY
Message-ID: <CALX8JfSwEYVtkiPm9Sce_UyRTmLYxiOkRwXOGq8gor_NTDPK4Q@mail.gmail.com>
Subject: Re: [ndctl PATCH v2] cxl/filter: reject trailing characters in identifiers
To: nvdimm@lists.linux.dev
Cc: linux-cxl@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Sorry, this CXL patch was threaded here by mistake.  Please ignore
