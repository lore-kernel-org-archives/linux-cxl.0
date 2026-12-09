Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795390;
	b=UzUMnFCcFyYjWnobhZ9wnk1Vvp5FWOBwCgcXtSuanVtnu/3OwKow3s6pPJZzQdCN9CBV
	 J3hZtD5vte6SOTJcMvHutcCK94kkB8bf8Ateu0u1FlO297R98Hex4rXuX6EY4jqvUizzd
	 LcEdR5ZVYbdIsMqKby9RF5VeioaHocfLhD0VEEPV7OZzr8CrmOdgqJnA07aVlxZjSrNG9
	 KCPaz+CbMevfFc/nLLSJsXB07YyBZqczBLizx3XhWILzQK3SBBZnpFzqdFeTgGAPKa/KW
	 XOR07kgdJ17w8B/bOA6V5xTXwdo5iCT4TyQ8kU9deNU8cU0ThIwmRAiofIdppsY2N+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dWXzdyD5P7o6YY2HOnXa13jDK9zR/18fPzyOw4ScQdk=;
	b=f1AXInWmsF4MOswqFN4MziynEIsS9i1LZQ9MwVvaUkECBkR/mLQ0x2nFfN+TvxsoIl/d
	 Ngg1xydJ6RiMf9rQ/R3E7i6Mmj10XkVnYVHA6PEMqPsa6YcffePeWP9jch6Ql1+6Ixai/
	 9MqbW1tj+KDQhhVS1yLubI7ovBsA1Xoaia0m4Q78NN2ro0vEoy8cBfsFREhNoQglDpbQd
	 01o1byL0W5Ee8tzIEAJNKWpuNmW9/7pVKaNg8VHxnh9woa89pQSGvR957vkAj4lSRpVtX
	 zMb0hMywYGP+yj/4hnSxLDHr/oIgUcR0J5r3ogTEW+slvuKgugcGVFC3op5Cb9WUUaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qnli1AH8;
	arc=none smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4198F606A68A
	for <linux-cxl@vger.kernel.org>; Wed,  9 Dec 2026 05:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4198F606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qnli1AH8
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-67a51292ce3so160496d50.0
        for <linux-cxl@vger.kernel.org>; Tue, 08 Dec 2026 21:49:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796795388; x=1797400188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dWXzdyD5P7o6YY2HOnXa13jDK9zR/18fPzyOw4ScQdk=;
        b=qnli1AH8yvTirX9mZ5/TdJDPyiF8psNAIL+ZBiqk8pC3Ji6fOU7Qq/pvcgyPyxn2h6
         ZJ63ZtZDPYFrH1ce91CZZbC2m3edbLhg5V0+gYyNpXL2e6WIVSnTVjsTxNWkzZYNc8h5
         Fz2r6DeJiksQCNZqjBQXREy9RPfC1i46oovUEqDtkmVQVMvp/0JoFYogpU5QKvwam+VP
         JSyqhumIBpkuQRzFXfwZsrIbbX8IabiX7vxNvgDOnprcAC+2swDHbS4gzGwLOLKMhOtd
         j/CnOu8OP1hqFpcnu2vYHbu9XWyix/FdDJWc1OldosS/EhCeGxOhNwlhhGs5LRWQPIVU
         8v3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796795388; x=1797400188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dWXzdyD5P7o6YY2HOnXa13jDK9zR/18fPzyOw4ScQdk=;
        b=cyqQOj4I0sTWG4VBFDrjX6FOn+5QbWr5hTBPaIBZ2JUnARfH1qvl/0NK6YLiRP/wfJ
         ma37Z1wMDXDbONwKf7tfyskNuLUN1+CPUVLasmbRk8XoBoApeAMfTCe/SLLqf5Dmbl2h
         qLBrZeXf1m7QNcQVnK011cw4Q5ICk5GNYUIHSysIc49vrLV08550avPSoUFF/P60PThr
         y69Fimf+rX78/KDCBK8Ucscaeea2ECZulbL5uOcFoxOjebmWrPlvwaKtTuFP5JzL46l5
         aYf3EtLSEwLezzLlESlq3jkidkeazOHj6BJzLZuSidh6cCW5FT/VEqIFy0mDapZlQe/I
         /TOw==
X-Forwarded-Encrypted: i=1; AL+hErHVlc0kh47PkYHurfixF8aq9mUR9anttiFPkbcLEDvvqczYJmhikgok6tCDvTQV3ooa9R26L36uSSk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mU+TBUn4n0gIGJonkWGyg6FONvC6dr2UD26lnwtsiJgnFXjVE
	pAJRnR4+OxzIoMtDZueslmAhfTLLh+C5fDEjtxDNnj7hEwRKseGFHaA=
