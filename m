Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797713623;
	b=rJz2zDHzjO4EtTWb36HqWNjLKJ6RomuSj2dqf39h4qoSCgTUxjZLNxjUNp8l38zr9+Wg
	 D/HruuKCN2ZTExfqtBZtZHjPJskG8hUwdtW4c/t7m5YNfzvfJoNLZ27lPo5FVbFt0SY8o
	 I0/QjNJHnj60tQdSY9hMgjEoS083ARULTRfApGxFlbzWy+TkgfZ9fJFQToOWI/tW2sj1V
	 J5PXGOKfzuIzTE0lNl3bPJvnpGNULyoXelchF127NX68ue+I6iAnAirEp719asMUKttbE
	 zAhYHqmHg7V2NhWyCi6sfYt14KHCQT1SBWEUDVJ07j1sSZ8p/vQaGnn3TtGB/6ubU0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=0sR8mcKS7ngn2JTwO/Z0M1+LBbOz3HNQYY/X+QfOOHw=;
	b=qRh9mSFz4Zba3t0WuBBAQeBAZD3dd2we0ieCiqAbASMaEW+bYMcYHqED4IprwX7H9XgE
	 fc4BB07aX5GXl+nInWok2K3R8cadBVvuEzQOrukzqrSabe7IXpmF3GJkRUxfAu7vUd4MX
	 /K8ZhiEOsJvfbRfgPv3W/TQLdDh6aPewj/ujX402w07MgypyBVpU6vrv7Octw7OLHNNuo
	 kNPp3l8mihXQT/hmqx6SwQyPNKmO+ch0I7/aK8ux+YSQZlGuHVTfmy1JeJrgaw7LtQlbi
	 OGaGDuS1XqijWU9hcIYpCGOSkvXiTwuP1Wo9k5z+GlLlrsm8ccDdxQwoY5UflOgDSiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aqtz2JM5;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 295F7606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 20:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 295F7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aqtz2JM5
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ed3146c1c5so1109397f8f.0
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 12:53:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797713622; x=1798318422; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0sR8mcKS7ngn2JTwO/Z0M1+LBbOz3HNQYY/X+QfOOHw=;
        b=aqtz2JM5N39mBws/JbiNcTn7dXWX3UMyYwl+IA9+1Id53NvH7enAAtbYeTRZo+kBqU
         UtyPGkcshAVyfH8B9Fb5ntduvnji3vegEFOX7KgrRRP/LjLz7qF5BQB4EB8zcTAtOde3
         Os/1PLNOkxmSdmrvvwSPtlvNSrNyt6YyYcy2QfCjVV7MU2pIrUYCj566EbnSnRBgcBuI
         OoS2PrRlEu0xvTVk3RYYH4NIwBG7PdwSi/O0A3gwhRasZRuzddxJo16HVevFJQk/e5Dn
         SRxsfDe0NLbSxkS2X1kyv4nis2qZDPoVk5n99+yG3D3rpkmfKFqpcrIWA8hXa0V+rPrO
         EEhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797713622; x=1798318422;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0sR8mcKS7ngn2JTwO/Z0M1+LBbOz3HNQYY/X+QfOOHw=;
        b=s0n0Isw8pkCe5GWda0AY9lBlq7jZMfhGBWDEgbUrGqJDnRxXVc4dIuvldS9YgymDP3
         eHCklTqccclzyHPA1MBl4/1Qg6uCiFGD6qu2vRfpjXnlouvbOvqioyAKdqh1a9ghK0BZ
         FqOxP24bQ28VHp1chaGfXmDhaU0JJYrYG6l8OG2BFevQCkNzDj2phvKZd6qKiH/ogmY+
         k6U1NySC84GCdifwIxk3eyrXwqPaKaQqUoD6UCrTFsXEGHUnlvGdM/tyJWX7o2babhZz
         GD7MR07leIFO35W2HrVtNjE0ezAwpzKYIIbPo/gI9Qh2Iq128t7qk6/6EvzkpWPRAB1R
         /G5g==
X-Gm-Message-State: AB4q+uG6/2eZByGtRy7axMkLEyXdNb0/cxvOiQ7av1lGW+iYE45BNa63
	v/5sbQ1r1NWPbiZKYltGv9RW2Qbr5XMSoeaqLQj3BbfsyVt+0mjPSxt7
