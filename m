Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001975;
	b=b/+ryno/K0Gq43ZfvgRZoXt3nQ/hm9mz0NXVzjoee1agUD3RJw4xMNRurU8UIjURP1sw
	 dadYaXlKQz478CaLGJexJESWS69eqmy+Y+/IxI35w77y/sERgZhtV6Y5QK5iBoYzZdbp0
	 O3E2ovKtftG5YCvTk/CKKj53s+JV1cpdtjEzPFOAn8n+kBXrOq6TYaOKWggbrRrVMhi7r
	 0zHLCsFaqwjhz5Ji3ECU46+rS7LgzaRI6WMSMLsbLcCuUX+ApJSN/TC9sDe72OscuG0UW
	 GDKYDhNEtvedBFDFUKPstmue1oPGcCwCNbsuWaEM/Tw/0qO5L5z8c1Z7OWw8vGQsEjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZSjXZcDnEFN3K1fFNx+nn4GUHDWnnbZ7dn9QfDpKbjM=;
	b=hrFgkX1flC4x6cvni432cR67gPwDM0fcbL8+sVikdsXXDOZcjKY5P4tIg7+tCRKjqC6k
	 /Hxr18agr0SIranLoc/YFbSV3noWEvxUsR1z+0G35UjhBLKiAuH1pHeBpcjHpN5PT851F
	 DXSW+ZBIC2YWBzM9hNueCkVsqL9Uk7rcpAI7PkZVkhyyWV8wfcruNmeIirU/RB1OpfRQN
	 1NR0bwIwZzQ6zn7BCbPlPWnw//jw+oYl8PM+TDbDVaRNn0aS0d0o6P4SwmDA/iXK6XKmM
	 3zFOtIBmbHFe6r5B8A4S5MYawdliBvuEWf6MKmIGPFzVwOGtWGFg1MT8hNcxfB+NCgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YABdevbg;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEBE5606A338
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:12:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEBE5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YABdevbg
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so5863195e9.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 07:12:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797001973; x=1797606773; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZSjXZcDnEFN3K1fFNx+nn4GUHDWnnbZ7dn9QfDpKbjM=;
        b=YABdevbgMOMUe1u4Nb+39fo6oYPqlGo+AoQ75FxU7BQbNj6I+cUF7Xx+YdCFnET+U6
         E4t4Kd1LdQNgOwxbg6ZHy6Ypab/FKCiMb7D7EGe9jZusBiEvoIJJmdR81bJ1UmkBtAuM
         /W5OUu+j6YywgQE8Qo7yFU+ZjSp8/s/iAkDjnZXB6fOMp1IUhI8yTUrEdkj1Tx/ERaNJ
         N1/pw9HpSGC3R5pB9LJ//uOEHbKoed8IdYUymupyfClNkvh+ouXvxQunVB/TEusJr3SW
         TlKDksge6umWVwVUb8qP/Dz5BZFufdvhSYPrPlkVjYkD6Ho4KmLjW/ny0uve4lZxdTrT
         +RTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001973; x=1797606773;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZSjXZcDnEFN3K1fFNx+nn4GUHDWnnbZ7dn9QfDpKbjM=;
        b=y1NIGhWmEq52LU3cDslOVTiGVT8+deEjbazPj9WIXurYN8G22TjeSEPVmB/VNN3BPz
         3lhvk/wEk+4QxagpjMh6dQ1jS2Ad+052LptkK4/7HKP1lULJl6Uz4qmt3l+UVnua2uMp
         7fO0y6lPqC1H0D2X6xpuHLziN+leY2yjbNlLpt2vWjW8XcvZZr6VzjHTpcHAtbql9HeR
         mm5Ljy7L6jbGt4RowPl5gLMFxCLuC+z59PwIk5zehWqsWHoeY5DdioBGX7VCtDagkhmL
         A5k2uepPFNcl2Q7yrVthYngfWSl8YPricC1Q4Cx4I2TrBoA4156BfR8YDTTAIAU6PCvZ
         Qrtg==
X-Forwarded-Encrypted: i=1; AL+hErFMUqvO8emvZr60WIc8B0RzQ81aFjbZRwjK4D9cESIy2uVE0M/xRoUis9rjARsxrqvTlHw3azhujAJ4@vger.kernel.org
X-Gm-Message-State: APuU4Z8bS5ZA8s9SYRCaLk9X9lbpF26S4B/5Fwsz5hRy7t0ku95H9UzK
	p/zqehAbMNY8vGqSPEm5L3cX+uuG8fe2NEGbyWo4iqReHq6OBiflERai
X-Gm-Gg: AZFdTZc3g6QgJjsBqMtSdMyBdz+ub0ByRc5D3hL/Mvnd41huMDZahmVXKmfvreoZvjI
	kEZAzEYJ1YB19hOTGmzqWcAlX32/oAtk05Q0MyL3krMl7KDWpfc29kiD6PxoPM1xRho+MpmMmfU
	9KxEC/BCG1twqiZrUrNaq+wtMfb/ORBI6sYQc22I4fDrKIw1t87ctTYvsQwnD9X47M8nfSceYuR
	NBH74taKybO9Rth2uq2R6j9FatEmVs6fX9UunxQzHROe/PLWfC73w/UgQChx2+fz+0BCLcn3Iwx
	x+MiTiIAKmdcs7qLnV8w3quCunXC/ECMQ/dYSvrcPbjU/W2Xc7KzUJ1K+IQnmbVzt+LhgR8vSo9
	3dZfDJ9wQ33IGKGKbCPVpRLHKxorx/Qjfyeb+G9YgiwIJaPcmMpPuUf70QA3Fp8WOfGCD0iURWh
	EduONXHqRv9NmtAbIpyJY2MPPaeYvJV9Q+6TyAyisu4GmxbcA2rmanym1nNBflHs/0qgSdVLSvN
	qu+A5u63P9tQUidhQjAy8WOcArOPTmnstltQ4jzHHsNqy1q8yE68yG9tDBju/NY8+tvxYdflqz+
	vO5bKtDShmL3lyyawHcFjk2t2+zIOHGzr18BF/KZ1RoOD4aL3hc=
