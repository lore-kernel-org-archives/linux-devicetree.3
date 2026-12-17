Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496833;
	b=GdbdSGoN9DS7W5ISUKmPw07K/xhIA9CyGlnW1Bm9mcw9G01p1lhr/RTxHuz7sVOtufTF
	 3hWmMeXFCkOCE+iQRJUb9hsHSi2eOF6aJYVNIQAkRw0I7CXiv41w8AOnVa9518D4iYT+4
	 i0AUDGTMmJHLrZCjnKLvIEd9wbzsmpx+vnAsO9TmG5wzhqi+AmyQOkBmsDNDHECO4HwgP
	 wcJky2yPTmBdP608wd7JLbLhfXOgf2ohQqhSeoDZbo7UojB4jFeaJDVE4eU2ugx5sqXWn
	 5a1qjFkH4S3vOs2n2s9AeNPC5s6112JU4S9OOpwzQWmULkevegEQp9OWTdv0GSHMTGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lx1v1hl0kDdo6i8Zgxh58x1t/OGa9GH7avaueM6anjM=;
	b=rCH5JmBo1m4uvcIjPSpOLiTkurJsgG/P1LVsUwUVo77iwpAwHc/kz7b0QFApeMFC/IKt
	 KxfzinKSMJ66VS4mjTv52K/OIcw8/4DkzjWCSydAVvfG9h9YcoLfjsXVKfrus+mUv9a+r
	 S4phC2iZDm1IJgwILwlVLzfn2nf4yvEZyTHYr9A0wzfSlQCBz6rj0lu2DLOwkDUnUZu4C
	 N8U7bGkiM98BLq4TxAj1CJpSQZfKmvbDKt9nuKkCTLznF29Als5BXEzmkHsLl1jZptS+4
	 JA3l3GdnCYNqq/LOlMQKWVAsxxK36Fn8j46TRzw3PqVYMDfUjqxgKxhAJHlo9bvG1dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ol/t2YWN";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD61606A6B5
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:40:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DD61606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ol/t2YWN
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so2969335e9.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:40:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496830; x=1798101630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lx1v1hl0kDdo6i8Zgxh58x1t/OGa9GH7avaueM6anjM=;
        b=ol/t2YWNtcZoqoWssRKriuczvKcnzuUVcPjXal/rRsdxm1IxxVdpZbmf7kzrf/LyV4
         rGRF33NRVPfYezdSXdaV1snerkvtus9MGEP/KX7bbHWaUpFAHozjzJn3poBmiMy8oGUr
         gcEtTYKHetSTBA0LXDlyqsE2uR7MfH8a4xuXUtEwls9W9sM9MFJahwMsaovJoqs2r/fZ
         p1yNV3LEetm7D+bx7zq5COhNuazzVMTmF1wJwp+k+kA6CUFouGnVf8XeO0JVCD7wWPAK
         wWLyxWYlvyKRXZVg5o64Pczxg/W6dp830WMOVv5EpW7I9K/qx8sbEDuVi5ZoT3wK/tWl
         tSjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496830; x=1798101630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lx1v1hl0kDdo6i8Zgxh58x1t/OGa9GH7avaueM6anjM=;
        b=lByhpF90ufaS8NDxgkuxUjRDIoNLQLp+EYamIAtnkVHujcOwv8HswPs8sMfxKKiTf0
         YK5Q42Fe7oBtXUA6lVWlyO5X68aA0w5+Px4r/mnld+z76TZ4YWNOz8DXzz+z3evFrXTL
         fvuwbc7ka/CBYU5bwHXtytcd3/5kFk6spo7p4g+C0PIGfJGYWsaDsMCVkUx9tAvndUZZ
         EtFByeAtP6c9UNRCUK0il2Vyg2SCbO+YRkCX8N+z2yHx9yBE43SPFEaCLfqsthJBRewo
         T71CAUu7QXTp9DRXffZrbKC7qWbJSPpv7ShPOcJrg+Gt+pZ61OOV3CA589Bgui8giSSD
         5ddQ==
X-Forwarded-Encrypted: i=1; AL+hErEXg+9PLbS+eaCwM2bcznI8QkH2LaSLP9WW5AJCZxePZjAA4lGA4hBjr6spA/r8yoyuoCh9ZLUhgj/R@vger.kernel.org
X-Gm-Message-State: AB4q+uErk6CJzO85z/KjnBlzqOkJ679axRHHI8ui2vG+kYGxQ7qSCae+
	/FdzP5EiIPte2pfrDdOa1VmNiAWvLAmpJl84E3T2Nz2mKrtcYfaJW3j1
