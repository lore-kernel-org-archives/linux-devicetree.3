Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222613;
	b=Va1nibJBECKlHc/nelle4E4VH4B6VyLnN3fFpgHWd1jZFayw3ZdXOhQq519nRsnKzEqh
	 hu19Os3Rzx/3PfhUgznDfG12NO0Dfi5qScVsxp9qhbtiAsAHLJbSTf8y4amv4hNhlj6Kt
	 uXCp2J9wOJDz9SRpYtKje0d7KSivujrGGD9rU/NeUWKNKd+5MSPmT4UECQ2PUyoEkXx5M
	 ltX6fz4M00/rmONXADO/qBzrXkxa8CB8i/QyHvmmAsSzsOyLf8CXnmhjXxhBPLeUwUCwv
	 lD8MEvWMupXdb488Tk6j1j9Jj3rT/qzXvONwqQ+IgwFnMVjnkdnqrXbi20ZuPpP49fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kcFTVbBqMDCtqyA/UyXiRoJgagMSvKfHd/GcD0vSICY=;
	b=uCSw6EfbdF8RS8eX2r6zPPJoNwA+BxOF5ldVqGq5HHzhwiy8DmCGUP6pWNDM0Rx3PGSj
	 H2gbWKN7lPCUurjIEAr+sSuyC1W7XUHfqJxe+q1NlKTNnFy+NnNPdKrNNFHyXryKptvot
	 C9+m5XOSjlp9geQP4zfz/u73e0sz2KyS5I5sLK/8rg9CxiN4tBs4okH6rHJkoe9bZwR0M
	 S/QM4gi9ndZO/+6VZehCrcVT/fGM0yKjRYni8JiHh3yC8Xdme181KyeP/g+UGEQo3BLJY
	 kz/whcIqORw9Vh/OJGUbKe7SeC2dugvYZ98WLehCyKlPWxPY2Zaf2c1IXfV6Jko0sfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MpDl3Xey;
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BFA4606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 14:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BFA4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MpDl3Xey
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c126f80426so12371817e87.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 06:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796222612; x=1796827412; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kcFTVbBqMDCtqyA/UyXiRoJgagMSvKfHd/GcD0vSICY=;
        b=MpDl3XeycEJhlZJLkFjOFuJdzgTIOQVWAxbKKPEHejYW+CLbllAfOAWgWH9VZNFdo0
         isFPmZ/rwCvs3FC+VbRLKJZiMw2EevPHHvc8cC0PGsXrZI9uRS92r8h7AGjy75qtNzQX
         IW7UQPYIMWgYmhrckwt+hJ6hdk4cyiRn3e0vjA+Rxh9IElBG59TOR9E/37RdZCcX7oQq
         3A3Ht5wHxYIrXdRm3NriCRCiWc9uxC2QBVcKvpatSNyJniZmIqWOn3fYdARLk65rU9Cr
         lHFcGnTPq1U5b2Y6Bim3bdCP/0w5AbK3nWqqyuwy07EIm+XYjaiNtV9aqgzWOAltiwYh
         0KfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222612; x=1796827412;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kcFTVbBqMDCtqyA/UyXiRoJgagMSvKfHd/GcD0vSICY=;
        b=PsxwPGtF97Yfb8Cxwr2C33GRjFeFXUROM6MgyQoFUEYA2FM/fmJrdRs9/h7cBhADwr
         IFwXAGGbe3F/794gUHdiRZFo2XVE2mqNzPJE/DTCxoBNuRjz/TXEXVLg/vto7qaIOKCa
         9gaDS+eLsCcUiUTjXLsQ+Xmnzn2I1UPb+pWaHQplaH33Gx4wGb2tRh96SRBv/LD/byT5
         AnYquJ+VLmc65XaFSR6THueCaobNx1g8zNRMJuSA6pAaKk5VsDubPrnR3h11bkIAItA5
         hNS3YAb2n1N78BHo5to0Ddmf80eF7+g62XOmhvT4DgAT25YJAReANSicZaH55CZuFgVC
         XRNw==
X-Forwarded-Encrypted: i=1; AL+hErEepmPBxI8i33XvyuVmtbPlJ7dH1estg+wL/nTSOZr20n4T5cnMPgSv/kMOXGyrRZfJVcGRdl/vtVmh@vger.kernel.org
X-Gm-Message-State: APuU4Z+C13/U/OSyz30wc4Np1A3KmU0c6pk3ZPKe4z7itW0CUSCxvx5d
	CDbiAaiHEcNztEoyAeYwIYA+yJswECvlKwMpLAY9bNs4B21LpPgqVd+c
