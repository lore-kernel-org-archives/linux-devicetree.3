Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501700;
	b=1VsAs0cBXBfU090vVcF0PCTi/ABQ6oaUq83Q3m1Uzdfi9z/5KRReWNspb9132dtjU8E2
	 O4UYKDItQ+Sr01ZfvdXfbNjx2p28ICuQ3wbLWA/79Ba4qahXcJ1lo6Hdg7aOB6XBB9swJ
	 +rnsDrWQw7tvCU72Mdk13LoCVyEj4vagVZ2huabwDovUzbVcbO0zsrmP51pGICkS+VDYf
	 p0/lkf2l/10BAqomfA/rAePMX9tPOtYsWfNNhQLZWVU0qDO49iaNhayMP6MJXeLY2ieJu
	 3DG08j6JiZ5RvRViYTrMKPEPQJ1U9hMr3fEs6UtZBNMrY9662h8aims2gmXgk/TC20Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fo4Z5tM/VeDG0+Y32Z0KZDwyZ4M1Gl9aTxQ4CHk886Q=;
	b=NgaWECs9Ue+9kG7iNbMVHtm3dwkKYC/XKRc97rmga6vyRnJ0e7+L2wAPmgBkOFKrSFNi
	 6XsoKXMa7qspjUPJxgLn1NY+5lgyLBF0B3OJwPxQmbn7Vv7r93a9IzT5ydTdPI4ZKzfrV
	 iu8fdZ2aggLqz+QLCLGDWqezzPAm9AFIatXuTc1aZ+HQKJWG+KYfAib2S0OmkeJtq/8cG
	 Ibb4yacaCJ50fQjnIGb15d57aptUzNT7Ekhld4tjM3BOlm+sfTr0faa0lu7o2y18UzdAy
	 jA8LIGQ8PDtmtVJDwdypJf8ObyiR1/hkG0mhYG3iI/yZkU6XP+fSvRHevjyDVa+4NMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nOVN/FcW";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E7D6606A696
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:01:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E7D6606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nOVN/FcW
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so3400045e9.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:01:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501698; x=1798106498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fo4Z5tM/VeDG0+Y32Z0KZDwyZ4M1Gl9aTxQ4CHk886Q=;
        b=nOVN/FcWsp+A10cLnc5/uRdHAsyxyG9Uj3rm6wwOP5QOip/xKVztfJ7AKNesy/2hPF
         IXxwgbQKV/gqSI2uRL2thuaNC05u7k94UPAuv5rwDXws4bW8NV3YLYukH/jhp/rdnYnt
         kOc41qM9R/EhzC/o6SnkzgGOQCkBMEHEtQPL/jt3KlBGQ3mM78e5/jNQqrnM4JnqIXYA
         uUgg2t3Q3ZmjedcO3FF0UAo06kTaX30EjSA7lVElqCSHRiVEdG3rRSwiKjSOGi1BUUeF
         J9oQ/RrmgN60/LhKKWdptvuEFJvro9YfmRDayudQg2j3Z10S3XjiR0K/zp5gGGaoVzcd
         12VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501698; x=1798106498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fo4Z5tM/VeDG0+Y32Z0KZDwyZ4M1Gl9aTxQ4CHk886Q=;
        b=tuadJW+T6v9TNg4wJS6rzaLXoj1ZkfljJrGR0s7bgXB9cGqOuxrKKXg+1gGc7Tm+Qz
         263j3lA0rZ6z364LhCDxfy4KtHDNeya/9dhZN7bDqzg0eABQxgDxYdQmoIdCMosCUeVo
         lKk0RO7TzK0gbmVicD2wafuWeY0knx1C/oSSIJwCJEOY6amHy9Qlie1C17ZsV6E12PFi
         L8komIDAmfOSLi/Ir1qBDhQokbD82XkA2lSFApi9S6xVPbSwlAQs0SMGsFBMXB0+Lar8
         LoWqKC3pSGRC85E9Esj2aGd0MobOPSL22vJL2zxoRYRcpSfgaVnTq8jfNaDQ1Im+9332
         whzQ==
