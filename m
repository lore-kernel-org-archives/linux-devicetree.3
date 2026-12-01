Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117894;
	b=IKzbU53rSL1Gyj4uQTCEr+T/SYO0itsFEE8AdUulc1zuSIAytAP1orlIaei4vAFujbp1
	 eD7/aDYe1RgOPGrqwdhUjIE54XTLnKxApz2lvxhwiCofQ0LdhbcRaMhBotkOX0RiHsf9J
	 3xBHJj/DUTV8yKQsLcaNUtMGgmH8WAk8gVI+TSGcFI/VYPKxr5c2VJVgxzBuDLb/yNwWd
	 gxxnBBApk002HtVEOWtLuVtw/7zJfJ3rbdTkw831mQBGJvIc/idD5FKkiHdr6T7CxwIVr
	 HCV7E7Ic5M93XLHFbYMzjxNQY7RwA6ek/EXRzL7TX9PHalLFdi6i1s61cA0MycdEGkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117894;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=vaIDxeIIZEnP1YHasC0yHQqge34xuK+W1Fhy9uUer5M=;
	b=CZzVICTje73d9+kYxAzWe2lXQG0UgfgZ/YIXJ84CtUe0HIAEFlmb18pfq1tNLyVdeqof
	 dc9gSo890tMKeX5jEV9zKgAC9foyiS204PiWRBYcKftFPD5mDRCDLlUH+iq5JGxe4zxWV
	 R9miiXV0cnzexJJqwKpGPzJ0RKiHyt5cKsM40OZQmanxVMDrSQs407cSrPUZRLD1p0eYc
	 VkktLULjwTeeUmdtTxKgsXWSQd4cN34kNJdySiaSBIobzc+MG1/tUxPEdv7rtKXn9DnBn
	 pHygrpYJGaEUTybYudOP/YBS+XjvJQ2d/L1SyQ/SZvhu4dY/fg/RI+3PydJs0jTiaRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE8E6606A329
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 09:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE8E6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7d2eba2b74aso6317699137.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 01:38:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117893; x=1796722693;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vaIDxeIIZEnP1YHasC0yHQqge34xuK+W1Fhy9uUer5M=;
        b=OWPn9n3lZfztefjP1W11JlwH7HASoAA+2G6SPeWW4NH6CHh2KaWjCIaWhuwqOiY0K9
         8HoJp2F7AiJay10p9dytixRgbujNaIWaXQhzhVEuQ/xUxbQsYxchyoUWUTSze6Tz6+jF
         60vvlWP6IoRH3sKkgs87vZkvdIMzy1BKjfGCe2OfsXYgt+e7OF88c0b3q3b1aQDOST4c
         uhy0g9W0b7vvuxSlFNhz2uPcW5H3+priTwaJLfZhNeVA7PEgsC4Pawb1vxJhGCs2woZt
         djkrdBNC5Mv8HAvqRdAbiTggKCuyesJapiHoGYn/9m4/oOv67FkDV2tPzvxynU+IOFYE
         Hdfw==
X-Forwarded-Encrypted: i=1; AL+hErFsz91K5hS055pwya6RTS6u2S1lmwSeZlN2dNg2ZmSg+snNcni29+lUt+S/tEPzjjq2SXn1PRjA1U0B@vger.kernel.org
X-Gm-Message-State: APuU4Z/cSVRiS1fibb7ty8dvA3UExF1EdRi06oAcBFGaZmLhFCNJj/lt
	Q1fwZ4JLiexhZPdZmX8yjGCjnA3GWJFiU5po8i1KWb9mlLfIov2bMQtg/VsuLQpt
