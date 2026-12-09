Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796837846;
	b=q/s2eJlWDwGqkmfUttFTfvwVghD7Es6F59eJuSmx8tx2L+GYsM6SH8YAGDPHI3rJ8VwQ
	 PauKubDoJU99NpbJp7b043rVDbYgXJ949xa2Y7mdUNKXhdTT+C66wt7GKeln9TuuuiFGh
	 szKJzlc8FfGsB8lCSjj+c7vE+AgS1a3MG1FZ2djjUEov766Q1dMIXqZ/58zy8CxmJ2EDH
	 zBSfs7JQ1HHDACONDLEAH6Yh9Gmbtwej9r0HLswWRnMQiOAgDdrTPxuV5FHWgMJx0KhzW
	 MbZ+KrJSWgJ/5ZEy2nYvkOm3gabSDmyt7eVkE3Q2ye8WmaiF708bUKWtUR+d9vNSDFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DoijSsPT3x5OZ3jWCbmnXSYIGt/kh7sewHsvkTCMrt0=;
	b=tZPwsVSccXOeJCfkN1G63mzJ3umKjKyGk6YE+FKS6J9bdaIeYZpWqjo4gyKj1a1eRPO3
	 ylUIdtRktk6MMSi8boEGqh4CLhdwOReeeL2yD9fkkWdXRb7qlVQrnsyvYt5c9oN2L9b4a
	 hEXg3vwK0KPihvL5sAPVKJkEZodP+7dkdG0Wx5v+8+hjSLDy286ofIz+LuoRRNBPQT8n9
	 IxXjey7uOJ/y4Oo8F2J+basmJcXCingTECYVGYV6tZLRL4qsd39/3vLkQ785CnJVasL2/
	 r//64r+rvaCHXHEUZC+60OiayuKwefGuLia5XGRl0PQD4wGpRaBr9RI+i0SDESlUmdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uwi6iGIm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3200C606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 17:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3200C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uwi6iGIm
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so586631a12.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 09:37:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796837845; cv=none;
        d=google.com; s=arc-20260327;
        b=KClGz/UeBk4fh0X5HAgruH2kGpEAcov/GlmxsT+KfzQwq1W3/rWA3oFNZWX9zc0tAd
         ABsC7vFZXKQK2tM3yfVv8iangZUXVM9VMJc5/yxTtCqItG/H5v3jhW5aBW4TtpE7Vmt0
         IP0o9iWqYuV0JN7XVVLtGvvm8RSQ3v5pQ/eYNa8lqWWIlqsph7NIxH1+HDD0t1qpMKTb
         lucV5VFN4kUy0+WgxP7/CDdZaYLe73VCapBYMSFRX7oPt9KqNEcfALCU2rBsppfeckTz
         lwhmXRo5LbJzv17sdK054/uZW41xXn+G2tq60sipWO+fbHC4iAJa6eEEwl20PyuUYpFY
         7GYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DoijSsPT3x5OZ3jWCbmnXSYIGt/kh7sewHsvkTCMrt0=;
        fh=xd4iYC8EzigAuGGSDP1tWrbAJ4WIT4LKgUTN48iEWNU=;
        b=in7m2vjcTtRBCYfrL3R+zhLySOVd4VMU9CKCTrMEdAhWyGOH0jMLOj9mSo0pywKMxe
         5RW4UOiFf1kzR20Tl2r4S9CTIe7IutkaDtHfa9dVszrWXfp6C1rojWnC9vpWK/HRwmU4
         MdqOznBPEZ9kZlR3gcAt1WXQJ/0I5c+BetThGhEhZpGNWhwUR7hdW9CVpc8tpG1/52MY
         18DpvvTJFNFpVA0OD515svsbAokjpdv3qPofJYLSB5flSu/8IUEBojiNZ7aT2Y++P46d
         X/WuOsF+/boYSrUfggt4GzzYYWtElZlb6uehYVAjuswzdZ8Bl/t2m0R0FaImaROBEElA
         OCIg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796837845; x=1797442645; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DoijSsPT3x5OZ3jWCbmnXSYIGt/kh7sewHsvkTCMrt0=;
        b=uwi6iGImC27OR5810Z/6f9Ndlu9E+VByloyEkMavkRRxYNau3c6t08aVSZkUiYIpXk
         35p/wVeuN9jxvBXz2tE54mVd9bvnJs/MwdPZJm7yGDrukFJtSdbYaVvzQl21WjRA//ff
         uH6k/hwNoXhBidhNxe0MXQrU9YBFoRqJfi5BiwVZ28rwlMHAcdgujHdLYod2SuptSpI1
         nR6a6fGddW6EaPNvplrXgaSV/Pgbzql7Q0cjllxitheIzCkxgXpJCD3bGu3kmU0mHtTj
         IW/bPf6thPBUvx2oyCkFeKNezAApn0xby1+W8NUfpaEje208sqv4P41df6nNP92W2B6w
         24Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837845; x=1797442645;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DoijSsPT3x5OZ3jWCbmnXSYIGt/kh7sewHsvkTCMrt0=;
        b=unMkd96i7Qm3bqyQv6OVRAx23dF6N7qei8bCK/QNFsR3U8WogLtDq7GKN+e3C/INDg
         54qI6FdUljWV+MKcXLpWJy82vuCFdcMCsI9+yhy2ZX9gqo1uhfama2C6ssuUlJGumvPf
         WRcKvbrzKzMil9MskoRVySd1A744wftObNIBLmswUgbR/wL1Kuzgq3Pl/PupZAx+3zzU
         2maHzREJYmqfb4L3xVyQjO+wRDznEUY9cTVfRiN4TQKwIWoKDzfGQGdmQRjARGlVRxej
         s5Nm2QsaLVSrE/LzYbC1mWjzkxR2FzrkLgxgMkWw7mRxSs+/U7WJGIU9VzojrFmVmocr
         b7uA==