X-Gm-Gg: AZFdTZdqA6OiAjFCHx4JvBuL7/lSyLbuy3UbMrI1QF1S1iOkDIeZ6q9gsE9AL5sTs/8
	8J8/psvyjmnoZO2+5q58ySk62JQ9qcN2AbKDQrg+2IvgiGX3kkzFjY481e+zhB6Q4qx0uqsWgJx
	mbBEvoH4wn9MTmP6HbP8fNOomKfqm6RjvtJ3iEqgGeaxHZ40PULic9VtY/SzrwjBL31Q09XeXE1
	vwWKzR1hyY8C4SfT99qGzdS3kndXdS+w9FCDqFlgPolNh5ccvxWYT8xxAn6QcvYuouWIZQ1SKzM
	Ik4W+EI4Nh5NoDxnVjKfhCR6SgbZswPhvjl1b91fQwmYblIeMwvXwzaavL9tXbZcKftmaZroOgv
	bAo9cy4MzNfsBDO87yWZ8p56EgafXswxrFKk8h1OATrpzDOvUTfgcB+A4B/TC4PAXScDM0oUbFX
	giG+I/zAHo4TokoPPTw3wlfGH3wqZI+scwYNoK7MkOZNfe/RcVhfPVTkEDY+Rx0U9EuBwbLWakR
	sTXnqIxNY8P/oV1nAR3yAefEaIVqWKE8bppjKbVYTNL0qa9XnDOJeWbhPRCH+NG4fyOth75zbnZ
	2kSZMADw+aJib9yAul5C+IjxiIA3ELOXfcdxqXXdI/eHJvqC3/RBFUCjR12vinsP29GE
X-Received: by 2002:a05:6512:401d:b0:5c3:38ba:937b with SMTP id 2adb3069b0e04-5c338ba94bamr6746625e87.36.1796222611408;
        Wed, 02 Dec 2026 06:43:31 -0800 (PST)
Received: from NB-6746.corp.yadro.com ([188.243.183.76])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd017708sm9585066e87.35.2026.12.02.06.43.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:43:31 -0800 (PST)
From: Artem Shimko <a.shimko.dev@gmail.com>
To: andrew@lunn.ch,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	maxime.chevallier@bootlin.com,
	pavel@ucw.cz
Cc: Artem Shimko <a.shimko.dev@gmail.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-leds@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net-next v8 0/3] net: phy: dap8211r: add LED control support
Date: Wed,  2 Dec 2026 17:43:23 +0300
Message-ID: <20261202144329.3167956-1-a.shimko.dev@gmail.com>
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

Hello,

This series adds support for LEDs on the DAP8211R
Gigabit Ethernet PHY.

The first patch fixes mistakes in function comments about locking mdio.
The second patch documents the optional "leds" node in the Device Tree
binding. 
The third patch introduces a small helper to write extended
registers, since the LED registers are accessed indirectly via
EXT_ADD/EXT_DATA and implements the three LED callbacks
required by the PHY library.

$ make dt_binding_check DT_SCHEMA_FILES=Documentation/devicetree/bindings/net/dptel,dap8211r.yaml 
  SCHEMA  Documentation/devicetree/bindings/processed-schema.json
  CHKDT   ./Documentation/devicetree/bindings
  LINT    ./Documentation/devicetree/bindings
  STYLE   ./Documentation/devicetree/bindings
  DTEX    Documentation/devicetree/bindings/net/dptel,dap8211r.example.dts
  DTC [C] Documentation/devicetree/bindings/net/dptel,dap8211r.example.dtb
