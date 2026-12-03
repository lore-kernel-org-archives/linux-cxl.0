Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796285313;
	b=wmOXUSVqd5MeeC6z73blG5FgUuNUpqRiTOP2UKkDn/YDfmA7dI6wJPgbcBqqyNSeT6EV
	 VF5wKt1uZBRN0WOFk+Wt08Xyps8LWZmqVKTvwPJw+ZS+CZRem+CWPQwwXbks64AakZ9I+
	 yERgvMvh/UO+Wou4xVv9VGcHMlvLyVmCRfVKPMouNxB1OsgHTdiIEdAmKJunr88U33oOl
	 G52ZSr5mWKMd9VUGk2AuPdAUlSjcWb4YllRDKkJcvsEThiLQTVib9vq6CzRwWFzRPTWSi
	 WjR/J+NiNi4HYnIv+mYfEwrhidBqjstE2cIn2O1eHm0r/UZ1ThlonNoWtqlyykwyLpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Z2ZxNxKCXr/mVqNjswfBW0bjc36360TQxB4sSCOoQsM=;
	b=x7/RYT/LaAO1wK3ggdcQeGnA1XfREzD9NnHW+VoQ9IzX8TfMRPQm+n2tvbQZhkYvR0O9
	 XIwRDHw/QSkMycEmAbtf/aWvQzJfiyWa5kj/un90L7HTgxyxWzTo22/nJpSOWdalxtAY+
	 bPSWXQH7N2dO6EpmANxA57dPpFZzWtxDWnH5a0NEQ+Sy1BcsL+E2r0ssQxhCYUxSrLOuP
	 n+pL3Qq8pN9LXbmo4B+IcD9QnxjmWXYr3KpBZGCxJONGQw/p36/cJEj4ZJfZhRzHsCVxy
	 /M/h642pdVCdsrB1RlzrImkLYEe7z3hN/wQGdQJOcQz8wZqD5/tJO/P44QY8fGZ5caA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xerVm7kX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F0C606A32C
	for <linux-cxl@vger.kernel.org>; Thu,  3 Dec 2026 08:08:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70F0C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xerVm7kX
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f066274caeso72146395ad.2
        for <linux-cxl@vger.kernel.org>; Thu, 03 Dec 2026 00:08:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796285313; cv=none;
        d=google.com; s=arc-20260327;
        b=LCEHRDQGjdscG+CFFPsGj6SCFQDx9z2N9jJ0mdwvWCcKQ4tppCdKD8GytFr08zZb6S
         Oss5yC48n0AE8s8HRfAWB5Pu8I2OernmoseeeHj/NZUoP4iTXTICJLtXeQLffewcRxIa
         raiJzcuSyTN58cjOg+PbW6o7BO4yOhigfxv20mc8Zfj4pPbdINX97dU9RFluBoj+zaPF
         NtlNJl/LQmTXG9xne8Cq88apofpZgVO3A6XSJslkuiX3Mw9Jk4/MyCgZILlbCPl1Hn74
         d4yLQWoQdla7oZZRauoeGxCxXKVgfdKWjQKWTdwXxMpRGYG3r5Pjz1CxPLSDuluektX9
         Z0mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Z2ZxNxKCXr/mVqNjswfBW0bjc36360TQxB4sSCOoQsM=;
        fh=jC5+3sHEn+3MLwdxnuLYHpmTTJz3o2CaPxXvlA1c/is=;
        b=C4qfYe028cxpjr46SC9ZRdYRzK2jGAg9nfm10MU1yM2K/yiLWemIUlN0E6fk7aBOad
         Ci1V61r4h2yn+1R8QovAMsKuTxvJZO/DUm43CxpTqLaOZtSuKCW0r7i1URO+XmBpa5aw
         A26tZmPFiUJ/8zUzsDPgWLRekSwYcoVlts9+k0YPq95tfnbYzcfESACqPnaCAx/Rdsa6
         cjmF9Rq+Hyy9Q8OmC9+JyjJbRjg0Dm7LzLofHPLweLC5PXLGvGw/GDESdqczlHNNinRF
         WbAqv7vjJDJv/0nF+X62nLPEVm2paEeW3wQgE1rWXpIRKqAzP6owMGeQVyVqEyCG3eKL
         OyiQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796285313; x=1796890113; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z2ZxNxKCXr/mVqNjswfBW0bjc36360TQxB4sSCOoQsM=;
        b=xerVm7kXWrDkrMIFrJFV2+JgsuSLWUU6HWaS17O3UUNeUWmJ6bLbUDwem5lC1p57tf
         2LjJnol3WCW8xLFC6ZyJK0FwfKe3dvi38RK8HfIAW7Z0NeZYpFr9xjecHYkmSJQQs5MV
         gS1fLRXX0ZSIkhJ0lE2/4u9LlkGRJdKOfuwZ6m4KOVMUkS7gROKcdDrTdOJcMdPflsxS
         vWPSSvWZrI2xWCfabDD+/y80jzHevl5YCkJ0FPRyaQYEpPZJGSqXseCD4OpeU1g0Ln/1
         B2AhTF62hRUZQ4FGyimTvh4r1bdNLuBidKqDOTC8awCmmgFLaYiyZ6mDJ2x0DeoJMubu
         XQ8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796285313; x=1796890113;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z2ZxNxKCXr/mVqNjswfBW0bjc36360TQxB4sSCOoQsM=;
        b=laSUu90MYAcRRPxg49TMdxuq8vY33nyUkE8osS2RFwpvxvA5Mz0D2BSZmNH6c5G+b/
         WVI1oP9pnOpXJNZMMqZnGnOZLPPFGQ+ATKh9UiPNi/fJry0GimIXA3TESvkVLnZlkNUS
         SmoPa34OGKI+VMzZE8lA3SgHm1KiVB9KEVKN17PVfcdPUFTozGVsJ5GCV1ktBsKZJXlh
         SylIS2oZn6KPzQifxUHZSfLInpIS9DU7dextmK7GhtYd3jUKRagZnmMQTu32XiODaRRH
         VAqaUmWiJK1+6roAlXVadQcJn4h8YkscVsYKEJ27n5DZqZbd5WqjqsI5pA5p99nZUxF2
         cIqg==
