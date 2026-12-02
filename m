Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796255430;
	b=deyAbx1WhZ1hcoyf6yRbwJdzyMnTKc850MsC+G/ztq340AwRjamTJmLQ510zQxa40m8f
	 BUnh6PxYSJbecmEV7CHH0O3OSugIIrB41eA1JC/Ki2ymQOFroqz3qhYOHEGIoO49PnwKJ
	 gz12+IEcB2lTMGQnSAS2WuJX4jNrfVSHyDM7udBnCbJzSSwE88+D/gh0puraN1FKxgE3L
	 Y7fow7FpUsPi3IxM8uhLH3sKnE4REvtboAgTf+KvqdD6DDHGLUOchYdUgTbPIssJJ3nef
	 M0VxYFP2lGIbjoZDtWBtMLVfkQTaD9LeJ5CHMGQYxXKaoql/Hok83Hq3KQswc0vPBmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WKmwxMOPMsYgCZZZAr6zavM/wpKAsDHbV4GkbB/UU8I=;
	b=v9VqOm0rtLOlF7OXjqfHvK6ptBvTSkNaw2yID8Ex39M7fwQFcReR0NT9ruwwhcibY/nv
	 vmwqkKHf9fOLZUdj2wUegxe/K34/MCF7JbPToKXnFaGmuCWfa9SxE1ANiSjqSIRa2NpM+
	 k3BRnl3d3NbxLXQoV4nirPhwYOaqWcTeO4iJPCXLYQ1v8EhziSs4n2KJ2G67dbdSrsOjB
	 I6j3Pdhgq6wRkwTpRPC6uvfX9/9XPkfzfLj+cqPdhPjfO3CzSOil2aMGq46YvnVvAo32V
	 1j4kiYXZwKumStRqrivutysK0bIo+L+o1h0ln2waTxXj4KM46LYijf6scsOsr14IdfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYhkDjEV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF8B606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 23:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EF8B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYhkDjEV
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so13996953a12.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 15:50:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796255428; cv=none;
        d=google.com; s=arc-20260327;
        b=hJH2aIYARAEi47YA8h+7RBfziZZyFXy+pl7E2Lt3ZmGTaC/7VbJM/kiIQwgoA9aLG3
         dEvvJ19lA0TV1Ue+fI5CCFcyQvahTYTqVpWfpc9OqBsu6GSGfwwJhimlMIyN8lb0Vga4
         LrYMjUEPxnVjRHdrp7b8i3Lka/PFCA9DBT071lGp+DRe6nJaQxjUWfjtUIqdSUODKO6L
         Y0pb227v0xsV5rDW9IXCLZqZhRanlePP1ruzHf/acwXF9Cv33gxU+WzxiWtcFFXkdjwx
         xL6TAiYEphDkfi63dnwRG4QRbPcKxgmUN1FzHhsp0aCzQ4Zz8g+TqXEaAA7+rXDc03J1
         uUXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WKmwxMOPMsYgCZZZAr6zavM/wpKAsDHbV4GkbB/UU8I=;
        fh=4gNXY+5WmTb9DI4naKiNwF5SsZnjgn8HggnDLswhuHQ=;
        b=KoiQZuq/Hrlvuo/01fXQwPOqwJHbxLOpwbGY0RBjCiyLdFG+hOnewaPMmuZ4uOnvAl
         ysr8TC0FUc0JMveyznauLikXNRvDtFJE8mu5+XAyky8OILOoghc322OhWxs0ayS1nLKQ
         T4OChivT43l+KmfhI8C00b/Myn0QBSSDqKQCoNE0ClnSXtLbGVQ4vMoKxU1eFiIguUVz
         YjRG08xT6HWAT0lvnbzscW0uEX1X62mE3NA4swpgcJzKtVg4DJhwee8VNgV7SENgGhUw
         Uz3Kuq8FaOGfn3EKN5ag/eUsTCs610WNTQKkXroRRZIs0NBhezB/7wo9J448XK7y9A8R
         nWIA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796255428; x=1796860228; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WKmwxMOPMsYgCZZZAr6zavM/wpKAsDHbV4GkbB/UU8I=;
        b=dYhkDjEV+2B+BIVzdNp/OnvbeWJFc/UpmjgpO5TbLPy/3OKot82GXIQdlLxaoqQCrB
         s15KiGcuawSraeqGmky+Jl1cOwjwBhR5O8gWWR2Ahkpc5ulLhjoWzWqXOHNP36aYxhv2
         QToJIC6eKSFArfXqB3QNs/BvmbJmTVPgCvhhkbo1VZJwYErz8E0CT70Td1FbXj6Kq2dO
         3EwNI45r4eK/B2sWe6SbpAonOjJF9OPIiFFvRPU9te7nVB6WRXwQ7gzNdlZKbadHTXUG
         rrtuYzDZOK9ZdvjwiB+RLFKVjAGOOaVVz9BJ44q54cGl1qpmMF3nI0W9q8ysfUOPVX2M
         gdxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255428; x=1796860228;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WKmwxMOPMsYgCZZZAr6zavM/wpKAsDHbV4GkbB/UU8I=;
        b=kkZkqkjpO2GhX/1Gtebk3NgHJukiWB1ZahLYrwJ30pC09SF3abin4NBXvoIylM5wG2
         T/GAY5N5ahWUCATTi3NJpia6VXzb17lIGndDGX5YLOQNuY76P3g7gfzOqKsSPB12/ykv
         JuwbMHGiEfFCdV46WBNLhnmc5YJVWO9KWXnL/aKatNpuz46lwZBIc7e8eNR7xDQ5vWyN
         d4CzWhhdco5Gl9JHUM4xfnNEApxAtHzZbNvP7YX0RLvogEB0PMTYs0kuOTYuJYSeOmzH
         gqqC8l0+tcwIuJ31KPMUFIxW2T5E+BvrwyQL92qxV+oG30/uksc8cmRszHiNuopucpdx
         zqHw==
