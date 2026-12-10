Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938589;
	b=u6qwFghElzTpKfbGRX9/pdenH4uVYiN3kOWnzbrhqRrfyWMxZMLkAyGtwuqmDmtZLx5v
	 cXH5xliv6Rn/yefyyudALLHH9iTvWOvIvYV1U2jb9IA8DldBiOHAgGX6QtEbp8hOybNdd
	 aNA7ZkUhQu089SSXe6vGve1wz9jpHynyDjelsrrOWB9QT4+V8Z7uXsCkITe6F6CeFxnzk
	 U/Lf0EttcDg3NAw1UQhAI5bw+57GB6vZ8UvXpq5hE0V5eYjbhbUkF6OiMk3vMAepNET22
	 +41aoAckFrxkrW52R88XeFWJX+8kxSnv1rIF2sEU7S0b1RYEO3pQKE/2puul4D8b+XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938589;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qFvwqiEeDAwaRd+Cke9aAvjkFbwpQlvBAGB/tj7BKfE=;
	b=AsxZ9OTRTq4F59waHIlMv048Mkdr8lZ7LJUcJrMWQfb2OJ1w7ZC1xOLiMYBFKdtIy5jK
	 WeqjP8J3ddlBv3C1XiPODfR0mF1QWoQ59r9HtOCpijDWN20MIFawR2uBEJ1GsRXA2Ombk
	 3riZ72FURloLKSUch1TOMwDJgFrCSSPiyG9ysliN7UIF+uikWxNfH0cDR7tBkiMIM4xsA
	 jJ5Y6iIa+TCUSqy0NxIwnyyAlltiTfkLV9/7+neGCPuF1ycI/9tY1ACXgo9pu0xOF2h2h
	 eeqByiBK1rW3HduTBYtf2LtrjROmI+ZZ5fLHocgnOh/7v/Mk7h/8EfylVdjP3UMOWNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DOc/2n0S";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B324606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 21:36:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DOc/2n0S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A041B1F00A04;
	Thu, 10 Dec 2026 21:36:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796938588;
	bh=qFvwqiEeDAwaRd+Cke9aAvjkFbwpQlvBAGB/tj7BKfE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DOc/2n0Sq8vIhEhUTxi8WK8Ky7GBa6wD5oJrTGZZU3EL/Q5AVKmGUJBIrEFJqwFA1
	 uT6gY8Sa5oylAExPoUORH3r7W6XOa/zVrclK8vp2TrAY5tRIJcnwzixnbFCbUJXzgK
	 U4l1D5xE/ZrcNBW+n5b5jsQ/lCvq3Adu1dP45gRW5IcdCY7SLH1VI8meH7QYkRjav8
	 ZcZ+1dmakISYrv6mKPOx+41+KjlEMSj/OAos6V/xepVqSxpWysDPcd2R4x8QnvzgKm
	 muqr2xhVPpv9zUEEzYmV1G6TcgIcgtnjYO4278pBTNZketiaj1f/3+ijdsdRXSPf8a
	 p1NIFTwKwkwwQ==
Message-ID: <sashiko-outbox-262107@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 2/4] net: dsa: b53: Get reset GPIO from
 device tree
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209213540.409737-3-wafgo01@gmail.com>
References: <20261209213540.409737-1-wafgo01@gmail.com>
 <20261209213540.409737-3-wafgo01@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 21:36:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: dsa: b53: reset-gpios acquired after probe and detect
  register reads
--

commit 0da155af69b842f98a88c510e932f01c24ec3a3d
Author: Wadim Mueller <wafgo01@gmail.com>

net: dsa: b53: Get reset GPIO from device tree

This commit looks up an optional "reset" GPIO from device tree on
non-BCM47xx platforms, switches the reset sequence to logical values with
gpiod_set_value_cansleep() and msleep(), and propagates lookup errors
including -EPROBE_DEFER from b53_switch_init().

> diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_c=
ommon.c
> index ee2d27732c0c8..4ba1b0dab1d15 100644
> --- a/drivers/net/dsa/b53/b53_common.c
> +++ b/drivers/net/dsa/b53/b53_common.c

[ ... ]

> @@ -3363,9 +3362,9 @@ static int b53_switch_init(struct b53_device *dev)
>  		return -ENOMEM;
> =20
>  	dev->reset_gpio =3D b53_switch_get_reset_gpio(dev);
> -
> -	if (PTR_ERR(dev->reset_gpio) =3D=3D -EPROBE_DEFER)
> -		return -EPROBE_DEFER;
> +	if (IS_ERR(dev->reset_gpio))
> +		return dev_err_probe(dev->dev, PTR_ERR(dev->reset_gpio),
> +				     "failed to get reset GPIO\n");
> =20
>  	return 0;
>  }

[Severity: Medium]
Is b53_switch_get_reset_gpio() called too late to take a switch out of
reset or defer probe when the reset GPIO is not ready?

If a DT-probed switch starts held in reset, probe fails permanently
before b53_switch_get_reset_gpio() is reached.  b53_mdio_probe() reads
port 0 PHY ID registers and returns -ENODEV, and b53_switch_register()
runs b53_switch_detect() before b53_switch_init().

Because those reads fail first, neither reset deassertion nor
-EPROBE_DEFER from a not-yet-probed GPIO expander can take effect.
Requesting the line with GPIOD_OUT_LOW also lacks a post-deassertion
settling delay before register accesses begin.

Acquiring and deasserting reset-gpios before the first hardware access
(with a settling wait) would let both reset release and -EPROBE_DEFER
work.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209213540.4097=
37-1-wafgo01@gmail.com?part=3D2
