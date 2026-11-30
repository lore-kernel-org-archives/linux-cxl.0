Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036193;
	b=BmBgbmWY1aRNe6MKbxomcxnqYqVp5HNew/2c143CQP35c3ZVzzJZ3HE8uH1KNayusgGM
	 IwfynHyqI26qkiZcJyA3urBl77YxVor1VFU2Wplm8ZI/UdraEWxGGeMiud/jLO4TKSliy
	 jRj40vHdbN9s/vbBj/G5Jg3DS0YZWTfSmmSy4lEI+KMmFWlcifpaHSKxFWSjwSl4lIn9n
	 7Go8SJGMmNyfJSKfP53ScsVh7VXybcpUnqoaLvuNqfyzbjeBHyoyH12z0ZwnD3xiCnyGG
	 VjIWQLPFaR+3Ug/wUNh9LxrVhfQn6KopCFvUT4N3Oxa6oCwgsYh915CYf7ph1asdPKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036193;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=mSMWpxcfuA1K8OzwYasdPDH7ZOGuONs3LG3Y+iQKNA4=;
	b=xkNVCxsxo8Tx53RexOwR3EKpZLphu/tU+87b31BGQ/MmvqQ/z6dg0Fg7021WM/5U9ANd
	 Yd+1H5bC0e/GwheQFyMgl3oareDe3EBwHQgAOgHvhSeOlfsseJxyA6vyBBh85kOpOClXW
	 bOsPEBV2StRUKgoywrnKHdyW99VWE7kPweW1io5VU9qG6roSgIsoDjaJap8pZrn+H1nX3
	 zwj1qMWBZgra6vFW+DB4VUQ6SKi/P7qN1aL/2X5lExMYRDBCPS68qtQOwMZE1wsq2jFF5
	 gf30eB0JlqPz+5NhWPQ3pKL26vg5ijrcQ3uluhT0KnSVGvT3QLO+9bsWULpsB+D9R4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QUWrNbiC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C975606A320;
	Mon, 30 Nov 2026 10:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QUWrNbiC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79ED01F008A0;
	Mon, 30 Nov 2026 10:56:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796036192;
	bh=mSMWpxcfuA1K8OzwYasdPDH7ZOGuONs3LG3Y+iQKNA4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=QUWrNbiCZMWKJmtbGYThe31/69d4iJmBgzQuWi+BZEYtHZpU2W1YKWwzaTUkHj1n6
	 zsBj0oXSBdo5ONiTOOmyDL0o5ebOu1VQVrQKPQdvliwP84VV9lYIMXOitxIoYHf6J8
	 KVUffmk6jVuVvl3HU+i/xjIQNPkJ8Xf5Uwv096C6FfSaY6FHQsy6c8/JE7oqyqhIpf
	 4SdozBKOcwh9QxhKI9NSYov/RvvbpTW7QOLYqBDwLZ9Xuw4LIZQH+JrxX6hO0Skya4
	 tJlZ97p9i1agQLNcMvu4d/SkASZOXj9+SVxVuq+Xfs/iHKh44NGf0hheC3c63As7Zr
	 tEmg89RbeZsrA==
From: David Hildenbrand <david@kernel.org>
To: David Hildenbrand <david@kernel.org>, 
 Oscar Salvador <osalvador@suse.de>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261130-feat-memhp-try-online-node-v1-1-b65dd4a9af92@linux.dev>
References: <20261130-feat-memhp-try-online-node-v1-1-b65dd4a9af92@linux.dev>
Subject: Re: [PATCH] mm/memory_hotplug: return early from try_online_node()
 for online nodes
Message-Id: <179603619019.5163.7031883770685052728.b4-ty@b4>
Date: Mon, 30 Nov 2026 11:56:30 +0100
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0

On Mon, 30 Nov 2026 01:37:51 -0500, Qiliang Yuan wrote:
> cpu_up() calls try_online_node() for the node of every CPU it brings up,
> so that a CPU on a memoryless node that is not online yet gets its node
> onlined first. try_online_node() takes mem_hotplug_lock for write with
> mem_hotplug_begin() before it checks whether the node is online.
> 
> mem_hotplug_lock is a percpu rwsem, and taking it for write waits for an
> RCU grace period unless another writer released it shortly before.
> Bringing a CPU online through sysfs, as done when hot-adding vCPUs to a
> VM, therefore waits for a grace period although the node of the CPU is
> almost always online already.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: memhp-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/1] mm/memory_hotplug: return early from try_online_node() for online nodes
      https://git.kernel.org/mm/core/c/1a4211ca

-- 
Cheers,

David

