Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797278061;
	b=wvIUjTY9LsKT5GoSgJX8K2uD0G6zAItTY0gIFK3cCq9Im82Og09yIKA0EtWuFspJeWXs
	 TRgHbAndkjqJ2FZxEsRLF9LWZzdmUHJgkRmWGp0VTcqJB4RqvYDp2+qkKTGsWRsTXJjEv
	 7GzCEt0EMCHTLHZgmGuLU0siE/VkFPy7QusrvjxjUMikCorOHayGvkgPiohFmz/DgG348
	 QS+fPEIc93KyFmMtdPYFKjP2iKj2c+llKTpvcPJGuXXDov3GPEKkVOGBILhfz9loJqc0V
	 W/CW7M6c6ayyzQ6Bl+/o2rXKS9NVWtjW9MkJhKUxxH8vjPtikdIKg7cQv/HnaYM1Zfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=hiMbe0dgQghv+fbolMPLE8i701qvGBzVn3bFZuCx0xo=;
	b=WjWY5ZFeVhh+uT4umiZIWa8+0Q2hxCLUhQMT7xoIAH4L2uXyx51uvtUt5znrjnJFQ3Th
	 YFEZ9If/LXeEmAvdb8Mziv7WH7lVccdcP8ZbAJdk5Q+OrYXjB3ByujTtsL05z1EgMT3Ki
	 8cF8zeQMjjrotUCYPqwY9I3NIbYv+Y7I+GfbB/i8VVUY4KYgmE04a8AxT2w2WCUA74UKt
	 bIZBZW8i2CN8p8wKMNGNP9pI8yhoej4XZGELCJRDLB36e3c4DfoGPmHtiVWEgZNeK1u1O
	 Di8JgjHOgnHPtwj9okeoxk4acjC4a2BIZAzIuseOxNIh94lTCk3n5b+8HFdUMlAUEUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGzkVjqk;
	arc=fail smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D50606A322
	for <linux-cxl@vger.kernel.org>; Mon, 14 Dec 2026 19:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82D50606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGzkVjqk
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-4a76f63b243so400059fac.0
        for <linux-cxl@vger.kernel.org>; Mon, 14 Dec 2026 11:54:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797278060; cv=none;
        d=google.com; s=arc-20260327;
        b=fbt8xQ6XzJIG3OhUwDtkWc1E5XOZGS6lt6AYWL1uBMmQeS3z4+4GVgTr8SrWa+1fMr
         YHNYhxFsaI4qSyvG5XRCuz4CYCOWpIz0KC7g+VepO4L3xh/7XDphjD3HmA/73lsipJa6
         VBBwIHmVpZFVpaNdVvUDr2BTtX0q+sVOgli6L8UBdEJiOxAVSbqzj/YO2nAbLLOnifBl
         523oriXAlCb+n4MY+gYGtxilZkv0D81EoCFqorN95XDQxMWi+tN5CT/3CuOtofmXEvmM
         vUGqUU6KjiirFXYb1KMha5DJszeks6qrsov9As/r4oN383GxUiknenkaydCDuppzV/jU
         yalg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=hiMbe0dgQghv+fbolMPLE8i701qvGBzVn3bFZuCx0xo=;
        fh=Xg28yf3QERFxFihI9O3mKcNH1m3cp3dwWDR4zvNZbWs=;
        b=AhLkbohNRMWQ4glA2t49hUFBhJd7h7ilDLv/L2YFWBBF2lKEIrwFWx5qs5ocOi9XQz
         YuuRk1XXB75bRWdb4W+uh09RFhD1Gnv9AOdQXFLx8NpDrCQqHBSj+nUqae5iAJcG0hdE
         CnZMGkmTJSUVIDMlnCh9M/ZWJzD2vs4QiSfoawaY9kyuSusB2eVNRUZQtePjpOvpOIUM
         zcMJ7ReeTsASLo3uFwAF7ALiFFps1Tzx8eziUHMH33PKyRpvumiiv8KUSazUYebPoKgh
         LJMeLL8aVgHJ21OUijgF4jzwgVy0hz2UG2ptpgIQtTl2ncteAINBl0TKP2ModopE+AIW
         jnlw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797278060; x=1797882860; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hiMbe0dgQghv+fbolMPLE8i701qvGBzVn3bFZuCx0xo=;
        b=CGzkVjqkaNcnRgx0GU+9D3pNHm0NxY+C0zY2qf3YoUC4KDPox5lVkmd+6B0MnqGSFp
         fP0fn+fkgkqWUMiH/kYu2ZlqGdzpuYg1ncnfe0kORB7qE9fxSl5ajfi810nB6LOVJHwA
         yIZlDquLnrtDM8Y777rJHwJhrEJNV5SWrTKl42cRIgAq074Jh8KdfBB+eYZAyniwyK+W
         NjzXgJffRgVZ0Lp35LkigcGL5kBDXakcaYZkPrbpIZ48L3XeILtSxTuKkSllCoJYILPY
         5Mx4xfK79273gKF0JRG5OJuQABL1ZHn6QYiKqCkHcX1ttjx+4YcDgpaGtQHWPucaBEfF
         5SAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278060; x=1797882860;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hiMbe0dgQghv+fbolMPLE8i701qvGBzVn3bFZuCx0xo=;
        b=eO66oEm9JBskyM05eMrRmNLCHtTLptgb1m7rSmQ/+Dmy8gyaeNAZy1scevjJ6jPyDR
         +ZcMjfnTO3fLyhE5Z2oiRD3welm83eQPKreRiM5vADeaso4RkWdKEbt7xVShUEKa8j01
         riWLoUstdUqUAcqOPE7s+sJv77HY66bn83nKwop/klc1UK4ByilyzmsRLq4huHMns29C
         E5EtblrYQZpDf8C/HL5mlUR0UVeszu/Iv7B8mz9PYY1+lTHBzFAwrkmgqHGXyxaPnTgF
         tBX64Hh7X2xE5pq7tcLpXlNMHxloKYwlr/86793D2MyluWsDpIXfFnYH171LcJP5Cw4T
         rA6w==