X-Forwarded-Encrypted: i=1; AL+hErH4M7KhoLEyTzUswbK7twlTQB/Y5iuBtSybQ++mIFaMF4BjejcggAnzPhGxo2tlYWzq1YlePUYeKzVi@vger.kernel.org
X-Gm-Message-State: APuU4Z/5j0s9TradV3sflos1xhHigv8NFZiiJ7XukG1Ubvyzvks8bOUO
	CUYJaJ13wRUGztBf+Wv3b9HOX+DelozCYEOG2lR1fbI0bKJ9vRLtw3s5DrjfIZ1NVtma3tTFvKf
	l3u7flRc4g1O7w97+lk5GMuhmbl8nPyk=
X-Gm-Gg: AZFdTZfIVCbu2A2ZKya2uK/dHMWEJLNyBwBsaktI/Wv2ovTVh5kB0k0YA73S7MnEs5w
	ubAP9RD7XMP6He3zp5CtKokwJFIOCiAFxITcEzoWdNQ6RHm8gGVVcht9s+oidKgTnybKHXBByIv
	eea9ky8ee6isR1F8TUjXu1LPYAs/lKPPaCeDVRPyYbm+CGrTNgkxW/sgh5sn+gF/bpJadKC/OYI
	UP37xrRIYYH18eMMAUD0Jj/xWwkpZpMZaFHSjdcNFfv7pnl7uPfgMyaM3lpiWVdwGHL7/+3Wu3m
	2jSeo/eLLtYBXmJxYgpi4h21YirO0P58BrEJcfI8MuVgXpRuWg/Rlm74CHs2UZbwrxvQjyY7QG1
	gnv/oDrdvibO/YhlEFWD9e7taNDJN0aCiGk+Hq9P1K2CvaDzglekb3dTyPw+ud2QyacfWgkkqHq
	RiraIH/iICifPTtyFblTHyvLkKtH0qZKytDwf3BY5UGu7em2+PhPynR8fL0iSbOyeCCTpm9NZGr
	DAIo0/VEzslnHszvhWcyFr/Kmjw68dq/f9v6uc=
X-Received: by 2002:a05:6a21:a4c9:b0:3eb:37a7:12a2 with SMTP id
 adf61e73a8af0-41c5aefec32mr3754308637.33.1796837845394; Wed, 09 Dec 2026
 09:37:25 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-dw-hdmi-qp-bridge_attach-v3-0-088dda295def@gmail.com>
 <20261207-dw-hdmi-qp-bridge_attach-v3-1-088dda295def@gmail.com>
 <pog4hyl6QQitKUftOCKfUw@sntech.de> <CABjd4YzgB20ZVu_XcYd=sYgx37nYCUb_68ucZFmd0AvnfL69Bg@mail.gmail.com>
