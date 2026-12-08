Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.216.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796738799;
	b=F4VCTCNxx/Pl3NvueWYejkroGRSvnxKX60qKOipDa7u0kZvQBDuTJEDpTO+DmFeQlM08
	 M3kkG33rQjHp0/+eyqmpxx70UL4boseuVI3lOLIzp7yzxzRlV2+XERZZWYnpdcarVCrJr
	 M9msOce4meUDNmQYLOVoEKnSU7xnY8K/KizUUMCwCiHOSt6CB2nH7EzN9oTnntteh/mB6
	 9B9D6ck0U1Se1RZGt8uLq9WdIqudlv55Tq5DIl8ctJa7WkHwHnMxmNxnoua/JwZSusF06
	 JlV73LskkRrV2/higl9MojBGfXlFake2OewBSR2YswKi4nm+HsTETZ5ztKbs8pjtx2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fax2hMySRTkdqWu29wdU4CnTHh2HWx+BHN3dARamiss=;
	b=IN+sWmcIKRMWUStpb/zFMvt0FPOKFBmrhlPTuj98Gf/Ho7yUTpQayDmia0GJXz94q9XF
	 TuEElXPr9tr1xRo0GO4fDLI4zPsWuZVfYEB3My5aCW9CgLSEvLQubfVxIRcz/gEtNheFb
	 pN1I/GuqClzscGOssntF8HDmawOqyAI56DfIjPJC8ziV7OTclDh5DUQu50nhc7ygJec/2
	 R/p446xl6V+4WtVnUVLQ2G+jzNKq9QcMiO+qdsJ8b5q45WYLk+yyjtotjTMUeynpoAR5k
	 8y4tXGchD9ZrlzWnbMfbk11sa8dwm8ezcuGj7CEDRAgTXG/l2hLzBA2PIm+QQ15i1hQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMEYyhrh;
	arc=fail smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 275B6606A6AB
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 14:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 275B6606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMEYyhrh
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b413997581so2814739a91.2
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 06:06:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796738798; cv=none;
        d=google.com; s=arc-20260327;
        b=QVsL9+SBIZS/spwyQlK9N2s5l9y1ZRTvRqkWuuBzQ5n+rXuG13w4gJhxajOzsS8maE
         NeNVA7hA7usD76KASBBuosYc2EL1aDu5dOyWSLPnQaRWBjJvCEYy9Z0RtfTPMYM3FjWN
         UivD9V9kJHPew/+c8V9wl3PvmKaeg99LyWcaBckUCm/Y+HD7MmXBup04fTGGL/wMcn+J
         s6O+ksN7honkmot4tRvdRyxzySSusxvY6trd0gq8R4j4zuT1m+eTF1tKSvvUtvy863aw
         4p65RQroclggaSLMWUoNggqinqpeLk1b6V5HakgGR1Gd3nj464pbjYqAUhX+rL90eE26
         kiEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fax2hMySRTkdqWu29wdU4CnTHh2HWx+BHN3dARamiss=;
        fh=la384qbaorusNyUx+IEmJ9/PzSsHbEAmGOi9tcur7Ts=;
        b=PCC+SFinkdRysJzGjI/aapQiGDyBqmV2frazIuaaEs9cusm2DyrPTzvwvIA9stfFpG
         uD/AZzl1oJeHSMKkJjp8jPbfkTtRsFSDfbYole/kMfLwOOQPUiCSXPxFlInw2N9s27yL
         EKiia481zx8f8VnJMkZvjUBHLolmlxmzzvotXIWcz29i2NpQZJaY/MoZdeOyJoqw71xx
         lTd3easHNOcJ4v9Ew0kam121BsUiddle6QRg2/Q7cefandWnSHBohev41o+behmgaI1Y
         X+ZrdsTXhRFh2+IiIV28BvUj3QcPf4CUq5mEmCqbZBpxmCPcZCty9oEn4Q3yrWCjbA+z
         vFxw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796738798; x=1797343598; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fax2hMySRTkdqWu29wdU4CnTHh2HWx+BHN3dARamiss=;
        b=FMEYyhrhMT/z1CYdKF3SLwUuCtUIGQddhSGklGSOLK+74JKG8T8r9k/9OodXZJCOsS
         kA+j0ElhAUm4NXIku2/QclBZ0VcECX8nzmcrLjxjXnwrxeJ2Z+d188ZRobiALvKOAP6t
         1I1+If8OitvJ7xN5u5P0VuSvuUt/+TQimwxRtsyLLfqTQoWU5tukqTnYvPcs2q6P3Q2E
         xAS0AoG0LmeKnxmx6CV6HzhuFzBNOKnA9lvVMznU2CaNQ/WEejEfsarQuZiTnH1nZEU3
         wy5Bf8vfokwAP/Dvk3OsNITbRIH+c0EAOY2+7F2l+tr6CRo+l6ddXfti7Sy4xM5ttxyR
         Tp0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738798; x=1797343598;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fax2hMySRTkdqWu29wdU4CnTHh2HWx+BHN3dARamiss=;
        b=2rR2d9u6C4wuAkTOUKyIh1toVnKKJnQttr0+UikZZsl6mn9dMMwpCjdx5gWGr3cXDb
         cUl8yVGRLNzYv6l+MSf8/Vfg8tacMIXd34hGZJ6fu4io7LBd1Kvs7y338tNmttUdFVTk
         YWb1icryjYyn9dhmZV65LuJ9OohtB6xanelJQ5D5tj8TIQpyl1s5ll7gVqGNuf6VZS2V
         UH9ZyBwFdlt2On94aP3gDeltYKJJAJNGINRw9VAkhVFzfmrbyWgobKwJOFPKithtFnZ2
         o9+0kU69psAwIIPxyMJCQZPfcgahc5+cQtOF6IoQA/dlmk+B4lppSAWMswmedl15SxyR
         Hcnw==
