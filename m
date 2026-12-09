Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855562;
	b=hJs7XsMy62vStY5LTIYNOWUa9h+RS5sjCyur0nuNapFJe8T/4y3O347U5Ii72TYf/euJ
	 eRvwyS6BmvBWPVlVibqpOQR/fAasCIxxRdxYz5VQQTvXCPuvLBtl/kq17PKAEIFfe2b5N
	 9SJfKZUZpMz5sxNE067081vRlsbPNCXzO8FqLYGlViyrjtuxHizPtrKEx9Fc0DWPzigad
	 bf7EauPZkgcaQxm4NhEvdHAQZJgUF387dKtYq4f5S45WG0EIj/safgmBQbGDlOaMlO9/A
	 74hRVh/+qQXcMpwlXX3R2roTxLNvoRq0fyk3OU1knHhiC5oQt/APEQXrXTg6kc1LHEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=yd5AIFW1YSczWwcTE23g2MYNiMPWUUNVpVEhTMWP/Jk=;
	b=vN1BxzpjqEen2BTFVqYS/bpEpGb1wZPG+/JEUdXNcABG+E1oUwvmmQDx2fSBd5fwmLyX
	 RC9OdOiSYmznIBImse18oWkIdPzyiIdbnz9V6vfLrmltftp/fI+42C1Lyubhp1z/5KoeQ
	 p5IBQhOdpSIMfvR+6eqvKBd8leLCwYJPwB0PQg3bB643iurj2Tscyf4ut6QnbK6Yf6cip
	 4pcxQeNwueI65j+DOvv06iCo3iUfx0wpGnMl1wEy/kP12/tVR8YWZG5d9u+mI2irB6QJy
	 LnvTRf2KJUZiDrKdkJabTR3d5EXQoDOQiBwhAZsRPSN1BsHLVkgebmWDKkyNHz9j3/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ajMP1d7r;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5DCB606A334
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 22:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5DCB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ajMP1d7r
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c3a8c2268eso1275753e87.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 14:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796855560; x=1797460360; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yd5AIFW1YSczWwcTE23g2MYNiMPWUUNVpVEhTMWP/Jk=;
        b=ajMP1d7rWIOk6fhFUb9jGwyyFN96/Ne97y52CLLEez3MHv2g8JkGOYdE028TLhgdJC
         7fwp5MdhWagTlX5T2MwK+/wyMkFEgk5M1OWtrAbINrfEMv/2jbUbb6klePkr2Y8rO5LD
         k9EI9wCc25e+Plal7/VSXezpp6vry764YeiDlWw/xH7rqVJR2gcZJkRAfVyoVcfowogv
         kLeAGf6K3x3tKQL3CqrXG5kaM+kYuhf9At+cHdiGPD+RXHNTzhOlMyu+VaRk4xby+c8W
         DrdmdP55jIPEBTQzObXpbXiNjcXWTXJFV6TIQJpaskeV1WenNpmT2K8Yu5I+93jgD3DE
         mlPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855560; x=1797460360;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yd5AIFW1YSczWwcTE23g2MYNiMPWUUNVpVEhTMWP/Jk=;
        b=bN7xEFR+bgJUafZ7eZFBC3KVtAzRnkZDfD4nn08lAOOdSTv9J3MT8h9dasnnOcVQR1
         xNNaMepgJoUSt6+kuxhsjnwcLOppPjQ2wP3BEAaA8tL888cNNUQpPG12NJ8atmTH4VCm
         dAWpJ0C8A/rifc5kX9PNhhTVpS34TWKbABV7s8KVNjDy0B6g8LZG2No7kc1HN4hcRDoW
         hr6AckYbD/MBNVI9tDK8msQw/0hYU6z594uVxzvyz0C5cYGZn4cQKujYSoZStxfkohe6
         ufv87ehksLqIZby/GiLqp4GT5biFmPVorKuH4nwH/K3MdLDx8im94fk9i+KAyyhJ1wBJ
         u8gw==
X-Forwarded-Encrypted: i=1; AL+hErG3LNVFNKR8CAjkuPGkZzzWK0hX7Lv15R75U2E8tCupUGRgMXcgVK3aJ88Tc0z0hLwSsmy0qXGamGWs@vger.kernel.org
X-Gm-Message-State: AB4q+uGKPUuBemLQQD6KaRRcAg8Uz7IxoCKW60Udb9P+jIFcEpsA0Qhc
	SrLYqzTGBAKo3Q9l0x2U3gCf8bOd+WIuG9WN3LxHWdapat+2BQeaIFA=
