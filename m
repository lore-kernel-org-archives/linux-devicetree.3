Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496837;
	b=lUnBqCbU8hQmJmufkzakXG8jWAXlKXlD5Kid+xx2MqehmOkf8zInULAuM6uEFdfBWC7Q
	 OlSdXhbO68iM9T/CvJwfaUPtthWAgrURW5z4jitSYhe7MT4lh2E4Y0xyrueh1Gm5PWZE9
	 kmax2nxt2bRFGsS/VnjjywtwUCy9Qfhmp5xO3I8NyLvMBgcqTfh/r9Q+2TY4WhwN5G9xA
	 8U0R1/wyOHgtNAPSN4dYxabUTQQHVTsA78L55/mW7+qupJmc7FeMlvmjN4zk3uWoFqATb
	 GFEPoIXoiJAGlZZS8V+/2PsqH5L3F/qRF4dYyroPuHMlTzo4OZt+2UuoGE3yfreXu9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B56tibveVC6phLoI38koAYtZUCeDVAvsuZB9kVE3T0M=;
	b=rCfYa8tAR4ygfmTRzdURp1KkQb3/FZjDekfyu8KiTLZEoDZbgWGg/meRqeLbhX03Sjj+
	 Y/E6i/V4UShHzS1wquRMWK3tHN/4ZaOqq03CKq860Y8XiDwR0V9qpTc+qrj8dKS5WTvtM
	 krAtpilXwkgFtTAlNBSB3rK5IXeYOCRzoEFryXKIS6S8Wic2d5dmcdNjcWzZS315+3UG1
	 /WKXhPkAS2H2JsAqlMEFxbuZE+uy4I2jzb3hLAyGIk+IN+MP4x4JVP+QJYr0kC7Mr6Iub
	 zpAzMKVfMlgWL+Xi+ff4Svrn73iWvKIzzgvE6bkfrIdnTYHdPBstNQQMNDoRR60Vv0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4F786FE;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1901606A687
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:40:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1901606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4F786FE
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a32576da88so243956f8f.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:40:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496826; x=1798101626; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B56tibveVC6phLoI38koAYtZUCeDVAvsuZB9kVE3T0M=;
        b=r4F786FExPDY58kyo/DHDKkFuzgXaxXyZ7EGUipLUPPIbKD6/acNu4wkHdTLC0eeP/
         +hwn4IlumQZz6oxnVOkW+VOsJxgeueyN213f5bCZx47SApnOJAg/kmCrHu/XPdYAVKHR
         Q2JABFOWQD7pVCpz2l32txZbPbD6C8WB8vIljVZMkhzDk8h/t3/3CnTgyooHOzptZVAL
         RcLPhUDMmDQzgSGOFY0QK5gkfNRWxY13eMvvgXWX0i94ZarC7Cp1osZXJKoGqPfK8jua
         iSbTyIuIOof0SA3d7qGL12Erqq5vkl9ndk6AoClwU00ILKvMksTi82h900zQxZru61RP
         n/BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496826; x=1798101626;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B56tibveVC6phLoI38koAYtZUCeDVAvsuZB9kVE3T0M=;
        b=A79ghvstk6RcYDBLCY8UZrU4ofNWWehv4zYjBag4Kart16pDIOMJVEoQKKZpU2QBKS
         8KxMTyWvzHLDerJYpShP/8uLquNnNf3ipDFbWHtmpBOeER7/HVTnq9n4g729taAnTXaw
         S285oEWFbCUFjq4awXwnKo0A2hh6UUJUvcSIs6wYz3r10fAzhLmnqxO76G4He+CNwTr8
         RaX3AAFmsOwvE9LH9do8CjI3i9aXifoEVug3Qp9TcyE2Ydz8ygmiubrljFUaV3+T96M2
         l6fNSjMYsEotlx/KsnC7Yy6t8U9Qv/YTwQ19tKLMW6pHinSeWzfvP/s8ew6g8vE39LLQ
         fH5w==
