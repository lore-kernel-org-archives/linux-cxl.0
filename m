Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969393;
	b=aMw6iTS2/3BuhSgEFa5Fjyim5Imty8yj0lF1GynGmMqbPpWNxDYKc9V2vHWGLawfouvk
	 x0ZVzBa7zVcTB4DOy8jCI5UleBudWMuUUobBU0+I+ZpVod4jI4+g8uDuFnxxtj1uwwQOV
	 92QqYhxoqFlCy4paiwZ+xCF5AjZZZw2OhKf0AamqxhuxXjSG+jNg302bDgu/fKRIMAp3o
	 2BjdSMm1q0PCDMMdiOGKcH9hfZ54hL1IqHgdXnAZwNkfusxj3DHbCXt1sdOKY+0p91xVH
	 N5sSdb2o5z9M7cHBqDb1NXN19jGOK7z1O+/f4aZTEzaxNUP1OyACLMxQiVll3gUgIHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969393;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=8BqBLofnXiNk+3RgvR9SxtJy1Ad+IOoJQdJPNgfJlVw=;
	b=i89cwYTlIq3IieZZKjpzZXyQq8sf0hNIQAHzCmv9lDABUziGjjZaU2/hyx4yzNlRl6Sf
	 WzHN4aoxMkAE7loKZE0YcvF/aIZxdDqEfI5pmET9uqxLk8VLTW9aeDE3ZCUMqm442YaZV
	 tH5mIDNq08uCkXUuAuND+yFJBLhzcVdZzN7DhRGnZqST6Mu3H5bqRCEvfPsorhKEz7HhI
	 75Ebe5CHA/d6KRQ01jbn/upsilGg81e5GJowd9qOPkKeii1/dQxBHpZLeDVJ/QoiJM0g1
	 6WTNTdOR3m6mMFFH5vs8EBwDvZsQMNAOhj5Ffr6SbfgKJbVrMKLUFhU4oxIsx/ZyETQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UP/8Q8jK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60EE2606A31A;
	Tue, 22 Dec 2026 19:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UP/8Q8jK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BAA11F000D9;
	Tue, 22 Dec 2026 19:56:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797969393;
	bh=8BqBLofnXiNk+3RgvR9SxtJy1Ad+IOoJQdJPNgfJlVw=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=UP/8Q8jKpcdyvY/8RL6Qm3217qK62pHZ70rlECKEtZwjePUKlNvDZYSFTT1EFIXM7
	 EK1GmiHFUD+x/mPUCGpLboB9/XEHTtoKFlVvgmCBwbedDQsPEofzNYM8iRZyne+ccK
	 7NbyB58r3UZAyyZTncqQc+pd8tihCRVkPdyTqlNfXVX4BbxGhjKUHM02EBoRiyinyi
	 WxnB/+hi87eDMuuKggRZtSjRHaBKxhPorZxL7wkrzWGB7gDgh1XZAlxq72/tv5PWPY
	 NyxG9UmmZ9nk2B2uh3rEWPlkHFLiKMKsH4Nh704K2SZeFlHQVbMfkKc3vUCl1ogQP4
	 OoyVmnunWXFPg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32AC63808236;
	Tue, 22 Dec 2026 19:56:33 +0000 (UTC)
Subject: Re: [GIT PULL] Compute Express Link (CXL) for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <ce32ca12-e2da-40f8-96f0-ff863b7093e4@intel.com>
References: <ce32ca12-e2da-40f8-96f0-ff863b7093e4@intel.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <ce32ca12-e2da-40f8-96f0-ff863b7093e4@intel.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/cxl/cxl.git tags/cxl-for-7.5
X-PR-Tracked-Commit-Id: 6b178a07f250df126d1d2f156e6918d6bf166321
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: c742a59363fba2ef3928a97666b22cc0edc132c6
Message-Id: <179796939178.1166485.8201528927431538518.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 19:56:31 +0000
To: Dave Jiang <dave.jiang@intel.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, alison.schofield@intel.com, dave@stgolabs.net, icheng@nvidia.com, iweiny@kernel.org, jic23@kernel.org, linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org, ming.li@zohomail.com, vishal.l.verma@intel.com, Ben Cheatham <benjamin.cheatham@amd.com>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri, 18 Dec 2026 10:09:10 -0700:

> git://git.kernel.org/pub/scm/linux/kernel/git/cxl/cxl.git tags/cxl-for-7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/c742a59363fba2ef3928a97666b22cc0edc132c6

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
