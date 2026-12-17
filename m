Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533927;
	b=o0ISMWAuA2lfDHT2J8nAhlI8SqrUVWtuEUqRYFZFfeHb/am0Il3SCFkzSUW95UsWKIM4
	 ZlUswbz57seWKP7mNNsoXmqbontdxrDQwSJQMDF0ZthEJfbhyTWKmCPCuwraovGOZ2L27
	 M0RNpjmAXDiP+ZyFpKWTVIGAfs1IWOU0V1usxhvgJZcQH3tMiPlnqXrvyVNPDAqBXJcQO
	 gwKrAdHdTsE+qOcd5c22xSRG2d9KHwtmShqbJ83HXNMUf00vXYicVoS6gBLvX6uFmJxkD
	 bRJNl+E0hTSIdUloQbqYQGmATIsbA67sNHwtliiT4h35Iobr3PK1UTDc65zZWE/VDNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=KeH1ECQR9PjyhDtL6tYDz7sszElBiM3anMzkrtu6g+s=;
	b=yU9V52WIWSGmN9TmhrIwJAY8iY8xm8ZpR2wUBql2xm4GG54J1at8E7vJ7Gur7+cPBF5r
	 yEpur6P2DohkTljqjpWM1ke+QHeNlr7ycMS2ycp1bFluB888S70mnK+BTdN4ByIyL71aR
	 3hgrUFnqD5x43RFS3eNjRY9d+6v0lDidxiHIDuSjzQpSsPt6qxvS939GC+gHu++1p9D2n
	 7EIrGeFXR84YYBj4IdMN1NBnvnAivDVKyei1PCaiZ5yBVleaGBw5QX7aWjZcvQWIjYLeV
	 41ekdCXeN92HLBS1xeAmK++PUqqWwhU6lYPM3yDRR30eQCRbkqKwklAi3P38j7A1Qrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iE6JaWTU;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA131606A6B4
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 18:58:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA131606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iE6JaWTU
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-8650c6922d4so426435a34.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:58:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533926; x=1798138726; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KeH1ECQR9PjyhDtL6tYDz7sszElBiM3anMzkrtu6g+s=;
        b=iE6JaWTUZwsPVYw3ABi1K4N59guFhPi+dmeubJEA8YQxO/o2YsdtWR88oBEw4fSSaq
         MzGtrNdReDPrrRNA7gQkCUfR5rovbCvXLX4JiNw7QOzTYTZXN8GRDHQjIdjrGv4VY5e7
         u/gxCnjDCsEQmNggHTkHT4qOFjygXgu1ixrQPd3x9XubksvfIK27vC08ubtf8MQzl2D/
         YfhXPDtDhND55Yja2GQmlyksicE/6+EQ7DpYNG0yp3oC5TsnIxdW2iaTlwCCBlI+XN9A
         yayrL62olYjdo6rZ//4z6lNTGrV4PaCb9XSNg2Ez6uxqRC8pAGZ7LBRNMuFXLrT5si+E
         e3OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533926; x=1798138726;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KeH1ECQR9PjyhDtL6tYDz7sszElBiM3anMzkrtu6g+s=;
        b=yvXA/WtGrDXz8TcUfwKJ0DpUg00bLLA3Y4GUFtXMhEnUXbli7adqTEEDAHqqntlKTv
         /+0rwMGhAAhHlU3q2alXn5RIxPmgIWiwym45pG3aojMsVvOhwj3jnSG1PkBhpJLSS1qC
         0kOBhNgk7SjNn6AJVeEohgioo1R/hbNlPLsFeXOnB/gv1+r5sEyTs+rfOlPr6kE56XUY
         ioigoYuwLZWK73eDdeMmbRNGQB8I3TirHPyP7qfouRNwlF9vPqVl8a0JG1GQC2Uxj9bk
         lUNk4tPNvhbHg80rUfXr+eGm807YJ4yNX7sKX27fN7S53k21IjrOkwayfopC9C9IkzbO
         0Cfg==
X-Forwarded-Encrypted: i=1; AL+hErFlQIu4DtyPxDOtOvFRWeAFk1Hcdq4IFRoLYDOUAHU6Gm723JQ3TefbJOjAV9rPCrklT/oRq25Djmln@vger.kernel.org
X-Gm-Message-State: AB4q+uEImzNinIx0Tcv1vhGWsccVJWTEJZnYB4h3pDBYNcqht8wXA5kN
	zVIWGuGsakr26D8vxxrq8C3JUW06vbpDYa4HKl8d97Q8tedEjzykkuaN