In-Reply-To: <CABjd4YzgB20ZVu_XcYd=sYgx37nYCUb_68ucZFmd0AvnfL69Bg@mail.gmail.com>
From: Joachim Eastwood <joachim.eastwood@gmail.com>
Date: Wed, 9 Dec 2026 18:37:12 +0100
X-Gm-Features: Aa3M54o8dM1owTjEMi1HdhiJSIU5A7PnyBMN6-dDZsZPAeqMTHOC0txFjoJSDHo
Message-ID: <CAPSPb=tzHx2=n-EcrwE_+-B6kYFLe1g05wzVF5G67hgc77oGsA@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] arm64: dts: rockchip: fix hdmi ddc on rk3588-h96-max-v58
To: Alexey Charkov <alchark@gmail.com>
Cc: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Viktor Oreshkin <imselfish@stek29.rocks>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Alexey,

On Wed, 9 Dec 2026 at 15:50, Alexey Charkov <alchark@gmail.com> wrote:
>
> On Wed, Dec 9, 2026 at 6:36=E2=80=AFPM Heiko St=C3=BCbner <heiko@sntech.d=
e> wrote:
> >
> > Am Montag, 7. Dezember 2026, 22:57:15 Mitteleurop=C3=A4ische Normalzeit=
 schrieb Joachim Eastwood via B4 Relay:
> > > From: Joachim Eastwood <joachim.eastwood@gmail.com>
> > >
> > > Fix HDMI EDID reading by enabling pull-ups on DDC SCL and SDA pins. W=
ith
> > > pull-ups enabled reading EDID works fine on two tested TVs. Exactly w=
hy
> > > this is necessary for this board is not known. But there must be some
> > > kinda design flaw.
> > >
> > > Fixes: b53864811b35 ("arm64: dts: rockchip: Add H96 Max V58 TV Box ba=
sed on RK3588 SoC")
> > > Suggested-by: Viktor Oreshkin <imselfish@stek29.rocks>
> > > Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
> > > ---
> > >  arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts | 8 ++++++++
> > >  1 file changed, 8 insertions(+)
> > >
> > > diff --git a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts b/ar=
ch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> > > index e869f7ecf93ce..8833d04480da5 100644
> > > --- a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> > > +++ b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> > > @@ -348,6 +348,14 @@ hdmi {
> > >               hdmi0_tx_on_h: hdmi0-tx-on-h {
> > >                       rockchip,pins =3D <4 RK_PB1 RK_FUNC_GPIO &pcfg_=
pull_none>;
> > >               };
> > > +
> > > +             hdmim0_tx0_scl: hdmim0-tx0-scl {
> > > +                     rockchip,pins =3D <4 RK_PB7 5 &pcfg_pull_up_drv=
_level_5>;
> > > +             };
> > > +
> > > +             hdmim0_tx0_sda: hdmim0-tx0-sda {
> > > +                     rockchip,pins =3D <4 RK_PC0 5 &pcfg_pull_up_drv=
_level_1>;
> > > +             };
> >
> > hmm, not sure if that won't cause problems down the road. With this cha=
nge,
> > the board has two definitions here and in rk3588-base-pinctrl.dtsi .
> >
> > And if for whatever reason the node-name in the pinctrl.dtsi changes, a=
ll
> > hell breaks looks ;-) .
> >
> > So I'd think the pinctrl override should do it via
> >
> > &hdmim0_tx0_scl {
> >         rockchip,pins =3D <4 RK_PB7 5 &pcfg_pull_up_drv_level_5>;
> > };
> >
> > &hdmim0_tx0_sda {
> >         rockchip,pins =3D <4 RK_PC0 5 &pcfg_pull_up_drv_level_1>;
> > };
> >
> > to prevent any such conflicts.
>
> I'm also wondering if the drive strength overrides are warranted. Too
> strong drive on an I2C bus once caused extra ringing and spurious
> edges for me on a different RK board, which is pretty hard to catch
> without a scope, specs and lots of patience.

The drive strength is not changed. All RK3588 boards use drive level
5 and 3 on scl and sda on hdmi0 tx. See commit af9feb0b85f92.

The only change is adding bias pull-up and removing Schmitt trigger
on input (which I will address in the next patch). I doubt adding pull-ups
will cause other problems than a minimal higher power consumption.

Exactly what is wrong with this board is unknown, but I guess they
screwed up the design of the level converter between the SoC and
the HDMI connector. Using a scope to look at the bus would be
interesting, but not sure if I have the time to do so.

best regards,
Joachim Eastwood
