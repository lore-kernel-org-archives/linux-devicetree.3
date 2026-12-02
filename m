Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232651;
	b=Fvg3BwhZ/sbcgzkpWtkpaGRi0K72aA43Fzvb+oHM1x+D9kxxx1qctCNUmRe6OiPG1TQf
	 9ygNjW+phBfFx/8F5axgnjQNnTzxN05wucCY/T+jeeetJwzLWXgkTfWAckdePinXCrqYh
	 zxJdU11FxOSj3fo+5M+JcVz27SSplZuZ7RcwDjY95pslsyeT7BrAwbki7talo0mtWXkkQ
	 y7hjpKUqJuIR0IgsDiwxhkvg23fRDjhqwpKsxle9gpbyz2BnrCfcd/GcDJ4nPrJDlcGoQ
	 K9ENhTc9oFOXsmlEjb30qOAHpvsssY/ViNEQ8iT9icJ1X6RG4+zB1r85VcZBZTupjNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232651;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=/0et2JsKz7jiP9EPMX2uKqAq6Yie2Cu7dYuspfkSzko=;
	b=P0bPJOeno/sUiGIo0zg6SSZs+jMHxFD4+Magcrf/h1bmHEngo5PBgi+qEKXQHgf/TVBP
	 8M+ebtsBL6j+1tEC7tXDrzW9jLuHTRMgX67Ceo6YC/2WnyzaM1CjJLpc43PsAi6jDKBch
	 jpm3zlfnm6TXi9WZMgsN1tPbfHubd8bV0XpGz+CAvNdWdlp/Djs3VpkUhdkdRMiKhd/GN
	 rs7eL5pHxUPqcAqjvcpahB+rlTvggpK2nGFYKqT3liZ8jDdXbFRL1CLJVOXA96iT973E5
	 SeD9WIB9daq9QZy0anD9jCiEBbXTr3zUcaiQb8RZPE7EjL0v2b52eHMJ4xUD6NoU9kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrispinetinega.com;
	spf=pass smtp.mailfrom=chrispinetinega.com;
	dkim=pass header.d=chrispinetinega.com header.i=@chrispinetinega.com header.a=rsa-sha256 header.s=default header.b=d3AGlCyx;
	arc=none smtp.remote-ip=198.54.127.153
Received: from out-2z4y-a153.jellyfish.systems (out-2z4y-a153.jellyfish.systems [198.54.127.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A80E4606A327
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 17:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A80E4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chrispinetinega.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrispinetinega.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=chrispinetinega.com header.i=@chrispinetinega.com header.a=rsa-sha256 header.s=default header.b=d3AGlCyx
Received: from mail.privateemail.com (unknown [62.8.90.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.privateemail.com (Postfix) with ESMTPSA id 4jflBx0jsqz8sWW;
	Wed, 02 Dec 2026 17:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chrispinetinega.com;
	s=default; t=1796232627;
	bh=/0et2JsKz7jiP9EPMX2uKqAq6Yie2Cu7dYuspfkSzko=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=d3AGlCyx4WpTfsNY5nDSvFmcGFw1pCCr041WdCADLWHB2SHnM62mv6zyfu12zeRQd
	 AbUqgRh2LkcYeeexoplE6ixITwIIZrKDt39iANurLoBAq+c9MhcI0zHWqkjeeh9j78
	 /iR7Oz4lYi69nydGzLZ19PtvSqi4jb38RPCA1a7fG89rGQ9shKRv4OrL1Se+baNPUK
	 o7pXlmqOLPi306df4hJFae6+mcZCtkNERUmfDjuJSt5aAQL+ZFu8VHl5sv+4y1PqWa
	 OlR7f5l+Nne0CcCX6I3DTnt8rfw2B9TfpZLSm62etF3j1GQdo8KFC6/mZOw05aytR8
	 kx/5qGhNljoJw==
From: Chrispine Tinega <dev@chrispinetinega.com>
To: Lee Jones <lee@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	Jerome Neanne <jerome.neanne@baylibre.com>,
	Markus Schneider-Pargmann <msp@baylibre.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-omap@vger.kernel.org,
	mfd@lists.linux.dev,
	Chrispine Tinega <dev@chrispinetinega.com>
Subject: [PATCH v3 1/3] mfd: tps65219: Correct the MASK_EFFECT field of MASK_CONFIG
Date: Wed,  2 Dec 2026 20:29:33 +0300
Message-ID: <20261202172935.1641341-2-dev@chrispinetinega.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202172935.1641341-1-dev@chrispinetinega.com>
References: <20261202172935.1641341-1-dev@chrispinetinega.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Envelope-From: dev@chrispinetinega.com

MASK_EFFECT is bits 6:5 of MASK_CONFIG (0x25), per table 7-46 of the
TPS65219 datasheet (SLVSGA0D). Bits 2:1 are the warm masks of sensors 1
and 2. Nothing uses the macro yet, so nothing has written the wrong bits.

Fixes: 74c17a0a49a6 ("mfd: tps65219: Add driver for TI TPS65219 PMIC")
Signed-off-by: Chrispine Tinega <dev@chrispinetinega.com>
---
Changes in v3:
- None.

Changes in v2:
- Add the Fixes: tag. (Sashiko)

 include/linux/mfd/tps65219.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/mfd/tps65219.h b/include/linux/mfd/tps65219.h
index 3abf937191d0..5a6be84e2c44 100644
--- a/include/linux/mfd/tps65219.h
+++ b/include/linux/mfd/tps65219.h
@@ -198,7 +198,7 @@ enum pmic_id {
 /* MASK Config */
 // SENSOR_N_WARM_MASK already defined in Thermal
 #define TPS65219_REG_MASK_INT_FOR_RV_MASK		BIT(4)
-#define TPS65219_REG_MASK_EFFECT_MASK			GENMASK(2, 1)
+#define TPS65219_REG_MASK_EFFECT_MASK			GENMASK(6, 5)
 #define TPS65219_REG_MASK_INT_FOR_PB_MASK		BIT(7)
 /* UnderVoltage - Short to GND - OverCurrent*/
 /* LDO3-4: only for TPS65219*/
-- 
2.53.0