X-Forwarded-Encrypted: i=1; AL+hErGBtqbUjfSsyxQnCIVxJ9iRY2fGU1qNShA4O4S6hHLn9QMdahjwSDF++whIcqHkQXI1FvrlP2Y+V8ev@vger.kernel.org
X-Gm-Message-State: AB4q+uHpXWcUz0DeuvLZQoZqqzZTua5dp/1Jd8IwiaGR4e6WMWnsisQ+
	ICIjS5TUrKIpeDt432wbLrHt0QrTgBv+TK5trPV1xULyox3+W8MVLrXrVKDjZSwMqfxAoFFINte
	sl0m3/F9rS1JQfDVoP1OjF/UazBVh3TY=
X-Gm-Gg: AZFdTZcK+53NBKSzvBuyHMFz9IY0PnFsQMcdl2FVu7zxlJSxAw67hm/fJtTqBIHE2l2
	QwRMvluDzcRTpC09UAZaNhqfcfmL8Z6TSHjEdZI2+vHwIR+2U1qZEvdp3mtnOl5fTSLvz+VmLGF
	2ouBwfAD3ofXCYDVh2qF1qcn3Da/IrvoUmOrvfzFhE1ggTyXhq6MrkfwtRqo9vJH1rr3hGVVNAQ
	iyPjck3QRT2bdnqUGp/VFFo5bE8t2ak1CqzEIa5LQ6A4eIOrIOdMRIzW+n8GKg2JsnLHGL6DECP
	O+gw0PE+rpmz32zqSm1VlgOuekzgbw+IBa8pWy5AxAybzS980Cw3GJMF0pvZqYqYsndYovEU4Ca
	/HxMQb6HV9TnQJ8/oNoe3qKwOTXCRICerMMNDDZQDy8MSX8Mo70Vpm+VbTk4u3P813ha2ToCnYI
	MDNhF2fN1JHN3/5xXq8TRYXDwfM0kEQLV6jaM+arhGKY8=
X-Received: by 2002:a17:90b:578e:b0:3a0:516d:9f88 with SMTP id
 98e67ed59e1d1-3b5e064cb37mr11932404a91.26.1796738798455; Tue, 08 Dec 2026
 06:06:38 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204110622.1106492-1-maxime.chevallier@bootlin.com> <20261204110622.1106492-7-maxime.chevallier@bootlin.com>
