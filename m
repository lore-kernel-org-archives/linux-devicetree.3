Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380162;
	b=5musvxDLduIFLBK1HobTHxKcdZxPLx5pGTjnknatJWr7MdUw/wV+0MJ4r1KadsnIBB43
	 +wSDt8616ZkGTFJNxoV0vK527/2g9GTIxe9CtUL0Pfa9D+TSwWZFwooC/jxc0BYNR0tFT
	 u/peH32EaLv3Nq7N+niOwSnFXzfNrMkarhybeP0fqCS+PR/LLQikxD+Iwl8bpN2YuhrbH
	 zMaIiKyQrGbjpfaE0sOq+8FW01yUA6tpoJXSN8eFGbIWYd+RXN2XfVkogtE3wojdQGA+H
	 PGw99tMJFeJhixPmw0stSqMblrB/TBCR2ZeFGOElTzBb58JBv3D8yFDT9BwuvMBbA9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=b9iM+6Y+Mu0g+e6w972qhOI7cq5MptWMdd6r3zlJgoQ=;
	b=O7+vF4Y9kg/Sd44Who/TwuKOjfnx78fGgWSZ5tA/r9LprB4O72igoRpArDzJBK5INnwc
	 jhMCpC3fEpbtrW9HobOWDoDOCGfFdBBuSnj0OOqY2lnpJaxpFYWAEdu/WxP2DXoWEL+LM
	 cc+camuX7n/qVaj/LDQeZnKPwKAflEiqLMv8qSKE79E9NMufyPNOtf/LDBc1+fMTWOblE
	 Tp3g7iO8E+08Kev/LC3rymre7zIy6E6uy9gqz3qqqQ82lSHmpJD1gDR+QhUFrNI050Wqy
	 Cvj2INMqH36OPdE7wc7g5rgPhVEaQfgCu30TNI2sFS1VC6OqHSJUFytlPs8tLaZUq9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyCu6aXH;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76FBA60A262F
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 10:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76FBA60A262F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyCu6aXH
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-48e2d5a69c4so410835fac.3
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 02:29:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380161; x=1796984961; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b9iM+6Y+Mu0g+e6w972qhOI7cq5MptWMdd6r3zlJgoQ=;
        b=QyCu6aXHclPWh0cNaI5dktER8EsaSLam4RjwDWEw2H5LmCk0tIZPFjlUhMVhRX9Oi/
         e3//VvBASKSGBRdXoi+at13ru8e2c7w2YK7v5rWaVNxuN9g3OB5Iei12w9xa/nmsuXbo
         wPrHYRUUkgbYKjIMHWh5a7aCOqt0sJY0XgzxOFavKM4aK7/uwyEd9TNieIRwixLtFi/+
         KGGBQwwQwKaavRfLI+koi0y2anyRp4qP08CtcEuMWdNPSYRkHWDGt1GFgAuO7fXm/g9Y
         wcXmhM1UZQYxpDWiP/hTwIZMpGKMBuCFJSQlP/jnvXVvXhya08DCcmPyImLuyM3EsSul
         Y6WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380161; x=1796984961;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b9iM+6Y+Mu0g+e6w972qhOI7cq5MptWMdd6r3zlJgoQ=;
        b=C2HR+ij63MEZbCIMECk+h+AH8D0q1f1GAFmPw8NhqWtcSN4EUC/DAqye/sx4iTdmAU
         7scEEGeY0UhfqwV+JKOhaz6Dsd7t5jJgkD2fCClHOCnnn00LvCOrQDhZEL2cR5mPHSdX
         7y53heGmaKiMQiU6EfrHkSmkzUxn1cg1f00DDd4KPsGAiTmbcvdJ0j5VXjHBgihIBFIO
         AALVTiC0hf0Jy9GixzwIvA3v8ybz5UyuE+cpHFiVnmQe0DyW+TQct7EpmtvAh0U+N3+Z
         ypaXNgqJQAPM48cUCtYh3O1We12d3oUjsoYPUYCJDLDS8SevISV4dKXTSz2B1VLixqn8
         uNig==
X-Forwarded-Encrypted: i=1; AL+hErHCwBNrMpeoZrxaUBITmwznmDaou9HFW8vsoSXdfdKz0Bbc+/GWtpcy1IT2uoftWkbDlWTpea8ith2D@vger.kernel.org
X-Gm-Message-State: APuU4Z+zxPGsPPcKvaHC535pfhUgqs+JqraPEj7+6+ZxcDAOcxrV0pQW
	zRmZkLXsZiepx9+CZ6N8NBnQ5n/bEtwc6wU/zP9hneeFxl9FI88X7bh0
