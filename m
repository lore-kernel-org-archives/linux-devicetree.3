Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079754;
	b=IFpi/Sy/4YdB8gNlKuNjr7Xm1oa2tryoxlI3uMHJGxQwmmxfdmVMMayTCwRjCtuzIb8i
	 iB5Qw3uP2lB5Lx2JzWXXdP4MNsfmdOX2e+8v2dCsi48D9pAkfiMvc5b6lIJpWxy/tjj6y
	 n0j710OYtQ44NwrT0VEx00JArDd7ipagGuI221q61MZ02QGTL0/UD7qDFgELyNQvZzKiu
	 UnOS3/EXrtIMwWlt62CxslTnImtqe48Ub7iHyyvUqq53JGdL05XKCQ0xfdiD19FzErZ1D
	 0r/6JUsjCvzW/TlokmlNvCMyNHlzcrMPum/D4d09tomM2Hp02aHKnB/N/K6g9lI59tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ssoXVSYsVnD/8rnTi2tJoST0u307tfO8ndAt4G7WK+Q=;
	b=Oa7yiwmb7Zeo9L4W5Vsqi4Ra7cDKRZsZGRytYKdhrigOCJDlE/TFYGhXWMRAUOiRqNza
	 U+j81f+tsFdWRIWc5EtX7wYHrT1rcoJwD41YsKb6giiCc/qsoLbRUYd9MVCwgezWyTiVB
	 +yWyOz8bJta13D67iJTfSGu1u1w25BQHEwCD7jZAYFuM1NFOAIy0Al/yosb+90yhUTAVg
	 8hY6yHAwmG04Vch87h2wVqDgUN3c3pahhlnWpBV07W2yaS4UtcRtJ5+9nRgNdM9Uy5vTf
	 6SGpn0OdyktcvjEC+1o/RzfhMpTTLUdvYbQuSUqPXwrO7stwhIi0MScv50RNNYr3x/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XtZNjo0h;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE797606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 12:49:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE797606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XtZNjo0h
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so313389366b.1
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 04:49:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079752; x=1797684552; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ssoXVSYsVnD/8rnTi2tJoST0u307tfO8ndAt4G7WK+Q=;
        b=XtZNjo0hiO9eUfo/udXzyHhIA8ikBKymgE+9Kov2W3VaBE7vC0Rjl3Vq8fzxDIB0MV
         GyfklGZahhnxCFAGzRZZAnuufcjd6VeaK1kzexwUaa+pPo0RQKGXbTIYENmXqbf0ALvG
         vJCgM+VOBdNPSBNEn+Kd6J0A0DZ+mj+hffZ9FJCrbIZ0Uqa+TVis/s/DzgEBgy7PnkpG
         MHTh8WfSJRCZ2F7+pK5Euem+Slo942tyvsCnWJ9LezYFOsyTiG7HiYfvWcMo0trD+VWk
         HPxudEvNqzaoiyGFKqo2W6thBxdNlZjblhOxBRK+uBOazm4mrifwsgw7fgXcCX2L7b+m
         rtAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079752; x=1797684552;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ssoXVSYsVnD/8rnTi2tJoST0u307tfO8ndAt4G7WK+Q=;
        b=yoejf17F5kH6Lg29ziF4iyzv0pR85wGblNymMyrjH2E5IZR4MpPU1ARmaPWr4JPZuY
         MkCGT1j/70wv5QimH+2PqEW8BsBWYpI9Ici5UfMUMh7tXrrOx/qS1CtNaVtdgSfQr5tS
         jn1A12GLMAM5p7gRTLqz84zpjKBAw75GuMNTon0Jk+AUG4QAp286a8daI/CQZJlJrZCT
         2erJXCQuMiBD10CDQSTc3drZyL0VafzyHc4NsFcD1mXiSalfeERYvlYiMzpr3/L2BdUn
         5iqMrh8v2C0zWfndfesghEUKBPEbfWcVmSDNMBZXnACcKeagsmTje7ojqdHVaYv/S+k6
         HEww==
