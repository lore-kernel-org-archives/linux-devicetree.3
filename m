Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533924;
	b=RlZvsGISZb1NpVwXkilxQfbFmxSp2aBQOcnCZrcu32BjbXFFYE1Z9m1lJWIrPlP3UmSa
	 m3jtfiAlGHB1vmr1rHALWcNOrrbk/1KYzn/q+ioivfl+K7W8ZXJgqKpK81MRZCaITsZPq
	 PtY9vmlx/OCylIY5LNT9b90QKSruSrURRkjtAcS613PxmCGs7PJg9BHETswb12M1i18Kp
	 iZEU0xpqfJyA1guEcj23Ul98l1AKPdlO0+7oFctIZjua7E+t2qGhvL6l514c65qZvrkxW
	 QVq5gOXG6Excp9n8haeaHbo4wXDCDGg7kU/jU4Ixd2Mu8SzdkYO0FMDyEYD1qXniBmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=2oyXcbCkzNXY05IVOfvsHhF9kXKDc2Hx3JTUGS+NTNc=;
	b=w8luDnV0wOQnE2Oedpa/71SCQyFzl567ncO8H1DtHtUvy0Gn6x1O5AymtOQVS6q6rGKR
	 PLhNLQFF7KBNY+hYWsvvMH0hw8CUGOVuatauQEhl/bC3yKiDxx6ZI0+oWbHkBuSaauT9t
	 p+6bbbr3KF3c4IFBx+xKJqG6eE4+ghcJY14blosdwcfv8iwbgKfpxWvXz5Qih2OiaFkRT
	 uh+jHQYSlRQaVAqQXbPRKtkakz83+1/KtqT74fcHwZ6GMWGvgVjf6NNCwLs84GgonyLXA
	 xuPPZyQx8QpoF7pDD/NMFAOCg/bND0TMuJcDvpkrxE+oLp2tCGUFVbr9HGFWcjljG0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TGDZRH99;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F62606A686
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 18:58:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4F62606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TGDZRH99
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-8643d4fae53so424588a34.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:58:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533922; x=1798138722; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2oyXcbCkzNXY05IVOfvsHhF9kXKDc2Hx3JTUGS+NTNc=;
        b=TGDZRH99UvPz72cN683OcbsGBDrVRws+wAp79MwAsSrvALJ6Z9WfxJCXvrDOf0CD+U
         /BBx5BasAz8Y1OUxRhczVDrKpJs/xAgchkD80aPz36ebyJASEqpOznWGrwk7LZnr4dWS
         KCxUWZUglpbvBjW9WcVg00AY3srjYWPka+lHjhcaeuYDwMPKfRyXuQRe0RhkdIlbkkf+
         5425fhv8ntjQvtvJAMPNdUUnKkcEC/dy4SEF026e+0DJtsrdPRv3KuSKEV3dDFUC9qWr
         y339Y4xzpzCGK8WrXigheS+VPtQjJoEcgCV323aUg1CVE6QbBPWcAIb8K0v2YzakalKS
         7aHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533922; x=1798138722;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2oyXcbCkzNXY05IVOfvsHhF9kXKDc2Hx3JTUGS+NTNc=;
        b=nEkGfcBQo3hYI9zDtGMWq8lBc0rKHk7/WT+SAJrUGR2NYH8Dl2gLTPMCTp/6bCO1J2
         sXvgveiJQyIRRbcd74HRwUJEZIS2ptM2W9/fFHu/GYp71TMkJ8sHYEUUTtkWZsgiZOCa
         hRnjIzK8ZTYxa43tg5C63TVDFEi9+M4Wd1Sd0yT2NBkk+l6EFa60XHpKVyc0YKh6Yn97
         peSvuLksLGZmpWCqvsJW9nANcbmo2eRpSRD2/YJ16z5JYEa+ij2Z5SF7pWHI2QNIMQ6V
         QcTgKbUF7shFBa7KfciI+6Oc7Vqy/tWJLEKwJfNzse/7AlrB/yLA5v84T1uNuF5OPf13
         Qjbw==
X-Forwarded-Encrypted: i=1; AL+hErFSF7lCd59Tj/cdAGfMcx2+lryUBf6Gng7xdDj5OrBs7K9WIJkHkgeH0ytBOhO3FJzC0Kq6U3p02/uP@vger.kernel.org
X-Gm-Message-State: AB4q+uF5XL9v+CTWK8PWiiwu5AT7v1OA6afVqj0wfys/1yYzFGskxnmP
	sIwdwQOpSCCppCLfTMcZ67wJ8OHsuB4vC+pdxTlLjfp4oNfT+lf+dwXh
