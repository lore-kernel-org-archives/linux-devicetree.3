Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797512834;
	b=ysZ0EIvjQzA437ZBrWxjzKGU+lTeUpH2JWH/aaoBgi6H8llxIT1rnmgdY92tdwBpjFRi
	 Cp+ZPkTeG8TvGqLsBgwRpCdsYRXD0+XNYsMKPO9d9xWfDzk+qvaFqU+bF2fSMWEfnON08
	 06CYUan0yPygB8lTYHcYHzSG69aZB47HRrvGIBrK1iqLYS+sjL4ggVhAdTeM5R/iNXOlv
	 e322JI92AE1EH95umoel4TWP4aUdTB8zAPuPYjMI1+147nLotfJuS4mhsqI52DVXoFXoT
	 LObi3YKRdfC79CgGZM6NCAF+onv6QPWp4lwiTT7s9611xD1lQ+Ojfan0d7Hps39/vEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IjriHrdgTKEj3wAPQ3AgS+xY+OfNH94OU/lF9At+TR0=;
	b=SrpIBnmj3qIVDJrdd4C8RhXXPxFq7wExLjeQBuVaeAjy/fQxep+S/mnakxo/88og1Z+X
	 69rFDz+PLVyIkHW1dZ0nZJsNTYh7n9loilJPK9tuKTwHV9suIL3ZmjsX/G1EaAeg2nfOb
	 u7eVkYK0kqeV4MEX4IPNejOJL7Lxa1Tf9Mva/qTMsdy+juJDEPJmQACDjvz85ZwG7n/l7
	 HNCjFrMCuZYHabSzsLe7vQ/U+XogpBV4ixziJX32axe4QiIlRs6r9FrH9kPIlESq1dCi0
	 nW4Atzj/Ld+JTNqcdRJ7l8EL2Bfdcu6lr4CpcYAILGSJ8avaFvF99LENIIZFZiksLjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xARjquQ9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC4E606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AC4E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xARjquQ9
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso600540e87.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 05:07:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797512833; cv=none;
        d=google.com; s=arc-20260327;
        b=pPZFFTI5FzM0iGW1J8XnkWjqVAoeDgm4k1e+E/CH5HkvUDE7oHSI+mRWIxgvILehEk
         59FC/gK350lkOYn1ixVcNE2c2Idxhq02tyT4GS4TPUET4yHBfUKiRFra2SDoNONfbieP
         gJfLEDEhhLojsI95zCP2c74+FTo0o1XmGbo7UJSqmsIqvgv2SD0AVgZ65MufAn9uLSUa
         TtTB5H0Zl2wluhkFwGgHyD4alH1DY0MgnkQoDOOTR+1Ls01P2XQHmQKMZY0TUtJamdOG
         DElyHthUmdj3X2QZr1oqvG6CYPSOVlUM+jPgwak3ZVe9Ytdpp8dxxvXjN+cpXaF4aFpR
         RRdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IjriHrdgTKEj3wAPQ3AgS+xY+OfNH94OU/lF9At+TR0=;
        fh=OUmpOATEKU4SywofkYZGrlx/+YzF3g4stdyhkvXHfdU=;
        b=ak2UEe1xmlDruWQ0fn0IKDDi83CcCU52VdsC9JWUAuRP75fR8M1EOsU25ESJTOMwKu
         6sDEUANjVyRsE2tL4zxhm0PDlatck6BlPkTQuVzpveQPw/ZdMtWkqTkf+Xdx71zt5JaX
         qFJ0S5CW+kTCdhrQVPQgskuDFjgEboQRwXZFqn/ZsorIjJytR+y3ymOuJto4JONg5cwI
         vcE4qRvY3cQEUucJv+EVY0TCXR6pHMyByeq3LshOe1ETi0wO+3E5Ao2N0u9GNVqLTMNt
         h9aGrx1ShMKqQrakYQL/ZS8oE/m3Eudg9FYtJ2XkswSat9TE+/0haG0om+7+fgoLSv8F
         YlPA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797512833; x=1798117633; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IjriHrdgTKEj3wAPQ3AgS+xY+OfNH94OU/lF9At+TR0=;
        b=xARjquQ9vRCk3PxJgFMLr3dS+lMvmYKqgG2OW+yt7JqUi00M8feYV1TcKZy36ATCIP
         s/T0T12pfNUHsdP12eYUH5kN0ZlytLsIj2K3iD7bI2M9bGb+E/0zNc7U7oYW4nCYaZjb
         8qeT1AT+L3Ltyf/061KaDI1xLzYLniV4a/P6w0/3GWiDxDiLGMIrwvvxZY0Al1oNiLRI
         MpgJQIuIt6GZ+R2MJK5GwQ/hYpIqO5evnehDItPouiF2L/R5EAqzFwWluI+1bOZ6DuTV
         kVViefDurRtEGz+F+0LLmsCmt0XazvuS8/2hW+udjKUBZKOILRMfkVxrTinZs7Udm+zS
         lvcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512833; x=1798117633;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IjriHrdgTKEj3wAPQ3AgS+xY+OfNH94OU/lF9At+TR0=;
        b=tE9k7nVqp9iR1Ip6C2bA0nfC28psQsbytHm1IuOGnzCPOGBBoe/orwjlxBg+99B/1v
         MOs4J2IBtBVabNY7LRv4BWDj+/t8N/PepJh+al3gA+l/3WIm3XbXOuwn7t/6qFQARABX
         Z82ODzbV8YbXp7VXRoDseARYBxpNC3R8dY55jD6t4ow3YQKJTPsp1bQHvqk+BAHx18XJ
         Y28RBoO4zBfdz/iMvYSMoIrNHE9IhQh8ihPMA+6FrPYVNNzXOk1XffE1qqIna3cTs+gW
         xPeykQyVjCtcfuYWMTH9sDP7g6Jrluxt5wzSP158VdhWK3vYLMExkQlkCAhovwcENrb2
         CwTQ==
