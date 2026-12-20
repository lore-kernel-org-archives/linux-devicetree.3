Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797726173;
	b=rAvWFC+AQw5e+ZCoIGbDNunc3Z1q/iEDp7XeC8IR5DD4Q1h7JcMn6vY9NM3ZLazAFK91
	 GUtpjojKOaRiFhTDModipS4Q2Izii3j0fCFRRepsTB78xA5RwYZsmuAmy3BNpbqIOne+E
	 G8/uR82CrCPpoULkGCLnf7Y13GoycKEIRjC8TsEjUyAD6/jTTaBUP0OV69yTbfDrMJag/
	 o5EkDBCNJo7PwfmiomXa8yUyMx3JI7/wRkqy2h5QnJODrTdPmaqcZWNAdQp5AACd0Qmjg
	 OBlVabgRJoPz0b7JpFGpkdOgLYeBK+dOy9+5sDtKfqBER+ulWdj+2wK+6OIu01M+/cA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797726173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:
	 In-Reply-To:References:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=svWi2YgcAtSQYUa53Rds06rliik7YEQ9ephFUUc4X2g=;
	b=n0zKa3Gm6QI/jdNknysNvBbhWdE/xR539SMHpBFomQldaEO6L/SrfjKC93VsuyoI6GLG
	 th8zGaWYH0JW1cQTnu4iaUTu7+1pyRALxLVimyC8y6ci83mFtbh+g7cm6nl/y7jYsLEt0
	 KT/Hn4Lt5Gm+Xh01cyAi5OXTqjchvHGE0Utrkoy0RZoLH8Nj8DmmQv/oRevGZmCZLuaVz
	 XArQeMCGwoC1xuq2b2zOXzAWq5M1siGkvytBVSzWhUwdCJkBjvMRiqKHEMO19fy4r0sti
	 URAZFwiYWC3nvcwSPsRsivzXYA0oVMkEeUCIt90lIMvdEb1veaURM/xI/DioG3tR+nA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rPXghGwJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58143606A32F
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 00:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58143606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rPXghGwJ
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-9213922de73so43723136d6.1
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 16:22:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797726171; cv=none;
        d=google.com; s=arc-20260327;
        b=MWEZVPDUE1jIseuSBvGpbx6NiRZABhoNksZwpAOs3yqfTKBMsf/Ao2tlVjrc1myC7U
         d0Tn5A1E3ajDoadODIssVwao+kKoflRN8XwknVAjkAnwJ2WP5rrFgFnsK2pLF9leqros
         lw8x/VsLJG40B02bF5hy80+gNt0CyYATvqIxYHNlhOJ/AyXMumDT3W3xGaAn9WYZsiZh
         ioKW7r9+3hcaS3cRvT9rG8ZkUYrn+bMlecLgFpwYnAiPBGdwOR2xAkClGnY0ljA/j11k
         T5D7JTm1SdVGH575iDXnpEeSDCT4mcd+ZcZ1awWtZhKoPzSIyJWBqZmMdTDsWbVGT5Ag
         aEbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=svWi2YgcAtSQYUa53Rds06rliik7YEQ9ephFUUc4X2g=;
        fh=OiX+I30e1v0fVywdX1THt0emxZZLd6J82c04Pkqp0Mc=;
        b=L7I5JPqAVuCWoRNdVrwsvETpjvSPiP1OaHVJWLk0sAqz2Qq2T0XWZzm/iwKzty0WsV
         bvZC0HO53hS/LhOyFa37vzSYn0yB8xdz41sUqNdCfnvyOYvxzBG4tHdKXr8zG/QwiRqV
         ScYilzlbJ7AxXpNW4znfAhmXao3YDzoCfzIiAHq592nP40c/Aa1rD5b+Xy7S3n/+Um+c
         9VyFhqQcbbZMHdNDD7tGM+1FVJoDsr8QrV/wE1qTysUaXhbHU+rUoJZR+61mLqtc69yO
         8h/BzTuhI5Fqh/YMmYhMT0BV3sOZQ+zDm2lDphBskxDWL2BnaRCCjQSLEbqAvvM17u6J
         RnIA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797726171; x=1798330971; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=svWi2YgcAtSQYUa53Rds06rliik7YEQ9ephFUUc4X2g=;
        b=rPXghGwJf5u2QgjxxqDMPorrKFP4k6RWgrpfFtOGTy9P9BJv65MG8srHPrhr3tcti+
         B4GkT3q4hmwjv6F3XeTxqJtVV3O5NzyT/TB4A3tRCvgpnSvnTJfA2H4qfVX75PowbpdG
         +ERbqCfRHRmjN0Kk3iDVThOi/tPt6rHFNyaQwrbclAgY9jUtGHx9h+8CCfHuYUmGFwL4
         8vvBuzxupHSCJZg7JEX5FGAo+QsvVOmyTEgGnHrjw91rXvYwrqg9Ie76/rrrX9LcySZ7
         GqClgdap+ME9++wXc5kf6ikuvHC3y+zzRmQVOWlHvNh124mHAPs7hWQrCXHd3+UQ7R3w
         d9Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797726171; x=1798330971;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=svWi2YgcAtSQYUa53Rds06rliik7YEQ9ephFUUc4X2g=;
        b=2OR8wrdwNgHiGgPs6O0589Jjd29eQK0C+ZVrmDiZM7E43AD9k6f8+9Nmf0loFwSbEa
         U5JbLn5vwJN9kJ4fDSbcb33aZwN5vZn5oj3TYBH8HHp2x9wy1V4FMU4fBMyp4enirFqE
         +wsYTX31NTwydr0lqEO3g2X1tNqdDkYv7lg7/v9pPjDsgmzACosKUuH67unMmO0L6X1v
         xOQSRCubB81Aoorpq19vAP9nia9KvGxeTolHR/pao0vnPc/7qjmCSv2ElVixYy88zpfN
         eMxfjlhrVotwzqV+qEUumWQ1H+CsD8Ik+LoXwGEr7tMfvN5FvDDzj7lIKYSBbGKJ9ttG
         bsOw==
