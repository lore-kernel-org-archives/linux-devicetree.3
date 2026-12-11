Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012844;
	b=RAKLReAIMBglZ514Q9jcmy/IjpZ8MM4JL5DReZfjaEO9CZDxc/Hdo/Py4euqupgjOrmm
	 Qf4f8HVMkowT8iThCl3bacyXAi536meGiYqTMlV15fpkMfYRCaYtJSyXA2YKjrLjVhvdD
	 GynMm/rwRIlHue5TKlUvIOAFZDPZnd5fnfzXy8VUl4/7X612frORnAce+48Ptnj57EHHV
	 zdaQs0cmE60fWHKQcfUZjz73D0AIdrx5SiGLQo3BhsaXRAKwt8goQVtvYTpUAym21hl6D
	 +vb6I1Y9IJTqGiTZSQB0E+a4bTFQR5FntlSePtjM2myjb/ZZElUF5BUpNcAI4j2JYVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Yt8Na9+z8jwKaa+A7aNyuD0z/GBSvjQyIs4pNMs8Ug0=;
	b=GYDqOKtw4NJLFOdp8QjDo4ZpHeUCpsUzs0E7dG3TjYsA/VXwcqcf8ITNWTHIJXpnfXGn
	 x758eQdFMOwmQcd4ywQiPuF+HvBIddefxF1r6Sg/4JUqqvUsu16Z7/EbJtZ1gWR3tU0E+
	 UgdzL9f7x/K5rWJLfQcTps/T+xqbXlTm2hUAzRQgPAZzBQgk/NDc9l0TBdoDF1FLjlM4L
	 yf2kBvCAjz7w18xaH2tjctkw6pH1hL3+rncyD9C6Fqt9D403IIOIXlmJKYqNhD7tpdTv7
	 nVvKmcY73GVFpc6uE+m91H+6ZWHnMC+8Adj/pe7fSYYUs/H5O0OpSqbHZz73zPDJC4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QjvsK/KO";
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF530606A697
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 18:14:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF530606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QjvsK/KO
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86428dfb8a9so767051a34.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:14:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012842; x=1797617642; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yt8Na9+z8jwKaa+A7aNyuD0z/GBSvjQyIs4pNMs8Ug0=;
        b=QjvsK/KOneuwA78Rro7FhMeE4YYNhlAd7HVkNr/s6HgY9a/b88e1Nr4n5I6HIbJ8XY
         t2XQK2VAkbrD7toqWpkHu+ufK4QZhQ6T+G9pD3JG1BOkfmBTHjTBQVJlesdqgfCY99jL
         3lsgKAlMyD7HBLVxeoQytUGSIbbbLrJMdLBPDhr7Z2os7DP1klzmL7GincaTPvm4EUBo
         UknVKvGTDwMfqJ1/A3yG2dgGdpnUdWPPYe8fnZRSl0Udb9jWJHyU2E+UnNQFvcW/haaJ
         vmrDnGVcfNVGo774QW79nQQawFqdBORwnqRux+6TGLUtlDbycTAOdCZqY15HRd4ZV7FK
         EUcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012842; x=1797617642;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yt8Na9+z8jwKaa+A7aNyuD0z/GBSvjQyIs4pNMs8Ug0=;
        b=gJg5LRCWeGv30iQDyk2hIkNJhkisYI2JdL3oup6hRHxmd1/y5gsNP2IwwqtFU8B4LP
         3mr+jhoCwm/NhhIIriHrCdcKSQ2Ow1+sY0Yinpjj40WMGHeFrGybl6+UjRZm1GTxyivv
         vIvx+I5GK/vyLPFhBkLjALdViIe1L1BedWRvuR1vlqjnCw7YKpEQ/7+mofKgw5poFTVe
         aX3JNqUtD/cbUYJVsDjKBBbdW9WM8xQpCrkpUUGIOXVZ0i7h30FTNJdWLfkMyt5N10NR
         r3yXoXQWQSErzK89w2hpqW8xMpRDuNghBC2IqbsMFaxJbJkz2eLoJmJZWbdRx4G2rRbs
         oUzw==
