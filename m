Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798131664;
	b=xqyw/zISnCy8JJwDeYasLixfeBMiHerOy4H9ZG9av8Uqlcwo2YKA0gjGZRLmFnH0wvUb
	 DH0r1C/MLEQHotK52CpRUXZrhVoj457q/KyK0epV4nGvXOKsnKFkxXr5mUNnDZTGttic+
	 ix4LGO2bAk2+6sfkMGmWbJ9w3mlzLKlZkgwnpoye+bIWx6MBIUzhjuraCTDqiIDwQfc2q
	 TltAGsGLNdOJbuDfum+xzxK+RbIN8Gr1x3FH3EoiD64ejC8SZsSDuqGB4IDRDb9QVJtyy
	 Dr20S3yLtGH313Y4H7524v41UhA3/sbPV1NV29C8Hr6JfvOM7vtYT7oMj7to4sU78BA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=uqHK0mfAH3jh4wMJYA9e/qvSZpJ82Sd4nTfSbuziQno=;
	b=v9zlXgeviUvDF46imSkSrxoidbxC10Go+WG9usv4rrEd0sOaXpsEVSxmE9B8xQeRuxlC
	 rrRHA7R2Q8UfsKeH7CAkrCsoQmF6mV35aMIlwfvLoe7IY+pudDpRSgEPGgTsoXiTgX0Eh
	 sKCrU/0+AuKKtc5fit3ni4zN/bdJ2kTgoTwAYsxYvqMeZf6c+DUJWyWGyOO6AaD3keCF4
	 7XcNrtdSqe9QS37w15yqSD6cnIj2q+mIddBY3JcYUMvAs7acHZWY4crEaQTZVi2Jkeas1
	 8XVV9VRc7Cy29Y0KEuYU+sRGNZSpb3xPkzvsoiztCfV/bTlUX4caXaT5ZrQNRQtYxig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tmOhfFp9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77098606A320
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 17:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77098606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tmOhfFp9
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b91ed58f1fso22930667b3.2
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 09:01:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798131663; cv=none;
        d=google.com; s=arc-20260327;
        b=EWyD3kT0jztpHk9CcmSE7ACQToZnQ4EdjqrKEw4QwOxw3iHpJJuSXPQWdrYN6ZGHQk
         p4xbnUS0IhlEmdx0JFhYOfjSU7HQ9LALg0PieFK+bX3yZR1ql4m3hQwz6I0XUS8TVZgG
         gX6Y+CMG3GfBHE7uCGXjFqTZBgEBtb+MZoUIAUniDiah1p0Hf8QKrqog++v08tjbdkkQ
         xKrGob7BQ6YJLYuLB+fYrjo6jrRi8tx9EHfju9i5QA4VXkdqvduCkY/H5BQdEVTBqOrK
         JQvYemXIYMm18ZeR3J/h77wWGraAQbjRa8ZRO1EKaYSlYhjJXGfgbWLl6yvof+Qq8qm3
         z/Zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uqHK0mfAH3jh4wMJYA9e/qvSZpJ82Sd4nTfSbuziQno=;
        fh=XTvFKyWFsFJZJ+8WMNrOtEP7tYQRyr1YnRJZYp60ffg=;
        b=B736LXlEJwwHaeHevUEAgzQmmOAlLUDzyg5cpwKEPerBzprwxu1IyTMhrkNJSLBAM/
         AVctSrb93mLFqT0JKDTDh77Zr5yc4ToQvhtGOrpDfEJg+DyXgnctcg4dEU3e6JdMF/AS
         8YDSzBLLKaDk79NsBrLQX8c+hk0sNxlbOhl+HFgBZQDXPuwT64Rm2L+EWpKkQim+LPRu
         n6rkIf8HzFyKU2rPTTWwAIHrpYtKtFY1S2veqzLdF6zv5jUgPQgQ2w491BWEI0f1JUNN
         v2o70rSBu66cvIOpbjxpriIwacVn7WxWL+ayuIOp8R01Gy1ZDyZOeuF2Ww43gz0xAOtE
         3o1g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798131663; x=1798736463; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uqHK0mfAH3jh4wMJYA9e/qvSZpJ82Sd4nTfSbuziQno=;
        b=tmOhfFp9vugaFgogvKQntyi96NhXk19MeD9LsuYvPioUIn3U6RNy93fgzFVLv1x2X+
         ua/PdY95wtv/qnKLSEGqfaGHqTGdWXNm2J0ti/gnqLDgCype3BEpFOQCoyelBxdgMIRO
         3gMiYZ90VEV1ZQ5q7U77MbqPQ+UOU+iUhi7Yk2p0px5v9gSxcUNGudwYH5hitY9eXrQE
         G8ukQhj0fg/rPu9xJXUrLolo8E08dXdVnCDPYWs1meKRYgOWk0ZxfkMrv3vGHr24MhP6
         UtEITMu4Qkn/h1SUvzSja5C2r0dIBieP2Qsk4Yh0xqrRVQfQwxZeuU7gh9l9MgzgtSnB
         9SKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798131663; x=1798736463;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uqHK0mfAH3jh4wMJYA9e/qvSZpJ82Sd4nTfSbuziQno=;
        b=eNNObgVVDZdc2cDp2tQ1PCdWdiV2T7wp4vV/pt46Wny2/ewbbWCy8+bi6L9gVN2Bmy
         hPfG6UFV/bXdKeeOv6O8kkuKSaXqn3rOVi0LuzSarx8LlLq6nvTV6xe/CCeOsYMxCiL7
         2i6w/g50AUzxLYAlI4nU80AmFqnX8caTGPXBZer+xVlia4Xga0tZiTpNTkgdl5VffDxu
         IId/ac0pV7MYAHyPahgXVfbPTDlI8LLgfV/NN+PQSmU3X59llB9AEV2/oszxwtzenOUy
         KIX+MyLnoegH2niOP8dkUiQiZRG5x6MIlACPW7XfevicPH5+nsPvBhd79CBymU0jGffR
         QLmw==
