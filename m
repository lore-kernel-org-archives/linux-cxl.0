Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.222.60
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617356;
	b=j2nxm4vpl68OCW4youH3jxz578vyeeQnZxnfwdZh5P0FpF33fr9epIvuoC/dhgP6uLma
	 WuAPAq7RP2wRUpaWDq1akXkF8C8Yhu51tt8UC5yeqKVmIqwq33QgJQTZj/+WSkFSvwwGf
	 hp1BdgsWXuO8S41xoUhL8h3g6ZTcDqC5IOLJdpQ4qOLc5KSQmk6FsyygAVmEuPbt6xXqj
	 +dsdw/WoKEWTq5Wkcl0E14vniMi6eocOgLFDGlqrJt0lN7ccFBPSqyeC44QT2/4hOFdQ1
	 aOAmy2PlGZ/l+6FZcg+MHt0U+EuJkAXjM+xn1tdKScwsFlw6LkiEbhmnqLV6xT8zbyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617356;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Descriptive-Desert:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:Received:
	 DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:User-Agent;
	bh=irsJEFJOdUfTk2D3Ntm9GqHYZDiw2J8VwoAduobTyX4=;
	b=Iyh8KBOk7LKjlPNLPYAMCfxOUIss/rMKKtv4mj3GMgNurzBPO5QgmeROQLGorRjf1Qj+
	 tq9U2mBhSG4iMcb+BiJEY9n0o/RTo77HZSBUo4FM5uXN5UsEHyRPWEaLCFhNTzdp1/Cl2
	 BEta0kDDa5t5cW1TpJ6tGPTF/7/wk+ZsZSo95exWAvObyRG0EAl7Gd+VVqpSFAWQFuhmD
	 f6WILP6w/w2BFa1OH/jPRRtqYfu0B+8Wq/fjBIMC5t0MWSM5OgZvMwNMwcCpt8UHw620e
	 UOTyoi2v2CU6wg+CnBD3YBpvp1w7kpsbYd3kFi6ByREqK6F/mNtGCU1NKSLv2IqytbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stgolabs.net;
	spf=fail smtp.mailfrom=stgolabs.net;
	dkim=pass header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=L9hAC8VN;
	arc=none smtp.remote-ip=23.83.222.60
Received: from flamingo.ash.relay.mailchannels.net (flamingo.ash.relay.mailchannels.net [23.83.222.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 236DA606A31D
	for <linux-cxl@vger.kernel.org>; Mon,  7 Dec 2026 04:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 236DA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=L9hAC8VN
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id 15B05941756;
	Mon, 07 Dec 2026 04:22:29 +0000 (UTC)
Received: from pdx1-sub0-mail-a254.dreamhost.com (trex-green-7.trex.outbound.svc.cluster.local [100.96.10.227])
	(Authenticated sender: dreamhost)
	by relay.mailchannels.net (Postfix) with ESMTPA id 8D8F8941BE2;
	Mon, 07 Dec 2026 04:22:28 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Descriptive-Desert: 0b9132c127e808e6_1796617348884_3151339192
X-MC-Loop-Signature: 1796617348884:3880366997
X-MC-Ingress-Time: 1796617348884
Received: from pdx1-sub0-mail-a254.dreamhost.com (pop.dreamhost.com
 [64.90.62.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.96.10.227 (trex/8.0.2);
	Mon, 07 Dec 2026 04:22:28 +0000
Received: from offworld (unknown [76.167.199.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dave@stgolabs.net)
	by pdx1-sub0-mail-a254.dreamhost.com (Postfix) with ESMTPSA id 4jjTTb6pBgzymf;
	Sun,  6 Dec 2026 20:22:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
	s=dreamhost; t=1796617348;
	bh=irsJEFJOdUfTk2D3Ntm9GqHYZDiw2J8VwoAduobTyX4=;
	h=Date:From:To:Cc:Subject:Content-Type:Content-Transfer-Encoding;
	b=L9hAC8VNgg3BgXV6eH8vaXTN+7LDMNQPHtC9Lu4KDwEr1kCxR6S7gIwmAoef5RJIU
	 X9O+k2ZJBZX5V9bfGejCXUHk6Ati7J2VrvsOrro+14xhBP/u45DmV+DIKKPWDj+e7x
	 eIfTjxFnIg2DU5Jfau1hUoZ1RzF6iEzYNZRffqztzPfhKuEzb7s7HVIN9N5xqJGe8L
	 Xtxj0y0lAQNnMLuQDC4CeaQlecVeB9UgNw8apbmH5v25PEpwNQ40L4nIZuvkNuXIXw
	 CZZqQIVlAUwo5BKy7Ub+PuJbzSehou/z/2x41gUXnjrz+bgqHSQ3h0WBTpGzW5lJ0e
	 SecQkPgGX0XQw==
Date: Sun, 6 Dec 2026 20:22:24 -0800
From: Davidlohr Bueso <dave@stgolabs.net>
To: Alison Schofield <alison.schofield@intel.com>
Cc: dave.jiang@intel.com, jic23@kernel.org, ming.li@zohomail.com,
	icheng@nvidia.com, benjamin.cheatham@amd.com, unsung0317@gmail.com,
	linux-cxl@vger.kernel.org
Subject: Re: [PATCH v2 02/10] cxl/pci: Preserve Mailbox Control bits when
 ringing the doorbell
Message-ID: <20261207042224.2t7gborvwuey44nk@offworld>
References: <20261202154404.4016305-1-dave@stgolabs.net>
 <20261202154404.4016305-3-dave@stgolabs.net>
 <axNcUhoqZd4zivui@aschofie-mobl2.lan>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <axNcUhoqZd4zivui@aschofie-mobl2.lan>
User-Agent: NeoMutt/20220429

On Fri, 04 Dec 2026, Alison Schofield wrote:

>On Wed, Dec 02, 2026 at 07:43:56AM -0800, Davidlohr Bueso wrote:
>> @@ -262,7 +263,8 @@ static int __cxl_pci_mbox_send_cmd(struct cxl_mailbo=
x *cxl_mbox,
>>
>>	/* #4 */
>>	dev_dbg(dev, "Sending command: 0x%04x\n", mbox_cmd->opcode);
>> -	writel(CXLDEV_MBOX_CTRL_DOORBELL,
>> +	ctrl =3D readl(cxlds->regs.mbox + CXLDEV_MBOX_CTRL_OFFSET);
>> +	writel(ctrl | CXLDEV_MBOX_CTRL_DOORBELL,
>>	       cxlds->regs.mbox + CXLDEV_MBOX_CTRL_OFFSET);
>
>What about the bits the first cmd use to clear?

Nothing in the driver relies on that. The only other writable bits
are MB Doorbell Interrupt (bit 1) and MMB Attention Not Needed (bit 3,
=66rom PCIe), both zero by default and never set by the driver. The rest
is rsvd, to be written back as read, so zeroing it was the part that
was off.

What does change is if firmware sets eithe of them. The first command
(in the probe) used to clear them, by accident, and now they stay.
The driver uses neither.

Thanks,
Davidlohr
