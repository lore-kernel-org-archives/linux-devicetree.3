Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798396057;
	b=X1+UxntPdWwMOh+x2yZPlihP7t9wVcHFQP0y5XlBDKCgKD9XQ6rhcrEkdAwSGxZM44LP
	 WaPkYUmlNRbknB6evK9BP3D5uwiuzfKG98PkuLuOXqYk3pTyJHwvYt7zdlwqQn280Aprl
	 AaeUxMopvttio+Kzidl16eo/OSLcjjwfI6h/E1OVh5ievADTgJ2gKElffDyG+3YqxFePg
	 YC1i76XrTNOTuVBOMnKyCcvBenLdD30TqDTlAhgxKU5qa27MbUQiCOeMJRNTi8LR/1Jc/
	 l+C+K419rm6sJ63w4TkfbcHv5ItmTMIemvyzsSweO1wQ5LDGg7o9krxksJgRWB/oblQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798396057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f23O+/A/MickmxYUXqswcZcVRv/nzIz1GCYC/IrSDSc=;
	b=xPu2i2/U8elxYGxJmEu+Lbp6Ar5C9FVMfKZgtOhMO3GU4TgvSeA9vcR1/L60BudhUAmx
	 l4hixpi3io5LHTSPiA3iJ1zK1v4fW6UGmC6QHmeSP4ZnGtADJJLLBX8yLzwpE8UVaSMAY
	 KvIkxI7zrqW3SKP88jTWhdl1xq9PeFDKsQ6Ho0ocBTm0DHaBnB9bbAgz87QgIhH6s9Smm
	 SJskwjKBAzXoIBl7Juj5o1BnUtk7P8XwDby5CPVHT89DPU63urdq5h3N9gCvTAuh6PSGK
	 ALBUfl+WlGrJ6Pdzs50CvrHXLpKsNvzpP3AdekoGXLJFc6s6Q5w9Dhx5z84l2zKPTQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cGwiKNtM;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE6BC606A31F
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 18:27:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE6BC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cGwiKNtM
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so796712f8f.0
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 10:27:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798396055; x=1799000855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f23O+/A/MickmxYUXqswcZcVRv/nzIz1GCYC/IrSDSc=;
        b=cGwiKNtMMIolSqUunuWvH5/PkJgKmDf4g15yAfxmQfV14psVVNNEr01Ift8e5aaPJs
         qAWJoxynBDMTI/I+oUnvRuZgIaW1PXrR0V7p5RSpyFmky5CPUuwGtg7GnM0AtLjmMq2y
         xKnCwG0BYgiNccEURqq5OFwlg8CsrrWJ5TLs5PywuvQITHHLe5T0bwmU/nlANYQeSqnM
         aFgT/f9tNGxLYh47wPnzucpSEjSu1ukOiwmocdp9+kLRX5b5YwOVdMi18Fi9Nm8nJ1eg
         8EVupCPRH3UF6ZFJQuOQ7g4rE/9TC54FESpT4Vm33qHDhTsjBZScwgTOOhzagr731n9z
         SVpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798396055; x=1799000855;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f23O+/A/MickmxYUXqswcZcVRv/nzIz1GCYC/IrSDSc=;
        b=vMnKrZL7ZgjuaOSRsiaDmGkLUFfOl1A55qpljPbjpyConZJJ3kgKryphvOMktIxac4
         yS6m9IuRh+60M6GS895Zb4wKBu3MFG8OkYjg6dGEwGDyjm8KXl8hZuk1P7MBIW1xJ/4C
         alnZj+sCDJGTKOMBzCa7Grk54AkyBy5Rjc5qOC4UWKg1E6ow7e5IyuOPpwfVPd1349dd
         3OgELzeihN8D5HwkgC4Liy6iG955RNGBDHOw8ZVZmaUjLuxV+s4HXu2HtqOeWbpPsAu7
         rcczaABXSaZzH3uWqHHCvFD51XdITK+0/4TvxfcR+aQBM/Hc02x5PBUWUgzDFP8bD2Xh
         +FEQ==
X-Forwarded-Encrypted: i=1; AL+hErEy2u1CDQF3GTAmVYccw9OXaAkEeejOyZG5x7MjCaCRmyjQnzFZ4RUVxbSUCKRM7itLvhRf5Qyc09ZC@vger.kernel.org
X-Gm-Message-State: AB4q+uGoI8ru8HBB9eWoMM0Xgi+3SEAiIy27SYfLxBTge3fsgakPLJyY
	+CRhgqdIURV2EtxN1l2OQOAUKgOCFcTZOV3/wwF6WPZXJLd39jQXQmpA
X-Gm-Gg: AZFdTZdOBtmX+h1FnjzhJXSNF1XAcjclBt70zPIITodOw2Xt5HZzIjiDj6m8xdq975C
	E8jOkrHRXOjMaXcUDUihDl3/kHl2PTjBNywzXxbmTmLEWdRrB3EOHocZfayRQJLLTgK5zXZFvM7
	uz8NzDTPFmvVbrwM4dlq0kToIYi9xtCBbdZRfufzXefbjOnJyrbUaiGViSKu+qhg2Wky9k2uJis
	mXADqpqAyAPPE9Y0IiHKVqAo8JCh1WVfM9WekgQBrVYShZySpgkT5wHd+T4i+i4nOANwCmwYe1z
	ZhI6QMJrj0B24wV4pe54h/wtUoQFpF6vJ4GANM0aO38D6ko7q7sK9KbOxA4a7w0LE4SGq9iSld/
	vovIoFX5DDre426x3+F1YiEfVqbAIq7jtjd5MYy0bfpeEzvDguadkSkzSbc6G9ViOS8gCLvWWML
	DASR14YtuaMk4MOhKAYCS4/qNwOS0yfXIMytCqt+GdqqW+P9Ml2obXgTVWAVSY8lREHajeLWJ9u
	Q2WTUNzZ7xL0FGnW38TwLUXxuUD/+c1gByEgTDdoHxvrtRJhYaHOg8NnqBlx0tmFjYVdKdfHsDM
	Po3Izy0JMf7Lu/7ITkN3+i6VoGhMYdYtiHoXzsocSDAm97moFj3m7C74Mrafl6i05jnHlFlccI4
	1jcqr4y108V135to09OE0dpItAAiI9wwRSKfN1LP3XaH1unii7Y89j1dUiN51/dz+C/e+DQ9l8d
	T35XM9kOMaW1V9J7IeCJ4=
