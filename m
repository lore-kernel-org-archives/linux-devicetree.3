Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894642;
	b=q+uZUxiQ1/4RyM88UUnZYtM6qy9l2k3bzer2eRkzkrrWgIoRAL6jY1opBdLP6KvKbq8a
	 PkTSJm6nTG8x4MEBpJW1hlxzsPi7yzJYhbUh4Wl+SEAmPZCaxR/cpmjdiAQtgu4r8Vb9x
	 CO1gR9bzhsfJR9CP+nXi725/OkSk+LJX4EWAaQ9J0mbJOJCgGIuG8xjlwzPXoSCDGA3td
	 GGIPTQE4xNNYYL0DIQGs4k2j/W2AWFFzMNhM595XFBT2qAHY+Y8o6grYSCOp7kruy49zU
	 Q0j9apFMhb51osi68JagBDgRB+Q6RIu1k+xcLcrrCeZrfjfkUhalpbd9V89mucXcPAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
	b=BKOSbaGgv0DwktrXvac6AGuaEAnOPitR8p1yZ3zKZLRi1tk7zhV21eurftdmiN34jndR
	 dX7YodY9J72yuT+9QhJrwgJCUCho60vbukhQQrQhvnEoFaXpM0K8hhUdG98QDpTrhTE4q
	 p5G7LKiWnm1M4oFUIfQxNSIilvbqtBLWVIG4cuRKSFr9y1Oo9SBXzEhtFy1/LUo2Af78f
	 iswzcAoqNBg7+pFiRhHry+s/sjwqRSv6kIjllXB6fIu9aeBtE0cmpZZV0UmNY9JaL9dMT
	 VWZsXNQsX1GyRPSCQOYiiGm16xSA2i/TIUiYcSJTP1PG4Y0y6beya3ZihY81mOZ087w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LeoQOuBd;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 537DB60A2613
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 09:24:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 537DB60A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LeoQOuBd
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-86156cf8a7eso549571a34.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 01:24:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894641; x=1797499441; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=LeoQOuBdwC6ksUYnuq7BgWboT3arMJ5cqr3L+tpmYHB1xZyJD8UW9MCwH0085lU/4J
         jSHjV1+V1wBUhrnZVjDl9lEZzx/0Vs1YuLmk1oAZT2upQgB2Ks2hdnZuF22V8koBz+fv
         Sk9JF1/L7+0lOwkGdgWjny/H8MBgx2E7IaaHk2iD9Ip8iDdT4J+DMA+CAQiBv3CP6EK3
         z+7g21d0cHvw+2uMyNolB1CEfrWhAsn6wcafCPrDoLw5qLW5uNEIY2UHiv5A08JQB9k8
         bHNc43GnxJ6p52WPmhozh8iyuJpVQZVa36DgU1KMwyHuk/ls68buj+TN082lB+ZCZmzz
         itcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894641; x=1797499441;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=FOhj1gm9u1b/+PIiHq0f3qq8RbJIFz4wS6ri5fQkr0JDeoiRF/XJl4EgSfPK0LGWLI
         gQtGYjyKuRpvVCgaoToFO8yAH1iPTuX4o9YPS6+gePz4rm9xsv2aQltFCY+++6u+OUrO
         IghZntqaVTdAbPh7OX9Owr86wx1vlkrGR5uHKvSJ74yEoQKMlDjyg6FyiB6YQA1KUm8J
         tjv5Qsld7fWaeGLMQiq1Qrb236JkIfyjaLEopB/pJb6CS1n/+mqC5JY54wS4s+CZymDv
         oYDshsA++x2dXnkQuDDT784yW4DM5vK1WxEoPsO86unbhyFmVq5PSI0rJp3ecDYMo34n
         owEA==
X-Forwarded-Encrypted: i=1; AL+hErFumL4p98zIhfwsL58DckgGF2P1u1MSutw4J14yaDKxriAXe+vnGY64HfRLh2z9KQr/ZABvzefZHn/Y@vger.kernel.org
X-Gm-Message-State: APuU4Z+2KIzQG7IQQbkdp9rAjNFiztbvArFQa9+VJrsk1ps76MhimUos
	t3tUv1X9cNzAQnYlGxnatB2BBrVOvLI/2P5JMYv0GFKjELWRMa/BZICt
X-Gm-Gg: AZFdTZd7BisStabHZTE03OOJy1tUm9GYj3F6Vg4BIqI0fsDIjYoeUW+lIvN/2y4M1MW
	02/aHdQjYsKqcTXCL+DhYjFC3iyLk9GqUc8r2ywEk11DYcItbVp0xs5IUdfvVbfWsrdtusnlif6
	6pYM/18Q+k4OERUZACzCum2loNcF/YghI7rN4E00TJF5euE0LGZ2fcEB0j6sxwigDM9nG7NA0ws
	Z3SpqvlO75rrjmKkAN8fgyG70NzD5HYiwPDPiewU0RPyvTjUeljT3WxRDrrKyh89FSStf5pFayu
	5GESWolUeNvj+BQWRPrYYaIN9YTha4Ex4Xg0tACNd04kCnN6Dhg2Ngn2Acm56PPkuI3uPa9CI1L
	s9lD+lNGoyFPDgBDhhHJ94CsLkibJd7lEEOlbAElXOTZAWjrVm99YAx1BWt8DaUovwapmjjc/E6
	PmSlKSr8SINzQ2ljrgFqiBmKNcY0F2zMOej/pjFjxg6nR+30LYaPQjyXS8uWPqeyO1/sB/f74aM
	nr3fDJcNYqcjS27pQBzco2wtjNUt7eM9Zyy6heXppU9lQLWZR9wZtZURDXVjX7TFbGMLbvLloT4
	w6Ye0W20dwrQz0R5v8fGHFyT2wLq3mB+DzocUglaZKqRxeMWH4Wmic3MGQ75Y8TMYpC6FzKosC7
	xp5qCjhqlmu2hTlcAvS3QjrfdXkuNzm+fx9BB5gjsy06CMYhRcdLIxStWMv7YJTDG1WgMzV86ge
	j2VHSTXhjqIwvq15TxE/P1eTt/lajdm7WELcpmWkSEfkZkFe3n3Uf/3E0oopsStipTzNvbkOPqj
	sQ=
X-Received: by 2002:a05:6830:4c0d:b0:864:4c59:b0b0 with SMTP id 46e09a7af769-8644c59b106mr1434596a34.10.1796894641350;
        Thu, 10 Dec 2026 01:24:01 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.24.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:24:00 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:08 -0700
Subject: [PATCH v11 09/11] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner A523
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-9-fe3dc3b3570c@gmail.com>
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
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

The A523 UART integration has different FIFO depths across its controllers
and reports each controller's depth in the FIFO Clock Control register.
The receive thresholds follow the standard DesignWare FIFO-relative
mapping, while the optional-register layout differs from the generic
DesignWare integration.

Add a compatible for this integration, also used by A527 and T527, with
snps,dw-apb-uart as a fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index fc1289073241..ea6ce99178e3 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -61,6 +61,7 @@ properties:
       - items:
           - enum:
               - allwinner,sun50i-h616-uart
+              - allwinner,sun55i-a523-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
               - brcm,bcm21664-dw-apb-uart

-- 
2.53.0