X-Received: by 2002:a05:600c:3ba3:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bc27a20152mr66544875e9.19.1797001973370;
        Fri, 11 Dec 2026 07:12:53 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b1c383sm43403975e9.3.2026.12.11.07.12.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:12:52 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Daniel Palmer <daniel@0x0f.com>,
	Romain Perier <romain.perier@gmail.com>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 2/2] serial: 8250_dw: Add MStar MSC313 quirk
Date: Fri, 11 Dec 2026 16:12:47 +0100
Message-ID: <20261211151247.1591079-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211151247.1591079-1-angelo.compagnucci@gmail.com>
References: <20261211151247.1591079-1-angelo.compagnucci@gmail.com>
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

From: Daniel Palmer <daniel@0x0f.com>

The MStar MSC313 and the later MStar and SigmaStar SoCs use a version
of the DesignWare APB UART with these differences:

- The USR register is at index 7, not 0x1f.
- The CPR, UCV and DLF registers do not exist, but the CPR offset does
  not read 0. Skip the port setup that probes them, and set the port
  type and the 32 byte FIFO directly.
- Gating the baud clock while the port is in use hangs the bus. Do not
  change the clock rate in set_termios(), like for the StarFive JH7100,
  because it gates the clock to do that.

Add a platform data entry for the "mstar,msc313-uart" compatible.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Co-developed-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---

Notes:
    Changes in v2:
    - Rebase on the platform data rework, as asked [Andy Shevchenko]: a
      dw8250_platform_data entry with usr_reg and a quirk bit, instead of
      of_device_is_compatible() in dw8250_quirks().
    - Set the port type and the 32 byte FIFO directly.
    - Do not change the baud clock rate in set_termios().
    - Rewrite the commit message.
    
    Supersedes v1: https://lore.kernel.org/r/20220324124402.3631379-1-daniel@0x0f.com/

 drivers/tty/serial/8250/8250_dw.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index a5e893e459593..5f90a3b4edf6e 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -34,6 +34,8 @@
 
 #define OCTEON_UART_USR	0x27 /* UART Status Register */
 
+#define MSC313_UART_USR	0x07 /* UART Status Register */
+
 #define RZN1_UART_TDMACR 0x10c /* DMA Control Register Transmit Mode */
 #define RZN1_UART_RDMACR 0x110 /* DMA Control Register Receive Mode */
 
@@ -53,6 +55,7 @@
 #define DW_UART_QUIRK_CPR_VALUE		BIT(5)
 #define DW_UART_QUIRK_IER_KICK		BIT(6)
 #define DW_UART_QUIRK_SKIP_EMPTY_FIFO_READ	BIT(7)
+#define DW_UART_QUIRK_MSTAR_MSC313	BIT(8)
 
 /*
  * Number of consecutive IIR_NO_INT interrupts required to trigger interrupt
@@ -601,6 +604,13 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 
 	if (quirks & DW_UART_QUIRK_ARMADA_38X)
 		p->serial_out = dw8250_serial_out38x;
+	if (quirks & DW_UART_QUIRK_MSTAR_MSC313) {
+		/* No CPR, UCV and DLF registers to probe */
+		p->type = PORT_16550A;
+		p->flags |= UPF_FIXED_TYPE;
+		p->fifosize = 32;
+		data->skip_autocfg = true;
+	}
 	if (quirks & DW_UART_QUIRK_SKIP_SET_RATE)
 		p->set_termios = dw8250_do_set_termios;
 	if (quirks & DW_UART_QUIRK_IS_DMA_FC) {
@@ -864,6 +874,12 @@ static const struct dw8250_platform_data dw8250_armada_38x_data = {
 	.quirks = DW_UART_QUIRK_ARMADA_38X,
 };
 
+/* Gating the baud clock while the port is in use hangs the bus */
+static const struct dw8250_platform_data dw8250_mstar_msc313_data = {
+	.usr_reg = MSC313_UART_USR,
+	.quirks = DW_UART_QUIRK_MSTAR_MSC313 | DW_UART_QUIRK_SKIP_SET_RATE,
+};
+
 static const struct dw8250_platform_data dw8250_renesas_rzn1_data = {
 	.usr_reg = DW_UART_USR,
 	.cpr_value = FIELD_PREP_CONST(DW_UART_CPR_ABP_DATA_WIDTH, 2) |
@@ -906,6 +922,7 @@ static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
+	{ .compatible = "mstar,msc313-uart", .data = &dw8250_mstar_msc313_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },
 	{ .compatible = "sophgo,sg2044-uart", .data = &dw8250_skip_set_rate_data },
 	{ .compatible = "starfive,jh7100-uart", .data = &dw8250_skip_set_rate_data },
-- 
2.53.0