X-Gm-Gg: AZFdTZdx2ogutZUOeHvMqPixCrQL3tplWyHTRIev909JdXB3tySVFWQIr2oy8dySyZX
	F6W1wj8P1hKu9rWYeG1ftoIEuPk2UfkRR+vv2mccjNO4zf2of8i14lGUqTjzBVNsUKxzxgQElfy
	jhGFIGQqUxFR1UquTQFFp0cpbGta06XHo0QDCCpyT7fmJ4bgcurx8Lc7gjO/cWZ8oguN3mwIaP8
	K3xOR2fTryM7hnxlkA77ZJ5U6Dfgz53ohYhkVgtoe8ctJ3IC3HpRtW6NBTxF2f0UFbD9L3pp+13
	PyNGy9E0xBQ+W9YCo2u3ss6yR3LEzSdEkgr0CHDaEwNlK3eWmZf8/Wp4VldmOaLd/+S3hXvXy0F
	SRBNgFFX4nfIe+WD+9OKUVA6eUTPSKRoSJ19nd/wqPM5AJPx6YCXvfkPVOBoSnKo3NT0GxX1NdW
	4Ga8EW+wOAxQJhR6Vnu6qHZLksWZzrocpcS5ay3jVcwTy3R597jJYJ7jdOIp4pbZVcxO6Lys3hX
	SFsbEZj+USzAYmq4sURG37uhHOk9u1aT5c0EINqIS2z7Q379hlZZHVNQDSqlo5mq3ZwU0AuIcti
	k+zbEAFoXY9a7xaMAyKRA3AVPbg8Bi1QcYv7qkzzfR+o5QcyBSkSo2D4C+UYG4/UvEQiCHbd+Tm
	TxouDq1Cvg5jJ/aZpkcI/uN7gnlt/ziH0OP+jK5pJ+3hCXfCtD21YWzfOvYF19m4bnfnKd4HHlF
	kY352RA2KLN+0z+qNQmR8cez0+SvfX8UPQQOZF3nsS3OUTV7lj9BVrtzmm52TkPtqM+ohW2Tsfk
	bk=
X-Received: by 2002:a05:6830:681c:b0:861:5b84:4fab with SMTP id 46e09a7af769-866304ac26fmr2046813a34.27.1797533922521;
        Thu, 17 Dec 2026 10:58:42 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:33 -0700
Subject: [PATCH v15 02/12] serial: 8250: widen RX trigger byte counts to 16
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-2-61903c94db4a@gmail.com>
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

DesignWare UARTs can have 2048-byte FIFOs, with receive thresholds as
large as 2046 bytes. The byte-sized threshold tables, setter argument and
sysfs parser cannot represent these values.

Use u16 for the threshold tables and byte counts throughout the 8250
conversion and sysfs paths, including the uart_port callback interface.
Keep the FCR encoding byte-sized and preserve the existing threshold
selection.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h        |  2 +-
 drivers/tty/serial/8250/8250_mxpcie.c |  2 +-
 drivers/tty/serial/8250/8250_port.c   | 10 +++++-----
 include/linux/serial_core.h           |  2 +-
 4 files changed, 8 insertions(+), 8 deletions(-)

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
index 3be75d2da1e0..3b2c3e7b034e 100644
--- a/drivers/tty/serial/8250/8250_mxpcie.c
+++ b/drivers/tty/serial/8250/8250_mxpcie.c
@@ -258,7 +258,7 @@ static int mxpcie8250_get_rxtrig(struct uart_port *port)
 	return serial_port_in(port, MOXA_PUART_RTL);
 }
 
-static int mxpcie8250_set_rxtrig(struct uart_port *port, unsigned char bytes)
+static int mxpcie8250_set_rxtrig(struct uart_port *port, u16 bytes)
 {
 	struct mxpcie8250 *priv = dev_get_drvdata(port->dev);
 
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 3bb4cbfef3f9..92710e1ae7b2 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2993,14 +2993,14 @@ static int serial8250_request_port(struct uart_port *port)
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
@@ -3050,7 +3050,7 @@ static ssize_t rx_trig_bytes_show(struct device *dev,
 	return sysfs_emit(buf, "%d\n", rxtrig_bytes);
 }
 
-static int do_serial8250_set_rxtrig(struct tty_port *port, unsigned char bytes)
+static int do_serial8250_set_rxtrig(struct tty_port *port, u16 bytes)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);
 	struct uart_port *uport = state->uart_port;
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
index 59e008a4406b..f2bce9591125 100644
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

