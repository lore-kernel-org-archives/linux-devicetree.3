Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796257948;
	b=vGNMTOvav956DEK+R+lp2db0E5k+yL0TYxkhdw9Aau3ReURFkBozSK+cPwFYklix0zxF
	 FlwDYCPmN38Stkl7OUbOYNDBJ7RIwn3UzjTx5/3I3OD0PNdxHkTo5isI2eFxVuF6xsMP9
	 45kgs2CNCo8b6MDrYujjln3GQY7mLbuvlR0rBn3TFRrZIkLDjXPQJwkgqRJDXK9ycB8Ns
	 NGHtXf8N5Q+iHfVl3ubsq0/GyAqvQ3jjiJTv0GvzZ9q7nsURV6wifbw4Q5G26w66iTxGa
	 SUds/IFYn0pkP310hf0YmpwyhGXKUhfrhpkAQtZstek9cd+yoF5oSIrDO6+S3xPDZ3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796257948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wchSI/MJkEsPkqHeGT9M9yPnXKQb+jLrhGyBB5TT8f0=;
	b=M88jYTDIH2wxrBdGty3Rdo3PeCL1XfwW4pLX6QFIjNqGSedH1M3VrenmjDsX9T9ulhOB
	 Q6j8TkEtBKX2f4bmLmPEGWG/P+qiPV1tGWDTBf1xHZC9FhVXSuOq/cJUZXaRqmY6uhsSW
	 xEn5CIWRNFEjB25+zZXB650MwEyne9AbjIYCK5D40BB4DAIKnqQacDu+Wex6byJUuetU+
	 t/lo6xFfRYqNseiJ8rHQIRPOFxwya1uhRz8zGNrRzHUQbr82VqYhFX5ATsBD+KbS9oUrG
	 +xVqY42WBElj7l2GDHjkjbp31ii9+dA4njYhYkyFhiE1IRvhwVppINf9nNOjcmVkiIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pjq/mfuy";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D375E606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 00:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D375E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pjq/mfuy
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so17138562a12.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 16:32:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796257946; cv=none;
        d=google.com; s=arc-20260327;
        b=lGQaXE7a5MCMloccSDjD34z89uemdnxwKLsSLososg4gop3RUkaayk/hL3JlpBUJ0I
         UShGG8MMqZSpZc97RR0ESjfrMGGAE8l7D18Koo4m25t8dzWwjq09lct1vqMcWa1bZaKN
         9mc8jxH/mgavR8ykhya+pfqPGImrPyxWDiW+K9OwnWjqhNa2AUFMWhWk125OrTCZE3u4
         BoI2XBaJaTfUnWdGn1Gxc54mMSS+xGzXzlFFkprIurqGAV7OGtekS1ae78GVSxwo9Th6
         g+ogrvypdex8580F6+XgqJ0Kfo4KvLqwAC32TO/F620VCp9dvv+2KzkZRysyTelZ46TH
         elQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wchSI/MJkEsPkqHeGT9M9yPnXKQb+jLrhGyBB5TT8f0=;
        fh=NZyXIOuE3GJcVMQxIRNh0Golz2z/1LdxouMLJ7mMQTI=;
        b=PzO43qe3FlWEuvsAxlbIK+7bzv2tZ2OCA6G8YwNLLNy7kS8rHI82v3klNijFIJnmP9
         cEBWZJGQSxU36kUsg8SwLibb37Ulg/HhpqajmsCR/Op7R3lQX1klVBBZAq53y2FRV5LD
         XZqoMm41QOZxfiJscDd55bQ9vRLe90c9VhAlEMC1k0uyPwEOhWKK+9uT2zTC0k7igCY9
         Jek9GSOfzLa+1Kz98bTOHHYx1lOwo5u9Fzd7P/oDKbsiadFzRiQx4yw/7gdIyvpD1m4+
         /QcMdMN8I7QianP6OcGMAviaa6AeUEkf7SDm9MOJN+L15TMtZUvw6FWtADpAK6FtlWLg
         c4cg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796257946; x=1796862746; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wchSI/MJkEsPkqHeGT9M9yPnXKQb+jLrhGyBB5TT8f0=;
        b=pjq/mfuy9JzTUkWqOB9vQ6U6yFWWN88hXfzIl+KqEV7A8hzwvLmSfvTbaCmL1BjWqJ
         BtUK90fEWiNFkYLXpuORJsiUUPkwkr0FsfZmm+IyM1lP4lGQRK3Dbf+8nFkubTZodZZo
         bxK6d3IggxjCI8qN/GBWuYBENDckWVsCuKJPz8UkAYOUo4U19aH4ZCaHeWMbtBDYpncL
         Z3UXuFrE6/cBhvk0i8+sZ15IYzUJni4DhCxk+6uYAEoa05MRPxpnTfTm5WMutJyG7FiD
         C6/FI2rYH4n2oYgf5PnKnf8+4mPJJb1ECR5xMZl5n+gGYAkdquzZI5+WXX4DifalWvM3
         OcFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796257946; x=1796862746;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wchSI/MJkEsPkqHeGT9M9yPnXKQb+jLrhGyBB5TT8f0=;
        b=gwhCF07g8rxjv926YqWulM3k1KAR65NpMro8YW2WapQs0C5T06Pm4z+QwWaSm5DYxF
         QxCUZuR7m75V6gy5Ey90obaWYPUSwcigMmQx3lgADfKm4pPWhrnfVsLovMGD4AwUHFsR
         p/a60M7XRogueW/X0F6GmdslSFAH3MSTmhpi8t7Uyvsic33HRnyF7LjoGmvAXxKZc5yd
         16bsgp+4dWPBWMg58+1toPRoZOvwQhyoTBMSWEpMr8t1OzJCsFBI6KrBVZ2DSTvz1jBt
         p0x+iUfsinQOA35scCgEk12aLuSZTZjpm0qOg4ow+FayM1g8GY7Gyz1nRgt2Lcx1ltXv
         oCkA==
