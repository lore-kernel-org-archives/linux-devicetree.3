Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349469;
	b=kDDsR5OSeRSB7lQedXF5IlVThijhW5MQu0XYzPhmsFVLPYWMOPxVzymMkcB8caHVz1io
	 1ju2wsMsjrLeEZpsN2x/6ElNwfw94VVqCnfhc/wFColoUCr8DC9mZd5SwbUJ7f/GR9gP9
	 NH7v6xFJtSzHFlEzdGgkiECXFJx3T7+DPjGPPFzfj1Ar4UMwrm7D9xYCA+LTX2lq3GTGM
	 A5z+/vmoewQRZxEWn1YhW6HDRxjhYfJ1C+9B71LU5cN6rb+5caAjCvepBx0iUwYXEA+i0
	 +P4lD0h6E1wnvHsM+tzV+ZueBSsOhNls3zZlJRHPH1g/14n+u1ahM4riId4Y2jLxRFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=DONRUAyUSZQOmCjXL4nOVzVVliV9n2/8LdPxhLz8Brw=;
	b=BFUpKv4tak2ZUeJWJV992rQvpweH7Ca7BCByGPmkO29T/NB2WGoAZ3Nbp40BdoYfzSG6
	 GgA5VcfCLEpEndYNxrxZ819vc3uzqyQtfOJ6b+vS/A2dJqSslSG+5ujrMRKLal7qRD84a
	 6PzgfihhS5Rn6PvCzUxVqUdwvPhyc9mIpgLcI3GxRV3UO8npIVsA3uJHnxUCbjIS+3av8
	 a4Pk8jzRtfPJ+pd3WsyWoyDKSleSFWP7+ijyt6rFj8TVGH/3+O0dGBBADv0aeSIF8Z+iI
	 xkfCTKDn9skAD6mJ7MxHTVeodwhKgYtgl2kGHgigrUjcoYyhUIrGtIR3qzvGKIf15wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=f8iJRejm;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88A0F606A6B1
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:44:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88A0F606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=f8iJRejm
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c527383d51eso152619566b.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:44:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349468; x=1797954268; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DONRUAyUSZQOmCjXL4nOVzVVliV9n2/8LdPxhLz8Brw=;
        b=f8iJRejmde4pt6FJs2jWx/RlgRmJVxs9eEmZE8qccx6VR+Pq3MmB32pIF8YgO58vY4
         gYY3RAYpjr0iLv0r+vOpJgaZceP2s26vUp7opdzx1tiQU1RBsoaPns3YV4rcAQBUqn3a
         0YskpvWQcUb/gh53/7t6PZrpcrrxHUTdkd0+e0INwOnscxT0xm0FqX3+cV4rTCFIQq3m
         G5GcfUcpw2HnC7jUZ7n60HlurT/l9IcLdhm6k7NB25GKB80uR/PoVaDqT5YK6Lb/GFnu
         M+VFKpKqswmUTkIAHDT1WVQmg6lGlLyu2hcGf9erjGC2noF7eAq9HkHb4hzOd19EkHWx
         dXPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349468; x=1797954268;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DONRUAyUSZQOmCjXL4nOVzVVliV9n2/8LdPxhLz8Brw=;
        b=1brVXs/0d/nMfUmat53TKTLivuC+SJoelEs+C1WCeZUT8cTzHq7bIeJEzqt/LNSRbp
         hqaMXx0hiQF2jOqlkSig8S/MrX/fRJfsibp8+QksGpWeI5Q61juo92SbGl5hHhAkwYbE
         KOvcEHO6X9UQxhRX/IrMcDWG2VT/3fYzUQLQWqDkJiB/JUiKoXQ0e9UNeTJ82+JU2bxo
         5b0S8VV7mQcIvTWupy28yGfuwIaYIcfkTuD6EVwWZeyLhoylXEbwU7yhN3gKtVM/BlYM
         yTofMuQhTXHPaBUNizrIIzSgaYaBp2sooQzlMG2s0slkNXzHcLlVQz2X6uTaeu30pAXY
         GVVQ==