X-Gm-Gg: AZFdTZe1OFpZs7JJTTt0MZWeapzMUsqMiUEY5Fh9sC4MuII7sKkUEMymkYtATRtXj91
	iFP/7N82TQMvun7ERW8pnrXApRluJ7phmI2Y/aXpSWmMh6nsN0MEEk32es69pH6pH7oux5d5NY+
	hPvLbP+WQ7kABddOH/pADERJrjCb8TqKYmlj+HphT9EfiioSk8Mo4y3pjlsAv1osIfrikYnVo06
	nqinXeqy0AUjcsuSbCK5w/WWcOSzHrYHdTGAV0mt/liwD9BrTdjSEsrPfHCKAp/hZNoEiszSJpA
	uGudLzsNHQcL5NOkotKCswe2dKg5wWOPeorilGNDiSOVyJZdej1ug7mYI3zMjhXABdXDruV7F+s
	8CWSF6wGQpd2qnkcRH6iEmHQs+TulERgNIs9uEo/M60GMP9SYqno3nw89uKNNFAeEs2dPtzCV9b
	nr70vWMS/+4wPNZ8SdnXEcux4tI+pzx64xkbcgDAe5vTXyAMBJMzjhOG9kykkFhWtHxYliyhacn
	yLRq3KJ7ij23tD48nr3yfSScCRwDjMK9v0fQyoClc+zoH8DCiD/tbJjaPWt5lqcpnGwUior4NCj
	8PZyX61aQnBL95sLlHLZq+w7+WT/+nDy
X-Received: by 2002:a05:6512:2353:b0:5bf:e540:85e6 with SMTP id 2adb3069b0e04-5c3b4b5c8d6mr1048552e87.24.1796855559977;
        Wed, 09 Dec 2026 14:32:39 -0800 (PST)
Received: from [127.0.1.1] ([185.159.163.49])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b45e2865sm816593e87.56.2026.12.09.14.32.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:38 -0800 (PST)
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Thu, 10 Dec 2026 00:32:17 +0200
Subject: [PATCH net-next v4 1/2] dt-bindings: net: nfc: samsung,s3fwrn5:
 Add supply properties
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
Message-Id: <20261210-m52xq-nfc-netdev-v4-1-b757b24adcca@gmail.com>
References: <20261210-m52xq-nfc-netdev-v4-0-b757b24adcca@gmail.com>
In-Reply-To: <20261210-m52xq-nfc-netdev-v4-0-b757b24adcca@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>, David Heidelberg <david@ixit.cz>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Asdlerto Korry <korryasdlerto@gmail.com>
X-Mailer: b4 0.16.0

The S3FWRN5 has several power supply pins: AVDD, DVDD, PLLVDD, PVDD,
TVDD and VBAT. On some boards, like the Samsung Galaxy M52 5G, the
PVDD supply is switched by a SoC GPIO, so it has to be powered before
the chip is enabled. Document all of the supplies, so that boards can
describe them and the regulators can be handed to the driver instead
of being kept always on.

Signed-off-by: Asdlerto Korry <korryasdlerto@gmail.com>
---
 .../bindings/net/nfc/samsung,s3fwrn5.yaml          | 25 ++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5.yaml b/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5.yaml
index 12baee457..280509dbd 100644
--- a/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5.yaml
+++ b/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5.yaml
@@ -34,6 +34,30 @@ properties:
     description:
       Output GPIO pin used to enter firmware mode and sleep/wakeup control
 
+  avdd-supply:
+    description:
+      Power supply of the AVDD pin
+
+  dvdd-supply:
+    description:
+      Power supply of the DVDD pin
+
+  pllvdd-supply:
+    description:
+      Power supply of the PLLVDD pin
+
+  pvdd-supply:
+    description:
+      Power supply of the PVDD pin
+
+  tvdd-supply:
+    description:
+      Power supply of the TVDD pin
+
+  vbat-supply:
+    description:
+      Power supply of the VBAT pin
+
   s3fwrn5,en-gpios:
     maxItems: 1
     deprecated: true
@@ -84,6 +108,7 @@ examples:
             wake-gpios = <&gpj0 2 GPIO_ACTIVE_HIGH>;
 
             clocks = <&rpmcc 20>;
+            pvdd-supply = <&nfc_pvdd>;
         };
     };
   # UART example on Raspberry Pi

-- 
2.53.0