X-Forwarded-Encrypted: i=1; AL+hErGbbx0PRhqvKoHDXcop/LIcqUnBvwQV2ibEKB4qhVQPaI/oMOHooiJlODRHe6+bxNe8YiL1XOtdkbg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFridbA2dv6PFNY52J3ROVkchaSsrvXUBMgeXnXLzz9J3GDSxam
	RLgjae7q/6ZenmqG1Z59IM7NZu/StREfUawZp8RVeN4DLSkL/sk6/WL3Kc5u6VhOmxbqxrPYkNn
	iuavNAcf9CpCuIzDp8w1VZhuHaoOPbcU=
X-Gm-Gg: AZFdTZcLo2OYF6uhewuaYPrhBX1c6Qou2ZMz6GNiW3CUE8oeLPOL3kUL+i+pZWc0I1V
	5sITpNHkFD7xH9wj82pj+H+qv4xITFpJs6GsphKwhFiY2b0VVCHb3mJKoHFHonAPNCJwX8r9hJn
	uZujeyuA+xqbawd0v5M6O2JOPxsxrFO5uojD3zgElsaqTN++EPTO4mRn/FZwphF8Mnsqr7/1/tR
	J8A+uNzIEuWtcqX/GbFmqFbQ7fbnbKAVs47Dlkhso57WKXsP5Oy5tRlkq5lM3I/tJhR0z9uKbSj
	QeBzzIX/GMRhUGZPjqjSVcNocG6zCLtKcwQT3n7tQPUFKCe/Kf9RtfKmqWqEX70JkHFjmcf1w/E
	tK6FcLnZ/PZYbleOsnA4748KMMUuuaKVwXFVJwuc4
X-Received: by 2002:a05:6870:610a:b0:4a7:1eed:e440 with SMTP id
 586e51a60fabf-5064d71934bmr13216fac.42.1797278060406; Mon, 14 Dec 2026
 11:54:20 -0800 (PST)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
In-Reply-To: <20261214030448.2826328-1-souravpanda@google.com>
From: Pankaj Gupta <pankaj.gupta.linux@gmail.com>
Date: Mon, 14 Dec 2026 20:54:08 +0100
X-Gm-Features: Aa3M54q96tM2bYagFaWSFPwtIA8JkImyBarIzKcm17Wo_qKB19kEuUnbEOx4u6E
Message-ID: <CAM9Jb+hB97Z6Rr2seusZKAw1it-MnqW0Jg_8VaHX7oOonaYWHg@mail.gmail.com>
Subject: Re: [PATCH 0/7] virtio-pmem & device-dax: host-backed range discard
 via fallocate() / MADV_REMOVE
To: Sourav Panda <souravpanda@google.com>
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, mst@redhat.com, jasowangio@gmail.com, 
	eperezma@redhat.com, viro@zeniv.linux.org.uk, brauner@kernel.org, 
	iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, shuah@kernel.org, 
	david@kernel.org, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Device-dax on top of virtio-pmem is a cheap way to give an application
> in a guest a large heap.  With 1G alignment the guest spends about 4K
> of struct page per GiB instead of 16M, the mappings are PUD entries, and

This is interesting use case.

Is there host side code (QEMU or another VMM) to try this with?

The RFC said the virtio side needs a spec change that would be sent
separately. Has that been posted somewhere?

Thanks,
Pankaj