X-Forwarded-Encrypted: i=1; AL+hErF4DLobX2IN1c4m10Rpxvjk+GP86ERxUOFTi7g+ydnOL1+Qx9a2S/rfoKb2D5xql+RAH24mmt2llAI6@vger.kernel.org
X-Gm-Message-State: AB4q+uHWXDcJraH7WFgHidLUM9u5jRLKm30xE4VnUioeIVhXkmp2s/L9
	uRkCNG1L7cxWJeQ+Cmo/JeB1Fkfbuiivwx7645JeY1EqQsmsK0jRFSuX4It4rFmH786fCJQ0uKl
	0XSYaZvPHZQ5WMOCnHWQ7l4ekuebjHJE=
X-Gm-Gg: AZFdTZe4OftT/eTfwAcMeoP/V0ygU77LD6W1ikj2JWB/WGuu2GORHJOGV8o99irVLNB
	XOLMI0DVZsDGNIL57Wf7G5Ld/EpxX7/XQhXZQIcCjlaBuy+72pl3zfk7Sf5Uw6ZBPFRZ9kpM9M2
	GLGKFitOsCaCPR/XcHSqRv4lu6hOM52y+tYu5rci6emNyqk7dvvfSPdj7DbwdmQY8TpKJYxgeWP
	FHv9Zj4lHYpdE+gAW9DsNm2kFJbBRF/mUrOwzNFfcieRIIYsCUCcY/0J872lGHeT2jYAVdsUJOy
	xs5p4mItRP9RxazrNia6M/o3E5aSh47y8P/1mYYFRAgbhZAtuPfN3WsOnChp70WJbDRHKPcr/OJ
	sjQvt3LIwdwR/qRAp8F1GdULw8HYzeceKdb2ifJayRwMMbYCzHohLDQP41eP8MG0F3UJkNGa7hX
	Rwwt7CJdgdbxtPSZyoEkDJ45PY3tCt46b+W+eImPu3+sn4xtl0e6PTytqPvaEcnLRbnu2/
X-Received: by 2002:a05:6512:224c:b0:5c3:80c9:2b91 with SMTP id
 2adb3069b0e04-5c55af1987fmr682443e87.54.1797512832446; Thu, 17 Dec 2026
 05:07:12 -0800 (PST)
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
In-Reply-To: <90c7d94f8a1f4e476caf3ae1d571c66ce004bd08.1797508448.git.stefano.r@variscite.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Thu, 17 Dec 2026 10:07:00 -0300
X-Gm-Features: Aa3M54q0fNvJqo_VZtCTKpAUe0m82tkMAcbwpy5_SF38fh1skeTYsRrhDWpdTx8
Message-ID: <CAOMZO5DiThvK=LOUUnS2ri1cC1Rr2nmq-6wvAQeV1N87Mx1oUA@mail.gmail.com>
Subject: Re: [PATCH v7 11/19] ARM: dts: imx6ul: Add LVDS support to VAR-6ULCustomBoard
To: Stefano Radaelli <stefano.radaelli21@gmail.com>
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

On Thu, Dec 17, 2026 at 9:51=E2=80=AFAM Stefano Radaelli
<stefano.radaelli21@gmail.com> wrote:

> +       lvds_panel: lvds-panel {
> +               compatible =3D "sgd,gktw70sdae4se", "panel-lvds";
> +               data-mapping =3D "jeida-18";
> +               width-mm =3D <153>;
> +               height-mm =3D <86>;
> +
> +               panel-timing {
> +                       clock-frequency =3D <35000000>;
> +                       hactive =3D <800>;
> +                       vactive =3D <480>;
> +                       hback-porch =3D <40>;
> +                       hfront-porch =3D <40>;
> +                       vback-porch =3D <29>;
> +                       vfront-porch =3D <13>;
> +                       hsync-len =3D <48>;
> +                       vsync-len =3D <3>;
> +                       hsync-active =3D <0>;
> +                       vsync-active =3D <0>;
> +                       de-active =3D <1>;
> +                       pixelclk-active =3D <0>;

According to the schematics:
https://variscite.com/wp-content/uploads/2017/12/V2_VAR-MX6CustomBoard-Sche=
matics.pdf#page=3D4
There is an LVDS-to-parallel converter, SN75LVDS82, which should be
represented in the DTS via the ti,sn75lvds82 compatible.
