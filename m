Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654443;
	b=WXYoKLugH3owe0E5QY3qW0Nmm7LPIPs3v2/HoLE4k9SvE8d0bqimlNPaM9ikRtRTwr1L
	 fSLVy40v/dizXXBmMzpKwwK7tM35UUGD4F0rNEhLt4jBsWbDYAJyQOJxFeXK9FX8ZxDby
	 pxyyq5CgVlKJH9ihavASi5VqIwtjER+be8hxt3dcubHlxTqdSQ/cuu07R/YlQZdRZChCM
	 0pIMQyiWCyIlEcsLN3BnuIvLR3wfU4472HjkBSOlxwKb7iaptPLE9aB8eVLibL0ITIGBk
	 6ISlASnWTjQN5mxebNZ1y42XQp17dVl+r36F2vNaFuuIMEWHmE3Xv3glaPXK+jCuvsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=u3Lg0Ji222gI+CkxwZR0QVnErUOybpJGYqj4C9Y2Cns=;
	b=E3fPL9WWTBttPRfpSbGF9Di4rT8U6mMrYP4/+UQZTIgYUjia81NfgcBdykhJk2md8YNb
	 rINptYIaN/tDmh8UZWRKCJoBoi3/OKkPvPfG598sHypeZuE+6elNQcVW7qg9Vj/28pCJ/
	 l7B5yv5iLncd5yVZQ3ph8SdWZFUrMc/odTFQeNesmCekzz+jsKcHM+q3ph5vXx3NLxQ0O
	 7D6+LbB1wrwtIVufahKq7bBaeNqB5qUnL7KU/9GPQCuHWpdBWgAWaP59ogvOExU9xKd8S
	 6MP0y1Ev3KJNoMnFBmcmMkK8VA/PFC34f7bfduVauUeuAOlWLSVNGVym45pCjpAfYHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g+esxEV7;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23B1D606A322
	for <linux-cxl@vger.kernel.org>; Mon,  7 Dec 2026 14:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23B1D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g+esxEV7
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so3634581a12.2
        for <linux-cxl@vger.kernel.org>; Mon, 07 Dec 2026 06:40:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796654442; x=1797259242; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u3Lg0Ji222gI+CkxwZR0QVnErUOybpJGYqj4C9Y2Cns=;
        b=g+esxEV7sRslI95qi5riE++0rg7EvZV/Fn63ell3h60b1hpep1CrEi7YJ7JXBYYl/T
         yadqKTM7CafNAyxOm3qPe6AKmP2RqHWuXQz9CICn8O0+fjTemtF6PK9OY/UVoEfmNFpw
         6LvRtMOj5Iz5ivhK2dkXX7g1aZMV5tm2P037qpGCTYtmbPM8OfudOiBweRhK86lFvOoH
         VR4DUYsWMARgIfvt+/PUMYIWhICIW5D6hNSdMIvJGYpTzmPKCVkLsflOrEWX4ennVK2X
         HKnsaDz3etdIGU1PkA8SOjozd1PoJKVaVDnll4cQARxQ1X4iRX75VzCFJEy3upzQz/NS
         qsiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654442; x=1797259242;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u3Lg0Ji222gI+CkxwZR0QVnErUOybpJGYqj4C9Y2Cns=;
        b=bb1zwXXyUOjbEVr/0R+bCmX9Lbljjaq7vctD2tuk1uNB2X8SMAE0J7t3XtDYNBWUJN
         rAIqA8k2HSc7LUOzaw+qCnORIGkhqyqgnIVG0V79Man4BnUsrcTB72UXh+t1ruC3mdQc
         g/TQy+ujRMvuC5+GEX3MGm9LoZ2gXpIY3nNisvfWVxpF8/c1Cc1j46ScU83rgOmXlnho
         M9i7HmJXyzgDnC2Ji7F9YTbbCU41c65wQ9xC+lx93gnhaxWMKARzP9vHqYQw+Uv4NcOU
         qTN1z7Kx7/etC+nKuWVejzVzbts+pzSho3brKam+Dh5B5wn5bGzhjjcBQ9JihQU09AZ7
         um8g==
X-Forwarded-Encrypted: i=1; AL+hErHZXg8ijLq+sAs8slCmtW8AaEMyTP+kD0zWe5ePN4SkV0Wl8v4To2E3wUFdKta5aTyJmDFXvpNnz/A=@vger.kernel.org
X-Gm-Message-State: APuU4Z8nPH10wtkGmRiKEPD+RzGc8Qs+8VJF4kb8Pu1jaulPrAdbITJM
	IhD3DZKySNflHruDIO1f/iUc4cAh1aMnwLHD0Ic7nWgoZLHMiOMKRnb3EiRKMgGBru4QiUiou1V
	Wy1sXIgJbRbtSJb907KLq5jAE8w==
X-Received: from pgcjt10-n2.prod.google.com ([2002:a05:6a02:8b0a:20b0:cd8:baff:81d8])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:9684:b0:417:df56:5b7c with SMTP id adf61e73a8af0-417df565c68mr3864505637.16.1796654442213;
 Mon, 07 Dec 2026 06:40:42 -0800 (PST)
Date: Mon,  7 Dec 2026 14:40:35 +0000
In-Reply-To: <axMgXKkaFfD7OKoG@chrisdown.name>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
 <20261202001946.1226273-2-suseendranb@google.com> <axMgXKkaFfD7OKoG@chrisdown.name>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207144037.2079479-1-suseendranb@google.com>
Subject: Re: [RFC PATCH 01/11] mm/cma: clamp multi-range search to 4G and
 honor memblock flags
From: Suseendran Bhaskaran <suseendranb@google.com>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
	Dan Williams <djbw@kernel.org>, David Hildenbrand <david@kernel.org>, Alexander Graf <graf@amazon.com>, 
	Alison Schofield <alison.schofield@intel.com>, Andy Lutomirski <luto@kernel.org>, 
	Borislav Petkov <bp@alien8.de>, Catalin Marinas <catalin.marinas@arm.com>, 
	Changyuan Lyu <changyuanl@google.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Dave Jiang <dave.jiang@intel.com>, David Rientjes <rientjes@google.com>, 
	Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>, Ingo Molnar <mingo@redhat.com>, 
	Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Mark Rutland <mark.rutland@arm.com>, 
	Michal Hocko <mhocko@suse.com>, Oscar Salvador <osalvador@suse.de>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Peter Zijlstra <peterz@infradead.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Will Deacon <will@kernel.org>, kexec@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	nvdimm@lists.linux.dev, x86@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Chris,

Thanks for testing this, catching Mike's 4 GiB fix in mm-new, and
carrying the pared-down flags fix in your series [1].

I'll drop this from v1 of the extmem series.

[1] https://lore.kernel.org/all/d111263f759cdf0ecbe91347784ee3f862f798bd.1796592593.git.chris@chrisdown.name/

Thanks,
Suseendran
