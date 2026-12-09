Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852151;
	b=AqXfoXSs2T4eCNNHZrULF5hGjt/KgL87dMfyEliCjZbVrWyxV8OuOJFd9vijGU2VP07z
	 WeA5gAO8d32XY5GBvLUjQ1orgVjFYOSGrvjujkF/KyJ3h3f1qfIkaXgHS4kIPu2DrEg89
	 G5uOSS/3dcJOTOmb6CkROnNjCGDcjcxU0cO9sod/EuWf7PrgPoPiAQtZzMGmilvpupEzv
	 c0b3bzAyrGexRGU5GI2LxO0E+4126vf7lsvGNHbMU/rtj2Ejk4dUbqL6lCh5YOIGVdGh5
	 2y+HO5s2w88LIQDEmv+X01eYtrcuWHY3ZTW8/Q2lnjigaZrvhcAC5JRFrHVDzg+UKaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yL252BKvIJGC4QOE9WijMjCHqv7qvVl1MeIS3B3x2q8=;
	b=qb/be6JKYS/iXCZEg/hn7FzZEC+TW9Fp3VqcQ7woh+TpWnVqcb6ti749OH5HNRWCDT+N
	 lqicuijmSxQXjqjJwOl9X0CwJHkcygiivltFQDl+haOkh0hXl2dJ+JrXY2IgwxGSBvMSl
	 iyH2rk44EyhlQVSbFfKpiG/P/8JqhbWqfoYMIL44k9999HqWdLyQPdV1EcXxARN1RSAO6
	 TTd4PxUBiA13b3KRuscl5jmQm2lt7pbfZJv5f1iMBWkZvuFBR2/QYuuS9YCO9GibjXKem
	 Er+UpZ9pvdUJ6EgIgv5gp5AWtS1Dljkwl9hX3Dk4URQDeHoAGzipm2+VMvB/LNWmdDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="B0hK1o/y";
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2116D606A31A
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 21:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2116D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B0hK1o/y
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c559cc3d4a9so165378266b.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 13:35:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796852149; x=1797456949; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yL252BKvIJGC4QOE9WijMjCHqv7qvVl1MeIS3B3x2q8=;
        b=B0hK1o/yd2c4XU2euTtosBbvhXiWNyhQjgdX0btftO2eC1lEx/KOQTxavkRzlQa+We
         s0JXSltqdiw4B4nsNRTJvpO81iu9ltQb1zEkoRnjdMYHfFdSeeg+RWE9Gljj0SrjvaAt
         LoaVV+gj1Z5DIdtgn4sV54cigc0goDA81OEakKm9gBhC2Y7ckHTvTWYfEeNnoqpU7a9J
         HVmO/3Ij3FWY7R5pONbGdN0KFk0YRDxjb9PGnSc09Iup10gsxZXiZhiG2mcRf0CN3+FB
         pyUldQw2U6YuAMvNz7EVmKadop2MCum1o1cejuAYZQpr0OlFXCc6wQfO65nej4mawvke
         HUXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796852149; x=1797456949;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yL252BKvIJGC4QOE9WijMjCHqv7qvVl1MeIS3B3x2q8=;
        b=DxJa6geIutYdtynokddqFkytZLKKA+7LAemCX+48A2XviO3HdJpHKyHcd8UsdRxi6D
         8hXVFOpZnr/SWP49lbhtlAUvXuQclWWH6Aha3C/Hc7/8dEJ8iNQFNoUcaMQZdU8BH3+z
         o6q1SywGAqB8doNfldB/94b4eRgtcctyylGWkk5qbZNCkYVRl2H1sK+QvJRnScZwy+Rl
         uFqZAtUkBxRSUiUMdzVV0eHMjM1QYqJ0l4RV9TME6y7IHm3murk8QXV1ZcbnNs7KL27c
         BzhCJlxpnj4hUmmzWFuY5yD8x5gcmP1ja4Vrpiok2PjrRPw7aLFPHDDzdKvMbgZ7woWQ
         dmpw==
X-Forwarded-Encrypted: i=1; AL+hErFJMpUwXNu6ZTr2kD6NwUo30COhf4uAdG7V4AhBd7c7Llw5F5rlS6k+D/1MHhktaVZDdKO+bXAkQmuJ@vger.kernel.org
X-Gm-Message-State: AB4q+uEA0lYNJKQqVKBFnuSCANY8PsKYr06UMejIUn4I7Amf29zUyDvy
	F5chV8Pjty5vkkK82mRZk16OLPfReq0yF3v1V/c0FyYdvUxvguHwC4Va
