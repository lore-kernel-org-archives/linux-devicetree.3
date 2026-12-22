Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797951823;
	b=Y/s9bndkUKfxB2xhzp8cNNG9f5CgdNvXpWdO7P0CCTlbCnXRnFiGLBkgCAMkFK/TQaHi
	 FZC2ENnI0SOwwMQfrt9qQAE/BVmyIBvmmmKNwLimYIc2m61wKZQqTgDrlyvKL2fyBeaak
	 M0HahqWmRTl8qsUAH2efehNrVT+Wxc5PCQjyPWEzCWif5v2/Njgij6v7U4XxQ/oBDxGrX
	 UQSFHGXlixO1xyxSSkNM5MRl5ot55Cq6MQ1MgHIVbFBTjgrlfEUekR6bsow+HhbsYOPgU
	 dVvoKstxdMiRyXPJaKP2N8/DL8UdEow/U0eF2kKV3fUWpt21d5GJEY0tGGINjR2sx4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fCaiSxQ57V+Bl/rUNKdjN6mkX1RmWcxz8pw40J2ZpG8=;
	b=deACRWoOZJm7iDz9wsL6g4FLuehFak5kjMVw0i55aFfzOnDbmbLghTdDnJpWDGxJsqCD
	 O81XpySSaJ3fmo3LHTt6dWFzGAHbxunoUQFOscIOq/NFfreBl/JCPfus5fGSp0hwvlPyP
	 LwyIKBkZA841yq3Jev7af+XdgTCAxurESNpe0OVpYMqlRGAqdnUCTuPamRUkLjBkUU7Df
	 in05gXHb6TKAisAboIlIT0DGf0SMacssXUsmuPjNGBIedfmdt7//x4QWN5jK6q/2AjkZU
	 r8Pj3bPVYNcpB6IdQq31llizN1e9yAB9EwtBotBlTRVFDbCcehbayBIaTDtYkO+osIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hly5NPbh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.131
