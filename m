Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798395407;
	b=YWyTj5pryPj+Ftc9W97IReF24mWxDG4mBad2wTB/qRFOkEwobJcs7OE45tdVQ9PfdKzK
	 jIiI9AE9c4O47bce9EqFdiuDSJ5TLGDHOwHUIcv/5t0cUWx880WTWX2U8OBcq1PmCpDTx
	 E05NVOvdmCxqDE/BGUk0QT59VjfH4TJ/HfA5IDf8kovle8ML0LK36qFaq0IOqflFQWXwz
	 PHhGhNGQ6ksbV+0b86hwSideUAkomTEV7Lxsng7KociFbgftzPTtTJop0QAfemPFdg36V
	 GrJfQQ5NBF4i2mpbEYmFbWHEoaOn3umeLHd6GNKlon9x2VwAPW2lVT3Oozeb7Q5Ew+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=4BYVBxdo2Yk0Zjg15f5Q9ClXflBt2RiiKjv3G/j0HCQ=;
	b=MVn2uM1yeeGmfHqhBYqyth+9HNy8cwC2uz1YHzZMUKF/htuUrFKJI9w5kXHo3eYAxKIG
	 IjRMQpp5HIyP4oDZnx9lx+sKLlyh7AJeN21F7ipdiD7mjXkxQPmYUfNqzacxOmmEvZEyW
	 dHRVprQ2UvGcUvYl++ZjPsb2ZBUZgTX4Dn55NCK3Du/Qw5dGxsFmyYYCSf3BIIU07b4sb
	 ZYKlRC1JM4RHBS0xR2xdsoXwfynHQ5WQeOwM9nqAF0SEAJjWxd0LAigLibXtDRNOPUghj
	 wQhbOD9A94ovcvmvg/Hbli42O+Dra+RRYk5mZW2VtB0xKajRrTrklLiP+iybnG9UIlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yl5gXndT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6AC3606A31A
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 18:16:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6AC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yl5gXndT
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso2543584f8f.3
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 10:16:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798395405; cv=none;
        d=google.com; s=arc-20260327;
        b=LM2+DlPMD7P7LKM3VDo1Uj24PB99DEmiMDV4M+hGbjGsherHQVt8eBhPglEMsBAuw+
         Bg0R6zDTKuaLl+8lOcvp9HogGGPLRlWxYutD+8SPzaAUuJdHme2sNcpmfQPFlfVvzue5
         jTa+r7WZ1wP4JtEHTgBKJKnP72BYmtsY+W+Rybn82gd8SPpwMWE+1dGdKrSbdNuGreTb
         ib0AJh05hMWdm5VOPe10dKDZp8jqKFcr0F4LBTDCWHJYUYITHsX+XWpnMFiAwIP4ycTX
         zBOQ0aTpatnZlJR/NME43As6k+9Kp+bcGXZekF6OFGe/IEvHhTvmylOEh2xb7W7o4I7n
         8fpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4BYVBxdo2Yk0Zjg15f5Q9ClXflBt2RiiKjv3G/j0HCQ=;
        fh=RU8nSI2EijC2y8B6rypEW77WbkjZMPjN4LQs4UIPXKo=;
        b=EwbtIOjJOIOnSaO1V09os9c3odxyTljNAu+lW4IW25p1sp1lmt5Kjvw05qwX8zjAY2
         lmfuLyR07SFzUrxg7EiEwyizyoluyKTHLZH2E7N/qWKzSF3jIE9yehZ02kPMobLFXY2d
         oaG8aDQye8lHREoxpSLMEJl+j4tGyOnUQQm0VkqMNFVG1JfBZVxzcFqddLnr4NOFTJxA
         L0NVws2RfczZ19oW5sIzlySqZ1puDIVNoHWU05PTA+q1LffVregFHxDRUWTjNNfVq6+S
         RR3WBLw+1+LmVYD6+gzgPKuGIXYrCdDE3OZUELf5ijvtoClqvoHGyypkyAKoo2El+sNt
         iMgA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798395405; x=1799000205; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4BYVBxdo2Yk0Zjg15f5Q9ClXflBt2RiiKjv3G/j0HCQ=;
        b=Yl5gXndTdVf36b6eTeV3fGezJRiMX0WGykQ6wFD66sXOSQ1D7ziMnDX5SUwyJD7TTD
         XOjhFxYtZ1rMVpYB1qa8pKPmoTfb18/GnUUau6GnHHzCrAi0ZnfLoQX6GG8dtOQql0z8
         ikqW7XxBs/Q1aYIKib+J21Dx3rPLeHCzwt/zzV+EjxROUbWXtEwpfSLjJ4YgTxiwfrt2
         nbLy/1z8G+Su/GgNrQbRBw0DuTCS/PmQvw1sH8lefQnVH9CNS4Z4kEvSMZeYO5xJgtrU
         7+2T3cbc04mJ6RZXuEnLLWX7aCoYJqX8NsdLXncpnpohMCe4rxvmmich0rq2v/JcLzSI
         6EBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798395405; x=1799000205;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4BYVBxdo2Yk0Zjg15f5Q9ClXflBt2RiiKjv3G/j0HCQ=;
        b=0ligPmdo8bYeqs4EBdC/GyXMN1AdEvDBaPJtHrYIS1rHmg0mg7F2Hbw3m7bbpARQMe
         rjRicxT88x/geQsF/TA5HD9lnnM17gi9Hzq38kNgWckZZsWWIbhQGLKPZk6ZWEMBnhxN
         F4ZrwGJIukyqrKTsM2a6XTu6GkZwEWc9zwgdUkG1nxj2emlMxT4Jo1LCDoF5GNzbRA2C
         k8vhbGxFpWBesI6zHU/8bcmMAA3jbWlMRjMUxjJpl4DVMndbur96ppgj95TcFzAZpEyM
         UL9iPvPjLEzz/8fQ7InhxtpW4FRyQxqHBg2pO7DBmJESNiiEJCltzAPshY2DZsQlGW0T
         CajA==
