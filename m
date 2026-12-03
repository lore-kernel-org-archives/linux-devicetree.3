Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796283054;
	b=BoTIYYP+udvtvpeTpRaLIQ8QHQ4b253BOIL3xdEHI/gXaHcuAz3xVpbhbQDFnEmkT8A5
	 ikaKpOufpuvPFuduCmWGb7OQnAFK3/bngTjksUj5qmRtMno8YcOJa6yEig0t5aj0v9caZ
	 cMrfz6KeTtpvFhmqhqQQX7Ry8rNNkPQYGLR9wNLX2rk7/6iDNETt+S9HQrhQI3qSp0ppG
	 GM1P41MpphVc7B4MEBDM9ue3WIVwCK0IfktniqpnMV6CuQo8zr1aIKs3EVAj/EZlT8OKG
	 aeWEcDYAKFFU6y4z5P/w5sprRZ6w+WoViDdQR8gO+hipxyHbgjRPwd/14JAFE/NQRTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hvCNoRUcQ+AAWV+dpgvxdCgONbfximnH9JA27/04xFo=;
	b=4R5pGymKF0zOImJH6A/AMQJWa41PFyfe++pJ8IH5p/7Ts5Tsk2Sw5Nr4oVyg8jt4j7Bn
	 eUpC8IH56jhguvJVbp7ofaL7okGs3uPc2IHT/LIM0GUSpbNTYdNNQSASBhs7oXcskXC/x
	 JLxCWbMNEUfF5zyiNNpcqFRmNDM/LAxlHXMoLxOhXgCJjxjVmIj1Gh1YrLkTnLkfZAeMr
	 0z4RQtd+Q4ud6X2eFkczLwW7G3kU0NnJKPtfAae8YuUeSBwWJOcvaOyTnSb0VXrUYlDoq
	 mfQ9ms9M/8No2HhAK0YGhpAGq3ewCFbn8YaZZYYRWBDpdAfvFxJ9x6UtQc+nlrwr42g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hDZ2GqSD;
	arc=fail smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5551660A2605
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 07:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5551660A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hDZ2GqSD
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5118deebcfso2108262966b.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 23:30:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796283053; cv=none;
        d=google.com; s=arc-20260327;
        b=KMnnv4DP35+9Bab0LM07qnyl0eoclUGPVmBmTIqgCErU4Q4Syx/bBonP2Un54QVifs
         TBij+PNfSEU6+TM9RplFkToFDusMUoeylSK8ZIWKpwWK4hO02W9/xb3smeg/tSYJtcr9
         /7D1IuoHLJ3USXgLSszTK7t05BgsygmzQCbISlslhqH1neve2LHpMac80y9dAgupTWJn
         D+mqyN3U2Zn4r6/vlOhR5Ptl+wbi5inVy76sQfZbr9FJkJ3mPx4xaE/YAv4G6sMNekmN
         glkoHshs0VmjRa8TDlQQCZJPPtDAjEzeESo7laKKqspAce7jTWjjrDCj9mPGqay6rdHA
         Mdmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hvCNoRUcQ+AAWV+dpgvxdCgONbfximnH9JA27/04xFo=;
        fh=LAUiNIDP0BeAGclrS1lP9c/D+UYm54Pa53Dm4rH5x+0=;
        b=LQnOP/cP+ZXGrTmGfpujSPU49Dmdne+EpbJHL9F9PtDbYSWjUHCxsHMNlKU4agZ6Qm
         5Ur57M4HO2dctWEN+jxAfxqYzn3uO1KPspwSPkimOaSSqJS1J9/9eM9mBVk5d29ESEbw
         Z6VsGRR7M+f8rowrVASxzgmIdCeZDn5aaSxG2isIZVv+kyWfXQAjG68ucx+VYrFEkPEH
         jCerw+SMzZWsbmsfISaznuT9CVRKNf9uh2stbRY3ZTVifF/ZN3MDJRr9ocF1Y0w5ItWB
         ZW7l/DXG7m2exAiIjql4ijc3ZwcpKw6Cw1vZ9tRpYbrAsCOx16hrHC1ifCunW6ygOEvi
         Ys9A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796283053; x=1796887853; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hvCNoRUcQ+AAWV+dpgvxdCgONbfximnH9JA27/04xFo=;
        b=hDZ2GqSDxfwJW5QRM5Tb2vcF0B01gTQMGLefmqa8LW5pC3c4sNmANJ5zWnFz/EMngu
         5ZaILuvLLXi6on1m3F+Rj2r2GBG6F8mpoaGynLv0PxuWtejdGOC5X1Ucf0SDE5y/J7xu
         Xfi0hWyGNBjj/uBXq1ZOKB40w3pmOMvlwhVHqjCULyEO1LKcejDv1i1+n+TbiAaeMrm8
         ybg6l8twQ79nl7d5jHyhG7anDRNMBGPiQgUvBt/fVzSZ2CftIoQgJoFHb7GtSb5+Fxf6
         MLIRTtOUC//YoixIfWV0M/ivNHA/Xf+var31e29qZRNe4q8fUv23m6SkMMFZPbaS6EXL
         uDAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796283053; x=1796887853;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hvCNoRUcQ+AAWV+dpgvxdCgONbfximnH9JA27/04xFo=;
        b=JxEHBJpbh+ToPjZH/pO3mi7P0EI1sS3ObT8FObjCvjf6KoOdgvcuZ/aIh+MOWrtQYb
         XqBX3qD6VMKFDY04ErP4zSVXUiqmT4UHPygfsiV3FIJS0OJvIW4DOUaCYJz50QV7kue8
         pTu5/F269FjvQZhsdruwDBXYUc+SGNroFv/zWsYidYFAuWph15Zxl8ahof6CqZjVUuDI
         kEutPOan6yyWaEMguS0uDfhmKr2z/OiqxyUDq+MOEmmhqRHZF+2HYG25h0B/dNWNj2d2
         nFst9dS2S1AKOxoZnDRoD2UvxoAq2wr4OQqHN0TtfhIPQOfa9sFf08JAm9/mt/l7t5nP
         4PWQ==
