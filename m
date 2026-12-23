Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063640;
	b=06AOSharh3BZY3BQU5Lr/+XE33ncKVwN1jtdyFCCxD/DjTSVLScc+bOQmVwXBhDwD+Sh
	 1MXYh+cqLcpXODdkzHhq5961NFCc3aMvSu0e+b8x9eW1BXp6/WqRwRsyJrklDN3DFFOdN
	 FPvnk8wxj9LGiOi083Icv3pXIJssYCHqvT7AhztKygXg43nzqFebiz6vlDglB5QEFi8C6
	 grCUNY62rRZ5h3onfxvzn4SRKwquNsyZpIBEaRvOwIewsWM2rgQE2aiCkLmr0swl34c0y
	 uYI5Mo70yXPjblyYmI1E66jwzgHgyA3wS0zfxMGZtMqLpKcv2bpvKD2YhxU7BgkEf2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ur6Pnaih3eF3QujWmpC4t00hq9A4vUf56jRu4Hmfp4I=;
	b=uo9P8yXpKpj6xXHEtoVkYiyU6bf+0cKygOFqg+i2+WSWTSFlV3dkct80ajxPbkMTm2An
	 6ggsrvT3lH2oJx/S+cPOKy1HJ8oKyOO63JTLxrZ77Wgi1i0An7SWwPPI0sfQimoDSIBlf
	 UFHzX1SMZjVosu2rAq8h3eDAQTfiCjgqayfDA3tLZaZdxe5lqmK0GOPNAHOZ2e2JPVqyr
	 Tk9yw2onraFgtIpv/beKH1RN92F/OBsm5xG4uMLgOOLWJKxSMM8ZwuWSoym7D+6q0Jprd
	 5KeenijDUHVeZ83dD3uTzEtPbuctBDBoR3SaGWHJtaxNewpCiHurVCOwG5GhMXtoVSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qPQ9NWTQ;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DE78606A333
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 22:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DE78606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qPQ9NWTQ
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso1664177f8f.3
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 14:07:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063638; x=1798668438; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ur6Pnaih3eF3QujWmpC4t00hq9A4vUf56jRu4Hmfp4I=;
        b=qPQ9NWTQoUeWOAc0FRQWFh9YHyMPDWc3jtWhAOQz7hCke+ABgVyCT6QOTmscvAHe59
         RnO5Vj02RX/NqTbJomx/7wlkqcrnQw2BVJ+PWkrl+3+hX4RtaM8MnubJO/yGUNA2ejGU
         Od/0jRTPvRiQCbndhbElucvWl5p6o7rA/Q7QYQlK34UrnEEwhnSPEh2fHejixJBVyq1y
         kqB1/aCOBx6/i7eLVKBpiyMO95rJBZWuXK900UVXJNOytPvWclVeed3sBM01kMgCQvgx
         fVolu9SW94QRYZ7dAiywC2ols5dKHdOhOVDuqjN5nV6DNG4YK8DCi/W54wJBAPy08qGX
         e70Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063638; x=1798668438;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ur6Pnaih3eF3QujWmpC4t00hq9A4vUf56jRu4Hmfp4I=;
        b=Z1sVTj1C7QgHRv4GGuMofFPdwNMrABn9+mqNSV0TRCcF026ID1vnOk6Icqw5nkGbuB
         kPuz1PDmcpBww/jmr0JmmGnI2Fl2mGkpHQWisLRM5q07r2T1qgUgkrLeXkN9jpS39X7r
         NRpvgN0cazNhC4ooXzOMCYwABUFpn5seje/L3eFEe9Qr9HdGLyPNG4ZWwkJlmC7yfR+M
         hb7jEKjEdhoqx0ODup7cTyHDCyUuwDcvM2nkWXbo8pXe8bUnhTNcI4KGYnwEfJtM39SO
         SIXPNmUhEYM0wFL3aYcPf6QTSE/e3I90pnYHtOCcooR0za0bvZXRVslJ0srJsejisosw
         FlOA==
