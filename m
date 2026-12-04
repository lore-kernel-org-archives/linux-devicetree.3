Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380151;
	b=We3kzuxVtfTYZQuFI6hJu2xVSOpULX66izJNnHAl3JG+YyHfXxs95mR3vr5oJHG8RblM
	 znuc3Urj9QZSuhGbhyOcm/INUW//ElJ2kkv3bEk8kbpmTFzLqsVL+I5aPsQo/vDZuS0kO
	 TEgj/LwXaUn+aUTh49IR+2S5/SpgnMEhCa6g9i2KLjpRQsHs5U/WQxBJeEnr+KdbQakb8
	 yaO2/AEaF7PODqu9oQtVBsPuWvdoLm7i4Aet0XXL/I1ICiE6T0livqhJiBP3AwVh+wVye
	 bsG4JZbkCKQKH+lFeg0CnbVYmTHFAQrtbrkjhoANHGAxA344nP2PROkVhd6p66UZA4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=VgeV+mzKD5tq4uIdS69YHzHL/GzDJl0ly47I/OGq690=;
	b=DJEV1FRWC8zydBom1i7esJ/xUWSnkpPZveVTJMpbrVaRb2sBH74ekqSyXyeK2s/KCo/N
	 FK0CN/7TkjO4SniDtT0Jj1XWixJZNLpqebtxX8oBQ3flWhQtpwi5sqNyjGhI7XWS68K4d
	 xHgJARWRrpb5uwVd7HaufzNT8O4dq1x2ZFpyV7dRzxY6EflQurMxKUXYqQtXge+nuL178
	 y/ft255cyrqL+e1WTp09XNuIURGeyZvRElb5MUQRa8SyC3j8091mHqXLVG5YxzXTVv3XY
	 9DSJgQJnkDZSdS6Nj4nXJeeDIBaa6B0J6KJJ79m2UNPKBKBQoCkd0fJJRLYChlIz03A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kUDOdgMz;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2149606A698
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 10:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2149606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kUDOdgMz
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-862b090e41eso394987a34.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 02:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380150; x=1796984950; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VgeV+mzKD5tq4uIdS69YHzHL/GzDJl0ly47I/OGq690=;
        b=kUDOdgMzoiudXVIu4bdvd8eELGlwTLN2xhhoswgOAQN7q/Ahum44ScSGdvyWi0l8ZZ
         yr2s5ASu5T8qHBs+fP/lPwvNEvxEK70xTlzUXZ3qp9my7ZMQUX7xmUoVQB9QEuXLrWyS
         C+IoggHLkzhs671UHzjSVppeCktj4Zuu5hV6Y2y7tGWaexS1LZtcQIFexrInEHV0Ya/a
         xmCVOTuZv70+jPGhSUZsZpSGdlBBEqfzh+1h9gr/cdp0e8KtTkwWse8WEgbz5w0uVknO
         5HI6F0GOGM5A4CyZdMg31l7n7UU0h56DWk/UCSRa+q2Xfvbt8r3Jp5r9iVGtqs4ya0dv
         vRXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380150; x=1796984950;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VgeV+mzKD5tq4uIdS69YHzHL/GzDJl0ly47I/OGq690=;
        b=IM0fo5Z37D22sUrS7dITWOWZp6ebS48U01tSzNmKqBiY3SY2rvKP050Z2dE0mZrGn5
         uoSkEuAKwsulzP7NEDVsVCI//I64oLn7fFVveJnChjaX6zDyCOPen8wbLCsPvjwdqPn4
         KRB0mx64ZTvkVo+zyQhBETZy0lY/fYn7PFEpSOBodbuS5fZS0zVr4dGJcBVqIxUfsfnb
         nzw31cnDkjUrPP8lI7fP3I2EOYE941NWioJHQUJfQz8s4G8R2dkiUoI4lqcYKx10916f
         qacr39nr1eTNj936vBb/3ENNL/ifdaF4eRFdn6qXHC8yzdQkSHWIN6xUa9jANiQedrdz
         +dkA==
X-Forwarded-Encrypted: i=1; AL+hErGeBJjpRtF9yzab1UrQ+stgb/30Flw0TYmh+MdnGKJEEVvv4ZFBoci3CuPve9YoviZfCO2ll6CW2icw@vger.kernel.org
X-Gm-Message-State: APuU4Z+j8h2VKIwIOOwPuwpOWn1P7/6nRWabhp62Pxc2ZwiGGa9Tgrz3
	BKcDbCdFwmJHk3O5IUtH5XOnYBkM7wqNK8RGLDdXpeGerhhcQtq25P2n
X-Gm-Gg: AZFdTZfKQHJLexgTtTyWWsv3Bhqyq5NK9d+QfLhVYyrj4lAEr+mH+c2TDcOYotkO0iv
	DRHX3C2my0VG5x+LAS+UagOuQ7qxIqA+E9CYTohbCM9yWtN+I6a3avB+46JaWZMlrhaNb0FoTXp
	OJHH5I6lnDRzydA59mUBDAwsiFXIr8vYmhdPvx2y94UaV8tTqS6WmxvWndBQZyynvxVUMTkevoZ
	9f6/N8uqxLSzXa1oiejJQFPdlPioIvHQECeuk9wYHKCSFSxQSplZgcs2TboNs4wPj31oFVFLKnu
	0VEhmSXxgRTeh+TbY4oBaRMh3qTOkuMezEX7Qz8qaDPSnxnnG8QedM1eIcURQUMvqnHA9wSNIgl
	XH0UC1DNmzogCDW6mkCCd6JLpcqXzfJGeVtOXNbZGcg2Xf2jza+/wyL/PBjaDT8muHZUymQbnC5
	w0lhxC56CYh7gLdIy00aSmpNkhdPKZLBlRQVP2PiTNjyEmZ9X0bpJyXygwaC6Z4oE+g8VoeE/Jz
	tA7lkErpOZhhH3xFv714Tt5i+75BiMrSDyVBlLDq3GWknDUQvXkhwKQadXkc9YlFjF6+c7wxXEG
	+sI/cWXEYbDwluzrM6umubbctA6YLSfQjd5XGCnN42TSijNRjAdVAdgBhdulXL29QOkM6beoGaF
	N9YnjO5aO1+OLF+v751uEMUV7zaAKSe8y0kocb9eImLTHW/leaS41BPj+qgAfdI9hml6NBX4qYc
	o1xhvJn/9llYTyeDya+VvrxN8j6HSqxjo9/ChMckK72ZsosKaxnKHrQA==
