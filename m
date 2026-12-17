Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797514132;
	b=m4ySKTg5lTkv9Fp7clOGFD1YDR7bBXuKNosR+xD9rNFfesdp1a2PCRNrgmEb+aOz7Uhs
	 gyZ+vhjxFhWFvuhjOhFX/4gZo2sf6k9o3zTzSBI5fu0nHKinGFy03ffomBlf8Xd1qKS28
	 nO1EkVdHvt8tSzVIRYc+H8/cPYv7+W5a2P/2s3w4TVju+UjkUEiSML+pJfXBoLwcXyyGE
	 4jCSaKfMpSTF6Xhf+ak6jYnz46fiHztDFT8l+7eJtdAXIpEElHAEKQ/iy8FgT/5RWwA5g
	 oDiU9wxasv/uBxh2uzSdtvQSV3GZdMAJOmVhXeJ1ow4UjCvIZ21RReV5DhLEz/HKh6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hhI0qBI1CvynO33D62M73nfoS1XXCZVZlwFuq5fvjnE=;
	b=fVullYx+wedJ2B4oVghub97glALuWxy3LQKv4XFmNju6+/uGlpV0BUczbW8Jwh9VDB61
	 pyfXUzo42rNy6rkB7g/zhKQcyDhj/3ZrIejfYar8jtyfkSQgVjuE2tUclnldFKLx5M+2G
	 UngGNsj79HiW5c6iWkiNfeuIPZegfZ0Zp3fJBL4mMxQFBDigh/pVAfJSR9YK8Fj4CB44A
	 vp1WaHVLWSzJXt2aPYaOqJXtrxWNQHq396LVDv8w5sE7z9ebdwGmbtFniM/JoFgFdT8Xo
	 zc2ltdE30xGVykqeUXStU3usR9Nj1pKp4Hv5uGgj5mHribk8dSTJAm9jDBl791/hcww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egaGyf9Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC12B606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:28:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC12B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egaGyf9Y
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f046b0adc0so4276375ad.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 05:28:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797514131; cv=none;
        d=google.com; s=arc-20260327;
        b=QzpDkjt2ED+oYe7+qFuX4xCpMy4wCR0J7aZh1vII4asUR4eAQv68wb+WBEb7x5Mg/R
         zxAiEZtA9P5bPWjwFxu7wcG1wGpDJjCJZpEJ1rCg1J+dGojdXj3mBSxWr37RI6d99Zpq
         VtQUiKlRDZNVpl8DRoGC74d2cHcZnerQihV3pGcb81xx1z8+LuqL2+4qOS3J6EpRs4Ne
         YBB1xhJcSiSROavOVzmvsLbOge5ZfbZjRoYZXOHP4ptlWKFHHGGIGKQnOLWZAWcy7IpO
         N773Rlv+lKVKjff7j6WBq9ITgVU18EA0QDDv3H/i69/A42JCtVTAfLtiGoAHbVrPmsk7
         qY9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hhI0qBI1CvynO33D62M73nfoS1XXCZVZlwFuq5fvjnE=;
        fh=nRYIeOx/MWKskeQNNINZX3bd1ooQXnGF0O0LO8LUYz8=;
        b=JuAjQYGSYsfR3H68APe22CaDuBoru8Buz1uOFhF62m1539Jf88Lkeuj/zCslo1PrkF
         otVrT+o0U+Hm2441HQPgM3BYWHkdSZ7OkisxMwktJMRXszPe7REX2NI7nGF7r5w0Gg1l
         z+7Rm+eYzFtxi4xPW0R7RxeIGyBhYVTz9UApG9oKydv6iNWWsTifLyQjdm+2XQ3oPnfP
         ihAtwbZblqpzX6hqzS7AfDTYAU2i7UxLY18i/eC9G2qsdglLg52zCm+orl6BA3jQRJ3B
         IdiRK693jQqdcS1zkGyM6BP8Pq2VelGSDThazlrzC/WY0SQPQMfemarzGDHm8jSP+tPR
         zL3Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797514131; x=1798118931; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hhI0qBI1CvynO33D62M73nfoS1XXCZVZlwFuq5fvjnE=;
        b=egaGyf9YUNBeUBQlQvHAEhQKp2msdvTls9eyS6Mn1EWeH2uCWdFlHTe8UYrFldLLT8
         RDmICKe6g1M87tfWjm8hR9rtIyTijdpLEVXA1VP9YsPiZ3kYzHMcroCUO54tX7S3eYwo
         rtWVxrqOZn5jAtWYw5JWfM3pzeUEEdU5SOkCIH7XgZjo+t/6waQl54VrB3LNLyfhK5AQ
         iu5/S4uwyVx0o/KR4YFoa88Wm4KjxnmBNZ09jKcBvWfv5IhU36rmnwmLtnL8GYYeWgav
         SaRgWwxw64MoE91/mJFquc93vPDuM4iL2WPhmYQ14P/IGMLpEcqQtW42QLyn5bCBrTPX
         B8ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514131; x=1798118931;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hhI0qBI1CvynO33D62M73nfoS1XXCZVZlwFuq5fvjnE=;
        b=2Z3KXkUBodfIBEMCn8W1aGu4JxlBJ574rWxDP8crGYu303MRKeJRgdpa++s1BqcHJy
         ffKDOyF2wCn6gOE57ec8d7mKW84UYwza+rYLgyHwdkTN/p4G374caTSNp8eUt4kvQoxY
         AAni0KtszCrjwgkCQDOKlFYI4LJdm/5Ld9w2axiYcNL2628+DSBRAuWrPg2NI8lj9KEA
         FF7wgTVYc3x6lvnnNGOby1D2j6niCpo1q/gvp/kYMwD3O/isFMwRJfhJcwqXrHBl6D44
         gN8YyL5vazuw2SX+g0xL7ERJ4oYPDCh4Vwi5pVnfg9BL3wbTH/EeS3iihIYTaIkEZ2Cn
         bCaw==
