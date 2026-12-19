Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797641773;
	b=PdnrLS+w+RR7XQWzGpefEMqaIp98cAQfuWAbxkBO7C214ONPvPj6x8QdcJKYpORwnf9m
	 307lndmePascyLWIaL6h2X5Q0DwRlgr4FQs+H5sJiJjEuKM26WiGQ1BNGcImealFpY2eW
	 XPXwHn+eWeLU9TpiZX+vDaET/ubJ2WfMDxDwOMnqbrFy/Hut0zak5P5DggggT74e6T9O1
	 Xl9iOV0n4XvO4CBtecM4VyPl6pmyTDNB2Cu2K+RjKP7KQP1bGAlSlA3WYjUQMXnDcoj6x
	 oQ3nSF9qawuLEJIUZQPV0CiGM1cQ0igiKWe24ed2Kas9x2Lq0b13r8vE44RKDgFGhSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797641773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=v59HBywYJyx1p09WJkbUirPxSJFWKpMgTsp92Hz5T0M=;
	b=R3eLGgpw5t/Rz+xiv72S1po6dVQFhx/Ia7iP4NxvU4HMRAngi8/N8Ds3w6awPyK7YnAS
	 RNHBj6PMy/Jo6MoAmO0BgIgCO9ttsQIA/PqKPSgU56I1kpJLdJbj6vEonxrI55Nc/Nlfo
	 QFHBYbWI9Ny7/enkw7xfZoaPjywNV1FhSxIjNf/oD7ZzI1TeL0pBp5gX2GM0UvQSv5CBs
	 z4cuVHQyMgpZxh/aEjdN8zRFXPQlwnhknYqbrc75YODWiKRq4XDkCjphoh3uBoqB/h9oK
	 qAOYRqtm303dALqWUD/o3lxi71fyd/TFjmr3G2qO+tf05zMsKBWwp8VISk5eAtrhpog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yQFujc9E;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD76606A32D
	for <linux-cxl@vger.kernel.org>; Sat, 19 Dec 2026 00:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FD76606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yQFujc9E
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386d1859e1cso1089610eec.0
        for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 16:56:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797641772; x=1798246572; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v59HBywYJyx1p09WJkbUirPxSJFWKpMgTsp92Hz5T0M=;
        b=yQFujc9EvBVkAfhb0Gu7v+fUeHMfdbiyYJFEmBCaZ8B2TeyG1tX+LU0mnL3nzjq0pw
         IO2e3z6qfvkm13Ni6VSMEHDqIF5aBUrDpoqPxWNTlTVZzZqSUfCq0BLAZ4zh1P6veS5n
         DgHeJyPIK6wdGmYT4fIXu5vsKCpyD+0lM9KA+sRc+3O8DqYIdd6mkfPCmoZ10rOHmvxq
         p7wEJfalWkK3GYwEZpr4k2u3UYmvW3X6XeMhMaPA9/aYLq8VpLR2CuQxotzMKtyvbLKv
         hz5lnBvQbmbKtqbDUkMBK4fPxi2m/lpleOrz0Q+6c68Qe8tVZnimwzSQ9SmbYn6oe+7r
         4B1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797641772; x=1798246572;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=v59HBywYJyx1p09WJkbUirPxSJFWKpMgTsp92Hz5T0M=;
        b=XWsDhTbNVBEI5YiAN6AMsQCHHois2X/S7yD8oEYro1DOt6q5RRW6oRuIURDJI2sHOj
         I1hqFB6X+d9ZD+SEqd9t39qKXSoskBDv/gve5jtFC8Gwj9+o00fKwHw2pSmK0HjPmUy4
         JSHf1DYkMvfRlZG0YQ4gz4PLMFkJdDLWKdP1q/RQsBECt5x1KJNxFNJ2yCcTb6jmaEya
         OY5FJdUxtJYPmFBCnc3eK3VNvx7/6KhGuV5zLYs0hKXyjswcWR+qc8wG5rWNlevutq2/
         GSQ+n8JM0xJebIyLHlEYghDIIdT0rqrevkkkoyE0nXX/JL+pcB68i4yg9OG98Lh7gnN7
         PE/A==
X-Forwarded-Encrypted: i=1; AL+hErHmMHD5R59E7uGNgH4cKWvSfAzthB0ldY3sRBs5Mf58D8XXt0ngB420FlTypx0Fqu4swXiMcASB3k4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG713x0K65rKngbO32W57AWtDZnfzDOatNiYYcVrcPXkd3YIhx+
	R1aGGDnmEqkm+G+cWLAapkhf0rpXlh6tdnS3LTOrQH4ovfprIpCNViyN
