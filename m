Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356350;
	b=mJXw/ln+/JehNPXlfnnjzL/zP+ro79rHb9ZzJszHaETpXbdIbUvhvF4AKSq8SPGtO/5p
	 iNULVuGEk9wCdneMaGb2JEEfpcWYZZ9Ui0iy+Whg4NJAok2lnsG5fZA6VpLvWD7pE9Jra
	 c1jTwKtuv7ErjlH3sxj4dFnHx/woIBEnmgOHLdCSUlRoSpWZpo3X01c2G8WrxwgD1VcWt
	 TB4RyBldgcwTnCtAzBp5cbf/Kl9h6ddw+mmFdwz/+sw+v7/q1bB2sriSlDs9t2ltfzIvj
	 Rv5Efap9eXlqWiJOfwxfhS2rT6K4bJqIxzbYF50TdIup7M1UPh4m8VeNJ3dLlTD3EVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=88JMq3Q/iPyiR4MaDHMA24Bhw1zq2BJtoii3lMLTOBc=;
	b=BYr8kQC0LQEo2LptbYgqmAKl/f9/5r3/2Ywkj6RNedEMKjQ+ZaGawno1T3Rj2nofatWq
	 cEe9WHGwUE2Lw9oE7iPN3LJ8SV9ysicUBRQCxpv1JteNKsUTF77yM63GQ11smWVpaj+aG
	 pX4ZJsa4Oae069ubs+Cye9iS4S6ayF3WBsB45ksf+Ms1JbaQ0ojGERXP1hoaAK32Hq0+5
	 svjnApUa43yQzL3fIm04o3dDn8PHl/Md5JQhf8xoDrqvy3I/LGybE/OHiwg8ydT0bLE7d
	 fDkFjRkuxZ69vc5HDxWAAzjFnJSmfRNEVMV4wgzWlHVvKBNuIf3uTfr9YmGKSqU3p7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GjNhm1XM;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63FA6606A332
	for <linux-cxl@vger.kernel.org>; Fri,  4 Dec 2026 03:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63FA6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GjNhm1XM
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so273121a91.1
        for <linux-cxl@vger.kernel.org>; Thu, 03 Dec 2026 19:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796356349; x=1796961149; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=88JMq3Q/iPyiR4MaDHMA24Bhw1zq2BJtoii3lMLTOBc=;
        b=GjNhm1XMvHyzf6kyaWry3V5mVeHn9tzhTM6aRZFL4z+viCs489EbXK2pg1k1DuO2mA
         61DmQviDd1J/hp99JbJ9F/xD/kP0xPGSntp2UME9D2KMWbyhkbEKtqSap+v4wlUB/jZw
         KC4IuU+sTmlf4Wx9sX9eyy/pAWWi3/3UcyWR4cG8awK9Rn0SKn6WyQLvrSH/q0jTMCi1
         k8a9s5QZ5VqRys8M5XZ5Yqesdc3krlST26PZ5M0vuey/63404LYi8XlubM0PCSlWAMHL
         WHE34lFkmeFU9PhephJjB0/9mXulN8z1WF6MwZj/CGWVFy4mVUQqQiAlgsi5i0u0x8EW
         +OqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796356349; x=1796961149;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=88JMq3Q/iPyiR4MaDHMA24Bhw1zq2BJtoii3lMLTOBc=;
        b=DcgOj+3bMKoC+kGAFrb3IYWyMmCeCQ9Tlhhbn+W7L6UzPG7OSL4tryy48ugrCqAE4r
         pISX68C7G6s/WYSNVVri1Me7Xv/XfE+seSCEhlUXpUMY90IjVvxFg5RwrREpq6acNF/+
         7JlXfYvv8p0XNNRnY5XVSEK7bETFrQdN+OnTrXpljHzeg6qYWfVC2EDhzcK9E7gRI60U
         JvT/ePEEBJEAG3ZBRDihRLt6gRouwmdn5DecyCjFTNnqTuBI/y8qh6738hq0aGJTM92v
         6r7E0T5BQI2GVoKD/NbIGF1LcgfBbrJtV5XOWRhb2zvw9RjOsncx6u+pJgW3aVS+TQHb
         xkUw==
X-Forwarded-Encrypted: i=1; AL+hErHtj9+h8miBxxrCeA36mw+FMyUE/D8A3LgCPYUZpWLUbLMcWYLVq0GzC65yBxueIv3thDeQ6k2oqmc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3RklbNumogTJ9X/1+Ad34TfSSe6t1zHBXGq5YFNjZMBwBQt5L
	XAipHV8JAnejJtPsIAzciiFutEW7bzZW7fupGPkDFiB6I/D827vCZBMc