X-Gm-Gg: AZFdTZcaev6JTerSmN5sNC+65dmz7qbOcjxERWdNiuuJXMxRdSGo9UbI5CeCW/Kq6x3
	zS+k2zP6xpbvM9NlYqibQWlNUv0t3jD8cecMwkRG8NORftaCTIY6JZnOCZz3huLa0gM/QNMaYuC
	E9d50wtA/IXxVn+lr/C6RDsQ7KCPhkUPuoXxS+mGhe+bsdAhMmlhyhIw1YqtIuRlsfL2NMYRBvp
	cvyI7vJuMAmC+r0oBx69SrUcpmHEBLaY+KFx8NnJRNinE2GxXRwNgPz3uVB2FDMd/6lDlJPygpy
	OphEuAD2Ffjjes1xLG8tMnGt20PfXfRC53K+hYt1kKCcVhL/vtBAVnTdy1zNP3judAfaANkYvbU
	Kep+rOncBEXB7x5RZ7Zj1FglszctA80OgFDdtDpfxYcyUScTSGegFmC9V5Z6s7pMvqLLEoLK0/H
	7Qvzd+ZH3LX9tGzgA4zu+FQh2FTcqqDEgE6rckUthg19VgH+b7b04Sar0LVP0tT8ceWCWJbo8Jv
	JjUkO7pDE6GN4dLsWYbDa8XD5Uzd2lqTwcNvkKWdU5pc9d3uHKOEHsyomNq70R1ht7181A1Kc4z
	9xnf0bmzCy6d73qOUTUue5zmzwOK2GkLHmPCnEymShyJXtFwnkN0rs3ng42GshkdQiKo3/e3RtQ
	tanYRfJxS7ngnAVF97/UBpE4SvWoH/k6ETzbVWfpSh5vcq9bGX+bdVebEhZEEcTiKjVl8UUZXFn
	yZrIFiEN2M7Pwmb4X/DO1pBsn2tz7mZ8+roY40A0LmkUJXwPvoDlKRS3rL4jWNFK11KDA7ZGAdV
	Iw=
X-Received: by 2002:a05:6830:3488:b0:862:a48e:24d2 with SMTP id 46e09a7af769-866303f8ed5mr2153372a34.15.1797533925756;
        Thu, 17 Dec 2026 10:58:45 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:45 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:36 -0700
Subject: [PATCH v15 05/12] serial: 8250_dw: derive RX trigger thresholds
 from the FIFO depth
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-5-61903c94db4a@gmail.com>
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
In-Reply-To: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

DW_apb_uart uses receive thresholds of one byte, one quarter full,
one half full and two bytes below full. The generic 16550A table describes
these encodings only for a 16-byte FIFO. For example, the half-full setting
on a 64-byte DW FIFO is reported as eight bytes instead of 32, and a sysfs
request for 32 bytes selects the 62-byte encoding.

Build a per-port threshold table from the discovered FIFO depth in dwlib
and install receive-trigger callbacks for CPR-described FIFOs, including
LPSS ports. Keep the setup helper available to integrations which obtain
the depth without probing the optional DW registers. Validate that each
threshold is positive and representable before constructing the table.

Serial core can reconfigure the port while rx_trig_bytes remains
visible. Take the tty-port mutex in both callbacks to serialize with
serial8250_config_port(), which resets the cached FCR without holding
the UART lock. Reject accesses if the port type is unknown or the
port no longer has a usable FIFO.

Keep the UART lock around FCR accesses to serialize with termios.
On writes, acquire a runtime PM reference before taking the UART lock
and propagate resume errors without changing the shadow or hardware.
Update only the trigger field to preserve the FIFO contents.

Enable runtime PM before registering the platform port: registration
publishes rx_trig_bytes, and its first write must be able to acquire a
reference even before probe returns. Hold the UART active throughout
registration and disable runtime PM again if registration fails.

