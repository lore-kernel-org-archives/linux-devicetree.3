Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742147;
	b=5SnkjofvDgOt1RjvdafLhPXowNCaRDxBEwc6gMZZg3ahAmzSUsampzJdI7elZBm76z1y
	 ALPm83nifQnu/oLxFfpdc75lrudw7Hw0YI7uqWZgLWeW/ciDZ5D2Vb2T5voBQGX+/xPhQ
	 RVb2WnK1ygm/zc7P7Amz/jqRRG8JHbwfLiTlFBChZPWfwW+0XifASQiwNUybFWUHbIxu3
	 4xMoudF1d13wqAIUavhprnIqahCrF91BeY++R9RBAS+yvtxVqcON9ua4pf8vt8G1OzNu5
	 glywyou2GvZ3HuaYfVHQrQimCn8ETJIkfLjbtyQl2At5xGngtOkTs17qq1912SCjLyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OqQ5LJaIt83O2fHnqlFjd8zjSL3eNgM4XbEux3UM9wg=;
	b=LeAIFpMXsWHDC9MO05r1HFV2qgN9Ed5JFjrnv4huroRXrgIcU+fA33xXc+SZnTloXS+0
	 P+MaDJsnAJy/84Pz3qJfdRNjn9Q87XgyYFITtMp5PUlaIxXMYMzg5sesA44qV7bkF+HEk
	 is9x+MXfQ+JsQ6G/ydTDZOcE0iwDBBPu8gH9nGFbJYo2zaLHk2ODqNEHtjc3xsK+E65NL
	 eCUOWn6zRXIKVhUuP6B5EKzTeKB5Br0DNUBJn3EB6IRzxbw3+rZb2RUlJ7j9GQHC87cI3
	 eCHXGJIm0jnsu/+Uq9ijRQkUuLu6eZ3fvNz6Gex7feyEeTDyxu7xbE7GLs7cKIVPI8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="psB/WIe3";
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B09E606A68B
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 15:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B09E606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=psB/WIe3
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so2267033a91.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 07:02:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742147; x=1797346947; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OqQ5LJaIt83O2fHnqlFjd8zjSL3eNgM4XbEux3UM9wg=;
        b=psB/WIe3QQ8Xusz17vkUdr89JpwjweyEFWKAaqUueZoFaOVOwHU9SXaRrL9vZm4aEF
         dCmvEA9KV44aSgAdpky1M/28jgTdnCD9Cku3qrPXShH4L65IpOG75fBd4ffY2wM8OlsQ
         iq++Puci/vOvq1ryKsuAzH/d96njUSTEX328X1hz1zlB9wufn/6JZKc/9ZMq1zecda0w
         wgbEWtFqoHvcEYhshNFJ+73tJFFGVmmbPPsFzL11Et0x2m9YG8nA+xZgKopLZVfROwpa
         tOgEhhWDIOo5rRsq7e9vf2wpeaYJN+fu5S1uJhL1wzMGaTucbpIXgi2q6OtLTqfg/mP9
         /sQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742147; x=1797346947;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OqQ5LJaIt83O2fHnqlFjd8zjSL3eNgM4XbEux3UM9wg=;
        b=CqoMOPY09K+mvpzUovIPMYKr0FR3WjqCqc/ZMdPZa8G5VycBjWHbvSALJOABR1rGoX
         hrgSfcSIZio9vapr6V6AbcTq643+3gtZfHLcvi4wG2QRPOq6y2Gs31z8/IjjzKibaotW
         iIFFk405HUVlMI32kmMY3I3cg1CQdZBzyM0tuOiH6yb5mCup9c4rE2c7XZzNIX/5yegm
         4dKa7vJWFDkvXAj74FDQTePd1YC7CZ81LuAEGZYRPzzJIh0N5MZRaVpkgy4vyvU3tQjJ
         7hD65wn1Qcjg8l8Zo2BQ4Kfn7cQQp99cj7OrH9mrYYt22M6OXB+yriR+F20HJpg5zlXt
         iXzw==
