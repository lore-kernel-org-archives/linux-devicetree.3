Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797015631;
	b=22MG595ex2Ey19/Y5AFXyABRyIV/PU2KnUukjrk5lINpsTRNGX/MJEM+lTIntKtZeVZs
	 TNwJi52W9nk/uhRQN2KHlmvGLgCOSo7ntcg+FqT0Qi/rlKIVNwExRgfFZ/2UXf7QMuhQm
	 fTibe4yzc/NxSvSmGlWLTG1ybeYipf5+bJjVwOS1LhoRJevD5+TqDIgiNgjaMQbQ0JS14
	 9jDISH8zKvHEr9+CqklF2jK7MHCB3Ti3QXONRtdX2bgT+ZnM7S8X2ngk73BOwAcOkSIKT
	 XAQox06FgN4u6tbn950nilrhXGG7UoCKEMJj7pI5Qh7neO4/EQxsNMTKUelTW/EVyug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DwZvBMZfFjgc/uFSh5xDUQZtaiffsSM+EXpr/CJQTOY=;
	b=K0BJEWHG6FUhfihrViwifQKTgVZrjjFPZuHVAPcOnXpcEXJs2RMVqu+AwBgohFd+69Ky
	 9mUQyB2/Qb0e58jwnLY2V7z3fuF5yHul8z7mmqQLWXnbjEZzp3Qg0JrXyy3HMJcG18ZRo
	 n3NUj6OTHVdrAKYCV0YI/QvBLqHeak/CwtV6OaHh5UhdOfDhG9ykoq+Sgh9ilj1qbUGk3
	 1fWx06jQtILuHhE8WCHVbU1sKihrdauI35Y/kZWQdsv0WIWA7v74IdsDn+WrSPam7ffUc
	 dAdpUouxOPfheaAEldQSYdvM4dBv18o7cCPnKYV8ioM7Yzs4Ezy7quajvrcNcR0F+0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lQKiH/R0";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96157606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 19:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96157606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lQKiH/R0
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b0082525edso11836321fa.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 11:00:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797015625; cv=none;
        d=google.com; s=arc-20260327;
        b=T6FEIp0iuO5Pvgvy3on7EQVUgZeyn8ucHaP2bBFhtzE9yoghnmstLKpwSwW/BDUCED
         ymQ1E/KcvYN/NcXS4umZ3f0ysYaryN8dlTVmuJpKjIhnOiGEkp2n+bsMVfg5ZAJsiAoO
         c+5zDddi7l4ScX2ZL5HZf0/8HqwEGaE+KB+LUoL7EHgIv1B1VvtUTGqab8zLMxQAtx0K
         AB9MHpa7QdPSj27+VLDJGMD4zNazBOWXAagnWr1As+YJcEPQldEUZTgZzo3aCSdeoRTa
         ufGkiA71HWPbhdB9Qe9F9x5yxXx9xyVKs8HfBn8s6YcLQaLxfvDjHO5Sqe6ZAxX6wId0
         Dk4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DwZvBMZfFjgc/uFSh5xDUQZtaiffsSM+EXpr/CJQTOY=;
        fh=54ADgtrYxcYOieifWDShBehpIE3k3Cr7/RnZGfngeic=;
        b=FsRV3AWJSO61xl0fcGPz8k5gzP9Rr/OojERqdPIJO5iqXYa37hRfSPGujVB3JOU2pn
         bw7oLRqYFmhyTclDhqnLU8s3OgG4C5oVThYB9UQxaD9nNKYyOw6aNvQdk+pNwI4pH+yE
         Ujmcl+2pCtIMR2rLRD0Vg97lXdeSbMl9AJsJRo4YwuHzJ4WKJt8++XrOgnzPsaAWgACp
         967tyOYgPise9TNxCNBmopc2XWM2KuPduDFOV8Dp1t9SNLFxFYY357nakfWXTSJSW9kj
         /tDpqT8+pNYGNXLDAcqJsdEWUCuUg07OFY3wKSq3IvC4EIbgBT+TEfFX2yJKAfvipm1A
         LmyA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797015625; x=1797620425; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DwZvBMZfFjgc/uFSh5xDUQZtaiffsSM+EXpr/CJQTOY=;
        b=lQKiH/R0iQuwo54XjIZciVkoOHdNMNgoz9cGMKK71gf2wcQr5YMGng3JsfjrNY1f/1
         UnQgR5xt+iw13BDy4eMmzgfMVLlMxJWR+mzIOc7RRRI0kGYDYdanc6ufZYU0fnQuSblg
         8GTyJ8+OiZ1ToK6mKK2H+mtCloboMxqqztOdOAfiU+nX2i+51pHBmbLuy0PxY78HXsMo
         3EXojsNUy+QRyyCUYfbCKu5nxMvvGW/xOhZ2NqRVUlIKxiRnVV+bsUkZ8N+5ebaZLfuF
         gsw96dm9ia4gxlnXCHZc05FiPqkAn9EVhVp33a9Umqn/9hENjt+GZKKFJNry69/VZAHD
         5UjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015625; x=1797620425;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DwZvBMZfFjgc/uFSh5xDUQZtaiffsSM+EXpr/CJQTOY=;
        b=rCiu/abR/7B+3FAFUgg6PgJuoUTNM9MGRa2/DGxS8tkEHKo0Cx4GfaL2GdZ3DpHsB1
         92GlB30dXHxnV9+FgK1mOIFhE2xG97QWGZ+gC31mvBC7i1GjjIA0U93uQu+ux5xhsgD8
         3mlLVOFUurlSWheHarkPB6zXDQPEsj+qpxNsK/+zqfREUe6xMV9sgT0SrF3KTJsZM7yz
         HvhP1B6FAp6YLO/6wJ3cOO/4wcQCOjNu28h53tdQFNkaoWuL6TQRTm01+55R5p0oxXW9
         uvAavIzaxw/cFRTMctpqhfPSWkkmKOL+xcnRB/PLq7LvRkFp/MyCZo2KYnblH1rdrCNg
         jHuA==
