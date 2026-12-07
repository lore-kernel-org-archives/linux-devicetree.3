Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796672280;
	b=lQqZkS00waglX3gmJ88AYfFqZwk6gzMx++8OxarytKwcbXQqC50UDEl880R62KkkxbB3
	 AzXnS2K7ClgbwTVdnkZGHYpYrqZAw5FskbPmw25xlxhR8OUfFdnD9en5WxLffc+m28Dm5
	 Jm2xtDF6kA1wAW44EgPzY0XuABaO0qfa6+FB/J+RmyVFZ0HIKedF4mlA27DLlauAWHf5V
	 G8AYCS8gVkz44Mm7WlJuRRJ1ygtQLJ+ePPi3s2d3rcElM2dT34JlyJpHLQ9Rt+fJ2N4pZ
	 b3vgrgURCvRcDUhJg14UQcVUvf8Ti/JEG3mesWaFg0i2e+WKBZPWn7V49wJ2tcB/ZaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bTt7ZbFw6HLrOeTDnGPY6Qhk/zY2Wvu0k/RJpBq3HyA=;
	b=GlWmoy3G9SuyLhtzeOieZoky4KSTpY8Md+G1EIsMLE0TJ4M/ObQEAVjobENQeRa3G816
	 aCAr+b5GDVBqTBqqXJ4YIw28WzIiYuJRLRCvhUhR7SVnhIt3eca5cMIewr4AQJ7zxNmp9
	 QaY8OvRasaYddQljFhfYDlPsUZ1FzBgeYYfuer8N5Fjtn98i2vOziY5KmlBkxc1KaJzRK
	 Nsu1KsX6udZ9FdSF4eBpdcPOb2OV3xAtS0uB1alMqyOjii4L9plVY7p9n1qEfYryRD38J
	 fU7727LdHAaY7XhT0dqlh6BwH1ZBhIpGxClJti5Q1ymfXWbaJuT8M4TVQSYQzx5yyJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f81KBC35;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 138F1606A32D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 19:37:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 138F1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f81KBC35
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3a0d969c4so827756e87.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 11:37:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796672278; cv=none;
        d=google.com; s=arc-20260327;
        b=jej7l0BBWx+9sY90uD9uo+vyTlUOkXfmJ7SRXUuc0yuK/FlpRLK5UA1rnn+HHjesV6
         ITceFJS9vXJrUVczNjQHlzkypDwlr+Hm5kpA6KFiEFRaKsnyqaHMS06LfCGmOk0ES67A
         kHJwKmx+h56CRsvJnU7Dc6kWiZFULugcAnyrqM69lAu8FGjUm3q5UASCqXGWzL7jjnqZ
         WD2/CKysEKc8sMRLFt6LAojXTbVS2nWQ7NoV5W4GQzfJAHKeSzgJ65L/p8CEoi0acjwD
         ZLeXJyZZ2fUW5k2R8gEsfM3fc+2HVqceRn1xy9KwpdiedWkt5qFmqM2+xkyNR/WIxY37
         Zeng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bTt7ZbFw6HLrOeTDnGPY6Qhk/zY2Wvu0k/RJpBq3HyA=;
        fh=HJMak2z+vvbb9H5gSsmEwX3B32wgb8mTO70jgVl26eQ=;
        b=Q4DCdNfNndDkUzL1xjr2KY9i+4p+98bdDrang84/gNQFikHvFIVy2nQrgLpxfz1L0I
         kF6OwrFcIoNZErAc+N89x+ZrspMtbGsvzTgldYzDQqxCAiyoIHly3wa6zy1F57IeuB3v
         JJwa1wCfwTlg9wLDhDigiv4ezMAcpBi8tOR8WdD5UVxcW+tlmuO4mQobbAyaMDxbo/rW
         W1ndP75s5qb7WBF0lgVzGxRZguNdwq4zOBCHSCxHNOQSmn7WBjNRywYylrrjSpnSEKv7
         TycYDN1YdOzyMqMPdLlK3xvg2AJPVaiq0DRsaOyk+fCz88UqZR+AbAjTEG8QKURFcuh/
         FaBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672278; x=1797277078; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bTt7ZbFw6HLrOeTDnGPY6Qhk/zY2Wvu0k/RJpBq3HyA=;
        b=f81KBC35849FPVIvp8j9TtjbY+QE9Dw0DmMfhRbi9AKupUvQad34AvXsEO9YYPzFd+
         j5qYqyRsCETz1cIaAU/VSJEdnwmEpwathcxThgTD8BfwOtbR66Eq7uS0djGaF6R7oxJu
         z9/PPg4PXt4mTXczixBpm9Q+Nixfrhpzt5w0vobN19o5XsEiMMTwxKo/ye+/bCeQoPn+
         tp9W4Ue++BBz6vF/NFPyU/3h/JJWvG0kFXyRpciWxbv7HetGAi2nVVBQmlxB0mhu1j0t
         kKQQDEu+dFKCtdl773F1CwD5L/LqEdqZ6knadFOpsbt6mJHP1c1RALcG10UY0rrwH8cw
         +mqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672278; x=1797277078;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bTt7ZbFw6HLrOeTDnGPY6Qhk/zY2Wvu0k/RJpBq3HyA=;
        b=13su/jmQ0n8Iv667OpX/t3Nw2Vo5mmdtyNMkhuwR3O9UJ9O/8AgZCEDBqHIeMW+Tpb
         wjqWywyTVDdHVBPrycILk0PWcCx02h9q+VCoj1Jv27r8lxBVflHX28g7anul/6c7KHSS
         X93/OoIiEu+frJtvm2wnToi1TDiqUjjHNGU9FaXrBXPJoqG8HrdAEOFQFF3/Iixzqt+i
         3lNnK6pvDBJbr7c3jfXCC2dpVOt2gi/72rKZAFcrFr3OrWDd7RSohqMJfVGbnXAbhIpC
         g5LSeVhp74yT9MsHWhHqP7SMlMEiqsYb3dgWMVWJXOb+7KoDE7WGh/ZM5AZI4ZCY9F7D
         rJlg==
