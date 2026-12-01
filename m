Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796122391;
	b=yRT3n5/e7Gs0nVs9nEQB1XgRlvzMKCVLVKtVE5zNeHLzg4lHcMZRwGDg0pFRth+ULOjQ
	 PQdmA5SIEAhYIgMAW0573WwKGFjYYVJ1fSTV7sE2iilXdJueWtFs9SXB2avG4pRMUQyVE
	 IjWcXq0mjp/Wn8vhlN30s5BQ42gUkjgASFaJUxNhRm8+UQUop221kkIrqNYKfhmFHfTdi
	 37HXr3OkrghLnlpljCv/FkKTxiFgf0iQ6SRz0huvymmxpaURfT1ZtCWTQvhYSUlcUF/aR
	 r+Y6i21Tg/zmQ715QFnCdQcIjfsNzfRNmrBsgElt/gbdx+b8ZIMDeNDof9JzTQI7zbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wYCzMdNfJFCJk3bsr+FLiizal94Rpx73+QWkOiDpZ1g=;
	b=Q9LgZuE8R2opUYXihBTZ32Cgi/GycC2oKk8nhqX+uZHpcTVycFJyp00bdw45vo1EHE6+
	 J0bdT5up+WTX7hbcyA8wfFbpBaYxOOQN7M8e1rOxFjGV9WXqwKYooh5qiZeKs6lrrEggD
	 6EWTLio0L6/TwiC3xXJo+/+mpHzQ/lOjd4Sv7jN19gVJ63uon/RUE/FhXFJHsvPHNSncT
	 KjJZ+s/ETGZ1NZ+441V945s2xTL5rfCUzjiXmA3Wxmpbw3kIYvKrb4p4fcwNyqKQ0Nuqx
	 5UpQHv+te4dedpNthLOEo6gkKF3AkMyebBcIjyaYran5D2ojeZ1i9PxYV5VYIF6cxuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WK38D0wf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78FEB606A327
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 10:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78FEB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WK38D0wf
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso56524025e9.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 02:53:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796122390; cv=none;
        d=google.com; s=arc-20260327;
        b=VhXQWY6Vpd1enrHfVQHzwrMTgfDKTGvUSSkXf7jt6f32xsOciuETIMHQnwdp9GZGIT
         UB/31Jqb2b6AS4mdaEwkI7p9vIbQvyneXrOQh0QyMMwpIdLJelUwYp/KVOz57Vp8iw52
         +LfruokIl+mQjdCZvDfdaZru+f0CrUUq2PB7/HGlSC9Q9uRpsdsIq6w9sx4i3Qc9lwEs
         WWcN5b0TY/tsGzkvBLWj8SJb9fZPq6UK+ESPAKwGteDd6m8BZLnZTaVJhpdQJ1fScz5e
         QVnY9BhAymIVSuqHorHcbDs55q+lcFxcR+P1ZH8qznb7X8Fsjhiv2OYH45XO/OqSfM6r
         CGkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wYCzMdNfJFCJk3bsr+FLiizal94Rpx73+QWkOiDpZ1g=;
        fh=HDTWmOfFN98aV2Tczo/TkVqQZMRPfVlkm2/t8LN59Ho=;
        b=qHuXFofzc31/rKVoM8a5UgZVIr4IIXSXqZUS59vEDnR1Cx6Ucb6dPtALGhQNYZSOg7
         FsiIpHadeSaUSbwDzP2IsyJn8sNUL1Q5lDiwRctYLwRvlznXoCDPSVx/7INe5xm74ZBj
         oxWP6HhSy6MOTIVXSq0V/eY2FFPoPllY1Jp+tltOp95uYKqDkz+D8ucVPU4+AJwhQeUK
         XTcPkBXyOEyH/2Zk2p06IbWzE+DBO/AqcCteFuhmWVtQPzMhYnN6cksyETPkV6Qs+XJ2
         MK7s+uNntnINPTvgdGjmb8aujsJ1MXeFLbEvUf3gpy3EqSXJbtpDahW8FC/GgK3SYIeI
         55Cg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122390; x=1796727190; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wYCzMdNfJFCJk3bsr+FLiizal94Rpx73+QWkOiDpZ1g=;
        b=WK38D0wfetUziDPaXdEgUNNx1qzMoLB/8gE0CUJYVHOGiYwglvuL/eV7IgsIWB8s+e
         KhdlPMP0MeZKzu2sohfej9Q5nngY2UOSGbI5AueaT1XCF4V7GTkh+9ECi3WMxNDv/Uln
         DKDM53BeQm0cuJEKA4T+DW2opsEtDNwToY5kiutX0EONBZBQcPKl+L4B8twUfxGpIzrD
         fWdiZMuny4VneKmphN/YZQFiecsogZazQqlwH5aKv68LDYKCoJjcFQpS6+oB5qGgp0Ww
         gcLDHX+n89jvTEEW9NUiG0qkccg5pm0lrpVy740xwSvVJ2uwI5LdMijrGfCDED6eB32x
         vb0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122390; x=1796727190;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wYCzMdNfJFCJk3bsr+FLiizal94Rpx73+QWkOiDpZ1g=;
        b=EiC0Z6Mm6lwDThrRKGw3P4e8vESPwobMFLBnOP04KkC4sqM/8Lb9eIbYVqcaDOqkEn
         uc2LXst+Sh+1YAyZsl0I9RwL9UQHCnFPjlBFI5PSsmSzJ1cpCitFJVMXSg76JLd/v97X
         R2EFZdbpvYpuRlaX/9X2PmUEwW/Qbf7tzKMAaTHz9VcZX7LGwpUENKN8t8rEGWUcoQH3
         tFRU8ieS9FIW9wOrlhA/GQZ/qjW/qBJ5znalqsPxUkG5GXDqXhMQCIDKOutP5Fmpo6qt
         8lrHrfJmxTIqYPPwo1tuzvwyDM0mxpUL4bOj4rpbiECSod9rWiwcbcX4GjLNfPXMixhZ
         xQQQ==
