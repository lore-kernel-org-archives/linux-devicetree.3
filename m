Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621320;
	b=KPIleWxFor1Wksm6tw3tATGjDfkAjiZZZG1YNI+JTcBTUyMsucphrWEl/wurCmPcSAoo
	 HUpSQhImOeJWBWXgRwtZV/aGnpympltLgntNdKMCgRFqMelRDeYWh9GqoLBQ1dYWO+KcZ
	 iVAib9RbEkNnO8VhGAdFn0abK/I5kU/XVT15FSIySPz3z5mlgTD+Tg4Rf6Nen6ODj9iyX
	 p4HTOkYToHOuCS+dt++tJBcfid8nwVx2cRBOho2pXCZtLXlyX6lsGcSw/F0uwy46ddhNa
	 l1Y62skmdsQmXEtG7PADXVkA9SyDx3NyGzC+bFY+0MnSLHcJUGxjR7XMBXvvpfvTXBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cllTYZrW/r1n4T/VrUiPdCXJdKQaJLfipHhT+3Kh2DM=;
	b=4iBcuRXdpyOMQ7b7fWLaDdAznfbd9vGEXeamiwNlA9VqBLa54SvkGnLP2rRhI60FQWe9
	 czn1VWl3Rdu0XMpH3o+5eqVh4DXrN79qtlIa3Li2gaKqQEYa1BEu0oOdQBgZbODVT/yvA
	 3yx4DrIkWl8vvCBNmDMH/FGSZlfx9FmkAeZvR19Nnq3bwSEwx6IQQMNN2+wfIR7+RKygo
	 gJnZl9mMrgX6WN1nIZrqbvFZVMZqR7sCKeQ2leyDJmybPV+rOBiDbtnUiPo4of2ftr6gr
	 2tiVBbyILTSYWO1EdyY7qqrTkBqm8OqyOyqCDyJD8i3uID95dG29ik+DoFItNDYAoYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LYOvBxIN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB0E606A33D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 19:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DB0E606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LYOvBxIN
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-451a49abd8aso1344921fac.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:15:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621319; cv=none;
        d=google.com; s=arc-20260327;
        b=KetIXMkym1JSOgi2W8v+R0HgGBZmrL6kxk2n7DSvecmWAcPHeJwhz4kovJrqVAYskc
         yEuir0fwIOg3thcDDhEUBvpHq2IYKJ2zgsP5TJo22++0buQs7GeT0rNks76a1TLAjjhL
         BR3qfoJzMAcNjs5TpfyBslVTKeBerQm2ic2FFzlJIfzvzm5anenHJmKJugf3VVGVeRKq
         FsnS4gOa3S+PxXqU/CW4xXGb9hr7fJ6PHvU/aZkWLljTHddnWrhq9EKtQ0LdxNf+Mv6A
         3c1FmeHGst0o1oBVKB/+t12hhQVhC3wW6aVtn8RE51g/myw5jZM2G1WdDS5eCcrFCHVn
         y92Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cllTYZrW/r1n4T/VrUiPdCXJdKQaJLfipHhT+3Kh2DM=;
        fh=XjTlHwWyEOikA2D7mjn0i3l1g2Sxm+BMtEMsjDN+qLU=;
        b=otYrO+QE2l/Wr6FZvnTPxLWwrBu151EMZaLIwRB8xXdYFzQ0c0R0/ub9ZE9p+YoZr0
         2paB6ZFMzkpDUGubxMx/Z9SDQ6qdFknkW2NbeU+JOuwGaO3M0v4Ki0+vKMSWK7D7ny0J
         nz02UGUPXMjLUvJd2ytBCN1SJXHamvt3Ki5fq8jqop293eKmW+3hEr49y6nsx8tXECvx
         PsNHdt/CFym1skcCygPclJqixt4YUK4tp6RXthra/5zwizbnl2ebh03/VbYwOHqrLRdA
         xKo51gxHNbeC7JvoRvku0k4tzKAUvqeyPFjVlA+0BhjplZLSd0q9nyKmM1c0rivB9bz+
         4RYw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797621319; x=1798226119; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cllTYZrW/r1n4T/VrUiPdCXJdKQaJLfipHhT+3Kh2DM=;
        b=LYOvBxINPiJVVx7U2vTO0roeS/qv/RqIa4wdzx9pNrnxpRTIpPwlFhAjDNn5nMQdiv
         SX2NvWH/wUTUlbZ5EMXgW3DCGNvnuBd+vbPlP4eQa2FwCtnBXCWiGUZRhrkIRBOHUyOk
         4lmetwNyBH5QGW577TGlue+GD2hZiVCvF5mdq3+Fye2M9JMjqG9gHACT1Y79rTbCQDB8
         u4/PiWWw7rWxgP+XuNnxuGF3Y6g3fSQ4c2uoLBCcedRTDjvhwBVclvEr5BItupVshMnH
         q1k3iJbkSCsXW7wnHRP1EOtrCShP2c56AZ/LINkGKdEx4xoqd1zLwU6/g43VKjPnAe0K
         4kdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621319; x=1798226119;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cllTYZrW/r1n4T/VrUiPdCXJdKQaJLfipHhT+3Kh2DM=;
        b=pVEBXRv2h3TpQCAldJdsawMzkBIILhqrUpRfjo8gZx01JtAu5cYoGRTq0CVpudhCNk
         BvmNlrxnuDj9chA5mjn10ObaZla526NLkdBH7XhUhnNkSw8zGVJve18t3uAQNp3egsrM
         aDGO7qKZnUeUndppx4pcndxFQRlP04kw4HZvBhc4wlVWc5cHX7+uXuFOoEcbE4LUVIo0
         9QguPpXF7ktxTErHYvjhw97mRo3xiqeZh0aBh7y5gq1VaT804E5Q8mbk1L4zoVdin4fv
         f8GRhNWIsgVuzzVhmhiZf5UjD4BsoGoAqlEe2zs2dmJbzJmJen91OAp7XjGqbUdyvSGE
         Myfw==