X-Gm-Gg: AZFdTZfILS37USqEujt9l4xBMbscyKJucAsR6yPDKAo56bqsDMdNl8gomiGUUcpr80u
	Xa8dWZ+pWfMlvVLqqU9RsjfUrRIeEYpB4hsH8UJm1RtizeE05IzvCMfikbk2oiAT/yeSdKz5WUD
	robB5GNiEkPDpg2Wz9a1Yz3ClWPZmKVkmAVfzKsBO7NSQVdiX8KqKNY9X7xuEs1u87EO6hQZWQ5
	WLQUeNrBO3qkeQDzWQo1i4DIhd/0pCv62gZnu4x5mK+JRhtQ/NYSCcnYs/z5FcWbfb2FE+7au0A
	walYGGDQ9NXIaYKK7glHKZnlo295YKZst0HvSb/XjaO5DRyHCn8xlidb29DdrzgWSWSCWW295qi
	UmI6bmoWPFtyTylDASfd0jv0zoLUzZNNFwgqV/YwALVT24OiN0JNQSE/jwcoMsaf4hP1m9TazJV
	S/SzlfpsS719cMj/L3+jo7jShfAIXDk2sDL88tIaaUmReb7upDKzuudcXrgJTWDYt0G8aZCAe+M
	ZGQ1mH/sidN2dkNPdrXJL/y8KCO+tpZByRx5nSlXyGTO+1dSL8+fbFZm9MALVDRpxHD9A2xhoiN
	w+mr6M6irBrtdHffNf4fdB27qBUiPDo3gv8BzYjtGQhq0aM2Xi0a3HUi9OXVWGyBJheJqqmyKMY
	5jprWJF4FuvvSQVia2AkoORptxZEaWwqAzrE=
X-Received: by 2002:a17:90b:1650:b0:3ac:c98e:345e with SMTP id 98e67ed59e1d1-3b5e064624amr476629a91.45.1796356349592;
        Thu, 03 Dec 2026 19:52:29 -0800 (PST)
Received: from localhost ([153.61.198.248])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddb881bfsm1653687a91.1.2026.12.03.19.52.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 19:52:29 -0800 (PST)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 03:52:28 +0000
Message-Id: <DNBN6HYLSK0C.2Y915DYJ40L34@gmail.com>
Cc: "Alexei Starovoitov" <ast@kernel.org>, "Konstantin Ryabitsev"
 <konstantin@linuxfoundation.org>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "John Fastabend" <john.fastabend@gmail.com>,
 "Vishal Verma" <vishal.l.verma@intel.com>, "Dave Jiang"
 <dave.jiang@intel.com>, "Alison Schofield" <alison.schofield@intel.com>,
 "Matthew Wilcox" <willy@infradead.org>, "Jan Kara" <jack@suse.cz>, "Tejun
 Heo" <tj@kernel.org>, "David Vernet" <void@manifault.com>, "Changwoo Min"
 <changwoo@igalia.com>, "Josh Don" <joshdon@google.com>, "Vineeth Pillai"
 <vineethrp@google.com>, "Peilin Ye" <yepeilin@google.com>, "Zhi Wang"
 <zhiw@nvidia.com>, "Lee Trager" <ltrager@nvidia.com>, "Balbir Singh"
 <balbirs@nvidia.com>, "Shameer Kolothum" <skolothumtho@nvidia.com>,
 "Himadri Chhaya-Shailesh" <himadrics@protonmail.com>, "NchangRoy"
 <royfru44@gmail.com>, <bpf@vger.kernel.org>, <sched-ext@lists.linux.dev>,
 <nvdimm@lists.linux.dev>, <linux-cxl@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 3/5] bpf: Let kernel code import pages into an arena
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrea Righi" <arighi@nvidia.com>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261202182648.2239421-1-arighi@nvidia.com>
 <20261202182648.2239421-4-arighi@nvidia.com>
 <DNAT9A6S0YM9.1SRZDRBWBSIAZ@gmail.com> <axESaU7dczuVf6Jt@gpd4>
In-Reply-To: <axESaU7dczuVf6Jt@gpd4>

On Thu Dec 3, 2026 at 6:55 AM UTC, Andrea Righi wrote:
> Hi Alexei,
>
> On Thu, Dec 03, 2026 at 04:25:33AM +0000, Alexei Starovoitov wrote:
> ...
>> Only half of the patches reached bpf list.
>> In this shape is unreviewable.
>
> I'm hitting this issue quite often recently with kernel.org addresses
> that forward to Gmail. I checked the bounces and Gmail rejected your
> copies of the cover letter, 2/5 and 5/5 after forwarding through
> ast@kernel.org, reporting an SPF failure for kernel.org.
>
> But it looks like all five patches and the cover letter reached the BPF
> list:
> https://lore.kernel.org/bpf/20261202182648.2239421-1-arighi@nvidia.com

Sigh. gmail oh well.
Pls resend.

