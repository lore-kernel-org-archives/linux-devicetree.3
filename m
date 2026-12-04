Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372094;
	b=hbcstuqK9sTNeTldKVXAahrcK5c2e+4HdTgxJCzB1/nj1/DvFQt9eeKs/MtTNWdTCius
	 DHuDWqcBt2hJLGTlZhswF7Ku5Z6M+6I8LQY2qWwFyr+RUIhq6tGy48oK1O/68S0ubm7uy
	 PMwN9ladDf3M7RnkGBS7LKKQZRrFEF0p9UP5rF73DZTKJLVcc/AISlNr6gpWzeDw/ZHYL
	 qcpi0gJiI1degasnJ7wwxhdazKacI72oTnNYBF8EzBq7f3YjEFraDvCz9cvQWWWegsgBU
	 II4TyVV4jZJA+r+8zGRcZEhEu3GUJ+ch98inSjXFz5hd5JHJRVHlevtdKV3T9jsFwPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=03QCVBBawApWsLp4hH5oRKQgDnrHYZZHWAIay4QFDaY=;
	b=UTb7vQ/kMyphQEyiBn66ozsZz53y3rjlBDZLQXPYWhSSo5bBvhVRK0SsFUwNwMs4Lua4
	 94zR91z6h4ynsMA5tybvSqj+HHOD9b+Q3i5G7X1EhjoNW0trGVGstmYpmXM8SX5C+y8HE
	 EGHFQDbp0CnI67oD0Y+bsrDK7fO8nVxLknIVWavQ+e/+UbO7J98mE8jlh64qlts2VE/hO
	 tX2F+4YBmWG/BjQx1kflI3oGp2OO9e2gcyQn0SMa2O3oFjEK6FEpbPTLivt60XiOkcPqy
	 AU8uJnBQwoTZwEfrXSAoQO8sUtRDLb270VY4Ul+06LczZoppF7MeEkTpyLPUDZOuFRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivQB034k;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E839606A32C
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 08:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E839606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivQB034k
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c1465bbbdaso473315e87.3
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 00:14:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796372093; x=1796976893; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=03QCVBBawApWsLp4hH5oRKQgDnrHYZZHWAIay4QFDaY=;
        b=ivQB034kEn1siD7kdOpGtlal6GvycxPtxk7XWKRZPI6ONly3v0NIGpY3Pf9LgrIwyT
         2U4jXu0cALnJFVA2ysVwa0haWUxjzMOPZ2fpN8r6mcT62mtjzwMHZCpq8HURrm4k5G77
         fhr0yn7wSb0XIgzwMzBNC84fJ8PUQ4x0XHrX3+9QvfoI+GnvjTj6zu56qUq49fkm5N/j
         RtMXbGCyHCdodI8X/c7o9vGoGvgzktpqAwuaE8HUq2lBq6od0AgHRMsB2MD/xlp1N8nL
         qir85tPbU/C8rzxH35Sfq2h239M/mJzb8Q0jPxrLcnMuTOHSbHIbJaDYsjBPAy1DR2N2
         HhaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372093; x=1796976893;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=03QCVBBawApWsLp4hH5oRKQgDnrHYZZHWAIay4QFDaY=;
        b=VlPfLydz92KNzZIyTvnd5i+v2yJOR9phmL/+k8gxTl7aNRsHQVdJzybt2Gv5nnZhTM
         BDV2VH0CgKZPWhsx/7RhyIu9dYPfzZP8/0L6lK3k2fy4SU61BrV7JpgbIwAtu5VSo4lY
         tefnck8eqSHEm/XQfL7DwztjD8FZqCd/jTz6oqVVsKIZTxQ9RMvcShelfbRLQYDq+Y70
         QNjZmZZPvnYz+jffRBccZ1ZI0HX0ECCgGxtPLRh2FJgjMMlCW73HmJi4jWMyrAL1t3Y5
         ql3feJy7Ep7/yjmaB1Ego8R0cvqzmHuwBqN/xouW09+DXmrOX/NhCaiUb8mDtqSfCj7Y
         +KeQ==
X-Forwarded-Encrypted: i=1; AL+hErEWSX9bgo02qk9yNdUY/xFjlD1qpGlG3aGj3suJ7z5GjJ0E2e9McggL+aq/p+r4AIZ9Ag3kRq+e9joC@vger.kernel.org
X-Gm-Message-State: APuU4Z/itYQ1oNDOvGMj/u2uB5caegjcoDMTKIavbi6F3WuNFv0RlZpo
	hW30939+4Xd5ndHxoiqyIGru1omFTazpxTQ6b0ErYT4CpEBR+GgtSfYR
X-Gm-Gg: AZFdTZevJ5wOJySq/jG269AXHMw9SKyITB2YVq9Zmbympq55QMnAHVm75bwWc8X8TgU
	jYRtjYAn7n7cWDls1DLAyQ+1FY+KZVlpkt6Y9RskeNDYG4OrueHaSgU04Wi+VZwfQZQDdIAm6pt
	YmSlM2ZOfhwQZJg3Y04nJnUudxTsviBRwwP+k/7GTZonAPC4iCzfwJjqYchIMl6OYY+70RpW0A0
	1vGmeaft4fQTaUpxsJuBIC5uHnvfl+SydrAl/vR21GaQ6lvRdNaw8vivw+VDt9QWN0xSbPkAL2w
	mqdjrSl4teyNdwCWY3T1KJ1krdUC1gN+SqjBp9EH+kzviLyLkdvy9UUL9vWKP8DyNLmLhRwCV23
	+sReDogV0Ujlow1YW8dUOrm7H092ptaKdh5vuwk4SxB7ohbkwAa8G3OAloE5vkowS8t9PD2MFEp
	5Lin5oA7GuJuQRa/39ENF5ESpJ64BF26Dn0/78QbGrqejADrNErmKBML2PhMBdcFcUynxRkLkBO
	Eqv6DdhKLSpr6v72nG4nl20222STWN/9Tk+tb5LmRBsOn7VOK7dGf/Qx2gyyhzK17fY0I33LDfV
	w/EzHWesxXtDEQhGSiXSjlaAKp2/GQ==
X-Received: by 2002:a05:6512:124a:b0:5c3:7f98:6db8 with SMTP id 2adb3069b0e04-5c3861e7c86mr266421e87.66.1796372092424;
        Fri, 04 Dec 2026 00:14:52 -0800 (PST)
Received: from NB-6746.. ([188.243.183.76])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3849a5f1csm434572e87.7.2026.12.04.00.14.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:14:51 -0800 (PST)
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
Subject: [PATCH net-next v9 0/2] net: phy: dap8211r: add LED control support
Date: Fri,  4 Dec 2026 11:14:44 +0300
Message-ID: <20261204081448.3199171-1-a.shimko.dev@gmail.com>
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
The second one introduces a small helper to write extended
registers, since the LED registers are accessed indirectly via
EXT_ADD/EXT_DATA and implements the three LED callbacks
required by the PHY library.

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

 drivers/net/phy/dap8211r.c | 272 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 270 insertions(+), 2 deletions(-)

-- 
2.43.0

