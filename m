Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796259418;
	b=vZGTVcKq60Vf6rH8gN1Ud1H9b/cO94/J+S912dSBwpz7Cv5nbZWVB+YNhGkBegmFB9RB
	 thsE7vHXSSkUgqMz1Oc5Vejd/dn/64tacC08OQaRN0s/VocLw3Na70X+znvFdtuCERJqv
	 Va1JI5GqNbXPuibXdUbz7nWlXiDZcE8zxue9nPk6NsDsUZWDu6z26FJongHLXRgWslE6Y
	 ojW74Y9ZYmXBfU0Zi27douAtMhRkZXzfBavlPbVXf4v5efBgkpphNkEfogn7vY9KkJIsG
	 l6zU3+MeMIzEKxK8o9W+F3wEF9TQrEbrtNnbEEdJH/3kVQKb5KabetRPKs96CldZAOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259418;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lFYOv2+CFeIsCH+WWsylMTLTtjExwSBw9CWlDs+pWSg=;
	b=EZVbNRC9iS4zGKG3gNGavSs0zAmbHvi9AxHPu+KUwNzJpu7Zw+UleNS3BkniigGv8Q97
	 5vlrvnO3Bz8JiTQCTJcZHPgBSM6WY+bIpo+p7Tc7dfuSSYqGItMw+JGegigJnoGXZ1N4z
	 f5VB9g0NmRRUs5IK/YoqceQOsJPP4m5pWofrUSET8mqFoP1ymfughbVym3M+yWucKOef4
	 1IEx8a+zfFBqPkT8m4o7XDVoplNLeXx+X51x5rMwaTVp+ZbceoS7r6296eO9L28LdWs3R
	 cXqRZYs1yE2nc0lRy82a+fW3Fjek5Odhh6rOAuUQtqh0HrofP5MIKQdRIZdscrpSYcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ocFSx6Id;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC12F606A322
	for <linux-cxl@vger.kernel.org>; Thu,  3 Dec 2026 00:56:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ocFSx6Id
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 172331F00893;
	Thu,  3 Dec 2026 00:56:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796259418;
	bh=lFYOv2+CFeIsCH+WWsylMTLTtjExwSBw9CWlDs+pWSg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ocFSx6IdZ0euqh+jzohOTI6Yie3imsXgmxRKPVQmOjJAnANblEVtg/Xeu9N6UCfFU
	 cPM/lNiN0qqmGF+pnVimA/nUuaPr9Vd4YdVsC1IX5oG4YPdEYSMQe648osmokkD6uK
	 4deKV6UKHgf3jWyG0TGU6PKt8hgKtRuhq8rRMo6tS2zqveEHhzi5/bOs6LbHKjd4z/
	 LtqPFLGZPwuaerhgUGQZuZUl8Pc3YluIHsycrhFki93WfvvYT+KWPIS/zXWn5aKm9C
	 F74BINCeBtuIu9C8VIu/FoVXaPL6AOnk78rUQFX82LMLUjpkciViaG1vY2gAD2PF/2
	 SfODfQkO5uLYw==
Date: Thu, 3 Dec 2026 00:56:53 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Davidlohr Bueso <dave@stgolabs.net>
Cc: mst@redhat.com, junjie.cao@linux.dev, anisa.su@samsung.com,
 qemu-devel@nongnu.org, linux-cxl@vger.kernel.org
Subject: Re: [PATCH 1/4] hw/cxl: Use runtime for bg cmd running semantics
Message-ID: <20261203005653.23f18524@jic23-hlaptop>
In-Reply-To: <20261130154517.3480390-2-dave@stgolabs.net>
References: <20261130154517.3480390-1-dave@stgolabs.net>
	<20261130154517.3480390-2-dave@stgolabs.net>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 30 Nov 2026 07:45:14 -0800
Davidlohr Bueso <dave@stgolabs.net> wrote:

> The current check incorrectly misses the 0% case, which semantically
> can either be not running or one that just started. The runtime
> is a better way to check for 0%, 100% or aborted. This is currently
> benign in the kernel equivalent without cancel support.
> 
> Fixes: 98cbac128f1c ("hw/cxl: Support aborting background commands")
> Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> ---
>  hw/cxl/cxl-device-utils.c | 5 +----
>  1 file changed, 1 insertion(+), 4 deletions(-)
> 
> diff --git a/hw/cxl/cxl-device-utils.c b/hw/cxl/cxl-device-utils.c
> index e150d7445762..add0ab615976 100644
> --- a/hw/cxl/cxl-device-utils.c
> +++ b/hw/cxl/cxl-device-utils.c
> @@ -95,13 +95,10 @@ static uint64_t mailbox_reg_read(void *opaque, hwaddr offset, unsigned size)
>          }
>          if (offset == A_CXL_DEV_MAILBOX_STS) {
>              uint64_t status_reg = cxl_dstate->mbox_reg_state64[offset / size];
> -            int bgop;
>  
>              qemu_mutex_lock(&cci->bg.lock);
> -            bgop = !(cci->bg.complete_pct == 100 || cci->bg.aborted);
> -
>              status_reg = FIELD_DP64(status_reg, CXL_DEV_MAILBOX_STS, BG_OP,
> -                                    bgop);
> +                                    !!cci->bg.runtime);
>              cxl_dstate->mbox_reg_state64[offset / size] = status_reg;
>              qemu_mutex_unlock(&cci->bg.lock);
>          }