X-Gm-Gg: AZFdTZdjU+xlhxTL1FS/gUkgI17RSB5fdbiWMaEzgWAtjjYaZGKFi+8vt0LVBouCu2X
	22QZ9jHXK0fK51qysUx6ResP7Ml48/yepyaUkVUId0Vsj4Pahri5s5UDG04XZKw5Pdsnr9nzjsg
	61I8nNVcPVPjzsABUiFBVblUQqPfRRvF2SV5Kd+CeYKWh61iK81forPKVezs3CeBFjMm/3pguXa
	Q/3NIZfkAjT/azWnf06H+AikUrD+LQCLQwXLaStim3+gtNOqZiNP3VuXvFJooOf0rlMSCJ+OPG6
	zeQuJsjv40p/z5qoVvf3m6IK6JReNPTB2q/nYhDzRvsYB042fwXdnSEf0z7JzwNGkKoZFLoU73Y
	cj9LqsJQjemukh7bhlwvNFNpE8W0Ifjywe7Dl/y+EqM/1RovRuKEWxSqkd416QCspNiC6ChF01O
	i9EcaU6WHs8KqnQcONCuSA9q1qO8z1uSdpPEtuSrmz1oe3NHexZjyWLN6xQfxaw7Yw84H6SYNZx
	CKvF7ZCiIdp+qsivQi5UEDVE1b3QZcEemWbZOarKAeq7MdMZpHKgnOT+S/AKdTUKPQr4T7JHEn+
	uU4Zl2Ywno5haDjW1EtH32WYWWgDtUCeu4fBuCKl88l2Mpp1maHbGBatYCYgyb1CQ6tyb2xK7w=
	=
X-Received: by 2002:a05:600c:4f0f:b0:4bd:92fa:2589 with SMTP id 5b1f17b1804b1-4bd9df4daa8mr20584175e9.3.1797496830221;
        Thu, 17 Dec 2026 00:40:30 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm189737125e9.0.2026.12.17.00.40.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:40:29 -0800 (PST)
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
Subject: [PATCH 2/3] serial: 8250_dw: add Allwinner D1 CPR value
Date: Thu, 17 Dec 2026 09:40:22 +0100
Message-ID: <20261217084023.1714215-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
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

Give a fixed CPR value for these UARTs. From the T113-S3 manual and
from register reads on a T113-S3:

- UART0 has a 64 byte FIFO, UART1 to UART5 have 256 bytes. One value
  covers all of them, so use 64.
- The AFCE and SIRE bits of MCR and the PTIME bit of IER are writable.
- USR, TFL and RFL are there.
- There are no shadow registers.

The FIFO sizes were read from TFL, with the TX FIFO filled in loopback
mode at a low baud rate, on all UARTs but UART3.

Only UART1, UART2 and UART3 have RTS/CTS pins and auto flow control.
The other UARTs have no flow control pins, so the AFCE bit is unused
there.

The port is now a 16550A with a 64 byte FIFO, auto flow control and
IrDA SIR, and autoconfig() no longer runs for it at boot. So the port
also keeps UART_CAP_NOTEMT, which autoconfig() used to clear: RS485
with a GPIO DE line now drops DE at the end of a frame. The generic
fix for that is in [1].

With the FIFO size known at probe, the driver also sets up DMA for
these UARTs, as their nodes have the dmas property. The burst is 16.
The console still doesn't use DMA.

Measured and tested on a T113-S3 board only.

Link: https://lore.kernel.org/r/20261216200927.3603489-1-angelo.compagnucci@gmail.com [1]
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 38130521534fb..5795ff0cfaf9b 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -894,6 +894,22 @@ static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.quirks = DW_UART_QUIRK_OCTEON,
 };
 
+/*
+ * CPR is not implemented. UART0 has a 64 byte FIFO, the other UARTs
+ * 256 bytes: use 64 for all of them.
+ */
+static const struct dw8250_platform_data dw8250_allwinner_d1_data = {
+	.usr_reg = DW_UART_USR,
+	.cpr_value = FIELD_PREP_CONST(DW_UART_CPR_ABP_DATA_WIDTH, 2) |
+		     DW_UART_CPR_AFCE_MODE |
+		     DW_UART_CPR_THRE_MODE |
+		     DW_UART_CPR_SIR_MODE |
+		     DW_UART_CPR_ADDITIONAL_FEATURES |
+		     DW_UART_CPR_FIFO_STAT |
+		     DW_UART_CPR_FIFO_MODE_FROM_SIZE(64),
+	.quirks = DW_UART_QUIRK_CPR_VALUE,
+};
+
 static const struct dw8250_platform_data dw8250_armada_38x_data = {
 	.usr_reg = DW_UART_USR,
 	.quirks = DW_UART_QUIRK_ARMADA_38X,
@@ -951,6 +967,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun20i-d1-uart", .data = &dw8250_allwinner_d1_data },
 	{ .compatible = "ambarella,cv75-uart", .data = &dw8250_ambarella_cv75_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
-- 
2.53.0

