Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894645;
	b=uiRzCiqJ+JxPn2zZvVs6A9imNmC0Xl/I0PboxnT181hGWqK90PaieJaArNKYBUZFFXuu
	 hGaDYWYi3FZw78DZTslzFHYvK1OFHwUOyKMhm7JvNBatubJPcgyN/whfSszQBFauiki4M
	 p4/3zpcVaZa8xL54ZHgBAbw2IUqxgIG/SXSHqRQabfOERkprPGl3X3KiR3MHCWFuEsgLy
	 2nO8vD8q/9jBT6pCrSaNFDZPMfkZVhrGbRojh/VytShU6GdUdrNqgaucS4KIHY3pMoBOp
	 wCoJWwGu2hd4s8pQHMWyn7iy6E1cK/QLyfYUqf7wzAr1LpGesOxMYrsdVPma0g9dSbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=A1bZOCjcto4VnaxnhVEZ8z2/rdDDqGqQWUC5xnzkqLg=;
	b=MBjq7LVpmqcatEtbTX2odDrPQYKZI9siasgKw0qqzIa4Njx8OWtRfsU3vdnpLvvWieqm
	 DCvXki5HhJeltuQnId2HvGfvvlR34kgKaVUwJysB9oe/+yVu1yc9LWQ9v0159PRnbue9q
	 vkrlzhxQpnVN6mquQoSJW/MKAe182Pt2NOxahDZWo03N8vtcBxVgdOC2XLUQza3vmHx0Z
	 Wl61v2v5ljQi3MSC1MGhXOsooiV1NveOhM0Q1qsaUE2cId9y/ZcHq8E1b2UxyAtw/R5le
	 xzcreeL9EbhwGmcRs0lhMT1G8SWaGF7yQK7aICXuWK4kXAeySQj93MGj0qn+cnIcNOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XyRMpRMJ;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 495C060A2617
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 09:24:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 495C060A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XyRMpRMJ
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-86443cedf93so654773a34.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 01:24:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894644; x=1797499444; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A1bZOCjcto4VnaxnhVEZ8z2/rdDDqGqQWUC5xnzkqLg=;
        b=XyRMpRMJD1mhyZ5XujfXa+doYpKqNZgkBGMl7PDpUaqDdRGHzNTYmsukBUDbtEuBT8
         w+ZLSnQujSR0EzEOPiJIOjCjefY6xYG451P+l/MkcZrkZTox6TiZBA0ZXHxmhiX5lL/k
         ut7QT1MruFgLBA0Zn07u+fKroCo31pS6O6BU7T98oY4Ovj+U/Kue20wboG+mh/M6Vs1e
         YX4fgzIHAvporC3YEn/u9k1UGeuNTpSE3inugqpGxpu3PtK1X2fNOw9ke1MaGh+HWza8
         2oZHOW63vH0ZIRzrfR9qYLppt831tQm1RWHyS69GLpfFkAZSpM1+2/au4+J/qCf+iTbt
         z22g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894644; x=1797499444;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A1bZOCjcto4VnaxnhVEZ8z2/rdDDqGqQWUC5xnzkqLg=;
        b=uiv3A+42XUuKqiqTr+5CgbISaas74VOjJaJ68EAaqszo8lG9lGqMU5jvohpWW/sofj
         vj7yxnjkIZQCJjOZscw15tsojR605zSWEWapOCtuKMstCwx40bZEo9pcWX3yq/1/+7AX
         NbHb/2T1dZbi0PxQ9ar/1hqJVoWDALzOLz/t/OFiQ/ZFAfFk09EjpseGhRWuF1NOTKng
         eiExx+OwlWhdkdGqy5bfPjNGLQfxO+6W/3X47AL+fXp6WJZquRilEgVY7OVSifPutlSd
         PXvplQWAg2I1nuAAxyMZw7vZl6h8t2YAzoSoqiFcSYPhAToTZaoUaGhLMxF4uzV5/kTC
         51jw==
X-Forwarded-Encrypted: i=1; AL+hErF9UrI9H/PFGT6oJ9p+Z4WyQtdaUi4N02+80uLUYaZHwsLXYymlc/mrKE3G63aC3ONzkdK94R/yhjmC@vger.kernel.org
X-Gm-Message-State: APuU4Z8yq9eZm1XMxIwfKd2IULFIzaNcIukma+4MjZ5TxKaaMeyq8lVr
	qQichujJQlZQ/PIWC9H0RRqgDx6g3AY9Kc1GndK5AiSyocMu0oeZsXCW
X-Gm-Gg: AZFdTZdcr8hOenFqqLdjm9TEgSKkM+wOLpXF71CQvqT+0aGOL66urDNQXnnMswN4oik
	agIwZZgWUUIW2FC0+6mjM+z+VQKQMQM1ZClZPnA0TEX0itPzf+BolZyoJZClWoEUljUbjsIikmf
	JzJHWfgYw4m6Vy6i66V9gpC/+9vCsBta48/6NROq5ANSK16DktgF58+HyoO60nXgGQBLQHHOr0B
	m57ouwXcfxEo1JX248RiqDW6O+1FDPqUF4G/+11+GAJdXq/5sa8wmEhC/YhLgtTjgt/hqM+7r6h
	Ew2VuqhKF9YjqejFnw5mW4rCrjEdasziGW2g0Wmsl08DzqUTev4cjAtFSyUN+zZAVE9tjkZVIq8
	w6vrED/pIieRJw80+fJ3Q1u8WmkZOV5dSXjOO2ZWI88WGX/scYF4+giBVAGaOW+tsaBIN8HmAxC
	5L7f1dGcoJ2lxTshEOevrIvGILYHB8B3d/KmAt4NIckcDTcO40ziv1a3TW49sjefiq6Gr1hijzR
	htxPyAHJBd2l36b5Ei8eBK+CDb67zmJyr4+1szb8WSgpuMtJHNV+sOIDZOb2PF9vCh8PaXXlmJ3
	4jGfi2zEz31jY6VvkyCFlmdgU0goQs8NmxZM0lacWwS5SZOQRLuVKdpK2B+InwdRQEnKIHPN4kA
	JgJEVf1H+T2l/6HSIB41mP9bg8NnDnKD4zxF+4HoTF/mJIax9isKrppIrP8AJyoxsKSQaxh6156
	9lnHW8kkKx1F0Omdaz+i8F1pflCc4ZQiC0PEaOXriCC1LuZ9ioR+ZaxPQKkdQnZlMAi0HSEwHI1
	d0=
X-Received: by 2002:a05:6830:4492:b0:85c:4897:f2ff with SMTP id 46e09a7af769-8643c3bd64dmr4566989a34.25.1796894644220;
        Thu, 10 Dec 2026 01:24:04 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.24.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:24:03 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:10 -0700
Subject: [PATCH v11 11/11] serial: 8250_dw: configure RX trigger thresholds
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-11-fe3dc3b3570c@gmail.com>
References: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
In-Reply-To: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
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
index cbaf712afab8..ed1471da648a 100644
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
@@ -936,8 +951,9 @@ static const struct dw8250_platform_data dw8250_a523_data = {
 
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