X-Gm-Gg: AZFdTZeQAqslzgvDuw7HGfsvljr08ul6abMH/KT7CdvQVwGgvYnMAqlEL5y8f3fhkke
	e+nXYtIiyE1m6A51w9rLPYGR1qEavXo8RJZ5cTMgase2EnRhbyapzujAYaIlbRBvaZfz/guzMzF
	VfTRJe4xVPiFskgObEZlRlEghrLbsHsxEYOuwSj2svMipMWlSI9MiTwPk/QvTUcwvVMut7FU8x0
	qNELBelPo59U1d3oD6HcCkwJJ/ar+qwOJfPa/kjSmOJthdVfamos3A8Y4xuGFQVZ8DIsUuEd9cv
	fjIgyBK2ATnOBgVrFJhwIif11v1vtMOHUEabP/IDV221jKLIdLZjpK/c8YXhYUhas0Ui1KHYS05
	sTrOy98MAfDxTnR9ZXj/IwVX7rPXPAiIbC3Px890qBeunf4cEgc+wuKklHKau5doHxG5qDx+jDS
	qxmAIZVdqtU22ON7+YBYwTSI3qMB+/+w8cgwh6ir/iVzRiFD+1cDrV83Xgv51+P4/70xhjNmXgx
	WojTqbaS1ayoRC0Ucb5agsCoiOPGsHBELp/oiZPnUBvncbEqzlSiUlVIwJtqqMTF4ag8Q2Lhyog
	n3kMbMDTnMPGqz/+vxX2l9xsuQf1wWHPSHP12e72EYeFfTlHD5NkXWSxzRTRAYmL9VYBTc1GSM3
	00E+AI57psGpl1oHZyv61MxLKW57tYgwZwNAuhDf3
X-Received: by 2002:a05:6102:370c:b0:7a4:e550:eeb9 with SMTP id ada2fe7eead31-7d739598a5amr22600601137.22.1796117892727;
        Tue, 01 Dec 2026 01:38:12 -0800 (PST)
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com. [209.85.222.42])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d6e8219b2esm37647297137.9.2026.12.01.01.38.11
        for <devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 01:38:12 -0800 (PST)
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-99e1408dc59so5068466241.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 01:38:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHh5981XtSt6Kv1EIPqYF9RWeuFptR4qcXNgYuzFdBqJwt3Q0ncVTv0SVXe7VLjTBQ1WhziDhlEN51U@vger.kernel.org
X-Received: by 2002:a05:693c:87da:10b0:386:aaac:7017 with SMTP id
 5a478bee46e88-386aaac73a6mr27483592eec.26.1796117545078; Tue, 01 Dec 2026
 01:32:25 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
 <20261201-e1000-phylink-v1-3-21e6f1c816a0@telaak.dev> <80f76cd1-5fac-4809-8ab9-c6ccbce647fd@bootlin.com>
In-Reply-To: <80f76cd1-5fac-4809-8ab9-c6ccbce647fd@bootlin.com>
From: Joseph Telaak <joseph@telaak.dev>
Date: Tue, 1 Dec 2026 04:32:14 -0500
X-Gmail-Original-Message-ID: <CAPY4CJ4hsvoPCcRKewzNmLdZr0jY15_tPe-Qcq=Pdc2Xu+H+VQ@mail.gmail.com>
X-Gm-Features: Aa3M54pm3-FnhQiyvyzO8ljGZ-hV6cavung4sYKUwmk-ESmglFh9Opu0t17ZJSY
Message-ID: <CAPY4CJ4hsvoPCcRKewzNmLdZr0jY15_tPe-Qcq=Pdc2Xu+H+VQ@mail.gmail.com>
Subject: Re: [PATCH iwl-next 3/4] e1000: attach a CE4100 PHY through phylink
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Russell King <linux@armlinux.org.uk>, intel-wired-lan@lists.osuosl.org, 
	netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Maxime,

On 12/1/26, Maxime Chevallier wrote:
> Nothing mandates that the PHY you've attached to the MAC is driven by the
> MAC's mdio bus. If you have an "mdio" node, register the bus and that's it
> no ?

Right, the PHY can be on any bus. The one limit I would keep is
registering it only with a fixed-link or phy-handle. Without either,
e1000 still drives the MDIO registers itself, and the bus would have a
second user. Does that sound right to you?

Thanks,
Joseph
