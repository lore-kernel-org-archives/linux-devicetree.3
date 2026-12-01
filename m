Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796122890;
	b=m103P7llz4UurD1d7ahDp26Wo7f07npxqT2EWRsu2BbGN21EwlySoUUAKr7dcWSiXNOU
	 MiBervM/r69F30suU/gMk2dpsX5KlLy5CI5Ijirq5SOy8Vy5x4OeftZ2r+1h245v1i+ag
	 aEYzy36vJp4jI8j/m9mhXFjZP94NgD5O/d/0YnrWYo6t2Agz0ou22/pX44Vm5grZFw2up
	 KzLwiS5xKLQM3tTjMNzKwQ9FVbxfyCXD6IaIxtE73J2iehviI13SUaGvZ/REeQK3iryDY
	 EeoPdpailpDpSa92ELIapG4tw0Nd8HTexsjYoRV81/RrudZIQDZ1yoZIbR5srq4KEVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6ZFvjE+zSyH5GexSMfD3heCnu8Hm4xU2UdZm5/UEyvY=;
	b=bXpZTvL+KFnWFD6p6EGQG9qjzbhj4iejTiCwgX3s/ifw5pVTNfhIZHbN7C+1QFRj2ChR
	 Nz235zB5MwLPJnpOz+K32rpr5iHIFAHFb20r6W0rZu3hfbZ5NAP37Nq54ms7bdio/iKr5
	 UGHfmkY/uPgMTgfoXY1lMdkemVMoKwLyoX8ywQhUTVtxyTX8A73OV8R+iGipk1eoE03Bk
	 EDPffAvDw+k+pG4sA704Gaj3NVqwxni1X55M9r9e6YKGC8pdC0YzEV4fyD7VCUomvpDgc
	 TH+Vm/ZK8tsfaVUwrgoxvJFrEcZuFdmunkkRIu6Rb/ghtVmKGflNLCrgUPhrSXcln4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cF+8/C8v";
	arc=fail smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A179F606A325
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 11:01:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A179F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cF+8/C8v
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48dee593f18so11080062f8f.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 03:01:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796122888; cv=none;
        d=google.com; s=arc-20260327;
        b=r9V6IDIxr0gAX6nEXZ6W85QZGgsxe+3Em2itneeFDiil6L0kZBJj2fL2K8NxZpciqV
         fHETGBNLSN6lr/4OJZ3AJr2l3e6Lq3AH9o4hd7Vck2C/I+bh4/jwoKoiIoB/4AIHqkCu
         RUFj84wRYqx+sOJYrCHsKI1QF1m86u6KNRjQsrBRO0YGTqQ8+wyDMjBCEpWTgfutS0tH
         HH6As/BKMukQbN6Sru7HTv2A8Tll8gTURT9QKSEP4TJsUGsVAqitZY2u3DbnuUqDSghs
         gF+21M4kp2T6OHtxxjtqHpj00xCbu5HRjPr6smzcWWgtKEjmExiA7qtHl4t8aQvILe+a
         d0FQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6ZFvjE+zSyH5GexSMfD3heCnu8Hm4xU2UdZm5/UEyvY=;
        fh=tAy+Ud01hcuzDT+khOUffqOLYd/hGQeVNMb3S60i4xE=;
        b=T3Rmnn33HOdkpeA4vAJVcNmEAMLfYarQfDGwF/+dBPpU/7ehwofZ1flm9AWwJOUOj+
         srnuoXdJH9ZtE76DXqN5vRa1cbUnzR2O0XD2vjo7Tdw6zQ61uoX7zHFTpbhuRqE5WRdc
         VN0ZwcCZjfesfAuMEOvzIweeXe6ccu29P181BQoWy47U2ysvOh7hVaOdm/gT6ofq5klw
         TLLvuGEPOFEGxIVRX8khxdnhyKyvrqRQHEABpKr6OxLLa61O0uoW8j7rOD60jX3sxK4j
         XpU+IoVsaDdxJICSqQwBdPiTkoL/v6wcem0PDY3r5SFJK/1hfAkqr+agn/w1/AmiG9Yb
         jLRg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122888; x=1796727688; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6ZFvjE+zSyH5GexSMfD3heCnu8Hm4xU2UdZm5/UEyvY=;
        b=cF+8/C8vlsktynQDXfYsePGoZ4UVomxHoBGAvAE1SDfoxYSNOkojU0PhCMfOt5aj5W
         8hdZELMjUAzgvmJaX41TyjL+cA4xRTEdjQLT63Ft9hMI3rwclaoAaZcz+hQlEmOBBY+1
         4/S7vWQCcGo/a9L4GNx1pzO/ozMLRCYYPmaJymqi4EVbIgjz/Aj8ZnBe1duy8Nt7GM/k
         PavrEVImrsL2cE94WtPig2DH4+OsNzRVJ7A4GhybrvFTHNbM277PXwLftdPpiJggwNnZ
         bBIzoj4ogJncF9NOOkFxCfH0u6Whr4ep2hTJSxaBsCAet2uPRz/FWNA2qlsZQtA7Oomh
         WFJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122888; x=1796727688;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6ZFvjE+zSyH5GexSMfD3heCnu8Hm4xU2UdZm5/UEyvY=;
        b=cG8/pO5OjR+oI316UbZe0hIDHoEdGMk0GB2UIGxVvvPXDDs5KqRIUtLUk5HunreG1s
         Zmg5Sh1ZNgt0HVLo4Afw6+TMzHQymUzVO6pOzkbZXNijJru/hwMqiYwUfMqlXfLrgyze
         xuwenS8rNRwyIJflZApkugt3H5pc8wHzVPI72TAzFG1V1b/4q/RWpociobNSqEQz55ff
         XcvJKBv04edoz7d5g34PRHFmv3oZBpkYUnOr69Zyx67uCyydd6xhFkazLeBqCE0NyUTp
         saOfHD1LDKcLVs6fq0RM/akmj6deLqUYVWaYRNW42ssU2uiuwJ/yQwnhwbycm6IC2B3V
         BomQ==
