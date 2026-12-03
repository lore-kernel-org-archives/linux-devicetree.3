Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796309672;
	b=yJn8EuVBXCC/haNtMaFhG6J5xBYFmxqCHfZfSgO83jXgCRViNeP0Fd/dNxJrLj3HFJql
	 k4Z1foYmkeNEt6HZ8k4wUnGEbUcNUKeMXUVJOXxzu3a4xNz8CA4B1ev2dOvJZGYUEE0yb
	 tlrSSjho2zJkLuy+5+DLRL1CynCEWFojeRTwHbx4FPpYfjygAMlanOA9Hv8f0RMp3LOCN
	 A7HsdHabnOWH4oL2cku/JmVCt4Y+OSjHSqRkQihS27voht5kQ8WMtCymCJD5QouF9JSfS
	 pqVEN/DwtQ4l7H5bqDjeC2B1i4i4S1q5ANvew7u9kl0kYIm+87/4hbDiYKW+CyPV4tA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RboKr4qlYqyKAyaCy5gboMybr92fyesD9GCzwCIzAsU=;
	b=e0gfQdaPO4VoyWWNPUK2UZvQw1bToZWUyqs0FlklWMs215S8KNj46pOulxyXBgyqS/7F
	 7u/bBWodbQ2xWrU0NWICgJDYD7VRME8bJpzPlrJ45dorB2T87ucqW5Rlot1IZkzgMfrxK
	 a2ZKJgUkqUKEVICG340E8O3hbe2yzdPjljsE/CvgzXl5Wy0kHG0Xh7ao7eqHkJuIfMtUW
	 qCHAn4S/y0RkpQnCTX9TGEnVk5yLhjLBd6PkMAoNxexT12ZVJxsPRvT1PdP84HNBQvh+u
	 8Me/k1OgCOnUNO38pNiKP5y2Czy3Gx2KAhSeq0F6/h5jHxNT+1yvUz+xDfP7NOekH4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=9PwIAo77;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE253606A32F
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 14:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE253606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=9PwIAo77
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c521de65d01so372698866b.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 06:54:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796309670; cv=none;
        d=google.com; s=arc-20260327;
        b=iuRvSsAJfoMI0cPG0k6qSFiAezBd5V0rlKBrqvW6lkI0W2VOz0F+/K2At9FIHbpgyY
         mmVQlMsPScD0YfrTX7uMPaw255ObkIWnDWtsswamo3zonC0DIyP5JLjgL+XvKEVrEKVq
         2mrWiGBy8tQ2AksdM54db8y8ZhehyILZ382kTdV9befHRytSeVnG/1nPGhn4512coQbZ
         2JYuajFhlIuK9AAYRL9ewyWKqq981Fde/ScLCtfe05CB1k+W6rjtsbNkh4BqbmVeMu88
         /amM6k5g8e5obnmYjlO/NpHm8C4F7YYKOVzgHa38idrRNIT5dBBrRAZQkhmpL8ZR44Jd
         eNPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RboKr4qlYqyKAyaCy5gboMybr92fyesD9GCzwCIzAsU=;
        fh=wTTduBNySJuDCqbg45gBaWC+oAV5+WJ2PQllvmaab0w=;
        b=sNvX1AB2FI42MBwrMqB2YUYngfcFxJsnqTl24p2XfH2OLvxGp7xsdUFobm7Pxxbj2V
         N7wt0bQl/DpOpPRssQNABupTj6l9LUe0zYvMOUIJampOmXNchyfG+Bs5K7z660q92VnC
         pFmI/6/OqjHyqP1iWGqs8VL5sZZE1H+kVwNLwO3Q6ynvmCmKqdXx50ff6/pYFXX4utd5
         rs7wPJ7zSWnMBcZ9xyAuqbjFbpAiXrKAtrusSbeeVvL1gqklu4uAPZ2J6cKClHp3cDYv
         LtrluKVXZbNo2t5c9NPQUm9Wgx+yXFrrEqpMcJSuhJSoavIPMvqpRpwDTkosjJlJyOp0
         xs+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796309670; x=1796914470; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RboKr4qlYqyKAyaCy5gboMybr92fyesD9GCzwCIzAsU=;
        b=9PwIAo77HfjFREv3rFV8uddcSiV23xvOVE/n0RHe9DVltEUgRgixnNbexbno3enKu2
         d9dR+4ccI9g6FQvhb1OqMGVvm2+SiCrmnH7tCm1aasWlanY/Be92wRSXXI4/iBND8pm8
         W1j22h957Srf5Tb9GzhMdfr4QP8FpvSYren3awxalN/IR7/jOkyrud6OvQYuYgpW7/ye
         zlOCAL5K54PjNm1xuvtu6E92ZEkKNpLDEH5GSyxlb6KjAvTARSSL6JU+qAnaO0Y85MY7
         uCHjgsQJ8UOXvdQ5KQSQXQfQdqGyYvc/n1sZVZQP8YxddZVgdFribIdYbWYzcXyACEsO
         O+Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309670; x=1796914470;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RboKr4qlYqyKAyaCy5gboMybr92fyesD9GCzwCIzAsU=;
        b=Ceen0FtJLF912YR2pzLLnC5jE5QXu+IQ+zVtJVDyZiNcJEX78aORqzfTJH2xwAjDzi
         A6kXq5i09gNAwQxQDpHpWZnMsOIcA+jE+N9FyL2WkW0TGhliHwZgC398gNmB5KuNAvDQ
         O4YJHHwgiBVfT5sbe7xmHVEfp2d7y6BAAhqhB9zcfN3joG/ztIjCIqklZ4qkAyX+Q3qe
         BOYAgehBffGczBzgCIpqt/2ryKlXNhCtQXM03Vdu/5FCdm7WEAblku2yaV0tPw3+sKmL
         8sJk6NbmfPqy0Zt+suGwPGtnAVpvR/YaMw7hpIHFGBCZ1njvwvCah7IZfFGvpRYFCtce
         yAlg==