X-Forwarded-Encrypted: i=1; AL+hErF5pLj1PKhssJycMiOPLkaxk3eCNr4n2n0dT+0Txu9zhbvuEkP5+JLfPk93zJ5bIR+rqJPcqxYbf6hZ@vger.kernel.org
X-Gm-Message-State: AB4q+uFa+2QFi9TXsO88QFk8d0pSQb4pzidmliTSWyU/lNk2ehCt0yrX
	7w8NVuawhRdA3rCkWrFHcES+8p7WGyeQphqhvxdMN3AnhVwzLVtUCuQf
X-Gm-Gg: AZFdTZeBzRnvk+NOpp/fRpK22K9dJkCEgGnBMh8qzkbKS0dDLW0zvtDto0oNtETA4Ph
	9g3xr/YUSDFEBn13QmMmppfgNObSpmcQCiuh2xr0NiujOkyh82UT3+vxdBNOfnRWsdojWdkoZwi
	u1nljY+HZo79OKX+Toi/VViVa/MYpIHo+mjSr1o8YoWbJplM+eq09dppRAaOUrbct70DnSIsSw4
	Fnkx0oEkUClmsDBin4Of+6WpOZ9zM33TOxIfzrTRdIzUTvRJHo9dbx9IoIfz10FCkWMFBHqsUoZ
	y0nktjOWEPpWU0pq2oRxUrxtGQZgCDwKprAaxZsTwYM4sLKaqaBKmlSZaJWdNhGjPOAySBT5Z4A
	sTBh73KCCsPAXKnnlPOdDB4VCm8sQyyBzjTIhLYnuE/hmTZbgVvdFbzIGqJkPM1jOccdJkwn/zr
	xd80XFL9bHxKlzWPe+LzvsCMgDNV/p+T8xB1N1bK8FjQod0iMSpUYouiAVDO+0tfHRpftYV8vxJ
	N1i0lWjlb7U30r4a9aIi2f4aLGSdtEGmeOunT4l3niB+kxWIF06/HA4K/JpBfy2vjV7nx3/IVhe
	sCt36JUEcAEegXlDgNsYgC9KxUiFOJBsIeh3/Ansh89sdzoTAiDS1Gdgo3droIFSTtmp7eptzmy
	r72QzrjNarsHiMIqPhr3j3dwvLxPMIIA8yClUnNv8/v8ndZy+zcHR9A/zOkReIUE08/WtPrRfVB
	xjyIDYS+Eu721zX0inODHEHcJeyRHK0g==
X-Received: by 2002:a05:6000:61e:b0:4ef:d98b:c084 with SMTP id ffacd0b85a97d-4f00dc0148cmr14955002f8f.23.1798063637829;
        Wed, 23 Dec 2026 14:07:17 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:1eaa:9091:77c5:f9bb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6743205f8f.29.2026.12.23.14.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:07:17 -0800 (PST)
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
Subject: [PATCH 0/7] arm64: dts: renesas: Add ETHSS overlays and switch support
Date: Wed, 23 Dec 2026 22:07:02 +0000
Message-ID: <20261223220709.169970-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

Hi All,

This patch series adds support for ETHSS overlays and switch nodes for
Renesas RZ/T2H and RZ/N2H platforms. Patches 1-2 prepare the current DTS/I
to support the new ETHSS overlays and switch nodes. Patches 3-4 add the
ETHSS mode overlays for T2H and N2H EVKs, and patches 5-6 add the ETHSW
nodes for R9A09G077 and R9A09G087 platforms. Patch 7 enables the Ethernet
switch on the T2H and N2H EVKs.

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
 .../renesas/rzt2h-n2h-evk-ethss-gmac2.dtsi    |  31 ++
 .../renesas/rzt2h-n2h-evk-ethss-mode0-5.dtsi  | 175 +++++++++++
 .../renesas/rzt2h-n2h-evk-ethss-mode6.dtsi    |  89 ++++++
 .../renesas/rzt2h-n2h-evk-ethss-mode7.dtsi    |  89 ++++++
 .../dts/renesas/rzt2h-n2h-evk-ethss-phy2.dtsi |  11 +
 .../boot/dts/renesas/rzt2h-n2h-evk-ethsw.dtsi | 260 ++++++++++++++++
 28 files changed, 1300 insertions(+), 290 deletions(-)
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