Received: from mail-ej2-f3.google.com (mail-ej2-f3.google.com [74.125.228.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E3C606A33D
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56E3C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hly5NPbh
Received: by mail-ej2-f3.google.com with SMTP id a640c23a62f3a-c59ebf5c906so32788466b.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 07:03:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797951821; cv=none;
        d=google.com; s=arc-20260327;
        b=F0d1BAUPZdjVYLQ970qjydtnpqcoqHB34ofMoHCohliNdF3uJA99Ewhmzybm9sgFZ/
         8ok65eo6ugcO1l4JlNjqwH7EK7ref94Dmb+qjP7vOf/WK0dKmdmdU0oOQOHl3k4tZpLV
         IhlvGg7tJRYKixJAT1BRCS7uCBBMgKTAdUOH+8bc80APyLAfCktqVqFqrF3gjSBpX+IB
         nqHZByeBHKqC4SqnNgVA5EiH0n5YPTOMSjqyZo+Gcep3+4+0yLwN98/J1STEzuv+++m5
         mABMblPWMob8v3fgN7hYFJp+v2iQkkhTMSSyD6yRZ9xUPnh+wi4kIC7WAV0xyosn6yf1
         b7Jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fCaiSxQ57V+Bl/rUNKdjN6mkX1RmWcxz8pw40J2ZpG8=;
        fh=6/oG51vGG+KArDgfg6+2Qg9OcFTbnkUJ1QBUOxcHp3k=;
        b=CMoNcubM2F6Q3H8H2BOOEBeGi8ZGD2d5Tv6mAOPZPDsRMlUTu+ip1Kj5TehqOC49Nf
         F+icQud+6fhthYl8nzGEeavyVfbBsdl7XQBQjyJ57cn6wWvvLNKrzdXmgMZ66M2cDuQ0
         YjyySyLz1KU8bRFb1RIouoS3CY86c5nWmn+/5V46rTNVH+ofED9xzlzZupOvNEwAJGre
         9h+y/KU3cipEQX+kt6klj0uHF8jP0e+v5gVr45khV6//tsImj345idzX0RJ5fsUrq2tR
         3VuUjnGhprZH+A53l5SE1i7v9srp9JE5NjMjoqVhqODHiHwnNCa3Zch1XoBPkxsH6Wtx
         kneA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797951821; x=1798556621; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fCaiSxQ57V+Bl/rUNKdjN6mkX1RmWcxz8pw40J2ZpG8=;
        b=hly5NPbhhXkv10G2NNqozQqrS5gTvPDR8bacwLgR4NiymZyIfL40Hur6aYnmE3fVrj
         8Jq//ZSdh+/9iaAlis0HDbYPb/uFJK+7lKhGxsljGuRNGn4V5VoHQBUt/p/PufnhPe1F
         AAsJI83bzsE53N1L3c9NXEK9Dp1hIEY/wR/R+1+4Cs6EewN03k0uDnxjzXgF+HC9GVFb
         6TeeeUibxj0MMH7czdHo+s+34oL080TiKAVEj8TtC6cdaHZIkqFvd52fFovkDJXeq309
         jizcYvRFUMjYKsmfdf+pGwybYes9iDmDyklxbxkio7j2R/AR/IAZbzVPVWEAl3woOYPe
         ZepQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951821; x=1798556621;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fCaiSxQ57V+Bl/rUNKdjN6mkX1RmWcxz8pw40J2ZpG8=;
        b=Wr4se8pKBqIjvkw2VWbKPAiUFyx0mp9ysl0I/RoxPwK/IY770zerLSuT2O61LX4GSa
         NlviS8shlIE3ACZlbAH4S0h+a5YuNWJYuejEPTundYzc9gmOkesoMg9f/RX6SooH81ZX
         OJADyVLbK1szqmDCxcx91bWInNjwgxWYL/8rUYr1ZPKixcAqAnC1SAg35MefUDL3FlAk
         AN9/c2GcFfi7GASJYvR6dW4EOlNraZTDdCovUbtLQU56oEW4rbd0HlxZHof8aTvVyndC
         cpn5unKkLi3nmB0ppBht3xtugJl2TMhKXIqvdvFAWRHczbi6fBcCv3iA0Nx+yhKBSB7T
         4ZEA==
X-Forwarded-Encrypted: i=1; AL+hErGp8o9QS1Na2Fz2ypoDF4MsFDakjlKo/8G3WAntUaTiDlkpr3kHncr4dsz2aPeze7dJB5/OK7RjzW5T@vger.kernel.org
X-Gm-Message-State: AB4q+uHbsNpAJJvEZ50v5qU/ymtDroZ2Wk7MZfdRdIkQ+zf0cHpWEqIS
	7TxrSzyV07RcUhIQmWu51+kkRjtl9fexwe2GPhp+t2e1f9UekVcOTEPLvYkejOLAwSZSlQ71G0z
	CgExf21e/VTJRTydCmf1SNeFH2Xk6YCM=
X-Gm-Gg: AZFdTZdh5dYE9Dnd7emTIsPjnj2ze6ujS1ilp+WRZIfRc4qoI3ofpiMseFhc6sd/kH3
	Fbsw953XBQnTbqI6yimlP0PBskZXsi5vW5QRgQXyQmRosUba/ViMpwv8v6LN8iTZY60OAG8o2Gr
	jvinAsesauT7oaJEp23FZnr2sMwEJSX3hgDCbGiLNiByuw99BGK/G34liIn7suI0XGUmxeLYztn
	yBWkAm4QK/7a/nn2FEGUDTe+H95KvRKeNqKgRcwMcwkqky+47uwXm5d6DrhjwJelIFQG7o4L7pc
	bpw5u9I3d/RkKCtxW46MkcHAeh/KKFDLlWHxn7NA4vH5rDHgY5tJxgOqUg1FaxxVVWu+aIYbwKP
	ryT8v5NipFByqgFy28QYSmTdIr2CJFUYDCHyTUdQrw5UtAQX8VOdlQ+sTYs8ASiD7BZ5hRPCBc3
	wUF5icWEURE6T62nRX3QRnQwjGcn1+7mm5
X-Received: by 2002:a17:907:3f83:b0:c52:5592:14c1 with SMTP id
 a640c23a62f3a-c59ea94be52mr165467266b.46.1797951820379; Tue, 22 Dec 2026
 07:03:40 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261017054406.1828061-1-coiaprant@gmail.com> <20261017054406.1828061-2-coiaprant@gmail.com>
 <DNRC2FBY4452.2BZXRJMCL6CTI@siemens.com> <CALj3r0ieOZKzinAb2KKyjy0E6Weg7wvsjMj=FExZk8hrGZVpTg@mail.gmail.com>
 <DNRCHEMA0XTF.3CNR7SUGPMSKK@siemens.com>
In-Reply-To: <DNRCHEMA0XTF.3CNR7SUGPMSKK@siemens.com>
From: Coia Prant <coiaprant@gmail.com>
Date: Tue, 22 Dec 2026 23:03:29 +0800
X-Gm-Features: Aa3M54oVocGVQC0cDBTpyKIlEYfC6-A4rAXfVPgm4_GpeZWklu0_WAaqNci1lbg
Message-ID: <CALj3r0iXG=v8m=tg8pHKsEuJ9DrfhEcPBbh6RCM=oA7iChFZOA@mail.gmail.com>
Subject: Re: [PATCH net-next v12 1/6] net: pcs: xpcs: add ANRESTART support
 for SGMII link recovery
To: Florian Bezdeka <florian.bezdeka@siemens.com>
Cc: Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Maxime Chevallier <maxime.chevallier@bootlin.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	David Wu <david.wu@rock-chips.com>, linux-rockchip@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Jiawen Wu <jiawenwu@trustnetic.com>, 
	Jan Kiszka <jan.kiszka@siemens.com>, Andreas Ziegler <ziegler.andreas@siemens.com>, 
	Felix Moessbauer <felix.moessbauer@siemens.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Florian Bezdeka <florian.bezdeka@siemens.com> =E4=BA=8E2026=E5=B9=B412=E6=
=9C=8822=E6=97=A5=E5=91=A8=E4=BA=8C 22:52=E5=86=99=E9=81=93=EF=BC=9A
>
> On Tue Dec 22, 2026 at 3:44 PM CET, Coia Prant wrote:
> > Florian Bezdeka <florian.bezdeka@siemens.com> =E4=BA=8E2026=E5=B9=B412=
=E6=9C=8822=E6=97=A5=E5=91=A8=E4=BA=8C 22:32=E5=86=99=E9=81=93=EF=BC=9A
> >>
> >> On Sat Oct 17, 2026 at 7:43 AM CEST, Coia Prant wrote:
> >> > On some hardware using the DesignWare XPCS IP (e.g., RK3568 MAC side
> >> > SGMII), the PCS does not automatically restart auto-negotiation when=
 the
> >> > link goes down and comes back up. Without an explicit ANRESTART, the=
 link
> >> > stays down forever.
> >> >
> >> > Add BMCR_ANRESTART in two places:
> >> > 1. In xpcs_config_aneg_c37_sgmii(), when starting AN, set ANRESTART
> >> >    alongside ANENABLE to initiate a fresh negotiation.
> >> > 2. In xpcs_get_state_c37_sgmii(), when link is down and AN completio=
n is
> >> >    detected, clear the interrupt and trigger ANRESTART to restart th=
e
> >> >    negotiation process. Propagate the return value of the restart so
> >> >    errors are not silently ignored.
> >> >
> >> > The restart cannot go through the .pcs_an_restart op: phylink only
> >> > calls it for 802.3z interfaces, and SGMII is not one. Changing hardw=
are
> >> > state from pcs_get_state() is already done elsewhere in this driver
> >> > (xpcs_get_state_c73() calls xpcs_soft_reset() and xpcs_do_config()),
> >> > so the same pattern is used here.
> >> >
> >> > The latch is cleared before issuing the restart, not after: clearing=
 it
> >> > afterwards would discard a freshly latched ANCMPLT from the new
> >> > negotiation. If an MDIO access fails at this point, it indicates an
> >> > unrecoverable hardware condition until reset.
> >> >
> >> > Also clear DW_VR_MII_AN_INTR_STS in xpcs_config_aneg_c37_sgmii() bef=
ore
> >> > starting AN, matching what xpcs_config_aneg_c37_1000basex() already =
does.
> >> > On the non-inband path the function now returns the result of that w=
rite
> >> > instead of the DIG_CTRL1 modify.
> >> >
> >> > Update the comment in xpcs_config_aneg_c37_sgmii() to note that alth=
ough
> >> > the DesignWare databook says AN restart is not needed for MAC side S=
GMII,
> >> > some implementations (e.g. Rockchip RK3568) require it to recover th=
e
> >> > link after a disconnect.
> >> >
> >> > This is not a fix for an existing mainline platform: the affected
> >> > platform (RK3568 XPCS) is introduced later in the same series.
> >> >
> >> > Tested-by: Jiawen Wu <jiawenwu@trustnetic.com>
> >> > Tested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> >> > Signed-off-by: Coia Prant <coiaprant@gmail.com>
> >> > ---
> >>
> >> Hi Coia,
> >>
> >> this patch, now commit e42329945d16 in v7.4, seems to break link
> >> detection on Intel mGbE (dwmac-intel) with an SGMII PHY behind the
> >> XPCS.
> >>
> >> My hardware reports the device with:
> >>
> >>   intel-eth-pci 0000:00:1e.4 eno3: configuring for inband/sgmii link m=
ode
> >>
> >> Symptom: with the cable plugged in at boot, the interface never comes
> >> up. The PHY reports link, but the XPCS doesn't, so phylink keeps the
> >> link down. Unplugging and replugging the cable brings the link up.
> >> v7.3 works fine, reverting e42329945d16 on top of v7.4 fixes it.
> >>
> >> My understanding of what happens:
> >>
> >> 1. xpcs_config_aneg_c37_sgmii() now clears DW_VR_MII_AN_INTR_STS and
> >>    sets BMCR_ANRESTART when phylink_start() configures the PCS. Before=
,
> >>    if the PHY's copper link was already up (e.g. from firmware), the
> >>    result of the last SGMII AN stayed in that register and the XPCS
> >>    reported link up. Now it is cleared, and the PHY apparently doesn't
> >>    send a new SGMII config word with link up unless its copper link
> >>    changes. So the XPCS reports link down until the cable is replugged=
.
> >>
> >> 2. xpcs_get_state_c37_sgmii() now restarts AN on every poll that sees
> >>    link down with ANCMPLT latched. phylink_resolve() calls
> >>    pcs_get_state() twice in a row when the link is down, and a link-up
> >>    result can land between the read and the clear, so it can be
> >>    cleared before it is ever seen.
> >>
> >> The commit message says the DesignWare databook doesn't require an AN
> >> restart for MAC-side SGMII and that this is an RK3568 quirk. Since the
> >> change applies to every XPCS user, would you be OK with making it
> >> opt-in? For example, a flag set by xpcs_rk_create() (like
> >> xpcs_config_eee_mult_fact()) that gates both the INTR_STS clear in
> >> config_aneg and the ANRESTART calls.
> >>
> >> #regzbot introduced: e42329945d16
> >>
> >> Thanks,
> >> Florian
> >>
> >
> > Hi Florian,
> >
> > Agreed =E2=80=94 thanks for the report and the analysis.
> >
> > What's odd is that Rockchip's original vendor code configures the XPCS
> > inside `dwmac-rk` without needing polling or an `ANRESTART` at all.
> > Once it's wired through the PCS subsystem, though, link recovery after
> > a disconnect seems to need it, so the root cause still needs more
> > digging.
> >
> > In the meantime, gating this behind a quirk flag.
> >
> > Are you planning to send a patch for this? If not, I can put one
> > together and submit it soon to fix the regression.
> >
>
> I think you are much deeper into the code than I am. I would highly
> appreciate if you would take over. I can happily offer review and
> testing on my setup.
>
> Thanks for the super fast reply!
>
> Florian

No problem =E2=80=94 you're being too modest!

I'll first look into whether this can be resolved at the root level in
`linux-next`. If there's no progress within a few days, I'll submit a
workaround with quirk flag.

Thanks for offering to review and test,
Coia
