Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.228.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797950702;
	b=4GM6jcPwHQs81RV+96UHWhCjlXh5k7NDKMDbD9ix63o0qwzO1ETx8+HVV7xBmsGjEWkt
	 Jh4WsyhzlCoPmmVnwhKpAZyb5NIJD0kA0M3uoRfN8/6SAcoYhUMDmP+UF7ldd8TSsPpBC
	 DOGvUu/YAe600HhIJ56xpjpJW6Vxw7kzxX1k7zutuILwe1z5gF+25LhlQ0JdYgEyIqN+X
	 RXNFVhmvgCWfFqgNk4nx6jRsZp6VdKaV6TTPHPmnugU0FbfYE54SQRZIkW2liF7ObNDYs
	 VR4wMNgIZcsIrNVoYZA7QAr91mgFksdpU+4TKvk0QMlC7BJ8yYwKeQZk7IYpYjXj32Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VED+2Xo++LA7+vgRuVxvWODa/QdUloaZLK0AnM2x9xs=;
	b=zFPHkEaJr2S+kQatt8eT4FMPCsh/4gROul2i1TnBWbrRbE7pE043AX9nm/WLHiMYtBBO
	 ofVEn9pC7TAadFPfcxlu6SrbPXM8Pc3rc2U2lVtGyqavCZQ7tAS2bbUKd+zUp8bl89vvw
	 jm1mdzyS7vDjN/iAjrzur9bodUUJmjd3Ja2G5VHWG0xh/1W2NMvp1NaC9ePVqn110xi6z
	 PVXGRRkAoalkk9Gx3oWkZDRwysSTHHVrD+Ucnq5tcJXbk0nZeCrXbC4gGQ1grQzvreoun
	 +p3rqk/uCKmN7ZeDDiJ3j8t941ao8h2+6XbiCx4dpGa1TBgOkMcmbwNWdWkmI7wllYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ScgVIkZf;
	arc=fail smtp.remote-ip=74.125.228.139