X-Gm-Message-State: AB4q+uFYHhmt+GWgcu6YR2Y2UtUDxAtYQEwT65kITccj3bSEKIZixP9J
	tEJYoPQIYb5+lpYxyvbVfVD70uhXdqGhWATxr5rytuOxpMlxNhqezHYT9LLVxluqa7uySS9PJyd
	HBsOW3K7C7s4ZsYAAOXSBcmJ9XbGdAgA=
X-Gm-Gg: AZFdTZfrOynEG3LDq7lv1gyYdYodevnnx3oPZsrjVLApxBP4ZIIDswJA0IKa3QvPOXS
	QZ8oyLkp/mNycUSm7FgguNuMosSa3s7EDRj2e5R8UueyplIovTh5kRowbjRb8OpM17Hl+jkFgdt
	4B6yqq/3bbV4ZW5ttIZoAsujvPqBRZCh+8sVwzSs06q/A60se5K2kdMQErIgzwHnIT+99cvChTg
	tLzllLd2BEWt/AVp6H+HtJ2hI82143Hs1kMRej4Q7UVm7VaCogn4xnssxI1X34FuP4TtoMRfYZG
	wDoc3kTHG5EvbW5G2mhuAgh4syjNyAZQ2kHUNRAA9AJ17GW2DDr0OPm/xowjaTJTyvp7GSyXA5u
	s6CnZ+uH2oE9H6zruzTl9gFIy1I1jj0CYAF8UJOHBQjYRjGrW2WsHM2LiZUEsfXRm9+78bAbhUu
	RT/we/+yYoLS11LsNU+0BQyAtWAjZMVb9gDzbeAP2obeE9sWaSJYYQdZpzoBRAUoiJhlR0buT+v
	tAWFQAzmRHKRJ0EUHa6fRiYKWew6phuja8WmfjFTg==
X-Received: by 2002:a05:6000:3103:b0:4e3:f3d6:8e9b with SMTP id
 ffacd0b85a97d-4effe8b8d6bmr30588334f8f.37.1798395405186; Sun, 27 Dec 2026
 10:16:45 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223220709.169970-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20261223220709.169970-8-prabhakar.mahadev-lad.rj@bp.renesas.com> <sashiko-outbox-286620@kernel.org>
In-Reply-To: <sashiko-outbox-286620@kernel.org>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Sun, 27 Dec 2026 18:16:18 +0000
X-Gm-Features: Aa3M54psOfxBbRGc-uZAh7yRH86IJ-QyfhAGpzx10sfoGRtt-t2G4kQBPUWPkLQ
Message-ID: <CA+V-a8vrpeBZtD952UAKba_HnX2GHyf0BAzAFZXd2F8Fmqrdkg@mail.gmail.com>
Subject: Re: [PATCH 7/7] arm64: dts: renesas: rzt2h-n2h-evk: Enable Ethernet switch
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Wed, Dec 23, 2026 at 10:19=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] arm64: dts: renesas: P11_0 conflict between ethsw reset and
>   LCDC overlays
> --
>
> commit e755099002f89721feb0a919b4d2072935078e65
> Author: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> arm64: dts: renesas: rzt2h-n2h-evk: Enable Ethernet switch
>
> This commit adds a shared Ethernet switch configuration for the RZ/T2H
> and RZ/N2H EVKs and includes it in the ETHSS mode 0-5 overlays and the
> default mode 6 DTS.
>
> > diff --git a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethsw.dtsi b/arc=
h/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethsw.dtsi
> > new file mode 100644
> > index 0000000000000..371c71f02540c
> > --- /dev/null
> > +++ b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethsw.dtsi
>
> [ ... ]
>
> > +&ethsw {
>
> [ ... ]
>
> > +     status =3D "okay";
> > +
> > +     mdio {
> > +             clock-frequency =3D <2500000>;
> > +             #address-cells =3D <1>;
> > +             #size-cells =3D <0>;
> > +             reset-gpios =3D <&pinctrl RZT2H_GPIO(11, 0) GPIO_ACTIVE_L=
OW>;
>
> [Severity: High]
> Does claiming P11_0 here conflict with the LCDC overlays?
>
> rzt2h-n2h-evk-ethss-mode6.dtsi includes this file, enabling ethsw in the
> default RZ/T2H and RZ/N2H EVK DTBs.  Both r9a09g077m44-evk-cn15-lcdc.dtso
> and r9a09g087m44-evk-cn20-lcdc.dtso apply on top of those DTBs and mux
> P11_0 as LCDC_DATG0 via du_pins in rzt2h-n2h-evk-du-adv7513.dtsi.
>
> Because rzt2h_pinctrl_pmxops sets strict =3D true, pin_request() fails wi=
th
> -EINVAL for whichever of du or ethsw probes second, regressing both LCDC
> overlay DTBs.  Should both LCDC overlays disable ethsw (and its gmac0
> conduit and switch ports), as they already do for other conflicting nodes=
?
>
Agreed, I will disable the switch and gmac0 in the overlay.

Cheers,
Prabhakar

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223220709.16=
9970-1-prabhakar.mahadev-lad.rj@bp.renesas.com?part=3D7