X-Forwarded-Encrypted: i=1; AL+hErEnFVh3hMmCn1g1FFcqXMmWtU5iG/qcpibGY8xOrb7QDhl8pUQNCBX/Hgzyx30TSag0Ytk7qpfsmWkP@vger.kernel.org
X-Gm-Message-State: APuU4Z/esQc0AGCBLKxrCDYM6YM1Mhslw7LZS80UUhkSuah3EuHoji3N
	LOYKeJhkAId5XkebmkpAi7FL5natWQvHQJBhmF+fWF7r0zmtAQCpOGTdGI06YZCF30c7gRJVmcZ
	q/AwU9TSq8VUIBybGq+OkNkLJjYD9F+Q=
X-Gm-Gg: AZFdTZewwt74TmDZGvlChay7jxrIIw/1TMb8UG4+W+gV5kSuQCyVcUDamLWe6uOm/Fm
	BRCMUmw3a5afdB4mM5JSJMuug1JzwsWHo6w9o0LSM8EHZ/xDvlUOfGjLGTbFOKhfsGGywUz1LAO
	o/u6W/nu8RxGOQ0lkdzIYxzdlhP/TejjWRjFy4ju+WBQiBc5vTyUdsw+rYNwmoRRv1OGyX91evn
	IXvzgsaHkXLWvlJNynPCZJyw76+EJVf1413CQ5Ic1a7JHsdkfJABWLgLgEvtB/u2GPAcQjzgkMy
	vA8bK+yQqgdLSOVdiKs0OHG1ldRhWqrRz83kszQH+mv/pMXncR3V3jakx7eLc1ThdjMcr+TFXGz
	MmGHT9Qg+8w2OqB2tyxK9mgV5HpTOUIj73QVZqg==
X-Received: by 2002:a17:907:1b0c:b0:c51:e6ed:9e0c with SMTP id
 a640c23a62f3a-c51e6ed9f6emr1435486666b.12.1796283052603; Wed, 02 Dec 2026
 23:30:52 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202144329.3167956-1-a.shimko.dev@gmail.com>
 <20261202144329.3167956-3-a.shimko.dev@gmail.com> <6bead654-3177-4326-909b-c7b52fa4a4ee@lunn.ch>
In-Reply-To: <6bead654-3177-4326-909b-c7b52fa4a4ee@lunn.ch>
From: Artem Shimko <a.shimko.dev@gmail.com>
Date: Thu, 3 Dec 2026 10:30:40 +0300
X-Gm-Features: Aa3M54orhhWg4qLKwoH2VQPwEAYExSF3hC4NvRp8vtZn8eDonszx2DlDJT34Do4
Message-ID: <CAOPX744wYc7JLrjcePWWpAyU_Uzbd37hsxBfjwAmUYRwu1nWow@mail.gmail.com>
Subject: Re: [PATCH net-next v8 2/3] dt-bindings: net: dptel,dap8211r: add LED nodes
To: Andrew Lunn <andrew@lunn.ch>
Cc: hkallweit1@gmail.com, linux@armlinux.org.uk, davem@davemloft.net, 
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, maxime.chevallier@bootlin.com, 
	pavel@ucw.cz, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-leds@vger.kernel.org, netdev@vger.kernel.org, andrew+netdev@lunn.ch
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andrew,

On Thu, Dec 3, 2026 at 2:45=E2=80=AFAM Andrew Lunn <andrew@lunn.ch> wrote:
>
> On Wed, Dec 02, 2026 at 05:43:25PM +0300, Artem Shimko wrote:
> > Document the optional "leds" node supported by the DAP8211R PHY.
> >
> > The PHY exposes three configurable LED outputs, each of which can be
> > assigned a color, a function and a default trigger.
>
> It this needed?
>
> >    - $ref: ethernet-phy.yaml#
>
> contains:
>
>   leds:
>     type: object
>
>     properties:
>       '#address-cells':
>         const: 1
>
>       '#size-cells':
>         const: 0
>
>     patternProperties:
>       '^led@[a-f0-9]+$':
>         $ref: /schemas/leds/common.yaml#
>
>         properties:
>           reg:
>             maxItems: 1
>             description:
>               This defines the LED index in the PHY or the MAC. It's real=
ly
>               driver dependent and required for ports that define multipl=
e
>               LED for the same port.
>
>         required:
>           - reg
>
>         unevaluatedProperties: false
>
>     additionalProperties: false
>
> It seems like you are just duplicating this.

I was initially doubtful about the necessity of this commit,
since neither maxlinear,gpy2xx nor other PHYs (realtek,rtl82xx,
motorcomm,yt8xxx and etc) have LED descriptions in the yaml bindings.

Yes, let's drop the dt-bindings patch, as ethernet-phy.yaml already covers =
it,
and the number of LEDs is verified within the driver itself.

Thank you for your review =3D)
--
Best regards,
artem
