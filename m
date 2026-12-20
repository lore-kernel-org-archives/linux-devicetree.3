Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797726183;
	b=f/ABO3Red/vJavU8eo6PPhcCj4A7FFQG7lWM1Y1/n0zm34M491/qywYPar/P4F0Nzx3T
	 EBf5itlUtqC2DNRDhL1uws7i0yMaYEsrJvqTIYsErL6er2Z3IwBtFt+ZJIWQfSoKMEB++
	 MlcmZo4rnzi1BTTrDMlW96AQe15fl4t1C9UzcPvy/akbzYREoFdSINm4NhDuzKOSgwaja
	 Q2JMCvAw4L5yvmkAqX1A3iee+jH5ac+3w7FF0mDdB4eqwn/Cbf5WHEKJs0b9aMQzMXQV7
	 Rk6oHdWFLZBpgH97FFZr5wv/z9mINn8rpqXv7tk0Luz+Wpqizx7bBUviWAGR8ckDCwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797726183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wggzjfAtSQ/+uFesb56ornWGEiaIh297nAKeyX1Po98=;
	b=046untSoOqqBMRBYxYJzXgSy3wX1krdR+d+0pV5jD78jYry3b1geENTxj36YytYqZjO3
	 4BTrybL5+9vgooDgNT/bwAGh97iiiqMLxgFLEAu0OU0fp4pJQy9g1SAPhrTW/zNz3vT9M
	 hQi1RnJ1h3nqB8KTYfd3HTCZ2LiEn+6kUjeS0ZwaYnoGENWkKAZ5lVFeMMKH+6uDYhqsT
	 0ELMA8QOcM3ElegM0XzKz3YPQ1YNDMLsMD5Pn+hu9qIZptLkVQLGJI9V3utx7xvJeI/jc
	 9w8EjBVYfq8m/0o6Iqu+M77YD/qjm9qWaj6sdsFTcxfPnV2kdrgg4bItx0jJySWBtgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BknmVilg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36F3F606A332
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 00:23:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36F3F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BknmVilg
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-91e7af9a67fso19134376d6.2
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 16:23:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797726182; cv=none;
        d=google.com; s=arc-20260327;
        b=ZyPmXjkZeILE5kBY4+yRi25aLAu6msxzT9EYj5/Bu6EpMthMqDHFB9IxJ6oNSV6pcD
         hqu1IQxnnIoFTRDu4HZt0VK1t1pVkObG0lsYFvZTbE3Tk0pOO+U4bkvSbXQpwGbx/4Wn
         iS4NKVLQcHLM/vivjyJA3GTQGmDWIeQ+LfKND2383ZLyd8H52gfIi+OKARiQSM80o/dm
         AXixJ76vu40frJhpP0MRyxqmeue+rqqaxm7sDq022wvdZ1ugXB2d/JdYGBPtjSXkg+4q
         ePXeJ/pVAREXn3Xlfg4vBCe8B//w87ZPjUADkpld5eM1iEh6kmjzqfczbfIopJLmWdGi
         99eA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=wggzjfAtSQ/+uFesb56ornWGEiaIh297nAKeyX1Po98=;
        fh=qGP1JtmzjyiX6mQo9KcMzxxCGoRVKt3Q97CX9abvrtI=;
        b=huTiF2WmT2IOkleLpuei1bNWLLLkrtpTaC97Ll/Npr47iwhgCOApcxN2Gdeywj1oGE
         3ENp46p01DVRos4gfmHH2L7h3AjEMOWmQo2RzJOTdRd6qoK3YwVmAlnVxqtVafhEZYmg
         P6pzE7dPdcms8/7g9gNCAtoxvaV89YFhPAZPzn3QgzuUhcR/EdVBbqrzCXh/XO6s3wH0
         mrslgWsvpC7tUzRUGm9JOobKHF5knXNY1YFurbAuiOdJXxdUQAE2dR1gUeR8p0Cqpv1i
         98iquAPnYtKycaQiKtyJ6B3LIPS7tzJ/faPOQzcZIJoXk5BHY8PLUa5wx6aZkczH3ruR
         bXJA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797726182; x=1798330982; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wggzjfAtSQ/+uFesb56ornWGEiaIh297nAKeyX1Po98=;
        b=BknmVilg/z39XphSZNc1431667CP1G9oKi4u3vmcz+GhV9fz41BJb3qeZUX1OxmJbr
         HRO87+nJwViq6INPzrcJjRb0g1Jq3t8rTov/SAQeVEedlpYnFIMn7Jno5EcuNyo+GO6/
         L4N/C8cjXmc46ppQdcWRUVrYAYaplua/d6BCdkfZw7XG2l2aRoHsUMfUhndq9QS8rKN/
         9zgARxaQGFEDbO6Khg2qwapPDPwVQA5qj6ySI392Jq4xC/CGn4ZdFUH66rZXImazT233
         0J1IpYhGt7dOkitfLw3pKywF1wI+qIXwCRmMTa2y/uJ8pRedQRtzeXHwBLnwFDyGfe/c
         y7QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797726182; x=1798330982;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wggzjfAtSQ/+uFesb56ornWGEiaIh297nAKeyX1Po98=;
        b=qkwNumrnnWsFP+E97Thjd2677KBpc9VLct0/s/pbqS5Q+krbIzuvONrVlOmU8UqDUp
         e2/kHRGz+IK539vs1iXU38PuafIa7du4gYBMyJp9F+K9IVcrlRsDg8ih+RA60EyZ9Dsy
         xgXYaGj+S57lshivHzolpdvyOQP+x06NTNoHZEA9FIcgeM1m2HdsO96Vl0iTNxIVigq6
         Jtd3Qj3PCShrNkMsRqiQNYIT4wjRnMq1ToI+9urXniw0qADvPBMsHPyMF+ORl8+w+dCI
         0sQQR98RWYQShMQ9sbJVvAIe0Ar6e1T+GE9MB/EXY9U1g3Fsqr76NbqO/TUMqgz7/wnD
         2S+Q==