X-Forwarded-Encrypted: i=1; AL+hErGiEyoLNC62gl3qA+rjka1y+x8xBaS7LNKFHjuiXhXPAkJlzs+dpugA+tpZGb5jttpwuqpe+RJKeec0@vger.kernel.org
X-Gm-Message-State: APuU4Z+iz2yHufvLH8tBVKSKOyruBi+HBkU3JnOs8SMWnGhVidza4faW
	8K6JKUXiIdYh393GSY218h3k6n1MlR2A5JZ5TpXzaQ1vbvUBx3RUe2jL
X-Gm-Gg: AZFdTZcUHak2UC9WaWQeDWSAHBC2KY/qUePpp56frKVm7BkQTichVzz51u89SFmunbf
	ubR6x6rrsLNKEYKa0rwyjIV9ItDGBHbHTHDmJudtRtPBLKtvx81KoKQ3c/5alyYmVx/LNp72WAW
	Xp8fwrSImS99ilb7ZBqlcvLQq6IDc3Nnbl2IhM0nd1gqaniGwUj2txM68FzlXcvwXFGT8ZbaH8T
	gXYtAa/6wI0SOxh0nezundrVfECfumQhLJTD3CB+AIXcw0tW5dWD0IpwpK9CulSp44FljzN+mE8
	jSxg9q6ikBL4pg45FUJYnPCcffqKYlbr6iKNo5cPtSIzaGK6twZizSQRPdkDfYA7Uurz3Fco/pn
	RCYRfMrVvJv9nkk7jOwrCR61JhwhXTExicbvjTzckPiRrj0VFK61yDdb4fYg4NuyervMow4Jo7S
	+B3UlqKBh80TG2EaW7w1GEJ0BZo2F6+dqOqTJ+tEOPXHEBl0PAyUU3KFr05GVgfuBT948eP0+kk
	u0z4Qth5r3qE+b7HKwtJpYWBiUnq0trp0sW8eIalvveZmhjtcTpr6yvrvnc20scAqrSdsBVDZdJ
	H7guv7Vjryk3oG+IU2cUSUB2Owi/qNaBWh5CUDCJ+oH42DqVDZdDF3AeJajg5spFzDzTDQqaSFq
	YRKxO3un8RJC4Bt8XrAN+J3LVZJYihvS78t2s/TNa1y6EUKiCjGxd1SZyV4u3efx+LF/nKW5phc
	7qWWXophfJAoG9WEguZ6iuYOh45eENRQfFT6mOkQouAXyxkXyGkGWTic7sId7gTZGY55ysZLP05
	cA=
X-Received: by 2002:a05:6830:264b:b0:862:cc8d:abc5 with SMTP id 46e09a7af769-8645bf52c8dmr3866901a34.12.1797012842623;
        Fri, 11 Dec 2026 10:14:02 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:02 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:54 -0700
Subject: [PATCH v12 03/11] serial: 8250: widen RX trigger byte counts to 16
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-3-baf5da5c300f@gmail.com>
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
index 462441237a90..31d15e52a7a6 100644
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
@@ -3042,7 +3042,7 @@ static ssize_t rx_trig_bytes_show(struct device *dev,
 	return sysfs_emit(buf, "%d\n", rxtrig_bytes);
 }
 
-static int do_set_rxtrig(struct tty_port *port, unsigned char bytes)
+static int do_set_rxtrig(struct tty_port *port, u16 bytes)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);
 	struct uart_port *uport = state->uart_port;
@@ -3063,7 +3063,7 @@ static int do_set_rxtrig(struct tty_port *port, unsigned char bytes)
 	return 0;
 }
 
-static int do_serial8250_set_rxtrig(struct tty_port *port, unsigned char bytes)
+static int do_serial8250_set_rxtrig(struct tty_port *port, u16 bytes)
 {
 	int ret;
 
@@ -3080,13 +3080,13 @@ static ssize_t rx_trig_bytes_store(struct device *dev,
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