X-Forwarded-Encrypted: i=1; AL+hErFfM+8OkeeUUeNwcnOewWbre//YO9WpY/4WB9h7VXBxRiWcMX295UeZVXJ0l5i5LKSk5u0CnkO2KBrI@vger.kernel.org
X-Gm-Message-State: APuU4Z/Wn4jW2SaDuZej+qAt2t16f4+DZaatN8R7x0U10jyaAveYQyvC
	atB3Lt2mkWdzNoX2lg2Ua2RkrB4WhB90aIbQMtnWiGOCqnLrQ5DwrWDYUvR1QnEJpFjZx+mWva7
	FH2e99tq2Bi0cSueLtGG2Vg4sYr2FyS8=
X-Gm-Gg: AZFdTZcu0PFuOdWOwuz8JCFaQMpgfaDIMjmOMCe2pIPxH002iXapSYLzHtq4RWEt3HX
	HJQzKtHWGEzZJp1GqkHC6f4wqD3xLrLh5W1ZwNtdS/HNnvOFlXb2llz4urEYAlMRSr4bBnRT5bo
	cGlV/ofOg+2WGRTxKKyT+fbNlcC9N6ca/RXT+3OiavjPOtqEz4nfN4ava3/0fLYiIdppqecXYjA
	xkiwnijlMnPIuG36Ztfrb0TpgvxUvYmlk3FuzpbEGJvhC93OP8LJjShlHkuVMsYyzACn+LuMvDK
	qasco5BGFltuFyEWCCChCOuRWpHiSuXh+Pw/dWp3cm8O5n0NHNyBKfr2zvudffRHzWCUBQfpL4M
	7mDb7zW1TOrHLZx/MGTbyBxK6lrDeKULnH9eF3W9ume/3J1H/XbYPklOa5ZOmWUlm0NFmZHI2y1
	b5JsGG6LQ6P6eddFIlagKvsk0Gh5g+JkuGfmR+ckSPzTTe3zCV6Mi3TSeS/EdbYAAVIGj4I2i3k
	qGHmzGB3UEpeHSTfFVGvlra4HrDasMSH3pd/BE3QglfDYhB0bbLCNbXGAPvg/JTFaFzWtM=
X-Received: by 2002:a05:6402:234b:b0:6ba:6f67:b56a with SMTP id
 4fb4d7f45d1cf-6ba6f67b80cmr26444961a12.16.1796257946249; Wed, 02 Dec 2026
 16:32:26 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-2-rosenp@gmail.com>
 <35b78c18-a89b-4489-b69c-e1ffd8b96fdc@gmail.com> <CAKxU2N8ai3fi5tsuf=uVebm8eTH-kM_s41PenJBJhLS72rm0YQ@mail.gmail.com>
 <cb02123e-daff-44cb-95a8-46543c0de0a3@broadcom.com>
