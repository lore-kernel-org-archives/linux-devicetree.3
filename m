Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798558062;
	b=IO71nOr24c1XkHbPxXCfMNoyx6jEsADobF4QC12dijcCljW+/IVy/WYi3O2t7uj8jlLR
	 Ypeakoz6it3jbsBNcpULIJqX0pRTlnrNM/UqfnWpfAwLdmHNzf0aY59mQm1WTolOmV6vw
	 V3ENL9dgJ65KtG48MRETKeDLIE46sOGOI+g2CLgqXqPhTrm8+c/wvCUcmWVlbV4G1TUH1
	 jMT3zlELCdQJtL2PGyRWg6zdv++nlC9ZpT0t1rEzDxBtcquiTnWn9Glq2EFn08lYqcaXd
	 2ZzmGppP7tXpHJsf1REw3OuVhbwOCkILX+pS7imkGTVUWvOx+5L1XX05qRErPsAesAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=52tdLH1YpFTlo7cnHi0C0T0I14c1vmh1o3skDzkdnX8=;
	b=FU29CX+5jOnj3ANp9FyprZNAW8JufxTaj4oKVuw3ioGci8FePpLAAjyKSQqhI1Qxu6pn
	 oPoTHiLqbWKB4fzvU1PGEbCM6F/QBLOkqHqa9IHd7NaLq6hEgYm260zI09Js1ENsKAXGn
	 XxYXz70jYD4FoTcG5ch02rsLAUZgzssWxSilT4qgBShNhJ4iW3B4QEVTKTe0KWgX9oBID
	 EX8DcISOm1YogvByG1deeVSf3hik4zNzvJT4B8S3l1z0DAYUXE/EU9r57b4ETtvWqE6WG
	 Kbnx+sYJkEEU0uQjeTnshWAqPZtzyTJA4iYSFf7cTy4q5wstnEAkdR+7jgbHjkdb1+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=myXyN66s;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF121606A684
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 15:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF121606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=myXyN66s
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bf3f0d44e6so4080605e9.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 07:27:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798558060; x=1799162860; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=52tdLH1YpFTlo7cnHi0C0T0I14c1vmh1o3skDzkdnX8=;
        b=myXyN66ssB51t3GZ02jnh9qg+cp4kV866XBZ5bX47asTAH5FSHbA9AT1AwLm4woNVK
         4ikXhw5QYoCutMVec1GjrFpQmqm3RQD8PithdTdUAmrVYFPELkWZ8MyfvmC+5OGhfv9Q
         Ckx7ZqtKn0QMEQbjfQeEjds34PvCo7iEMOPa29F5uzyY/btWT7mOmHZabLRsv3t6NtBM
         UNYGkygN2zztYmYvAZa8/x9lyTTiuAS5tFj2xqZAJx5yB+dPQgSXWctY7KgFtWNFUA/C
         ICb4y6j/AxqS7aZXMYeP5bHn0NgzKCrnLeD570bcRZAjTF8WW38ZmpG+DalrlyY0ibit
         UD5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558060; x=1799162860;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=52tdLH1YpFTlo7cnHi0C0T0I14c1vmh1o3skDzkdnX8=;
        b=AJ+hLBx6qngChnJ1hGsDBcnIm0H8dK7O4uLqG4rgpGpkion+RuU/GBIMvXXOUTuCu2
         R0Q6EG3u7DVStdpJNs4eT5uxhF9CUhAj443hVXaspLK/d+YGfQ1bIeDNs7/MYYs9lBGr
         KQt9k6DKQxP9Emo1XeNbSly032g5NhkUQMKArKs1VC72ftUkqKcP1UfqQW25wA0s0on6
         BAwsKQ5PRKVU/UxVCWaFNSCuVVAWMEp+heILpybGIAmccX7ej9J4yUoXLjxUeRVPAz3u
         cmpOvk5v+2u7/zkAMeDUrrsiDYIk0KIkbE0wjh/BnrATICEcQ9yVht0m0sXY8KeV5LS1
         gIAA==
X-Forwarded-Encrypted: i=1; AL+hErE+2HNa9f+t6opqs0tHwU2XWEHf8lIjBt+O3UTlwBSlyxX+b6bv3w7Vd8vj+g3eqWjfjAPN6JbVRWR2@vger.kernel.org
X-Gm-Message-State: AB4q+uE5LY8sIc/+kwSZZeizRo22PXJloI6ufq/xCbPXxI6PPCC9T/9M
	yvIQgjO6lrP5WU2uhGsDiTedJI+qqMzsRD9M0y9Tuyjhm5lSBB1SmsyJ
