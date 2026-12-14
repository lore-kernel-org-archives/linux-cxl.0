Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217498;
	b=jHb2CDheMhSfilRVkRqMaJfGUuxe6IBCCQYoCWBBIkwcBFnQz6DJnM2SRirKFH7PVMcw
	 e5ddgWaHuj6ygZ8/dnL4yP6kntRx+VZBwCDvJoxBbdPc68qmHiDNEoFIJoV2LoXXgjs+F
	 rU82j1HUwB08SdjkLCEdodzifj6YEm0haN2oLHI7ImlI/lp0LdUv19XL+NEk9jloN5waR
	 Ei72nX8MarYWYGANA2uOhF5AgGa/JHAgRpgWxl0xKcEcFP1D2xm3IYCaq55wapnNFZ8vT
	 z2WFWY7sYlKMGs4WvzBIUzxX98z4rycx+c6fQmc1D+i3Tbbr7Xz0C9CIUT8JF/e/sQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=1AnTCqwO30GlIxH6rfEXdrKiYZGnipkx64h7GBapVuc=;
	b=lW550XU8rVtpFKQOH7AI/t7YZk4TwkLw1YPja/z78z2F5RKYB491f4iDJMe2Z4X+cpk2
	 8djxNhJxCghNbTHdm5sXDZ0mcOCdyF/7n42FBqLI8fT9/0GaNsyp2cbrgAGaSMOfmCqfD
	 wS6AM5UjKNQ1rL/ARIVKa8i5mMHwEFWfytgduxFJwr6lOpfmHIG1S0yn2ZLhwm1Acuxv8
	 j754oSFhL1Ql6ReaHZrwfrKCk1AcKLmbWM03LlImztg3+IqWrmGmZxy3owMGpjemYusVL
	 9qGGhHobz3MfU0a3PYC82IIqegerPobCX7QxtlIXJj5wvfVt7tyCxsGZAVlktqk7Vpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KaCxAqBY;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD07C60A262E
	for <linux-cxl@vger.kernel.org>; Mon, 14 Dec 2026 03:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD07C60A262E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KaCxAqBY
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-574ae6cc614so2705384b6e.1
        for <linux-cxl@vger.kernel.org>; Sun, 13 Dec 2026 19:04:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797217497; x=1797822297; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1AnTCqwO30GlIxH6rfEXdrKiYZGnipkx64h7GBapVuc=;
        b=KaCxAqBYw/bt5Hq3DahFWOknHuHU3ZkobSDJ2FNy951ASBIclqqDjD4FkfrLpvxOBA
         VaEBgXxyDXB8HI8I3UnmW6DEXrzeH0k5J2dtp43tB9+bWiZv4ng0XKW8VdnKsduHDQcM
         Yij2fdQPKj8YXpyXZ7RFjyREnr4kf+qdOMtHsillZ9T8vhBGIrYFEeX1idzMptJCtqO+
         NXXQzJdc2Esgv89Mku5cpo6F8nZfMj9hZc7QBz1wtibB+0yjMHkOb3KspaVu49buWN/e
         l+mXu9UAnUg67HEe5E6+FsW0fJgf5/Zxh0Usg4oe516JJ0s3F4ZtvIkCz4zV8H6wACNe
         SZNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217497; x=1797822297;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1AnTCqwO30GlIxH6rfEXdrKiYZGnipkx64h7GBapVuc=;
        b=tXCEjma+VRDhFiAF66AL21lEAYQgZpBnp3nXdEFdmEvGPRD8tFAShS1YTuh26YObi0
         xAFrJ17KD+sN4YatI5wT+egvZs6eefSMcHC3dLe6sbSApwqBdrlDu5/xOBSVTh4oM4u/
         01ju/eIHL8x9n9P5LYn0ApI+iEFg5ydYpk8co1agOZkltQhO3wfBqVEbQ8vsOXAtK9SX
         E86Rom5DleSlkjqLcIQRiRhS714aiCWhfFF/wDjM7rKFWC6TCXYEG+EaVj2kXBZxsXkT
         l5toqMSvrcBYSmAMuXKYDdKag7OL1Eu/Fa9k/3qwIfqd6rL5AIAQ04QGktx9D/b3LKfC
         z4zw==
X-Forwarded-Encrypted: i=1; AL+hErGQbPbNz6X5EATzBNrQfKKz6YioLJ0X+UWqYLQJL3X4+DVl/6GwD3lgY4NSk5iMecCi5jkVojzkuQk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BqX/ZnhTGuPnQLOJcWjvieeduAVkpI3AHKZt+owPItmM02ext
	72ZC6lSS2MDgAaUSJyb+kV3fZoh+Nog84jQPoazBeH8U9/aquyRzWgp4dIwPHwzm+u87mp4EdCy
	BxQ1HQFU/twxO548xFWmKSD/Fgg==
X-Received: from iohf2-n1.prod.google.com ([2002:a05:6602:a5c2:10b0:9ea:d3e5:958d])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:4dcd:b0:71a:eb80:7546 with SMTP id 006d021491bc7-71c5b4a38c7mr5284173eaf.35.1797217496566;
 Sun, 13 Dec 2026 19:04:56 -0800 (PST)
Date: Mon, 14 Dec 2026 03:04:46 +0000
In-Reply-To: <20261214030448.2826328-1-souravpanda@google.com>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261214030448.2826328-6-souravpanda@google.com>
Subject: [PATCH 5/7] vfs: allow fallocate() on character devices
From: Sourav Panda <souravpanda@google.com>
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, souravpanda@google.com, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

vfs_fallocate() returns -ENODEV for anything that is not a regular file
or a block device, before it looks at f_op->fallocate.  Let character
devices through as well, so that a driver can implement ->fallocate().

No character device in the tree implements ->fallocate() today.  For
those the only change is the error.  Instead of -ENODEV they now get
what the checks further down return, which for an otherwise valid
request is -EOPNOTSUPP from the f_op->fallocate test, as for a regular
file on a filesystem without ->fallocate().

The first user is device-dax, in a later patch, where punching a hole
releases device memory.  An ioctl could do that too, but
madvise(MADV_REMOVE) is implemented by calling vfs_fallocate() with
FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE on the mapped file.  Going
through ->fallocate() lets an allocator release part of a device-dax
mapping with the madvise() call it already uses for shmem.

The permission and sanity checks in vfs_fallocate() are unchanged and
still run before the driver is called.

Signed-off-by: Sourav Panda <souravpanda@google.com>
---
 fs/open.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/open.c b/fs/open.c
index bb484b07390ac..95ae2d2c1f075 100644
--- a/fs/open.c
+++ b/fs/open.c
@@ -321,7 +321,8 @@ int vfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
 	if (S_ISDIR(inode->i_mode))
 		return -EISDIR;
 
-	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
+	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
+	    !S_ISCHR(inode->i_mode))
 		return -ENODEV;
 
 	/* Check for wraparound */
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