X-Forwarded-Encrypted: i=1; AL+hErHkS8ngHxYijBDwavnn67rxt88OpFG6+MqHSpopxPrE+If+Ewco10K50Mwlz0Z6reQBR8/aZgKsiULK@vger.kernel.org
X-Gm-Message-State: APuU4Z8qJMEwVclrNds8zi7GvLLXicUsLoCx/mt8udAm6t4XDAtHoogN
	07ARfJ5EkR+lpgnmBbrARhNfukVWY+NHbvs2sFNSOZ49+Uv9mVToUmXiF5kqOEQIZ8AAIDqqSsb
	5zZ7VEawyV1AERVzyurL7COtmyZqslGU=
X-Gm-Gg: AZFdTZfLHjtBWe6w94e188BuQ7e2/JYIHoLLib46yV3KNVIBFr0bgAayvZnuzHZAZ+9
	7A5nA4dJlKu/k58XCN/bC+Q/EtlCFn71j9wKWODadrf4gvKI+NIcRkZqv6Cz/FxEdNXQQg5bfsM
	pG5w4Ly1M+wPSh7x0IWBLOwPOT/21jiVl3k23Ph9WFifz2//7lEJlOoAJ3gIMOlJwUvk3LHAe8T
	RKIadkXpFy0zxyXh7Ppa1KqODFhYFuYD/zO5XbxezyKyeVWVl2AHrjBSLg9F3L+wtte16UHT8LH
	D95pdcedWdPvQanv5fAJ8Oul6koAUN3N1gkw1chCthk2Gdra1hRk/esyqBnEMj+i8liGuyptVjq
	7z6uLPC+K44BeRUTlEkkDh7JkwLa38mY3qeXDqr1zGT8lNwStzxzsQIrzOqLANDWeQ5mQJkzh9L
	bRYTAA+HN+azuTdpa38mI7cj9Knqk06BRuf3uFywyjZKiulYiNQVBUmRJnwZ+bhFFgrsakpH4WC
	ZPLctLYKQpjM67F/ElJP3/hvJiHn5owuXkfaD+sMWRcUNynwhu1d7VoQy1PK7ZktGepHuE=
X-Received: by 2002:aa7:d355:0:b0:6b7:cad8:e3f9 with SMTP id
 4fb4d7f45d1cf-6ba37f055a3mr23515419a12.43.1796255427767; Wed, 02 Dec 2026
 15:50:27 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-9-rosenp@gmail.com>
 <8680adbd-59ec-4c43-8336-971923ef1f4b@gmail.com>
In-Reply-To: <8680adbd-59ec-4c43-8336-971923ef1f4b@gmail.com>
From: Rosen Penev <rosenp@gmail.com>
Date: Wed, 2 Dec 2026 15:50:16 -0800
X-Gm-Features: Aa3M54rxTVeAh4JInj7GgZi4Au7V85PP9lsbNhji_dBd2bGZOomi86qI3XDZZD4
Message-ID: <CAKxU2N-do24o93guKSsm=SNM0bvLq_G7+z0StCOuOej59-ogEQ@mail.gmail.com>
Subject: Re: [PATCH v3 08/22] ARM: dts: BCM5301X: phicomm-k3: specify switch
To: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>, Hauke Mehrtens <hauke@hauke-m.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 1:19=E2=80=AFAM Rafa=C5=82 Mi=C5=82ecki <zajec5@gmai=
l.com> wrote:
>
> W dniu 21.11.2026 o 01:25, Rosen Penev pisze:
> > bcm-ns.dtsi specifies a default layout that is not correct for the
> > K3, which has three LAN ports and a WAN port on switch ports 0-3.
>
> bcm-ns.dtsi doesn't say anything about amount of LAN/WAN ports. I don't w=
hat part of bcm-ns.dtsi switch description is incorrect for K3.
It specifies port@4 with a reg value. Should be disabled.
>
>
>  > Port 4> is unused, so disable it. Also allows setting the WAN MAC addr=
ess
> > properly.
> >
> > The port mapping is taken from OpenWrt.
> >
> > Signed-off-by: Rosen Penev <rosenp@gmail.com>
> > ---
> >   .../boot/dts/broadcom/bcm47094-phicomm-k3.dts | 37 ++++++++++++++++++=
+
> >   1 file changed, 37 insertions(+)
> >
> > diff --git a/arch/arm/boot/dts/broadcom/bcm47094-phicomm-k3.dts b/arch/=
arm/boot/dts/broadcom/bcm47094-phicomm-k3.dts
> > index 5b9250976f13..018faf90fd4d 100644
> > --- a/arch/arm/boot/dts/broadcom/bcm47094-phicomm-k3.dts
> > +++ b/arch/arm/boot/dts/broadcom/bcm47094-phicomm-k3.dts
> > @@ -52,6 +52,43 @@ &gmac2 {
> >       nvmem-cell-names =3D "mac-address";
> >   };
> >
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
> > +                     label =3D "wan";
> > +
> > +                     nvmem-cells =3D <&et0macaddr 1>;
> > +                     nvmem-cell-names =3D "mac-address";
> > +             };
> > +
> > +             port@4 {
> > +                     status =3D "disabled";
> > +             };
> > +
> > +             port@5 {
> > +                     status =3D "disabled";
> > +             };
> > +
> > +             port@7 {
> > +                     status =3D "disabled";
> > +             };
> > +     };
> > +};
> > +
> >   &nandcs {
> >       partitions {
> >               compatible =3D "fixed-partitions";
>
