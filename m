Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796849269;
	b=UynMMBYwBtgBW5VHGb7NUiEs3CAbVfjfISTYUPg44cye0aGE9vHAX1+IXcFYiVTduf9u
	 l55i6cedP+vONsQmTZik6+gIRfuOgpcBWw10cUZRh566ff3RkY0/ivcsre52wlqN3Cz8R
	 /ig9JwLUeAS4baK1SXMHsZmUf6XJQcE9h6KI0geKReKFAlRfUfDnaXG0Zb+C53NUauaaT
	 Pq1zPMZ3FlwY0QypzK2z0h2kQTmb668BokXUuI5mleXhJn3bvIB9SvKz+CInLHd8kM5mj
	 flR6eiqDUOY0Dze3LvFptDWt5GrTTCjtbXt3D2Qevj32UZ6ppI365VRFmu8ACb63gOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PUCIPmGA7MCTiTf2HFI1/5zOlvF61rFQulwWd4siDjg=;
	b=e5GXalhf6lBa5eqDI7tsyqV05Ellzh5zaPGjq47kRCy3zqbKkcNDmRuvbcsm6Fux+E+k
	 f3eQDUTUH0adutVKVS3PeuDWI1fIg2CFmXgbdYA8DegC0fW6mAuMG9y8hAbiNoAuHg4TU
	 tnywLle3IuJvu+f+L9+F0OXG83efwpWJeRC65IigeHFS82Jzo5I2X+80Sar5rNWpNDFW1
	 FEtZ8L1gR7HypAyGSg+KioCIO2GFAMeK0FKN/DhtbcgP4Hcv4Zevt4ixKjID8p1sb1812
	 h4HFKRXlvNUw2m8v44kKN68lbqxFh/kw9ecFc+IIC5xMsh6j1oF8NKRUhEVd0fauHmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scH3KbOr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B297C606A329
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 20:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B297C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scH3KbOr
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c524ceb14ddso16283766b.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 12:47:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796849267; cv=none;
        d=google.com; s=arc-20260327;
        b=K7GB0JJ7db3mVd6Onnd75hTpVNMyuv0MMpZ16J6FFzRZAoIBJfOW7dAeu+l8PPAxyg
         TwieVthORROlwk6/LnQfI75d5wG/W4bKbRd0b3wwP2FC1zA8b8UxeLzjb193J/G5K2zB
         MEF8bsSvrYeRVrCCUfSZBRTw1l7+FrwiyjlDYxGCt9nQKzvZRwOrek1ZBuzUw9VFmliK
         CTYoi1G9E812LL9bTGQH45P2mLF2DINNBa1krNAGiO+IozD6h4HOwSAh+y81S7thKbiQ
         p3nM78coya3LL7AoHlNQTDTxaB3g7lkfRWvKdzH1CTIKq1mFduZZeqHYwVcTLz29hYG0
         LrlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PUCIPmGA7MCTiTf2HFI1/5zOlvF61rFQulwWd4siDjg=;
        fh=Z9E5BQd6Ih+w0fywqbzwxcwPubv1nkE1YC+DBx1YZA4=;
        b=L7uHZ6XyQbqvl+7Qq3SYXbF+IC0S7c2KsPFpOyTuT6X6cjINRnDVBQhNRgmV1ZKMck
         56lKSbBu8+/S1Z6ceqfF7qYDaqRw/mk9YVHPagIuLReDtk5Dj4HhiAb/4Qqe8AHLCfhV
         cKy4nEcd568q+nYjiMYxe4yJBr829BWcIw2R9wcJkkLhj5KCIK2fRESoUsOo0Y7hGwnp
         ++vaVwZtNNBWtz74h6s7P++6jhIPTA6NzxnLpcGm/9U0+aBAjh0zg8RCAgXhDGjSJfJ2
         UX5VqewRhTMaOdbQMTrRiw05g79byr38RpM3TrDVUpvTM//R56mSbAI9ujrXjbXqqlvo
         V3VA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849267; x=1797454067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PUCIPmGA7MCTiTf2HFI1/5zOlvF61rFQulwWd4siDjg=;
        b=scH3KbOrRb6a6pi7U75FLRTl+POvAfXoE6ioIBMmNPYomJqZcL3aTan1j65HnnuODR
         eNIuHivUF5JetFVjGyFBUxsn9hOLZoFi7ifiPuHAlvVwkODvZLrltoLI2dnHG+fFhLBz
         zHuAub6lZOXZh57veGUQ/pvcwiAylQLvkvs69ttU/g6xJUpid5Nav41VhVJQDoq6H9GN
         M04wmqQb0HLZSgJTceQN8cn8ujVBBAhyAqmer89950h3bjBOSzuKDH4ZTxy6y3KB3TFZ
         Q3Zk9Ed1vLz1zNdrtQvaAG8qLRaA/nZ7kr80Ej9MeKf9md+23ht+f0rMkhh9ylcRvmfH
         h0Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849267; x=1797454067;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PUCIPmGA7MCTiTf2HFI1/5zOlvF61rFQulwWd4siDjg=;
        b=w/mhigX7pNUn/vfZBS8AeVKQhqdXWY1Ubb0HN7lojZfSkXYcZ2LOTHZBSGR/0eRKXc
         VThr8PK07m9xTLbYcsrzKSevbtskDc2FOfqlgfqs0zZeQJ3N/6xIKdqOYDGBhRCZZpos
         KV8m9hMH5k4cVv1PUqQod/pKMvkMRBj/07gcKOBm/VB7njtGDu93XDSfoevPJIdvMgSJ
         ZfdZdmCIppL2Ry/6va1BqAN18b1Xq3RWZBngyt/97iWM8t+cgMjDTg1e/QQIfKIe+hOG
         ffiIRBV7/F8/kdcbqZusBymaIkaWkptxTUyLOkpAAZMpsReJze6l5wYZhY0iocTrX+A6
         HJNw==
