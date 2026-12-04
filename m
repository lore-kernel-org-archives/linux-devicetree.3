Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380155;
	b=XDAcrnMBuu51CTnThHI7tnxPOzvgdrH+oTgAqbGBzuRDYaEkoogVknBMRQVljBH/9eb/
	 5jZJkb0qpfXJmJdS8GmPSoCVpIc70cUTIRT8Tw1E+INGTy+Ho0xaSjsXmVjKw6FPn8go/
	 xeNRSTs8pBp4WzXqz3Yc/1aVPi8d76TJOSpJjK3nwxEtZ6xbWsoxY271iuoQXl9AwqBpd
	 DZQtmgN1u2FGFxtlLSgriBE2KVVQI1C7HozJFHNgmd9OURtXPxrA1c11+M4gZb3IQyDxn
	 nDhBRmfQhL5P4e15v9RxWSzVpUBfEr+cM3to7sSUZAo9bBwLsMJL5/IJ28HMlUz5h3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=3G3CWQIL0JbSsmfNksLi3Fp/1YxbYzf4T7l8kEzH84Y=;
	b=lLFFF4TeHQiYcdSA/8cQ/3zc5jgFoWr26aywzNBPLB0Ai+sZJYYNS8DEJTPCtN8gyJK8
	 7OlCCrFV+9RNxmqz45UwOBgRWKvPZkZJPhw9r4NotR1vJKOqwrSVDlg/Wm7zDNuMPZpQe
	 UavYtvAVTyrPQQuiGmGx7PCgbnUB8HdKl6zGcAt+8vi75GCM+qoBYMWgaz5jrmCXEFnTO
	 YOcHPm+odkMwJuZekRbCqnTaMag/GdRg1Gq/C2W7FX3O0FbMBuzJ7v73+hyEZOWFMatH6
	 e9zbHHZGkFyxUxN/8ITtiCZeZe/k13U7uPjQqZeloaDZmi2LRjzOLsnNKJOD7J0cOcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0kOSGNj;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E631606A6A7
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 10:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E631606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0kOSGNj
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-702fd86d674so561898eaf.2
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 02:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380154; x=1796984954; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3G3CWQIL0JbSsmfNksLi3Fp/1YxbYzf4T7l8kEzH84Y=;
        b=e0kOSGNjLLK64iCX5u18bruvUBk1zVPYIk1bDCH2StLvJqPeOgfJS8dYn+MuRkDL+P
         NNDaBZis7no9Z4+PdmZnTXZ1QLDZkSFEoI94BeK1yGI9OC7BiHE3ZjVz7Wys3AwFWTzD
         gQWKyBqMcuUjY5OGTqMjnP+Ppy/z/OUS7Kvys18EQxR6tq/NhHUbrg7qItUOxKQ4qSNe
         TLz0CCKz8leZrkQzNh2QptGriusje7OK0ohqI6W+k41ybwD1wVrXzPIEx7CNUObHZZnJ
         vaqFL61wDbOAQXw4XjHYDWwHSxc1aRx5VpiJI0kuCsV6Dl+GXo0uz6L2pE1gQraqxug2
         Z72Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380154; x=1796984954;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3G3CWQIL0JbSsmfNksLi3Fp/1YxbYzf4T7l8kEzH84Y=;
        b=mJqfYSWe2qd//BNetC9nOU7AvJRc0idzYWrGCiD+r5a147zMO9Ce9tMt3ptzgmZM35
         eClu07ZCVFOo5/799pHEL9CUWS4cTC0tg8+hZ5HFitxL2pN/H+0EFUk9L/Hh1dargD62
         FSEj1Y8lKspTXqbRU1XoH3Ce3Aly+uwcaCc2s36C/ofcpahJNpunrtwTgGeW8I23qiCy
         TJ7zuDj4HGRksXpXcJkZ32mAzWv6C50kV76PtngdwSGJv3wGgNa/JaZLUp9+Pc+GHpyW
         g1bQsZKevewfKmar59ABvX3lkEiRSrMJqwcbVPZVfpoRQXMdoPQK9hx0VQo+mKkPYOe+
         zq9w==
