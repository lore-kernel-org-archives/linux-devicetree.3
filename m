Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807549;
	b=AkY9HzDm3A/f8+IAWZrHuPqDDXoTR2N58JHMz05c8t7U5In0Ij5GiGpLOj1HKNAXa6fi
	 slXlseqkRGwHIt85fI+eKQ2Sl1NxBbzIIhC7NwGqLFCUCxpZMUTEarvE8krlDZnhF5gQk
	 X+l8nwMuyC3Hmz2Vk+UFLbn5UFriKmA7bos6x8eAgHMGAnE7ANiNSYgLeJLE78yPeF6f1
	 3xKBpa3TU6ixcTdbCwU+YtXDkajzFi3MgZcjzdkZHRkiHsU6P0zymOJdCv+k9FaYhTWOb
	 egWuiHAvy+nJxHc2EnfZP8LL6CB1enYGda37rbbZVsOidMH8wgv2je7a1tEXtZx2a4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=chM+lUCWTz/GUIQH4ncpzGwQ0NMhyq9TFOGPALyYdTg=;
	b=2HdaAWGjhJ/QFNuzapTxTsBfPeIwJkMR4KLZilHxLceo3dHP3dS/P0yVnJesGhE0tCtT
	 N1QYqS416mFts1iDLsWFpD4MudVbLIwt6oc1GwA/cImDPKRLV1Zdc5fsQkgBkEzL3aVzS
	 25Hj5+IXJ75I3W3DfIPPya8Pd6fIifq0C+yQ3/COxLG79WWgydOt1f5Dw4/5nG0XGE3cV
	 rii8OsVwTduDHoa7daLGYFj+HN06KCgzRlA44MLAWYv5y/ZPMJ73rx1p0wuzfWOwpNzf+
	 wopXII3rprBRRZm7tEZsO7Wef0ZMehRYiLBoMHZUkAM5qOg9yNOzqV/3/IfE2i4XSvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytesatwork.ch;
	spf=pass smtp.mailfrom=bytesatwork.ch;
	dkim=pass header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HF+9iG9+;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E9E606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 09:12:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5E9E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HF+9iG9+
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so3200425e9.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 01:12:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796807546; x=1797412346; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=chM+lUCWTz/GUIQH4ncpzGwQ0NMhyq9TFOGPALyYdTg=;
        b=HF+9iG9+FxPNG7EtIDBNpvoeX36JvysyOHJyibh7WO09ZPIWpKpmzAnFdmlsDQBLfC
         1ITyowKMqQ83CCqAMz5u7Mvs3q3syCB/QrNRHbkjwxmJRN6X5IZtnbQ+e9zNC9ipAF59
         6LYJ9619dbZse9hcFzP7XSEIUA7TWQgYegzDfF5CndXMzSJ9S5t1MWtKHKGXigx7w10d
         YWg7C9Fb1W9eMwu5C4h151NDLwKNo+hZQzI7KJqgwfz83CJJK3bjZQ1BTUgZY33/mwPG
         ICq/skabah9b9SNJG6RJSKRGmMYUdVVp/xGgpTd3lz88Rd1fn7ZJtLgUk7OCBKWhxyDu
         0e+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807546; x=1797412346;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=chM+lUCWTz/GUIQH4ncpzGwQ0NMhyq9TFOGPALyYdTg=;
        b=wegWDz78iYQTbtkOt+EE8Z41NgowT9+mwcMgHAlMxYOj4o9z0sIryklwmZvCc8hjRD
         hp+q9L7uLqqfro/GZlq4ZJ2QjCGkhsuZNrHpuIdyY0DNAZvrcfWcj6r5L7UTUEKrqs9T
         Mb4uiSPW73o0UUup1qn1hd0TdM2q/4T+wNtE8ouAMvvQJGJFIXxtXt5dmpqGigVxcBP5
         vscPmXPrdV1TUunvcpRqsWmWoYLGrGqohoodrukWF2ZuLhX3l3sKGxt99Fz/OmPVuWr4
         j5Vdzas4R3FIm1CQeiNCT5YylHZI10MYiBscLffo0vVzyGcb6AA9z4Gn9G10/Ao7LuiD
         eXkg==
X-Forwarded-Encrypted: i=1; AL+hErGZoAa2Imrmvu5/Y9zRkuMzC+Itc+ZbBO8TUYLqMMn0fyDqUTWXUkvaFD1LqUtcoqNal1r9l77CS4ug@vger.kernel.org
X-Gm-Message-State: APuU4Z9qI7DC1XlTEeK1OZA2ij1bMgqBpi60UG5LhhHpfvI3MK3whBAq
	g8LAkBmhUxHxdVfaLVq6SmRUZe93Wgt5eyKhcJYqgUEXaQePSJxhXd1RmShtPI7ToNg=