X-Gm-Gg: AZFdTZdibc41a3Xoo/mP3KqacQZHIwYoGmtW1OwJZgbwCxvcbjOEPVk613LDy1+RGxm
	EiA2X6EFSRTCTwPrB+rSq+3DuxiJVg4Hq81DN4rpSqzisdQD6BbRJxQ71U7jq+AGKYqCIBPDVwI
	Mc9LOd/qezJhYpt6bkqYWT5heKbtPnV4m1sQT04kPM4cDxYDvGv+8k1Jbmi3mDu0V082s5uxhXz
	9QnWrd89cKzQcxTiI10b54NG/R/p37LH/cIPpbfw0rlmuPI0gyDJZRvr5WUg3NSlUg88pN70EJZ
	6dOkQs1lKG7z8ME4vzkE5X2xPqOEnEYnpSh77UmXZm8f1yA9NSAeor/hBRWIbdXaAReWtVl3Uv2
	2AWz6gk0QCu75/6p0K8XeVM900kidiQfsS85iR9VZiOrvhqhQwIabspaZiunY1wbk+yj3kMNDAx
	ufqh3rzO6F0o+VanaGYDIrYv0WlXN5yUCiXF/+Vg9zKQYTFcPRbcZyJfLsjCGwEBOsll8VtXI2p
	lZ7uOFNFt2LT+4pvu4I/9b/XTzC00yOSJwiqZdgEZY3agXWxjyV/1q2CUk7vShW6Sbd9ngAkqsr
	dvKIveg77CleHbj1DqVNTfIc692Z8J6SGr+4NmRQ/p/3EM8XK1hLcglvpRxC2aH9t7ER8BFm8g=
	=
X-Received: by 2002:a05:690e:1384:b0:67b:f394:1d40 with SMTP id 956f58d0204a3-6802dafa646mr683851d50.50.1796795388220;
        Tue, 08 Dec 2026 21:49:48 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:bc48:7892:6a13:5891])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cb138besm879658d50.22.2026.12.08.21.49.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 21:49:47 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: David Rientjes <rientjes@google.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Kunwu Chan <kunwu.chan@gmail.com>,
	SJ Park <sj@kernel.org>
Cc: Fan Ni <nifan.cxl@gmail.com>,
	Frank van der Linden <fvdl@google.com>,
	Gregory Price <gourry@gourry.net>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Raghavendra K T <rkodsara@amd.com>,
	Bharata B Rao <bharata@amd.com>,
	Wei Xu <weixugc@google.com>,
	Xuezheng Chu <xuezhengchu@huawei.com>,
	Yiannis Nikolakopoulos <yiannis@zptcorp.com>,
	Zi Yan <ziy@nvidia.com>,
	Lian Wang <lianux.mm@gmail.com>,
	linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	damon@lists.linux.dev
Subject: Re: [Linux Memory Hotness and Promotion] Notes from December 3, 2026
Date: Tue,  8 Dec 2026 21:49:44 -0800
Message-ID: <20261209054944.88433-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <d229982e-2d9e-6a05-daea-935c39ecb350@google.com>
References: <d229982e-2d9e-6a05-daea-935c39ecb350@google.com>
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

On Fri, 4 Dec 2026 16:11:12 -0800, David Rientjes wrote:
> Davidlohr provided an update on integrating the CHMU driver with
> DAMON, noting that the CXL portion is complete.

Hi all,

Two questions before the next meeting, so hardware-sampler work
converges on one shape rather than branches.

- Davidlohr, Jonathan: in the CHMU driver you plan to post, does it
  still deliver its records through a perf AUX buffer, as Jonathan's
  driver does [1], or does it move to a different interface? With a
  port of [1], Kunwu and Lian's perf AUX API [3] and Kunwu's DAMON
  AUX backend [6] on top of my DAMON series [2], the reference in
  [4] already delivers CHMU records to DAMON through perf AUX.
  [4] combines those pieces in one kernel tree with QEMU CHMU
  emulation, as a reference the two shapes can be compared against.

- SJ: your plan leaves AMD IBS, Intel PEBS and ARM SPE to milestone
  3 [5]. The user-report series [7] has now landed in mm-unstable.
  Your guidance would help us plan: should the hardware sampler
  work (CHMU, IBS, PEBS and SPE) wait for milestone 1 to land, or
  continue in parallel?

Thanks,
Ravi

[1] https://lore.kernel.org/linux-cxl/20241121101845.1815660-1-Jonathan.Cameron@huawei.com/
[2] https://lore.kernel.org/20261005-damon-perf-rfc-v3-send-2026-10-03-v4-0-b03452e137f3@gmail.com/
[3] https://lore.kernel.org/linux-perf-users/20261009160010.1829642-1-kunwu.chan@gmail.com/
[4] https://github.com/ravis-opensrc/CXL-CHMU
[5] https://lore.kernel.org/20261115205305.99823-1-sj@kernel.org/
[6] https://lore.kernel.org/damon/20260816142222.689624-1-kunwu.chan@linux.dev/
[7] https://lore.kernel.org/20261124153636.91854-1-sj@kernel.org/