> the guest physical layout never changes.  What it cannot do is give
> memory back: fallocate() on /dev/daxX.Y fails with -ENODEV, so once the
> application has touched a page the host backs it until the device goes
> away.
>
> This series lets userspace punch holes in a device-dax instance, with
> fallocate(FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE) or
> madvise(MADV_REMOVE), and passes them to the host through a new
> virtio-pmem discard request.  The host frees the backing, for example by
> punching a hole in the backing file, and the range reads back as zeroes.
>
>   Guest
>   userspace     fallocate(PUNCH_HOLE) / madvise(MADV_REMOVE)
>        |
>        v
>   vfs           vfs_fallocate()                              [patch 5]
>        |
>        v
>   device-dax    dax_fallocate()                              [patch 6]
>        |          1. block page faults on the device
>        |          2. zap the align-sized mappings covering the range
>        |          3. -EBUSY if any page is still referenced
>        v
>   libnvdimm     nvdimm_discard() -> nd_region->discard()     [patch 2]
>        |
>        v
>   virtio-pmem   VIRTIO_PMEM_REQ_TYPE_DISCARD {offset, len}   [patch 4]
>   =====|==============================================================
>        v
>   Host VMM      punch a hole in the backing file
>
> The granularity of a discard is whatever the host can free, 2M for a
> hugetlbfs-backed region say, and has nothing to do with the size of the
> guest mappings.  Device-dax only has mappings of dev_dax->align, so a
> discard zaps the entries that cover it and lets them fault back in at
> full size.  Guest mappings are never split:
>
>   guest mapping   |<------------------ 1 GiB ----------------->|
>   host backing    | 2M | 2M | 2M | .. | 2M | 2M | .. | 2M | 2M |
>                                         ^^
>                     released to the host; zero-filled on next touch
>
> Patch 1 fixes an existing bug in the mmap() offset check.  Patches 2
> to 4 add a ->discard() hook to the nd_region and the virtio-pmem request
> behind it, patch 5 lets a character device implement ->fallocate(),
> patch 6 is the device-dax side and patch 7 a selftest.
>
> Changes since the RFC:
>
>  - Patch 5: let every character device through instead of only those
>    that implement ->fallocate().  One without it now gets -EOPNOTSUPP
>    instead of -ENODEV.  (Jan Kara)
>
>  - Patch 7: the selftest no longer defaults to /dev/dax0.0.  It
>    overwrites device data, so it now skips unless DAXDEV names the
>    device.  (Sashiko)
>
>  - Patches 2 to 4 were one patch.  It is now split into the nd_region
>    hook, a refactor of the request path and the new feature.  The
>    ranges are checked in one place, nvdimm_discard(), which also
>    refuses a read-only region.
>
>  - Patch 6: reject misaligned requests before taking the per-device
>    lock for write, clear the device_dax binding flag before waiting
>    for readers on unbind, and fail a request that the ranges of the
>    device do not cover contiguously.
>
>  - Patch 7: use 64-bit file offsets on 32-bit builds, and skip on a
>    device that is too small.
>
>  - Rebased on current mainline.
>
> RFC: https://lore.kernel.org/linux-mm/20261130012354.1894611-1-souravpanda@google.com/
>
> Sourav Panda (7):
>   dax/device: validate mmap offset alignment against dev_dax->align
>   libnvdimm: add a discard operation to nd_region
>   virtio_pmem: factor request submission out of virtio_pmem_flush()
>   virtio_pmem: add VIRTIO_PMEM_F_DISCARD
>   vfs: allow fallocate() on character devices
>   dax/device: add fallocate() discard support
>   selftests/dax: add devdax_discard tests
>
>  Documentation/ABI/testing/sysfs-bus-dax      |  10 +
>  drivers/dax/bus.c                            |  42 +++
>  drivers/dax/bus.h                            |   5 +
>  drivers/dax/dax-private.h                    |  17 ++
>  drivers/dax/device.c                         | 195 +++++++++++++-
>  drivers/dax/pmem.c                           |  15 ++
>  drivers/nvdimm/nd.h                          |   3 +
>  drivers/nvdimm/nd_virtio.c                   | 153 +++++++++--
>  drivers/nvdimm/region_devs.c                 |  45 ++++
>  drivers/nvdimm/virtio_pmem.c                 |  31 +++
>  drivers/nvdimm/virtio_pmem.h                 |   7 +-
>  fs/open.c                                    |   3 +-
>  include/linux/libnvdimm.h                    |  19 ++
>  include/uapi/linux/virtio_pmem.h             |  49 +++-
>  tools/testing/selftests/dax/.gitignore       |   2 +
>  tools/testing/selftests/dax/Makefile         |   3 +-
>  tools/testing/selftests/dax/devdax_discard.c | 259 +++++++++++++++++++
>  17 files changed, 818 insertions(+), 40 deletions(-)
>  create mode 100644 tools/testing/selftests/dax/.gitignore
>  create mode 100644 tools/testing/selftests/dax/devdax_discard.c
>
>
> base-commit: 368c8aaaef5e76664339c54d364cd65e0a1970b0
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
