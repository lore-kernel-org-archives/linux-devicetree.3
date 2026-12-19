Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797713557;
	b=ZM1FmsCds6iC9cyKiOSgUWl1lMm/22aK+S3+Mp3VjavHn4wE5XkObBP0kxOAKFq6pJng
	 RhC6z499vQr5F48bAjk863any1wUmWINChKmTQytw3xcZo0em/3GlwvzREg8wVpbtzE05
	 Qg8aUAD4JECpgUFDp2VirqZraR/mTIA4V3ZOqzQMFYgmF89hWx0d4SOQaN1P6xRoeAuDr
	 fhqNgkmHAtKa6EfIZ8E8gXGQyTgf/J1l7pyGI4LWvT+PFWdHElyviLLRZEnyIfPBg/sBM
	 SwZkQ3ZK3Z/4lYKySk7Ogap7g33cM9NrtTPgLyX5df52BXSneeYLn90ksX12S+m9UjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=8FfPjxXmmG0NfsgyLstqMAlcMRw2LW/XtGh9+VrpSWk=;
	b=MjxCs5h+zeuGbonR9ZEG1tLXixOkyv2Dqye7OrD23kV0wN+g2wRgGdsOz+v6RbsJCTOP
	 bXLnRPIrXhZ5jUPwddU2khSs0Wjc2/IcJxT2vwsD/V1Z9y5HI6HoBwlaSolfx71whdNLb
	 lTRXKF/kR5YGxPJNSOQFZqYyk6ki8t8dc1FmRV8qD2T9+2kS1CoyeidKwlgbhQyrn3r4v
	 aSbwi9LTCak+CUA8fb7kXZhnNwMutTZ2p3q9gamJdLNh9kyvCvKGa4JLFZxnj2w5O17l6
	 xGfgy5/Nz6VFQrS3ywnmxJGOv0FKfBuKfmvdlcVUnxrV9xh+L5CquCHUi/sQaXvWbTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ahkwE85L;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A82E0606A332
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 20:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A82E0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ahkwE85L
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so22529255e9.1
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 12:52:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797713555; x=1798318355; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8FfPjxXmmG0NfsgyLstqMAlcMRw2LW/XtGh9+VrpSWk=;
        b=ahkwE85LRyvjaoOeMZTJLs7KvJgPqFzgLHklDeLwQdlXt05X+HEvX9TcCvyiNOpMLc
         avfqsjW4ZzK3H0c2+S1QyNgA3lQ1dzvUgq77VwobVQbG1r2If492Bi/AkSKtf9/wpD45
         nGncTw4dtdjBtqLIBxE9Eoa13jdJ+LxEmBRTLzyFnNuNCpbo0lKPGwogYmdtcbGNXTwg
         zimzfU03+JQpJep8bOzMTDyQ0iMfUz1nGsXwIWswWXRz2hr943J9ytFRLd1SwIc0SdD0
         F3Lhtc+ZGVllIa99cUhVYkIGfHi07ziMjkUfyTzlveHGFhm+2yrbFtz9fVIIqrvYF397
         OplA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797713555; x=1798318355;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8FfPjxXmmG0NfsgyLstqMAlcMRw2LW/XtGh9+VrpSWk=;
        b=Y2WKEdCcc91B1iwqW2vU4dmHPVr2hALEUGkgpi9Rh3JLFlDjObT36pHhcc14e8d8nu
         YIZpj6tv4H0Wx+xQMURzlVO13mS/U+KRYTy/LAmdh6bEnKnaEj/X1KXwayCEioRpfow1
         LG8gyxNpkLW++mowjc0+TtCwyrsfr2AJF8ASiysxbp/4JO10yXS8B1MrGy40M5e227YA
         3w3XRnfP7Oa3RaeMFlaC9H846DbQsBSb6cpWEAB9/yYQOBeRrvBup77YLmBAfXGFscqR
         aDCym8/2vEO8ufUrlrO7Gx3Fg2wJPi0ZBBfFIqlL/I5AYL43MHio/w9LsZcTjs4zGxi+
         Bn0w==
X-Forwarded-Encrypted: i=1; AL+hErHqTpThqetW5iEkOx70TMekliiTn+UYVe8gWaw33FDzhHsW660Pw48Z/V47hHQf+V02E97oLaMMPDcY@vger.kernel.org
X-Gm-Message-State: AB4q+uFxvhx0XsK/NeRZi5NiAsey2VWxer1ubkMkzQupHRHNpwoguRX8
	PmQTjLmC1yAoq4pXUl88vU+Dam8tGhh6M9Vrlof4OaggpkGCQxeYOvGPjJg1Ew==
