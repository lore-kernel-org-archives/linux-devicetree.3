Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237746;
	b=p1/TDxhKKffnftU4s8U4bhyIIGxFYQYgwRZkYnVflRaIWei4DMhJAD00tcti0wyDf9Sz
	 yps6dHV7wtJ/G0tMHSi0ossYU5WINQUKZIjRRAT7BsgJR4LAJVAxqdyWaM9xbJqDWwqHy
	 MHDZ+CAYpHtSDvYKVUsnNz7dLE9XJCKfQ05F6KbVV79M+LFvnHUjsfiWWjVF7UvdfYT6C
	 W1GHiTLCa41a0n1MmaT5jlNjmwLFPtHQH72zNREO5Vj7vuekQm/OcOXdJMITFLMd+RXDC
	 p2c5ku4QHZexkcl861wHYTc3B2MtUjPaWwt981SjeerDt3T4i6TGXWtlWlBPGPjB+Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cd7v0qpF6tzafvJoffaEcuBfB9V7eEc1aMmoGEIb4qY=;
	b=JMI5QM8E4gZcRgp6a08FNGVfTfpVQyTAVdNrSJIcdX/84UGvtPbwO8hPmAoKP//MoNeU
	 hhdwizDLlG2kRwErMNhD6rm0cipBPzxXxTIRUtbrRLZhOUwa1GXMpa35dkA6rvDi+tkhV
	 MrU2hzv0M2cK6MYKaH/tUujTt0KiNNUEEt5VNuMYgLCTtB1prI1/KPbpcn46FG1Z6hH3s
	 r5onTJQYp4ow5XXgc3dfzF44Qstupri0A/uG7MC2Jp84/1nfr6pMupXyPy0TPtGAPHjwj
	 XzozR+ifnIlNcbfoO7/LRS/52Z786pzYXOkll62vwiVYyupq3ZKsau0M32ZpoVH1l/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=odmyD4Vz;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A701606A331
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 08:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A701606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=odmyD4Vz
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71af0656bedso1832859eaf.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 00:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237745; x=1797842545; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cd7v0qpF6tzafvJoffaEcuBfB9V7eEc1aMmoGEIb4qY=;
        b=odmyD4VzFL1N1lCxtlNYdqyVzStVdP+N7JuqZ13lB9sy6xg4meY2AMH6NMaxPo+UFu
         pj1npUuJgbRwR6dNPzoh44eM8vkGf6KakNxFL77eLKTzBSXun+uxkLUyqi+dufd8ZuWN
         ko682OLIlidB49QTJtRl9qEDGp7fxvFeH1tZpmxI+CFbVsciFuu6k98YTuO59UoG8j7t
         nyCHTKUiv0QgS9zpk2k1zpT4niWM9X838xegRJseAsXkG1YycZFG/cEt4quW5d9If+AJ
         eSYNiC0gpz2X8nzRESe97Au8Ex0e/l6ZEHMHT6P9Hevg00eui+ux3YYMopfHz7KSXWCK
         Dk+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237745; x=1797842545;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cd7v0qpF6tzafvJoffaEcuBfB9V7eEc1aMmoGEIb4qY=;
        b=bXb61z0vAt38PR5Y7qVNbuqObIxOpF3SvxkX7hbRibRTPxJ2aUk9FTtbEZAZ6n9D06
         RdxQma0a0gqEzEhfvIakhCa9q2DXZEQXZDm0Lk7EkN06TRDh7I34j2m3CfNOU/9topl/
         K3yObUAm1sU/UIqNUAVgdkpc6iXxOqT5vTpPPCr5faLn0UJW6g/Ko8qp+GLy8wth16Oi
         LrwZ2t+a4OxoutR7aAO2yI0G1tHVu0nGm4Uc28RXknHoAZAPU02CKRfUqUUdFHY7hmBD
         +v5Z90ivvRb83/KZ3AsNXps0BOuTEaA0dadmlUmoih8EgjmO0xYY4algeroIVGYdDzlh
         2+jw==