X-Forwarded-Encrypted: i=1; AL+hErEgJZKi6ulfZ45kZAsKn5VQ1z0scbDOawg4y6gll1KE0xNJohydWekAmbzhmSSIAxaMFZwvIXcjFObF@vger.kernel.org
X-Gm-Message-State: APuU4Z8ecgXQ2pTSNMbNr8IvrbYdNgHwZNCDVwEkYkMwMROXP55IPup1
	VMk6ka96fjq/HzxhRDTULFxW4zpa2L+zPsYanBGJawwt6yMgbSqh87pkyJe6ccn9xTf2kOdD4Sn
	/dxRy0yxpFptWaZyJzMeVJUpZfGMHPLA=
X-Gm-Gg: AZFdTZc2AIiw/yp3W5seUeUFxKMGv1L17xsMlY9Ho78z65dn03vzNT0Ewq3+PZLj7Ms
	cYaBdD3RZYumvQy61QTQQ613SYM9hYl+LXnwKfpaI+qUIvc1HamkIRUR+7gzKUnp2sMbRYt7uPC
	XHWyxefUVFeDzr99FrCFTfNJXbSLH4pcqs7FtrolgBfhc2zc8edN5/uGUoHtdRQNUllIiJ7f+KP
	Z+PCymQP5fQWT3S4kT1u0l3ZkySpINDaKp44Oaj2dU/jfrwzSOyIC8HFpZ1fqRiedfJcAWnvm/W
	gbIIjALPa5LyzWIA5rh9VtrpWUxTn269vsxQxm/wiKWKDJ9ZMIf+A6AQE97cBB+g+CH31yn5etq
	cu3oo5WBaFoWKxEZUkCv8l+bjHDUQ+DsBzlRy9zGyxPVRMSVo348rs+WLYQxnO0toQgvp0blN5R
	yEbPOQbu3+IbvmX1DJAt1TMhkWmhB4ca9BeOqUPcXh1ep9Pk+kCAjJM+3zXA==
X-Received: by 2002:a05:600c:46d3:b0:4a3:12fb:1ee7 with SMTP id
 5b1f17b1804b1-4bb88812c9dmr757002055e9.25.1796122389574; Tue, 01 Dec 2026
 02:53:09 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120002549.1908299-23-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <179548718931.3135.3714317987961155691@kernel.org>
