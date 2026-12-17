Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501696;
	b=GQ8oo6cEC1ku31ujqiHW+lrBaflv2Mrr5QJjFHr8J7Yb7LmFgmOEF16sRPpNNneUlEbY
	 zEyRLGUMfHByoYQhXf0rq8uMbaqLFX4OfZFfGAi6uMvxrYvg+WWbdgH6lmOMNTdsKiYT7
	 Babs14+MdSOseRUyHWklj7tqFEO+80jBtcOaFsQuZcxidzPb0A5a9zDl6HvGShDBSdqu9
	 KAWr/QcPH3aCy3HhCAwwyRnqDxt8KakWtNA89EYbUCGB0MOBnKnDp3g4Sq0gqE3TEbYz0
	 ql94eM54awaZGT9iESI1lOOcNLpvW3QNZ30S4AsbIwWKtXzL22bWQNrLZFaJENto+ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9WCfBqd0kcS3bI5Jk+ptlMdZqVs1efTS7+jG28WOTDQ=;
	b=OjTHJ+oY0+SmxJR8kcVOPZdPyjXSDHKj4c4vXAHP4nuncHlNGwVcOLJJ7Psm4UlXdUA1
	 UhXf2y64igUaYPikz3B9enPRQR9WS0RFL8M8hBf5pv45fgQG3LzMbvnIneWgIPuIUCvLG
	 cScoNwuN/GPgodBS32L/HYAxBdHask/0Lr+q8vErrAdLjVMLXZw+x1PhN2250Vubs7oH8
	 r9TUkSvNF9ewnebCEyNi4kR1hMj4F8sRzpDuWQIk4NNZLHsPoE84rL+LIMNE5yZEthTUh
	 4BGKdmKolL24JVx1YW5Q+vORR5xsp2oXfa5W/fARpZUGpYjNZ9f3nzWwuhU8Alk0u3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=upizhslg;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24737606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24737606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=upizhslg
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so6026915e9.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:01:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501694; x=1798106494; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9WCfBqd0kcS3bI5Jk+ptlMdZqVs1efTS7+jG28WOTDQ=;
        b=upizhslg04UnIthSvNCXQRp/w72mugcGUQOh7eLhZAkbEPtUAY6F2W3G5L3fnt4gBF
         xdGhT4V5tDw+iyrzkY1dN2ap1s+wmWrQ4L0GKF9knkwxswsHrE74sL4/z7fdSaCoPx/h
         YjuGJyrG3ry6dx5AnJXcW4/KpDsFmBjNXOzPuGKrV5U0DJyHBDGIV1q5OP9K2B0Yf3xG
         g8s4Oos+o7aoTUQWI6b3yO8GAkjlorAoU/BnQOOwi70acT7+DnbtaRGQBnt39DTwcvGR
         FEAgJjZZywj0McWyzeyByOs+gdpRmZDGNZ4YdJuXLR/Aji07N6VuO913mEZkM5U3TYAd
         iIwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501694; x=1798106494;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9WCfBqd0kcS3bI5Jk+ptlMdZqVs1efTS7+jG28WOTDQ=;
        b=FK3ZNp7xlEMRTFUiVTnAYcoETTcV+++Oe3uCArx/opsrJCj2MXRmdk7bVcmM9rcme/
         End9Fa4brAbHMCUHi9GopOyJ28zjFuQrC1zaNDFoztXQZLxL0yFa6gbFpZvf3S4Qw26v
         daeZK6VSag2Xeuq9uyUgE/HhTtbFGdtQoHni0LQRbyc5N/D3vgBCIost4yTNqt/W0ofM
         CIELGql3AIQNSbWKrnlQIziC4j+kLpc5fO2v2wtbuuqc1Gc83BOB8qsJhj4L7wAy/IBU
         bbMY1IjSOArjevRtq6E7OIiuQ8ljTd8YWUNbBYIB02wyvMQTNdiltTKPb7ae4vEZgCaF
         qqBQ==
X-Forwarded-Encrypted: i=1; AL+hErHhKsKd0egC5NyZP7nk2Diu7tCLha04QFUvl971jIQ2h+AcnwHUW2z++DRpxfDc2gw4vSSfp6cqdoSk@vger.kernel.org
X-Gm-Message-State: AB4q+uFN0rCAQmp83QxbtBicliOkhtnpMnXNFYFzsex5RMvtRV0ffNXP
	sqD/3vKlcNJY5OurfAyY4R3xrpllOXqxluWmW0v8PQnpK+8UyvOUJXA8