X-Gm-Gg: AZFdTZfCswpyn2rw+HP+5NkcYclIJFAJpbTLTdBH0QDOZMNaeX1yRzigrMGX3Tj8VhS
	lbi1iCd5fKWqt0iks6fRZOLK3DTVHL8eBWeSTTW12mj3ceoMmRpU0XJvgz6fLO4ft1pMbzUUqh3
	zfekQDQYoqbNhC2bNh9XxNUEOPu455w8Terc9HwRI0dF+z9VC+SmmQKeEnS5bQ9IzS9v4MAwLUa
	mUf4t0xlwmKe+DBp6Qo0a7o5MW9MVLbTwNMMHPKVu02RhGas/r1xn1QMntpjsOKdC0IEdInbTSG
	ZIHeIK0dXGGA4xLZI2ZjKUUe+8AjbMmlD0ACbMjRFomTmB0AvCZyKq/7D9COAca3sC/M9KMZ9Ca
	Dk5p0pGsecQzwSDYbnyx1Lh5DF/ce8t1SUZFG/yMSgf2+VMfdM5cgs7c5npPmXNHjSkGQ4V+Dt1
	CxgOpB4bEPM67Fyv0pS7LJeBIPCSSDh4c7a+xUiUpsjytGEDzUC3f8Bq8wppg5n8Lyp5o7Q0tlq
	ruew1mVAlZrkU+OPCknRiLJhFUmiaaRb0bQ5b8NsePo7MaOL/0MqxV9YQEXk9LYlemgPrmzKaCc
	KkKg1o2segBOKSw35Njsge7KtZaE/qRuz9n7lAvMdYc6gpvel2HnGlXcOAnI/o4JwfMfYh9Jj02
	HcRjjbeDCPOO4cufHrq/FCw/UdwDad98=
X-Received: by 2002:a05:600c:1989:b0:4bb:e751:e04d with SMTP id 5b1f17b1804b1-4bc0ed1bf00mr40021125e9.13.1796807546086;
        Wed, 09 Dec 2026 01:12:26 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net. [83.150.40.162])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11c83ca8sm20606485e9.1.2026.12.09.01.12.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:12:25 -0800 (PST)
From: Frank Obergfell <frank.obergfell@bytesatwork.ch>
To: Vignesh Raghavendra <vigneshr@ti.com>,
	Nishanth Menon <nm@ti.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Forsch <alexander.forsch@bytesatwork.ch>,
	Frank Obergfell <frank.obergfell@bytesatwork.ch>
Subject: [PATCH v4 0/2] arm64: dts: ti: Add support for bytesatwork byteENGINE AM625
Date: Wed,  9 Dec 2026 10:12:12 +0100
Message-ID: <20261209091214.674690-1-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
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

This series adds Device Tree bindings and board support for the
bytesatwork byteENGINE AM625 System-on-Module (SoM) and the
byteDEVKIT carrier board.

The byteENGINE AM625 SoM is based on the TI AM6254 SoC and features
LPDDR4 RAM, eMMC, SPI NOR flash, and RGMII Ethernet PHYs. The
byteDEVKIT carrier board exposes interfaces such as Ethernet, USB,
CAN, UART, I2C, and an OLDI/LVDS display interface.

Note: The display node references the "youritech,et050wv05" panel
compatible, whose binding patch has already been acked by Conor Dooley
and is queued via drm-misc.

Changes in v4:
- Fixed touchscreen interrupt type (IRQ_TYPE_NONE) and reset polarity
  (GPIO_ACTIVE_HIGH) verified on hardware.
- Renamed lpm_ctx_ddr reserved-memory node to generic memory@9e700000.
- Collected Acked-by on patch 1.

Changes in v3:
- Addressed Sashiko AI review comments:
  - Added interrupt-parent and interrupts properties to goodix
    touchscreen@5d to avoid polling fallback.
  - Added no-map property to lpm_ctx_ddr reserved-memory region.
  - Renamed R5F reserved-memory nodes to generic memory@<addr> names.
  - Removed disable-wp property from non-removable eMMC sdhci0 node.

Changes in v2:
- Addressed Sashiko AI review comments:
  - Replaced conflicting extcon/usb-role-switch setup on usb0 with a
    gpio-usb-b-connector node.
  - Switched OLDI configuration to single-link (removed unused oldi1
    and secondary graph endpoints).
  - Kept PMIC ldo1_reg (VDDSHV_SD_IO_PMIC) enabled with
    regulator-always-on.
  - Switched CPSW ports to phy-mode = "rgmii-id", replaced deprecated
    ti,fifo-depth with tx-fifo-depth/rx-fifo-depth, and moved MDIO
    pinctrl to cpsw3g_mdio.
  - Set MMC0_CLK and MMC1_CLK pinmux to PIN_OUTPUT.
  - Added EXTINTn pinctrl for tps65219 PMIC, moved backlight pinctrl to
    lcd_bl, and moved touchscreen pinctrl to touchscreen@5d.
  - Switched remoteproc/mailbox setup to k3-am62-ti-ipc-firmware.dtsi.
  - Renamed main-supply to regulator-vsys, removed status property from
    dss_ports, and dropped custom/unused aliases.

Frank Obergfell (2):
  dt-bindings: arm: ti: Add byteENGINE K3-am625
  arm64: dts: ti: Add support for K3-am625 byteENGINE on byteDEVKIT

 .../devicetree/bindings/arm/ti/k3.yaml        |   7 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 arch/arm64/boot/dts/ti/Makefile               |   1 +
 .../arm64/boot/dts/ti/k3-am625-bytedevkit.dts | 329 ++++++++++++++++++
 .../boot/dts/ti/k3-am625-byteengine.dtsi      | 290 +++++++++++++++
 5 files changed, 629 insertions(+)
 create mode 100644 arch/arm64/boot/dts/ti/k3-am625-bytedevkit.dts
 create mode 100644 arch/arm64/boot/dts/ti/k3-am625-byteengine.dtsi

-- 
2.47.3

