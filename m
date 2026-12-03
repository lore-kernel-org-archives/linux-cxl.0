Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312537;
	b=EGn4otm0409XR83K1LXHGPnE3JTzf8VOfYveqZeAbSS9OO1E/Wm9hekcqJwA3fltNTOP
	 34vbn2m2bzh4uLvglbvaTMLxSNnbcyTkSutY1USHzyiDbLYyElYvBb1RzftOUzd0dZcOq
	 ZxH2d0iq3ZnwNYkvn/mCdTp+/+uCXTOWIuYgeaJR6CefntSQ9Syx5zgFHr4jgNyUs0GK2
	 y8maRZ6GH0Bf/zF6rlKRPIGoV6dvKL4azZOlPlAhcqpIHA0bzzoCtkU7jff+CEyFhap4Y
	 9TDTs7Mkdf1ZeUXQunzfy2e0LO1huI1xWcofMlNuLh133lvZqw3jcLWvc6G0JfAEi3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312537;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=itTSkLcLalQyGmipoM0JUzgZuhb6yWp1EHcsOjB8tZ4=;
	b=kuvUe+6DfA3cjIbOOzH3xK4nEwBPnhz0vqFeg9MPo91XIiutUd1dKcZxjVdj54lifSqA
	 Q30eftoGBfGK5ozA/zJimNwUTiznBhL7QwCO6T4nt+3Y2EbJRN9tlMBCTbU5E89DSqQcN
	 0YyT3i9kz0ZzdGmB2w2Q30qBTzvPWY4a8w4LFSHolzBLgpxskvPjwwfyqcAH+7lYmxRss
	 xxtOWnQWB3JA8ua8jLTziP7Cc1wREbt9pp9PmLUDeFrfhcRnTz20Mc//l4cJDcp86wmVB
	 r3P7lRgvfPBkjcr5Y4nYsgjIdA6f94qZm+pieOt+x6AKiXiiNUupdAxxJdpuJRNwnFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UzeMAOUw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC2BC606A322;
	Thu,  3 Dec 2026 15:42:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UzeMAOUw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23F421F000C1;
	Thu,  3 Dec 2026 15:42:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796312537;
	bh=itTSkLcLalQyGmipoM0JUzgZuhb6yWp1EHcsOjB8tZ4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=UzeMAOUwDKTt9ZwJjpI6E7pOm5qlzhZURHYRGpZ8B1HeF6s2mBv3eXtuTozbxr21+
	 RtNpwpmhOTkFRGaK2aA4bb6QCW3xtHsFkswBYnDON+UGNDkKCfZTEFbWmCiZO8Zxxa
	 7j9q9SeRs3k1fzm4je3wKCa3f33gi4SoktoAu2MgFDmCksT2/hnEWWepHjTPOd38mJ
	 iKrXeTn1YbNWht0AEfBEagn025h0f9wH8KG9h8UJJX7hWW9f7LCAVrLnVAELxHXTUf
	 69fYz/Sud1KVngb07UTpp4ZG+mXHbIHOqWbrKr6IZORml49TXKiPThrAiyzXfin/aK
	 VwyCMdbxFVR6g==
Message-ID: <e5869ab9-b027-43c0-b42e-4ef835bddcfd@kernel.org>
Date: Thu, 3 Dec 2026 16:42:11 +0100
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
Subject: Re: [PATCH v2] selftests/mm: improve memory hotplug test reliability
To: sashiko-reviews@lists.linux.dev,
 Rama Krishna Katta <ramakrishna.katta@arm.com>, osalvador@suse.de,
 shuah@kernel.org
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Annam Sai Manisha <Annam.SaiManisha@arm.com>
References: <20261202204303.2777765-1-ramakrishna.katta@arm.com>
 <sashiko-outbox-248132@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <sashiko-outbox-248132@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

I just released these from embargo early.

On 12/3/26 16:38, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] selftests/mm: DMA/DMA32 zone restoration failure in
>   restore_memory_block()

Nobody cares IMHO. We could limit it to NORMAL/MOVABLE zone, but I'd just keep
it as is for now until this is actually a problem.

[...]

> [Severity: Medium]
> Does aliasing run_full_test to run_tests break the top-level run_hotplug
> target for out-of-tree builds (O= or KBUILD_OUTPUT=)?
> 
> tools/testing/selftests/Makefile:
>     hotplug:
>     	@for TARGET in $(TARGETS_HOTPLUG); do \
>     		BUILD_TARGET=$$BUILD/$$TARGET;	\
>     		$(MAKE) OUTPUT=$$BUILD_TARGET -C $$TARGET;\
>     	done;
> 
>     run_hotplug: hotplug
>     	@for TARGET in $(TARGETS_HOTPLUG); do \
>     		BUILD_TARGET=$$BUILD/$$TARGET;	\
>     		$(MAKE) OUTPUT=$$BUILD_TARGET -C $$TARGET run_full_test;\
>     	done;
> 
> Unlike the top-level all and run_tests targets, hotplug and run_hotplug do
> not run mkdir -p $$BUILD_TARGET and do not pass SRC_PATH or OBJ_PATH to
> sub-makes.  When building_out_of_srctree is set, lib.mk's run_tests fails
> to stage TEST_PROGS into a missing $(OUTPUT) directory and runs
> INSTALL_INCLUDES with SRC_PATH and OBJ_PATH empty, causing
> INSTALL_INCLUDES to strip only the leading slash from entry_dir, cd to
> $HOME, and attempt to rsync to /.
> 
@Rama, can you look into that if it's real and if we have to do something here?

-- 
Cheers,

David
