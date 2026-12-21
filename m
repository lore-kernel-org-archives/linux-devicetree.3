Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797864818;
	b=dSWx1i1V2r8cpxmZTG7xa61CIqIbTDIhmstx0orJTp3CoxTvlZdGowcvWdQHNd9oFCGj
	 FGV/Ozn89ys8wniP6JLT8h45MQXLv1JhgDZ0v1x4l8PDQWGzouGG8A2pSTvFLJTMnpTio
	 AiC/VZFpLdtkMazzQvo+5zu0N0fC+wbL+mif3FogjxO3QA68DF/WxczKbxmKq5Dtemai5
	 0wUFYOe++szzgNyNaMQASbv54VS1IqL18VLFJqr5OG+hdFUbij67tAmTsY5pRa7BDUpcf
	 YX7rW0RRvCjRVbVilt5uRTs+fKpDWMO0X25whc2v6v1zv5uKDuzW+jkR3vjVGbk86wQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YnaViQfKvTUPGgu1b7J8H+LHsgOGBEJQMG+RwkF7WGo=;
	b=JjUMEvzMKcFPorDDbsKVqkAnxEbgw1dwi83nH//SrNq9TU3VDh0RswsLmpQ0gi2UchB4
	 NzsfdLMVZKDATb08BymHdtwC6vvqZdVB1esL2cZ0o/ATfjoqvZM1lYkr3C7Dn+R5bQQVV
	 nYtv+em90uXvDG4HcRX3p6cFBaIP9pNbWtsAdbI36fHogwxxXa+H7XHu7dn99LDj4mdNh
	 FqTKCuage+P2BMRdBzDYdkKGMVrAjDqHgh/hWo/UtBV0xMcKsOKruvnqyCDsYovHFz3jk
	 ojL3lTalRavZTB4eLCXYY6jlNnlgEYqp9FXNIK5inZex5o/SDa8iHNm3kOw0XdpZJRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GEidUvlI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5330C606A681
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5330C606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GEidUvlI
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so5573858a12.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:53:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797864817; cv=none;
        d=google.com; s=arc-20260327;
        b=SO1aYmS2Lp79cGvAZn11gRI0dLcLWwgnOsDWSsSQ73rpFMzN9SVyR9JX9f9tVxbCGh
         d0lj3dd/UfHJ/cM2ty7Z2JW3zMEdoswPMegVtgRYULxrq6H2XzMeACr8VjsXSNIYhU8Q
         RFSgNtGaGS+sSJlDQQEmPRLKnthoyGMC3Q5QyFSVHCvq0ZRMrGCmPQoM9ZyooJCamfB5
         nwNY7/JpduN7I9o1RMmwU4VReWQ0ATjSU6GecUeWpuLcFVjejmLFXSWoLVS7gIGE9/YS
         Cu8DsI8bvc7rAVZuRS3y6xsFg6rxyTpkeYhiqNt44UmhwnSowSoUB9qWeM/Bk8R7DsYs
         W7fA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YnaViQfKvTUPGgu1b7J8H+LHsgOGBEJQMG+RwkF7WGo=;
        fh=eWk9JPeB4xZ1ojM8WVrM4AO6VHf71r2y9w5oZbgIZAA=;
        b=lanO630GZmiwCMsHEquvLcXlCQsRoYIkkhWqLSHMeKKycCi6UBnCXLzLxZg7sjYZrl
         L2DiKjgt+3feogRCGaG01NJM641NgBXJMtfBBjrR1LVYoCRWiUPA6JUUnD/M8H0et7U4
         5KP4IHPDrpO9nqgVRIZYzX0ekxkCE1EQvhL1MpEGSiuqmURI7432vLdgKGSwYDxeXzgM
         4kfXNGpz9oqvOQAkbATYq+vuo75A5Yy2Gl59VK1HXXg/9u1N8Q06cUbw9cgw5aZzC95v
         v3vAqZ2EyLSgYJrnHezNdEE1jN5ncUHS4W10hdBlFub3DIYW87sY9aKAg7nucsxfI/Zk
         s1iw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864817; x=1798469617; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YnaViQfKvTUPGgu1b7J8H+LHsgOGBEJQMG+RwkF7WGo=;
        b=GEidUvlIitDa1xx7FTEDoDtbnD7amTwwNpIo//ynm8Lp8L6Aw5n37LBp0csjyqZwLA
         9B/arH/Mjv8ZA/UFh9SUvHrpE3EB+zWSrQJpOvqVRCt040qCEqmwN42Oqd5ZLWpwsc/3
         D/bi7mrxQ6ApdaCGL1YeeNGjk+7vK37d7jnDeOLpagGv9jph1LdCdP7pzn1WjKtYFQ1K
         jBph/zkpURgG2HUlv37Y3/ZTWCFFZhbxCNLH4v1+vpz8is2Zi3nOs61xpR3mJU2IAwK/
         UePpsHa4rnRhxlCF9uak14bQ7obKdo0KxXkY6a9DS3GcDmTlF5unKD90KkJQF9HOKh6v
         1bOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864817; x=1798469617;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YnaViQfKvTUPGgu1b7J8H+LHsgOGBEJQMG+RwkF7WGo=;
        b=VNNphEmKCBRIC6ixl16X4fGFxYIoMXW4qCLj9GpW1WP07zhfp/pr22ue62bl6GeWWI
         VvICaPvzQ5LNC9vGvxuNr5GqemGMw9AejDchcONV0GV8f1W9Jp9EmBFIHNdFThN+7+4X
         t3SeKaWSXv6MJAWGyfWPIjC1BHEbVUTrGM2cmTT0+hELgD1y3zpT2kVY42Kj8g/vyUzA
         sSkn5rB6ynOr2AuzFYucupLcqCVZUvk8+cWe3bU5DjHPKxA26s5SnhKMJ/fHyD+DYiwo
         3cEfYwqOCj5jZLwukWVRFpS/ffhrSZsrE4TqqNwVsW4A6JgXZK2Pccc2iHx3iZdgAhxr
         5Phg==
