Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012847;
	b=jM1lWrWqUdqzGoJLSgWhzfz/p4bkElBUYi59NMDPQuGI1kIWu2aYMxL6j4PjP4L0FaFv
	 wWDLc7fhb2I5NJ4EdZ1TR74JTs3O1KVYQ2xSDwJv230fezm3mI3smAkLcoEO80DT2lEUI
	 H5tOp2k9NdtHouysocA3L4N8OmhZtvRXj+mwVVkI10RiXubA8fy4c+6Z6SC3Ou3qzyq7Q
	 g2W0ZzEs90CI8CyDrYyYlaFfXb3J57/GDVEi7z9sqKcr458vErcDxnQc/+QdeRnCqWtqP
	 KVkAoTeFcVsd7wTsvgFF37SZlcflC9ANVWcXX8wur1m5eZadI+P3fa8EqK/DNRCU0Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kYtvA0zV0wGEvORxeCSWL9wcogp813RrwR6pTMMe0s4=;
	b=FXYTqesEpJSQJa6zC8nFA7+ly2KOySlmU893UInLQsqHfDKnVlGlDQivGLNDw9CtibfQ
	 lb0Y9X2J2ATefBQO39GdLDGcLDKRTJ6p4mQM3Za8RzJx3QoiNi9fsUkfSH/yEtDoYn+K+
	 /Lu4Ny+0z7XC8N9uIbeBIbYLDg9JmzgBl0lubSp/907JD7Xhh+kOA2NzxznxETO15XXus
	 kh/gq/iRZ0v22rf6G3Ne9xWw5xFBsqiMwWZqIlVNlDyEvSS41oNxw0Nw+dEONYR8ms+ir
	 AgKnRDNrUVyrD00f8WOlTv46mliiGCCJsrxrLXDnlBvzAiDfm66fMmERQEShQizg3fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SSoOIRFl;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E9960A260A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 18:14:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00E9960A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SSoOIRFl
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-862a5b64755so717685a34.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:14:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012846; x=1797617646; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kYtvA0zV0wGEvORxeCSWL9wcogp813RrwR6pTMMe0s4=;
        b=SSoOIRFlnWHn51hH2DTGyHICfUpucsIKONuJDulrqEm4GbzF8kNdJDuR+Ia1NdRlnh
         NVLbJm0aqvw/Jc2SVE+dMnMrqLZ/gneOmk4c13sQvUu9VbzKp5I6CqhR1dAhcOI7klAq
         pEz6X7qobUxO6v66uZZpPjJSK5DtskC692bBMSO24vBK00ynZgwNjUDHlVsgLtdSKuPd
         WxNJ+yzuEu/21Zya6qcr9EhsOTWA/3CMK6jm0WUFVUv2iG9y2QrXFAikWEV3rqT24lk6
         FgmMLNSatpjgwNuNkrmQcdUxdeh3PJCzO/3BelpLl7yOjLOnik2/ifdc8+EnJyzHsXrQ
         LcYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012846; x=1797617646;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kYtvA0zV0wGEvORxeCSWL9wcogp813RrwR6pTMMe0s4=;
        b=StOjNHLfhGyu2Z1DdQkbU3TmOhWmlOGT2lpTOwsA5403hCdxc5WPMMU/gcQaHC3RTA
         X3H8qBg15AujKrpO8+GV08I6gbxtEa0KFMmcjpItum61jLnzibcWAvG1J86fP0lSXaJG
         RqJldoSBdVfEQbfVqJbwR1gBcl2J27juyoOF9F+ml1N5GYgmIoaFu6r+4L8moKK74jkw
         FLqfU4vuJ3xM2lpNh+MV0jYELmnI6zcYHoDCwJl50z75D7B8Yh9SWH8mtlMACc3GqGKU
         DbLC5V1fnzCbFqbSUs8TXgtsH3Y0GkbxsqCh2UwqIU80HZZCroWnNgkDGPZDML56ST0h
         oqRA==
X-Forwarded-Encrypted: i=1; AL+hErG0VgW7KjmFxK+vznCdbMUwLOs+Kw5UEwWSRNAqIRxdfc6NnbZZENpo049xPPZynp5dOgDAoVtkiYW1@vger.kernel.org
X-Gm-Message-State: APuU4Z9sWfm9zFeAgINo6R7ngfSUg4nKxCZtpoYbXjQ2q3Kay4n/myWE
	M2nCZdcTBs8OilJpkm2x/mpttz+yvojFdmPBo35wq9VSKDXMvId8MOvT
