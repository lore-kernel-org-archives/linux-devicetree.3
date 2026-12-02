Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204056;
	b=p51JzZjRtWIdYeygFAjwvDNBf0/W5KAJqc31TbORBtfnewCUXv5Zw1PJTw0VonaUevnI
	 z62zXw6mzxcvkvslsRWP+j0FTNFhVaV5I0Mt+Nlil8iI8jjPerKEmQaxBl3wbBhj5rrcF
	 dOJJrBX6TRDCfySyEpSyuUnlB+Fd0jabtvzoxKmTgkVZy3PjAZHw+tEZX2frWirqVIP+y
	 +WMdO5hqAcoZTcIgWxt0MuVLvU9gfGxxXbIdLkauF6IcSXWwoBjsVuD97QS/2lx1uuGvb
	 puus1bCVBfyPxRx62mYAF3QbLyvQBH6HrbLCBCrz2NonsgbMUMhQ6dGqpxg83pDIcwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6+A2m804+JpOlp4bJ4I7VgW6SOTPgTrFeZEl88sW1/A=;
	b=WFnmh75S70tFd1ZU6EXqY/Vv9sByRM9cuScHs+A6VpS8wKweT3/qfDR36Tying552CzS
	 khk2SeabTnSK99Nbjkm3KkTlZfjLctY5SyrFphjCuV+U9vq5tzHzy7XT9ljrmvOIvq8IM
	 8E47XJCaO01N+sRdZ0Q2CC9ouGdjZ3wViAu8ESFyaGGPN12UXr+HXB8cS2oUrlXV5AC95
	 2cdyDeEcZ3mZgeS+erKIFHRw1hOz/CCPk9d7yYQMvGbLwA9siAfohIlPsa98Y4OvTZWcJ
	 It7HMITxuyqWgVAGZ0TPOQ2dE2hMtFXNjDOCU8rmhnqSfgwPbBUZG0Ki12cMOc0cf/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ptdpy29j;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B2A6606A32D
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 09:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B2A6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ptdpy29j
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so107293805e9.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 01:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204054; x=1796808854; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6+A2m804+JpOlp4bJ4I7VgW6SOTPgTrFeZEl88sW1/A=;
        b=Ptdpy29jITVS1wJw9H6+Nma/a/HPKktTWhlNKpy8Zt7Z8WrmKt8f4xl/05bEbchJZJ
         Wsrebt1AZzgM/bfQtBchuNPKLA2Md53Pg+/Pi/mb7iRjNMv6plzfMbgzXlGxsEUYbVRm
         0mNSr+M5fUs3QwgMU/CZPpTczSg6nIciWnOgIZnYJ7BkaDuEyHfkMD2BnFRfFMySs+Ih
         IciVCcEUiV8ONGzHqcEFUvEUZJI98CzzZ3dsr6COY8uSFUKjR0qHqGfz8Elcfmq0aBDr
         f05a/R7r6F6sfmGaIoQPGW/4xMSyJEiMRb6HdQy8GxBKMZABuXWsSohieYvzryQNNBPv
         rpwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204054; x=1796808854;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6+A2m804+JpOlp4bJ4I7VgW6SOTPgTrFeZEl88sW1/A=;
        b=2mS589lk+wrJTFPtLQBqsDv5KoTekOK/uw+7mTKKLM0ToE4jYTHSieMa5Fw7M9CrLg
         IR73/etKjqdy0B/FMGqUpj8QKpZoQHF7ZQ5lRXLTjE8aMJZGpA044TpeXtgCDjvtgPrZ
         k0VN3Sqk3eTLWuaty98PFvc/t0zZ3fFCvCg8So8U5ZqLZowBGQRqadkTrTUZi5lli93G
         mYa2NQ6QJnc9NFksJPZtsTl44OhwPPWmLdrk+rSWqAFIlggqLC7zz9CqYgUbJifMkzpV
         HQPKs8hqekgvNlG62cOMtVE3v9SJM+XWXrn2SyuPcMJEufUUw7LbcqUvcPcxo5UfZ9bX
         azDg==