X-Forwarded-Encrypted: i=1; AL+hErHkSWfkuNiJua25Xkk5rWdNgtrKbjsuzr/cJmy1GWtJWjQJ+3CvyLMern6Fyh5P0bnJJg8ohqlU9NM2@vger.kernel.org
X-Gm-Message-State: AB4q+uHqxzSJm6Xc19PEsM4lFSdcbh0L4i+mDgljSUq6P/h2M6eKK3l5
	clsET7gDFhh/+VQNdqzNd+Iqp4pqt6K7hU0XTn6uvq3Oa4M3Z3c5Y/Z4VzNQ7+2Nofh88EK83Aw
	zGxQWdwviM8Cs1Ma4uhdt+KE06ecH5h4=
X-Gm-Gg: AZFdTZe/wnX2uvtrYNfCMqwbM/0rleZuL309ODPJE6y+jrJMLRzjQTtYHSQfnWypy4l
	EaLjXh4z1Ib3y/VLgvjoB5z62BMvIH3rGKV3zyam7gwBCO31eIi0e/wiB33SFAOUxhGzdH4thNx
	cgULTN9zB72llNdmxztqJbc1+Pz7JCLCssnzaVgU3bvFABGGKl394LdYzim74D7PStUQj+BrIj1
	FsxVYGhC8crCdPzQx4hQaHnPw2iWn7+BaA066Dum6c/MlBJWihS3luVFn/I1pA0IXKnIsVJID6B
	Hy0ji/hnd9s8+CJxGROFe5YLE2TEcbES9ZAS+sx5yWTQzQuzk4tvFrt/z7HZ2iBonEqAq9QiPCR
	+CwXZy/71o0gMP6FyO7TmApWTAlOpBd/ZDvj/eoCaQLoJRFahrdMsFPLbzgxJUuxb+Kf/wFF6iu
	Fmx70lMu0TeASQ8Hx8zG97y6DRBeZGAGRhtenFhfGqDo2MbE8HL+6RaREnNU0ZwMai1qs=
