Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298159;
	b=MqsT/Q4j7O7Fth7DMRIwPALWn5OcPjn8TBwuDOB5+nTDCwpWsEk9WN59/k8a09IBAsES
	 naeoMgBcg2EOKoPVH3X/JQQ6371FAE7xmf0xDor4zK1k1QkWRRyCdlzqSA0KhuprJ+aDx
	 iOseBo60+gqI21B2shVwVYkk1rui/pAU1Yj+ZpQDKlvcOUfCVjBoY6M0qXPdt9UGGnB/3
	 M7wF7ho62tAx3SqOloka0+gz1vLTMmVefhI7zJLl+ZPVX9wQt0dqXx240/+w6/4TNEoac
	 RvoX9yvDc9QG7NcYRYSGQ83uyeS6p8RJmcKlWYW5pEL3hf5cvz14fRpps36sOiciNyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Oe3nd4Jvnam9YPbSco8/sNmIcg6UdLREkyvYRet8LyA=;
	b=ApFDlmaUbBPGyuj2TN8IirKhpZGlijmOVJv1BCO6UCxH66hFKkOYLWVZZOqOO78qW1FC
	 BXJglIvAFNc2Yd5V6IkD3s47rqCzjFocUXcnJSvPdVGsFBrjGcqSYEOVnyyXHs9WXklkH
	 Etz9SvAlF1QycwI+V4xe4tHg5C1da77QuAUMiZbqK4YzkLI8n0a9inTTyTj7+8TlZyEX+
	 HTPLUGHrwROyEc5GgEg207gMmOL4NH8Rv5rMSL/V06lxb3VFlbCey9mAMLGaGYt18SHSH
	 JqC7MSQo1Z5l7n9ReH9KygsShdc4M2uWjVnNwb/FxNOr/Hj5Ud9+02GJdrD+iAG1hSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kbkT6LRq;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65526606A31D
	for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 01:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65526606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kbkT6LRq
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3282db206d3so435714eec.0
        for <linux-cxl@vger.kernel.org>; Mon, 14 Dec 2026 17:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797298158; x=1797902958; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Oe3nd4Jvnam9YPbSco8/sNmIcg6UdLREkyvYRet8LyA=;
        b=kbkT6LRqIsjpyvKEf/AXR6g/PnmFb3l9IyJz0SPUtQTAfTXqJ73lHpilFkor6OqQc+
         IOVfShuFEZk4n+KGVHZ2pNOIomt217+/4Ab/12iqeZ2KZpguRD5HHwgqS5OZ0dwoupRM
         UVR7uw4Axc02o2RNEINz7XYh7ABtW/ib1TctphaDwPcTkFSFRZJ947m7LqoIa5Csi1Gd
         f8vgMmoWjJtPSIHA3SDavh2rE7kSGuRPEKZFn0o/QSfPllHFG6oEo+sG0nvJYOZjMbFc
         aj5nNnHOBipuZpve1MqG4mPYfBZdbP90Xtp/VvULqsQmOgPJx3M63qntlFV7LMeYuj/N
         TbaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797298158; x=1797902958;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Oe3nd4Jvnam9YPbSco8/sNmIcg6UdLREkyvYRet8LyA=;
        b=t6RhSsGfn8bwATdXaprKjCucL31Dm12ApxK03SLiWKto4T1aFanzutS1mB6oQHpd2I
         GJiWJUJdy29GoqMdvROxzZkgD7l4JZAJlUsYykmywrFCM2DlkBTR1XOsR2Nmjpos1TEG
         xR/8kqYQj5NcFKh6PAeWm4viljBoCWwOJJba37HfLcDeas8nzi6oGimebkm+glka7atr
         WDF/ossW8cPVxFiQ53Gyupazgo9Its5Xpcqb45uNEWH+c2ehGmcSJM/vo7nsIfpIrmsm
         +yb/wzAdXrF3OMhiwSQNwg2tZlHtpktflVvEWjtvkn2M7Q0PthSTa3lJH2oUaZbnFdOP
         klNg==
X-Forwarded-Encrypted: i=1; AL+hErEafF7YUralAew9MxNxlcq6Zs0eTkpq4UPbc3EBlJqvBN0rCEknjuSBlOFubQo5CaMfGC8ECoVr+eI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGe6YViMHRxLyANP3F8NGrlkW5tRWkTDCyUcgM8qvAl63fa9qjk
	wYjuiCc0E2B/OJ91sx74Z/vp09Sre3oTZi3DIqwrfPL2Fu/F2G14UhJ0