X-Gm-Message-State: AB4q+uH9tUhd729e8upBvvdhvuvswKPkh4lxm89W7qQT9Y4vZsR6AMZH
	wAnSy8my9MT/8005PmS6gHBk2MdpLisMT+9dhgnFP9MWYb8q+rxdvS1Vq5hbRz5ftwWBd7PxSEY
	cBA9D/L21IY5d8T241smIKEyVAhkrdAM=
X-Gm-Gg: AZFdTZcC2lvErsmyDNLs39O9RRdzuHgK4L9NBGZIP2zltPT8G/p9A85z9L70aL/4svz
	dIhgDTdeJK3L9gKtSiQf7QROwMs+JZLD35pa9RynBKBjc+0u7OgpVy2b9nFutQnx0Uf3zQygAbH
	JT53KxKP+H3E9p18g8eRxWaLbrq0L/5RWhYc410WMNpZlEET3I6O68GqQ/UDiXa2Zp/M88BI3d/
	MEbKJy0OCaOjgkEbJrM/hRBY8jHQ4qk8U2nie17YWhqjlQdalT3PFNgcbcjSfqb3gDhJD/WEes0
	vsLI9QZgGtfDhuyzu+nPshfLZA69ny1kACFDKphjJCDzbSWsJG1JLNKhGLEEnh/7jB1WuCU8TD2
	BQNXzS4NGjAhIT/e7K28eHXQ1hIwUpGfR0sqWSnRkBx3T/M8CcGtPKIHK
X-Received: by 2002:a05:6214:3bc3:b0:921:1632:1f8f with SMTP id
 6a1803df08f44-92471d7d8afmr55842736d6.51.1797726171062; Sat, 19 Dec 2026
 16:22:51 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 19 Dec 2026 19:22:50 -0500
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: yaozhonguwl@gmail.com
In-Reply-To: <sashiko-outbox-274462@kernel.org>
References: <20261217041427.926-1-yaozhonguwl@gmail.com> <20261217041427.926-4-yaozhonguwl@gmail.com>
 <sashiko-outbox-274462@kernel.org>