X-Received: by 2002:a05:6000:2486:b0:4ef:e4fd:acf0 with SMTP id ffacd0b85a97d-4f00dc08533mr24014330f8f.57.1798396055031;
        Sun, 27 Dec 2026 10:27:35 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm55489483f8f.9.2026.12.27.10.27.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:27:34 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	linux-kernel@vger.kernel.org,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH v2 0/7] arm64: dts: renesas: Add ETHSS overlays and switch support
Date: Sun, 27 Dec 2026 18:26:37 +0000
Message-ID: <20261227182644.3573308-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Hi all,

This patch series adds support for ETHSS overlays and switch nodes for
Renesas RZ/T2H and RZ/N2H platforms. Patches 1-2 prepare the current DTS/I
to support the new ETHSS overlays and switch nodes. Patches 3-4 add the
ETHSS mode overlays for T2H and N2H EVKs, and patches 5-6 add the ETHSW
nodes for R9A09G077 and R9A09G087 platforms. Patch 7 enables the Ethernet
switch on the T2H and N2H EVKs.

v1->v2:
  - dropped including dt-bindings/pinctrl/renesas,r9a09g077-pinctrl.h
    in rzt2h-n2h-evk-ethss-mode6.dtsi
  - disabled the switch and GMAC0 in the LCDC overlays
  - updated the commit message to reflect the LCDC overlay changes

v1: https://lore.kernel.org/all/20261223220709.169970-1-prabhakar.mahadev-lad.rj@bp.renesas.com/

Cheers,
Prabhakar

Lad Prabhakar (7):
  arm64: dts: renesas: rzt2h-n2h-evk: Share GMAC1/GMAC2 pin groups
  arm64: dts: renesas: rzt2h-n2h-evk: Separate ETHSS mode 6 setup
  arm64: dts: renesas: Add mode 7 overlays for T2H and N2H EVKs
  arm64: dts: renesas: Add ETHSS mode 0-5 overlays for T2H and N2H
  arm64: dts: renesas: r9a09g077: Add ETHSW node
  arm64: dts: renesas: r9a09g087: Add ETHSW node
  arm64: dts: renesas: rzt2h-n2h-evk: Enable Ethernet switch

 arch/arm64/boot/dts/renesas/Makefile          |  44 +++
 arch/arm64/boot/dts/renesas/r9a09g077.dtsi    |  78 +++++
 .../renesas/r9a09g077m44-evk-ethss-mode0.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode1.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode2.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode3.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode4.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode5.dtso |   9 +
 .../renesas/r9a09g077m44-evk-ethss-mode7.dtso |  28 ++
 .../r9a09g077m44-rzt2h-evk-ethss-base.dts     |  11 +
 .../dts/renesas/r9a09g077m44-rzt2h-evk.dts    | 125 +-------
 arch/arm64/boot/dts/renesas/r9a09g087.dtsi    |  78 +++++
 .../renesas/r9a09g087m44-evk-ethss-mode0.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode1.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode2.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode3.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode4.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode5.dtso |   9 +
 .../renesas/r9a09g087m44-evk-ethss-mode7.dtso |  33 ++
 .../r9a09g087m44-rzn2h-evk-ethss-base.dts     |  11 +
 .../dts/renesas/r9a09g087m44-rzn2h-evk.dts    | 126 +-------
 .../dts/renesas/rzt2h-n2h-evk-common.dtsi     | 293 ++++++++++++++----
 .../dts/renesas/rzt2h-n2h-evk-du-adv7513.dtsi |   9 +
 .../renesas/rzt2h-n2h-evk-ethss-gmac2.dtsi    |  31 ++
 .../renesas/rzt2h-n2h-evk-ethss-mode0-5.dtsi  | 175 +++++++++++
 .../renesas/rzt2h-n2h-evk-ethss-mode6.dtsi    |  88 ++++++
 .../renesas/rzt2h-n2h-evk-ethss-mode7.dtsi    |  89 ++++++
 .../dts/renesas/rzt2h-n2h-evk-ethss-phy2.dtsi |  11 +
 .../boot/dts/renesas/rzt2h-n2h-evk-ethsw.dtsi | 260 ++++++++++++++++
 29 files changed, 1308 insertions(+), 290 deletions(-)
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode0.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode1.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode2.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode3.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode4.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode5.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-evk-ethss-mode7.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk-ethss-base.dts
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode0.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode1.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode2.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode3.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode4.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode5.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-evk-ethss-mode7.dtso
 create mode 100644 arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk-ethss-base.dts
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-gmac2.dtsi
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode0-5.dtsi
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode6.dtsi
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode7.dtsi
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-phy2.dtsi
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethsw.dtsi

-- 
2.56.1