X-Forwarded-Encrypted: i=1; AL+hErFNYl3+K+sIU/h+uvJa34vhFZYaVBkp0zkdvCI2HYsjGM2I/rzId7EpBQsJkbU4QxoH28TRl5RAUm9d@vger.kernel.org
X-Gm-Message-State: AB4q+uEKIQqvHGMJ40e8ETS1LZTA/pcvEGYmmspsxzNuQg6RpCoxG0s/
	kfQ896+vf16KT9eqzWXTfzv/kZuvg3lRSKSBQWikMwk81n1Uv59e/1eg+1oQi7DjH4dX44W7eWz
	FTNO5AyX1bTD0YoZGLCX57xECSMjEBJsuI86S
X-Gm-Gg: AZFdTZdDW2xhMw5WFxRUgDcrI+aezYEfCag7mSbJYjqAJHiXC1W+tbS19MdZHvICXFA
	I6wFq2KmDZ+JTJOHzRyosHdk4C6JcyYd44DbxUPaPTfm+fNNRl6TreU6CSN4UBSU24PfobF3Ska
	SRrAJGnwPfnZHgF7UDCy5mL7COgjyCTmidk9dYK+MssLbmpDj/+QBAPXFhTXcx0qQzec0p1zHwQ
	lrMT2BQfitdOMGQ6mXbkUkSooFu0U+DFUd1M6PsHoy/NYKmuIK4k98eKy/J1FAcyeBB9v+PR+k4
	Aw3ncqSQxQ7kaSsa7LFnr982Y9r0jhSS0C0LKsw5zTFI3nPWS5Qgn5ufbNafEIOSswArHVYYqMm
	4LS72i/7+5i0XNjorZqF5aAWHnIF+aanz5SZvkrVYyPYdbmyiwn688ndd6IqdzJ04oYps2MQqu+
	cjdGW+f/E+25PYRPb7yGY2QkkxGeXnSsIhNyEGuPP9z4NFAuA=
X-Received: by 2002:a05:6808:f13:b0:572:e0b1:18dc with SMTP id
 5614622812f47-58272c9df03mr4662199b6e.22.1797621318962; Fri, 18 Dec 2026
 11:15:18 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215064004.2133749-1-kyle.switch@motor-comm.com> <20261215064004.2133749-7-kyle.switch@motor-comm.com>
In-Reply-To: <20261215064004.2133749-7-kyle.switch@motor-comm.com>
From: David Yang <mmyangfl@gmail.com>
Date: Sat, 19 Dec 2026 03:14:42 +0800
X-Gm-Features: Aa3M54qo6IiiQzeVUUmPXNIaFhWKFblE5c_bRNDiY--vYWSrIkDuAj9Fx_Ggm90
Message-ID: <CAAXyoMMfKRzMz51xUNWRCPBmhGKzsPm+Vk36mue6sJJYA8Zbeg@mail.gmail.com>
Subject: Re: [PATCH net-next v19 6/6] net: dsa: motorcomm: Add support for
 Motorcomm YT922x
To: Kyle Switch <kyle.switch@motor-comm.com>
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net, 
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	linux@armlinux.org.uk, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	david.laight.linux@gmail.com, ming.xu@motor-comm.com, 
	xiaolin.xu@motor-comm.com, jianmin.wang@motor-comm.com, wei.zhang@gl-inet.com, 
	sijia.huang@gl-inet.com, robh@kernel.org, willemb@google.com, mail@tioan.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 2:40=E2=80=AFPM Kyle Switch <kyle.switch@motor-comm=
.com> wrote:
> +static bool yt921x_needs_extmode_check(u32 major)
> +{
> +       return (major =3D=3D YT9224_MAJOR) ? false : true;
> +}
> +

[...]