X-Forwarded-Encrypted: i=1; AL+hErGQ5Vw6FkwiC/9axU5TVE0nn5JfCLCFptxKt9P8zyHp0Ps3cLcjCdl0AALGQeAZxV6X6ugyxazA6RXW@vger.kernel.org
X-Gm-Message-State: APuU4Z85FU5jKLtHBpNh9kTCvWN6v8W2GdzsGEDBg7KLpG7aCpWB0Rlt
	0ubC+Rc1HlZegf34v6rnl6LoAt3SzcVie3R1v9AAEG3OdlKuYdMn0lWNbfW5YPPHN7I7t3+lmhk
	2czyhnSZnZH4XytGGhxB19KEfCopXbbUO4MmuU1uS2g==
X-Gm-Gg: AZFdTZf5Js4572sfOKfA3FG/LCHcgFY8nE1+6g/ncPdLwsuhEoDJ9LiqPT9B7EVVa9T
	XrXeMtk8C8XJ09cU/17NGqcA0LFw/HkK955Zpx3BOvEnZpkOZ9zXEfXV0up05jpE2ovLnC8Hqs9
	rxKcHIQizQVRsPGf5DXrySSMFKeWrfax8nyeJkiJ+fjzbqYQMJNienFtaFPsyDCZdd3RMkBD0cB
	GaAT4r0zxH30NF7bASiwsBIu0knU3+54G8vpKmfPygOgi7zTJt+BIJ6B0ldMEHjSVU/IqFqeAU+
	Z3XmfmbSkErAUASszyBph/BPan5+yJD1uwvxX8N75pTCPHixODbNT/1AfBGV7N6Xs+CQEbXg6cb
	wTsusFotr1RW0z7FxuGinxb69845JweTvr5KjVvNaMp7KE3EGgkVljwa8l+zJLjgtoPRhSw==
X-Received: by 2002:a17:906:9fcd:b0:c52:5426:7efc with SMTP id
 a640c23a62f3a-c52542680c8mr49913466b.10.1796309667929; Thu, 03 Dec 2026
 06:54:27 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120-rk3576-phys-v1-0-6382cd14e3dc@flipper.net>
 <179563805247.3885553.6358930861216631692.b4-ty@b4> <CAKTNdwFrQErYOgG9gnCc3g6JOGoimKa2AOKMs3LAcBVYuDuE0w@mail.gmail.com>
 <Cu3H0uEZRa63R-pg_rJRCw@sntech.de>