X-Forwarded-Encrypted: i=1; AL+hErESyl7fWTRFznGW004TIqrtk0wgGSkOJhYJ8qTGmRLA8pgfjsTy4B0teZ87PgRiJW76GbUDjkQyLRPI@vger.kernel.org
X-Gm-Message-State: APuU4Z8TebZuA5rzTq11puwXII0yJ7vAuf18k5d9bXHjLoyARWi9YDM3
	cf7tM56O5qePtX4NYFG8sAfYpdUKMhkG9HqUeKf2Djt30ZfY49IEYN+k
X-Gm-Gg: AZFdTZejrG1+u24GWly8zRmQID8/7S2pNWVcfxJ6YkG0hi74boLYGvmoVAJwqaQaEzW
	BvlJn6PbLdXaQGGsiHVNv9xGHGEyVuhLui3UCOodOpshyTz50y92xgbJLCn24YGqEPhxo+x2vrW
	NEbefQA7dP/m9miZF6dtX6LgnGaCQcfJaLQ9d+jqkTlc81XP6AMeTPTF2tvmtPjTF/hpVAZzAZO
	JFFW1K9HHEpVqY9VhE3njC9IvjtCjNs1QRUQbLCj5Bak43j+izVRJmX9tYYZRAaPKfXn32zLpL6
	/Q5COn0kT6KFeDlWCig+30+NSlGlnblENqWcEHgje2IVIOtwruGcefDm9a/X4QOKVbLVhq1Uj+3
	C+YC3tJI0eoOSpw+pBx2U/yisSZYUowgvHbtus2m+P47ebiA+3Vz4q7k9AJkaxazQ7Qj+NvUadG
	LMyRx7JUKQ93vreYEqGJFWXmHZTQS31jNFP8bUrtPYAHXSOllF0cd/4B4wQFFk8ENBkYuEpilCu
	RdKgvPI1tbaF72UZJUH4pT47z43f5RUIz5yG5IzacAFXspY7VZGOffZF3gdikSB6elRUBirMVkO
	8dzjUHsmnBNuphIMYd8XguBVNUVGHjK2WNHcokoVWPyeK6LnK/Gszfsyb2qz0+NdfLmkKCSu1Yg
	DfU7Gl65jfZ9eUo6oacou1hUC1jtcOLT4FEtaWqc95PPCpUl2FBdAacUWhkJTMIYJC64O+8PyqH
	5+ZsiuArS23xUTYL7TiCNFt/ZPeCsHcBFOoaornrygT/RkiNMp/+i14NuWcCLphgtuJyIB+L/C1
	8Y=
X-Received: by 2002:a05:6820:c5d0:10b0:71b:911f:ae01 with SMTP id 006d021491bc7-71bf20a2c0cmr941847eaf.55.1796380154222;
        Fri, 04 Dec 2026 02:29:14 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:13 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:51 -0700
Subject: [PATCH v10 06/11] serial: 8250_dw: derive RX trigger thresholds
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
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-6-1a9fb4f79635@gmail.com>
References: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
In-Reply-To: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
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

Serialize FCR updates with termios and the port lock, acquire a runtime PM
reference before accessing the device, and propagate resume errors without
changing the shadow or hardware. Update only the trigger field so changing
the threshold preserves the FIFO contents.

The FCR mapping is documented in the DW_apb_uart databook, section 6,
FIFO Control Register. The existing default FCR encoding is unchanged.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dwlib.c | 87 ++++++++++++++++++++++++++++++++++++
 drivers/tty/serial/8250/8250_dwlib.h |  2 +
 2 files changed, 89 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/8250/8250_dwlib.c
index 4a06dec6e263..6cfb7674ac11 100644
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
@@ -208,11 +217,85 @@ static const struct serial_rs485 dw8250_rs485_supported = {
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
@@ -258,6 +341,10 @@ int dw8250_setup_port(struct uart_port *p)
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