X-Gm-Gg: AZFdTZeTHg9PHaViErm+2hyOsG/thWO2A4d4WuNeFvOzUonGcK34gLANXeJ6OVMiakI
	tpEwXVsQEcpAGoxttblm4vZx9J2vd87xswxiHzDpxaSmrZ6jBCFa7FzQqkQh4Dz1L552b65BrGU
	J/vhDIiXaqwXplXY1CorlPMR3TO/A0q6xqtFwluGKTYc8Kk1U5nMCJZgCCSla9eyU/Yq8cJb3cL
	hJXbcDXtNfilEmX7dqBbXhN8PtotfdU53KUncb/d8EGRBU75XhK3XOmbgNTHoOR2E51asay/WHL
	7/zLiVTRLJ/9s8J98Zv4ZBZtHfC8+5v8xYQiNpnqOBLir6GOJrJUHKLNEuJO2RWyIARX3EB3d5D
	GGMy/i9djLP2Acv5Mk3hCjL2MrQabN2R5smgfFsoe0InM8i3Z3ebEDdpb9s9rIa7/3DdyXUCdSJ
	WEb2PeZdbkZdTJjvpe8iJhHbC8rXOcrUBI1L63Dv6CjOXGscJZFgzD7VeIuWOam6AhFUe1hl1wB
	5PE6sJKC6DZNuboL4HhfoN0ibVazZ0lXWWDzE9zIXD4jMj/WJejAcO0ZhxauEp/yKHBKfdMjrqK
	ZNR5jVmwf0RmubLuva8sHEtyp/yNKCi8RJSExq5WIP3kGB+5zebHBwv+ipFIiaafk+gNCb4C
X-Received: by 2002:a05:600c:4f45:b0:4bc:3209:9983 with SMTP id 5b1f17b1804b1-4bd9df46e2bmr23867065e9.3.1797501693673;
        Thu, 17 Dec 2026 02:01:33 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm194650395e9.0.2026.12.17.02.01.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:01:33 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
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
Subject: [PATCH v2 0/3] serial: 8250_dw: add the Allwinner D1 UART
Date: Thu, 17 Dec 2026 11:01:27 +0100
Message-ID: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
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

The UARTs of the Allwinner D1, D1s, T113 and R528 do not implement the
CPR register, so 8250_dw takes them for 16550A ports with a 16 byte
FIFO. Their real FIFO depth is 64 bytes on UART0 and 256 bytes on the
others.

Like on the A523, each UART reports its depth in the FIFO Clock Control
register. This series adds a D1 compatible and uses the A523 setup of
James' series [1] for it. The ports get their real FIFO depth and the
RX trigger thresholds that go with it. They stay in PIO, like on the
H616 and A523.

It applies on top of [1], which applies on tty-next with patches 1-5
of [2].

Patches 1 and 2 are for the tty tree, patch 3 for the sunxi tree.
Patch 3 needs the binding of patch 1, or dtbs_check warns.

[1] https://lore.kernel.org/r/20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com
[2] https://lore.kernel.org/r/20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com

Changes in v2:
- Read the FIFO depth from the FCC register, with the A523 setup of
  [1], instead of a fixed CPR value with a 64 byte FIFO for all UARTs
  [Chen-Yu Tsai, James Hilliard]
- Keep the ports in PIO: v1 turned on DMA, and the sun6i DMA driver
  does not report a paused RX transfer, so 8250 drops its data
  [Sashiko]

Angelo Compagnucci (3):
  dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1
  serial: 8250_dw: add the Allwinner D1 UART
  riscv: dts: allwinner: d1s-t113: Add UART compatible

 .../devicetree/bindings/serial/snps-dw-apb-uart.yaml |  1 +
 arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi    | 12 ++++++------
 drivers/tty/serial/8250/8250_dw.c                    |  1 +
 3 files changed, 8 insertions(+), 6 deletions(-)


base-commit: c9d71c8cb21b7b227b736b28cb318867e0474f79
prerequisite-patch-id: c1aa5ee913301e746afecb6ff3d083cd62f67351
prerequisite-patch-id: 99401a13f5c91a3e1a785eded1488c1d07248d3b
prerequisite-patch-id: 7b9f7e053253af698ded5f5a55435353ddfcb35d
prerequisite-patch-id: 70ea245e79607da155b6b6b7a61a56c3c3fbccee
prerequisite-patch-id: 636f59cd05673dee0810da9127177307b13fd48b
prerequisite-patch-id: 49d0798ea5d414c232b5e9d7dc437861d95d33e4
prerequisite-patch-id: b045b718508b28af65a4339576477ab4e5f494e6
prerequisite-patch-id: c3b9620f2b5058b29c89046443dc98c92bc9c60d
prerequisite-patch-id: 693455c616e4cb5955cb774302abfcd7d263b613
prerequisite-patch-id: efbfd5e01f6e18f4e5e5693e6857bbd239b56d79
prerequisite-patch-id: 5145c7bf195abe42d253921ccf99a2aee4f9faf6
prerequisite-patch-id: 4ca9b93d4030f1677683b281ca4272c2a4d9b4d1
prerequisite-patch-id: 604f65ba0efee20863d84e69485cae0d2c561c8f
prerequisite-patch-id: 463b5327388bc4304fea789b6d6dd2eeab841332
prerequisite-patch-id: 4496c7c796a3e559cae2c5d31554e4dc6b6f1fcf
prerequisite-patch-id: 79aae106d8b7512438d5916ee23982fbe79f2cac
prerequisite-patch-id: 5a2646c71b1d11f22a8f7759cc43a8cb75f8367c
prerequisite-patch-id: a69c14d72ec7a71e94f23f1910bbd0fcbfd9ac4e
-- 
2.53.0