The FCR mapping is documented in the DW_apb_uart databook, section 6,
FIFO Control Register. The existing default FCR encoding is unchanged.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c    |  12 ++--
 drivers/tty/serial/8250/8250_dwlib.c | 109 +++++++++++++++++++++++++++++++++++
 drivers/tty/serial/8250/8250_dwlib.h |   2 +
 3 files changed, 118 insertions(+), 5 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index eba531b84802..4863aeb0298c 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -835,15 +835,17 @@ static int dw8250_probe(struct platform_device *pdev)
 	/* Use the BUSY-safe sequence for both integer and fractional divisors. */
 	p->set_divisor = dw8250_set_divisor;
 
-	data->data.uport = serial8250_register_8250_port(up);
-	if (IS_ERR(data->data.uport))
-		return PTR_ERR(data->data.uport);
-
 	platform_set_drvdata(pdev, data);
 
+	/* Keep the port active while registration publishes its attributes. */
+	guard(pm_runtime_noresume)(dev);
 	pm_runtime_enable(dev);
 
-	return 0;
+	data->data.uport = serial8250_register_8250_port(up);
+	if (IS_ERR(data->data.uport))
+		pm_runtime_disable(dev);
+
+	return PTR_ERR_OR_ZERO(data->data.uport);
 }
 
 static void dw8250_remove(struct platform_device *pdev)
diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/8250/8250_dwlib.c
index df95f4b70e79..2afe6c52ac19 100644
--- a/drivers/tty/serial/8250/8250_dwlib.c
+++ b/drivers/tty/serial/8250/8250_dwlib.c
@@ -1,18 +1,27 @@
 // SPDX-License-Identifier: GPL-2.0+
 /* Synopsys DesignWare 8250 library. */
 
+#include <linux/array_size.h>
 #include <linux/bitops.h>
 #include <linux/bitfield.h>
 #include <linux/delay.h>
 #include <linux/device.h>
 #include <linux/kernel.h>
+#include <linux/limits.h>
 #include <linux/math.h>
+#include <linux/mutex.h>
+#include <linux/pm_runtime.h>
 #include <linux/property.h>
 #include <linux/serial_8250.h>
 #include <linux/serial_core.h>
 
 #include "8250_dwlib.h"
 
