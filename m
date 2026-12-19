Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797640058;
	b=sP7c/yeB/j/gS42a7+IBfKnhsZQAz2krSoyO8zsOluOvuHsthtM3A/w1le/MI3hEVuBZ
	 NPd4EiCV9fbE7mfYpNvzVyti47awLdqAxT/oNvV8/Xu9e6K48O/tF0obUaQliNcU0YxHu
	 5xumPUKwkR6TY8bnDTXaBSF1dTYFF1LmRJr2uEXGmUbG04xYzHgN1M777KwLz/Dqt/KHK
	 2CZXL1TAl5rdmLaS+1VCHsK0nPHBQ3S5DaxXrMcPjW4Zwa5XhWmorfpk5uMvH0Dzdbs7M
	 qi4Uw1Ne/cVHAeQi/N1jdsMiD8u7xirrg8qHbh47AvddoONMG9IItZX1s1OvjZid9Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797640058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=yuuDLxUHP4ldZLPVzq+hVU0D0T/m7ljKVcm4pzfv/8E=;
	b=km7bMcCz2MXLqiL17N+QPJaSfT5AM6BJhJinMsW41vfY1fzE5VtOs2HWOGMG1pUlUBf6
	 1XWeCQgqRU83Fh3sxjuAbeMy5Qvk8IpKI42kS/hMLfeT3Q2beQm+shj3Mx8vK5F/jvrsN
	 QXMz0AYMcohb/m/K30spfd9uk1XA2d6B71MEbLBE3+KDkU2gEYjQOmBtcBBsW+XiMi36P
	 dt4b0apnk7hpyCL9IN6q8GAfmpxHJE4ByQy1DnWZX87lPZskGjOF5r47Bm1RAyvhkRS0c
	 szU5uwr/v4cL0DiiCL2AtSzmsdFYmZl3ouOIkbkOYjSFzEJi1XDeX4Th9bxUnxR+5XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XWz58hNS;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5712606A32D
	for <linux-cxl@vger.kernel.org>; Sat, 19 Dec 2026 00:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5712606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XWz58hNS
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a18d15c4cso3948686eec.1
        for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 16:27:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797640057; x=1798244857; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yuuDLxUHP4ldZLPVzq+hVU0D0T/m7ljKVcm4pzfv/8E=;
        b=XWz58hNSdycMgRVguEs86h00UDA018BOhZrRMZPkAGGeuEkQ9QzTu5MdDIHpSmqSn+
         UyXRHmfhtOGcag2JJbaZg6K9918R1FLhXjILpgPm1P4dZe+laufazGll6X20y7KJSQU/
         D1Nk3ZYDVtH8aBD/BWTHdrQnYjBhaxGo4H7C+8v3u5dfeGZVCVhyJye11BTJJuEHNTKW
         c20i8sBZ2RnkwB05+puXpjnyLWityMiksZ4rNedj45J2NcxsOxry2NcS6k7baQEEOIL9
         qLIjBCUcGBG+Hfzs57xzf/U1JQgTjH4AtdOWQD/qxOBw+9WySvr4QPeMVbiLO3ERkF3I
         DNJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797640057; x=1798244857;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yuuDLxUHP4ldZLPVzq+hVU0D0T/m7ljKVcm4pzfv/8E=;
        b=ZaZZIhMxkQlAIdfl0P1fxCTwEXlmn1ZAuc15YBjh6hCsp8HusIMqIHhyenZTOAOg+f
         DCVl1bHrI6UUEqZWx732buL7M90IeM7mF0pNQrB+A0LrILHsxAZM2CFDe1m71C4NE3i1
         w0fQCfBAKXoXJojX9GWkUfNR34WQ5OE6MaKzsACeqhpruBxk+oCidJS8FOqLB1lPa1Be
         aM5iET1QJbxxfXPdQKazxMSeH8rCYD3ZcP/ICgw/WQzocsiDtVUTT7th8tYjLTm8lZOy
         4wCPt4L/UimXS+01ZINkayc3buXaM+DCBkultrEmq7TEtZN2VPFoyn/ck9APsP5ojtPu
         AsAg==
X-Forwarded-Encrypted: i=1; AL+hErE8NDDF4ZjXPXHejOVAswam0z4dTPee0LCkjK+ZiBSBF4r2Pk+kCewtbfjE+Iu4cZZpCc3+ogQmEmM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUfX4d40rGglQ3Yffkk5vGXc0KEppO+YQPnkM6xaIElyZpv3bH
	dUgWnm+koorRhe5Dml6rSdX5D7v/RufI0Booza2m5aTpU6s4sLrKAELC
