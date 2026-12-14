Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237750;
	b=yTIWmIYVVbqbwadZx0lzOddmaS9geanes3rVzPLOIOloN+pvD6bcIoES5T2u6MuLaVD+
	 rbRhVXUeKIeYZI/WXFFPCSUovraM2ANnNWeheX2GkJTxiyey0mBdTg/nHEK8AsKnZj2Rs
	 GeHClyDc7os4sN/pawXOLUshtSWhGdBQfbsp7CvQ+MbsHQN2z7DpqFx5W4tXqUIi8XCKU
	 s3wiP14qtn61qhocIbXT62ETBQV7oqplN9/JK9Gr6pafG+4nxG//EuWsWTadF3Y0B69ai
	 FUoH834p7ysY1gmaWwz+dcqiSASFYM+jP3pHzsgJNg2A43e6DyGu4V24QN20hn3v3gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=imDDNXzHm9hAOAdAbxL55w8qwssCeb4aXQz3Mds8Ieg=;
	b=DqZx+6zncbcRMZ48Qel2nai1Rmjh+PLDOyC5yLUzlc+Atk45E9iReXVKUZ7l+eH+Ti8g
	 ypLkxLgvKBE3Wj068MXW8Bd84+GvF4+5dbPcY3VEG2rJYHKnxnLPYBu1+XCcSHINRyLJQ
	 doxMlH5DR9tE703pxpyIkmvNnar2GcDdtT0LDG/P5HtjJSMB1GWg7q2pCZ0aSeE+fDZUu
	 ieXzpCmlCCZS4WJaw3qMcOku0EyCOq8PJSmISWWjj/eCQsSG5DBZBGgMkar8sDeGdxyPH
	 tXhRDUFEJnIFe5UVD76gVdgElNpc5Is8FtqN/S2xGF3b5BC4hPDWCllKFjhjb1I7rQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v2QumhGK;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69486606A6A8
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 08:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69486606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v2QumhGK
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-8629ef48703so1630960a34.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 00:42:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237748; x=1797842548; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=imDDNXzHm9hAOAdAbxL55w8qwssCeb4aXQz3Mds8Ieg=;
        b=v2QumhGKTLxqeFWtgqntRX9mvobs0nmG8wfDnjPcre6FM3+Rq8JL328POnOMF7PTJ2
         84tDFduyt+StjILKEGkmkk+4rffjsmJY12Nv9mOXnFLZJ184EpazNy9P8E2bm9Lns23d
         F0+4IKH8y34G7+pE9vuvzb8Jybuysdj7iq4KyjZGhqZwdX8uqtcDQ8iqdfpkPOisw1J3
         MYF2teaZI5AZce0IoqHKbP7vqVPj3OIxWTFR18P1MFTFkW0wMMUkU76IZBbj+xZyTHJT
         Gm7rzoJNz/gVBKGJLyUF0mGJJ7j2P+kiAniblZaVhdb7SEbfnO1pC0FQPA3CJfju0sOo
         3a9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237748; x=1797842548;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=imDDNXzHm9hAOAdAbxL55w8qwssCeb4aXQz3Mds8Ieg=;
        b=fmpA6FPTuJpuoeBfMROX4hcJzUPNhBwKniiJxOkQrGICup0pKa6rxEsl/sEVXObN9/
         9CWyi0MlPyy8uvYARDvMavkNja95NgHjjxbqQUS2hNjBpIp4IAvSB+1iDOeLDzwfn8iu
         7WuTLOmQYU35zjGfarWst2ulWeC+KlJSOS3fDVWcbe2OinRR10UnKDgMws15aeLk7FUP
         1d+p0pj+H/0pyD9ACZjNeL/jSATbcM9aeFR58Aw2SeD9/29pxWKUVgOEpsUmIBj7k/5j
         c1bdImvDG7VGHZ6M5P/SfvwVMLmYDj+4JJVFqtoGAk3FR0fhn3L0WzQVLbVj0BRRmN/d
         zkHA==
X-Forwarded-Encrypted: i=1; AL+hErGFFUy6XVZF3ASpSmlKtQ4hotHum65hX9p/pdz4uRihdaskuTl11qVhZgOlxB/CSc61z1j4YuuUMgHu@vger.kernel.org
X-Gm-Message-State: APuU4Z8//VzG8WWqQtTGozvEYx8baMjr44ODUkXtlIylWu8JjStG9cp5
	Iy+/o4eJZ5Ey6ZaS5vZGV18VHXmE+rMZxnUru54b0OPzioPE7HeVmUsp