X-Forwarded-Encrypted: i=1; AL+hErHIERnXpR3qSm4Y9d7EG+oho84IGLX+AFNLlwkfteSnXMmBI5QfMR2+pbAa0fxRljfmzEvejQT7wi0l@vger.kernel.org
X-Gm-Message-State: AB4q+uEVyx7EMwr3Huw71DOKMSU9L3u6MF+ZJbIAxdHS9PLbbL0m8/Sy
	yQ9bp2x1SOam4oz4Tc5IqN7Z9laI9Qh0W5FSZ3GwPKjpy2m11rwmWHjDD+1i33pLr/N8WUTM2IW
	lgw7Oa7/ZyMO5W/vfsA5gfkUdCzhcQOA=
X-Gm-Gg: AZFdTZdHm8sOfcOmM/cfUBB8sjSS6LaHsAoCK/+dpizdNB4S3Cg9ebAJ13+8498icRu
	MJt7hdJOhlxUrcpYsI7XiEItjzZo8lD18HSbozrF0hfSysugy7tbi2Ajws37Ex2MqAAd1P4q5hO
	q9wQa6+69owGk92x+WDr1WzUCI+W0o6rOq/KZTbZdMW2mVQ03rN217v9yQBXzOgEXMwnU+pi54b
	2U70KzlN0nqU//z9sXEj+0TA3IjONiWDSL1bJVSFN0ngrzuxyMZpJuckiBD6M3ZXGpAusi297DA
	k3/ePdZzYBO+uP6fikP9saKZmZ+LBPzyP45FJXkbn9lOO7lP3RiUwP6LsP7bvwsGeSkbaOcUuVi
	0ZGP166GEWJaapo3AqF0KgbXoYjcnQu84/pYCRbnvqo0TAuDbaUCq3DiJjI9dFT86DADMmw==
X-Received: by 2002:a05:651c:2110:b0:3b0:4733:85cd with SMTP id
 38308e7fff4ca-3b2abf2eff6mr7856641fa.12.1797015624534; Fri, 11 Dec 2026
 11:00:24 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211155536.916824-1-festevam@gmail.com> <axw0mJn6rK93onna@SMW015318>
