Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796462318;
	b=jbjntVA5kaq9Ubkm6X1UCF73Ir8E/P1o1DFRKqfi2ZyF16eMyJ4NzpkqGXk+DGxrEuuu
	 Jmj26MPWB5d14Uj2bU+R/v9LDKKJnnSvTqxtkWW9VevNkQFp5EX7nBWKLIGAm7dWJHOKG
	 gRSUgTuxCPF9x0Z2QjgP2r8w4gRZKn9sG6TshGyjPXxrR6kP7dRSypPfQkGkmWmbSpf+V
	 343G+10trL4CD8n1OSPUGTRdeLOpmz4F3gE5ey8yg5K2ecaA6FILVoo14bp6lDZ7bm3rj
	 mqO95eTs+s7BFPL5mct9EAL7j89q5b/vezwYZ3cizKqOXroOwWIFVqWbfq21hz8uXog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796462318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x3Sv+iUzayV9teKutMBWnit+Fx7CYM4SNtgJYDfYTF4=;
	b=nEAz7y+AAGkhUazKpwHlzmyTg3MwcZ2GApzFh9+6e5PLeapF0+HKHwNaRpQ7B3LwBB05
	 ipCtAF3Fyf5MOxpJEHF29gYfhhofVYNja/oWJfncNVv4h62D6BuTZkvj92HYI77EOSFRZ
	 W1T8ix3+CWXmLfd2S1wNJiE9RrlV4wHopxeNfZWqI6Qc59jGkyPnX8qintBLYc+bDUj+0
	 wc2uWXATvn0Xw03SmnkKR/o+uH01gMW1pLo+4jjW7JNDhjf8+Op9MTWcyXuc+1FXMfg5X
	 eNIsOGQFCgD5bKoUHe5ZQGpin0A9FSS2TeKoJaXRGe5iNGla2Hw9Bv4wXLBuuWd44Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vi38a0WW;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6491606A330
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 09:18:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6491606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vi38a0WW
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5be3d5927ceso1402675e87.3
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 01:18:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796462316; x=1797067116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x3Sv+iUzayV9teKutMBWnit+Fx7CYM4SNtgJYDfYTF4=;
        b=vi38a0WWyACrlY4t0/MSYNSIZJkgv3iHtJupEZ3rbTXlIdw8OyhEF3qScKtvYIknkH
         ihTfhLIR9hmY0pOSz3u2+8FuWI/XnuEYFMgQSdvN0kEiK5ffuKhaLcaKyKT239FObtvn
         torrj8skzQa5+OaajsC/cRZAv+NvRcLXH8bnHd4layjiqcZAQTvgwE8vEjCfR7cpQ01U
         XT1CqoboSAHAA7IkOlFbWgD8wECC1uM8k0NyUzzqqPQYTxexhE1Dcv00xgIZkUnojdiA
         TivH8mjZjBC1QpwTPGzZxdRTC9/MNOFqyScJ6o9GkSqx8sOBB56TMe24yabPgmNIeJFz
         54Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796462316; x=1797067116;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x3Sv+iUzayV9teKutMBWnit+Fx7CYM4SNtgJYDfYTF4=;
        b=GIlU+GZ0/aIZCG/gfORoYce7VYvEjD4cYH3uvq9ME3OHF7Tw+QVTgOZ9V39XERN7rw
         5+uAXqiRLFlVFMW3JNp3rMgRM3ScZ/dw9RYpDEYD60/r0RQNtiI/ls0Jt7nQCucEbaee
         6Q6W/HleKkrlepLgHKRlX2NUoxofv0mMoAuqA0QJLpnj7P02R+UR7Dng2OjAmJdhAQ3d
         5Ary4edxmmNRxNFzH4txHMotbltaeGC0i/Zd3T3Tjg8kFBPCnrwWnbUvhpCvsoXJxS0C
         wEpa/5SWsBGEd6/PqHOFLvuFLZ8su1SP186uMkC58E+usXE198W1JKpKeQ394VcLVyvs
         zkEw==
X-Forwarded-Encrypted: i=1; AL+hErG2abosmBzTOVK4GJw0dQDian4g8dobouoC/EYNvlskf4NtvQuY1XHp6MsvHMoJHE6bpg0S92PpTvcQ@vger.kernel.org
X-Gm-Message-State: AB4q+uGV4vLWvqN5gL7onf5QVUzZKlX9pomJjSC6OKFBjoNNNlwNONlr
	G3TUfpcDW1gBs72neZ9G4oV8H0cGG45/y9pR+dIVA+0ND6vsToxI09V6
