Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812865;
	b=kskVUWlPC0uaFb7Q3UPUqfU6Hql7lOcioV3g+jcIOP3kAVTWw5eQ5VCt5NPFAR1WJXZT
	 oPFwVDut83UUhnV1wSU+LpZHvcZp0vRxvmcPhyxIIa4440+a16R07oM1XXYF84WZ9Xa/s
	 UHvLUF97o7J5wCDhMz+fRgroSuzU7gdv5DJII0hhWrfUFswcKxl1pYd7s+1CKM38YUwSY
	 jtc+US0Td57JmnG0tQ1vHXzCTyxHrByfIetbpSirUKatscIep3iCYkqD9Cdp32rvLvqhz
	 GG6XNnbIN3rAz2YvvU4NtHc/aEmK94LD2IzDdMp8+xWDMxv8Lo/eEZun47jTTb+xfKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K7D29y6l9iSfoshGegTlLPhlwpKrlH4XDeSPHgE+QpY=;
	b=XXb13s/ZAoEenwmbxpQiLSwae2v30UQXHj3R3UdQ3CTE6iSrUU6VfhEqf9CTKRblQFSZ
	 xiDwH3Ku4ztJ6uavnhtPcN2ibwpWoY4j+1bh15FErGk9udbcpUpWyq+NOhzaB2WKb2viT
	 rdCGh5DTM7SUkjKrtUqtGGfqSSLlVtjrqvj4OGll+wWg2zc7cNJ1IY89KBJaunNFUvxIk
	 NvQFMpE4EtisAuteJuXO9sGtBwBEOlqgSWt3FGNVeBwTrHe+PPtjhLP2jZ0S2SyuCdeWp
	 3U3tAxo6b6RKJVb2e7AwTfmG6m4kUiiRQ9/4eV/wapBIEEjSnljHs/C9sfmktgdDMQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GEzPHw6S;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21172606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 10:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21172606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GEzPHw6S
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5df1f13so637383c88.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 02:41:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796812864; x=1797417664; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K7D29y6l9iSfoshGegTlLPhlwpKrlH4XDeSPHgE+QpY=;
        b=GEzPHw6SrC+l6RU9Po8E4UNG2dacqF/Y1nygqoswMAOjrr1eGO1iOwwGR5WB+Bwn1F
         hNGybfryXZaRIZvNazgAxrwIomu1bbCnAf0bddpb5qTcICaPmKzgWsgqvqfFZmDb8zTj
         fL2dpFvpPnnbBb68IVgdXi3ILqtS2jY9diuiHF2BKKeg1ajVPBJzVmnmAv5cSJ5Mzo+I
         xhuvoyinZWosT5jJQtniCHqb2xNNkMkJ8RgbJ8XVuJpdwob0XEekv8H24hkBHUZAwFvZ
         RWO42/RWV1zLFk4Y17V3qrIJmRU88B7KX5CxTI3AkFbGTH+aNFRteJZqZalx7k4UKesO
         NtXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812864; x=1797417664;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K7D29y6l9iSfoshGegTlLPhlwpKrlH4XDeSPHgE+QpY=;
        b=juBYH4Lj7XEFhXgJm2uKdMUyhUqyddHu5fAtf62XK0VjLDWpK4p0E3/Qm5qIRCEEcY
         3ppu5RcEfg7cCeaU9Kx7IqYN0Qgqot8tsNH2sWIdgwWbwUxh+P3H8GGMILsgFX78NEOB
         gHUv7apJqq5sHRbQGaCU2SLvtViAtuyl8GgdbY+zSmwXWBzVoK5iqKoeVjhk0Y4ATsUh
         q1ETd9hU4xnYTqlfdEmnVCht7t1N1zG3yxlYZginNErrjuxgJvAm4ddh40aRXuMBTnk9
         LPRiXwRAONCsZuSbjS5mkzNa271VKYx9WNomxqEScDWJWvKpTbzLHhPWsWw/4Ioye+V0
         zEvQ==
X-Forwarded-Encrypted: i=1; AL+hErGLuTQE5Lrs/45zZCS8Ek/oef7Ricjrl/t0/l0OlXGK8zY82m8ft4VyhZhR7eMlwh/iopNrywjHGiBV@vger.kernel.org
X-Gm-Message-State: APuU4Z//mLa4scJochpvnlLzLrLSI1QT1xURW5G7zTuT1VPaISl79jVj
	rEGJSym9T6Enn9l70IOCSQIYxngtpJeyiX60216/lxAMSWn4CaxaLHYA
