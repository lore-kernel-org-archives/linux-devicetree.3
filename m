Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796122299;
	b=LR/UCxJ6Ed+kLJc9m03bAs1yitInTMQXD6RjiEktSCQIHQUbxSPa7i0Q77SlErlwXXXe
	 48v5wK/lx6II77akOvKLGN9kf+W88zIecYXqAjNvZqxQyfhUAykR7F4Yp4o/CV358kHoV
	 q6IRNCuTkCYHBs52x96a90ieY7J2+tweGvS0i1ZvwmSnMiCItweTN0QKnrvG3biAUv2Gv
	 79mhlCMvNc6Iq7R2cCSps26fkO9GYcTVH6LgoA17e1JVuCW9BqIZ523DgTdM8caaO+43e
	 f0aqeXTLHOVmyGa+YUAcCtCDQUjs9m+bDhmgpQUEI089grW17eruXa1wpfSW/ZWJUbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=phwUG6jbfU8btKDX8U3dFZDhHbLs5u85ijRbNYVP1KI=;
	b=mi/rnqsIX5xLdK0EaFfzGL6joxZv8RCuOj6uhI8adyabXdJmkp60LcWLqe4IEEfkwuRM
	 vkYeaC6vPTQ32WXl5LpK1x2xaxWy0Ip3XQKUT+XmjUZvugnP4yAVCg/tWGHV8MLRZGx2t
	 PCZx9I2erxF1yjND2quV2MawVhje5ud3gjhfmNYfSxm7FNmYfguISzaewT4QFnypXwIyX
	 k2V0RTcgTKCJD9cqFOiIvV+J8/dzeujcQwhlRifqHNjDG5kmsUnUWt5ADhxoeLE1vQ4W+
	 OUX+IZRkU8CNdVFh8n0Ak8d3LMMQvnjCJ3PAP9c2kRt1tmbm6JFXDUKRYmE1sZpeK2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRz2aYLH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 587F4606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 10:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 587F4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRz2aYLH
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so119413615e9.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 02:51:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796122298; cv=none;
        d=google.com; s=arc-20260327;
        b=rFT0OevmEldgUh6GPiv1c9zLw5Yqi/im5CrZOweYl9vx+bhHB1FffC4isnMT9VxuWe
         8ukpvxi7uvPUgJhUNrbvilulKeFppOV7lBogOplOr7K8y+GYC+sjy7xkT4oz0G5CZ5Al
         dXMgCM+yElxdHvWaMDK8rPgndIjl3OD0rQRpyDIwbqOoJ8sd0jY4K517Ft1eptA+1rSa
         4QuPSobj3HdHNVwFXSiBd51hqnt8rql+FVhs6ZFLX5aTjWNE65eHVl3rUswwHkKfsGY7
         QPR6BFb8VafYSncDwyrdMF0b8Y6FRqKlmSrtXco0phMEcVv34Cj1N3LIghSkRDn8MzLR
         dunQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=phwUG6jbfU8btKDX8U3dFZDhHbLs5u85ijRbNYVP1KI=;
        fh=uKDOAl/B/QKo2gBlAqbyiMP+GxcymEKbQ10lYt8Ara4=;
        b=Uo5THOtDxm1yD7ZNdj7IQ+xWKx0PydmTNrlDL+ScEAs6/d4gW9r3SXrSOXcEkhY083
         51t0b9jQYMs5JhvNOlUVGanZa9keqCm+texBnGvrOngARk4aKbGcA0bDn79figS1Baae
         OXcTevy93HXkZo3rqz2UF7iCoJAAtMV7154RWRm43uVcD5kuHVm5NzUx841pTlPZIGV9
         W6Ll9RMAPGnHYiC6IyuQI5z9q71rNdDIGpw20phJIzAdzibkd6QSyqQfaGif7tZXHns4
         dG0+1Wo6eywQA8BARoza7bttIfDf1vNqqAh1yT2GpLdvZOEkv/WqujvvzJMb3CIy7lce
         cZ8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122298; x=1796727098; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=phwUG6jbfU8btKDX8U3dFZDhHbLs5u85ijRbNYVP1KI=;
        b=kRz2aYLHDDLFjbCNm8l8q0xyxGP5BwVBkSYZLss3WdPtqjg4RxkQnUpJ8nO3l0ePaX
         D9pqu/pYxZiW/dhXDzBl3fsLW7zOvEP8tFbALFlv71QcdyfoF5x4hwdaJyhc1BRQ00Sz
         X/nIjyJ0lEWhkcQaVNP+RSwZWXRc2jNixOM5ajvV9gIEbLClla3vq6O5Sd4zvaqqvBil
         3uxZ5PffIO60YDfWdwQpt0BVpRQrjUlzs1BZF/r4HB4/QTkuQvqSyI5QzpgQ5kcK2ryS
         h33Q5qovxrl6vh8hPLcFaFsgtkh3hvE9fQmAnRck8UIKJz9c9zT7G2gTHdNo4k2c2B65
         MJtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122298; x=1796727098;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=phwUG6jbfU8btKDX8U3dFZDhHbLs5u85ijRbNYVP1KI=;
        b=yeXXLJKg9jsEjU9BpwC/RwbGcDnSieiVRHR9NAQyJMJCKBgJsDwtgpreVc7AQc01gl
         4KTox0ATk0nhA6Z1SItL/BiOAXCZTOCLoLgZXth0gJ5Zrql9ABN48QY9CCqQmusRntUj
         H4AP4K55VFA77N6ymlnUWEqBJhjxRnWjOJPV/4EAN+8LU7CUVoGgJYipqFF9l/1bef/c
         l9y+Ga3WLGoLLmsC0cwNx2fzYD9HQxjTHxfp79A4ijP3ACKTc0NXybWCHI6kczrleWGu
         aB3IjH5/Jjuqwz93IwFocvnIHHHyxeTpygHbFUAd7RauS4qZdkcncns1vYvJ6UQVA6EY
         NlzA==