X-Forwarded-Encrypted: i=1; AL+hErHV3tby6bv+saYJBdfK18vKj+nxsRJNPuXKFbAPie8Icl+g7GChe6/8vQMBbhzyIjfy5We6461Ud+Rc@vger.kernel.org
X-Gm-Message-State: APuU4Z85wq61P9tsPaes2LBvBQwY+DnZ7IICAX8HKBn+kqf4zxRyv21v
	18RZzP41SPzH3tqLTGzJW4oKjd+PEiGYoEAi3M5YPR6KlFrNU52cp1siIywVPeen0FWMSVXlnTY
	FGpendFBftMEaBP4Cqp96jiNSWjIei5o=
X-Gm-Gg: AZFdTZeKU62/ms6Z+a8kMopDbGET9STS5TOPCVpltCS4numRHs+/MJdYWq1WxoMs9zy
	Q6zYwHwDIhcGfqDwVh7U1IAqt3kJEPoxVRNNc5DiPHT9gZc6EYb6sq311fkBMoWuBSWZe77keoR
	kFviYEQQ61I5BUo/BE9CLMvLQ+lJ1cFbVDOws0p9cuRs5No5H382iVrTg4TIEkX0K4KLsNDgtW8
	oLh1Jtivz28BMhVwrgjSyQwgul33yrBOnfDb5wEgp1MNkYtBtqM7P7sRo4tJFU3o0MM7tagK/k0
	YKpv/UlvQYlrm1F+f2piGieAkZY607eMBMsbPaiRtvyaFK0KwAJRFJejbRdjeMSBSZIkkkdxFIN
	pfJ+PjLndsA5kFDwSspYD1wmemTPO9mB6JeAQWCgG1ZDgHouuwElqE4IqMqlzhvtcG4GnWv/TXK
	iQ5XJWoC9L4varIC5lPlqGpJOqC12n9zWlqE2Md15AhGzozVJGr9CXHZuJww==