X-Gm-Message-State: AB4q+uFtWEEG1oEOKeelRgJH5igthQLcz1w2n6gqlgiBlJvO/57yDGjE
	0tTv48KEJyKXhUuuU3sTDs5FbGQdcyobJ3VXdLKMre8K7whZVlg48V10g4PwVmNCe3TMIpqHr1V
	O+BIxXY9uH4M3iiA2Dt+/IatGp+s7nPU=
X-Gm-Gg: AZFdTZes9IlMK9uaTvpKrmW7sIZ9asoox0jJap8uF/cdoZohNF2oqUG2fyvaIEFoBoD
	8RxFBSm3h7lxtehAKeGJuQR5iNQ5NnJrxts77R7r+zkXSl6DfE6qWvY4x3lm5/E8LP1VzHqkupg
	M39W0ocUwprIMh+i9jqjdsVfOqmxgq2DOMEagQNLM/tBaI5Qwci5NhHbJPOA06wB2iNfGn9eSKs
	rd7Cm2nyA53Z1ICY3qvYv0jx6/bkkRSwIHMXZ+GXSiKWyFw+gBXaS0FxxXlZS/9/lEePNsttCjs
	aLcQUN6cmvuzsWD8995+8Fw3Zc2LKZmtn7e9XvTOH0SwkvBVZDhIRK7voAVZaFyWeXl5Ztxhor5
	dPUDS1r41IZvW1ukAgAZDI+kBx6SR9EYNPxNOk2ZfWUBkqxOMpc9+XRWxAqOoG7Pn6FULgg3sh6
	QcCU1/PyPrwI98QxpnITzvPDqhFip+8/9ZibFyX49psypYdStkBMYCf/dLW09dn6xw3bCNgaiGe
	A==
X-Received: by 2002:a05:690c:31a:b0:8b5:6c1:e363 with SMTP id
 00721157ae682-8b919154516mr26297027b3.9.1798131663382; Thu, 24 Dec 2026
 09:01:03 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224164554.970498-1-robimarko@gmail.com> <20261224164554.970498-8-robimarko@gmail.com>
 <sashiko-outbox-287537@kernel.org>
In-Reply-To: <sashiko-outbox-287537@kernel.org>
From: Robert Marko <robimarko@gmail.com>
Date: Thu, 24 Dec 2026 18:00:52 +0100
X-Gm-Features: Aa3M54p7UFWSBLZ0qF2BJLYgYjC0EB_ssR7bbXZeUW01euXQVnc0Ttva_k7QwwQ
Message-ID: <CAOX2RU6voB3a93bJRympWWE1SsLr_5yJow6MAurTwQxCEBNW8g@mail.gmail.com>
Subject: Re: [PATCH v4 7/7] arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 24 Dec 2026 at 17:56, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: dts: qcom: ipq8074: hardcoded external PMIC s3 supply in
>   SoC dtsi
> --
>
> commit a747c314f90b5332682430d2a3de69b5c52c2a2b
> Author: Robert Marko <robimarko@gmail.com>
>
> arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs
>
> This commit adds the APSS CPRv4 power-controller node, CPR performance le=
vels,
> and CPU OPP table to ipq8074.dtsi, and wires the four Cortex-A53 CPUs to =
the
> APSS clock and CPR power domain.
>
> > diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dt=
s/qcom/ipq8074.dtsi
> > index 1771130f9d5ec..53cf2ef064efd 100644
> > --- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
> > +++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
>
> [ ... ]
>
> > @@ -848,6 +946,44 @@ watchdog: watchdog@b017000 {
> >                       timeout-sec =3D <30>;
> >               };
> >
> > +             apc_cpr: power-controller@b018000 {
> > +                     compatible =3D "qcom,ipq8074-cpr4";
> > +                     reg =3D <0x0b018000 0x4000>;
> > +                     clocks =3D <&xo>;
> > +                     interrupts =3D <GIC_SPI 15 IRQ_TYPE_EDGE_RISING>;
> > +                     vdd-supply =3D <&s3>;
>
> [Severity: Low]
> Should ipq8074.dtsi hardcode vdd-supply =3D <&s3> on an enabled-by-defaul=
t
> apc_cpr node?
>
> The s3 label is defined in pmp8074.dtsi under &spmi_bus, which itself dep=
ends
> on ipq8074.dtsi.  Referencing &s3 from ipq8074.dtsi creates a circular
> dependency between the SoC and PMIC files, and fails dtc compilation for =
any
> board DTS that includes ipq8074.dtsi without pmp8074.dtsi.
>
> A board using a different PMIC that also defines an unprefixed s3 label w=
ould
> silently bind the wrong supply to apc_cpr.

All boards, as far I know, use the companion PMP8074 PMIC, which is
modeled in pmp8074.dtsi
and will be included in the board DTS.
We could include pmp8074.dtsi directly in the ipq8074.dtsi, but I dont
think that is recommended.

Or we could set the 'vdd-supply =3D <&s3>;' in each board DTS?

Regards,
Robert

>
> Leaving apc_cpr disabled without vdd-supply in ipq8074.dtsi and setting
> vdd-supply =3D <&s3> with status =3D "okay" in pmp8074.dtsi or the board =
DTS files
> (matching ipq8074-hk01.dts and ipq6018-mp5496.dtsi) would keep ipq8074.dt=
si
> self-contained.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224164554.97=
0498-1-robimarko@gmail.com?part=3D7