X-Gm-Gg: AZFdTZfDmrGTwujnyvxAVafnJ3B6l+P9no0AoXe4wz76gr2isNovfLAE5cJe4BrDYEg
	iqn4m+2wbrja9ZGSoYtTC1FaPB3zA+GIS+za2VuVd2OzZNvOH/kgz1rFf96g7+eGq3pdCVeHMTt
	8YZPbudk2jECG2D8mq5nU1ONFAoxkvs+PgUOuMq72RX9l5PZshYx2k4FNcECyUWIkb9z/aVRn4O
	RMGlSGQMggumeHCs9RESlJFYgBelCjFOh/On6hO7KFEtxLKYdVC5d1uMM9SVBYItsc7VlW8w1yD
	7ibqpJHG5vEgFuohlcAYmhxO2SW59gFYm+B9BLiKDNezsbSTn2zRh5b+EB5+rr12iTJ6aGvap35
	r4kToWV7PnHwqZ99hFJfR56ojeqpoKHhBQKgGct0SC0racHXDtFgYa1pnUNO/71aI5crZcIczXq
	gmmpX/SMyaV7H8FfbDvFSzkFeZqPGw0KR/c5v6201c+RKiKNbaCzMik6SwXdEYTHegLUqU+oLaN
	2J0VC+lGmOuHi7uG2bIz0/6zpQusrWMoQ72t9R8MJYNyc5q3aTtq03ltRsoRKf3i2j+Vs3OMGNd
	3xEYUJL36zAym+0Qpm4VNaDkqpzbXNWRDp652a1cc88CKP2TNDBQTqoOq9pqLYEO69coReeycgo
	OM7m2T1Lh0u6o7MvB0YKWSx12TNH8Cfc=
X-Received: by 2002:a05:6000:2484:b0:4ef:21d8:f250 with SMTP id ffacd0b85a97d-4ef21d8f456mr3550904f8f.2.1797713621609;
        Sat, 19 Dec 2026 12:53:41 -0800 (PST)
Received: from giga-mm.lan (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm2890769f8f.44.2026.12.19.12.53.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:53:41 -0800 (PST)
Message-ID: <cbd48874d0c5d006fc29925174053f63fbfefbab.camel@gmail.com>
Subject: Re: [PATCH 5/6] arm64: dts: allwinner: a133: helperboard: Enable
 audio
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev,
 robh@kernel.org, 	conor+dt@kernel.org
Date: Sat, 19 Dec 2026 21:53:39 +0100
In-Reply-To: <sashiko-outbox-279823@kernel.org>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
	 <20261219203215.343285-6-alexander.sverdlin@gmail.com>
	 <sashiko-outbox-279823@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

On Sat, 2026-12-19 at 20:41 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] arm64: dts: allwinner: missing pin-switches in helperboard
> =C2=A0 sound node
> --
>=20
> commit 349ecac82c0cbeb7d945b40ae4bdb8c38b475409
> Author: Alexander Sverdlin <alex@sverdlin.org>
>=20
> arm64: dts: allwinner: a133: helperboard: Enable audio
>=20
> This commit enables the A100 audio codec and sound card on the Baijie
> HelperBoard A133, wiring up the codec supplies, external speaker amplifie=
r,
> and audio routing.
>=20
> > diff --git a/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard.dts =
b/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard.dts
> > index 694c0cacf9064..d93dcb408f4ca 100644
> > --- a/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard.dts
> > +++ b/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard.dts
>=20
> [ ... ]
>=20
> > @@ -127,6 +138,26 @@ &rgmii0_pins {
> > =C2=A0=09drive-strength =3D <30>;
> > =C2=A0};
> > =C2=A0
> > +&sound {
> > +=09simple-audio-card,name =3D "HelperBoard A133";
> > +=09simple-audio-card,aux-devs =3D <&speaker_amp>;
> > +=09simple-audio-card,widgets =3D "Headphone", "Headphone Jack",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "Microphone", "Headset Microphone",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "Microphone", "Internal Microphone",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "Speaker", "Internal Speaker";
> > +=09simple-audio-card,routing =3D "Headphone Jack", "HPOUTL",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "Headphone Jack", "HPOUTR",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "Speaker Amp INL", "LINEOUT",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "Speaker Amp INR", "LINEOUT",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "Internal Speaker", "Speaker Amp OUTL",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "Internal Speaker", "Speaker Amp OUTR",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "Internal Microphone", "MBIAS",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "MIC1", "Internal Microphone",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "Headset Microphone", "HBIAS",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "MIC2", "Headset Microphone";
> > +=09status =3D "okay";
> > +};
>=20
> [Severity: Medium]
> Should this node declare simple-audio-card,pin-switches so userspace can
> independently disable or power down the headphone and speaker paths?
>=20
> In sun50i-a100-codec.c, Headphone Amp and Line Out Amp are unconditional
> DAPM output drivers with no codec-level DAPM switches, and
> simple-audio-amplifier controls the PB7 enable GPIO solely through DAPM
> power state.
>=20
> Without simple-audio-card,pin-switches, every playback stream powers on
> both outputs at once and plays simultaneously through headphones and the
> internal speaker, with no ALSA control to mute or power down either path
> independently.
>=20
> Capture likewise enables both MBIAS and HBIAS with no switch to gate an
> unused microphone.=C2=A0 Listing "Headphone Jack" and "Internal Speaker" =
(and
> the microphone widgets) in simple-audio-card,pin-switches would let
> userspace select and power-gate each path.

That's interesting! I'll look into implementing them!

--=20
Alexander Sverdlin.