In-Reply-To: <20261204110622.1106492-7-maxime.chevallier@bootlin.com>
From: =?UTF-8?Q?Nicol=C3=B2_Veronese?= <nicveronese@gmail.com>
Date: Tue, 8 Dec 2026 15:06:27 +0100
X-Gm-Features: Aa3M54p2e_S8wtR45y9Fo1ZFlQnHUjjkGG2d7KMI3-pbdVBtVcLD3eQRlfJMfTk
Message-ID: <CAC8rN+ApTHr4wGCVZy1i4xxtk_FrKuyV_9VSO7qbrEVOa6yt3A@mail.gmail.com>
Subject: Re: [PATCH net-next 06/12] net: phy: phy_mux: Support SFP cage ports
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: davem@davemloft.net, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@kernel.org>, 
	Willem de Bruijn <willemb@google.com>, Paolo Abeni <pabeni@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, =?UTF-8?B?TWFyZWsgQmVow7pu?= <kabel@kernel.org>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, 
	Gregory Clement <gregory.clement@bootlin.com>, Heiner Kallweit <hkallweit1@gmail.com>, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, thomas.petazzoni@bootlin.com, 
	devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
	Christophe Leroy <christophe.leroy@csgroup.eu>, Herve Codina <herve.codina@bootlin.com>, 
	Florian Fainelli <f.fainelli@gmail.com>, Vladimir Oltean <vladimir.oltean@nxp.com>, 
	=?UTF-8?Q?K=C3=B6ry_Maincent?= <kory.maincent@bootlin.com>, 
	Oleksij Rempel <o.rempel@pengutronix.de>, Simon Horman <horms@kernel.org>, marcin.s.wojtas@gmail.com, 
	Daniel Golle <daniel@makrotopia.org>, Dimitri Fedrau <dimitri.fedrau@liebherr.com>, 
	Frank Wunderlich <frank.wunderlich@linux.dev>, Pietro Ameruoso <p.ameruoso@live.it>, 
	Aleksei Sviridkin <f@lex.la>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Maxime,

Thanks for the series. I have a design question on this patch.

> +static struct phy_mux_port *phy_mux_choose_port(struct phy_mux *mux)
> +{
> + struct phy_mux_port *port;
> + unsigned long id;
> +
> + xa_for_each(&mux->ports, id, port)
> + if (port->has_precedence && port->available)
> + return port;
> +
> + xa_for_each(&mux->ports, id, port)
> + if (port->available)
> + return port;
> +
> + return NULL;
> +}

I understand that the userspace API and active port selection will come
in a later series, and I'm not asking for them here. My concern is that
phy_mux_choose_port() and the workqueue state machine put the selection
policy in the core now, and that policy is specific to the hardware-
switched case. Software-controlled muxes will need different policies, so
hardcoding this logic and planning to correct it later seems like the
wrong direction. Changing the core's structure later would be harder than
settling the structure now.

The example below is only meant to show the structure: the core keeps the
port list, availability and activation, and each mux driver provides its
policy and private state through a void *drvdata pointer. The
hardware-switched mii-mux-auto driver would be the first user, and the
later active-mux series would fill in the optional callbacks.

Here's a rough sketch of the interface, signatures only:

struct phy_mux_driver_ops {
/* Called under RTNL when availability or mux state changes. */
void (*update)(void *drvdata);

/* Optional: called before the netdev is attached. */
int (*prepare_attach)(void *drvdata);

/* Optional, for active muxes: userspace asks for a port.
* Return 0 to accept, or a negative error (e.g. -EOPNOTSUPP). */
int (*request_port)(void *drvdata, struct phy_mux_port *port);

/* Optional, for active muxes: report whether the driver can
* switch to this port. */
bool (*can_select)(void *drvdata, struct phy_mux_port *port);
};

struct phy_mux *phy_mux_register(struct device *dev, int max_n_ports,
const struct phy_mux_driver_ops *ops,
void *drvdata);
int phy_mux_activate(struct phy_mux *mux, struct phy_mux_port *port);
struct net_device *phy_mux_netdev(struct phy_mux *mux);

Would this structure fit your plans for the complex port MUX work? If you'd
prefer to keep the current structure, I'd be happy to understand why.

Thanks, Nicol=C3=B2