Date: Sat, 19 Dec 2026 19:22:50 -0500
X-Gm-Features: Aa3M54o1ckAMM4IAKRSf0UqRxZYIfkEYYyAxi7GS8n2jQx01jh9YuYFaAEwEfbs
Message-ID: <CAMMoWhd7styOyN4_tMQSZ-gBK7SgDMdNauAwyUZYUgwMJFCq_Q@mail.gmail.com>
Subject: Re: [PATCH v7 3/3] arm64: dts: rockchip: fix power-off on Firefly-RK3399
To: mfd@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	lee@kernel.org, heiko@sntech.de, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for pointing this out. Please hold off on applying 3/3 while
I check the GPIO assignments.

In the v3 discussion I kept GPIO1_B5 with the backlight because I
didn't have a schematic showing that the assignment was wrong.
I've now checked the Firefly-RK3399 rev. 1.0 schematic [1].

Sheet 14 labels GPIO1_B5 as PWR_HOLD. It feeds PWR_EN through R78
and D3 on sheet 15, and PWR_EN goes to the RK808 VDC input on
sheet 17. BL_EN is GPIO1_A1. GPIO1_D0 is CPU_DET and goes to the
MCU on sheet 16.

In earlier tests with pwm-backlight unbound, B5 was an input
reading low. That doesn't cover firmware leaving it driven high.
The v7 power-off test didn't record B5 at shutdown either.

I'm considering moving the backlight enable to GPIO1_A1 and
listing GPIO1_D0 followed by GPIO1_B5 in power-hold-gpios, in the
order used by the BSP. This would give B5 a single owner. I still
need to check the board revision and test the change on hardware.

[1] https://github.com/armbian/armbian.github.io/blob/main/board-schematics=
/firefly-rk3399.pdf

Thanks,
Yaozhong



On Thu, 17 Dec 2026 04:24:55 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] arm64: dts: rockchip: rk3399-firefly omits GPIO1_B5 from
>   power-hold-gpios
> --
>
> commit d6369a92e4eed0341f070f78c36258f8f01cfe21
> Author: Yaozhong Li <yaozhonguwl@gmail.com>
>
> arm64: dts: rockchip: fix power-off on Firefly-RK3399
>
> This commit adds power-hold-gpios (GPIO1_D0) and power-hold-delay-ms to
> the RK808 PMIC node in the Firefly-RK3399 devicetree so the hold pin is
> released before shutdown.
>
> > diff --git a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts b/arch/arm=
64/boot/dts/rockchip/rk3399-firefly.dts
> > index 3d22ae64b234f..4de9adad9c784 100644
> > --- a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
> > +++ b/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
> > @@ -343,6 +343,8 @@ rk808: pmic@1b {
> >  		pinctrl-names =3D "default";
> >  		pinctrl-0 =3D <&pmic_int_l>;
> >  		system-power-controller;
> > +		power-hold-gpios =3D <&gpio1 RK_PD0 GPIO_ACTIVE_HIGH>;
> > +		power-hold-delay-ms =3D <200>;
> >  		wakeup-source;
> >
> >  		vcc1-supply =3D <&vcc_sys>;
>
> [Severity: Medium]
> Can omitting GPIO1_B5 from power-hold-gpios still leave poweroff broken
> when pwm-backlight is not bound?
>
> In arm64 defconfig, CONFIG_MFD_RK8XX_I2C is built-in while
> CONFIG_BACKLIGHT_PWM is a module.  When pwm-backlight is not loaded,
> nothing deasserts GPIO1_B5 and rk808_power_off_prepare() only releases
> GPIOs in power-hold-gpios.
>
> If firmware or the bootloader leaves GPIO1_B5 high, poweroff will still
> reboot the board instead of keeping it off.
>
> Sharing GPIO1_B5 between power-hold-gpios and backlight enable-gpios
> would defer or fail rk808 probing (CONFIG_GPIO_SHARED_PROXY is modular)
> and conflict with backlight toggling, so checking the schematic to see
> if GPIO1_B5 belongs in power-hold-gpios instead may be needed.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217041427.92=
6-1-yaozhonguwl@gmail.com?part=3D3
