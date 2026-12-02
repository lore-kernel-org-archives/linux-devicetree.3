Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796255621;
	b=Nth7vixnyiZLr1La1cGrPENxhKHsCH9oaHOqlmDXwhHXEwfeASPxqDLgiHaOPR23aPUN
	 gMaN4Az6PMoRgwxQdk0BwD7mWFPptTQqt4Lf6Lr/lqnjhGvaG2/lQeIJF0tk6T4EJdZvY
	 7VBJ4B54lNrhs1mhQOFkjAN7lDssfO3038k5xzuGAtEX3py9TXUYH79r+3k17DEEoqXwh
	 XQms+hhNm23MAQnceFopl3yesRYL47UexERqhSFRQV43XhFQdqSr03HRhunXDdDarqT0A
	 lozAYKs9tjmOLmmlk0ERKhZ/vO6Ixzg/7WZq/vCibMGAtiLzMIaQCTKwOmwY6BFXwMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0XLTCz4dSRJwkOCyvbaGpC3wC0spEY28W7x0mQ/TvdA=;
	b=48IBQ09upO9sBy36LCGO+S4bT96Ym41x4+R8l8xWOYwtkQx7j52OqucvvZFk9IcWPne7
	 XHjGiwEfh7h4mV0ZU1J1m9D9Nvh0Gv/OrfXJ8QNRCrQppo7WD02Q64O04X5ekS4tyC+f+
	 QCxFEXiNG38SELX4PKLN4aflKPLstmNgNyNZQL/VOi5DS467JSJcCiajJ0gN7EK0SIJnP
	 LNNfTfD+8JCn6Mkv8yr1huJGdrJPU51HKFPnvQubgxjB2Fi4oIkJtgTsQpe3Caq/o8of2
	 Vle1m7LIJTUG+X0CQ8TdIBAgpGM9GkFKnkO1BkuSsDd54frY70iDDds+zS85yBTncAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LSrBC1rx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6262606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 23:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6262606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LSrBC1rx
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5188e17487so1234297366b.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 15:53:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796255619; cv=none;
        d=google.com; s=arc-20260327;
        b=fAdLDggA3Tzn/lyaxuwXU2GwsW+tJEVU4CjJRiYw0oZV3NboxwbHTtodErewsmhYSR
         x5pbTWtdCTJBQMM9VO3UtIcIjzL4xW9KHCXzY+kftpb/Bgt4D9WRulP/TbWjQvDUQcPF
         n6P5OJcb7z23pLQY/Qu+sCOYDdJi0c6W0EGEWCE2/AS2KYvVJwoPcRwLkWTGr+5re0+U
         2DbyRAupGxaffhT1cG/l4cT//HHmUfo63v4kc2vH850OnW48hZ3snMObS0VUbEI7HhGK
         BPS6lpAHx+YC8a9teH2qwgjlYV/UnsfPV/IfDB1b8JuKPVzXwlBjHz6UHXD5pTEywTJ0
         CbcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0XLTCz4dSRJwkOCyvbaGpC3wC0spEY28W7x0mQ/TvdA=;
        fh=wP4ANiDPiFpkaVdF/hLC4sArQRsCGtx0oDNW9FSJv2g=;
        b=M20Yy0cYjuZlE93txIzH5k9rT4BKYoZuyWFkJs6TFj4gUlpassNGN4oTL452bfJfvu
         chE03IRlQu/bc1wdW2kJi98Z4xAhyMtoyOzpVmP+2zcT8U+tN1oggGaPt+YvRSKpGDty
         HZi5RscdJJX78O3Jx7Th5sl10MDKqYTZzAZ7U/Kt26TYnKQxTXqlI/udCfk/+ihEvhVo
         qT9jmMnkjQGdaff7r5vQH9m0MJR9xYmsn9H7t2j3wlFQEOPX2CMMtWs5lbERpLzVdOZ3
         UWhU/+215Fqa+TUvSOhqJBNC0mh8EC1rRwwDq7vgbLDXNKQ6PiouMgLlU7fk+tE8GODr
         AxIg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796255619; x=1796860419; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0XLTCz4dSRJwkOCyvbaGpC3wC0spEY28W7x0mQ/TvdA=;
        b=LSrBC1rxqpJ1CPM9fPr2QQIsvTLScpkgUaOXwfXUiVbTW7MWIHoyKPXvF3BoJppEQ8
         L8kfXd9NhofV1wMz6GfyM+4jPO5W9Rgdk9rvAdt6k7qdg3396G9w3aYQjkFeS31fnPMB
         dPHrQjpb/SNvQNLcFj7qzLhH9ij/V7gP21LWgSc+HfxPpJJpjy6P1OXiTCfB538fcK7D
         hRSeZ68bIMIrHzKy9SuTHYbC1CU73TcueO7k06YtGW1bI04dYyRiX1uGcX1ctIav0JbK
         870OCT6fLm/maC2AjtxQ9fr2l9kS+2Zp5bAh3PTraXsyjhlgDWo93riuR8891QsAQW27
         WSVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255619; x=1796860419;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0XLTCz4dSRJwkOCyvbaGpC3wC0spEY28W7x0mQ/TvdA=;
        b=W8RBpC0FCHdW+gq28xc0y81XBQOgYSgoMSOWdo3dmNNRpKJWsWeFHX7rvvzepUU6YS
         L8cmA/3YAp6Xl7jw7Yd1VpxVLOk6Hgq8cnuKrwocLDF3eCmINEewnpab0PEU0CjV1LgI
         91PNc8KNwiMa/HrQms6bshLHYoVGTKVycWkSjqUQqORJmhArAiKDaec7bRnWdO/rF6TL
         ccYhE6ZQdbYJ8CNbfaYi/VUfs6JItEtyY4TWenBrBJgeXzcMtPBm1MmbLd3jg+BwM1nS
         BUl9w/kyksmM9ACFSjvjyu79Is8zLKQz2dLztG2mvhD3+mvMb3xe/lcGBb5hR0S+Zhnv
         WiQg==