X-Gm-Gg: AZFdTZdhnFCko45J++vUw5mew4+3pakYuRwh00I9LRDcgjZvSzvIth8WmcDGkx1rbkW
	JOwdpbQ31eNCk3jks48W4Htyi1eJlmjhg89g3TMFUJ4y0+rgsKPOKyzKbz00nQ9sEuNVvC+tnqg
	VmROMP3WgpSzqnvGQ4w54jffNcZfJnh1BpOTNBxhMetHCxwvGAPTNrGdPS3oKxKEChQJeKdcNys
	i/DVOn30iK02nj1bf8H2cw/sGV0JWUbh3rrD7q8RdS5EuCHtIbop1AWKnHqtTkeLiIqHh9s3w6V
	Q2TfjIQiK5Wy8V4IGwPWAaYJ/WYv2M/8+QvaqFtb+XVyJKv0BPWCYYVE/e3olr//zEBcbDzNacH
	+WX6r3TU172aUPtUIJ1We2ZRe12AhYwu1cjdwwApZfd2mizUyyZu5ejyWWizMkPpRP9nfXMuxCK
	fc6GU7+KCM5NNVvb2RLxl42p1xCFBg/Aqw9PJ7jL0IsQp9Kf08CU8X3edMYh7NNGQIPtPLwqaHz
	ZylaCkOXB+3uW3eJPzwlu31RzgNArtTlhOSb8eYx7GcV9OLRlcCSjBbialh6WzhVNW2bpO0SXE8
	x3lN8bvqstlmV8XxpHMSLmPIaF9Obgl9lwwDMfzuAQJLvBJZhgrLxJ5F2G3hii/htQN1ZB6lsc3
	1zPj1
X-Received: by 2002:a05:7300:6c20:b0:389:e2c2:9705 with SMTP id 5a478bee46e88-38a9a024975mr284567eec.4.1797640056532;
        Fri, 18 Dec 2026 16:27:36 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337c55sm480831eec.10.2026.12.18.16.27.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:27:36 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Sat, 19 Dec 2026 09:30:46 +0900
To: Davidlohr Bueso <dave@stgolabs.net>
Cc: dave.jiang@intel.com, jic23@kernel.org, alison.schofield@intel.com,
	ming.li@zohomail.com, icheng@nvidia.com, benjamin.cheatham@amd.com,
	unsung0317@gmail.com, linux-cxl@vger.kernel.org
Subject: Re: [PATCH v2 00/10] cxl: Userspace background commands
Message-ID: <ayXQNhZxQ57IC9Mi@cxlqual>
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
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261202154404.4016305-1-dave@stgolabs.net>

On Wed, Dec 02, 2026 at 07:43:54AM -0800, Davidlohr Bueso wrote:
> Hi,
> 
> Changes from v1:
>  o Dropped handling Activate FW asynchronously. Nothing bounds how long
>    an activation may take, so there is no good answer to how long the
>    firmware upload should wait for its result. Deferred until the spec
>    has the device report it. Patch 4 is what is left of that patch, the
>    decoupling from security, and Jonathan's tag is dropped as such.
>  o New fixes in patches 1 and 2, and new patch 7.
>  o Fixed the cxl_test build. (Unsung)
>  o Converted to scoped_guard() and clarified comments. (Jonathan)
>  o Rebased on v7.4-rc5.
> 
> This is v2 of the mailbox background command series[1]. It lets
> userspace make use of the background operation capability, with the
> kernel aborting such an operation whenever it needs the device for one
> of its own, and adds Populate Log as the first command to use it.
> 
> v1 has been sitting since June of last year. Unsung's work on online
> firmware activation[2] ran into the same background handling, and the
> discussion there is what brought this back.
> 
>  o Patches 1-2 are fixes to the existing background handling, and can
>    go in on their own.
>  o Patch 3 tracks which commands the CEL has as background capable.
>  o Patch 4 moves the async handling out of the security state.
>  o Patches 5-6 no longer hold the mbox_mutex while polling for a
>    background command the kernel waits for.
>  o Patch 7 adds the return codes an abort request can come back with.
>  o Patches 8-9 allow userspace background commands.
>  o Patch 10 adds Populate Log.
> 
> Testing was done with cxl_test and the ndctl suite, and with the qemu
> based tests at [3], which also carry the qemu fixes they rely on.
> 
The DCD I have access to supports component state dump log, so I was able to
test this patchset on HW:

mem0: 7 supported log(s)
  0da9c0b5-bf41-4b78-8f79-96b1623b3f17  size    144  Command Effects Log (CEL)
  5e1819d9-11a9-400c-811f-d60719403d86  size 6291456  Vendor Debug Log
  b3fab4cf-01b6-4332-943e-5e9962f23567  size     80  Component State Dump Log
  f1720d60-a7a9-4306-a003-11948f9e077c  size  21764  DDR5 Error Check Scrub (ECS) Log
  e6dfa32c-d13e-4a5c-8ca8-99bebbf731a4  size    128  Media Test Capability Log
  2c255522-8ce4-11ec-b909-0242ac120002  size    240  Media Test Results Short Log
  c1fe0b3e-7a00-448e-a24e-a6aabbfe587a  size    944  Media Test Results Long Log

kernel = v7.4-rc7 + this patchset and CONFIG_CXL_MEM_RAW_COMMANDS=y.
Used a short libcxlmi test program[1] to issue Populate Log:

[  516.759937] cxl_core:cxl_send_cmd:704: cxl_pci 0000:0b:00.0: Send IOCTL
[  516.759942] cxl_core:handle_mailbox_cmd_from_user:663: cxl_pci 0000:0b:00.0: Submitting Populate Log command for user
                opcode: 404
                size: 10
[  516.759951] cxl_pci:__cxl_pci_mbox_send_cmd:318: cxl_pci 0000:0b:00.0: Sending command: 0x0404
[  516.759989] cxl_pci:cxl_pci_mbox_wait_for_doorbell:75: cxl_pci 0000:0b:00.0: Doorbell wait took 1ms

But there was nothing in the log, so the Get Log after sending Populate
Log is empty, so only the timestamp changes:

[1] baseline Get Log
    Get Log: RC 0 (Success), 0.1 ms
    80 bytes:
      0000  00 00 00 00 00 00 00 00  98 4e 77 94 f5 7c f2 18
      0010  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00
      0020  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00
      0030  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00
      0040  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00

   98 4e 77 94 f5 7c f2 18 │ 2026-12-18 23:29:55 UTC

--> issued Populate Log

[3] Get Log until populated
    polled Get Log 1 time(s) over 0.0 s, final: RC 0 (Success)
    80 bytes:
      0000  00 00 00 00 00 00 00 00  a0 31 a1 06 2d 7d f2 18
      0010  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00
      0020  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00
      0030  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00
      0040  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00

   a0 31 a1 06 2d 7d f2 18 │ 2026-12-18 23:33:53 UTC  

One thing to fix: Clear Log is refused for component state dump log,
which only allows the vendor debug log:
[  516.760491] cxl_core:cxl_send_cmd:704: cxl_pci 0000:0b:00.0: Send IOCTL
[  516.760496] cxl_core:cxl_mbox_cmd_ctor:439: cxl_pci 0000:0b:00.0: Clear Log: input payload not allowed

I did not test transfer/activate FW.

Thanks,
Anisa
[1] https://github.com/anisa-su993/libcxlmi/tree/populate-log-tests

> [1] https://lore.kernel.org/all/20250617193611.564668-1-dave@stgolabs.net/
> [2] https://lore.kernel.org/all/20261125124358.3583223-1-unsung0317@gmail.com/
> [3] https://github.com/davidlohr/cxl-bg-tests
> 
> Thanks!
> 
> Davidlohr Bueso (9):
>   cxl/pci: Reschedule the poller with the capped timeout
>   cxl/pci: Preserve Mailbox Control bits when ringing the doorbell
>   cxl/mbox: Track background commands from CEL
>   cxl/mbox: Decouple async background handling from security
>   cxl/pci: Lockless background synchronous polling
>   cxl/mbox: Stronger cxl_mbox_background_complete() semantics
>   cxl/mbox: Add missing mailbox return codes
>   cxl/mbox: Allow userspace background commands
>   cxl/mbox: Shout upon async bgcmd race
> 
> Ravi Shankar (1):
>   cxl/mbox: Add Populate Log support
> 
>  drivers/cxl/core/hdm.c       |   2 +-
>  drivers/cxl/core/mbox.c      |  45 ++++-
>  drivers/cxl/core/memdev.c    |   7 +-
>  drivers/cxl/cxlmem.h         |  53 +++++-
>  drivers/cxl/pci.c            | 318 +++++++++++++++++++++++++----------
>  include/cxl/mailbox.h        |   4 +
>  include/uapi/linux/cxl_mem.h |   1 +
>  tools/testing/cxl/test/mem.c |  10 +-
>  8 files changed, 334 insertions(+), 106 deletions(-)
> 
> 
> base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
> -- 
> 2.39.5
> 
