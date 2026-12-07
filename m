Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668928;
	b=oseN096WRxW+4uyS6J17MM9ZDPSZNZY45rJZcy8ZSkFI00+OSTPm7IzsylmdrbmDeV+r
	 ugXXo+7tP+tOVnGKM6JQpT0xViBpebuNFSCyRRJHMZKDKcPq3PSf4FR8GWjmCNHjVN75J
	 4Nb7RnmdavVcT0FbStWmRe1RQ8Pj3403xY87SDOrdrxXW9oEIeiR531S8vlZ1AoPtCxlj
	 b4pL0hAPDLFMh6HNktDUtZh2FMPfdZNuPuWOTPAISWHll5yDBasez2LV2jibTqS1wOj6z
	 M4iZYhR25P5/OtTDylWPhcfV+4EJYRR1Y7U+XAVTuF+V6KHsUtburWSfSbepXFoYO0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=LnaEadTqV3KQTI6aM0nevvacPDe3Z0GFV2JsXpfC8Gs=;
	b=XAe9koA5bncp2vM2PCj36LwBLDqjv1SMnUS+ESCn3+9EojRfDNTSQoANgagjXThYTStA
	 7T0u9qJ4BBLGsSSR7lcrXBOqv1UwLszhugwHARhRPCgtqJwKgA6fKfZol3Rc8SQ9CtQx4
	 9zDzy8ThI5OdSoBolE6Mzy9Zu2qoIwV0P3W+QdgiAsmlSY+c9PzWkoEshvOkbSCwa2RAX
	 iY9nZMWavApvt2Knj7NT7p/Kqv7nwjuBSnZzW3MclBIuBZ8NbB/LM+qetHrCR40GLDCuO
	 /BnsdKIG5VsHzV+6zLBReIfyjaTAc8uiEc3HxC9+FQ17llpk3tcnXmqp4Kx3rYFFR0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LOyLdk8y;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E5F4606A330
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 18:42:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E5F4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LOyLdk8y
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso35211865e9.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:42:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668927; x=1797273727; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LnaEadTqV3KQTI6aM0nevvacPDe3Z0GFV2JsXpfC8Gs=;
        b=LOyLdk8yxTbTHefOhrEcIlHb5JHRYGL4VfXskyX4T67rRTghaqImU2B7guMwMHhCNE
         L7I2G4ucwmzugfTaKakx2+B5AQiwSOUiXB3/z9LiKayBl7FeVJRQHMTr/3lDprHbK9C9
         wv966eJWfZKBHPzujhbZaycVKDkQaSft6nwhd9ozaRbYTmuLzOSM6y6boVZTuGkWMBxJ
         HTCNPnX+AuVdo4dCJ3QECPD5ZVjZZv7FE53zlYh/wpDueKAyDVpi93xmzxH4u1dpPv8q
         e/yAMs0lwWWvqBVu99tqWpiT4fAAwUY6m5uVgwUoIXUDQKP4vP/uZwyn3z9pQ5AkSZhh
         m0BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668927; x=1797273727;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LnaEadTqV3KQTI6aM0nevvacPDe3Z0GFV2JsXpfC8Gs=;
        b=Y6/2AZ5+9oDwSjNDAz7O6ipnzv60+vxj3lOaqbdmssCcUea4W45iPInFAqryoObttf
         Mvv4sLDjgO3I05ZLE7FS70vIkqez02HnGqKyiZz/EUkbiypKH2Gsc7OvEBQlrx2wbE2X
         9fNPH+7UE/B08aEeF1UDjd90J8w32BONuK0QaEyt7P/LrU+6Qy+e/NZGN3uy/nfVBwtX
         wp4bPrkRdjUaoDFXeyE+2xBk5FTZ2QSJXDtfd05ntJ18hmPSydfzzjzDRO8ZhPACtLG+
         OJYQhGrlFBjG6jF325wvIY8y1R0V+vYfqiL+jSfZo23atNpCHDaPupBYRjubj+X3CV71
         Mz4A==
X-Forwarded-Encrypted: i=1; AL+hErGVZOsen4IxjOgZXSVlaTGsBoybvUbX+YwCG+5+KdWGdGXLHglG1tTzAa7uWWLvoTTlozVKQfhYlP5t@vger.kernel.org
X-Gm-Message-State: APuU4Z/srD29RkHrnla6ISKzEIO2DQbj4uCUIIZlIj3RVvGLlToVEGRg
	Np2pM1lxLtyU81ZERnz04G+avt/i8GLZP5ShXA3HA62oqTnPFLeGzig3
X-Gm-Gg: AZFdTZeX+jNxNxHFhoByHX0kFp8rXFMkG0KI+4+pj//MmrNFr4w8U4kIDmVQ6cJ8BxC
	vHFMBCKvyoR1yLNSL3dFxcRV/FhjPp9HSXRtq93PeufvoUf8XFjitTa6cEz4T+xoVRm3PPWLkW3
	sHrvMIjXS8PJxjAzWuBFH2hZAQFMD/ixW/XeY+5hgksFy944UF/YIoFD8Rk0rknnP7uwxAcnWmL
	dsi38Vnjiy751Hz/HJk7tyXnDMW6PF1uKmBK7waAJ/Hn7A3JTB6KllDLOP42WnCTjhDi+WxoXmv
	2DjDUD7CAqr2skZ9wVVByPnpeQhyKiZoCtdtQOPkVrlA6mJXJ6aSbv8Prbtu/5Emtq3MThpxSAx
	askm4nJG7q+JgXSzEmNeG+192KdOw30K6cDLQAOo5wqUypjBfkno36fE5PFqslhOUM6xIsdx3kA
	KUw1zDCyJrdFK1DcVUEuMnqPGhyHfMx5054N+Eqkm3ooTLiNDU5glBMcJqD6sMn2pJ8ST4BHY+x
	qRYEwNbw+VReVb08D36fI4eXl2WEnDWLAwRLqAJfk9bVUnDhnIGGWH0sU1PpVh8OUhayV2Cgm26
	e2Wk5IrSPtp1iCS9OG/0xEjYNPskkOTW/BIDNLku