X-Gm-Gg: AZFdTZddbMn50WUBVah6QlI6DgaTnS78p1rztR6a70kUHJbnJERmTNWGzmyGoSb0QO4
	GmIoTyNBq0IhObSxg4sYOIBKR5A3/gCBGxmn+B7gYcWfVJn+7CrEnmS6HIb5QeJ/8BmhWjotwgh
	TEyAep6aOcrlKZM6uH/ZxkKuuPdmxPApitCFA3uPOM50Ftp4de5xIweIiii0VPg6Ht+ME2DDFXT
	xkvPxPr0hk6O1ZVQC/Fd/YukJ/EnvZaTcgDD0RLbogZyIBMbG3Rsy321VubMmJa30T8uKUKqkh1
	UunIFvN+ZbEDTzqGpp7XWOIbxWjmTqN/+JlnORMdSr31pPe3AcAaE1pWLnOd5NksQGn/tF94qqn
	hKHrpzay6QDgKdOVQdHXZTGYKPWKS23ph1JPZoBrlwd/b2ha6c5LyNJY+BHCilDxIavrBtd5hnu
	KZIUExadysKg1KlC8IFrZzhignuUk0pGQ78afVAs/8/WLVUqx26Gwj4pl1m9Xl0WBS8qrunYiCp
	KvlY0b2+hjaVQo7ZSOEPl6bPBCzGGoUL7Yb/TNmmfCn5lAoDJ69NcnarQ45PHWYmcYx1WV5PoWc
	AJuwddkxPncofoyFiFoaxFwq4WyPeBJ+jBupXx7wUODrrIA=
X-Received: by 2002:a17:906:38c7:b0:c4d:906:e979 with SMTP id a640c23a62f3a-c5595994c4emr227981766b.3.1796852149175;
        Wed, 09 Dec 2026 13:35:49 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c8dfbfsm112064666b.74.2026.12.09.13.35.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:35:48 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH net-next v2 0/4] net: dsa: b53: BCM53134 reset GPIO and 2.5G IMP
Date: Wed,  9 Dec 2026 22:35:36 +0100
Message-ID: <20261209213540.409737-1-wafgo01@gmail.com>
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

On ASUS RT-AX56U (BCM6755) a BCM53134 switch is connected to the SoC
with 2.5G SGMII on the IMP port. The switch reset is a SoC GPIO.

Until now the IMP link only worked because CFE did set up the switch.
With these patches b53 can reset the switch from DT and set up the
IMP SerDes itself, like the vendor driver does.

Patch 2 changes the reset GPIO to logical values. The BCM47xx GPIO is
marked active low, so the behaviour there does not change. I could not
test BCM47xx, I have no such board.

Tested on RT-AX56U after cold and warm boot: switch reset by GPIO,
SerDes PLL locks, 2.5G IMP link, ping (also 1472 bytes) and iperf3
~930 Mbit/s both ways on lan1. Without CONFIG_B53_SERDES there is no
traffic after the switch reset. The board DTS and the SoC side
(SYSTEMPORT driver) are sent separately.

Changes in v2:
- patch 2: use gpiod_set_value_cansleep(), return GPIO lookup errors
  (e.g. -EPROBE_DEFER), BCM47xx returns NULL for an invalid GPIO
- patch 3: add Florian's Reviewed-by
- patch 4: rework as Florian suggested: use the b53_serdes PCS with a
  lane map for the IMP port, port 4 MII page, one lane; only the 53134
  specific setup is new; check PLL_LOCK; DETECT2P5_CTRL as 32-bit
  read-modify-write; no magic values
- needs CONFIG_B53_SERDES for the IMP SerDes setup

v1: https://lore.kernel.org/all/20261207221352.64396-1-wafgo01@gmail.com/

Wadim Mueller (4):
  dt-bindings: net: dsa: brcm,b53: Add reset-gpios
  net: dsa: b53: Get reset GPIO from device tree
  net: dsa: b53: Allow 2.5G on BCM53134 IMP port
  net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G

 .../devicetree/bindings/net/dsa/brcm,b53.yaml |  4 +
 drivers/net/dsa/b53/Kconfig                   |  4 +-
 drivers/net/dsa/b53/b53_common.c              | 27 +++---
 drivers/net/dsa/b53/b53_mdio.c                | 24 +++++
 drivers/net/dsa/b53/b53_priv.h                | 10 ++-
 drivers/net/dsa/b53/b53_serdes.c              | 88 +++++++++++++++++--
 drivers/net/dsa/b53/b53_serdes.h              | 24 +++++
 7 files changed, 161 insertions(+), 20 deletions(-)


base-commit: c6178d99575e0f97246ac255c7b086393bb6af90
-- 
2.56.1