>  static int yt921x_chip_detect(struct yt921x_priv *priv)
>  {
>         struct device *dev =3D yt921x_priv_to_device(priv);
> @@ -2279,6 +2290,14 @@ static int yt921x_chip_detect(struct yt921x_priv *=
priv)
>                 return -ENODEV;
>         }
>
> +       if (!yt921x_needs_extmode_check(major)) {
> +               dev_info(dev,
> +                        "Motorcomm %s ethernet switch, chipid: 0x%x\n",
> +                        info->name, chipid);
> +               priv->info =3D info;
> +               return 0;
> +       }
> +

Is this helper useful in other places? Better to inline it if not.

> +       /*
> +        * The final frame_size only supports multiples of 1024,
> +        * and larger than 2048.
> +        */
> +       if ((frame_size % 1024) !=3D 0 || frame_size < 2048)
> +               return -EINVAL;

[...]

> +
> +       mutex_lock(&priv->reg_lock);
> +       res =3D yt921x_reg_update_bits(priv,
> +                                    YT922X_JUMBO_CTRL_REG,
> +                                    YT922X_JUMBO_SIZE_M,
> +                                    YT922X_JUMBO_SIZE(frame_size));
> +       if (res)
> +               goto out;
> +
> +       if (port =3D=3D YT922X_SDS0 || port =3D=3D YT922X_SDS1) {
> +               if (port =3D=3D YT922X_SDS1)
> +                       index =3D 1;
> +
> +               /* bit4: means the configuration has taken effect */
> +               data =3D ((frame_size / 1024) - 2) | (1 << 4);
> +               res =3D yt921x_reg_update_bits(priv,
> +                                            YT922X_XGMAC_WATCHDOG_REG(in=
dex),
> +                                            YT922X_XGMAC_WDOG_M,
> +                                            YT922X_XGMAC_WDOG(data));
> +       } else {
> +               res =3D yt921x_reg_update_bits(priv,
> +                                            YT922X_GAC_GLOBAL_REG,
> +                                            YT922X_GMAC_GLOBAL_M,
> +                                            YT922X_GMAC_GLOBAL(frame_siz=
e));
> +       }
> +

Could this check be left for non-SDS ports?

> +/* yt922x register lists */
> +#define YT92XX_PAGE_SELECT     0x1e
> +#define YT92XX_PAGE            0x1f
> +/* CTRL: force op to make soft configuration effective */
> +#define YT922X_PORTn_CTRL(port)                (0x80080 + 4 * (port))
> +#define  YT922X_PORT_FORCE_OP                  BIT(14)
> +#define  YT922X_PORT_CFG_TX_EN                 BIT(13)
> +#define  YT922X_PORT_CFG_RX_EN                 BIT(12)
> +#define  YT922X_PORT_FC_AN                     BIT(11)
> +#define  YT922X_PORT_LINK_AN                   BIT(10)  /* CTRL: auto ne=
gotiation */
> +#define  YT922X_PORT_LINK                      BIT(9)  /* CTRL: link sta=
tus */
> +#define  YT922X_PORT_HALF_PAUSE                        BIT(8)  /* Half-d=
uplex back pressure mode */
> +#define  YT922X_PORT_DUPLEX_FULL               BIT(7)
> +#define  YT922X_PORT_RX_PAUSE                  BIT(6)
> +#define  YT922X_PORT_TX_PAUSE                  BIT(5)
> +#define  YT922X_PORT_RX_MAC_EN                 BIT(4)
> +#define  YT922X_PORT_TX_MAC_EN                 BIT(3)
> +#define  YT922X_PORT_SPEED_M                   GENMASK(2, 0)
> +#define YT922X_PORT_SDSn               0x400

Where's the offset parameter for the `n` wildcard?

> +#define  YT922X_SERDES_MODE_M                  GENMASK(6, 4)
> +#define   YT922X_SERDES_MODE(x)                                FIELD_PRE=
P(YT922X_SERDES_MODE_M, (x))
> +#define YT922X_SERDES_MODE_SGMII       YT922X_SERDES_MODE(0)
> +#define YT922X_SERDES_MODE_REVSGMII    YT922X_SERDES_MODE(1)
> +#define YT922X_SERDES_MODE_1000BASEX   YT922X_SERDES_MODE(2)
> +#define YT922X_SERDES_MODE_100BASEX    YT922X_SERDES_MODE(3)
> +#define YT922X_SERDES_MODE_2500BASEX   YT922X_SERDES_MODE(4)
> +#define YT922X_SERDES_MODE_USXGMII     YT922X_SERDES_MODE(6)
> +#define YT922X_PORT_NUM                        9
> +#define YT922X_PCS_LINK_CTRL           0x11
> +#define YT922X_PCS_LINK_STATUS         BIT(10)
> +#define YT922X_PCS_AN_COMPLETE         BIT(11)
> +#define YT922X_PCS_WRITE_PROTECT    0x4be
> +
> +#define YT922X_LAG_NUM                 4

Still mixing EXT registers and constants within the SMI register list.
