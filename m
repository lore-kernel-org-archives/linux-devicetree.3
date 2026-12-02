Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796255165;
	b=kwJXKC5Z75/pigt0RTJBHBn+lS59hFP7JRiaQpbrrO5tCMDOPvLCxiMiD0+5ZxSsQFOp
	 Li1xchdAI2y3Led1tFP7RlQ2Rv0+u+hcaZrg8E/VvSHxXonO8yQWDnnHrGTncKI2ZmWYK
	 hpi+AYosKi//Dxb3yqOzGSpL2Q2KHttXfX40bEEuPF6zSgD7IR1GhhHxbsXVrxTRa27lG
	 if+VcY6DjNkRiGc6O8WN1mpCn9u+tjXCkNuLqHVvJskwAQz/JoUReWEGIQKMPCr5I8XqH
	 n1ShhkyJTAwMJo7NmoGPirg4+RwisfMIsjNY38mQc2AZEdC+VfAcYn+952FIPIoe44g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7vyrNaSvrYXMkcI7aPTcQKUkGmbHIXeRGRfnmz7C7Qg=;
	b=ZO2RoLLl+VDR1+CX49vmT2ZfkH8nO+jPjtLN/oK0qQQ1pPC/3kwwlvVGhNC1JnhSWIGY
	 dELLiujjXK+yuAf/q7VJB5DS4XUUP70HP/Hrs23XVfTTrGoAYYPoudpnCPbZK4vMdGF2q
	 Y+YSYhxxn2gm4vs/rclb19qNLaeAGnIjPR5FCzQoHUPso98TEHP8lP3jKPrsnELb5Pjnq
	 wUXosaM+YV9BsEZqxy28qzHIyzJXPYucAle6URnfDCINVd5kkIPQX34MKlzsj3672mHLT
	 08rNxzTDkkLeOKdnA9CyOgT+11Z+YBVlaOh+GoIm9uChTLDq1XY/2v0TJL0IcgFF3+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VHIDsXbp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD837606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 23:46:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD837606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VHIDsXbp
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso13486433a12.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 15:46:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796255163; cv=none;
        d=google.com; s=arc-20260327;
        b=U/ksNe0lhMUU/NBaDuIjlzHb2ZEZfM2hXbMKtn3wmjxF5u8RISEbHOPIK06mL1UBiQ
         v9eybDvklQVtfgr+LuROJ0JpiE+xHdUWgPuLfIx4qQfE+KZPI95Xjkz8Bbt1wFVNYcon
         81vWsG6mhRDWOT/s4ZCAMkIU0bmbjDyqm8e1i5mWMGJEgrLx0YWug6vqg0HYSyO3t+L2
         9RzWqs9sOeK7ugu8IeLH+yav+OTBC6JcUH5OPxUL8BUszcULiOTxzUu7cnl+TTEZaGsX
         Hvd9UiFYTLyxRkHwBfbkcjyuIdZdI4uJKw79fES1ktd0DREpVEHfG6rNOLvmYjUXaME9
         uw6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7vyrNaSvrYXMkcI7aPTcQKUkGmbHIXeRGRfnmz7C7Qg=;
        fh=ubigcSc2G3EjkcDQZjnVx1+2PlgK2xeeZwAbN/bTyTg=;
        b=D0+rGtiXegjiWUOmZPTrrxkyoHxFKux4R4Mm9Imawju5f09cIJrJLBkvcvrLcTNnwE
         f8R/Gcr948XT/VfpnlGnG/tOWOgkGJYjURJTLfP9xV9J8C+p9onYwKndFAkLifU86yFM
         b3n3cX0apxEf1KGtRnQ09NjwAXzhUddURL7N3M98EjwuSXGVhXxrtMUj8zjUf+pTXZPf
         8YL+VN7DHCNeveUIwuFBEQkfthyJqSF/eiQiiDSYMdSYUFFbVF77mRz69wlmfbTHUHe/
         gov/e19mdEzT5lUxj5hV7jkyhwVnUwktnivE4VGTzoxLHpaJNJjMsWCpcUohjcsegwgl
         4jDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796255163; x=1796859963; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7vyrNaSvrYXMkcI7aPTcQKUkGmbHIXeRGRfnmz7C7Qg=;
        b=VHIDsXbprqUwmNUaFWG5pSzP0HrW9/Jt2FGvT+pG46I8E8dhQPhiQR+T75ko6BJzBg
         9loRDaNEjffbNTXZVvD8xRFmc0nbj2zDAd1D4h/wkocihyQljsN8GUWQuGHwUZnfh7WM
         K7jKjJ4fdP5MffJ02ZOfQbefvOyCGYQYxmAghpjJDZJG+6TbC9Q9FUdJjYqpR7+pAtXM
         UhIoZ1tkpEyph3WF3ASrwgv7A+lcZp8+u8KthABLI/EZoys1JJyvmkWe9MujqCqrhRmu
         Hk1bGYdQWXO/UZrutNkHnPWwWU0JHnp+rrydnsOGIjCudxnDhmdIwGAq8cImUmjZWBq5
         PPWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255163; x=1796859963;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7vyrNaSvrYXMkcI7aPTcQKUkGmbHIXeRGRfnmz7C7Qg=;
        b=F3Mk+zmAgvOE6c9gR+Uu2s9JHaUZ9yEPrNKuhqzcqa4cEsO1nZEAgLNxVFKzJLMses
         k2ytQcwPJMKcPPyRJY7tLdJLcPn6lZXu0S5lSUlqEIF6S4SUJLW0iV0jR2I4rjMkTjnU
         OVRUGZtCJapBqAk6alGTPOUnhIKXUhMMNCul40NqUdKf2dLVcND+U5y2KKfR8P3B3xKo
         IL1zZ494oEF9QGPo3CUcw9mseB47kzjXN2wjABaX5GF9xicGJZpf+9BRFOEpR1cd6+4D
         yl4bbCXw/g87o3o30MpeizPBSB29YmFo9bKdCqVbx+hlqzYxFOpKXr6Y5TjIJNsO3FVd
         clXg==