X-Forwarded-Encrypted: i=1; AL+hErHHabENhPfdqquwaW4E1BDQ49luJbwNEJ9GEyYli0dxKU7V5g2Js2aMClsdFvde61oTaxAF98qUK1pq@vger.kernel.org
X-Gm-Message-State: AB4q+uHg3AKLYB+E4r0L8XMdmclBtEdAJQTxgsXvC18sAO0Tw4XU/ILL
	2erCkHv1RhVk6+g0vHTGHCJnCdwZwsfmMvYPzsejUwWWqkYw6gVPikFB9bnU7KPrD3uPUzRy0A0
	wYl562pC916h7IADOjPuEAZior8/0LuI=
X-Gm-Gg: AZFdTZdlNcs00nfpRpbs3svAzbBcx17RbyaPL4TOzJZcc9Xyeybcunn2cy7bVsDbOD4
	kgSfmW1fnCxrwEIcgdFiLCB9CJezl6nbGOyGs5691Qt7gADzbhmpzYinDPmgX/4SnF8qQmRIB6F
	4LbwB3jkR0Z76BcJfoWyCHqyqKmxCD+JEUmm5lcYwkI1zTkTVQMTalqHA1kYd8V29kd4bxHhz6w
	Ry2PpkbAAsXlCSFl6Wreh1RrRs+PnU7L+Gz/Q1CUPOLHWY1+4e6MZRUJm2CgnVRIDAuJRZOW+sD
	ejUbwaxmWHU7hRd4GU2HrKWug1L7wivzDlBM9jT1hYdEdsvmNRxO6g5effa6AWyyWJj/iT8LSoQ
	U8+SkxQK1WJg1VUe4lm9c5CYtksEmI8/iRCC8CRGfPHc/OjhQS1Dq2QDe7hf2nQebwqMow163mQ
	YxZSGDsMoN+nlEqSH2Mi4uOpDWBQ==
X-Received: by 2002:a05:6512:a86:b0:5c3:35fd:125e with SMTP id
 2adb3069b0e04-5c3861aa30fmr2529771e87.65.1796672277978; Mon, 07 Dec 2026
 11:37:57 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1790693249.git.stefano.r@variscite.com> <9a0f70dc168278a484bb336835bf2e419a9d089d.1790693249.git.stefano.r@variscite.com>
In-Reply-To: <9a0f70dc168278a484bb336835bf2e419a9d089d.1790693249.git.stefano.r@variscite.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Mon, 7 Dec 2026 16:37:46 -0300
X-Gm-Features: Aa3M54q2buQNnGKrMBlpWjhKORxAwk96ChiiYUqeUPeceK4yMDRS2-oCjf3-9G4
Message-ID: <CAOMZO5CEC2x=6wTFNnzE+iD0Ok3pTx_gr_n814vBdppWdD-Mqg@mail.gmail.com>
Subject: Re: [PATCH v4 05/13] dt-bindings: net: micrel: Fix RMII clock select
 property type
To: Stefano Radaelli <stefano.radaelli21@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, pierluigi.p@variscite.com, 
	Stefano Radaelli <stefano.r@variscite.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Shawn Guo <shawnguo@kernel.org>, Joseph Guo <qijian.guo@nxp.com>, 
	Josua Mayer <josua@solid-run.com>, Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, 
	Mehmet Fide <mehmet.fide@screeningeagle.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, 
	Markus Niebel <Markus.Niebel@ew.tq-group.com>, Hugo Villeneuve <hvilleneuve@dimonoff.com>, 
	Stefan Eichenberger <eichest@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Stefano,

On Tue, Sep 29, 2026 at 12:17=E2=80=AFPM Stefano Radaelli
<stefano.radaelli21@gmail.com> wrote:
>
> From: Stefano Radaelli <stefano.r@variscite.com>
>
> The binding describes micrel,rmii-reference-clock-select-25-mhz as a
> boolean. dt-schema requires properties ending in -mhz to contain an
> unsigned integer value. A bare property therefore produces a
> property-units.yaml type warning.
>
> Describe 25 MHz selection as <1> and keep the property restricted to
> KSZ8021, KSZ8031, KSZ8081 and KSZ8091 PHYs, which have the RMII
> reference clock select bit. The driver checks only for the property
> presence, so this does not change runtime behavior.
>
> Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>

In linux-next 20261207, I still get:

arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dtb: ethernet-phy@1
(ethernet-phy-ieee802.3-c22):
micrel,rmii-reference-clock-select-25-mhz: True is not of type 'array'
from schema $id: http://devicetree.org/schemas/property-units.yaml
arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dtb: ethernet-phy@3
(ethernet-phy-ieee802.3-c22):
micrel,rmii-reference-clock-select-25-mhz: True is not of type 'array'
from schema $id: http://devicetree.org/schemas/property-units.yaml
arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dtb:
ethernet-phy@1 (ethernet-phy-ieee802.3-c22):
micrel,rmii-reference-clock-select-25-mhz: True is not of type 'array'
from schema $id: http://devicetree.org/schemas/property-units.yaml
arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dtb:
ethernet-phy@3 (ethernet-phy-ieee802.3-c22):
micrel,rmii-reference-clock-select-25-mhz: True is not of type 'array'
from schema $id: http://devicetree.org/schemas/property-units.yaml

Could you please take a look?