X-Forwarded-Encrypted: i=1; AL+hErF2RPDL8LVQRPc6QOvEQXmMjSRLAr8lcg+WQHWVqUXkwTe4oYYjmatGyuVCQKJPiQDI+ssoiH/Cs6QA@vger.kernel.org
X-Gm-Message-State: AB4q+uHOgjpFgd/jvscx2K7ATa3MQORlu2ZVyxR/pRAI7GZFqvn++1Mk
	AHpngvlWa5p4+WwvF98dFd0DJSH9u83iwyA6y2Fl1EW9Pk3W8CVBbwRe
X-Gm-Gg: AZFdTZe+7VlR5iOyV2sE+PCz+NdoeAapz/BMpVqUnZxIt7PIrX2dZhHW+PDPhkDjjJs
	aPbWPNRF073icuxiWHgWAafG0FG7Z/OSXqrNrHXoNjaWKIz5nE1pQPkLMb75Hy0+F481v2MPgYF
	FgC60sK4idj5d39f/O9HPfGQT9m7VCqIGQpxTHVe2t7YYLc1vHh0Te0EeuAUw1PtQQygf8nJrgb
	hm7I7kSBaqAZfGzWEZnaxAkU1nuQXrteXm8y+19VF3HvszZ9jAIBcgZUJUbOwMYNT1O1wJaaNRE
	ioPMOiTIc971hVTNN5phxNvRKGZDMU66q5PK5FcA+M/xB799b3Op1qgGLPmqrxIA6rdee8KquFl
	vndJSDiQbw04ueoYYi70bKw16jmoI+Ggjl0x/Tn0b5NsDa+puJ3x7usi0RXMubidNRO0twhll3m
	ewL/j9fdzRi6SNLihMZBfVN4qC9zeZYOhn0f9U1zVCgZkE+NSZTFc34j/oUOpPAenMwimL7kwcv
	cObBG9k8WDQT42VUPJTPAdk7jfwzmcQYsvcS8y2ZY3UWZdkGGAG/EhU8pn05fbu/ogCsGG3ch5Y
	udQbOq/jv0TqyysQLgDn2/04qupBo1pySL3xhJsd1f0Js+EYIsVcOTpwrYgu6ozNqCHTZz6NOwR
	/cBIzm6aK8Wf8xN/W1A==
X-Received: by 2002:a17:90b:55c8:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b5e064f801mr11234617a91.56.1796742146374;
        Tue, 08 Dec 2026 07:02:26 -0800 (PST)
Received: from arch.localdomain (ec2-18-167-237-78.ap-east-1.compute.amazonaws.com. [18.167.237.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f10994asm8117784b3a.7.2026.12.08.07.02.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:02:25 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 7/8] power: supply: bq257xx: Add platform device ID table
Date: Tue,  8 Dec 2026 23:01:45 +0800
Message-ID: <20261208150146.591931-8-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208150146.591931-1-jerrysteve1101@gmail.com>
References: <20261208150146.591931-1-jerrysteve1101@gmail.com>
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

The bq257xx MFD core registers the charger sub-device as a platform
device using MFD_CELL_NAME(), so udev reports a "platform:<name>"
modalias. Add a platform_device_id table with MODULE_DEVICE_TABLE() so
the driver is auto-loaded when the parent MFD device probes.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/power/supply/bq257xx_charger.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/power/supply/bq257xx_charger.c b/drivers/power/supply/bq257xx_charger.c
index 373e1c8dccb1..81448b565a1b 100644
--- a/drivers/power/supply/bq257xx_charger.c
+++ b/drivers/power/supply/bq257xx_charger.c
@@ -1351,12 +1351,19 @@ static void bq257xx_charger_shutdown(struct platform_device *pdev)
 	pdata->chip->bq257xx_hw_shutdown(pdata);
 }
 
+static const struct platform_device_id bq257xx_chg_id[] = {
+	{ .name = "bq257xx-charger" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, bq257xx_chg_id);
+
 static struct platform_driver bq257xx_chg_driver = {
 	.driver = {
 		.name = "bq257xx-charger",
 	},
 	.probe = bq257xx_charger_probe,
 	.shutdown = bq257xx_charger_shutdown,
+	.id_table = bq257xx_chg_id,
 };
 module_platform_driver(bq257xx_chg_driver);
 
