Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.212.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863347;
	b=4uNtetya3t05+iqdJemdOY9+yv6AYSFgXFnLZW5m/6H3I34G3Cb5xbbSgBjTNP+USOAr
	 f7a2gRXpi4cDJyOL2oanA99k67Rs4HvgOX6is0bu52z9ylbFWZRglI/llBeSUIk7OO5op
	 xsEptKx+9HeTEDCdfz1u5ZjH1Uq+fdMuejDBjB4GB7B+vxkwbdSlvwp5pLbUWRTqvPTwr
	 Kw4fP749AjGq9Jjd0kL8Bvsn5sDVN6keqO72/zJDFc1CNXR8aTPESluAmcSsaIpaPnZvd
	 6YqxiBICWeGACTSGpwDxuDa6B/Hp6W4Cvu3aJ5x8tXrzdF6N9jA4UxCayPAxuKKT7ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863347;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Slimy-Shrill:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:Received:
	 DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=6eQ05d4oQDnG11wtoLfDZX9If25cMxLlPe92fR8S+NA=;
	b=gu7FRYNHo83AXxOUf6GdX6/wmcY/DU9x3aboHdcYroW9oESFeShoabyic5rKxLj66aqQ
	 bt4FYBZ3f4hDDohGZQsaUQCv8CLo1gZP/seoZ8IrXPWZJSEIh93r/TfIVpgLwTnYIH/5Q
	 fznsj5IvTviifJGrIljTkEPPiYvlLedusgh3/uugLz12tykamWwqfB8VqJ8XLezBnBMIO
	 lxCU3PhmI3PjO4K4+E/mjla6U1NVT+2jf68/Tlwrglv9VrvkY5rAj6N2iboUDZxBvsoLC
	 BmXA1xDMfCGFBIOBKzXotEL5AKMPi0GtEkflF6cjgE+XZgOEWLuFq4K8xqrsoCtvD7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stgolabs.net;
	spf=fail smtp.mailfrom=stgolabs.net;
	dkim=pass header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b="VNC+9nL/";
	arc=none smtp.remote-ip=23.83.212.19
Received: from black.elm.relay.mailchannels.net (black.elm.relay.mailchannels.net [23.83.212.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D445606A31A
	for <linux-cxl@vger.kernel.org>; Thu, 10 Dec 2026 00:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D445606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=VNC+9nL/
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id 3EF1E462B1E;
	Thu, 10 Dec 2026 00:42:20 +0000 (UTC)
Received: from pdx1-sub0-mail-a217.dreamhost.com (100-97-241-102.trex-nlb.outbound.svc.cluster.local [100.97.241.102])
	(Authenticated sender: dreamhost)
	by relay.mailchannels.net (Postfix) with ESMTPA id B3654462542;
	Thu, 10 Dec 2026 00:42:19 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Slimy-Shrill: 6e427f775609e7d9_1796863340008_948340163
X-MC-Loop-Signature: 1796863340008:967131207
X-MC-Ingress-Time: 1796863340007
Received: from pdx1-sub0-mail-a217.dreamhost.com (pop.dreamhost.com
 [64.90.62.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.97.241.102 (trex/8.0.2);
	Thu, 10 Dec 2026 00:42:20 +0000
Received: from offworld (unknown [76.167.199.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dave@stgolabs.net)
	by pdx1-sub0-mail-a217.dreamhost.com (Postfix) with ESMTPSA id 4jlDSB6fJ6z3S;
	Wed,  9 Dec 2026 16:42:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
	s=dreamhost; t=1796863339;
	bh=6eQ05d4oQDnG11wtoLfDZX9If25cMxLlPe92fR8S+NA=;
	h=Date:From:To:Cc:Subject:Content-Type;
	b=VNC+9nL/MeS5kAW0L7pqNUIeMtRZmDjdpRUzs60Ka8bCzPpBE/Jcvw4Gi5OMvg/Mw
	 BAoZZg8c2Cco0Qc+S3AuZtdMncUtx4eVF315RLUA4hlzHmIAQ3atubh1YEqyb+mZ43
	 GHVraD9C0396dLwdm3RlAHMZzsA46JWVs4600xVuOln5viy9liEDzBeWsubbruM6YU
	 8V5hxp5AiWJQNoEHFUm/+8bxS/JmegxMFpR6iv+cixOLxmiBK+tRqMUK0tJr9WaGUu
	 d6i05jImzDsaHShgwYKFtUEzUK4QsKFzQqwxdd6yFv0TtzYpLg2cwdNbiLrcjZsuSb
	 0hQhBJAio7aFw==
Date: Wed, 9 Dec 2026 16:42:15 -0800
From: Davidlohr Bueso <dave@stgolabs.net>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Unsung Lee <unsung0317@gmail.com>, linux-cxl@vger.kernel.org,
	dave.jiang@intel.com, alison.schofield@intel.com,
	vishal.l.verma@intel.com, djbw@kernel.org, iweiny@kernel.org,
	ming.li@zohomail.com, icheng@nvidia.com
Subject: Re: [PATCH v2] cxl/memdev: Report a firmware upload timeout as such
Message-ID: <20261210004215.y2j4viyl25tanzqw@offworld>
References: <20261208081927.11259-1-unsung0317@gmail.com>
 <20261208191441.3c31196e@jic23-hlaptop>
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
In-Reply-To: <20261208191441.3c31196e@jic23-hlaptop>
User-Agent: NeoMutt/20220429

On Tue, 08 Dec 2026, Jonathan Cameron wrote:

>On Tue,  8 Dec 2026 17:19:27 +0900
>Unsung Lee <unsung0317@gmail.com> wrote:
>> v2:
>> - Dropped patch 1, per Davidlohr.
>> - Removed Activate FW from the changelog, which now mentions Transfer
>>   FW only. The code is unchanged: the Activate FW error path keeps the
>>   same -ETIMEDOUT mapping. Happy to drop that hunk if you prefer.
>I'm confused.  If the patch is changing activate FW it should be mentioned.
>
>Davidlohr, what was intent of your comment on v1?

Hmm yeah today that would be dead code, so maybe worth removing the activate
change (sorry for not being clear about the code as I just mentioned the changelog).

Thanks,
Davidlohr