+/* DesignWare FIFO-relative receive thresholds */
+#define DW_UART_RXTRIG_QUARTER_DIV	4
+#define DW_UART_RXTRIG_HALF_DIV		2
+#define DW_UART_RXTRIG_FULL_MARGIN	2
+
 /*
  * divisor = div(I) + div(F)
  * "I" means integer, "F" means fractional
@@ -227,11 +236,107 @@ static const struct serial_rs485 dw8250_rs485_supported = {
 		 SER_RS485_ADDR_DEST,
 };
 
+/* The trigger is the masked FCR receive trigger field, in register position */
+static unsigned int dw8250_rxtrig_bytes(struct uart_port *p, unsigned int trigger)
+{
+	switch (trigger) {
+	case UART_FCR_TRIGGER_1:
+		return 1;
+	case UART_FCR_TRIGGER_4:
+		return p->fifosize / DW_UART_RXTRIG_QUARTER_DIV;
+	case UART_FCR_TRIGGER_8:
+		return p->fifosize / DW_UART_RXTRIG_HALF_DIV;
+	default:
+		return p->fifosize - DW_UART_RXTRIG_FULL_MARGIN;
+	}
+}
+
+static int dw8250_check_rxtrig(struct uart_8250_port *up)
+{
+	lockdep_assert_held_once(&up->port.state->port.mutex);
+
+	if (up->port.type == PORT_UNKNOWN)
+		return -EOPNOTSUPP;
+	if (!(up->capabilities & UART_CAP_FIFO) || up->port.fifosize <= 1)
+		return -EINVAL;
+
+	return 0;
+}
+
+static int dw8250_get_rxtrig(struct uart_port *p)
+{
+	struct dw8250_port_data *pd = p->private_data;
+	struct uart_8250_port *up = up_to_u8250p(p);
+	int ret;
+
+	guard(mutex)(&p->state->port.mutex);
+
+	ret = dw8250_check_rxtrig(up);
+	if (ret)
+		return ret;
+
+	guard(uart_port_lock_irqsave)(p);
+
+	return pd->rxtrig_bytes[UART_FCR_R_TRIG_BITS(up->fcr)];
+}
+
+static int dw8250_set_rxtrig(struct uart_port *p, u16 bytes)
+{
+	struct dw8250_port_data *pd = p->private_data;
+	struct uart_8250_port *up = up_to_u8250p(p);
+	int fcr, ret;
+
+	fcr = serial8250_bytes_to_fcr(pd->rxtrig_bytes, bytes);
+	if (fcr < 0)
+		return fcr;
+
+	guard(mutex)(&p->state->port.mutex);
+
+	ret = dw8250_check_rxtrig(up);
+	if (ret)
+		return ret;
+
+	PM_RUNTIME_ACQUIRE_IF_ENABLED(p->dev, pm);
+	ret = PM_RUNTIME_ACQUIRE_ERR(&pm);
+	if (ret)
+		return ret;
+
+	guard(uart_port_lock_irqsave)(p);
+
+	FIELD_MODIFY(UART_FCR_TRIGGER_MASK, &up->fcr, UART_FCR_R_TRIG_BITS(fcr));
+	/* Changing the trigger alone preserves the FIFO contents */
+	serial_port_out(p, UART_FCR, up->fcr);
+
+	return 0;
+}
+
+int dw8250_setup_rxtrig(struct uart_port *p)
+{
+	struct dw8250_port_data *pd = p->private_data;
+
+	/* Each FIFO-relative threshold must be positive and fit in the table */
+	if (p->fifosize < DW_UART_RXTRIG_QUARTER_DIV ||
+	    p->fifosize - DW_UART_RXTRIG_FULL_MARGIN > U16_MAX)
+		return -EINVAL;
+
+	for (unsigned int i = 0; i < ARRAY_SIZE(pd->rxtrig_bytes); i++) {
+		unsigned int trigger = FIELD_PREP(UART_FCR_TRIGGER_MASK, i);
+
+		pd->rxtrig_bytes[i] = dw8250_rxtrig_bytes(p, trigger);
+	}
+	p->get_rxtrig = dw8250_get_rxtrig;
+	p->set_rxtrig = dw8250_set_rxtrig;
+
+	return 0;
+}
+EXPORT_SYMBOL_NS_GPL(dw8250_setup_rxtrig, "SERIAL_8250");
+
 int dw8250_setup_port(struct uart_port *p)
 {
 	struct dw8250_port_data *pd = p->private_data;
 	struct uart_8250_port *up = up_to_u8250p(p);
 	u32 reg, old_dlf;
+	int ret;
 
 	pd->hw_rs485_support = dw8250_detect_rs485_hw(p);
 	if (pd->hw_rs485_support) {
@@ -277,6 +382,10 @@ int dw8250_setup_port(struct uart_port *p)
 		p->flags |= UPF_FIXED_TYPE;
 		p->fifosize = DW_UART_CPR_FIFO_SIZE(reg);
 		up->capabilities = UART_CAP_FIFO | UART_CAP_NOTEMT;
+
+		ret = dw8250_setup_rxtrig(p);
+		if (ret)
+			return dev_err_probe(p->dev, ret, "invalid FIFO size %u\n", p->fifosize);
 	}
 
 	if (reg & DW_UART_CPR_AFCE_MODE)
diff --git a/drivers/tty/serial/8250/8250_dwlib.h b/drivers/tty/serial/8250/8250_dwlib.h
index 4d32651956ab..b896dd9bebb7 100644
--- a/drivers/tty/serial/8250/8250_dwlib.h
+++ b/drivers/tty/serial/8250/8250_dwlib.h
@@ -86,6 +86,7 @@ struct dw8250_port_data {
 	struct uart_8250_dma	dma;
 
 	/* Hardware configuration */
+	u16			rxtrig_bytes[UART_FCR_R_TRIG_MAX_STATE];
 	u32			cpr_value;
 	u8			dlf_size;
 
@@ -100,6 +101,7 @@ struct dw8250_port_data {
 unsigned int dw8250_get_divisor_dlf(struct uart_port *p, unsigned int baud, unsigned int *frac);
 void dw8250_set_divisor_dlf(struct uart_port *p, unsigned int quot_frac);
 void dw8250_do_set_termios(struct uart_port *p, struct ktermios *termios, const struct ktermios *old);
+int dw8250_setup_rxtrig(struct uart_port *p);
 int dw8250_setup_port(struct uart_port *p);
 
 static inline u32 dw8250_readl_ext(struct uart_port *p, int offset)

-- 
2.53.0

