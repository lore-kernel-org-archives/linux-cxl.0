Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389696;
	b=nzKnRLBGBAQ46T2YNmngD+tCHL7m2FyOINlZPMxg8hnhjigE0smDLGCkJPRySUaAtmPa
	 2ShL6mLSUzAD6bHrrLarnhjuvCK5eAArau9cmNQa+GW0LC6fHpvK/R6ljMeR0eGqUBE7R
	 5fEuqhdmM1/QrTzn1aqbj3HIyNgm/Rttd/JzPGNJES+kAUMy0Qpw7MqGewwPG97+ZdI4w
	 Kc/Zm0RNN9O8uuJaS00pA5dCzzWupYfzCsQufjJ1HPBLwN/DxgPyfNlELwjImBQ5TdNPv
	 BXCJ7+E82a2+JKcrY8lhJDKqzGReHm+ZnYwzi8di6nU/Cya+jG5k47O5LGwYDz51Alw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qW7a3dMS/2K0x9lns0j/NAruTS0aZfFt8JnFF3n3sGc=;
	b=ooc6rcVED9bPFvB6237qh0J9LqLj5uGx893nYe3/b30ordt8w61tWFuOud1ZV3sp0pYH
	 VOQS6KC2auqh1uVYV0welf5l9wWGhmxiyNbqLgitp9Hs4brIRdn2yljTAXYYXJB8kQrtk
	 wUKCoILcM57gXcSvx1epc+Mxql7Z+grniejnWKKl4gfCUud9mkaZS6T7COwH5FCK0E6Ys
	 GuJYhgrh043YvkbRlk97oll/pJ/IN4lQQIiwqHx4Cax0w/SYmzOjem8oQJhkp6dqEBeBp
	 y4zP2q62lKH6zRutKPB1ad/4+LNiHlxsseSeE0edfUxyV77PPMLxtgVHCpIBi+ymrIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XV5lnwWD;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60608606A322
	for <linux-cxl@vger.kernel.org>; Fri,  4 Dec 2026 13:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60608606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XV5lnwWD
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce12248de51so410018a12.0
        for <linux-cxl@vger.kernel.org>; Fri, 04 Dec 2026 05:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796389695; x=1796994495; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qW7a3dMS/2K0x9lns0j/NAruTS0aZfFt8JnFF3n3sGc=;
        b=XV5lnwWD23gHnEWPdgxbXlOknGImWhUf2ymCugA0tWpEXk7o6viLwVDIZ0e7aiXo42
         Ot80FLm4ktWiWi1yj0fvms0n8NCjwNZb3hsJT7TM4xh+NS9jilzl5gTQLX2QP4NGcuyl
         Kk5/VrMB8BUWkucxflmSKrP5ByTRUD6ayixOqRtW/dN43g9vb7vN1fUQ4fy5cKxO07rc
         cWCKmoS/ZcYjY/B+YcfN9EJJXwjW13oDDZjE5NjC/++Ka0/y2GZLhUma9JlRElctuEMh
         7sEi7G+D+R0pjXLZIGb/6HTQ+6RjGbuf0HCj9RFFWHEtruifO7RrHmoMLt/UeY/BAuyK
         Yy4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389695; x=1796994495;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qW7a3dMS/2K0x9lns0j/NAruTS0aZfFt8JnFF3n3sGc=;
        b=qAPGYv/IkkzSSI3mWGhZTcnpBauw6BYFX3oZGxJjaCZmes2Lo2XDR04qigFE4nOQ2g
         gGJjkR4+UrGhe0ba43eeVSapXCyOCNTNlRLRaMKVDHCX16fBa3w8Q4VPC818GUcjDzk8
         xg5kt3gh8MK3jQ6Lk90ajtqH27DlFb0MwDGR//QuvQbs/oa77vMzjIu5Fst74102glxV
         nZXOz9Z52lDypVJSMwnXZIWizXuJcykSUgZS4SLjj7X2PK31OxwDepN+i6xbOyTm4Hnj
         NtLSgbiyv8EPYST1cva/CEx88zQynvYBcgIgqlqAag4W40PyBelr8+3iRkeMLrG99WA4
         pq3Q==
X-Forwarded-Encrypted: i=1; AL+hErEWZcAsuoivr3MA4NlG84QuP9bAOivM5cR64qdZAh7xT+mSXfzQ2SEGWd0JwdH5FUXruTjNXlUWNLI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+gstvdp6nWdkhC1JEWLv+fMJyLQVAX/VtxwUQytiKMpVpVdDHs
	hOt16aYSyTLIzsbhBP2sNF5Wtv6tmHFI7jzQEa5C51gUjyG6dxqmwOQ2