X-Forwarded-Encrypted: i=1; AL+hErECZSVqDIs/KUqoExaNl2suAlrkH06RdOjTAIbPNRswdyol8XXvA04dQb9aJMZVRsRmEI/CzDCmahbs@vger.kernel.org
X-Gm-Message-State: APuU4Z+KTFWSUAYjRIlEY8A+PCsRyOIO688wVEeLJckZYoXYCjLTM88x
	B7WD4zA1j7iJVX4RmZP8a3ZH3uL0J74eZTiajF6m/4YRMIUcbQ8AbT0kC0Ad6MtUVE1iC6wX11z
	snkAsaQzA0Re/UdUDYwRF/XnV10+cO04=
X-Gm-Gg: AZFdTZdTjU1XjNXV229BXqNgTHU7h6oMOTX/VLG3wU1zIx2t+kg2hRvzxxVhmejuisy
	m+qkfoKwzxXzrDi3dohM1cJ0pKxgD8DNbDl+qOJDv0QtSfxfm/CqT+9Esx6ea1yGUC0o0ujponz
	MrXolq3q29kSsnzC2iSfATybTLk3/BBRVNYIVFiXYuwJ7cui8YfzcuxTlw+TiOeXk56oxkSnB8D
	mPMW8AC4UBXEL4IMHhzzE2bm0UvXNqJ1+TtV7aJmdD4okUriaQnqBw7kZsU+u/ZLaLayufVmEql
	95Z5+7ZRkbH6snLfEnGfETMxthyFts18HN80K6LYpRHU2N/Slcd26DfVjBaDEb8k1VogKbb7lWD
	+WbwlLFYlBnluTcMvC0qr7lxe/+cAnb0DNlfTLcC4TuJ15tTJRvrUuza50iD3qE1DeXrThMvflz
	j65LE4SlYzwPt8tqS0hY2DahaZbjTWTgKDW1iGFDxmf9/oxWFkYKT13Uo6LdXDjtdq6GeGM2oFc
	q5zuax2ep540dvJuXc7JwquD1dVOCMDpp8RzS7pUQmUH/7EOw==
X-Received: by 2002:a05:6402:42c7:b0:6bb:bf76:37a0 with SMTP id
 4fb4d7f45d1cf-6bbbf763954mr10374693a12.32.1796255162993; Wed, 02 Dec 2026
 15:46:02 -0800 (PST)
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
 <35b78c18-a89b-4489-b69c-e1ffd8b96fdc@gmail.com>
In-Reply-To: <35b78c18-a89b-4489-b69c-e1ffd8b96fdc@gmail.com>
From: Rosen Penev <rosenp@gmail.com>
Date: Wed, 2 Dec 2026 15:45:50 -0800
X-Gm-Features: Aa3M54rvF-ySrgzNFW2_-rhdR2NCEbcMmDlRbwunSAhteV4Hg-W4JH3NoeoFxC0
Message-ID: <CAKxU2N8ai3fi5tsuf=uVebm8eTH-kM_s41PenJBJhLS72rm0YQ@mail.gmail.com>
Subject: Re: [PATCH v3 01/22] ARM: dts: BCM5301X: AC56U: specify switch
To: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>, Hauke Mehrtens <hauke@hauke-m.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 1:15=E2=80=AFAM Rafa=C5=82 Mi=C5=82ecki <zajec5@gmai=
l.com> wrote:
>
> W dniu 21.11.2026 o 01:25, Rosen Penev pisze:
> > Add labels to clarify which port is what.
> >
> > Also set WAN MAC from nvram, which is offset by 1. Set in dts to avoid
> > having to handle this in userspace.
> >
> > The port mapping is taken from OpenWrt.
> >
> > Signed-off-by: Rosen Penev <rosenp@gmail.com>
> > ---
> >   .../dts/broadcom/bcm4708-asus-rt-ac56u.dts    | 37 ++++++++++++++++++=
+
> >   1 file changed, 37 insertions(+)
> >
> > diff --git a/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts b/arc=
h/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts
> > index 708599f8c4be..574fc4f76e75 100644
> > --- a/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts
> > +++ b/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts
> > @@ -106,3 +106,40 @@ &gmac2 {
> >       nvmem-cells =3D <&et0macaddr 0>;
> >       nvmem-cell-names =3D "mac-address";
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
> > +
> > +                     nvmem-cells =3D <&et0macaddr 1>;
> > +                     nvmem-cell-names =3D "mac-address";
> > +             };
> > +
> > +             port@5 {
> > +                     status =3D "disabled";
> > +             };
> > +
> > +             port@7 {
> > +                     status =3D "disabled";
> > +             };
>
> I bet you did this to make Linux use port 8 (that's what we did for
> other devices). It's incorrect though as port 5 and 7 are most likely
> usable as well. You shouldn't disable those.

Yes. using port 8 adds functionality. using the others in addition does not=
.

Multiple ports are currently unsupported by b53 AFAIK as there is a
difference in tagging.

See: https://github.com/openwrt/openwrt/blob/main/target/linux/bcm53xx/patc=
hes-6.18/702-net-dsa-tag_brcm-use-the-regular-tag-on-other-BCM58xx-CPU-port=
s.patch
>
>
> > +     };
> > +};
>