In-Reply-To: <179548718931.3135.3714317987961155691@kernel.org>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Tue, 1 Dec 2026 10:52:43 +0000
X-Gm-Features: Aa3M54pe5-F1ayrzblB9romssHj8KHNhPNVFmc_O0CNd_IOAq0CbqIz8ZsegeiU
Message-ID: <CA+V-a8ugSnbPruPU-o-SuqzoCwBMWDSPVsshoqzUBrdXoCFEWA@mail.gmail.com>
Subject: Re: [PATCH net-next v5 22/24] net: dsa: rzn1-a5psw: Keep MAC TX
 enabled on RZ/T2H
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
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] This patch's stated invariant for keep_mac_tx_enabled SoCs
>   (RZ/T2H, RZ/N2H; the next patch, "net: dsa: rzn1-a5psw: Add support=E2=
=80=A6
>
> --
>
> net: dsa: rzn1-a5psw: Keep MAC TX enabled on RZ/T2H
>
> On SoCs with keep_mac_tx_enabled set, this patch stops clearing
> CMD_CFG.TX_ENA and gates port transmission through PORT_ENA.TXENA
> instead. The TXENA bit is computed from both the STP/admin state and
> the link state. CMD_CFG.SW_RESET is no longer written during setup, and
> the probe path pulses the switch reset line instead.
>
> > diff --git a/drivers/net/dsa/rzn1_a5psw.c b/drivers/net/dsa/rzn1_a5psw.=
c
> > index 751d03b0bde4c..86d5b9d52f8db 100644
> > --- a/drivers/net/dsa/rzn1_a5psw.c
> > +++ b/drivers/net/dsa/rzn1_a5psw.c
>
> [ ... ]
>
> > @@ -996,9 +1037,22 @@ static int a5psw_setup(struct dsa_switch *ds)
> >       dsa_switch_for_each_port(dp, ds) {
> >               port =3D dp->index;
> >
> > -             /* Reset the port */
> > -             a5psw_reg_writel(a5psw, A5PSW_CMD_CFG(port),
> > -                              A5PSW_CMD_CFG_SW_RESET);
> > +             /* Gate TX on link state only for user ports */
> > +             if (!a5psw->of_data->keep_mac_tx_enabled || !dsa_port_is_=
user(dp))
> > +                     a5psw->link_up |=3D BIT(port);
> > +
> > +             /*
> > +              * Writing CMD_CFG =3D SW_RESET also writes TX_ENA as 0, =
which
> > +              * must never happen on some SoCs. Their switch is reset =
through
> > +              * its reset line in probe, so the statistics are already
> > +              * cleared; only disable the MAC receive path.
> > +              */
> > +             if (a5psw->of_data->keep_mac_tx_enabled)
> > +                     a5psw_reg_rmw(a5psw, A5PSW_CMD_CFG(port),
> > +                                   A5PSW_CMD_CFG_RX_ENA, 0);
>
> [Severity: Medium]
> Where does TX_ENA actually get set on these SoCs before the first link-up=
?
>
> The new reset pulse in a5psw_probe() puts every CMD_CFG register back to
> its hardware reset value:
>
>         ret =3D reset_control_reset(reset);
>
> This branch then clears only RX_ENA. TX_ENA keeps whatever value the
> reset default gives it.
>
> The only code that writes TX_ENA=3D1 is the full register write in
> a5psw_phylink_mac_link_up():
>
>         a5psw_reg_writel(a5psw, A5PSW_CMD_CFG(dp->index), cmd_cfg);
>
> Unused ports never get there. User ports get there only after their
> first PHY link-up, and the CPU port only after its fixed-link comes up.
>
> If the RZ/T2H / RZ/N2H reset value of TX_ENA is 0, would unused ports
> keep TX_ENA=3D0 permanently, and user ports keep it at 0 until their firs=
t
> link-up? That would contradict the invariant this patch is meant to
> enforce. The old SW_RESET path in this same loop wrote TX_ENA=3D0
> explicitly, so the register does accept 0 there.
>
> The following patch in the series ("net: dsa: rzn1-a5psw: Add support
> for RZ/T2H Ethernet switch") sets .keep_mac_tx_enabled =3D true in
> rzt2h_of_data, and this behaviour is still present at the end of the
> series.
>
> Would something like this set the bit regardless of the reset default?
>
>         a5psw_reg_rmw(a5psw, A5PSW_CMD_CFG(port),
>                       A5PSW_CMD_CFG_RX_ENA | A5PSW_CMD_CFG_TX_ENA,
>                       A5PSW_CMD_CFG_TX_ENA);
>
On the RZ/T2H and RZ/N2H, COMMAND_CONFIG_Pn.TX_ENA resets to 1 (HW
manual section 29.3.6.2), and probe now pulses the switch reset line
before setup, so TX_ENA is already set on all ports, including unused
ones, before the first link-up. The SW_RESET path wrote TX_ENA=3D0 only
because it overwrote the whole register; that is what this patch
removes.

That said, setting TX_ENA explicitly is cheap and makes the invariant
independent of the reset value, so I'll update the RMW in
a5psw_setup() to clear RX_ENA and set TX_ENA.

Cheers,
Prabhakar

> > +             else
> > +                     a5psw_reg_writel(a5psw, A5PSW_CMD_CFG(port),
> > +                                      A5PSW_CMD_CFG_SW_RESET);
> >
> >               /* Enable only CPU port */
> >               a5psw_port_enable_set(a5psw, port, dsa_port_is_cpu(dp));
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261120002549.1908299-1-prabhakar.mahadev-lad.rj%40bp.renesas.com
