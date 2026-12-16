Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391757;
	b=Lh3YcarexN4EauO3rZJYwFTjfZt0wnd3YXhD0apnU8GJkisvzPpIKP5XTWGZpQNobvSW
	 8B0NFiRlYQPk59eEmFqlNX7BariqxGLr11lY4ZMtLI85DKGhpd2afXJkrC1Iex60WC00N
	 3grP0Z4BkZXYaatY4o5c7AQzmMZszY6MHM9D2Y7QE2IWXiUnL/0Hb8HAr6rvHCvZGriTl
	 n/g2QmLKb5anNaIsYBskPv+zXE3uuiHjlDxNN+ZtsTnJmHiTXRNgGE7fZQPx9fDrONy4d
	 t/Q3ZQaY1u7BWELV/w6c0sSvFD2RRCIfhID9LWNI9HceZtYJm5SgREL4nPJE4rhyvPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kaHv3reyfiD2RK05QJ1A91TRmLX1M73YQ9XGHHaAN/E=;
	b=TYQQ5tIlTkJx4uoGb1vVRVZvjBppSa5nzu2l1amVfG2NKSBx0A0yFQ1F1YQi6RpYB3NX
	 OPBFLmknHnEwx+Z4U6oUdjQsAOB9SJQ+GluQ1xJuEz99UdDWuhB8FxhC1n9lJBe/ILee4
	 7Oe8oMs6/nFsaXscYxAvO+iC3QkkwaNMrWXk50VlZ2ErxReRzy72blLqt2xeon4W5owYj
	 WEHge5RHh7b85qNlt5HTll0jccjoiYhamM88TZeG1gDTEkrLhfysw8JOPHArJpFVoYgGE
	 T1I2PKxmUFqcK0146A1Ber4YfYdziJ/0h+0HrgKCoYswY9PPUkT0xfpT7DQeTLKbdYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TgnZ9o0F;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52468606A6B7
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52468606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TgnZ9o0F
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-8479f46ecd8so662170a34.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 19:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391756; x=1797996556; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kaHv3reyfiD2RK05QJ1A91TRmLX1M73YQ9XGHHaAN/E=;
        b=TgnZ9o0FUfiU+ch7JEGNFkYU7CXqlt51OeUGMt0MGNVqihe2UD9RWoSjQqoWrB+NeI
         OzwxVM5lIM+ExeK7VZIo+56VAStZGzLAfZUDaTSlg+cTYInlBHkAph7DT37ERJ3PqxeV
         Li/YLuhMnq2MlqhslyzIarbOkhK67rjVjlEON4D11Q/zJpqb79UieZktCMAshcRaJurq
         4gCJpWJZuA0+8KHnyrTwj+51SmrIw+wa2FTXqrkOHp0J8ZJxNfEtqwAbOgvJNDjBmc5N
         nueSqzMdhbyXB8l002fblUdTZac7VhXMV8+ejeOvmC+9YcYVcHtPq48yUhwtdtfltdat
         XsVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391756; x=1797996556;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kaHv3reyfiD2RK05QJ1A91TRmLX1M73YQ9XGHHaAN/E=;
        b=V1WIIBU/yPGHlYNGA6wTNy4s7RYOQa5G6bQ5xs8yjEQr+RtA+m3KPkU+Ian1kaRbrX
         mh60rCNB3T6js30jE++WHCiLH3WY7hPFaLQFDEwDet3R0a6wcZrjYQU2NgpdzpetnC9e
         HAlQnPvzQ1fMMsjJUEvTO+1EhTg+qulTC3AtR0VdKRgiK2kLK6YYCw+/o+uqdoyPTYzc
         xeaUjFZ/CK+QwSpvYoZt5FAZlf6OKICclkWN0IoA0pUnmY5XjnX4xV/f8ZVdN3+oinRT
         m9kzoEURlnAFpaRKJftzejtandAm9LyDZ4XrbLWoUYq7DfrBcaXnzIpUO9iSa8SEoWYQ
         KyXQ==
X-Forwarded-Encrypted: i=1; AL+hErHjZiUKAvV81GQnw4KkE6/6/IzQ1hoHaYuN5vZ/zptAl0cLwTua2+shx0UNuXrz1979eyeveXd3oOCH@vger.kernel.org
X-Gm-Message-State: AB4q+uHNQYcR35whulofdErITR1OUl13Qdw9qJ0OB7nFdz97ncj7N4rA
	sCONQ6QrSZZA57EmFuYOAFmVSLc7vLiQ2YiK4WW/9OY1obFqJ/CuSNNy