X-Received: by 2002:a05:6000:2286:b0:4a6:8d5b:7338 with SMTP id
 ffacd0b85a97d-4cb151c1ca0mr1031839f8f.37.1796122887846; Tue, 01 Dec 2026
 03:01:27 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120002549.1908299-5-prabhakar.mahadev-lad.rj@bp.renesas.com> <179548718033.3135.6350808715041189386@kernel.org>
In-Reply-To: <179548718033.3135.6350808715041189386@kernel.org>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Tue, 1 Dec 2026 11:01:00 +0000
X-Gm-Features: Aa3M54pMaZsyTGFnaqA5L10kXe_BwOSZFgnV2CDdfn_cmAWC3TJqJpHILmd3Css
Message-ID: <CA+V-a8s1eddLrCQ7M2eeOjDEvBmEv808RC+MFc5K4vh9pwce4w@mail.gmail.com>
Subject: Re: [PATCH net-next v5 04/24] net: pcs: rzn1-miic: Select ETHSW port
 speed through SWCTRL
To: netdev-bot+sashiko@kernel.org
Cc: clement.leger@linux.dev, andrew@lunn.ch, olteanv@gmail.com, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	hkallweit1@gmail.com, linux@armlinux.org.uk, horms@kernel.org, 
	p.zabel@pengutronix.de, geert+renesas@glider.be, magnus.damm@gmail.com, 
	f.fainelli@gmail.com, ralph.siemsen@linaro.org, 
	linux-renesas-soc@vger.kernel.org, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, prabhakar.csengg+renesas@gmail.com, 
	biju.das.jz@bp.renesas.com, fabrizio.castro.jz@renesas.com, 
	prabhakar.mahadev-lad.rj@bp.renesas.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 2:26=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] Possibly incomplete MAC configuration for duplex on RZ/T2H/N2H
>   ETHSW ports.
> - [Low] This patch leaves a comment in miic_init_hw()
>   (drivers/net/pcs/pcs-rzn1-miic.c) that is now wrong for RZ/T2H.
>
> --
>
> net: pcs: rzn1-miic: Select ETHSW port speed through SWCTRL
>
> On RZ/T2H and RZ/N2H, this patch programs SWCTRL.SET10/SET1000 from
> miic_link_up() for converters routed to ETHSW ports. The commit message
> says COMMAND_CONFIG_Pn.ENA_10 has no effect on the actual MAC speed on
> those parts. The matched MODCTRL configuration is now kept in struct miic=
,
> so the switch port that a converter is routed to can be looked up at
> link-up time.
>
> > diff --git a/drivers/net/pcs/pcs-rzn1-miic.c b/drivers/net/pcs/pcs-rzn1=
-miic.c
> > index 682a73cf5a87d..96f4cb533a719 100644
> > --- a/drivers/net/pcs/pcs-rzn1-miic.c
> > +++ b/drivers/net/pcs/pcs-rzn1-miic.c
>
> [ ... ]
>
> > @@ -383,6 +396,27 @@ static int miic_config(struct phylink_pcs *pcs, un=
signed int neg_mode,
> >       return 0;
> >  }
> >
> > +static void miic_swctrl_set_speed(struct miic *miic, int port, int spe=
ed)
> > +{
> > +     const struct miic_of_data *of_data =3D miic->of_data;
> > +     u8 conf =3D miic->conv_conf[port + 1];
> > +     u32 val =3D 0;
> > +     int sw_port;
> > +
> > +     if (conf < of_data->swctrl_conf_start ||
> > +         conf >=3D of_data->swctrl_conf_start + of_data->swctrl_conf_c=
ount)
> > +             return;
> > +
> > +     sw_port =3D conf - of_data->swctrl_conf_start;
> > +
> > +     if (speed =3D=3D SPEED_1000)
> > +             val =3D MIIC_SWCTRL_SET_SPEED_1000(sw_port);
> > +     else if (speed =3D=3D SPEED_10)
> > +             val =3D MIIC_SWCTRL_SET_SPEED_10(sw_port);
> > +
> > +     miic_reg_rmw(miic, MIIC_SWCTRL, MIIC_SWCTRL_SET_SPEED_MASK(sw_por=
t), val);
> > +}
>
> [Severity: Low]
> This isn't a bug, but on RZ/T2H the comment in miic_init_hw() above the
> probe-time SWCTRL/SWDUPC writes now seems to contradict this function:
>
> drivers/net/pcs/pcs-rzn1-miic.c:miic_init_hw() {
>     ...
>                 /* Disable speed/duplex control from these registers, dat=
asheet
>                  * says switch registers should be used to setup switch p=
ort
>                  * speed and duplex.
>                  */
>                 miic_reg_writel(miic, MIIC_SWCTRL, 0x0);
>                 miic_reg_writel(miic, MIIC_SWDUPC, 0x0);
>     ...
> }
>
> On RZ/T2H, writing SWCTRL =3D 0 does not hand speed control to the switch=
.
> It selects 100 Mbps on every ETHSW port, and miic_swctrl_set_speed() now
> uses SWCTRL as the real speed control.
>
> Could this comment be updated to say it describes RZ/N1 only? Otherwise a
> later cleanup that trusts it could drop the SWCTRL programming. The
> comment is still unchanged at the end of the series.
>
I will update the comment in the next version.

