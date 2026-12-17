Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546852;
	b=eTiWeHNZZRRHn4j0IbFst4qQl1ls9PtYCmt5etwzbpqb5IE+2dtr3r5MMEWF++MQV3Pi
	 3ZCA9i6HtQZBjpN9GIl3mk3VpOlvFOJybpm2EULHKIXh2E9SPsQsHGdFuXu727hhFqbFL
	 8F9sz82xn0I2qlnnExDBK/H2v7I8MbPw+9TPouWxdesoAqYKMILsFInmAd3RWFNf3/nkv
	 NeOdZCJ3kzCCYe9NmYB4bMz6sAYOwlIr1mzteeljrafUh3DNEhMN2V40hkH9sV6vNDp05
	 jJ4W0x0L/RtoFTsJUqX+FVuWbKI12NfF6iTDTTzfgf+BkxsaRxbXsx+FI3F3aF49JqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=+9u3z18JBWHTaZdMFV44obS1Wa7EPdee15+E2BN0FXU=;
	b=IRUassf+dDhYGUmUrH57YeirARzcJmt3aZ1xa36DayodHVHYctNSNpnhC5Q4mKeIxYzs
	 KKOgv0Gqn/Kd5WlNDk3mQMecVkXGK2SbEouu5ZrLOyevHySh2Qcybd9rWul4Oe96vRyhL
	 Y2p8EROq+mdE35rLQlL4xdKMkXk1jYu+WvGiT+xQKbWSG1t/WhprjWZgIXCw+de36M95y
	 UfSMK5KAjYVDkKRZvK9yI6FdDUDKgnFRgdvDjprSDKC0GE/ahh7tw5dxchljqqt9PZKRR
	 NYdWmN7xJKxmT62ADiIH2QAoun+gegp7cKNHdn8ajXlV3nDI8ev8iq3/hqtb+1JLd4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="cEg/YwkG";
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 348DC606A69D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 348DC606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cEg/YwkG
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c516a192844so202926266b.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:34:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546850; x=1798151650; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+9u3z18JBWHTaZdMFV44obS1Wa7EPdee15+E2BN0FXU=;
        b=cEg/YwkGa9jn9BkHZYVB4wWKSs6eYIW69cOevItbH1UI66GYyP7zLuI0vc3bLyFi7X
         +m0qfJ09rMWM5LWzxQ+bSZdcwooRno6DgQnVlNbee7cTiZ40uCgC8y1DxNPxla0smPEc
         k/cUj8IIxViTuODnAux6p8/J2RgGmlamXuQKlo3VbIGhnkzBP0rMNTrTVQAyUkL6l8yL
         bm/J2zHDIb/3dQ3s7pUiKCV8PgSnwt99avyz6y7mfIbwRnsp35E4tTqgZ93sFAmtD2Nu
         QbS6wuxW2O/mPnIqoMmEjkWOYU+Y5U93Ysav4AqUnUTRLBoIl/WBQpblq1lRtzD9k+eB
         cltg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546850; x=1798151650;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+9u3z18JBWHTaZdMFV44obS1Wa7EPdee15+E2BN0FXU=;
        b=0e/TTPbdmUI9mi05MMw/nCAa43FRJhECT9ggs3NbP6SRR3ZnOzdzJGYC3CJ3qG546y
         yFScz8Y0H3x63Ze+zPG72cWeV/WHe9goN3KR0AJDA8qjCBz+7Uc/iwZ2mYDz/fL24Yfc
         xCrXD+lzEZ6phf2jn34/2FX1MxwKa5CBT5omP8xirERbMh7eLFjeZCDL5/cad4B+HGQk
         U4jpa56qZLrb519o9sXmjT+hhmqLHG/03p4Mbu7KpUIrlhF/9hyFKcKAocVwAgbskUyu
         w+FMHJycnJRtDw5hjtY57eEQLR6hEcqPq0QPuE58+IwfBeJ9OEcvjjcEDER1ulT4tU+v
         7DZQ==
X-Forwarded-Encrypted: i=1; AL+hErFN/MefSna7Ec5S4NP/eN+hudA33txbEyLBMFlAkX6zrkD6r7YUSW1uI5TX/lbW2a1rWPZEBSyijd5d@vger.kernel.org
X-Gm-Message-State: AB4q+uFGHMg5V3oHHcORBWvdhz3NaoR2XOWYmra4oo41QoKnihrkEDxL
	g5q296u2Kt1QTObJQ7IMC0GQUP8UxR2afYGXRVQufsgW0FjCtgUcbA0oFD5iALdFdYU=
X-Gm-Gg: AZFdTZdFBUDG2PoN+AsFMPteYYbonnOs7bh2wx4BV/Pn9zPlquwUtr5GT1F4gjPL55+
	Pb6YKeLWgGNx6GmZVOQG8PKJv1lNssT2bmfJqQc4XR5XYmIVxCkJD1/9hUe0j539PjRUSi7sesR
	im2+088ufsJDRkD1wTBqn/JWNqphSlPJh/whTS9DP/OTSprUlRYqRA+DFrv0EIpjX9hX46btxDw
	NMDVDeWf5voPrW0tkx7QOe1/hgbYg1c8qZ5bi+8O9FLQDWUZ/EbIYq7bYk3r1eTVReP1AeSgr9K
	yPIsxWbbgJ22pT74Os4d5wlgntdNhvFw/4nIPoWWwwMV3u7LJpZ+4nd2Trw41wgO2tpHWCUpDfe
	pl5m2V96gy3CZSQsxH0LUs2CjUhIQN6q54yMr063AFF9ldvEVS0L/icuA76uDZ12qyPsb/5AG+T
	ojAmyt+ez0ERNWKeJjASIlPWg5+e8WEs2Ev8zVFgVEAocXg2z1S1HIiMcXyap0N1TPY9tw6nD36
	eaee9+Xm0uPZBOnvWZGSPqxDXgEEa8PmD0scfIfjHUi3dHi8IuHyVJXqIy+G9p1wre7kaX9oAQv
	I4MU7DBoxXiAPeqdY+C6cmzV1bYWXsbFtIipFf6d+Y6YgZ4I9d27TnXE2tZgg8jK4M7mQZxtnpX
	OzUd7zce68VDu+B2BfV+ZtM27AlGko80budXsAr8=
X-Received: by 2002:a17:906:4796:b0:c56:9055:25d7 with SMTP id a640c23a62f3a-c56bf84189dmr12718866b.15.1797546849684;
        Thu, 17 Dec 2026 14:34:09 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:09 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:05 +0000
Subject: [PATCH v2 04/18] mfd: sec: Add compatibles to s2mpg1x meter cells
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
Message-Id: <20261217-s2mpg1x-odpm-v2-4-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

The meter cells of the S2MPG10 and S2MPG11 are created by name only.
The resulting platform devices have no firmware node, so a driver cannot
find the measurement channels described in DT.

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
2.98.0.rc1.299.g237ac43ce3-goog