X-Forwarded-Encrypted: i=1; AL+hErH+mAAu5n7BuGHhOUyVpoXuHTx71oTJ8qxymMZmIqo3dbR+IicsjSK5GBOm25s7M5mKvl8Ekh3cQb5q@vger.kernel.org
X-Gm-Message-State: AB4q+uHNE7ddd+DadJ4CemmmY5yzUDfNiV0NLXIWQCLY3GAKYW+BrKBg
	tmv3B5VoZo5I0eJ/Lqxe0yrUwJuA1aA4jnXKBwmcdptSblIto90N5ORdU70zyIRvWUubeK/d1Wb
	ghsjZ+TX+GIONs/FBdDjy+ulbpxmY4bg=
X-Gm-Gg: AZFdTZddzpl28KiMok1hixbqEmvFrdYzRVzG4RI5FiOgZuReEen2bx8vqK0h+fqYwla
	sXAS9ETLQiVy9KrR66B+hdEpBXOtKAKj1ClZ/DwjYoVfDLpAJOumnza1Si2pbKjnd6wX5PNLvB3
	JLusnSg4o3MNr51pSFQljRYThL4tY20iP4+msuybGCZCq9z4uPk3G8/+V+Et7BXZ+B0orDHNGu/
	TiCs5PnYjSvSVeKxEvihhRKWyWZM3ebJ9mRuUALr1NKMy8ItPX5HoZUqVoU1qcZHJFERvyZfjXf
	/g3XeFsjAZrlwnoYgSO61pMQ0zSbBWtkCvHubY/HBfmNOmc8Gv/N7+CY8Vv5OfZCs5SIg9cuwjQ
	IJCe85X91HMW88qvInGXeiD96PGgu6m2u2C2e8yY2X16ZAuh6MTKUZ+f/jUgM6ULD0XfCLLN3+k
	8KxA==
X-Received: by 2002:ad4:5ae8:0:b0:924:7a40:6367 with SMTP id
 6a1803df08f44-9247a4063a1mr36794686d6.34.1797726181847; Sat, 19 Dec 2026
 16:23:01 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 19 Dec 2026 19:23:01 -0500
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
In-Reply-To: <6900453.LvFx2qVVIh@diego>
References: <20261106061835.1316-1-yaozhonguwl@gmail.com> <6900453.LvFx2qVVIh@diego>
Date: Sat, 19 Dec 2026 19:23:01 -0500
X-Gm-Features: Aa3M54q6ZPw5gQP7oMQMF15as1zuf0xz8Nvo-baRqMYW3NEv6PPlAfHwVvGhCGA
Message-ID: <CAMMoWhc1o+Y0hAZn9-6K76ZHyaFiK3SuH2CT6OTHZH7foL0Kfg@mail.gmail.com>
Subject: Re: [PATCH v3] arm64: dts: rockchip: enable SD UHS-I on Firefly-RK3399
To: heiko@sntech.de
Cc: robh@kernel.org, shawn.lin@rock-chips.com, jonas@kwiboo.se, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Heiko,

Thanks for catching this. I misread the schematic. GPIO4_D6 goes to
AT18_RST, so the GPIO-controlled supply in v3 is wrong.

Sheet 20 shows U20 taking VCC3V3_SYS and supplying the socket with
an always-on 3.0 V rail, VCC3V0_SD. I'm testing a fixed 3.0 V
regulator with VCC3V3_SYS as its input so that the MMC core sees
the socket voltage. The Wi-Fi module's VBAT uses VCC3V3_SYS.

With a test DTB based on the installed Armbian tree the voltage
warning went away. Sustained reads stalled with both the installed
and test DTBs on the same card. I'll check with another card and
keep SDR104 separate from the supply changes.

Thanks,
Yaozhong