X-Gm-Gg: AZFdTZcSufSWpv2uQqNNJjo4txbv6C/a3/IX/fAsGnpGvdQj3Kd4zP5EeIkcYlmqOq2
	7r6+nY/M8FMqmkUotpXdGq/qiltDmtRUGQC6a5mXUdgC/MV7/jQhMTJerp5hrQOEpH7G2Ssqi4q
	qsXSajX+TSGKsi2gZ391PfuaercV4yWyvVFjlal57ws7OxqH/QWApr8zRulmbpBa1X0Hrmc3vt8
	iAdsO/g6Iren2gMJDk1uF1cH9lGv/R7WvYvjQJbSnLQN8MCd0bdznJMMr3caON+Ei1eH/LJCaH2
	a/Lb4cbzVz8CnpW4GshlrwwPUsAlmYKRun9Cu1DxqYKxMFv6LXL7jPXWZOhntYYCIe87gRrLrfV
	3rOp8L3T7sCafK5TUVE30vVDUEKPfr867nDwNfxDnZ+LTEgrGBkUdpF1R8C1GoMQ/+L2zKlPycj
	upW4S3qLZL8hyPFZ1qqjd5CSS1ThEVp0AUWfYU+HfPL7tqF7xP7uJp2hi4j5+qHpJcGtXZ1MieM
	xTTp9eksh4jBeserMR6HXwdYTDWJsDOlRVDr/MFK6kNv1LHLVX1n924z42TustOdiFIvFzE726M
	tOs37WyF3lhj6jRsZP+kzKVQlDUts1aOB/LzZkwnnqa6qoK05x0b9dITQLpiOrCgLmj6fnWXaMY
	yteGchNjfe6cR+MhKbmlkQyQH/GiXE+22lB/SZ1vzScPrP9Zu1HmmckOiOFbXZMDfLOE0FWMwoc
	MfYR8tQ7ILjgYyy/XmmN9kmTASReMKgRJTxSHgncSxWqdF65C5fuRJHg==
X-Received: by 2002:a05:6820:c608:10b0:71a:fcbf:2472 with SMTP id 006d021491bc7-71bf1ad714dmr894890eaf.13.1796380161514;
        Fri, 04 Dec 2026 02:29:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:21 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:56 -0700
Subject: [PATCH v10 11/11] serial: 8250_dw: configure RX trigger thresholds
 for Octeon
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
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-11-1a9fb4f79635@gmail.com>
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

Octeon uses the DesignWare receive-trigger mapping with a 64-byte FIFO,
giving thresholds of 1, 16, 32 and 62 bytes. Its setup bypasses
dw8250_setup_port(), so it does not install the common trigger callbacks.
PORT_OCTEON also has no static trigger table, so rx_trig_bytes is not
exposed.

Supply the fixed depth from platform data when firmware has not provided
one and initialize the common trigger table before port registration.
This makes rx_trig_bytes available while preserving the Octeon port type
and register accessors.

Select DMA before filling in the default depth, as before when the 8250
core supplied that default during registration. Thus the new trigger
setup preserves which ports attach DMA and their existing burst sizes.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 466fafa0bddb..3ca5567a707b 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -663,6 +663,21 @@ static int dw8250_setup(struct uart_port *p)
 	return dw8250_setup_dma(p);
 }
 
+static int dw8250_octeon_setup(struct uart_port *p)
+{
+	struct dw8250_data *data = to_dw8250_data(p->private_data);
+	int ret;
+
+	/* Preserve DMA selection before supplying the fixed FIFO depth */
+	ret = dw8250_setup_dma(p);
+	if (ret)
+		return ret;
+
+	p->fifosize = p->fifosize ?: data->pdata->fifo_size;
+
+	return dw8250_setup_rxtrig(p);
+}
+
 static int dw8250_sunxi_setup(struct uart_port *p)
 {
 	struct dw8250_data *data = to_dw8250_data(p->private_data);
@@ -934,8 +949,9 @@ static const struct dw8250_platform_data dw8250_a523_data = {
 
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
+	.fifo_size = 64,
 	.quirks = DW_UART_QUIRK_OCTEON,
-	.setup = dw8250_setup_dma,
+	.setup = dw8250_octeon_setup,
 };
 
 static const struct dw8250_platform_data dw8250_armada_38x_data = {

-- 
2.53.0