X-Forwarded-Encrypted: i=1; AL+hErFIhUwsYbLnUlJHzipgOSIpR5SwwD+5VqR/m7WmkYnhjlooRcUIiutHq94Js+Zb9JUXMxUkXPimKhiL@vger.kernel.org
X-Gm-Message-State: APuU4Z9CDrpbum1YnjT44BgdJEmfCT4ROLZFgKlSjn943S4OOAbmlJjL
	93N5dSWwQ4jAqV944HM3wC34RrNZd2TtECtMpBJZwlIygLijukEKyPT/iE3goDWgO50=
X-Gm-Gg: AZFdTZcXCQty81JuZWZuYO7gMvEvY0Cyh53q2Gy+q3TELDvRE7E97jLc0GExAL6tWsK
	BKnP+qeFhrsdU8s8V31yGchMv2JeRwwOiOopPw5C1gf1+OGiOUER7Pwk7yGAH2xVShB1enXlS7w
	OUaBIMhCzh0kFEYatYkd23JOyaat+r477PSKfnHhlDhwEqqON5VL3VWmI0mgu2cokniNUQ+XfOu
	4xEjsmZf5/+FPJ8DNMRw10NSEf5PaOaeJFUjlOexLntxVvPTvt7kO4+5htfXAkqG+8W77l6k1Oo
	sIShHS7pojZeRfRDDY5Sfa+DqTnsz6RUW4ejgcBLK2BdTrHGU7jhb15NZYt5+M1+p8241ejltWP
	j1UDwH8QDbjW+YUqXruPqjKAc3aDN7QohfM8UsrCujNlcuX0CPmPvZ1ouFtqR+veQQB8DuOfxxo
	jNgHc2HWPx88DxAotFvVXGFDJay6hrzXHwyXtqak5ZNv2GyCWHpK2WgrDUqi3CMfYOcKvhl+vDN
	YOwfNLdksRJeYd3HQ2OfoUXNqx+EinkF+oNUWiPW0f6HRyAA/tjciOPy9q/ACWGfgTimJGcIfz+
	q7qNA4PBSSBzSSxQEqNRE68+543d2kPn/iYY4WAlyGdcEqf/gihDrZVRvNDHUBe4qQ3GhJnHaXk
	TR9RH74m7mylgWGfUHppLWKgY6v2MwbzdRmk/Bbw=
X-Received: by 2002:a17:907:7813:b0:c51:369a:4263 with SMTP id a640c23a62f3a-c564b36c68amr185150266b.10.1797349467919;
        Tue, 15 Dec 2026 07:44:27 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:27 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:15 +0000
Subject: [PATCH 05/11] mfd: sec: Add compatibles to s2mpg1x meter cells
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-s2mpg1x-odpm-v1-5-4e28d6b77caf@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
In-Reply-To: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

The meter cells of the S2MPG10 and S2MPG11 are created by name only.
The resulting platform devices have no firmware node, so a driver can
not find the measurement channels described in DT.

Create the cells with their compatible, so that the MFD core assigns
the matching DT child node to them.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/mfd/sec-common.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mfd/sec-common.c b/drivers/mfd/sec-common.c
index f8525645c730..303ef1884bab 100644
--- a/drivers/mfd/sec-common.c
+++ b/drivers/mfd/sec-common.c
@@ -43,7 +43,7 @@ static const struct resource s2mpg10_rtc_resources[] = {
 };
 
 static const struct mfd_cell s2mpg10_devs[] = {
-	MFD_CELL_NAME("s2mpg10-meter"),
+	MFD_CELL_OF("s2mpg10-meter", NULL, NULL, 0, 0, "samsung,s2mpg10-meter"),
 	MFD_CELL_NAME("s2mpg10-regulator"),
 	MFD_CELL_RES("s2mpg10-rtc", s2mpg10_rtc_resources),
 	MFD_CELL_OF("s2mpg10-clk", NULL, NULL, 0, 0, "samsung,s2mpg10-clk"),
@@ -51,7 +51,7 @@ static const struct mfd_cell s2mpg10_devs[] = {
 };
 
 static const struct mfd_cell s2mpg11_devs[] = {
-	MFD_CELL_NAME("s2mpg11-meter"),
+	MFD_CELL_OF("s2mpg11-meter", NULL, NULL, 0, 0, "samsung,s2mpg11-meter"),
 	MFD_CELL_NAME("s2mpg11-regulator"),
 	MFD_CELL_OF("s2mpg11-gpio", NULL, NULL, 0, 0, "samsung,s2mpg11-gpio"),
 };

-- 
2.56.1.987.g2ec0ab4260-goog