X-Forwarded-Encrypted: i=1; AL+hErGGhhr8cj2JGkeQjFJDzQiGlzzxbGiTr7X+Ncm+AGBJva8gWGX0cKmZ/UU/dzYunCqt0tTmgEE5orQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ch8X6JuGrf/E3p6EQV8E+VmEOUsn1tAJ9yTR9EXWzMFxHOQ67
	I/DA87/eSRHc0a5u/74A/c+sIvYbNjLUseKxog0x7fDc0wcH2vnawc0B+P6VxAUhdj0nQWQ+1Jw
	nLf8ViMZsXjB30qJjeG6Q7MB7sZtzubPNrpW62rl+QXVP
X-Gm-Gg: AZFdTZfmQJpBlOuIOa5edtQiA7R7ahGWwGpKIhBD/5h7NmKfshO9CGfzgKE4hr8oFdA
	Q/3RUvb0wQKiOVgYZLlO8+Z3rnR95dWAv7GXwDFsdZobOaXkohquPcMt8mMlAJvcty3nMeUlG4w
	3+0E3SKrYUpHA2/w6h68NUJjfU1tlRGREaBFSLw9fEOjm6x/SHsSRLJ7lVIE7JqBXueJOH4oswR
	mL8SfPCd4Lw9+PLU+Zr93woqhh5i7Q2s42J0ZwWca8RC0v0ugNWvDtZuheCx7QtZgCsS3GsdEpe
	ORaleL937GxUYceoXds4YyepIBDzy2+Abiyj/N2zHTuQz19BPJ1CZZ0EACuALNWTAXTef7bVXeF
	e1RzxaRqfoJy3G6itZKnjg56hOe3E8dGn6CRwsg==
X-Received: by 2002:a17:902:cec4:b0:2df:8382:918b with SMTP id
 d9443c01a7336-2f03edd6e5amr460269375ad.0.1796285312655; Thu, 03 Dec 2026
 00:08:32 -0800 (PST)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123024325.2321309-1-seven.yi.lee@gmail.com> <axDdPlR-tdbBPURK@aschofie-mobl2.lan>
In-Reply-To: <axDdPlR-tdbBPURK@aschofie-mobl2.lan>
From: Yee Li <seven.yi.lee@gmail.com>
Date: Thu, 3 Dec 2026 16:07:56 +0800
X-Gm-Features: Aa3M54pEwqc4-MzP3Z4QfjYclY_dkjBPEQCHYAkAvnk6yFFVnpd0KQ0PgJX84_k
Message-ID: <CALX8JfR2cBZtMyX=KJ28mX0r6u2LLUrsiC6xzfNVgAy6811Cyw@mail.gmail.com>
Subject: Re: [ndctl PATCH] cxl/filter: reject trailing characters in identifiers
To: Alison Schofield <alison.schofield@intel.com>
Cc: nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alison,

Thanks for the review. I'll send v2 shortly with the mixed
comma/space list handling fixed and the test details you asked for.

Thanks,
Yeeli
