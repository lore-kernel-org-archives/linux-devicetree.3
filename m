Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796031947;
	b=zeb4/3im9IiVeb43sUeOtJTT5dGiYMTF0xmmZ8rNwmJjQedFA/vrJCKYMcuzehzBmaSz
	 mNe7Hq4YfDaceGveY6TsOEcCCag6XWRn0OljjUTMbMmXlGtO5AYysrIVcZfV8J4oHjWlm
	 hXNvcoVGfWqqTKeFAMTezzgK4OXUz9Upfp3DBQ4TIyuQOgtMXmyHyX0a0ixaKy9KKiz2R
	 imR6Hm7iyUc+BATAqdQgvRle4peOtB/IHC9NYUx+McJaYV1EAdS5NISy1GD7pDsbAuwyo
	 AEzsZKpnyH0FUxOc7Qigue+Urrhba6OmSITEUMWeex6Ri1C/6F4SZcpuOwO9yqdn/8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gc2MxCepDr4VFvWFhVoaq4EppbOfDtXnEwQbmd1F1o8=;
	b=LByV4W0HDk9+Sivbm63W5vFnuwsofTT9a7B6VamfVSSp/lltc6XbcegfRjEP9F+OZl6m
	 Z3HSUdbDM9saLFOjTAUgcHLGj/46B67p4pHtEz4q/2XgAGL1OKqVo+2NNJWuxn+N722M/
	 c+7/ZhX1OaBR8UcbjjGt/tuTDD1Ji/LFdcsNsy2SfGyROA3wSkF6DA96YFN/IutrL//65
	 Rqzf+AZ2rX256u0cR2p7Sfhaqbi/n6YkchQp+UmNFPgMm4NsbGwyU4nQwt5+LMPOMx7gP
	 aFx4i2NTaB+wbroGPPaTw0jEQNCeoL+Q7Dn+Und/WO19H4kxJQqp/+xg6CvPTXNrXPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zzN6xiGM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D409606A31C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D409606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zzN6xiGM
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c1c0c8d61aso7021523e87.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:45:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796031945; cv=none;
        d=google.com; s=arc-20260327;
        b=e8pIc3CempoY7BDxZkrm7Q6/pf2N06tLRqoWGKRkyvbHW45dbKEASAwneHQxXHCSoD
         qgjxCrrkUit/wIXt2KeKzh3E+t9auZOyC56uzoeO31kSHFA8BsoAorvljnjV0IYTuYAy
         7wlT+tttB3NMOL+PsJKO5b7D3IK6afzAG3OZAN3o749xbEm2ufPqkV4JxE4fNtH/B4S6
         x7GHKIIeuQ+fWdAOgv3U9SjOo4t6vlZ1fNVIQTAioWj7zVgHFLfCPOYnbh4W2sib83dj
         p6bqqDZqH3RFgqvyezGynJwpyxUIOeefuYVKj02nPX/Xbo61r8FWnRs48dsqh+fGmeiG
         Uunw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gc2MxCepDr4VFvWFhVoaq4EppbOfDtXnEwQbmd1F1o8=;
        fh=6iGiGrbaCf9pEw/pTSv3FwfmmKLdbebx/UDOdVkVVBE=;
        b=H0NDfNBcK7IPPen3etSbIwWxEkEPeZwcdd+IvuGaVykXwZlm47mzOqJmDWonWNYO7w
         AshtrZCGW7ByHn9vEVteZCSst5+I8w2zh4JTf4mUv8SdvrWoawjLS6DXSLpm8kxY/Nm3
         s6iyIR/9SmedS6gdHBuTznYDVZ8DOMZH6iOXyDcG6a941jTuX24ZczCAB8+xH2Pcywka
         iydg69uE5SGx2QLYes5gvJGlylcJzOBA0yZmB/XBEQYTrLrI727wLhNZlqq9oDaZ9O9B
         GSRWv1AbSd1m4M/JMrZgmQKwCBu4aP0AmHe/ly8qmcrMF95kQJpk2qPfPCOnc5Nw2NAi
         AwnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796031945; x=1796636745; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gc2MxCepDr4VFvWFhVoaq4EppbOfDtXnEwQbmd1F1o8=;
        b=zzN6xiGMfvpqxP97rbV3z+uaOV44LG8FHRTpai4mjSeuw8kdl7YBRmmU4o1bdbR6Zq
         z6KHyokvDxLYnbauUbPaXJELY6CnzbszVNRWA2BCPrVVJX/ZrVe+l/Rso3Z1wyO8+8CF
         QsXcqJpvVRuSB/QRI0ZlPLfNGFzHTpUE/fxiTmpFG5+3pnrp/ObgzsNDKng7+UzReuky
         5mj4ZOKkWbKS10lPj7mMwgmhOqiuIbJik8Lh8w2Y0bCZLt6lJCL7VlTDXy9styb+Y20j
         FZT68+LdZzuefAXW7Qg197jVedukv94ffdVvh3scS9JSD121Qq4Jw/nakPKw8Im//Mr5
         kJ3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031945; x=1796636745;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gc2MxCepDr4VFvWFhVoaq4EppbOfDtXnEwQbmd1F1o8=;
        b=R8+rakytNjKILzxXBrbYgoTybpBzR6JybRA8zdwDivOB6vTCOCg4ewgVLuJaf2qHA8
         FbyURJd+EK7JRnNZLgMzu7KhRhGidCrpN23EWfZfjXYfrbZU0HmvZKW0WYcP3jlsbfs7
         iXB1oDK9TTZpPqxhvzcFMzoJevUShVfM/y4BcRY60nwhpjRl6zpX+RHG6kQxglhR+bAK
         Rw4bZSsV+77YRsvYQptSMGI9Fg7eWYSTfyojTbUVEHZvaq4CCdjNn2HxViGb0L+x5SyE
         CZhSgQXA+6mtT6TZoLPXopF5pZ5vGfs87ffu5P7fWeZKf18q9/X8ukC2VnUNWL63E664
         em8w==
