Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429508;
	b=riZ3BZjiOO5QXNa8P8EkdWoplORlYvadVjB+FzBPvNKUw5grYG8CO1vBiUG5ur034r5t
	 sImpu8u6B3PmfzSkm30OrUoWwJuytdZ2ePPYvHsg+GXfbs6aKvwiXgBwhQL8yLjD+12ck
	 zLg44+HTC4GBxRgBX43dNRsDWWUT5UyRJdTb0/2TYY+nflOl9vUZhlp4/Ca3BXM6qnG9k
	 TRVsLosC0/p88ZBE9gQZlGq6e+JOK2L/WOPoOf+bQdQ7De3jJQROgetKzNDodO/I2li9o
	 3rPDdkho+RmjFrT4a5d59hA5h9tHpyKaoQadyCvLDyKmPr2TbIWUj/W6fKS/NoyMGpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xGtba9sn49SUFfu+hdhc8gcsHJYsFLVEl48Qb3t9XIw=;
	b=VXnebDRtQRfrcF6hIAZt2O9m33cZafqwn0aeOMDK0t/uKlOTv/xsZIB+5BdR6G9J+d4X
	 XvG43dxw1TeXOt5keybC72KydG1GXZJDuRxUnRVsv6FnQbf+LZmsJAvlf7p8MuGvBykFM
	 Gv/6ZwqMytHU8aQzDllmrbc4qaFBeXVYtdCNHYW15wJ1j/XQP9SAsds0J4B8GRyjvg8Vm
	 edf7ZMTJiRH18QrOGhJXKmwBX9ENpkamfgeKn8lZHP75z52ulYjC5MBkzbnDac35vMCHe
	 BJrC4xMvP1GVIOt9mfDRCa58dUv+EoAs9p8hFQ8fEnxOaFnG1zcFUXBk70IF+GNpjJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="w8RjbA/O";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10894606A683
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10894606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w8RjbA/O
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso2999407eec.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:58:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429507; x=1798034307; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xGtba9sn49SUFfu+hdhc8gcsHJYsFLVEl48Qb3t9XIw=;
        b=w8RjbA/ONxRhiaVFCwVqdAjQkWvPNV6rog8brOVPLhwTAShyNFKQ1oVLVTx8WqMahR
         ss4cyogJQWoinnjB511NdEh5swDKM/sAqiqHxNUjOHjujZimN0fjhXLSqqqR6GKWEvko
         coHibQjxWgUL3bcWrmfCVLKlIIARyeQfvD5zNX9oJcYdE/ane7POJtH2jgPZWUD///Jq
         kMpWtpH0DC99xFABNmtlEXDlDI9bh41clUQbfyd7/Vl3QLaONVQYGlX48kFTER8un1Kw
         EJ/6YKlL0V8NhookFfBNFHz8sh0mrWRTKsLLU7dr+HnsGBfUB3Jf8VPZobwgXH6BJ4ty
         B5DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429507; x=1798034307;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xGtba9sn49SUFfu+hdhc8gcsHJYsFLVEl48Qb3t9XIw=;
        b=lHsJq5wSz+5iZYeMlehHslpf8FQy/YFebQwYnaCXYfkq58UEZ/WhGwyMXW1LCQkh/+
         O9xmgEJsgqCiuaKM0YAKZZrCAVM4b0ETSjEx0lAPp8mUlarUseqRfqPPVI7MCqNhBkdB
         ZnuF2TEvJI0ChnMiyAf5FT+bbeVcPAMdN+QzuLXO/vMu7GaNFWaJK0fcRzPoz3Iqo38B
         XkBgJPkaBxaKH3tZ/n5JRly6yKAIu34IPIPIorgB4bx158E+RlyWG//LlFEkENCorL7b
         eeIk9VYQdWOAq4TGCQiHXSi+2Xs0/Z26pHgPdGCSfwWpEaEppOSv+Wpgadc50FSlhTRB
         pxHg==
X-Forwarded-Encrypted: i=1; AL+hErH56C8rN2CerIAI+YcnJgYwe2vr4qVq1g0go/nQLZ9BSG+boP1kXTY9OCN4kExGi4gRyfPXg7wQe+ST@vger.kernel.org
X-Gm-Message-State: AB4q+uEyW6bu71tAEoSMk16n4vRwbkTquQTJBHy7NUmbAd1d7MTdqfEZ
	CbHQRL32FoR1JJvTfvhkh36StNPQdSENd/QMLWV36kDQegUbsat6gMVC
X-Gm-Gg: AZFdTZfMA3xMJav7Pwcb3XW/Q8UXdUk26UXlQCyykV+ku9GKbrzGtjuxAnCjcEa1KnQ
	+coMyfdieTDdzNFD+80HRvAW9vyKTY2aMd9zCAGX4Q+tg6Jg2PqmHiCkRdYThCQiVPY6KLLH5Bp
	IZYOc97RQb9vzw4/cJ/tig9gMTOsI2l7vhEpYDXOqs2rDnIv802XuyV52YKsoxV4x78fyGOQrj9
	miiFTXwt+fyVRG5zvC4+K+Y0AGZsxG5tsR3r7KCTVmu483MRChVcwuRPaOBj9y8FRSxfPrDMZoV
	agA3Z6Ke5Yhqkkbkl1A3O50e9VvYkAQFbN2bhOPgy4dFzn+cLlc2hUGwVsmWLUB6ZxRviizMtKR
	tPiFr6/8D7SLwGvBnQVYPYuMpa/rrm7g3/lZoSkNSoraLLuNbYQOLWfccp3fOZZjJue6RXJgjum
	erCeME4qpHZtb5+lDTdfzRenOIVeGuK5p9RGfr/wGMqLqPBLU6JMd2NLb1VQRklLuT70WwoczIB
	o6wRUXXOV3P7EfHPKocadsAtLfq/MmbLELO/LnbBCo0NZVTGLb9E0a/KdCb2nRZkpEC/0nJ4jgO
	uPQgbnurWRlkujOtNazx5FzY5XP8mjaXlAS8pHkOfnKyN2jfXHEb8KZAVuynmiLpTg1V1JgffXY
	JUh7DQ+IdnmbHkNCg0o3Diw1J0gR9lOs1O0hzyWCGow==
X-Received: by 2002:a05:7300:320f:b0:386:ad86:21a9 with SMTP id 5a478bee46e88-38a576580d3mr3082100eec.13.1797429506921;
        Wed, 16 Dec 2026 05:58:26 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm12212946eec.11.2026.12.16.05.58.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:58:26 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
	Zhang Yinkui <yinkui.zhang@nanocode.cn>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH 2/4] dt-bindings: arm: rockchip: Add YourLand CodeBook
Date: Wed, 16 Dec 2026 13:57:55 +0000
Message-ID: <20261216135757.2179563-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216135757.2179563-1-weihong.guan@gmail.com>
References: <20261216135757.2179563-1-weihong.guan@gmail.com>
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

The YourLand CodeBook is a laptop built around the Rockchip RK3588.

Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a9f196c26f..93d0a75fb7 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -1483,6 +1483,11 @@ properties:
           - const: xunlong,orangepi-cm5
           - const: rockchip,rk3588s
 
+      - description: YourLand CodeBook
+        items:
+          - const: yourland,codebook
+          - const: rockchip,rk3588
+
       - description: Youyeetoo YY3588
         items:
           - const: youyeetoo,yy3588
-- 
2.47.3