X-Gm-Gg: AZFdTZdRef+NCMY6BTj0LRW7sSdKY7V8zOKSyySom63/popoROtbnhLOraplsS6M4aU
	L/VvLVpXt7bO5hs4lsc+GCiExJZpBvsOLdbehDGfhBMP2EhpxNQKpySQHnlWoqWdNrItuuG06lA
	SMx7YjKAXPgF3Ap0vq03Ux6Jwna3JWf5AwGNBPz7C7bBAr7HNAT1G9rgaOykZ1kh6vhYCnu4PoP
	1yPFq2Ymcgq/9qAYX1g+JDrMlz9Xlje2/ttmMdaGVuxam93VcZikag1fHBaSw1aey9+79SPE4fD
	MxG0RiXk6wmu5fU0HJdTbgKNaMGz4Xyn/UgMD6heEw5Fxb16q7HDuRkQigbJ28qjAqBSdp6XJLg
	KLigvklmVc2/wqJATCV2DzA3hV5ydq8d//q/kGu8JTnD/j1A5sJ5zINzn9opnfSpgZ3Wq4lhv+y
	Lc3E03kOJtoGbB1WEZRjGLzLPGRzv3uO4gIFhLQh6oEuRlTJ6NZ8mHCU9o6votb45FfVEDb7lhl
	qGfgMtNsspsR85sG5x5aUjXhZmpuCPpM11VOlDLpJ5PdPaaOiBUdZah3EnlKwrhPpbpwimYMMIZ
	9vKJiFUdbsmLPNcBze+KgWfDwmoMsjY8gBYJnCnCxQ4v1y2RNjAukmTB98k4pBYSpxjb14JixC4
	3RWwPTh5/ZAIMZUy7CgP0AQkmDOIq4jxLOOL8sYPtGpQqDnLsJT3Rw3rhO6dyHjovtLjfA7EgQM
	T6AOnQOgSMUYkuEqKUkpvsj8Rxnl50b6LBKpjm+diws3c0B6/Kn3RvQXsQ5e32TrmbwOB8VXTuu
	FCk9w==
X-Received: by 2002:a05:6820:820:b0:71b:d053:164f with SMTP id 006d021491bc7-71c624fd714mr6155360eaf.64.1797237748405;
        Mon, 14 Dec 2026 00:42:28 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:28 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:19 -0700
Subject: [PATCH v13 04/12] serial: 8250: widen RX trigger byte counts to 16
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-4-e5ffcdff34d8@gmail.com>
References: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
In-Reply-To: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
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
selection. TIOCSSERIAL can change the configured FIFO size, so check
the Moxa trigger against both that size and its physical 128-byte FIFO
before writing the byte-wide register or updating its cached value.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h        |  2 +-
 drivers/tty/serial/8250/8250_mxpcie.c |  5 +++--
 drivers/tty/serial/8250/8250_port.c   | 12 ++++++------
 include/linux/serial_core.h           |  2 +-
 4 files changed, 11 insertions(+), 10 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 6225027ed7b4..1f4f66321d41 100644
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
index 0a3fb63991c1..3b2c3e7b034e 100644
--- a/drivers/tty/serial/8250/8250_mxpcie.c
+++ b/drivers/tty/serial/8250/8250_mxpcie.c
@@ -48,6 +48,7 @@
 /* UART */
 #define MOXA_PUART_BASE_BAUD		921600
 #define MOXA_PUART_OFFSET		0x200
+#define MOXA_PUART_FIFO_SIZE		128
 #define MOXA_PUART_TX_TRIG_DEFAULT	0
 #define MOXA_PUART_RX_TRIG_DEFAULT	96
 #define MOXA_PUART_RX_FLOW_LOW_DEFAULT	16
@@ -257,11 +258,11 @@ static int mxpcie8250_get_rxtrig(struct uart_port *port)
 	return serial_port_in(port, MOXA_PUART_RTL);
 }
 
-static int mxpcie8250_set_rxtrig(struct uart_port *port, unsigned char bytes)
+static int mxpcie8250_set_rxtrig(struct uart_port *port, u16 bytes)
 {
 	struct mxpcie8250 *priv = dev_get_drvdata(port->dev);
 
-	if (bytes > port->fifosize)
+	if (bytes > MOXA_PUART_FIFO_SIZE || bytes > port->fifosize)
 		return -EINVAL;
 
 	serial_port_out(port, MOXA_PUART_RTL, bytes);
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 0d7ffdedf339..39e86b3d6eb2 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2977,14 +2977,14 @@ static int serial8250_request_port(struct uart_port *port)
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
@@ -3043,7 +3043,7 @@ static ssize_t rx_trig_bytes_show(struct device *dev,
 	return sysfs_emit(buf, "%d\n", rxtrig_bytes);
 }
 
-static int do_set_rxtrig(struct tty_port *port, unsigned char bytes)
+static int do_set_rxtrig(struct tty_port *port, u16 bytes)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);
 	struct uart_port *uport = state->uart_port;
@@ -3064,7 +3064,7 @@ static int do_set_rxtrig(struct tty_port *port, unsigned char bytes)
 	return 0;
 }
 
-static int do_serial8250_set_rxtrig(struct tty_port *port, unsigned char bytes)
+static int do_serial8250_set_rxtrig(struct tty_port *port, u16 bytes)
 {
 	int ret;
 
@@ -3081,13 +3081,13 @@ static ssize_t rx_trig_bytes_store(struct device *dev,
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
index ca8d009e5c36..e2cebb9e9bfa 100644
--- a/include/linux/serial_core.h
+++ b/include/linux/serial_core.h
@@ -460,7 +460,7 @@ struct uart_port {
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