X-Gm-Gg: AZFdTZeuq/6yliMnC5DQdkUAio7V5OwWoXY2zsocv8ky0dMIJroOWuhxP8PtU6BPdOr
	hP+mcRvOE5Rke60sPnIlF8RDpr5UfYMBf+iAtjP/Td2RuMBz4kBaHbmbhayeVg1RAoC6wIhmHyC
	5dJwKFxBs3KHts2gkTZIz8UrYb5VC3I7g7jUo3ahluuaBgm6nSz5j+CdgOSf3ZsRqEAMeN5YUJU
	InmK6WS5lKevRKri+3/9N4otxDqVBjp75EiziXlimfsh/jG/J4WSsPWchTq3kobJ5Q2kBZycQoG
	nng/enHfOKDSwlj6es77YmvQkgNdwuiyXoJG/pCm/qhO7EN6QNkHpuyW7ACilU0yLF6jKDbUu31
	zpZ0+OMOS64PU7iQgcNUf9S9WvTXVus3q9y1s3RXx0UebsNh298P/cbfxGO/9GyrKsMZz9OGeOT
	IkXu61DwWeyQ98iD1a9muW65qP7+/wBgH6KmOfUHXqRsNfckaSUby63X9OowjGS+9rxDsY1MEZX
	ufARkoQ+WvDdr1iDDSKXj/MoSVm8MIGjU47Vkaj4FuyHz8OOtOhiJTZm+t273BlXUpZZWmoGxA5
	gGRq5gyS92NdSOglebQMWQk3hlRjpKstdU7zP37sXYOXmUv9c6TAYjykdWxKtQ8Tgg4q+Jf4iQO
	5dlHc6ueZac7vS/OGMZwvCnCE+DEMzkWfOyqdW/zp+o9L4To=
X-Received: by 2002:a05:701a:cc84:10b0:1b3:ad63:b9c2 with SMTP id a92af1059eb24-1b5fe84d2b8mr1632112c88.22.1796812864008;
        Wed, 09 Dec 2026 02:41:04 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:423a:731:7698:85bf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6b4e7bsm6933158c88.15.2026.12.09.02.40.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:41:03 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Alastair D'Silva <alastair@d-silva.org>,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/3] phy: sun4i-usb: A733 USB PHY binding and OTG bus clock
Date: Wed,  9 Dec 2026 07:40:22 -0300
Message-ID: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The A733 PHY0 control registers are behind CLK_BUS_OTG. Alastair
confirmed that accesses to those registers require the gate to be
enabled. Following Rob's review [1], patch 1 requires a third "bus"
clock for the A733 compatible while retaining the D1 fallback.
Patch 3 enables that clock for PHY0 from phy_init to phy_exit.
Patch 2 is unchanged from v2.

I tested USB1 on a Cubie A7Z using two lab kernel configurations,
alternating six warm boots of each. The previous configuration was
the stable lab kernel, which uses the D1 PHY setup with a local SIDDQ
fix. It is not the v2 series as posted. The new one used the A733
configuration with the v3 driver changes, adapted to the lab kernel.
The onboard AIC8800 enumerated at 480 Mbps in all 12 boots, and
bus-otg remained disabled. No cold boots were performed.

These tests used a lab-only DT, not the exact upstream DTSI. It has
an additional pmu1_clk in the USB PHY node, which isn't in the upstream
binding, and local PHY tuning. With the required "bus" clock removed
from the test DT, the PHY probe failed with -ENOENT, as expected. The
USB1 EHCI and OHCI controllers stayed in devices_deferred because
their PHY supplier never registered.

PHY0 was not exercised on hardware. The PHY0 clock handling has
been reviewed and compiled, but not tested on the board.

The binding passes dt_binding_check, and the driver builds with
W=1 without warnings. Alastair's proposed A733 USB DTSI also
needs the D1 fallback in its compatible to pass validation against
the revised binding.

While reviewing the PHY0 clock lifetime, I found a pre-existing race
between the detect work and phy_exit(). I sent a separate fix for it
[2]. The patches apply in either order, but taking the detect work fix
first avoids late register accesses after the OTG clock is disabled.

Changes in v3:
- Require the third "bus" clock for A733 in the binding.
- Keep the SIDDQ patch unchanged.
- Add PHY0-specific OTG bus clock management.

v2: https://lore.kernel.org/r/20261116105544.669029-1-vinicius.eduardo.pedrosa@gmail.com
[1] https://lore.kernel.org/r/20261207203810.GA3287559-robh@kernel.org
[2] https://lore.kernel.org/r/20261208135332.2032644-1-vinicius.eduardo.pedrosa@gmail.com

Vinicius Pedrosa (3):
  dt-bindings: phy: document Allwinner A733 USB-2.0 PHY
  phy: sun4i-usb: clear SIDDQ before the PHY reset on A733
  phy: sun4i-usb: hold the OTG bus clock for PHY0 on A733

base-commit: 6bdfbe223ed4735073c299a6645ebd3faac3f51f
