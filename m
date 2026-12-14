Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237755;
	b=JPt4EAuvBlLnWU4gGP/hpzxDtiVWEspFSfEWUX97eik9iq7mSFrn32KspJAy1XQdIHI9
	 S7jLxwT0VG+xWz4UYp0DnBEi1xx/w6eQSGwfC+NwTQd7ELTZ9OKQjG5Sp/HDhmUbddRIu
	 BIkcAerwbPzn7bGLfPAW3skBoLVXGMQm5btju8KC15mbJI4tOAG9BWKeX96PS1nwBzaBU
	 vNNQDwxWEeRdUldiA2lmg0QjWhQWwzXyVS6FJoV60mFzVYqfS+MV/9ozrVwmI6rSpsfdb
	 fu7XlJHJ/OYkmSee/72MXVpzOUky7vjUaoxffhFU0PfIR0sq2hjFb2ktApx8gzG/7tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
	b=Q+ufyQHRxQvikOtLJtIdVdukxr8NNcy1Rp3vlIUTXbIM9/F5jVZ5aFDhAgcwDem4sJ22
	 M6d9x6ijPc9TyETCqz0NZ0u3xO1nWbuE99XCrLmD4Q1UBm0Ygw+cF9i9IHo+yFCHvYEdF
	 k3tw61aRaom9lq8d+PhL5OMobAXIvio5YrdWrJvbxmhj5V6/M6ec0nxfmu8tKAG90f/rz
	 AvwZpKd/y9TC9PcFm3YMz0TPHWPcWGAY9z8u5wixv7RJn1vO0naV+A686eNmqhXEjyxgD
	 g37EYAHj/jNCRFqdrcQlGrL2xEvmLhj6BPJ5/rsMCtzzdOt8vafWkK33ujWq1lhXQDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uA3/upRV";
	arc=none smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 564D6606A6B5
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 08:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 564D6606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uA3/upRV
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-4af173320f9so1816909b6e.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 00:42:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237754; x=1797842554; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=uA3/upRVwdBHwKM8YfPpYqW9vAyC9iO2i3lEx+3WRSK4+W0j8TkbXRZFyNrOuDuL2c
         2zzYRlwNxFQm6Efe1Tu9NidjXnSVNUGk1fB6bQw9qbcwk0yVmDRS5RdLWhixk1651qD4
         pKK6gdng7rO+9K2i7xBPq+v1YN8pKnucwBw0xJAQqojEMKIpip0pp/POfzXdmxYLIYum
         rfSA/madHs2MhCk2WIQo8SyniTjm2T0Olh1eV5FFN+9dfsQOrWsbYMvpek3eZRmUqbJ4
         hKwa3UGemz2y7NyMvPzG3OUo0fgGlUZtrBEQBGQLsIyeQi/dNz2Yf4PQxAzVOwaHjpe7
         l2dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237754; x=1797842554;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=M/S/MqxHjr1favp1AWnSeC33on7oGRkqOipEELuNM7wCO9HwcOzzcSkQ1eQ0Vh+JWl
         W1Qblt/rzOUZt2OTHSaTCaCk54npsa8/TbhU0YgwnLluMKd8YUuRC/mokn+Gg8E3hxYs
         ezHUMfB4IHEjOzIsKcBaKqU9t6mjvQeUDJRVMGfSY60YfPWsKnTyL7Tc7j/0XeUsXkdu
         F4hsw9YT37MvWL8y+ght5lZwtXZCQ4qDlZu/oxCZuRwCDW9F94TQMvMtQJIrJHPIODXw
         fURZXPxgNpkXFw4ptY50c4yBzIm+bs4gCvELt8QRRhGp51QA52/IXMbsjwUiGHmPNW9A
         AaoA==
X-Forwarded-Encrypted: i=1; AL+hErHSGUjSkARPoB+xxNn/scFct7kZqmdC0DVjHIehLbJak9WAd4HjhSmPjagE5mpZh6RHbmIzSNxe02r6@vger.kernel.org
X-Gm-Message-State: APuU4Z8rgg5w68L9mjP3q4tacfSwwmTAlnm5aS1zj27eIh4uvszK3rKC
	bsQLA3xAqoXiHOZQgkpArJeTCdGqyOJD2nmPH2Ook0c5whtzVFWQRlbN
X-Gm-Gg: AZFdTZeru5wvzlL1JHY9VJpt9B7Y2Kvf2fTfr1FdhMPA/GZrhjyMoKONNbZa1m/Owoc
	T3ZE0jSaAJ0HMVSyudy08cCRhGGk2QaPMiZaJUjWyKExv8dEP5fV+f9QxipLjFTaL3nGmIpsera
	S9hy8GJwvsQHpD5ORbH9b/9EgoL0CnIuz5ryH5NfEmOFi7iFT7z5MNT4scAcXhjemuEsOtbeYKW
	RTdoRAN6Za0PsNN/Dh/VMEuGnwfNvSUU7EM6YQzW1WQuhhBrzEQOMDx5VzcXioByqiva5CNw69c
	R9l+WgAehPfz8ydaXI47U+wNtkkxsXHX8rjzzskVO6uU5jcIGzDdZoRHAU6ut/oLizs5ArgOlwX
	0A84402ZOK1/t6ssC3XIWd7Sk6Up0YgRNfnqIvO7GD/Nv86ZRomqDpX1cMo9ViTQUsjKNVUlS3q
	dMJCk4bwsV1ijplnDgY6H59vnjGQ3/7m1CjY7yiJK7X47mA3XAbfIyTmHJHjBpUGPzOdQGEqCnZ
	kmC0l23vDVoMKn7p95Kw9p4+eXes9zdi32yozQ+jj9lAF4TYbIxHXZ0dyNVecDIHUkNqQUYsG95
	paFYinPTTaPmEc6y2QukCEiMTcFGA+G879w4YVKExcUoIDM+a5hfnY/JytPZiXxLgSt5/L45vqr
	M12+Kovq692QVfTIk11bMKafl0PxY7wWt7Wm76gSAY9YDPEylHy9lzTIqxKcqWaDfkdO3Cta5yE
	yu/zx1oR5+5v8u8kbDdYDcbKvq3tweAjm2HVBZdUG9zZMMAI3dS3UFWKzGbf4Aon+n0gHitXO5E
	q72WiBLijzgOyeSl/OCRxoGFQ==
X-Received: by 2002:a4a:e90b:0:b0:71b:cd75:ea0b with SMTP id 006d021491bc7-71c621cda7fmr5855503eaf.5.1797237754312;
        Mon, 14 Dec 2026 00:42:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:23 -0700
Subject: [PATCH v13 08/12] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner H616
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-8-e5ffcdff34d8@gmail.com>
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
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

The H616 UART has 256-byte transmit and receive FIFOs, but its DesignWare
component parameter register does not report the FIFO depth. Its optional
register layout also differs from the generic DesignWare integration.

Add a specific compatible to identify this fixed configuration, retaining
snps,dw-apb-uart as a fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index e2ca126d58ba..fc1289073241 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -60,6 +60,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun50i-h616-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
               - brcm,bcm21664-dw-apb-uart

-- 
2.53.0

