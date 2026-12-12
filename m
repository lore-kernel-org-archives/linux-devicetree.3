Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064002;
	b=W6OzsGsb7zIsAUdIFiXqLCtQLcksaKLQcaDtn6JqpnRfE7w7lpqez7eSvC0lUfsfVeEg
	 HX/EK8ZVcgHreLZNiXXVPhx7iKrGJBPxO4seRHY3XPHQZvqPZRz7PsvOx9IA/nApwMU6Y
	 puPHtSEtf/GR7tu65qagGbySwQ5Cdj1V3JbBTEv3GV20q83KKaUxqtjvoc2JeS+OeNveA
	 pGS2B9vmyRB/JT4aFYL9AaUi6G6CKaacc11MY09E/QTlC++zaf7iXXOqN3CqDbUZLHelx
	 8sBQBIpepKn/165pfvk8NcbHzjbLzUOzQ8/fwAG7qOEPTd/gIzMr2tG+6UQgMJ4m84g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=J0y4tYNs6qSmb54hIVwq3Vyo/fDFqx5WoKlNzxrSGg4=;
	b=gQ3mmUzkdxbvmM9YyK1pC3/kIrEWcyOhCeOMOQeuJzUCBSkF3k8iuJtEM61QpVdQhqjh
	 WKyQ3A6baTcuJZJjsilFrxWGMPgcO0iPg583vjq7bp/1OkY4A7TcxFSsFMrtZ/ONUYDca
	 DqW/av1N3eBMj5rzH5zsVR81aqKhK2Wv9PQPHurS9dKti+8horIPgqKfjWu8ZYERY8Pi0
	 jfzzlfLjYd9E6zJp6hv/+LmlFpKgGjPMXtAembbR/8XxE01vJesw9eycM7zu5cOZQxwQO
	 C6t6YwIUQGsF1pH7RCxSo/7VRFOPp+PVoJ9XtMYsXnSTDSQXqO1FAOgRdvo8j3X9IYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FH0Pqmn6;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB0AC606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 08:26:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB0AC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FH0Pqmn6
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b2f59de176so1432129b3a.2
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 00:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797064001; x=1797668801; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J0y4tYNs6qSmb54hIVwq3Vyo/fDFqx5WoKlNzxrSGg4=;
        b=FH0Pqmn6/mAn39VFN+8y7CWEqJaLCy4vdUFweNWwhPcWHWr9fQT29Tjvog6IlxymaJ
         GhlY8EHffppGQ2LQFcXu2rPnK1407jvUsyrzYjK2duQ3dgKh79rQMEYEOoosQlAdOOm3
         eJcDzWfPD2MANUcKmogPpmBP4T5xsR49frkleLiEPf8pifub3Xi4XTA6OaCdbwjIhWRg
         QkC4Tn1ACZ2YvFHQn3IH7X6zCaohBEyYFnim4Q7GEl3+rfWUlACwy2seqTuJN18Odyew
         ephaJEBNT0aktgtLl7eS/OvpbjU8q1++5KGe6Mjpzcs5H6XMP7UHikwsgcbgoeWP6s6T
         NGew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797064001; x=1797668801;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J0y4tYNs6qSmb54hIVwq3Vyo/fDFqx5WoKlNzxrSGg4=;
        b=IaWSAiPgfyJzM3ZWUGs4SLTBfRXoW59KhP2zzxjywudoFd9+tsUMVVY8HNkyW9ggq7
         hvMSyniiXswtStfrxLihh98H/00I+F98bCvrXuOZgsLhyw0BWakHNzxqQXAlFE11bCkz
         e3HRrzM992tPhnMAuh8BYLC+TYp1MHt5ys41jqpkfSsH+iyZTSYOuiDC9DQ0k2CkECH2
         xMZvzc9a82qPs9JKdIkK7eYP7In/jkZFuki0bH0VSlGVgW2c05bmsT4BqW849u17mFld
         Uq38xFsnz+qTT3URoZj6+o3k3xvRKaLhfbsZGKU1lsoGwCjfr4KtZUoZhmkSq8erwHRz
         ds3Q==
X-Gm-Message-State: AB4q+uE9DG3YPie/OliffwmHYTp51w3Ym/1WnpeGarxYpIS0VRJYqPCo
	tJGHWe4ox/aplcpawjv/VXn4qvYVs6TQ7oj6LZ61rKrfFRYSZ/nZxSbc
X-Gm-Gg: AZFdTZd4R1kJAuNJB0vLeL3SriT+cpC03Kh0BeanKkNzPaUQ15T5Sv1pJJvsfqglnwu
	uuSlNDSAa1PuiSGAmqzx3GCcpq7SF6H6Uhv4TzBCsF/LK6XsvTeAcy2iKJd+Rhu7GmeL3DJ57OF
	vQoXen+SoD6OcocL3bYKgBW0HT3BtWPKtCZFLw195nFOURJjuAjcHxclgP24oIA40njOpUGAXwb
	cadn04xfs0rrg+zpW9Ztue66kBxCDVhE6d80XPv9cjqbHBQU2dDBqWLvZhbJZ2Rfuq/rpVPSNVD
	l+jgR2IEjhaOdxiCKt11VLqKWE45S+rayVAkl1BIkOlvjOh+7jj9fAg7iK2CQwrfljDbtfN6vpb
	JxD4gPiPqr4X93p47j/7YfOr76HswzUtu9TZOCvQWang/ihfNLfBjhO9xi5s0SHFXGaS1sfX+a/
	ThAynivUBNuAH277wfXnpLs1H5Va4tO1fUAKsuUENsnj8i2CBtNNQXv6omZhj5asPBMXTG8gEGH
	jFX7q9c5v3ENX23Iz0QZzuZCmqXO01bjYjap/ZT+3zPCINmfOPQaVDPvsXSpQrhDDsgFFvm2oSB
	omFobzqm4cRjhJ1Wh3+ZSfbdPp6Wf85sCl5oVgMpclHtKzeS4SpjT8SBYdKsJvGQrRBopDMYMMp
	eld5ShdDHWHHIdx299KWz+Nm6xV0KG2OhQuE5M85M
X-Received: by 2002:a17:90b:5246:b0:3b3:b453:2453 with SMTP id 98e67ed59e1d1-3b8ea018310mr189344a91.37.1797064001084;
        Sat, 12 Dec 2026 00:26:41 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cabc9sm4125160a91.2.2026.12.12.00.26.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:26:40 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v5 1/3] dt-bindings: vendor-prefixes: Add Meibeike
Date: Sat, 12 Dec 2026 16:26:27 +0800
Message-ID: <20261212082629.81478-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212082629.81478-1-jerrysteve1101@gmail.com>
References: <20261212082629.81478-1-jerrysteve1101@gmail.com>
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

Add the "meibeike" vendor prefix for Shenzhen Meibeike Technology
Co., Ltd., a company that develops and trades electronic, smart home
and cloud computing hardware and software.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 20a3b24319c4..c27ebf581947 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1069,6 +1069,8 @@ patternProperties:
     description: Medion AG
   "^megachips,.*":
     description: MegaChips
+  "^meibeike,.*":
+    description: Shenzhen Meibeike Technology Co., Ltd.
   "^mele,.*":
     description: Shenzhen MeLE Digital Technology Ltd.
   "^melexis,.*":