X-Received: by 2002:a05:6830:4407:b0:862:a0ce:f558 with SMTP id 46e09a7af769-863f89ca776mr1436879a34.22.1796380149671;
        Fri, 04 Dec 2026 02:29:09 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:09 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:48 -0700
Subject: [PATCH v10 03/11] serial: 8250: widen RX trigger byte counts to 16
 bits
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
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-3-1a9fb4f79635@gmail.com>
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

DesignWare UARTs can have 2048-byte FIFOs, with receive thresholds as
large as 2046 bytes. The byte-sized threshold tables, setter argument and
sysfs parser cannot represent these values.

Use u16 for the threshold tables and byte counts throughout the 8250
conversion and sysfs paths, including the uart_port callback interface.
Keep the FCR encoding byte-sized and preserve the existing threshold
selection. The Moxa setter continues to validate against its 128-byte
FIFO before writing the byte-sized trigger register.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h        |  2 +-
 drivers/tty/serial/8250/8250_mxpcie.c |  2 +-
 drivers/tty/serial/8250/8250_port.c   | 12 ++++++------
 include/linux/serial_core.h           |  2 +-
 4 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 21ed9c41b751..939b7d4209f1 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -69,7 +69,7 @@ struct serial8250_config {
 	unsigned short	fifo_size;
 	unsigned short	tx_loadsz;
 	unsigned char	fcr;
-	unsigned char	rxtrig_bytes[UART_FCR_R_TRIG_MAX_STATE];
+	u16		rxtrig_bytes[UART_FCR_R_TRIG_MAX_STATE];
 	unsigned int	flags;
 };
 
diff --git a/drivers/tty/serial/8250/8250_mxpcie.c b/drivers/tty/serial/8250/8250_mxpcie.c
index 0a3fb63991c1..eff164339611 100644
--- a/drivers/tty/serial/8250/8250_mxpcie.c
+++ b/drivers/tty/serial/8250/8250_mxpcie.c
@@ -257,7 +257,7 @@ static int mxpcie8250_get_rxtrig(struct uart_port *port)
 	return serial_port_in(port, MOXA_PUART_RTL);
 }
 
-static int mxpcie8250_set_rxtrig(struct uart_port *port, unsigned char bytes)
+static int mxpcie8250_set_rxtrig(struct uart_port *port, u16 bytes)
 {
 	struct mxpcie8250 *priv = dev_get_drvdata(port->dev);
 
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 36b2b0a2c05c..452851815ffc 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3008,14 +3008,14 @@ static int serial8250_request_port(struct uart_port *port)
 static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
-	unsigned char bytes;
+	u16 bytes;
 
 	bytes = conf_type->rxtrig_bytes[UART_FCR_R_TRIG_BITS(up->fcr)];
 
 	return bytes ? bytes : -EOPNOTSUPP;
 }
 
-static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, unsigned char bytes)
+static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 	int i;
@@ -3073,7 +3073,7 @@ static ssize_t rx_trig_bytes_show(struct device *dev,
 	return sysfs_emit(buf, "%d\n", rxtrig_bytes);
 }
 
-static int do_set_rxtrig(struct tty_port *port, unsigned char bytes)
+static int do_set_rxtrig(struct tty_port *port, u16 bytes)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);
 	struct uart_port *uport = state->uart_port;
@@ -3094,7 +3094,7 @@ static int do_set_rxtrig(struct tty_port *port, unsigned char bytes)
 	return 0;
 }
 
-static int do_serial8250_set_rxtrig(struct tty_port *port, unsigned char bytes)
+static int do_serial8250_set_rxtrig(struct tty_port *port, u16 bytes)
 {
 	int ret;
 
@@ -3111,13 +3111,13 @@ static ssize_t rx_trig_bytes_store(struct device *dev,
 	struct tty_port *port = dev_get_drvdata(dev);
 	struct uart_state *state = container_of(port, struct uart_state, port);
 	struct uart_port *uport = state->uart_port;
-	unsigned char bytes;
+	u16 bytes;
 	int ret;
 
 	if (!count)
 		return -EINVAL;
 
-	ret = kstrtou8(buf, 10, &bytes);
+	ret = kstrtou16(buf, 10, &bytes);
 	if (ret < 0)
 		return ret;
 
diff --git a/include/linux/serial_core.h b/include/linux/serial_core.h
index 4eeb8253752a..97301ef66af0 100644
--- a/include/linux/serial_core.h
+++ b/include/linux/serial_core.h
@@ -461,7 +461,7 @@ struct uart_port {
 					       unsigned int quot,
 					       unsigned int quot_frac);
 	int			(*get_rxtrig)(struct uart_port *port);
-	int			(*set_rxtrig)(struct uart_port *port, unsigned char bytes);
+	int			(*set_rxtrig)(struct uart_port *port, u16 bytes);
 	int			(*startup)(struct uart_port *port);
 	void			(*shutdown)(struct uart_port *port);
 	void			(*throttle)(struct uart_port *port);

-- 
2.53.0