X-Forwarded-Encrypted: i=1; AL+hErGix8yYzz1dRaemX0rdeYiEog9I92vlyordPkgEoLHPqO/8eRkVUVh0aqMyIPDfG7tPT3Dmg+eDhUqI@vger.kernel.org
X-Gm-Message-State: APuU4Z8wn5GFxCtaCEoKCzJFT/hi1miAtpbf5tdz7m08uwIS+MwNGsem
	E3lbiId1wnylEfAURX/FiT7GkuWomLKVnsh+Wy7+LufLpqfWMQb8oYab
X-Gm-Gg: AZFdTZcCJrFkLhZgh1+LKSm8sNo8hTUSAfvyYUlkW2v1HimvoHhiP2V2jfk9NVC4/ja
	DZFQNKAkdq72CxoMJNh0Vjk8zevrju72+VYE5GwTwW+YnxYjK7+Q2q3dI3kuYNm9OInDrMkfKqU
	kgys7xSXQg6gFdUC4fnROXBg07q9ci1H0BrXtwBrzqnhHqIXJs8AWZQiMc3Pnffm7YO67fy00DP
	Fji2Oveb2OgJrdU66VoLDPe8ZURkd2Fh873tvASOJbsrsTtuTL0ovwUzs6vQVPzdnbwEnZV2vFw
	kVLIPp6MLGTHOk9d9M0isJ5rP3Va8U4AZ/314WPVT4LJEH6PIqJnqT7I//y/1ixlW3qwevkS1kd
	s4JdsK9yAEMohnEhrpFFMSfskQFeb/lrmRWq7DsdGNVlf9zpEYFR6uldO9SDVZZznyqUbFGEcJs
	puy5AIYsmOn39aePEBgnGHksID2zQWkW9MaHJNt+hYbiouf26zJktupu0raTGZB8iEarAf2zPPP
	qJsK0DDwUAVa09K090hcAgUQ34z6Ieh9MFkYyoZ2A2t0dHlOU8c3yzWoA6y5San+mePOSIEaO71
	XKttSRh+z8HgngoGBuX58+TgLIv5eLzV4g4XKjmd7aWanI5Uu2jN6rp8DapHufaP9v7NuJKiog9
	1VEJGxIsokN+K1/TxipV02dMQGyx6bh67M4RlPGfEntRfSCXCJ2Zy8+Gdc80kXjw9Xkt+D4wFeV
	g=
X-Received: by 2002:a05:600c:a317:b0:4bb:a5f1:fb56 with SMTP id 5b1f17b1804b1-4bba5f20897mr422443025e9.26.1796204053671;
        Wed, 02 Dec 2026 01:34:13 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:13 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH net-next v6 06/15] dt-bindings: net: dsa: renesas,rzn1-a5psw: Limit port reg values
Date: Wed,  2 Dec 2026 09:33:47 +0000
Message-ID: <20261202093357.15693-7-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

The A5PSW has four external ports and a CPU management port, using
port numbers from 0 to 4.

Previously, the patternProperties expression only matched port nodes
with unit addresses from 0 to 4. This allowed port nodes with other
unit addresses to bypass the port-specific schema constraints.

Update the pattern to match all port nodes and limit their reg values
to a maximum of 4. This ensures the constraint is applied regardless
of the unit address.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
v6:
  - Added reviewed-by tag
v5: https://lore.kernel.org/all/20261120002549.1908299-7-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - New patch
---
 .../devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml       | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml b/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml
index 9c477ceb170b..30f25b06d62c 100644
--- a/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml
+++ b/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml
@@ -65,10 +65,12 @@ properties:
     type: object
     additionalProperties: true
     patternProperties:
-      "^(ethernet-)?port@[0-4]$":
+      "^(ethernet-)?port@":
         type: object
         additionalProperties: true
         properties:
+          reg:
+            maximum: 4
           pcs-handle:
             maxItems: 1
             description:
-- 
2.56.1