In-Reply-To: <axw0mJn6rK93onna@SMW015318>
From: Fabio Estevam <festevam@gmail.com>
Date: Fri, 11 Dec 2026 16:00:02 -0300
X-Gm-Features: Aa3M54r45rFHdLzIlGEwsObNZxwqwp17ilLMz_OKz5s9_dOYXbQQTLoz3goEiXc
Message-ID: <CAOMZO5Cfsbj5YvSMNoaGxV0LnXJpan+iOPrzwn2vQeWVX2xSog@mail.gmail.com>
Subject: Re: [PATCH 1/2] ARM: dts: imx6qdl: Describe Boundary Devices PHY addresses
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Frank.Li@nxp.com, gary.bisson@boundarydevices.com, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org, 
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Frank,

On Fri, Dec 11, 2026 at 2:36=E2=80=AFPM Frank Li <Frank.li@oss.nxp.com> wro=
te:

> > -     phy-handle =3D <&ethphy>;
>
> Needn't phy-handle now? If true, use sperate patch remove phy-handle

Yes, FEC can attach to the PHY it discovers on the MDIO bus when
phy-handle is omitted. Russell did the same for SolidRun, where the
PHY can respond at either address 0 or 4.

commit 2cc0bfc9c12784188482a8f3d751d44af45b0d97
Author: Russell King <rmk+kernel@armlinux.org.uk>
Date:   Thu Jan 14 10:53:06 2021 +0000

    ARM: dts: imx6qdl-sr-som: fix some cubox-i platforms

    The PHY address bit 2 is configured by the LED pin. Attaching a LED
    to this pin is not sufficient to guarantee this configuration pin is
    correctly read. This leads to some platforms having their PHY at
    address 0 and others at address 4.

    If there is no phy-handle specified, the FEC driver will scan the PHY
    bus for a PHY and use that. Consequently, adding the DT configuration
    of the PHY and the phy properties to the FEC driver broke some boards.

    Fix this by removing the phy-handle property, and listing two PHY
    entries for both possible PHY addresses, so that the DT configuration
    for the PHY can be found by the PHY driver.

    Fixes: 86b08bd5b994 ("ARM: dts: imx6-sr-som: add ethernet PHY
configuration")
    Reported-by: Christoph Mattheis <christoph.mattheis@arcor.de>
    Signed-off-by: Russell King <rmk+kernel@armlinux.org.uk>
    Signed-off-by: Shawn Guo <shawnguo@kernel.org>

diff --git a/arch/arm/boot/dts/imx6qdl-sr-som.dtsi
b/arch/arm/boot/dts/imx6qdl-sr-som.dtsi
index b06577808ff4..7e4e5fd0143a 100644
--- a/arch/arm/boot/dts/imx6qdl-sr-som.dtsi
+++ b/arch/arm/boot/dts/imx6qdl-sr-som.dtsi
@@ -53,7 +53,6 @@ vcc_3v3: regulator-vcc-3v3 {
 &fec {
        pinctrl-names =3D "default";
        pinctrl-0 =3D <&pinctrl_microsom_enet_ar8035>;
-       phy-handle =3D <&phy>;
        phy-mode =3D "rgmii-id";
        phy-reset-duration =3D <2>;
        phy-reset-gpios =3D <&gpio4 15 GPIO_ACTIVE_LOW>;
@@ -63,10 +62,19 @@ mdio {
                #address-cells =3D <1>;
                #size-cells =3D <0>;

-               phy: ethernet-phy@0 {
+               /*
+                * The PHY can appear at either address 0 or 4 due to the
+                * configuration (LED) pin not being pulled sufficiently.
+                */
+               ethernet-phy@0 {
                        reg =3D <0>;
                        qca,clk-out-frequency =3D <125000000>;
                };
+
+               ethernet-phy@4 {
+                       reg =3D <4>;
+                       qca,clk-out-frequency =3D <125000000>;
+               };
        };
 };

I think removing phy-handle should stay in the same DTS patch that
lists addresses 4=E2=80=937. A phy-handle selects one specific node, so
pointing it at any of the four candidates would break Ethernet on
boards strapped to a different address. Keeping the changes together
preserves PHY discovery as we replace the addressless node.