X-Forwarded-Encrypted: i=1; AL+hErF2BfQ6+i7O2TfKDwmnlKmowpNxU2z/Tp2qBgqa8/J/B/pg2Vf5qvfQZ+qzk9xm8Pw0Ye96WBHnVVB9@vger.kernel.org
X-Gm-Message-State: AB4q+uGEblo5DWN10b9pJGLxcH7T50WlnB4cz1PQNsXg9CvqRS1KFNrY
	sxHc3KZPfEG6YTVP83QzCjaeOklNMU5aPA3lXzJwlyVUByMZhfeESemF
X-Gm-Gg: AZFdTZf5a/F7uD51x2W177tUQ4r5g1G0eBtw8JRMFB3FWRCKVPa/YuKaJdhMX+/gh/0
	ZYbTKYw0/j3Om46sZY11HiSzdbgaVbaWcU+KcusW6mosNVJ7UMABczsPU6lbtftfR7LXXUK1J+6
	KRXcfAXkpgBCoTx+zWgAv6EhHmg275oAhhJi0EvXaIexd1fXHxSL+07KSaSZER8L/85kTABYsso
	N7ui5MAbP0bPzVz5PA7ljNYTKHLU90otOd4V6vFpA/+PKlX2EwVZXEHQNRf16dNAWIEuyRhamFm
	95d3VDdKcmWWE410Ij4lLd91c6nAM79TlORk+tC8uSDYgXFPzTY7MbwigTmvmcefXP8YysEN5Q3
	ESvTNUF/jvtIJsPw1A/TCIVrJk1siAgZgWTZBK2IGDfyBVrx6Pa1l5r9m4Q4iJ7khZltu6jCBFT
	CrCl7xPlTYPeNLct6d+OtbeKAOS5yNTMrdQw3Y89CdkzhGNpjUv/kIFoMO/eMyNoamUmklFxweM
	fC5Qz+22ReWcSp+jmoGgTXLzsrNhmLtrKif/Mgb8pea97OrYUXtzGKZUwbSupy6GOesBm8+tWON
	fls8KDXEp9jAetad2XDjToc3Kv0=
X-Received: by 2002:a17:906:c14c:b0:c49:9231:5518 with SMTP id a640c23a62f3a-c55edda97e4mr102483466b.21.1797079751922;
        Sat, 12 Dec 2026 04:49:11 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d099265esm189985366b.48.2026.12.12.04.49.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:49:11 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: William Zhang <william.zhang@broadcom.com>
Cc: Linus Walleij <linusw@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/4] ARM: dts: broadcom: bcm47622: Add TWD and MDIO
Date: Sat, 12 Dec 2026 13:49:08 +0100
Message-ID: <20261212124910.1492548-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAHi4H7GmEmaPwHnyWZZTF7xjt+rLzxRu=xnoM4boCWkEc=Sc0g@mail.gmail.com>
References: <20261209080629.24676-1-wafgo01@gmail.com> <20261209080629.24676-3-wafgo01@gmail.com> <CAD++jLkM7FfaDj2SMDYO=_Q2DJBTyhjBmpZ3cVnYwTJtSVJgwA@mail.gmail.com> <CAHi4H7GmEmaPwHnyWZZTF7xjt+rLzxRu=xnoM4boCWkEc=Sc0g@mail.gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi William, hi Linus,

On Thu, Dec 10, 2026 at 06:25:36PM -0800, William Zhang wrote:
> Timer and watchdog are two different blocks in the bca chips.   Agree
> watchdog@480 is the right way to define it.

Thanks for checking. In v4 the watchdog is its own node:

	watchdog@480 {
		compatible = "brcm,bcm6345-wdt";
		reg = <0x480 0x10>;
	};

like on bcm63178/bcm6846/bcm6855. Then nothing uses the TWD node, so I
drop it and also the brcm,twd binding patch (1/4). v4 has 3 patches.

Thanks,
Wadim