X-Gm-Gg: AZFdTZcvfi1giiI39MENJstlE7QKdIubS6CkFgl6TLxanRbkR7xGyOLBQK9hFVxx+ML
	ukrBQ6kCTgIGev2J9kuvSNfBGF5zomMwSkBjbskzykhOiYTuHlNWBJvlNGjTDlV92ysvP38kvpg
	wu9FfAfIb/173Ggs59pljBir0/Y5yWIzUbhjf1UFGTvPrX7oXVeX2VFqSmiWc6pendIAblDb5vI
	Ic0O1JU7X9jyVJYIsvfBHzkGtsVIQjCjIaoeNzSsKpiel+gpafWeJfj9rW1CmcrpuLOF3s4UyE1
	FRSFxkXut/9RlGV9C/3CNIrzfy+foMQiwYm8wGwIF2ZQAWgwmWIgDlN/xxUXymGoQnHc7+ptDXV
	6xoiduG15eYPO29uUWiMtDuU74XBj8izh0eu9XuNVFm/IQ/Rj/xYkhkVuIPnnBaLG3akvrMSTkz
	Va2WcFiR+x5RLrdw3TAFJvVwNQuzNRr7OEThwVeDzEc5EEa6vHt4ZchhoZf7I0qZ8y9+6w+xnfQ
	a8fO7Djfp8bL1FrCh2IJcNLhxus1PCR0WA1Ixrl3LgfhejlGvteV3kuMN1GrCyqLAtvMDNJPa86
	aoRoF7gC61hxC9DALVo5lalOOhc3GixbNCRxfGkK2fg=
X-Received: by 2002:a05:6a20:ef09:b0:3eb:99a9:d3a8 with SMTP id adf61e73a8af0-41562321d40mr1708522637.64.1796389695512;
        Fri, 04 Dec 2026 05:08:15 -0800 (PST)
Received: from localhost.localdomain ([121.134.184.225])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12358f3b2sm1354674a12.12.2026.12.04.05.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:08:15 -0800 (PST)
From: Unsung Lee <unsung0317@gmail.com>
To: Davidlohr Bueso <dave@stgolabs.net>
Cc: Dave Jiang <dave.jiang@intel.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Alison Schofield <alison.schofield@intel.com>,
	Li Ming <ming.li@zohomail.com>,
	Richard Cheng <icheng@nvidia.com>,
	Ben Cheatham <benjamin.cheatham@amd.com>,
	linux-cxl@vger.kernel.org,
	Unsung Lee <unsung0317@gmail.com>
Subject: Re: [PATCH v2 00/10] cxl: Userspace background commands
Date: Fri,  4 Dec 2026 22:08:05 +0900
Message-Id: <20261204130805.544615-1-unsung0317@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202154404.4016305-1-dave@stgolabs.net>
References: <20261202154404.4016305-1-dave@stgolabs.net>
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

On Wed, Dec 02, 2026 at 07:43:54AM -0800, Davidlohr Bueso wrote:
> cxl: Userspace background commands

Tested the series as posted on its base-commit 693c2e04e3f1, in QEMU
11.2-rc2 with the six QEMU patches from cxl-bg-tests (b86dbdd), with
KASAN, UBSAN, lockdep and DEBUG_OBJECTS enabled.

- cxl-bg-tests t1-t5: all pass (169/10/70/87/19 checks), no splats.
- The same tests on the base kernel fail only where the series adds a
  feature or fixes a bug. Nothing that passes on the base fails with
  the series.

Not covered: real hardware, as I have none.

On unmodified QEMU 11.2-rc2, from patch 8 on, firmware upload fails
with read-write-error and sanitize returns EBUSY. QEMU reports the
Background Operation bit set from boot, which your QEMU patch 0001
fixes. That patch went to qemu-devel in June 2025 and Jonathan is
carrying it in his tree, but it is not in QEMU master yet. Up to
patch 7 it works there. I do not think the kernel is wrong here, but
anyone testing with stock QEMU will hit it until 0001 lands upstream.

Unrelated to this series, Activate FW is never polled for on the
synchronous path; fix posted at:
https://lore.kernel.org/linux-cxl/20261204125028.540278-1-unsung0317@gmail.com/

The testing was automated with an AI coding assistant; I reviewed the
results.

Tested-by: Unsung Lee <unsung0317@gmail.com>