X-Forwarded-Encrypted: i=1; AL+hErFqsag+q9Oqb6appT9NUNuhi5/etnFJxNqO++1h2x6aevDyD4HTZFYTPVME7mdoZY3I3CyjPSMT9qyu@vger.kernel.org
X-Gm-Message-State: APuU4Z/eXes+B9RP0lBH2YGW3QQY1i3PvH1bygHL62kLpIfX6DWrQWh8
	sHV9UhOv+WuHYexSrCYcTLl+pvzP+NVGqo75KuftxCs5ZuyckTZAeNdG
X-Gm-Gg: AZFdTZfe0/4srBWRqbhHmJ1kznw7LFCtP2I04x1ZERc4zlHwXfT8MTHp7mMWRYbUULf
	fth2HDgVUIKyFbF5hZn8CG7lIRSX8LVLoq/n9Xy64hvivxpqSBenszuW767gZBG06Qs9oH0M23j
	NKZuO2Hbd+X+3qO+N5qezLt1jD2hSIEy6Kpr7/ESYAAV3l7kVsMhcPeV1VLupNQIpFKS4oVqxGt
	+PDFp6KnHI3Obhbz4t1JKMqm1FoIYSp2vd6q7/wEVYS04rD5vfDaoLJ720mo02Osf6SmFtl0yet
	H9BN3Sp+cMzLougtEPST3dxwqVDSdlOPDnh4thpGAjbsdNpgNYBjEf6OTLOE9xcwBwbj+f0dPPD
	GM7LbnjpyWLbpr20AQHDwfSBMHT2ESXsmJwAWLDAFvAF49P49grT4kWe/225ZXwvpMukFI6U6PB
	qlkBdHy0tIIPDWYiNHS8Fe1LtXGw2nNkSenPMdNmzLaFwzL5/eI6+EpVStkqhjW8LmQNJVYZScU
	OJkPTYS0gwvgREXdQYRQVUJyQvxim3UjHRVD7IiPovBrC7G7UWaaFa9T2grBG8AZ28eEwCy3xsU
	m6rYgfKtJ7D4z2fQy6ZgvCGxqu8oSpRWaADGU1xCk+E2WfdGe/pHbUOgMEYIxEXSmknbT/Mdi/f
	adm1T5eUduLTUHvmDQbsAHcIrz/gNnZ4xBupzlcL9KyRzIj+RhSnomyTcJcMOhg4fqo5am4OKse
	i+cM/BUhiVXimrhCLWVLQVusHrsJ4+IX2c5fkFC0JWHImnssPtUImuc5/OTkIbNGx8Y+PpMwDqN
	QkI
X-Received: by 2002:a05:6820:1ca9:b0:71b:cfa4:c1c8 with SMTP id 006d021491bc7-71c5fb845c4mr6911301eaf.38.1797237745151;
        Mon, 14 Dec 2026 00:42:25 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:24 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:16 -0700
Subject: [PATCH v13 01/12] serial: 8250: stop at the first unused RX
 trigger entry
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-1-e5ffcdff34d8@gmail.com>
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

Writing 4 or more to rx_trig_bytes on an Airoha AN7581 HSUART
succeeds, but reading the value back returns -EOPNOTSUPP.

The HSUART table defines only the 1-byte and 4-byte thresholds. The
search skips over the two trailing zero entries and falls back to
UART_FCR_R_TRIG_11. The getter rejects this encoding because its
table entry is zero.

Stop the search at the first zero entry so requests for 4 bytes or
more select UART_FCR_R_TRIG_01, the 4-byte trigger.

Fixes: 92a8133c44de ("serial: 8250: Add Airoha SoC UART and HSUART support")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_port.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 462441237a90..0d7ffdedf339 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2993,7 +2993,8 @@ static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, unsigned char bytes)
 		return -EOPNOTSUPP;
 
 	for (i = 1; i < UART_FCR_R_TRIG_MAX_STATE; i++) {
-		if (bytes < conf_type->rxtrig_bytes[i])
+		if (!conf_type->rxtrig_bytes[i] ||
+		    bytes < conf_type->rxtrig_bytes[i])
 			/* Use the nearest lower value */
 			return (--i) << UART_FCR_R_TRIG_SHIFT;
 	}

-- 
2.53.0