X-Gm-Gg: AZFdTZfjPcqpggYxpaN+KjQiozQ2+I3MzM0P3th6dLupl7IZ45UAveNVTheZVQfP6W/
	fbcukhIFOeRPah6NdI0i62PnNjuo9bqy7QBml0eU6oXHn0sd1JUqeGr2d34raxJGR/vO/SurXid
	SFJsKkX8+jUHywDwCDvcB2Eu9KuzLAt2cCuTZpUiMNOo7A4pqKjiSsKNQtY11QSHr8FWBue1UDo
	TWztA3MUH9rfZ2Fayo7YGY4/AajAogJOuBS9NXAukk3NbmaudqzTmzNi7QwOQHv9mxjGTZYZDqH
	UhBO0lZONS2lV2Y5uw7o6jjeA4ImYsBLC+QlKaTYaL0iCDdLCRawZ35eouhkcyezIbfj2MJFoQT
	CDc6DV2CZGS26zrj/tGOq1k3ApA1G/w+au6UfbjyWjvjaKPfvUwP1m/grYQok6AFLKG4m2vlhau
	GPPas5Te1EHiek9rApZ7FNZX1IGDE8KblDAKQWfwDd5fhmqbFChD+rP/1UTNkZ8kOn8eQCB28bV
	6X9lR5bd82+yt782U6OKz76Fn3Lf/MMdNEqJ3gGOWUMGvXnElWsjKuLHjUucYYVfdZwK37oQMtD
	rA4MYVrt055kzx/ZK/82KdadoqKkVodX3ABcBhvkJu0LoM+A3eCsXe8nC4ArGQGdmTmcVWxlAwp
	VOaKdJoew/S+8cIXNFCWgFJCQ/g==
X-Received: by 2002:a05:7300:5624:b0:36a:2f6c:490e with SMTP id 5a478bee46e88-38a92202f82mr1805841eec.6.1797641771603;
        Fri, 18 Dec 2026 16:56:11 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300b51sm659380eec.8.2026.12.18.16.56.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:56:11 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Sat, 19 Dec 2026 09:59:21 +0900
To: Anisa Su <anisa.su887@gmail.com>
Cc: Davidlohr Bueso <dave@stgolabs.net>, dave.jiang@intel.com,
	jic23@kernel.org, alison.schofield@intel.com, ming.li@zohomail.com,
	icheng@nvidia.com, benjamin.cheatham@amd.com, unsung0317@gmail.com,
	linux-cxl@vger.kernel.org
Subject: Re: [PATCH v2 00/10] cxl: Userspace background commands
Message-ID: <ayXW6fRXw17IWqpp@cxlqual>
References: <20261202154404.4016305-1-dave@stgolabs.net>
 <ayXQNhZxQ57IC9Mi@cxlqual>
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
In-Reply-To: <ayXQNhZxQ57IC9Mi@cxlqual>