$ yamllint Documentation/devicetree/bindings/net/dptel,dap8211r.yaml
$ grep -i "dap8211r" Documentation/devicetree/bindings/processed-schema.json
    "http://devicetree.org/schemas/net/dptel,dap8211r.yaml": {
        "$filename": "/home/a-shimko/patchwork/linux/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml",
        "$id": "http://devicetree.org/schemas/net/dptel,dap8211r.yaml#",
        "title": "DAPU Telecom DAP8211R(I) Gigabit Ethernet PHY",

Required:
CONFIG_NEW_LEDS=y
    CONFIG_LEDS_CLASS=y
    CONFIG_LEDS_TRIGGERS=y
        CONFIG_LEDS_TRIGGER_NETDEV=y

Testing:
$ ip link set eth1 up
$ ls /sys/class/leds/
stmmac-1:01:amber:lan  stmmac-1:01:green:lan
$ echo netdev > /sys/class/leds/stmmac-1:01:green:lan/trigger
$ echo eth1 > /sys/class/leds/stmmac-1:01:green:lan/device_name
$ echo 1 > /sys/class/leds/stmmac-1:01:green:lan/link_1000
$ cat /sys/class/leds/stmmac-1:01:green:lan/offloaded
$ ip addr add 192.168.5.100/24 dev eth1
$ ping -I eth1 192.168.5.1

$ echo netdev > /sys/class/leds/stmmac-1:01:amber:lan/trigger
$ echo eth1 > /sys/class/leds/stmmac-1:01:amber:lan/device_name
$ echo 1 > /sys/class/leds/stmmac-1:01:amber:lan/tx
$ echo 1 > /sys/class/leds/stmmac-1:01:amber:lan/rx
$ cat /sys/class/leds/stmmac-1:01:amber:lan/offloaded

$ echo none > /sys/class/leds/stmmac-1:01:amber:lan/trigger
$ echo 1 > /sys/class/leds/stmmac-1:01:amber:lan/brightness

$ echo netdev > /sys/class/leds/stmmac-1:01:amber:lan/trigger
$ echo 1 > /sys/class/leds/stmmac-1:01:amber:lan/tx
$ echo 1 > /sys/class/leds/stmmac-1:01:amber:lan/rx
$ ip addr add 192.168.5.100/24 dev eth1
$ ping -I eth1 192.168.5.1

--
Best regards,
artem

ChangeLog:
  v8:
    - Reference /schemas/leds/common.yaml#
    - Add unevaluatedProperties: false
    - Drop items under reg in the led@[0-2] subnode of dptel,dap8211r.yaml
    - Link: https://lore.kernel.org/all/20261127063708.3074433-1-a.shimko.dev@gmail.com/T/#t
  v7:
    - Add clear LED_x_CON in the dap8211r_led_brightness_set() function so
    that stale settings do not interfere with clearing the FORCE_EN bit in
    hw_control_set() when switching back to the `netdev` trigger.
  v6:
    - Return -EOPNOTSUPP in dap8211r_led_hw_control_get() if DAP8211R_LED_ACT_BLINK
    does not match the presence of DAP8211R_LED_RX or DAP8211R_LED_TX,
    preventing incomplete rule reporting and register clobbering.
    - Link: https://lore.kernel.org/all/CAOPX747OUSNbg2vqba3LL8r0chrTdpz6hOg1yf-n_wMX+fpQag@mail.gmail.com/T/#u
  v5:
    - Drop redundant $ref to common.yaml and inner unevaluatedProperties: false
    from the led@[0-2] subnode, as they are already inherited from
    ethernet-phy.yaml.
    - Move write of LED_x_CON first and clear FORCE_EN afterwards in
    dap8211r_led_hw_control_set().
    - Report TRIGGER_NETDEV_LINK instead of individual speed flags in
    dap8211r_led_hw_control_get() when all three link speed bits are set, as
    netdev trigger rejects reporting them together. Based on [1].
    - Add checking of DAP8211R_LED_ACT_BLINK alongside TX/RX bits in
    dap8211r_led_hw_control_get().
    - Add -EOPNOTSUPP in dap8211r_led_hw_control_get() if unsupported
    hardware bits are set in LED_x_CON.
    - Link: [1] https://lists.infradead.org/pipermail/linux-arm-kernel/2026-September/1172246.html
    - Link: https://lore.kernel.org/all/179560033613.3135.13122318439070700886@kernel.org/T/#u
  v4:
    - squash extended register write helper into the LED control patch to
    fix netdev/build_32bit, netdev/build_allmodconfig_warn, netdev/build_clang
    fails (patchwork.kernel.org)
    - add andrew+netdev@lunn.ch to Cc of dt-bindings patch to fix
    netdev/cc_maintainers warning (patchwork.kernel.org)
  v3:
    - fix kernel-doc comment for DAP8211R_LED_FORCE_MODE_ON and
    DAP8211R_LED_FORCE_MODE_MASK
    - use FIELD_PREP() for DAP8211R_LED_FORCE_MODE_ON 
    - Link: https://lore.kernel.org/all/20261120081106.2919010-1-a.shimko.dev@gmail.com/T/#t
  v2:
    - add a commit fixing kernel-doc comments for dap8211r_read_ext() and dap8211r_modify_ext()
    - move LED child node down below tx-internal-delay-ps in dptel,dap8211r.yaml
    - add blank lines in dptel,dap8211r.yaml
    - restrict LED reg index to 0..2 and fix schema properties in dptel,dap8211r.yaml
    - fix kernel-doc comment for dap8211r_write_ext()
    - add LED brightness (force mode) support to driver
    - remove rules == 0 statement
    - add TRIGGER_NETDEV_LINK to DAP8211R_LED_SUPPORTED_TRG for dap8211r_led_hw_is_supported()
    - clean up switch (index) statements
    - Link: https://lore.kernel.org/all/CAOPX74709XiLXLoioDJStTSzzhstC2sHpM4GieAO=3-37E18pw@mail.gmail.com/T/#u
  v1:
    - Link: https://lore.kernel.org/all/20261113110546.173624-1-a.shimko.dev@gmail.com/T/#t

Artem Shimko (3):
  net: phy: dap8211r: fix kernel-doc comments for extended register
    helpers
  dt-bindings: net: dptel,dap8211r: add LED nodes
  net: phy: dap8211r: add PHY LED control support

 .../bindings/net/dptel,dap8211r.yaml          |  44 +++
 drivers/net/phy/dap8211r.c                    | 272 +++++++++++++++++-
 2 files changed, 314 insertions(+), 2 deletions(-)

-- 
2.43.0