Cheers,
Prabhakar

> >  static void miic_link_up(struct phylink_pcs *pcs, unsigned int neg_mod=
e,
> >                        phy_interface_t interface, int speed, int duplex=
)
> >  {
> > @@ -415,6 +449,8 @@ static void miic_link_up(struct phylink_pcs *pcs, u=
nsigned int neg_mode,
> >
> >       miic_reg_rmw(miic, MIIC_CONVCTRL(port),
> >                    (MIIC_CONVCTRL_CONV_SPEED | MIIC_CONVCTRL_FULLD), va=
l);
> > +
> > +     miic_swctrl_set_speed(miic, port, speed);
> >  }
>
> [Severity: Medium]
> Does MIIC_SWDUPC need the same handling as SWCTRL on RZ/T2H?
>
> Only speed is copied into the switch-control registers here. In
> miic_link_up(), duplex only sets MIIC_CONVCTRL_FULLD on the converter.
> MIIC_SWDUPC keeps the 0 written in miic_init_hw() and is never written
> again.
>
> On the switch side, half duplex is only set through COMMAND_CONFIG. That
> is the same register block whose ENA_10 bit the commit message says has
> no effect:
>
> drivers/net/dsa/rzn1_a5psw.c:a5psw_phylink_mac_link_up() {
>     ...
>         if (duplex =3D=3D DUPLEX_HALF)
>                 cmd_cfg |=3D A5PSW_CMD_CFG_HD_ENA;
>     ...
> }
>
> a5psw_phylink_get_caps() advertises MAC_100 | MAC_10 on user ports, so
> phylink can resolve a 10/100 half-duplex link.
>
> Suppose SWDUPC selects duplex on RZ/T2H the way SWCTRL selects speed, and
> HD_ENA is as ineffective as ENA_10. The MAC would then stay at whatever
> duplex SWDUPC =3D 0 encodes, not the negotiated duplex. Could that cause =
a
> duplex mismatch on half-duplex links?
>
> Nothing in the tree documents SWDUPC semantics on RZ/T2H, so this would
> need checking against the hardware manual. Testing with full duplex only
> would not show it. RZ/T2H ETHSW ports only carry traffic once a later
> patch in this series, "net: dsa: rzn1-a5psw: Add support for RZ/T2H
> Ethernet switch", is applied.
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261120002549.1908299-1-prabhakar.mahadev-lad.rj%40bp.renesas.com