On Sat, Dec 19, 2026 at 09:30:46AM +0900, Anisa Su wrote:
> On Wed, Dec 02, 2026 at 07:43:54AM -0800, Davidlohr Bueso wrote:
> > Hi,
> > 
> > Changes from v1:
> >  o Dropped handling Activate FW asynchronously. Nothing bounds how long
> >    an activation may take, so there is no good answer to how long the
> >    firmware upload should wait for its result. Deferred until the spec
> >    has the device report it. Patch 4 is what is left of that patch, the
> >    decoupling from security, and Jonathan's tag is dropped as such.
> >  o New fixes in patches 1 and 2, and new patch 7.
> >  o Fixed the cxl_test build. (Unsung)
> >  o Converted to scoped_guard() and clarified comments. (Jonathan)
> >  o Rebased on v7.4-rc5.
> > 
> > This is v2 of the mailbox background command series[1]. It lets
> > userspace make use of the background operation capability, with the
> > kernel aborting such an operation whenever it needs the device for one
> > of its own, and adds Populate Log as the first command to use it.
> > 
> > v1 has been sitting since June of last year. Unsung's work on online
> > firmware activation[2] ran into the same background handling, and the
> > discussion there is what brought this back.
> > 
> >  o Patches 1-2 are fixes to the existing background handling, and can
> >    go in on their own.
> >  o Patch 3 tracks which commands the CEL has as background capable.
> >  o Patch 4 moves the async handling out of the security state.
> >  o Patches 5-6 no longer hold the mbox_mutex while polling for a
> >    background command the kernel waits for.
> >  o Patch 7 adds the return codes an abort request can come back with.
> >  o Patches 8-9 allow userspace background commands.
> >  o Patch 10 adds Populate Log.
> > 
> > Testing was done with cxl_test and the ndctl suite, and with the qemu
> > based tests at [3], which also carry the qemu fixes they rely on.
> > 
> The DCD I have access to supports component state dump log, so I was able to
> test this patchset on HW:
> 
> mem0: 7 supported log(s)
>   0da9c0b5-bf41-4b78-8f79-96b1623b3f17  size    144  Command Effects Log (CEL)
>   5e1819d9-11a9-400c-811f-d60719403d86  size 6291456  Vendor Debug Log
>   b3fab4cf-01b6-4332-943e-5e9962f23567  size     80  Component State Dump Log
>   f1720d60-a7a9-4306-a003-11948f9e077c  size  21764  DDR5 Error Check Scrub (ECS) Log
>   e6dfa32c-d13e-4a5c-8ca8-99bebbf731a4  size    128  Media Test Capability Log
>   2c255522-8ce4-11ec-b909-0242ac120002  size    240  Media Test Results Short Log
>   c1fe0b3e-7a00-448e-a24e-a6aabbfe587a  size    944  Media Test Results Long Log
> 
> kernel = v7.4-rc7 + this patchset and CONFIG_CXL_MEM_RAW_COMMANDS=y.
> Used a short libcxlmi test program[1] to issue Populate Log:
> 
> [  516.759937] cxl_core:cxl_send_cmd:704: cxl_pci 0000:0b:00.0: Send IOCTL
> [  516.759942] cxl_core:handle_mailbox_cmd_from_user:663: cxl_pci 0000:0b:00.0: Submitting Populate Log command for user
>                 opcode: 404
>                 size: 10
> [  516.759951] cxl_pci:__cxl_pci_mbox_send_cmd:318: cxl_pci 0000:0b:00.0: Sending command: 0x0404
> [  516.759989] cxl_pci:cxl_pci_mbox_wait_for_doorbell:75: cxl_pci 0000:0b:00.0: Doorbell wait took 1ms
> 
> But there was nothing in the log, so the Get Log after sending Populate
> Log is empty, so only the timestamp changes:
> 
> [1] baseline Get Log
>     Get Log: RC 0 (Success), 0.1 ms
>     80 bytes:
>       0000  00 00 00 00 00 00 00 00  98 4e 77 94 f5 7c f2 18
>       0010  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00
>       0020  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00
>       0030  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00
>       0040  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00
> 
>    98 4e 77 94 f5 7c f2 18 │ 2026-12-18 23:29:55 UTC
> 
> --> issued Populate Log
> 
> [3] Get Log until populated
>     polled Get Log 1 time(s) over 0.0 s, final: RC 0 (Success)
>     80 bytes:
>       0000  00 00 00 00 00 00 00 00  a0 31 a1 06 2d 7d f2 18
>       0010  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00
>       0020  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00
>       0030  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00
>       0040  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00
> 
>    a0 31 a1 06 2d 7d f2 18 │ 2026-12-18 23:33:53 UTC  
> 
> One thing to fix: Clear Log is refused for component state dump log,
"fix" isn't accurate, since this series doesn't touch it, but something
I came across

And I meant to give my Tested-by: Anisa Su <anisa.su@samsung.com> for
patches 3, 4, 6, 8, and 10, which touch background cmd handling and
support for Populate Log.

> which only allows the vendor debug log:
> [  516.760491] cxl_core:cxl_send_cmd:704: cxl_pci 0000:0b:00.0: Send IOCTL
> [  516.760496] cxl_core:cxl_mbox_cmd_ctor:439: cxl_pci 0000:0b:00.0: Clear Log: input payload not allowed
> 
> I did not test transfer/activate FW.
> 
> Thanks,
> Anisa
> [1] https://github.com/anisa-su993/libcxlmi/tree/populate-log-tests
> 
> > [1] https://lore.kernel.org/all/20250617193611.564668-1-dave@stgolabs.net/
> > [2] https://lore.kernel.org/all/20261125124358.3583223-1-unsung0317@gmail.com/
> > [3] https://github.com/davidlohr/cxl-bg-tests
> > 
> > Thanks!
> > 
> > Davidlohr Bueso (9):
> >   cxl/pci: Reschedule the poller with the capped timeout
> >   cxl/pci: Preserve Mailbox Control bits when ringing the doorbell
> >   cxl/mbox: Track background commands from CEL
> >   cxl/mbox: Decouple async background handling from security
> >   cxl/pci: Lockless background synchronous polling
> >   cxl/mbox: Stronger cxl_mbox_background_complete() semantics
> >   cxl/mbox: Add missing mailbox return codes
> >   cxl/mbox: Allow userspace background commands
> >   cxl/mbox: Shout upon async bgcmd race
> > 
> > Ravi Shankar (1):
> >   cxl/mbox: Add Populate Log support
> > 
> >  drivers/cxl/core/hdm.c       |   2 +-
> >  drivers/cxl/core/mbox.c      |  45 ++++-
> >  drivers/cxl/core/memdev.c    |   7 +-
> >  drivers/cxl/cxlmem.h         |  53 +++++-
> >  drivers/cxl/pci.c            | 318 +++++++++++++++++++++++++----------
> >  include/cxl/mailbox.h        |   4 +
> >  include/uapi/linux/cxl_mem.h |   1 +
> >  tools/testing/cxl/test/mem.c |  10 +-
> >  8 files changed, 334 insertions(+), 106 deletions(-)
> > 
> > 
> > base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
> > -- 
> > 2.39.5
> > 