X-Forwarded-Encrypted: i=1; AL+hErEunDXstqlakfqwxoVqPSs4btyT+MsYE/BZlV/KwVqijIP37k47BHYqRLvvt8fi0k7F48r4Yj9sJDF0@vger.kernel.org
X-Gm-Message-State: APuU4Z9Q08osazO+vOpYoeJcuWUQWjEXq67Aj6pyaeOuKHUNOzWELTVV
	ZpZu7bVfRadrBLlbXkWv0f9ogDkajrijuF8Keq5W63zaXWsxIv7AMOhFLtl7+X60TPFiFMohPEp
	zwWR42uM2rs3DuO5HPHT2JDDZBq/rz3A=
X-Gm-Gg: AZFdTZdIvg+FNKiJDnsD1BWccf/LzlIWvzCXC2VKfQnMl77tP20x4qVzWXIR1pM5Ayy
	ugrv5ugDJ6iJi1I9+3oDfSryMTFbHkzsIZ3KsE+C+qiCpzav0YI2ABG5hX9ZiPK5ofK6igPDo2E
	/g9LJ9MQYA0OVwrKjixBghq8bkoowy8tYk9BeaoTRjZiG1T1KKLDI0HYbXQr3WPdqd9FDPdizNI
	Ky2++VVDK0vGlfvoCi8YS4KslD+z5icrvInMSu5lDy4YMJ4vc8vtuQxYce5LWcFtRFvfVaLjPrN
	4ydPN02CDp2nugnZMUj3IxslR2nn/Bgi1CKIt1xgb1MyitcgV0PYf43GLQ6cTc1kG0Rf/xVthqK
	A6K8DUMep7mvwx112ZB8DlyEsdTACGTJTNUjSBfGowkbnwixFDJntHbYlxBxNVlR4VYFwB1RTM9
	YRtT3hdoohYD2QnawZamrUjdsKR1aqinmjeA==
X-Received: by 2002:a05:6512:b9a:b0:5c3:3776:a345 with SMTP id
 2adb3069b0e04-5c33776a3efmr3376696e87.61.1796031945199; Mon, 30 Nov 2026
 01:45:45 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260827175850.89395-1-gvalkov@gmail.com> <20260827175850.89395-3-gvalkov@gmail.com>
 <87jyly1esi.fsf@BLaptop.bootlin.com>