X-Forwarded-Encrypted: i=1; AL+hErHDtoSWWJn68IQG2mb/CeqLS6kaafiL9JakiWFZYhjan7bfQNrxzdISJKEhl8CheT/IDBipOFkhhG/2@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ov0S/g2dnx1RPAc/YYmqYFOLNdTrPA2F3AOHv+M7nljS1G24B
	IEiIl+Fr6I65bjZ1ID1uznyPxDSgC70xpelg83QyYMK7UpfEJJvEfbTzK2eXEzt48bAz5WJgeW2
	jpD2dTUNhVf+b7orAbW3aqvLy2b7VgnE=
X-Gm-Gg: AZFdTZdKtRZVeH2iHT0JvlX32vvB0ENRj5PwFSK9xK30iswFfe/BLc8c4ix3zlSwcl+
	Naur+WxEkRrdf+o7lVNenmtist6XRrnv+TNA/WvXW0v+A2yHEamBOkxElyBlmByoVxBmd1EFH8n
	sG8NGYqKt3kdG6y9P2lR8eXkGsVHaSyu3rz+OlgFWEPuSdma5bn3WoIFET1sOdZdhcvx39XLctM
	5vmoaF/exR5tGun6gKuv6MGy2fNewyAulXEABmnPCque7V2cjpkq+YoSGk4KBcqEnQ4Zf2PUg2A
	C1+pJtsrVj/jHFrUWxubQKFLOICRc8GV3Rigv0NjKMbKLjfEYCQRgKmpFd4F5TKFY+INgKOyhIk
	5J1CwXwd+1y9IEfG3G8z5eqWV+FfrmlH7oq087vCBG8DJSNUabxI5UCkDfguF5/6fnFlqZ4RnN1
	B+MCnhyhTcOOIgHlgB
X-Received: by 2002:a17:906:f856:b0:c55:71e9:cd85 with SMTP id
 a640c23a62f3a-c5596c632f4mr270280366b.1.1796849266854; Wed, 09 Dec 2026
 12:47:46 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260901-ti-davinci-emac-v3-1-db41e32f3f6d@gmail.com> <178967460728.3473947.18194028941421372719.robh@kernel.org>
In-Reply-To: <178967460728.3473947.18194028941421372719.robh@kernel.org>
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Thu, 10 Dec 2026 02:17:30 +0530
X-Gm-Features: Aa3M54rjfUvSHbTOevDJa1c9Ve7DFi8xiG9gtQLNMN90xh3od2QBte5ij6oaKAY
Message-ID: <CAOWyW_49Sp3=BAr1o4-4b_RckPqvzs5w49ULsoRRFXduSzMucw@mail.gmail.com>
Subject: Re: [PATCH v3] dt-bindings: net: ti,davinci-emac: Convert to DT schema
To: "Rob Herring (Arm)" <robh@kernel.org>
Cc: simona.toaca@nxp.com, devicetree@vger.kernel.org, daniel.baluta@gmail.com, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Tony Lindgren <tony@atomide.com>, linux-kernel@vger.kernel.org, m-chawdhry@ti.com, 
	Eric Dumazet <edumazet@google.com>, netdev@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, goledhruva@gmail.com, Paolo Abeni <pabeni@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,
Gentle ping on this patch, it has received Reviewed-by from Rob, please let=
 me
know if this is good to merge or do i need to resend rebasing onto the late=
st
tree.

On Fri, Sep 18, 2026 at 1:20=E2=80=AFAM Rob Herring (Arm) <robh@kernel.org>=
 wrote:
>
>
> On Tue, 01 Sep 2026 05:45:50 +0530, Bhargav Joshi wrote:
> > Convert Texas Instruments DaVinci EMAC binding from text to DT schema.
> >
> > Changes from the original binding:
> > - Add clocks, clock-names, syscon, power-domains, and ti,hwmods
> >   properties that are used in existing DTS files but were undocumented.
> > - Disallow syscon and clock-names for ti,davinci-dm6467-emac since they
> >   are not applicable to that SoC.
> > - Allow 1-2 reg entries for DM816.
> > - Make clocks a required property as driver probe fails without it.
> > - Mark ti,hwmods as deprecated.
> >
> > Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
> > ---
> > Changes in v3:
> > - Rebase to latest mainline rc.
> > - Allow 2 regs for DM816x only.
> > - Link to v2: https://lore.kernel.org/r/20260818-ti-davinci-emac-v2-1-8=
05736d99e65@gmail.com
> >
> > Changes in v2:
> > - Remove original text binding that was left in v1
> > - Link to v1: https://lore.kernel.org/r/20260817-ti-davinci-emac-v1-1-0=
22678d966e9@gmail.com
> > ---
> >  .../devicetree/bindings/net/davinci_emac.txt       |  44 -------
> >  .../devicetree/bindings/net/ti,davinci-emac.yaml   | 127 +++++++++++++=
++++++++
> >  2 files changed, 127 insertions(+), 44 deletions(-)
> >
>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
>