X-Forwarded-Encrypted: i=1; AL+hErEpC9wCUgqZn0bs/g6oYanpsRh1W0z85yhT2Q0PYKVBBxKpGZClR9hX70w7oTeCXoNjDmAl+D4Fqgi/@vger.kernel.org
X-Gm-Message-State: APuU4Z+9rey3ymgxhH6slM0ImlDxK6VtZNu8hCd3zS8ObEqW8MfBhNn4
	YvfAF/LinH2iTXDyEqDYpKK/8p7V0sucnBud++Q3o7K6iOokh7+q6gxB30SBi51LeIVmuF9mEQs
	YlgoYh6HUsd6E7xrb+/hKhBOE9q6Z8Zw=
X-Gm-Gg: AZFdTZf+TF9DFJqseC2bBQCH4Zaj5n7yFTbKiNvlNS2kq/tya+Spe1e09Eh8t6n3I+u
	ZzzMjCS/LGMZfojaLF0Zz0rWdMii9m3hbHQvST05GB2JwO7IDUlelfig60u771sUNz7d7zid+To
	mrJ73vIVW/Zck+aXo0d3uA2qiIvnLB8nejMuve3cOURjQgUI+VdFFoKiH3hA2uxoDUnVSRiN28g
	EDwAQUaFjIzxOnV9pd9aabI/P1SOgVFWunnzUTgFcJ0WgHLfartvDYaJ+MHCnRZ5/1k0bgneV/S
	FA45XA/Syxa4ld1Oi+L7dS9LjvqXdDC2tE7noxq3sek3790wB4BFs8pJoDF1oK13yYpgfbfhVyU
	gAZ2LE/10Iy7QvTrgguwqdgys+AiDGL4yz3/vDDmr+kdCTe5bEyOsuklvtLERG2dGcwQ6E+ow2A
	f31uIDXmCNvgDn+jsRypMYkFoYSF0wkyFSrkHfNAwr4fQpp02hQyOuO7B3yw==
X-Received: by 2002:a05:600c:a0d:b0:4a1:825a:56fd with SMTP id
 5b1f17b1804b1-4bb88826c1fmr705988325e9.32.1796122297460; Tue, 01 Dec 2026
 02:51:37 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120002549.1908299-24-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <179548719178.3135.16247387052615724547@kernel.org>
In-Reply-To: <179548719178.3135.16247387052615724547@kernel.org>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Tue, 1 Dec 2026 10:51:11 +0000
X-Gm-Features: Aa3M54p53TBHJt4EAs5YtzP36VcapI7y9HRcV4LbKAM2iAOyLwnraIptFapqcCM
Message-ID: <CA+V-a8ut1yFxtX+r7Kd8oLTt+GYZqUwogi2rr9=xAtybsSSd+g@mail.gmail.com>
Subject: Re: [PATCH net-next v5 23/24] net: dsa: rzn1-a5psw: Add support for
 RZ/T2H Ethernet switch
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
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] The commit message for "net: dsa: rzn1-a5psw: Add support for
>   RZ/T2H Ethernet switch" does not match what the patch does.
>
> --
>
> net: dsa: rzn1-a5psw: Add support for RZ/T2H Ethernet switch
>
> This commit adds OF match data for the RZ/T2H ETHSW, which uses the A5PSW
> IP but has a different port count, tagging protocol, pattern matcher
> offsets, VLAN_RES layout and lookup table size. It also adds the
> renesas,r9a09g077-ethsw compatible, which RZ/N2H uses as a fallback.
>
> > Configure the driver for the RZ/T2H variant with:
> > - 4 ports (3 external and 1 management), with the management port
> >   at port 3.
> > - DSA_TAG_PROTO_RZT2H_ETHSW tagging protocol.
> > - A fixed management port frame length of 0x3fff.
> > - Pattern matcher register offsets of 0x3f00 and 0x3f40.
> > - VLAN_RES fields using VLANID[15:4] and PORTMASK[3:0].
> > - 4096 lookup table entries.
> > - The odd MDIO clock divider formula.
>
> [Severity: Low]
> Is this list still accurate after the v4->v5 change to rzt2h_of_data?
>
> The last bullet mentions an MDIO clock divider formula. However,
> rzt2h_of_data has no MDIO setting, and struct a5psw_of_data has no member
> for one. a5psw_mdio_config() uses the same formula on every SoC:
>
> drivers/net/dsa/rzn1_a5psw.c:a5psw_mdio_config() {
>     ...
>         div =3D DIV_ROUND_UP(DIV_ROUND_UP(rate, mdio_freq) - 1, 2);
>     ...
> }
>
> That formula came from the earlier commit in this series, "net: dsa:
> rzn1-a5psw: Fix MDIO clock divider calculation". Its message says the
> formula is the same on RZ/N1, RZ/T2H and RZ/N2H.
>
> The list also leaves out a setting the patch does add:
>
>         .keep_mac_tx_enabled =3D true,
>
> For the new compatible, this skips CMD_CFG.SW_RESET during setup, keeps
> TX_ENA set, and gates user-port TX through PORT_ENA.
>
> Could the MDIO bullet be dropped and a bullet for keep_mac_tx_enabled be
> added?
>
Agreed, I will update the commit message in the next version.

Cheers,
Prabhakar