In-Reply-To: <cb02123e-daff-44cb-95a8-46543c0de0a3@broadcom.com>
From: Rosen Penev <rosenp@gmail.com>
Date: Wed, 2 Dec 2026 16:32:15 -0800
X-Gm-Features: Aa3M54qgOer1lPZxXFNcDBxfB0gQCLZkRR-nFNA2OcfdKKWU5LSfGvolJ-Om6Vw
Message-ID: <CAKxU2N862AOv2m5HVMLP7bB+uTbN-D0r1W-vV=VZNsgbaU-0Ow@mail.gmail.com>
Subject: Re: [PATCH v3 01/22] ARM: dts: BCM5301X: AC56U: specify switch
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>, 
	Hauke Mehrtens <hauke@hauke-m.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 4:02=E2=80=AFPM Florian Fainelli
<florian.fainelli@broadcom.com> wrote:
>
> On 12/2/26 15:45, Rosen Penev wrote:
> > On Wed, Dec 2, 2026 at 1:15=E2=80=AFAM Rafa=C5=82 Mi=C5=82ecki <zajec5@=
gmail.com> wrote:
> >>
> >> W dniu 21.11.2026 o 01:25, Rosen Penev pisze:
> >>> Add labels to clarify which port is what.
> >>>
> >>> Also set WAN MAC from nvram, which is offset by 1. Set in dts to avoi=
d
> >>> having to handle this in userspace.
> >>>
> >>> The port mapping is taken from OpenWrt.
> >>>
> >>> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> >>> ---
> >>>    .../dts/broadcom/bcm4708-asus-rt-ac56u.dts    | 37 +++++++++++++++=
++++
> >>>    1 file changed, 37 insertions(+)
> >>>
> >>> diff --git a/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts b/a=
rch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts
> >>> index 708599f8c4be..574fc4f76e75 100644
> >>> --- a/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts
> >>> +++ b/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts
> >>> @@ -106,3 +106,40 @@ &gmac2 {
> >>>        nvmem-cells =3D <&et0macaddr 0>;
> >>>        nvmem-cell-names =3D "mac-address";
> >>>    };
> >>> +
> >>> +&srab {
> >>> +     status =3D "okay";
> >>> +
> >>> +     ports {
> >>> +             port@0 {
> >>> +                     label =3D "lan1";
> >>> +             };
> >>> +
> >>> +             port@1 {
> >>> +                     label =3D "lan2";
> >>> +             };
> >>> +
> >>> +             port@2 {
> >>> +                     label =3D "lan3";
> >>> +             };
> >>> +
> >>> +             port@3 {
> >>> +                     label =3D "lan4";
> >>> +             };
> >>> +
> >>> +             port@4 {
> >>> +                     label =3D "wan";
> >>> +
> >>> +                     nvmem-cells =3D <&et0macaddr 1>;
> >>> +                     nvmem-cell-names =3D "mac-address";
> >>> +             };
> >>> +
> >>> +             port@5 {
> >>> +                     status =3D "disabled";
> >>> +             };
> >>> +
> >>> +             port@7 {
> >>> +                     status =3D "disabled";
> >>> +             };
> >>
> >> I bet you did this to make Linux use port 8 (that's what we did for
> >> other devices). It's incorrect though as port 5 and 7 are most likely
> >> usable as well. You shouldn't disable those.
> >
> > Yes. using port 8 adds functionality. using the others in addition does=
 not.
> >
> > Multiple ports are currently unsupported by b53 AFAIK as there is a
> > difference in tagging.
> >
> > See: https://github.com/openwrt/openwrt/blob/main/target/linux/bcm53xx/=
patches-6.18/702-net-dsa-tag_brcm-use-the-regular-tag-on-other-BCM58xx-CPU-=
ports.patch
>
> The tagging format is you enable the flow accelerator, see this
> patch set:
> https://lore.kernel.org/all/20261201182227.3990791-1-florian.fainelli@bro=
adcom.com/
>
> And in fact, we will need to use port 5 for traffic that cannot be
> offloaded so we can keep them enabled, just not in use if we prefer.
Looked into this. bcm47094-asus-rt-ac88u.dts has

&gmac1 {
        status =3D "okay";

        nvmem-cells =3D <&et1macaddr 0>;
        nvmem-cell-names =3D "mac-address";
};

&gmac2 {
        nvmem-cells =3D <&et1macaddr 1>;
        nvmem-cell-names =3D "mac-address";
};

Should it be changed with the others such that

&gmac0 {
        nvmem-cells =3D <&et0macaddr 0>;
        nvmem-cell-names =3D "mac-address";
};

&gmac2 {
        nvmem-cells =3D <&et0macaddr 1>;
        nvmem-cell-names =3D "mac-address";
};

Or keep gmac0 at

nvmem-cells =3D <&et0macaddr 0>;
> --
> Florian
