Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037182;
	b=SRg/F8teJ+vL0uC5CBCf3gx3ECc52sgI5wnU02iooJvn5zIhcLLkSX6vjlWFHcFS2Y4N
	 GxxXJpfZ6mR3z7ibgHs9xmtGBCweH6kcuvYo7+u0PedljE4HfYLYPVY1alyVixS4GCvhW
	 RinTDMwPvLpfzpF0oVncDDDjPmkXtX+c1OMVDLc7Ylmpzs9wJPHQoehMNccpDG5HpcBJP
	 RJCN2HYDoFkIXlIk5DdQ/T5hcYpYmq/DOrRGQZrbFVXSpqedQoZ+4ummqW+Rh289UyJkh
	 Ad3fR6MJFwtnY1nW1J5uOnrnrCRKBGlHVVRIMtHv4Xg8C2pP8HGIdHO5sKSVIQKJRLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037182;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=9untXeFUAyaxVsIjLujhhrBwDSA9Laa9Xj/qCA2F84I=;
	b=bmcOd3oUnxwUKViNpVxyiGLpvk0qkONnHNPa3b1AK2WEaqS9J84peS3Enq1GvMvQp/Y8
	 KvokyAQzX4etevZrySbfDsjOWHZ5dFeXn5LMH85UR059kPYY5yioqAewOava/c6DvrDT6
	 0sIxEK4qF2vij0CS+ImYv3Gthoo+nO2GFVWS6DKC6Nlq3PJ8S57bZAviyU8a3lMB1xUqb
	 tjSHJPdGVvrFY/syuc5/NZxzDvYmE2gT4qbQVsVAsHq6eohKb2Je/zU3X6x5U0KvJlL6H
	 UIv7wbOi8Mxiw3gD+rEUKpxk4qg1X9SpndmHrx4blrDMvrcejwJB2VIdyD8OfiJB2bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cvD6Qid4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3CE9606A31C;
	Mon, 30 Nov 2026 11:13:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cvD6Qid4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99A151F00926;
	Mon, 30 Nov 2026 11:12:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796037182;
	bh=9untXeFUAyaxVsIjLujhhrBwDSA9Laa9Xj/qCA2F84I=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=cvD6Qid4TTpE1+jWpxWD5sGyNXGS2FQCWDiqr31/AOkbNg9Avwr0qCrCvR/6/eLFn
	 9PYTqG40jaQsa2b7ip7f83ofwkgUUVeAiVT1FElAsvln5MoKkDFKmDkrrOeyLdIx0g
	 kzSvcRfBbtTZUNLPgDCMtPPZpU+StNtquILZvJC7aETpezCFDHMzhIlbH9SqGI9Ik0
	 hjyfxfoiq1ByxmxWcFvOPWDCHnJioQYGZ8UmYaqA5zj/FLcYCGj4HWWvLH/CviyETl
	 Vu5bKoGNIX4SYbsH2MFoko2eEyTDyeeyHGhUss0yDlvjqV9KumPMRTzUc6G0bKQWvj
	 o9kG8t66r1tMA==
Message-ID: <8c078bdf-6c85-4dce-b2cc-fa282f1bfe97@kernel.org>
Date: Mon, 30 Nov 2026 12:12:56 +0100
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] selftests/mm: improve memory hotplug test reliability
To: Rama Krishna Katta <ramakrishna.katta@arm.com>, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org
Cc: Annam Sai Manisha <Annam.SaiManisha@arm.com>,
 Oscar Salvador <osalvador@suse.de>, Shuah Khan <shuah@kernel.org>,
 linux-cxl@vger.kernel.org
References: <20261129211101.3568096-1-ramakrishna.katta@arm.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261129211101.3568096-1-ramakrishna.katta@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 22:11, Rama Krishna Katta wrote:
> The memory hotplug selftest relies on user-supplied parameters and on the
> removable sysfs attribute when selecting memory blocks to exercise. The
> attribute does not guarantee that a block can actually be offlined, which
> makes the test unreliable when blocks contain unmovable allocations.
> 
> Convert the test to KTAP output and select a bounded set of blocks by
> actually attempting to offline them. Limit each offlining attempt to 10
> seconds, online selected blocks into ZONE_MOVABLE, and skip the test when
> no suitable block is found. Exercise notifier error injection when the
> module is available.
> 
> Preserve each selected block's initial online state and restore it at the
> end of the test or when the test exits early. Limit sysfs discovery to
> numeric memory block directories.
> 
> Register the script as a regular kselftest program and make
> run_full_test an alias for the standard runner.
> 
> Example test results on arm64 vs x86:
> x86:
> 
>   TAP version 13
>   # Trying to offline up to 4 memory block(s):
>   # 1 is already offline
>   # Offlining 102 succeeded
>   # Offlining 105 succeeded
>   # Offlining 106 succeeded
>   1..7
>   # Test scope: 4 memory block(s)
>   ok 1 Online memory to ZONE_MOVABLE
>   ok 2 Offline memory
>   ok 3 Offline memory with error injection
>   ok 4 Offline memory
>   ok 5 Reonline memory with error injection
>   ok 6 Reonline memory with error injection to ZONE_MOVABLE
>   ok 7 Restore memory state
>   # Totals: pass:7 fail:0 xfail:0 xpass:0 skip:0 error:0
> 
> arm64 (no suitable memory blocks found):
> 
>   TAP version 13
>   # Trying to offline up to 4 memory block(s):
>   # Selected memory blocks:
>   1..0 # SKIP unable to offline any memory
> 
> The x86 run passes all seven tests, including notifier error injection
> and memory-state restoration. The arm64 run skips because no memory
> block could be selected; it does not exercise the seven test cases.
> 

Yes, thanks, this needed a rewrite.

Given that I was involved in the review off-list:

Acked-by: David Hildenbrand (Arm) <david@kernel.org>

I'd appreciate some more review, although it might be hard to motivate people to
review memhp selftests :)

-- 
Cheers,

David