X-Gm-Gg: AZFdTZevv31dcsSW6kan1jt5mL2iBj208nNetRNZfR277DiSIzL1dH9t9A1G+aCahHG
	KmivYN7D87dOncePVSmbxc1y8PxDs+WykFCwibhHVYF3u3nxkV4SSvlqs2NR5spuS1D1/Pb33Ed
	ql19Fwyu5Xq4SMubFPx35tSgALQZwXgcb7svHIVU9m+JwdK5/3mSeOSSJynfHev+qFocFyzHAYh
	bIvRsyKJnc3LuF26CAg14d7Q6JN9I4CwlaOyByVOmibAkTm5bR9FV9Xdj4XF3P79LZrTUcNS9Qa
	yFyQXOd8DeBYGA66sitv8wnswzuIm35tq3FscKLmv5Ri0v0C3SccUVPtb2W6YF0lgBGlp/PUGQl
	O0XcjMkv9Nnar5byjaYgTMPp2pwgaOSatPsCULq5QSBcQoPbUVytrh+cOmC9DKX/VDjBIIlwVTP
	7z2yV6f90fAkTL6jGwpLlqlHTiwCjtS//1aJ5k7dkcUlwhuL5JqIArVjh8hhZstyzwr67k7w6/h
	aALxXl2iXGuqc66OSKp6AJOSxtBXoCddLPnYVTzP55JNVtSKMGodvX3dQ4X9/21lOhFkgoHn7Uf
	NEw+B3srF6Hhj1HsOb2paiTh6blubY8CFRO53nyuiOmVDlUoEMGra0rpuDwrDCyq22ffAx6szRf
	SHDNGw238JutxD2NelzvZrmYL0uzV8A==
X-Received: by 2002:a05:600c:198f:b0:4bb:a602:6c8b with SMTP id 5b1f17b1804b1-4bdb253c88fmr52066425e9.14.1797713554935;
        Sat, 19 Dec 2026 12:52:34 -0800 (PST)
Received: from giga-mm.lan (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm37708705e9.15.2026.12.19.12.52.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:52:33 -0800 (PST)
Message-ID: <ddb09d6851304c73e5d5a0ffd7b85c3d60e47e85.camel@gmail.com>
Subject: Re: [PATCH 1/6] ASoC: dt-bindings: Add Allwinner A100 audio codec
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
Date: Sat, 19 Dec 2026 21:52:32 +0100
In-Reply-To: <sashiko-outbox-279819@kernel.org>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
	 <20261219203215.343285-2-alexander.sverdlin@gmail.com>
	 <sashiko-outbox-279819@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

On Sat, 2026-12-19 at 20:38 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: sound: interrupts ordered before clocks in
> =C2=A0 sun50i-a100-codec
> --
>=20
> commit e0328944dbca2bb26a9539bb72dc3f3df21f4dff
> Author: Alexander Sverdlin <alex@sverdlin.org>
>=20
> ASoC: dt-bindings: Add Allwinner A100 audio codec
>=20
> This patch adds the devicetree binding schema for the audio codec embedde=
d
> in the Allwinner A100 and A133 SoCs.
>=20
> > diff --git a/Documentation/devicetree/bindings/sound/allwinner,sun50i-a=
100-codec.yaml b/Documentation/devicetree/bindings/sound/allwinner,sun50i-a=
100-codec.yaml
> > new file mode 100644
> > index 0000000000000..a4e0aa56a3eb5
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/sound/allwinner,sun50i-a100-cod=
ec.yaml
> > @@ -0,0 +1,125 @@
>=20
> [ ... ]
>=20
> > +properties:
> > +=C2=A0 compatible:
> > +=C2=A0=C2=A0=C2=A0 const: allwinner,sun50i-a100-codec
> > +
> > +=C2=A0 reg:
> > +=C2=A0=C2=A0=C2=A0 maxItems: 1
> > +
> > +=C2=A0 interrupts:
> > +=C2=A0=C2=A0=C2=A0 maxItems: 1
> > +
> > +=C2=A0 clocks:
> > +=C2=A0=C2=A0=C2=A0 items:
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - description: Bus clock
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - description: DAC module clock
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - description: ADC module clock
> > +
> > +=C2=A0 clock-names:
> > +=C2=A0=C2=A0=C2=A0 items:
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: bus
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: dac
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: adc
>=20
> [Severity: Low]
> Should clocks and clock-names be listed before interrupts here, as well a=
s
> in the required list and the codec@5096000 example node?=C2=A0 The canoni=
cal
> property order across devicetree bindings places clocks and clock-names
> ahead of interrupts (compatible, reg, clocks, clock-names, interrupts).

will fix in v2

--=20
Alexander Sverdlin.