X-Received: by 2002:a05:600d:82f2:b0:4bb:6a5a:7834 with SMTP id 5b1f17b1804b1-4bbeb8ae149mr226363705e9.20.1796668926470;
        Mon, 07 Dec 2026 10:42:06 -0800 (PST)
Received: from strix.localnet ([197.250.49.105])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06ba19desm6470625e9.3.2026.12.07.10.42.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:42:05 -0800 (PST)
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Ulf Hansson <ulfh@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>,
 Navid Ghahremani <ghahramani.navid@gmail.com>, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 mfd@lists.linux.dev, linux-pm@vger.kernel.org, linux-phy@lists.infradead.org
Subject: Re: [PATCH 2/6] mfd: zx297520v3: Add socsys to the mfd host driver
Date: Mon, 07 Dec 2026 21:41:11 +0300
Message-ID: <nsvnPEOCQFCLVklhhR9zXQ@gmail.com>
In-Reply-To: <20261202171205.GB98551@kernel.org>
References:
 <20261120-zx29usb-v1-0-b0433258e51b@gmail.com>
 <20261120-zx29usb-v1-2-b0433258e51b@gmail.com>
 <20261202171205.GB98551@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPartYX-tyRuTRlegKAGqzU_ElQ";
 micalg="pgp-sha256"; protocol="application/pgp-signature"

--nextPartYX-tyRuTRlegKAGqzU_ElQ
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Lee Jones <lee@kernel.org>
Subject: Re: [PATCH 2/6] mfd: zx297520v3: Add socsys to the mfd host driver
Date: Mon, 07 Dec 2026 21:41:11 +0300
Message-ID: <nsvnPEOCQFCLVklhhR9zXQ@gmail.com>
In-Reply-To: <20261202171205.GB98551@kernel.org>
MIME-Version: 1.0

Am Mittwoch, 2. Dezember 2026, 20:12:05 Ostafrikanische Zeit schrieb Lee 
Jones:

> > +static const struct mfd_cell zx297520v3_socsys_cells[] = {
> > +	MFD_CELL_NAME("zx297520v3-socsys-reset"),
> > +	MFD_CELL_NAME("zx297520v3-socsys-power"),
> > +};
> 
> Where are the drivers for these?

The power driver is in the next patch ("pmdomain: zte: Add a zx297520v3 power 
domain driver"). I'll mention it in the patch notes in v2.

The reset part isn't there yet, I plan to submit it in a patchset that adds 
support for the Ethernet controller. I can do one of three things:

1) Simply mention this fact in the patch notes
2) Remove it here, at the cost of an extra patch for adding the line in the 
Ethernet patchset, spread across kernel subtrees
3) Send the reset driver in this patchset - although that will just move the 
unused-for-now code from one place to the other

Please advise what you prefer.

Cheers,
Stefan

--nextPartYX-tyRuTRlegKAGqzU_ElQ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEQxb0tqoFWyeVMl1sPRO8yFRPGiIFAmsW/ccbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJED0TvMhUTxoi4XYP+gNN14OUt31laHh760l/
BQtzWKJNyp10jEQJeiFqnD5czNXC2VKeACDHhF1tGCeDkw/+mc4IdPrYsgmHDxUZ
ZGN2RlOuilRnvVocbG1I5riQCQckHDL5MeiSaLmrhsy/ZUO6kZH9WTxCgMB1ZjWT
/9kvT/R6HTOX9oxihqemccLzATqTjBNQT/oeia4QzkfMuwH2merl5Nzod+l8CACq
bp3ZYaB+kFUx3RCxON1WhghOjlPKzrHJDHsTC+n3LNDBpSNJNepWJLqRKH3HOUGH
wGQ9+G35jERYQB4WkickPKnzUA0YzoO632c64I2dl9+krqlhZ8Eh3nbJRhDTW+NN
UfMikWpXcq2h+HCPjxiKHIvxe65/ew1LhaO80HjpyWMrndyuaVr1OyxtNMcKbmGN
ujNdnWsBPbPjAxT4rXpf2VDilMjzy7s5xAix8140uEu5TcYfhrdMSnUS8H8BDWKz
hm84sWs1oS6fxRk0PwGrFLihadUijLQU7v1P4mZePy/kWhJQRldmNaKdRoRgCHjK
k0Xwk2O8cBEc5e93FnuJJO0hqz/yLCVU74MrwAixMwT8bK//FAwTApbRUwjWtSl1
c4Ic2LZWJQsk/ahYW/uL7irG+wAfm1nzEMmdn+7W1ggmvFvtPiagbEyX+DJrA6Fz
lc26PwsA9ijMCqtCGxN2WPdH
=QlQp
-----END PGP SIGNATURE-----

--nextPartYX-tyRuTRlegKAGqzU_ElQ--