In-Reply-To: <87jyly1esi.fsf@BLaptop.bootlin.com>
From: George Valkov <gvalkov@gmail.com>
Date: Mon, 30 Nov 2026 11:45:33 +0200
X-Gm-Features: Aa3M54oBedt9oFFS-05juKMo4B0-2-F5WYQJFHUVnPAP9rGEPU9WVQCdfUfVR78
Message-ID: <CADOrJmYw8J7kH+wAhK6P8_J432R2Usn0Tv+Xc73pwFOaXM=_xA@mail.gmail.com>
Subject: Re: [PATCH v9 3/3] ARM: dts: armada: WRT3200ACM: add marvell,invalid-reg-hint-in-rom
To: Gregory CLEMENT <gregory.clement@bootlin.com>
Cc: briannorris@chromium.org, johannes@sipsolutions.net, andrew@lunn.ch, 
	krzk+dt@kernel.org, francesco@dolcini.it, johannes.berg@intel.com, 
	kees@kernel.org, miriam.rachel.korenblit@intel.com, rongqianfeng@vivo.com, 
	wenst@chromium.org, rafael.beims@toradex.com, avraham.stern@intel.com, 
	error27@gmail.com, s.kerkmann@pengutronix.de, sebastian.hesselbarth@gmail.com, 
	robh@kernel.org, conor+dt@kernel.org, Frank.Li@nxp.com, 
	chunfan.chen@gmail.com, arend.vanspriel@broadcom.com, 
	peddolla.reddy@oss.qualcomm.com, linux-arm-kernel@lists.infradead.org, 
	linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello Gregory, and thank you for the update!
Is there anything else which I need to do or just wait
for the last patch to get accepted and backport to OpenWrt?

Georgi

On Fri, 27 Nov 2026 at 17:21, Gregory CLEMENT
<gregory.clement@bootlin.com> wrote:
>
> Hello Georgi,
>
> > WRT3200ACM and WRT32x routers always report a fixed US regulatory domai=
n
> > from the mwifiex ROM, which conflicts with the platform regulatory
> > configuration on units sold outside the US market. For example:
> > - phy0 mwlwifi 5 GHz, hard-coded region 98 EU mapped to FR
> > - phy1 mwlwifi 2.4 GHz, hard-coded region 98 EU mapped to FR
> > - phy2 mwifiex 2.4 and 5 GHz, hard-coded region US
> >
> > When the system boots, it detects a conflict between the user selected
> > region and the radios, e.g. BG FR US, and applies extreme restrictions,
> > preventing phy0 from starting on any DFS channel. phy2 works.
> >
> > Add node wifi@1 with a flag marvell,invalid-reg-hint-in-rom to the
> > WRT3200ACM device-tree, which signals mwifiex that its regulatory
> > hint from ROM conflicts with the platform and should be ignored, so the
> > platform regulatory domain can be used. This does not allow the user to
> > change the regulatory config of any radio. It only allows phy0 to start
> > and operate according to its certified configuration. All radios in
> > WRT3200ACM/WRT32x are locked to the hard-coded configuration for which
> > they are certified.
> >
> > On WRT3200ACM, the platform configuration is stored on the devinfo mtd3
> > partition, which is read-only: cert_region=3DEU modelNumber=3DWRT3200AC=
M-EU
> >
> > The Linux kernel sources do not have support for WRT32x. An equivalent
> > patch for these routers has to be sent to OpenWrt.
> >
> > [1] https://github.com/kaloz/mwlwifi/issues/173#issuecomment-307879699
> > [2] https://github.com/openwrt/openwrt/issues/9956
>
> the binding and the driver was merged, let's apply the dt now
>
> Applied on mvebu/dt
>
> Thanks,
>
> Gregory
>
> >
> > Signed-off-by: Georgi Valkov <gvalkov@gmail.com>
> > ---
> >  arch/arm/boot/dts/marvell/armada-385-linksys-rango.dts | 9 +++++++++
> >  1 file changed, 9 insertions(+)
> >
> > diff --git a/arch/arm/boot/dts/marvell/armada-385-linksys-rango.dts b/a=
rch/arm/boot/dts/marvell/armada-385-linksys-rango.dts
> > index 4ab45f294de2..2bf29981a031 100644
> > --- a/arch/arm/boot/dts/marvell/armada-385-linksys-rango.dts
> > +++ b/arch/arm/boot/dts/marvell/armada-385-linksys-rango.dts
> > @@ -165,6 +165,15 @@ &sdhci {
> >       wp-inverted;
> >       bus-width =3D <8>;
> >       status =3D "okay";
> > +
> > +     #address-cells =3D <1>;
> > +     #size-cells =3D <0>;
> > +
> > +     wifi@1 {
> > +             compatible =3D "marvell,sd8897";
> > +             reg =3D <1>;
> > +             marvell,invalid-reg-hint-in-rom;
> > +     };
> >  };
> >
> >  &usb3_1_vbus {
> > --
> > 2.55.0
> >
>
> --
> Gr=C3=A9gory CLEMENT, Bootlin
> Embedded Linux and Kernel engineering
> https://bootlin.com