On Fri, 06 Nov 2026 09:09:30 +0100, Heiko St=C3=BCbner <heiko@sntech.de> wr=
ote:
> Hi,
>
> Am Freitag, 6. November 2026, 07:18:35 Mitteleurop=C3=A4ische Normalzeit =
schrieb Yaozhong Li:
> [...]
> > - Describe the slot's own supply, vcc_sd, and use it as the sdmmc
> >   vmmc-supply (Heiko). It is fed from vcc3v3_sys, and GPIO4_D6 controls
> >   the slot power switch: holding the pin low leaves the card unpowered.
> >   This is the same arrangement as vcc3v0_sd on the ROC-PC. The existing=
,
> >   unreferenced lcd_panel_reset pinctrl entry also names GPIO4_D6; the
> >   vendor tree uses the pin only for vcc_sd.
>
> I you're reading the schematics, this is wrong.
>
> In the schematics file Shawn linked to earlier (and also the one I have),
> GPIO4_D6 is connected to the reset-pin of an AT18.
>
> While the vcc3v0_sd is an always on regulator coming from vcc3v3_sys.
> As stated in v2, see page 20 of your schematics.
>
> So you essentially just set vmmc-supply to vcc3v3_sys. As I said that is
> merely descriptive.
>
>
> Heiko
>
> > - Link to v2: https://lore.kernel.org/all/20261105102556.1365-1-yaozhon=
guwl@gmail.com/
> >
> > Changes in v2:
> > - Point the sdio0 vmmc-supply at vcc3v3_sys, the WiFi module's VBAT inp=
ut,
> >   instead of dropping it (Heiko)
> > - Rewrite the commit message (Heiko)
> > - Link to v1: https://lore.kernel.org/all/20260922055011.14972-1-yaozho=
nguwl@gmail.com/
> >
> > On the boot-time issue described in v2: with the vmmc-supply in place
> > the sdmmc controller now probes after the GRF io-domain here, and a car=
d
> > present at boot came up in SDR104 in 5 of 5 warm boots, against 0 of 8
> > before. That is a change in probe order rather than a fix for the
> > ordering problem itself.
> >
> >  .../boot/dts/rockchip/rk3399-firefly.dts      | 24 ++++++++++++++++++-
> >  1 file changed, 23 insertions(+), 1 deletion(-)
> >
> > diff --git a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts b/arch/arm=
64/boot/dts/rockchip/rk3399-firefly.dts
> > index 0568dfa..03858a4 100644
> > --- a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
> > +++ b/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
> > @@ -233,6 +233,19 @@ vcc5v0_typec: regulator-vcc5v0-typec {
> >  		vin-supply =3D <&vcc_sys>;
> >  	};
> >
> > +	vcc_sd: regulator-vcc-sd {
> > +		compatible =3D "regulator-fixed";
> > +		enable-active-high;
> > +		gpio =3D <&gpio4 RK_PD6 GPIO_ACTIVE_HIGH>;
> > +		pinctrl-names =3D "default";
> > +		pinctrl-0 =3D <&vcc_sd_en>;
> > +		regulator-name =3D "vcc_sd";
> > +		regulator-boot-on;
> > +		regulator-min-microvolt =3D <3300000>;
> > +		regulator-max-microvolt =3D <3300000>;
> > +		vin-supply =3D <&vcc3v3_sys>;
> > +	};
> > +
> >  	vcc_sys: regulator-vcc-sys {
> >  		compatible =3D "regulator-fixed";
> >  		regulator-name =3D "vcc_sys";
> > @@ -731,6 +744,12 @@ wifi_enable_h: wifi-enable-h {
> >  		};
> >  	};
> >
> > +	sdmmc {
> > +		vcc_sd_en: vcc-sd-en {
> > +			rockchip,pins =3D <4 RK_PD6 RK_FUNC_GPIO &pcfg_pull_none>;
> > +		};
> > +	};
> > +
> >  	usb-typec {
> >  		vcc5v0_typec_en: vcc5v0_typec_en {
> >  			rockchip,pins =3D <1 RK_PA3 RK_FUNC_GPIO &pcfg_pull_up>;
> > @@ -777,7 +796,7 @@ &sdio0 {
> >
> >  	/* Power supply */
> >  	vqmmc-supply =3D <&vcc1v8_s3>;	/* IO line */
> > -	vmmc-supply =3D <&vcc_sdio>;	/* card's power */
> > +	vmmc-supply =3D <&vcc3v3_sys>;	/* card's power */
> >
> >  	#address-cells =3D <1>;
> >  	#size-cells =3D <0>;
> > @@ -804,6 +823,9 @@ &sdmmc {
> >  	max-frequency =3D <150000000>;
> >  	pinctrl-names =3D "default";
> >  	pinctrl-0 =3D <&sdmmc_clk &sdmmc_cmd &sdmmc_bus4>;
> > +	sd-uhs-sdr104;
> > +	vmmc-supply =3D <&vcc_sd>;
> > +	vqmmc-supply =3D <&vcc_sdio>;
> >  	status =3D "okay";
> >  };
> >
> >
> > base-commit: 940de590b839f71d6dc846160534bf202401b8b7
> >