Received: from mail-ej2-f11.google.com (mail-ej2-f11.google.com [74.125.228.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 058F1606AB82
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:45:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 058F1606AB82
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ScgVIkZf
Received: by mail-ej2-f11.google.com with SMTP id a640c23a62f3a-c56bd47dbf6so30014566b.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 06:45:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797950700; cv=none;
        d=google.com; s=arc-20260327;
        b=odk1KhLFxNxuaGqzkDVZw2aXTycj8gxX2c+pC568BKulNTSZbA/pRhuCWt+HtaBz2B
         I3CIG96+RSFgv5h8adMA31ERwyeuQLjCq97rrG+xmkupNbWYSXyiQc0W1ftOttH25SSn
         hcwyJ4eCVyQsQoeMQ4ti/56CgotLycxNBb+6fV0YhIbbuBvYYZMBrR81YyXd9Jd5ORFX
         5Zru4TBhZ3JpSm+Zd3e+ZmQw/gxHxXbIFG8IuL22BXcOVYCHn8+r+09trvinlb6nuSBL
         HGj/x3xxAQl+/udRktLWBN4awGf+NJ6DxqrchH9JbGLdRi+uHNlThju8VLE50K+WfjBD
         t6aQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VED+2Xo++LA7+vgRuVxvWODa/QdUloaZLK0AnM2x9xs=;
        fh=VJgxjP9mdxRnCJ/oRGwIB2ihjb9P9HGKFordxP63ggU=;
        b=rBMOLBEBdPpC658zFyuL+mqAN+ZEwLWl2V/G8H5kor9U4UBBCkvS7jc3npFxGy7H6w
         w2TJk8GftOcHabowEbPwGy0NFLayc3J1E6xK51uJ24EwqfyxrqjU3/MMQdENJL3lh6+v
         nBwzfymuAJKAZegbH5NhB1GuZ3AWtarWNqzi2Mm++XWNIWQGZ8vd/TlWYr/hwhXfXMmt
         ElHZXX7dCEPfvuguS+m4Ac53PcC94E+2IAXvqZmH9SAr5kXvSq5O1MUS4pCF5Wrg4CiQ
         S2t0fRiR41qL//fTzg7Wsa93w3Kl6TfFOCfQKrKrNmSBfJJljvKtN3sSiRUGPgFp2zhJ
         xfrA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797950700; x=1798555500; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VED+2Xo++LA7+vgRuVxvWODa/QdUloaZLK0AnM2x9xs=;
        b=ScgVIkZfBumgb8qF55enQTFTudzr9XfxzMNF9HL2H1eCD2kgtHDSSks3C66LMTcqHc
         kj4/pTSvhVTQcud9O4zXs1ho8NF7rq/zIY+RGNvoyD7YtSANMtwgQSMsbLMmFo3Ekw63
         4/StMW3sqhegPsosBd0gsgsdIyEdoZ88toZhfuih/oAsP4sKnau+TdxrjqvL11v+8Z+p
         HlZtWOGBwMjjGjdrq2ii5mH5gDhpcP/4KfK5ZoOwdNZeeMYvnfZ5EJ6LVS+qp6KggY97
         jNFiSqSHUeovPGAlTjbTGygY7EOEM44rpY3Y9Arkfd+3UDysHh94+c1a06UiZNh3UI+N
         AbUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950700; x=1798555500;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VED+2Xo++LA7+vgRuVxvWODa/QdUloaZLK0AnM2x9xs=;
        b=AkO5WdDR5o97ea7Cz+Uwi3yVrFR5gUaJ8PkupxMglNZLyiMmSArBjNjxosDWuVju1b
         jS0H5dXEXUWfwp/ruUJOUo7fj6VygZqEN/lBL2+0Ids4xmd3bqvCRe4f9zaK58EcRPiQ
         SKb4urPMm0g/WBd3mypSe7VDUjkN+H8MVdCS9FYizC1O/osbJDpzbVfH2m6Y0Izxx3qz
         EySb+8vtMudGr4EpyGf8p69sQMjDJSyvsjc/Btb2utNVN75I+ViGnSxhtcb0e1etQzht
         A1ZkbPcrURzCmlDnvkmTLg7ZAk9w2MPoG6IruCmx61GB7qGX+yXUWa3pENNr82y5Ukx0
         aoIQ==
X-Forwarded-Encrypted: i=1; AL+hErEOphBiF5S5iygquVFj3QOnf6kTlNvOsNeS6eknhoRiuXiQffYobuC1EMIqrs6vyuRmA+l15SULrp/0@vger.kernel.org
X-Gm-Message-State: AB4q+uFho2127eLAfDGPt+15i9AzzpVXd6MARkI2ynWUGuW6RsDYL4Ap
	jnNvrPqP8Vwd0ol1c7YXqanY0fVl3rMcl7Dtxu4I/eQT8R0W7QhVL2Anru4Qwwxehiyk908eq8d
	EKVmySfLRb2zGvxJbFARGvleK9TS1vrc=
X-Gm-Gg: AZFdTZerAiLTQkJFcKRMnu5lnm+Hy5QHmsYWiZe8yPj5KvUPQZ3vY2BN6S+QiHAqHxo
	9wS/7mOpGVogp294ItfypzOO63SO6BowPx9TMwYSa99uE5cxh5XQPqukgOq+XgoRQ3XeSz4Slsm
	MGqvBb1cXtxxgGnFeaZBU4u5N9ZniBysQpC8auzEQe0v1djxOZEqLypmqTi3OD+PtlFbrlD+2/e
	Jrmc4PaN+63mp8cZr2gDU8pSQiApjs6yzfr5A5Otu8m1mhWFPwiBagrec6VxAlGjpDBcIaGESvI
	FT8AKrpSULWovSjQHKlPRZV/g6hhutmhzRl67PpYUhZsiDiFsPMGxDrpvFAI39ppuRDRdvwPEif
	U0rB53TcKfghz8VGB3BDuGW4ilNdGqT4M7m003MCdNfXVZxzk/PcxFRqZc2uYJcdUNuEaZkbvSJ
	N6IMS2F57hylwLGq/Zmrx4XArjUfY4Ob62
X-Received: by 2002:a17:907:3fa7:b0:c56:9574:13f8 with SMTP id
 a640c23a62f3a-c59ea948dcbmr159876866b.47.1797950699861; Tue, 22 Dec 2026
 06:44:59 -0800 (PST)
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
 <DNRC2FBY4452.2BZXRJMCL6CTI@siemens.com>
In-Reply-To: <DNRC2FBY4452.2BZXRJMCL6CTI@siemens.com>
From: Coia Prant <coiaprant@gmail.com>
Date: Tue, 22 Dec 2026 22:44:49 +0800
X-Gm-Features: Aa3M54qRFPr0nUsyaVXim-MmbMSRT-obn911G1n--ahouJ-1ewfMGe7u9T_vrI8
Message-ID: <CALj3r0ieOZKzinAb2KKyjy0E6Weg7wvsjMj=FExZk8hrGZVpTg@mail.gmail.com>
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
=9C=8822=E6=97=A5=E5=91=A8=E4=BA=8C 22:32=E5=86=99=E9=81=93=EF=BC=9A
>
> On Sat Oct 17, 2026 at 7:43 AM CEST, Coia Prant wrote:
> > On some hardware using the DesignWare XPCS IP (e.g., RK3568 MAC side
> > SGMII), the PCS does not automatically restart auto-negotiation when th=
e
> > link goes down and comes back up. Without an explicit ANRESTART, the li=
nk
> > stays down forever.
> >
> > Add BMCR_ANRESTART in two places:
> > 1. In xpcs_config_aneg_c37_sgmii(), when starting AN, set ANRESTART
> >    alongside ANENABLE to initiate a fresh negotiation.
> > 2. In xpcs_get_state_c37_sgmii(), when link is down and AN completion i=
s
> >    detected, clear the interrupt and trigger ANRESTART to restart the
> >    negotiation process. Propagate the return value of the restart so
> >    errors are not silently ignored.
> >
> > The restart cannot go through the .pcs_an_restart op: phylink only
> > calls it for 802.3z interfaces, and SGMII is not one. Changing hardware
> > state from pcs_get_state() is already done elsewhere in this driver
> > (xpcs_get_state_c73() calls xpcs_soft_reset() and xpcs_do_config()),
> > so the same pattern is used here.
> >
> > The latch is cleared before issuing the restart, not after: clearing it
> > afterwards would discard a freshly latched ANCMPLT from the new
> > negotiation. If an MDIO access fails at this point, it indicates an
> > unrecoverable hardware condition until reset.
> >
> > Also clear DW_VR_MII_AN_INTR_STS in xpcs_config_aneg_c37_sgmii() before
> > starting AN, matching what xpcs_config_aneg_c37_1000basex() already doe=
s.
> > On the non-inband path the function now returns the result of that writ=
e
> > instead of the DIG_CTRL1 modify.
> >
> > Update the comment in xpcs_config_aneg_c37_sgmii() to note that althoug=
h
> > the DesignWare databook says AN restart is not needed for MAC side SGMI=
I,
> > some implementations (e.g. Rockchip RK3568) require it to recover the
> > link after a disconnect.
> >
> > This is not a fix for an existing mainline platform: the affected
> > platform (RK3568 XPCS) is introduced later in the same series.
> >
> > Tested-by: Jiawen Wu <jiawenwu@trustnetic.com>
> > Tested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> > Signed-off-by: Coia Prant <coiaprant@gmail.com>
> > ---
>
> Hi Coia,
>
> this patch, now commit e42329945d16 in v7.4, seems to break link
> detection on Intel mGbE (dwmac-intel) with an SGMII PHY behind the
> XPCS.
>
> My hardware reports the device with:
>
>   intel-eth-pci 0000:00:1e.4 eno3: configuring for inband/sgmii link mode
>
> Symptom: with the cable plugged in at boot, the interface never comes
> up. The PHY reports link, but the XPCS doesn't, so phylink keeps the
> link down. Unplugging and replugging the cable brings the link up.
> v7.3 works fine, reverting e42329945d16 on top of v7.4 fixes it.
>
> My understanding of what happens:
>
> 1. xpcs_config_aneg_c37_sgmii() now clears DW_VR_MII_AN_INTR_STS and
>    sets BMCR_ANRESTART when phylink_start() configures the PCS. Before,
>    if the PHY's copper link was already up (e.g. from firmware), the
>    result of the last SGMII AN stayed in that register and the XPCS
>    reported link up. Now it is cleared, and the PHY apparently doesn't
>    send a new SGMII config word with link up unless its copper link
>    changes. So the XPCS reports link down until the cable is replugged.
>
> 2. xpcs_get_state_c37_sgmii() now restarts AN on every poll that sees
>    link down with ANCMPLT latched. phylink_resolve() calls
>    pcs_get_state() twice in a row when the link is down, and a link-up
>    result can land between the read and the clear, so it can be
>    cleared before it is ever seen.
>
> The commit message says the DesignWare databook doesn't require an AN
> restart for MAC-side SGMII and that this is an RK3568 quirk. Since the
> change applies to every XPCS user, would you be OK with making it
> opt-in? For example, a flag set by xpcs_rk_create() (like
> xpcs_config_eee_mult_fact()) that gates both the INTR_STS clear in
> config_aneg and the ANRESTART calls.
>
> #regzbot introduced: e42329945d16
>
> Thanks,
> Florian
>

Hi Florian,

Agreed =E2=80=94 thanks for the report and the analysis.

What's odd is that Rockchip's original vendor code configures the XPCS
inside `dwmac-rk` without needing polling or an `ANRESTART` at all.
Once it's wired through the PCS subsystem, though, link recovery after
a disconnect seems to need it, so the root cause still needs more
digging.

In the meantime, gating this behind a quirk flag.

Are you planning to send a patch for this? If not, I can put one
together and submit it soon to fix the regression.

- Coia