X-Gm-Gg: AZFdTZcA+NngbJIZw8Q6kE5Oo8cnqyyF8YQcc0HzqwAybYrNhEB9cZyUHLouc6QOPvL
	ucct03ZeETnVopLY9kWZfoY4tIshVjQEKhPAwC4qjfniWOlrSuFiNSUdjMsfHprSE7NRB1QZrzy
	HywKms6b1sQVUVvPOy218kdp3xHVLz1DthGYdMRplPTRNWiHvumLy9A6CWWAt/b9kg/LZXaQkPj
	4EvloSK3bW1GvBKxnRSWIxm4JLB9ZuI2EqHfyAkvmaz+u2c1iswtt11Q1A7h75Jg4h5gBaLXxYM
	+6nt8KfB8ZbVZ8vhNQ1nOO0qWw0zJ/hlKLIrJxjdQ6DZrurU7PohDOKaXa3H9oCLgd7vHiHZbI2
	VPOj88UvrE5wmjdmBVa6iegLGPIeulqttM55u6zAYgkSPrfkdAyj6+220Wzd+mLNx6lDu9j4HZL
	nHYO9/Xa3Pfqu4uDD4qUTBF6Cr9Z1qhP78LIGGDfTVCCAx5jfnkl3kAc6utN1bZ4gyYn1H4NTwP
	EVUsQICI0EoglJPFP8cgCOSMNe2IF46x1VmTCCFezTFLnyFTz3MKpIiPYKZwo/SFUcn6ydj9dK3
	hajfBX+5rOf+uU1+vW6Yv3xuzkuZQSrsrmKNuU4+lPJGR/F6Jmze40TfjoXrhtlV5i2k
X-Received: by 2002:a05:6512:23a4:b0:5bf:f7e7:85eb with SMTP id 2adb3069b0e04-5c386161487mr1171671e87.21.1796462315668;
        Sat, 05 Dec 2026 01:18:35 -0800 (PST)
Received: from NB-6746.corp.yadro.com ([188.243.183.76])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384abc5c5sm1316234e87.81.2026.12.05.01.18.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:18:35 -0800 (PST)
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
Subject: [PATCH net-next v10 0/2] net: phy: dap8211r: add LED control support
Date: Sat,  5 Dec 2026 12:18:27 +0300
Message-ID: <20261205091830.3244923-1-a.shimko.dev@gmail.com>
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
The second patch introduces a small helper to write extended
registers, since the LED registers are accessed indirectly via
EXT_ADD/EXT_DATA and implements the four LED callbacks
required by the PHY library.

Hardware verification notes:
Bit 13 (DAP8211R_LED_ACT_BLINK) in LED_x_CON enables blinking strictly
for the enabled TX/RX direction bits (bits 10/9) rather than blinking
unconditionally on any activity; without bit 13 set, the LED does not
blink on traffic.

Both genphy_soft_reset() and the device mode software reset
SW_RST_MODE in PHY_CON 0xA001) preserve LED_COMCON and LED_x_CON.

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

Best regards,
artem

ChangeLog:
  v10:
    - Check DAP8211R_LED_FORCE_EN(index) in dap8211r_led_hw_control_get()
      and return -EOPNOTSUPP when force mode is active, as suggested by
      Sashiko AI review.
  v9:
    - Drop the dt-bindings patch, as ethernet-phy.yaml already covers it.
  v8:
    - Reference /schemas/leds/common.yaml#
    - Add unevaluatedProperties: false
    - Drop items under reg in the led@[0-2] subnode of dptel,dap8211r.yaml
    - Link: https://lore.kernel.org/all/CAOPX744wYc7JLrjcePWWpAyU_Uzbd37hsxBfjwAmUYRwu1nWow@mail.gmail.com/T/#u
  v7:
    - Add clear LED_x_CON in the dap8211r_led_brightness_set() function so
    that stale settings do not interfere with clearing the FORCE_EN bit in
    hw_control_set() when switching back to the `netdev` trigger.
    - Link: https://lore.kernel.org/all/20261127063708.3074433-1-a.shimko.dev@gmail.com/T/#t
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

Artem Shimko (2):
  net: phy: dap8211r: fix kernel-doc comments for extended register
    helpers
  net: phy: dap8211r: add PHY LED control support

 drivers/net/phy/dap8211r.c | 279 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 277 insertions(+), 2 deletions(-)

-- 
2.43.0