X-Forwarded-Encrypted: i=1; AL+hErFlFANC9CYFHFs7lSMziFgWkYue9q4ondiKKqmM3m2Xz865rHJvY8EuGIXxByZlwTo8B4iRyZ9bUH8a@vger.kernel.org
X-Gm-Message-State: AB4q+uFXJY6Qbb8/WpRqJ2HAhnjf94jraA+8++MBKv5q0WDjasQHf9A4
	SSo75HOnGC4WCoffGvYOIrm+DEZo4rbTT6pFLycdKP9h1EHyPorMOqIY
X-Gm-Gg: AZFdTZfaQpfFEXtqQM43T+59ISalQad+WrpQQPMbEuwMk9aFOjnjVuIkcpw87nYIIXm
	c/9goVxHXv4b9K6fh2NDYUjeQfBUHfzhgjlPR9pdW4Qkt4Fx4TJwedBff7+fQcZEhJUWbk7OVSd
	zPACOyg6nyZvqfa0THh76laoDj51llh8v2kNHI4mLX/Nv3jk9NRz/xLjo8yQmwdy7unbmJ0XYXd
	UHP3bDfToJQxvr5ts2iyRQa/scqs4yBFxqazHX25wZ/Tlk0gRgMwnZiUkdpD1zfGOjmvkW7xYC6
	go88hU+Bd5XuzKaSrsKRfDle7HLkH4Tf3Ykx3T6IImfNFUxAA17lcOPwjS/sA+G93i6pQ9DZ3hX
	m/yQx/uiKDxeIKifFtsnAUUuxWQIq04TLmfXvGqjWtkS/aJF5dVmN/6PKp07H8ltGmpIEcQHZBX
	Iku+6KVt4z+xp+4MKbNYuykVTzzUZP5YFyBx82JHK5p3wqORnFW3W7oyi6xMh5Xc7ehnhjswqXu
	IOYiM4GWS6LqSO//kMspDTvrl1Z9idlcziVzh+oDlOkrIoYJhlTcvOq7sV9ZwaxClgTmLvfWAI8
	M1TtBfGShZ1xJ0G4xfGGnW35TC3sN872OHWB/cExsDkP5NHIJyM/ojK8+Syd2O76Lf9Ktex/
X-Received: by 2002:a05:600c:4e13:b0:4bd:a1a5:d500 with SMTP id 5b1f17b1804b1-4bda1a5d669mr6088465e9.21.1797501697625;
        Thu, 17 Dec 2026 02:01:37 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm194650395e9.0.2026.12.17.02.01.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:01:37 -0800 (PST)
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
Subject: [PATCH v2 2/3] serial: 8250_dw: add the Allwinner D1 UART
Date: Thu, 17 Dec 2026 11:01:29 +0100
Message-ID: <20261217100130.2445917-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
References: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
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
CPR register: it reads 0. The port type is then not fixed, so
autoconfig() runs and detects a 16550A with a 16 byte FIFO.

Like on the A523, each UART reports its FIFO depth in bits 31:8 of the
FIFO Clock Control register at 0xf0. On a T113-S3 it reads 64 on UART0
and 256 on UART1 to UART5. This matches the T113-S3 manual, and the
TX FIFO level reached when filling the FIFO in loopback mode.

Use the A523 setup for the D1 compatible. The ports get their real
FIFO depth and the RX trigger thresholds that go with it. Like on the
H616 and A523, they stay in PIO: v1 turned on DMA, which hits open
issues in the sun6i DMA driver.

Tested on a T113-S3 board only.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 1c953b7520aa0..61661dc3f4e86 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -1102,6 +1102,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun20i-d1-uart", .data = &dw8250_a523_data },
 	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
 	{ .compatible = "allwinner,sun55i-a523-uart", .data = &dw8250_a523_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },
-- 
2.53.0