X-Forwarded-Encrypted: i=1; AL+hErFhYB8kYb0HkoxFqORNe+Lzg2phDCSO7Y/NfEGXzHBavegRtUpHvtIgYZbecR4ixWaO1qL+fX+ko9XT@vger.kernel.org
X-Gm-Message-State: APuU4Z/UuYNtx0vgL7rgGDarGaJcxNZla/TKsllwasT/cobzmIgw3gKt
	OmPJsthWTSlagUHeY1ffMkHUOcLCO/4RWYW4G3qDfbcUi6Swv3KZCoqkFFQf4+EXSM6Cw26ZzG9
	zOVJelRWIH8gHD087Wll2kgaqxFa9Zxo=
X-Gm-Gg: AZFdTZdaCd9g5gFTOBsJ3gRWH4l0g27ckSd6AxIX6mhsb5nGS/tbAIXfe9rp3pdvsT8
	76j/8handfIVx+8z0Tde45lu8GijlrJCp+tBgWmPAHgB6lAhOW5b2Hl8SA4VQiXTQqWFUTPd4wS
	jqQa06qeX7frmFl6hNIAjLhUx/mP9BRrpTlZFV4QagYMI8qhVfyy1kV0ItgNfK9N8zLOadTaELR
	rjlKanuGLRS/pdgmg4sn8di/tJOQLNqPIdaDWQa76h8/AuKqn0V1qCNFIIaj/b+WL2eVHdUIlI7
	fdTSxkV3g8FUVWvPyzj1OFXQeq0xCnap6n9hhhJSvLA6MParrwMR7sCZ5kXsOb9dyQQ5I2tw8EA
	kd6bycvzGCNlpEaEkwAo/9jFtbDBz4/b0zVFVAmmg+6k7sj6Cf5ifFme6nBYThN8gI0GuQ3Sosd
	hs0+UTa27JZXyO0/TFIxs4k3S4pt2FbzuVHX8cedgvaqdfeZ+wpkLNDrzhU/bQmlAsihyBi6d6F
	a3DweYKUe2dg6DXf/KpiDpFRNt0bsPSqPZMyuwkrG2yjh+OyA==