X-Forwarded-Encrypted: i=1; AL+hErF7BEtYI0ES3Lxwf2G3lgC0/V4f2vjLbUaf+FjqrnbK+ablGQyjzR6DGbLltWl8mTRahMYg3Fb5ZOFg@vger.kernel.org
X-Gm-Message-State: AB4q+uHfZyne+BEl06iEaEtogfTOJ8AIQPhsHoTfsL6hLgMTsINAJEFl
	JNI+l1mvV4Mku2pWOttHsqV3AmT65lEgTONBRtPBJ7d8HVNhNzFGQg9P
X-Gm-Gg: AZFdTZfxMGWxmZiJNNZ6O/EBzXU8ELAtIiCyTDqt/KskoQSG3uR6+36TvuF8GxJpRSr
	RmZKqii/qb0fqQ3P1fcEo41Ehfy7/g0C96MshETBZDMx44Dk338XEDbCOTgghMjgfaW1ixX8DR2
	hOuIN3ygiPH1tdyQVZcDZyPZPH5hIco5jm72ueqWb3t11ViizAIq+KGg51zNahU5r0dwH8oqrzp
	2GnDwagTOV8GYKFZ9UzyDyh+qoB1VpDMmZA+wHokcerL3k0cfWCzs5dqQ8QX+md9y8Vcj1sZwbo
	mhGr2Wrl//jkvcOkP7SlAldy5q9PDK0V2LQEFgqzmF7myW0igoTMdUMuUm1LjgC7OwbQ7BGUNrJ
	zXHzsbFimtP4sLNCrsCITMOahfXETqf3oGNqWhHvujIBK3VM5su8g542PzqrjyUiQoULNnHz1nh
	6zdr+t2bFBtLWrJI7pjqEZZ7VNvgauTFuWZOsMwHlVlE3Ho9yJpQDv7nnLbUniIxyOvYlCOGJ8e
	zrxSjpXuwdEZlrkg/A0qZGt99D4I+i7pN4E4liZElUYdhadrzUi4r4X5VeoijGyQAegfrOG6uqs
	VB+FZLQ955rR1i66aohC7L1viv5rHAXyvwc5/XP2iopiOrjTSnb1pvBB35zRwjh3aa11dQiT
X-Received: by 2002:a05:600c:3f16:b0:4bc:c059:a34b with SMTP id 5b1f17b1804b1-4bd9e0b4054mr17848495e9.7.1797496826057;
        Thu, 17 Dec 2026 00:40:26 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm189737125e9.0.2026.12.17.00.40.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:40:25 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 0/3] serial: 8250_dw: add the Allwinner D1 CPR value
Date: Thu, 17 Dec 2026 09:40:20 +0100
Message-ID: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The UARTs of the Allwinner D1, D1s, T113 and R528 are DesignWare APB
UARTs that do not implement the CPR register. 8250_dw then can't fix
the port type, so autoconfig() runs and finds a 16550A with a 16 byte
FIFO.

This series adds a compatible for these UARTs and a fixed CPR value in
8250_dw. On the T113-S3, UART0 has a 64 byte FIFO and UART1 to UART5
have 256 bytes: the manual says so, and TFL agrees. The value uses 64,
which fits all of them.

With a fixed type, autoconfig() no longer runs at boot, so these ports
also keep UART_CAP_NOTEMT. This fixes RS485 with a GPIO DE line on
these SoCs. The generic fix is in:
https://lore.kernel.org/r/20261216200927.3603489-1-angelo.compagnucci@gmail.com

With the FIFO size known at probe, 8250_dw also sets up DMA for these
UARTs, as their nodes have the dmas property.

Measured and tested on a T113-S3 board only.

Patches 1 and 2 are for the tty tree, patch 3 for the sunxi tree.
Patch 3 needs the binding of patch 1, or dtbs_check warns.

Angelo Compagnucci (3):
  dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1
  serial: 8250_dw: add Allwinner D1 CPR value
  riscv: dts: allwinner: d1s-t113: Add UART compatible

 .../bindings/serial/snps-dw-apb-uart.yaml       |  1 +
 .../boot/dts/allwinner/sunxi-d1s-t113.dtsi      | 12 ++++++------
 drivers/tty/serial/8250/8250_dw.c               | 17 +++++++++++++++++
 3 files changed, 24 insertions(+), 6 deletions(-)


base-commit: c9d71c8cb21b7b227b736b28cb318867e0474f79
-- 
2.53.0

