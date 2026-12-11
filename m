Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012851;
	b=AtnEfUEwQ/vRKd82J7CmPVQvRFTCOi/wQcJ9fiBz4Rmr06pQ40yxjVEKbnImwmbUnXLG
	 L4GselEoao0RK1Wh4rgNES43s5nmplqMpEI2pv39ZXBuCpv15DQeC/oYQSv29SiAQy3EV
	 z5WMLFWy0flzg+j4CXmzQfS+50kTu2QiVpzoFolpneT2+sZ2i4ymym48fhBOMNVUYBROS
	 K5eBPsDqT51JPe9XF3VNJdIFp74ByNpIlWb97h5X0nETEMI3pCeSNW1aRDficJ8/PNL4U
	 rxoREH242+H2NMOIeHBmVJlja2DDZLkC6qZrGf2p+nFfYTj99zTfkUxtvzFyGcjF9Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=A1bZOCjcto4VnaxnhVEZ8z2/rdDDqGqQWUC5xnzkqLg=;
	b=wYjix+gwr9VyFz0mzDiuCB6IypGB+iyvOKtioPvbyC9iyQuDRzDqtlt1r2TSsRkfWQsL
	 yOUDBsQYRJnKtNFXMq4hmQktdCzEmObg1BXLz8KwmSjfL4sLmHCcPDw0O8PKPDOnVKcEr
	 EzZOR6GhfoERorqbQMSA3zLEigXeD02p2QEJUB8gdv+00fNSSLOMZS/z5DeIgEvnOfiBY
	 PHSYuMpUFK28nzkDLL2l9Gfdn3CcpNaP8Uhg9aOD6p7Xr+ndHUmbI9dIoNHbehqzXZXBs
	 e9HY9IRrFu1JpSbOzQQcS1CY5SXSQCTrc4FCGgUsK8Is7ABr49xBEDpNrqC4hft0EEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jjy+n07Z;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 721EF60A381D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 18:14:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 721EF60A381D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jjy+n07Z
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86103aaac12so517505a34.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:14:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012850; x=1797617650; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A1bZOCjcto4VnaxnhVEZ8z2/rdDDqGqQWUC5xnzkqLg=;
        b=Jjy+n07ZzeR7RC1llC6cyYMwgigXmAy0iSiP5sCZq9KIZjICRhC7Np/JhOGqkpGIlK
         Qv1PHas5DBB7OMuCI/XnjwKNzxo94q3zxuEHBFek4pcnFYghFxmRWeKyCURT2fdjL4Ve
         m0N5M6xWlxbc/3lIcxh1YRhJxxPiulKs3JbAEe3qwTYPLiN9eR1602fwli/Rf9AbymA+
         GiTDAJkNnNqrcWir1BmEFZYmljGo96wZ2C62BUIdGZFJ8LU3pyyu70jXoCOw96NBUx8g
         zFxyQK6y9cCTWWdrgZKtxPmjQMi30UxQYQArV76wtly5L9J7Ci2WAqCtG0f4u9rGO62y
         ugOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012850; x=1797617650;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A1bZOCjcto4VnaxnhVEZ8z2/rdDDqGqQWUC5xnzkqLg=;
        b=CyHcXzikCs0Z2U5KMVyfOmSF9N3hidH4w7fDjX3zVGJZ//o93nMDzqsvh00xcb5sU0
         1sHeEIwJUgkG0BcMhSS1rajrQXi/2J0T86AF1wWOoibVj96uZ4g37FjmVsRP4dh2NJy2
         uFvI8myHcmYoL5YZkc4byrAnNhY837EM07ECfFWaxhfy/ftWEtg2AGwh3DR8JT0XkhLz
         FGXDd4LZsznMHdlS98WXRFc+ZZ1vyYLikBS6o0Yd9MNoS2opqBunI4nQ+NDJhVST3BK3
         H0ljqlb+oDsUIkFSbdcL0tritVDbJKMQFRBDWZvotvoUr/YZ7IQfNaQpsNmics/twwaE
         gk4w==
X-Forwarded-Encrypted: i=1; AL+hErHooqtiBliHo20jDuImy2deBH66AMI9YJER9P6MB9RKW9Woik/nmpQk6X4SsEBRJIgfXR6z6mo88wK1@vger.kernel.org
X-Gm-Message-State: APuU4Z/BCRskwsptKKLqWFc03xKbZBel2qxXZ0Stzet540btN0nfVTeD
	MDcGL6FLYe3TYUfGfxUmFgcvBPOJtgqQGVcM5xxve33y/SckWcQepOga
X-Gm-Gg: AZFdTZdDcxxwuBl3PxpvPdnV1nfa0uu2bzBZ28KqmswI2nloAu4kHeT/vrOzlQNpDqt
	UREqMFfFJCCFvvNJSV3MR4V62wnXn3qirU1PiWKxrcG232pB+xCnoAkOQvSdbAavxQg4OrCdA3X
	FsYvH4HknjII5I1EGMYXpTrjPovYgQMbiwxIppXWiukas03ROB2DjYqS6EJAm8UMMo+lFHSC9/4
	obaoFOQrS2rEoBD+7Al0zbYX6fdj8HAtEnz3MfraiEBWsGKTUJMZbTM0XFm1ZXKpD9KrcYxMEYq
	E8Mivre3CHQKIu1gdoLZHyYtjsxn7BXuz69ZbNUwcNJUhkms3Tx1Ha11Xg5z3DJbXF+78xaiu64
	RhmsyK96LgK4Evw7v5Fq8BdG+g7uK2WR0zsDLc56FuQ/sy/26/Y09d/WhD7BK1pkbLpRa22Xu45
	Ah2gvJMuruTfavqhKW2/zH8tapNfIQF8vymc/Jv32kxs0/YpW+5+ZvK3BqqVUp7Z+shGzunGjv1
	ZnAqPAph2gg76aO0gh4r9Fz3hc4ali6TEWZQNFD5scYipiqeMKiF9Pe/jNU2XEydUGNrN83YCkL
	qeSl4noSSOvqZ5VBE63At7nDtl8gTKGJscCl661+OOPRgIzzAgOe67scMqc9/zgkMGSiLIjhTvt
	dNAx/Zp9ArU+H74Mt5OZhrVUoY0ne41JPOFIY8Hqg61mgB0Irnjo4iNf87l9Wsl8PKnV2/eEozG
	X785OzyL6zr2ZM3CSv0JkKyiCF/+Z3fhCD7Ahx3D3CeEVBuHxwa4vGrCPSGYR7oL7DakE4vbST9
	6A=
X-Received: by 2002:a05:6830:25c2:b0:85f:6f:6c39 with SMTP id 46e09a7af769-8646bebf83dmr42115a34.13.1797012850412;
        Fri, 11 Dec 2026 10:14:10 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:10 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:14:02 -0700
Subject: [PATCH v12 11/11] serial: 8250_dw: configure RX trigger thresholds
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-11-baf5da5c300f@gmail.com>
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