X-Received: by 2002:a05:6402:1e92:b0:6b5:87b1:ba05 with SMTP id
 4fb4d7f45d1cf-6ba37ed95c8mr28611556a12.39.1796255619061; Wed, 02 Dec 2026
 15:53:39 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-16-rosenp@gmail.com>
 <93d0f8f0-7a0f-49d6-a956-b66d75c4167d@gmail.com>
In-Reply-To: <93d0f8f0-7a0f-49d6-a956-b66d75c4167d@gmail.com>
From: Rosen Penev <rosenp@gmail.com>
Date: Wed, 2 Dec 2026 15:53:27 -0800
X-Gm-Features: Aa3M54r2zQqhQsrXOIA34eY2Nzf1O-HUweCAeb6VpCHIa5KHtPeOhAKAZ6jFels
Message-ID: <CAKxU2N9HsxgnQzJ7KQJpbMqnZVyHYr7wsJb5FahOz9X63gHidA@mail.gmail.com>
Subject: Re: [PATCH v3 15/22] ARM: dts: BCM5301X: WZR-900DHP: specify switch
To: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>, Hauke Mehrtens <hauke@hauke-m.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 1:22=E2=80=AFAM Rafa=C5=82 Mi=C5=82ecki <zajec5@gmai=
l.com> wrote:
>
> W dniu 21.11.2026 o 01:25, Rosen Penev pisze:
> > Add labels to clarify which port is what.
> >
> > Use port 5 (gmac0) as the CPU port. No MAC address is described for the
> > board, so gmac2 would get the SPROM fallback et2macaddr, which these
> > boards do not set, while gmac0 gets et0macaddr.
> >
> > The port mapping is taken from OpenWrt.
> >
> > Signed-off-by: Rosen Penev <rosenp@gmail.com>
> > ---
> >   .../broadcom/bcm47081-buffalo-wzr-900dhp.dts  | 38 ++++++++++++++++++=
+
> >   1 file changed, 38 insertions(+)
> >
> > diff --git a/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts=
 b/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts
> > index 7655e4ff2d1c..6cb27ea2dd94 100644
> > --- a/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts
> > +++ b/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts
> > @@ -107,3 +107,41 @@ button-restart {
> >   &usb3_phy {
> >       status =3D "okay";
> >   };
> > +
> > +&srab {
> > +     status =3D "okay";
> > +
> > +     ports {
> > +             port@0 {
> > +                     label =3D "lan1";
> > +             };
> > +
> > +             port@1 {
> > +                     label =3D "lan2";
> > +             };
> > +
> > +             port@2 {
> > +                     label =3D "lan3";
> > +             };
> > +
> > +             port@3 {
> > +                     label =3D "lan4";
> > +             };
> > +
> > +             port@4 {
> > +                     label =3D "wan";
> > +             };
> > +
> > +             port@5 {
> > +                     label =3D "cpu";
> > +             };
>
> This is incorrect, please see commit 2cb156debfa4 ("ARM: dts: BCM5301X: d=
rop pointless "cpu" labels from switch CPU ports").
Indeed. Will write a patch dropping label =3D "cpu";
>
>
> > +
> > +             port@7 {
> > +                     status =3D "disabled";
> > +             };
> > +
> > +             port@8 {
> > +                     status =3D "disabled";
> > +             };
>
> Same issue as in my reply to PATCH 1/22.
>
>
> > +     };
> > +};
>