X-Gm-Gg: AZFdTZdB5b+HoBFQBRAzUUNbZWMa4q9YoLxccmadcc76bscNG4bh9pjB3lojLviLkMb
	BLQ3TEH/sea4vzIxcaxUiJzvumNtN5ueLLrjIn6iJBeRIs7lKoyBSe4ilPls2zg6Q+L/U6Fu7wz
	2lU4lEwyXwgpBZHP/w+CMwzps7g4r5MvCaii2BbDo6sqDeYVIY4wf931gh8u7yYrLuc5Y+Cg3Ql
	I1DZIJja8kDnkFWyPZcZXsVDc/7mgw4mOAPTB7Le2uGeb61C2Wf38zWqziZ006Pj7zEPzBq8DVd
	cVXh+czRV5sVELJ23xGW55r7vrkQW1F3vT3fyPtJBfB+CheR4jton3cB+t9/pfjCAUTRujHO44i
	f5xqaFRh7CaoA4Z5zy7utqvQn6qdQQh87eY408HArahjtVyidNS2Dfs1XmnymBWC6nlbO8kCUbU
	LT8qUvUXE+DWfyhNB9qll+eZAUqZRt5hlDGLGfsLfvCOYWyNH/v5tU3B3egxptxaC0mhZspDfWh
	+bSZO8E2v25wO4qhR3tmErphqNYprdVX77h3WVEI/FlS2a/7c1Lo0L2spm/i4j0e2lR871G6QLU
	jQB09/jVEUTHRF2UjGgaC7P8phTg4jSSptdnH6s9j1nQh9c286SjBTLs2021nNl3CSO7o8S+5A7
	UZ/NBEmL6/bJOsFPyFpoAyCV0jyaoVfSsjKlFxHhiWG/c9GAFEZTD016q2vg00BI2FrnsPpmB0J
	Srfx2qUmmAffTHTW0BrvfKZl3GE0ufBy0VC4ULTu59lJKn96LnSVfr6GnXp5uV2tAyC1SMAKz2C
	Ak=
X-Received: by 2002:a05:6830:25c1:b0:829:79df:f84a with SMTP id 46e09a7af769-8645beda456mr4369831a34.10.1797012845705;
        Fri, 11 Dec 2026 10:14:05 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:05 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:57 -0700
Subject: [PATCH v12 06/11] serial: 8250_dw: derive RX trigger thresholds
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-6-baf5da5c300f@gmail.com>
References: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
In-Reply-To: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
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

Check the current port type under the tty-port mutex: reconfiguration can
release the port while rx_trig_bytes is still present. Reject writes to
a PORT_UNKNOWN port before acquiring runtime PM or changing the FCR.
Serialize the register update with termios and propagate resume errors
without changing the shadow or hardware. Update only the trigger field
so changing the threshold preserves the FIFO contents.

Enable runtime PM before registering the platform port: registration
publishes rx_trig_bytes, and its first write must be able to acquire a
reference even before probe returns. Hold the UART active throughout
registration and disable runtime PM again if registration fails.

The FCR mapping is documented in the DW_apb_uart databook, section 6,
FIFO Control Register. The existing default FCR encoding is unchanged.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c    | 12 +++--
 drivers/tty/serial/8250/8250_dwlib.c | 90 ++++++++++++++++++++++++++++++++++++
 drivers/tty/serial/8250/8250_dwlib.h |  2 +
 3 files changed, 99 insertions(+), 5 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index a20adb38e046..8ff10063c7ca 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -801,15 +801,17 @@ static int dw8250_probe(struct platform_device *pdev)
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
index 4a06dec6e263..c7dee5e86213 100644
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
@@ -208,11 +217,88 @@ static const struct serial_rs485 dw8250_rs485_supported = {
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
+static int dw8250_get_rxtrig(struct uart_port *p)
+{
+	struct dw8250_port_data *pd = p->private_data;
+	struct uart_8250_port *up = up_to_u8250p(p);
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
+	if (p->type == PORT_UNKNOWN)
+		return -EOPNOTSUPP;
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
+		return dev_err_probe(p->dev, -EINVAL,
+				     "invalid FIFO size %u\n", p->fifosize);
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
@@ -258,6 +344,10 @@ int dw8250_setup_port(struct uart_port *p)
 		p->flags |= UPF_FIXED_TYPE;
 		p->fifosize = DW_UART_CPR_FIFO_SIZE(reg);
 		up->capabilities = UART_CAP_FIFO | UART_CAP_NOTEMT;
+
+		ret = dw8250_setup_rxtrig(p);
+		if (ret)
+			return ret;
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