X-Gm-Gg: AZFdTZcjsJA/gCuRLUb87IA/1JLFIHuiZZQE6dxMVWNneiQG6tE1n8UPu/3LaoCD4uG
	6dUqjgzZxjrUXuYVNCIg9JKY3NFjz2S+DUlcWGZfCmKrxhDdJLkacj1MzlALRg7bknrWkiUYdEm
	eS0svOqDF3WTGDJD62Q+auki9mgKzNG3mmAePSADDDsaFNu2I9g1UVKm95J8Kox8AcgxJjma/yp
	HcFf6+oQmU2A10R2tQKduN3t8MYdOm0zYLpDSNzSe5MP3FiRgybHmMnLLeKXHJlzWJKhjKxr/mD
	RaZC8GWU+j+0JYzHh/2Eql5l6mcu2N0UBm5ElyCQ9H6qo5GA61yv5I6cIPvHabrNRZ1uXRp7r7b
	YViKWWwN28yLs9n4tL67vdfipTMCrCDcdnBKc0Al6slAUSoskUWfXk1Lmfd8xlCn5S7D98YeNit
	8BQ1R/9Om7lC/22gV60oUN/tRNIdknpvBX3TtyX8mT3pLUKQPJ+yFNGDSOFoDW9yyy7iaSDnAPR
	OX8SniaP8Zwbzx0ux7hFwAgNed8SIJ8VB6/yX+qVMKhJ5WqZpCcR3j4yWskMsS9uIa/ni9dEQ/L
	BaCjd7WGdSYok6xSwx1ecc41YbWug7Ljm5RAsjKqjgLGqmx3XJS2Ss0=
X-Received: by 2002:a05:600c:8709:b0:4bd:bba8:3ca1 with SMTP id 5b1f17b1804b1-4bdcf88fc41mr379426035e9.3.1798558060154;
        Tue, 29 Dec 2026 07:27:40 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:3201:3d10:21d4:3664:9500:2a70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm351781875e9.2.2026.12.29.07.27.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:27:39 -0800 (PST)
From: Gary Bisson <bisson.gary@gmail.com>
Date: Tue, 29 Dec 2026 16:27:22 +0100
Subject: [PATCH 2/4] ASoC: dt-bindings: mediatek,mt8188-mt6359: add WM8962
 sound card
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
Message-Id: <20261229-mtkaudio-v1-2-07b0e52667f0@gmail.com>
References: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
In-Reply-To: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Alexandre Mergnat <amergnat@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Trevor Wu <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, Gary Bisson <bisson.gary@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798558057; l=1117;
 i=bisson.gary@gmail.com; s=20251201; h=from:subject:message-id;
 bh=KsOCGNB90cUPFZjCNjwE3Go7gSXUGjCiCDklkTgVqjE=;
 b=zviIjP5RUiTPN8oxiMMwMwouPiUH6ERORVYCnj0XwoIdsFGj9b7k1qmlfE7tAlhk0FkT/9QKu
 TaRsrmfCkiUCEbLNqbZk0XyriB8kAfKN/ziPsl5gm7QNB6AtVPNIvU9
X-Developer-Key: i=bisson.gary@gmail.com; a=ed25519;
 pk=eaOrLwovHUZBMoLbrx+L1ppj+AH+TfgxkVhIEyrhkeE=

Add the "mediatek,mt8188-wm8962" compatible for MT8188 family boards
which use a Wolfson WM8962 codec over I2S, such as the Tungsten510 and
Tungsten700 SMARC modules.

A separate compatible is needed as the machine driver has to expose a
different set of card controls for this codec.

Signed-off-by: Gary Bisson <bisson.gary@gmail.com>
---
 Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml b/Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml
index 539de75eb20d..9e1da39dd03c 100644
--- a/Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml
+++ b/Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml
@@ -20,6 +20,7 @@ properties:
           - mediatek,mt8188-mt6359-evb
           - mediatek,mt8188-nau8825
           - mediatek,mt8188-rt5682s
+          - mediatek,mt8188-wm8962
       - items:
           - const: mediatek,mt8390-mt6359-evk
           - const: mediatek,mt8188-mt6359-evb

-- 
2.43.0