X-Forwarded-Encrypted: i=1; AL+hErFmabGz8wcm6lvNQaC0Y3rce+2Li42hx6J5bKP7uN6Q+XFIyLDAAY/1PQS2muYu79HXx9mQb3jwbP3x@vger.kernel.org
X-Gm-Message-State: AB4q+uGjIooHhUXn2e6bVvwcNECb+O33uyr6q3ArsnOKWbUNNL8yPNrG
	nYOlOU/nqrd5OIgdSIr3gK9MSUmExZjT9jsTutn3BMp5sry7vk8Z1VDU+NuuGHhZCQQuwObtxWT
	nRWB18Kk+UU/jbVC4YRocQZMthSDELyuHUcztjFtadANJ
X-Gm-Gg: AZFdTZecjii7CWPgYYZ4GF5SnXeCzg6hCi7ttjgnT9ue5BSPiZU+U0JDFyHnB8lkhq4
	u5XylCb4yslZa8Pf/f8NW8mkhBBbLhoG+BhBJPl64u3bz/SX+/zsMjfX++/lfqUQ2sl6zy2Pgwi
	wN9Vtwxbmpa18B7ME+guMzTK8Vt7cB1ZNk6LDXScC7iT27jlS29amHSGK7YSNS5jdGv3XrTNB8i
	b4UCjd3MNHgzwyS1PDq4uZgsOkX9kjJ7IqXyJRND2Ah/6e8tfbEGGPhveXOk+JGKTHaIfdv582c
	zGsaFDudaEyzE38STx2I9e8DETmLJJ2v5WpY4c12RwY2c0QM+ACZ3RNt0Fm62AHnPtJBeReKpZX
	98HWoPZI97UBjgTvUMvXu/RABAmkG3glyiFapb+MOGgx0IVxA6cVmWZsT5KPvENO1A6ZEwFLWHW
	COO+eFt7WKGA2mUzKjpQ==
X-Received: by 2002:a05:6402:c6d3:10b0:6c1:e2d9:c7ab with SMTP id
 4fb4d7f45d1cf-6ce63da7738mr2432462a12.30.1797864816439; Mon, 21 Dec 2026
 06:53:36 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212082629.81478-1-jerrysteve1101@gmail.com>
 <20261212082629.81478-4-jerrysteve1101@gmail.com> <960cf106-46b5-46a0-9be2-92dbdaff4bcf@lunn.ch>
In-Reply-To: <960cf106-46b5-46a0-9be2-92dbdaff4bcf@lunn.ch>
From: Jun Yan <jerrysteve1101@gmail.com>
Date: Mon, 21 Dec 2026 22:53:24 +0800
X-Gm-Features: Aa3M54rnhZyXCXEvi3JhKI-lx1TGdGSHGBJX0-AgvbCn9Ock6OHXh-LqbpI3Wrs
Message-ID: <CADOC9A9wTGoLkue+Tzrk7GPQdaat9Vfgt7dvENq8-gUGViqDww@mail.gmail.com>
Subject: Re: [PATCH v5 3/3] arm64: dts: rockchip: rk3328: Add Meibeike
 BeikeYun P1
To: Andrew Lunn <andrew@lunn.ch>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andrew,

Andrew Lunn <andrew@lunn.ch> =E4=BA=8E2026=E5=B9=B412=E6=9C=8820=E6=97=A5=
=E5=91=A8=E6=97=A5 01:48=E5=86=99=E9=81=93=EF=BC=9A
>
> > +&gmac2io {
> > +     assigned-clocks =3D <&cru SCLK_MAC2IO>, <&cru SCLK_MAC2IO_EXT>;
> > +     assigned-clock-parents =3D <&gmac_clkin>, <&gmac_clkin>;
> > +     clock_in_out =3D "input";
> > +     phy-handle =3D <&rtl8211f>;
> > +     phy-supply =3D <&vccio_3v3>;
> > +     /* TX and RX delays are applied by the MAC, see tx_delay/rx_delay=
. */
> > +     phy-mode =3D "rgmii";
>
> https://elixir.bootlin.com/linux/v6.15/source/Documentation/devicetree/bi=
ndings/net/ethernet-controller.yaml#L287
>
>
> > +     pinctrl-names =3D "default";
> > +     pinctrl-0 =3D <&rgmiim1_pins>;
> > +     tx_delay =3D <0x26>;
> > +     rx_delay =3D <0x11>;
>
> Try removing these two properties and use rgmii-id.

I will fix this in v6.

>
>         Andrew

Regards,
Jun