X-Gm-Gg: AZFdTZf+5+Qw2XRLfcwOaqo1rIsmQATd01+zrgbOzmbspn3QiWhQxvpjM9lhvhWRM7e
	hMEVs+aRLZM+tkRtyazvMsspNcIzINirO3pIKnv0GUASc+7fVUIZ0WcVbxbfQYMoiFhx8DxLy/l
	XqcQGArubryg9OBhkKEKV/AfvBlayXw6sIn4sCa70LDZ/ND786HkKMzI/aXspSGqQblSed1cR4Q
	oOfPYWr+5IvW61CAkaLPClaVKzn2kuy1DxPZtZRc+RiOGJTbbAEL8/yCkEC0h1SQrKbpBuHX8CG
	PbofjlA46gKGnWF93ELmBRXyZ9au9oDAmmFbUeXmveLpxhybPMMGf+mrS5HO2eJp5U3PzgcvuE8
	yeyFVeYi4/eeozi1ShPUZxYIYeaQtTL3HkSD+uLcqaOFua9MVOfrvl1VxM/tZ855pzwmvgP63ZZ
	virNVSlg8AW6MGIJeoDNEEyVb+hF53K19y1UCeLrUUYt9uRFffmiQMPzkLao9BACaApx01IdRes
	1Lc+Q+A45fh9OZCqlDjnC4y9Q9KL6V5XxXlWXTbaA7OhwQ+GeGbEJ4UPZuJ5kkBo7Xc9RKxfFVD
	rWA/oMRQoqU3TdD30mNhY5QoMYdg9atj+9tftbx+O9ZM5dpkiuubeXF+xlmX6lvTnbl2reJ6cg4
	ZRRRRL7DL/CackxbgBshm9c3O15d3JKvwLLhFKSV9DESny2RQINbCqlREHA4Zo/8cTpdDpQsWmv
	+YS45dQzrMypz7g0QlOGl+eEZGeApJmGa5V3Pi9e4PGVxb52GlF8xNQESoVDMYPHo2bAF6Uzn3o
	f8=
X-Received: by 2002:a05:6830:916:b0:864:4466:cceb with SMTP id 46e09a7af769-8661cc674a0mr623702a34.20.1797391756217;
        Tue, 15 Dec 2026 19:29:16 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:15 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:05 -0700
Subject: [PATCH v14 08/13] serial: 8250_dw: derive RX trigger thresholds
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-8-5236b215cfdb@gmail.com>
References: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
In-Reply-To: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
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
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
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
index 581643698c89..d0106893f177 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -869,15 +869,17 @@ static int dw8250_probe(struct platform_device *pdev)
 	/* Use the platform BUSY handling even when dwlib detected DLF. */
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
index 31d0c58e1d80..12f7f0f1dbde 100644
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
@@ -220,11 +229,107 @@ static const struct serial_rs485 dw8250_rs485_supported = {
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
@@ -270,6 +375,10 @@ int dw8250_setup_port(struct uart_port *p)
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
index 7a823362e884..a2ac7400a909 100644
--- a/drivers/tty/serial/8250/8250_dwlib.h
+++ b/drivers/tty/serial/8250/8250_dwlib.h
@@ -86,6 +86,7 @@ struct dw8250_port_data {
 	struct uart_8250_dma	dma;
 
 	/* Hardware configuration */
+	u16			rxtrig_bytes[UART_FCR_R_TRIG_MAX_STATE];
 	u32			cpr_value;
 	u8			dlf_size;
 
@@ -99,6 +100,7 @@ struct dw8250_port_data {
 
 void dw8250_set_divisor_dlf(struct uart_port *p, unsigned int quot_frac);
 void dw8250_do_set_termios(struct uart_port *p, struct ktermios *termios, const struct ktermios *old);
+int dw8250_setup_rxtrig(struct uart_port *p);
 int dw8250_setup_port(struct uart_port *p);
 
 static inline u32 dw8250_readl_ext(struct uart_port *p, int offset)

-- 
2.53.0