In-Reply-To: <Cu3H0uEZRa63R-pg_rJRCw@sntech.de>
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 3 Dec 2026 18:54:17 +0400
X-Gm-Features: Aa3M54oSJgRjZ2RMesD3iHfPXQVBZcqU-F017iMsNJOiUrzH56mlcpqoJxpdcC0
Message-ID: <CAKTNdwG470DfHBHOxsDs=dtoYT6_DHCEnYLuq9s1PmHn5mOKiw@mail.gmail.com>
Subject: Re: [PATCH 0/7] arm64: dts: rockchip: Updates to RGMII PHYs on Sige5
 and NanoPi M5
To: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, John Clark <inindev@gmail.com>, 
	Detlev Casanova <detlev.casanova@collabora.com>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Heiko,

On Thu, Nov 26, 2026 at 2:08=E2=80=AFAM Heiko St=C3=BCbner <heiko@sntech.de=
> wrote:
>
> Hey Alexey,
>
> Am Mittwoch, 25. November 2026, 22:58:09 Mitteleurop=C3=A4ische Normalzei=
t schrieb Alexey Charkov:
> > On Thu, Nov 26, 2026 at 12:21=E2=80=AFAM Heiko Stuebner <heiko@sntech.d=
e> wrote:
> > >
> > >
> > > On Fri, 20 Nov 2026 14:48:08 +0400, Alexey Charkov wrote:
> > > > Both ArmSoM Sige5 and NanoPi M5 boards use the same Realtek RGMII P=
HYs
> > > > which currently share an issue preventing them from enumeration unl=
ess an
> > > > earlier boot stage left them out of reset: at power-on, their reset=
 lines
> > > > are asserted, so they cannot answer an MDIO probe. Until they answe=
r, the
> > > > OS cannot look up the ID to match a driver. And until the OS has a =
driver,
> > > > nothing releases their reset line.
> > > >
> > > > [...]
> > >
> > > Applied, thanks!
> > >
> > > [1/7] arm64: dts: rockchip: Describe NanoPi M5 Ethernet PHYs by their=
 ID
> > >       commit: 693e0c4f00389a097d710577ed5c24c4ac3f75a7
> > > [2/7] arm64: dts: rockchip: Describe Sige5 Ethernet PHYs by their ID
> > >       commit: 5d839ad9553f90c727157c45471a911f64cd067a
> > > [3/7] arm64: dts: rockchip: Drop NanoPi M5 PHY reference clocks
> > >       commit: 9c83b53e6c858a9a8f00ca82ecd1f46d2d723b70
> > > [4/7] arm64: dts: rockchip: Enable ALDPS on NanoPi M5 Ethernet PHYs
> > >       commit: 620ad5b09bec5abd83d35bf23c1af1fb68eed80b
> > > [5/7] arm64: dts: rockchip: Enable ALDPS on Sige5 Ethernet PHYs
> > >       commit: e48f1d304f7b69b47c6f98b701aa6f8c84ffbb9a
> > > [6/7] arm64: dts: rockchip: Shorten NanoPi M5 Ethernet PHY reset to d=
atasheet timing
> > >       commit: 5efab9e7c28448f6035e7216255f7b76b28ff97b
> > > [7/7] arm64: dts: rockchip: Shorten Sige5 Ethernet PHY reset to datas=
heet timing
> > >       commit: a2a390e7fa9e73ff07d2a9fc002114e299483202
> >
> > Would you mind dropping the last two patches here? Sashiko pointed out
> > that a later revision of the datasheet prescribes longer reset timings
> > vs. those in the revision I had, and with those in mind it's not worth
> > the churn.
> >
> > The rest should be fine.
>
> I've now dropped
> a2a390e7fa9e arm64: dts: rockchip: Shorten Sige5 Ethernet PHY reset to da=
tasheet timing
> 5efab9e7c284 arm64: dts: rockchip: Shorten NanoPi M5 Ethernet PHY reset t=
o datasheet timing
>
> force-pushed the branch and re-created my for-next branch, so they
> should be gone now :-)

Sorry for the back and forth here. I've just run into a Sige5 board
which carries Motorcomm PHYs instead of Realtek, so patch 2 breaks its
Ethernet connection. It's revision 1.3 and the schematic still names
RTL8211F-CG (like the one I have on my "main" Sige5), but apparently
ArmSoM swaps them randomly.

Could you please drop "[2/7] arm64: dts: rockchip: Describe Sige5
Ethernet PHYs by their ID" and "[5/7] arm64: dts: rockchip: Enable
ALDPS on Sige5 Ethernet PHYs", too?

Best regards,
Alexey