X-Received: by 2002:a17:902:e74d:b0:2f0:7a7d:d49e with SMTP id
 d9443c01a7336-2f548b72181mr16556445ad.35.1797514130912; Thu, 17 Dec 2026
 05:28:50 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797508448.git.stefano.r@variscite.com> <90c7d94f8a1f4e476caf3ae1d571c66ce004bd08.1797508448.git.stefano.r@variscite.com>
 <CAOMZO5DiThvK=LOUUnS2ri1cC1Rr2nmq-6wvAQeV1N87Mx1oUA@mail.gmail.com>
In-Reply-To: <CAOMZO5DiThvK=LOUUnS2ri1cC1Rr2nmq-6wvAQeV1N87Mx1oUA@mail.gmail.com>
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
Date: Thu, 17 Dec 2026 14:28:34 +0100
X-Gm-Features: Aa3M54oEy2I__H3h-QQz2z4XYcJo0csjFnEkOfSE5uNayIMXHzE0myurD9MnCZI
Message-ID: <CAK+owoiOE=gSkBc3ugDHvZSQiyDENMdXUvxqmq_F1Rqz6dfR0Q@mail.gmail.com>
Subject: Re: [PATCH v7 11/19] ARM: dts: imx6ul: Add LVDS support to VAR-6ULCustomBoard
To: Fabio Estevam <festevam@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, pierluigi.p@variscite.com, 
	Stefano Radaelli <stefano.r@variscite.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Daniel Baluta <daniel.baluta@nxp.com>, Joseph Guo <qijian.guo@nxp.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, 
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, Benjamin Hahn <B.Hahn@phytec.de>, 
	Mehmet Fide <mehmet.fide@screeningeagle.com>, 
	Markus Niebel <Markus.Niebel@ew.tq-group.com>, Leonardo Costa <leonardo.costa@toradex.com>, 
	Antoine Gouby <antoine.gouby@toradex.com>, Hugo Villeneuve <hvilleneuve@dimonoff.com>, 
	Marek Vasut <marex@nabladev.com>, Qiu Guochang <guochang.qiu@cn.bosch.com>, 
	Shawn Guo <shawnguo@kernel.org>, Antonin Godard <antonin.godard@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 2:07=E2=80=AFPM Fabio Estevam <festevam@gmail.com> =
wrote:
>
> On Thu, Dec 17, 2026 at 9:51=E2=80=AFAM Stefano Radaelli
> <stefano.radaelli21@gmail.com> wrote:
>
> > +       lvds_panel: lvds-panel {
> > +               compatible =3D "sgd,gktw70sdae4se", "panel-lvds";
> > +               data-mapping =3D "jeida-18";
> > +               width-mm =3D <153>;
> > +               height-mm =3D <86>;
> > +
> > +               panel-timing {
> > +                       clock-frequency =3D <35000000>;
> > +                       hactive =3D <800>;
> > +                       vactive =3D <480>;
> > +                       hback-porch =3D <40>;
> > +                       hfront-porch =3D <40>;
> > +                       vback-porch =3D <29>;
> > +                       vfront-porch =3D <13>;
> > +                       hsync-len =3D <48>;
> > +                       vsync-len =3D <3>;
> > +                       hsync-active =3D <0>;
> > +                       vsync-active =3D <0>;
> > +                       de-active =3D <1>;
> > +                       pixelclk-active =3D <0>;
>
> According to the schematics:
> https://variscite.com/wp-content/uploads/2017/12/V2_VAR-MX6CustomBoard-Sc=
hematics.pdf#page=3D4
> There is an LVDS-to-parallel converter, SN75LVDS82, which should be
> represented in the DTS via the ti,sn75lvds82 compatible.

Hi Fabio,

I believe you are referring to the wrong schematic.
The linked document is for the VAR-MX6CustomBoard,
not the carrier board used in this patch.

Also, this patch does not introduce any new LVDS functionality
or hardware support.
It simply moves the existing LVDS configuration, already present
in mainline, from one DTS file to another.

No new hardware components are being introduced, and no
additional bridge needs to be added as part of this change.

Best Regards,
Stefano