X-Gm-Gg: AZFdTZd3GUKPpvW9MWvFTUXihZat+6HtqOCQbPLMOV+9qYsx7P8Cbrc9FlYcSVZYGIc
	aIJ4/+eUl5WMIWEpXZ69DNIYMu7IjnbTCk0c9Ua9tG1UaF2stjf4S938ipnTbSFpWA6cR0C9+he
	8PWQ8UgYYyqkbHkNJG0+hK2t57aaWvo9batZ+wVivRcqlk87PzDx27ivR4bC+ci+oPuj+kpsJWo
	lG16aQIbj1eAKnQC6an3Ly6b+eYUogKQS10jEeD9jm14e+wKq1qlbubUfcM3mooOHrNsz/N0ZZV
	T0cO2JW4SrXdsPh0W/qgUQlRocSS6V7tZM4f8LmamTYOpsR6jrEtlE9N68TDxCpXLO/NU8s67G/
	MDJ5LNE7uyfeKAYDH1fwA7/bWAJHY5jat5h3khNrChfJRhyDc9eeRdXbJgW+YJO+U+1Cv8uWRIb
	2gqiwEs9ltcQzbdDGBybHLllvxl+R68kqr41fMhKWY1PS9sMLQbVPNmbwNbteMn0LnQW/Eqr0n1
	KYeKb27tP8D/wmAptrCBQMe/r+1E+haqNSSHLFvPi/dCJBXwe8CfLY33Ze5Clnk1sufxs5Um28I
	+30cgJMQyTA1izvbopWMkAtpI6ab9fjwXspDS1QqsZ9XFv+aVld4hnKDSAM=
X-Received: by 2002:a05:7300:7496:b0:387:6059:8c31 with SMTP id 5a478bee46e88-389fc941d63mr11418025eec.21.1797298158463;
        Mon, 14 Dec 2026 17:29:18 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a99329sm798004eec.29.2026.12.14.17.29.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 17:29:18 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Tue, 15 Dec 2026 10:30:54 +0900
To: Alison Schofield <alison.schofield@intel.com>
Cc: Anisa Su <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org,
	nvdimm@lists.linux.dev, linux-kernel@vger.kernel.org,
	Dave Jiang <dave.jiang@intel.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Davidlohr Bueso <dave@stgolabs.net>, Ira Weiny <iweiny@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Fan Ni <nifan.cxl@gmail.com>, Li Ming <ming.li@zohomail.com>,
	Benjamin Cheatham <benjamin.cheatham@amd.com>,
	Gregory Price <gourry@gourry.net>,
	Richard Cheng <icheng@nvidia.com>
Subject: Re: [PATCH v1 00/14] DCD CXL Series: Dynamic Capacity extent handling
Message-ID: <ayCYToK61fHxEy-R@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <aw4u7uT-0QW8DHob@aschofie-mobl2.lan>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw4u7uT-0QW8DHob@aschofie-mobl2.lan>

On Mon, Nov 30, 2026 at 06:20:30PM -0800, Alison Schofield wrote:
> On Thu, Nov 05, 2026 at 08:02:24AM +0900, Anisa Su wrote:
> 
> snip to chat about testing only:
> 
> > Testing
> > =======
> > Build: every patch of the series builds drivers/cxl and drivers/dax
> > with CONFIG_CXL_REGION=y and =n.
> > 
> > NDCTL cxl_test:
> > - no regressions
> > - cxl-dcd.sh also passing although ndctl set is not posted with this series and
> > the tools/testing changes for mock DC regions is in the follow-up series
> 
> Hi Anisa,
> 
> The hardware testing here is great to see. A real DCD driven by a fabric
> manager over MCTP, covering a multi-extent chain, a repeated tag, an
> untagged extent on a shareable partition, unbind, an Add with no dax
> driver bound, and recovery after a reboot. 
> 
:)

> In addition to that I'd like to get something the CI can run. I get that
> nothing runs today without cxl-test changes, and some of the unit test
> depends on DAX, which is the next third of these patch sets.
> 
> Here are a couple of options that work w DCD still disabled for real devices:
> 
> cxl_test mocking:
> We could move the DC parts of the cxl_test mock into this series, with DCD
> enabled for mock memdevs only, so the add, release and recovery paths run
> against the mock and a test can check the tag_groupX.Y, untagged and
> extentX.Y devices and the responses the mock receives. This can exercise
> questions raised in this review: a tag spanning two regions, an Add response
> that fails, like an Add before the dax driver binds, a release during region
> teardown, and recovered extents that cross a decoder. (plus a few more)
> 
Made CXL half testable by itself.

Moved the 2 mock commits to this series. It also needs 4 CXL sysfs
patches (memX/dynamic_ram_1, tag_groupX.Y, extentX.Y, and
create_dynamic_rynamic_ram*_region root decoder attributes) so NDCTL can
create a DC region, check partition size, extent count/size/shared_extn_seq,
etc.

I'll send the NDCTL patches for this half with v2.

This does grow the series to 20 patches and the other half shrinks down
to 9. I was trying to keep both parts under 15ish?

> kunit tests:
> The kunit patches queued for 7.5 already adds a stub mailbox, which makes
> a quick* add for: Add and Release responses split across payloads with the
> More flag, extent list paging and generation retry, and the group
> checks, and a zero-length extent.
> 
> * quick may be unfair, but it's based on my recent experience using
> ai assistance for the cxl kunit series. Also I'd be willing to help out
> with any of these piece, cxl-test, cxl-dcd.sh, or kunit cases.
> 
I could add this to v3? But for v2, I've only added the mock stuff (as
described above), since it brings up the patch count to 20 + ndctl patches. Let's
see how that goes?

Thanks,
Anisa
> 
> -- Alison
> 
