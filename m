Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900015;
	b=uhIk/A8H13vkNCN7tyQ/ykH/hVHLh74wpWzaEu8q35z9ttXxoJ5Pq7ZIACyo/NA50QVd
	 1aVzL3CqsWRF5QOlVbL4n/HPZzrKnUEfvMGLzBqqgLBv3Whh2rPaFLt7CGUYd6JB0cYxo
	 UudHnJqDLOe2i3RvxluV4wLRXHrziuDHfyKzPZOw4BYvTBXA0bqZu1UTap4fGPidl3yGD
	 F6uy4HFinl1twqXou3HDl8jX1o3F+JJRsEVhfCgADvbU63Q9GeWnPeJ2+qRcbVUKviWye
	 67wMxZwzdwFr/JR2xQO/YHElbqrg47EAwao+ciMBJkK/ziseVtj8f9WJ7YHrQJtpCng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UND7f5PsDQqs8IR7YEnISa0dqcU2MrxUU6slNTjdSOE=;
	b=GeqZ8yXmZ7rb0ZGCO/Gvt2dfNKJKePgR0eGlaUzWbGNV9G3ocuCFw8Kx1HOGnwTh2TJF
	 vFzP/o2SrtMVV5cY9Pa1XPL+bOarkAw7IqkZX3ICLSaOFVWjjLOM8laDh5ehsX71zH850
	 IVdTwd1LUYWBjWc56NI7MCidyG/BURkj0somFxTt/3mfHT+YMVQQHtwlsfd+LVAEOm3xE
	 iqSzDmE5oXtZiwrEgBgQUBQSJGn+JdOM6s4f7qFS2FXiWPp3XzhC2XuHhPcrcl4all+qd
	 NNNQcsMY8mj2JV0FZuKgG4CGrnVtHf8K7JVMOTwQu1lFFWzbkAcmpmI6llXbZqWKbkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=smj3OX+E;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06121606A686
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 14:26:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06121606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=smj3OX+E
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f21e863430so561972f8f.2
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 06:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798900013; x=1799504813; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UND7f5PsDQqs8IR7YEnISa0dqcU2MrxUU6slNTjdSOE=;
        b=smj3OX+ET8dHQdu8CH7OzRnecZUB/bCdN4yVglKlf6aQM6QUugDl1ElGrdu6yOO3Hb
         GvcT5pGUUEelP1ZdDfbQHuAWTVtDHYmLeYaGByeze3YbFfCnHCUOWSk8Wva7MmeMveXh
         mnIgF2qK6WPfU9rTis/hsO7eBTOKUwJMvPDncCj1XEl4XMEnpS4plZNuaK8xtFTGghAH
         tgsL5DXl8GLkWf26JQjuGtRciA7D5V7r+VLZENJ2qopSeKKKWSob7WK22DIao7k7xxAW
         aMEvsgPFyfOlp+ABCorMEL6hgGuhpBIynJ9sjgcFQkPJXVsAWP5n99ABDk8ZxIZr3vzU
         51RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798900013; x=1799504813;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UND7f5PsDQqs8IR7YEnISa0dqcU2MrxUU6slNTjdSOE=;
        b=JmTUCp5j78ll0DpFClGdDgdDQhV/Z+EL8v4zWXhrmb/FPg0IqyEhdLt3qoIoKWdJiB
         YGNnFB26gynjE89ij5ZB4NYUWMZ+K/DKVkAevhDWmDkj+SKNx+lfPkZpG4A3VLWPQ5m9
         qERBamaxA8JxjcNTPmtUlEKyz2x+P/3AFzEiGEFtUnRB3NjVp+wcMfRR6JOnrDcVIKzj
         UBfIxLVHLG+r7DQe7K0LziXDeItrMADNG9mCy3gREqyU1mIjA9//r2uebNDcC0hFsdau
         YH9gjgfp/+SnuguuMDvTBGS5FheXfoILluEB2JvOhnELg3wtY5Fss55LFA+IoJq7i7Oe
         qleQ==
X-Forwarded-Encrypted: i=1; AL+hErHshHh5ow19FfW+VMaCsC+IibqgOID1mYN6zD46THkV/vYxNMHIBmdjYV0+FrQFIrUh2ZvaezioWHKH@vger.kernel.org
X-Gm-Message-State: AB4q+uE9SsHcKJlx4IbJKwISc9TTepGB/xFUMhcxW0rEi12jDyVUyLU7
	eR2eHEA5L70WEQ1RY0C4lYSzHZML5RTJc5Ki32aY2Os+L7dz9GoZ0ppvFviZ2Vch
X-Gm-Gg: AZFdTZeIf1oNdZcQ0KpWF7g2G4XKW9RVY/+5XW3I2XT25cYBykXwZpOAtO7ydug2+0W
	xaVvLSNrXC6uNpG4oNdX1xI1gIYTfQjzftRes7ndGTaKS0fakOB+hp323sW+b9B+DAqWKKdApfT
	DcY5hO2YTkIe0rY8JUXq0Ox9E6OSuS4p+fGr4HiTMQJoj3CsWXvV2PVyQ564mkGgFsDveC3jW9F
	eMeWjOtdwmV0wU9JZSG1VBuxDop8wBoAt5A5uDzw6o1sP/Kmbr9Gngy3lwViwGZ+P2sjJ1q8alp
	7DxZD2A6ggb5vZDowGG1+sbJ222jG1IaPsMByW8pKSS6qg27K1//NQbzuHuJadODbHs2U5FbCgS
	MS+KLv9ykFtMDvt4ZuWEexMa+zNT+rWsY8GRh/a738ACLTmrcIokONw25ltYb+KwXXIvnqWnhHd
	XyxHAW69ssPKhsmsBUANUZDwI5S8J+1/1+PQxy3TTvOxFatW3xSTVN3jPJ3fTmq0Wjl/BnSnRgC
	Pv/TrRRtOh2l0QgQ9wYGXx4oA10bInv/zZmGjel3UIkc4b8ul8cBW2YMMnnslcptkYlqKs2679t
	2bTQrfIUpz7HzH2BeqnaLmxnZE+n61HvCYcy3HdGmx+qePRO0J0VGgZCo0ZKre2wfu8r83iFNA=
	=
X-Received: by 2002:a05:6000:2081:b0:4f1:6f40:9603 with SMTP id ffacd0b85a97d-4f16f409714mr27501634f8f.6.1798900013400;
        Sat, 02 Jan 2027 06:26:53 -0800 (PST)
Received: from localhost.localdomain ([89.16.219.173])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16cdb738dsm35523323f8f.22.2027.01.02.06.26.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 02 Jan 2027 06:26:53 -0800 (PST)
From: Stefan Dej <meteyou@gmail.com>
To: heiko@sntech.de
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Stefan Dej <meteyou@gmail.com>
Subject: [PATCH] arm64: dts: rockchip: Drop unused pwm-fan from BTT CB2 and Pi2
Date: Sat,  2 Jan 2027 15:26:47 +0100
Message-ID: <20270102142647.4250-1-meteyou@gmail.com>
X-Mailer: git-send-email 2.55.0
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

The pwm-fan node uses PWM7, but PWM7 is disabled, so the driver never
probes and the kernel prints this at every boot:

  platform pwm-fan: deferred probe pending: pwm-fan: Could not get PWM

Enabling PWM7 would be wrong. Its only pin is GPIO0_C6, which the
vendor device tree uses for headphone detection. The vendor device tree
has no fan.

Drop the node. Nothing refers to it.

Tested on a BIGTREETECH Pi 2 with Armbian kernels 7.3.11 and 7.4.0: the
message is gone. Not tested on a CB2.

The problem was found with the help of an AI coding assistant (Claude).
It also wrote the change and a draft of this changelog.

Fixes: bfbc663d2733 ("arm64: dts: rockchip: Add BigTreeTech CB2 and Pi2")
Signed-off-by: Stefan Dej <meteyou@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3566-bigtreetech-cb2.dtsi | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3566-bigtreetech-cb2.dtsi b/arch/arm64/boot/dts/rockchip/rk3566-bigtreetech-cb2.dtsi
index 04cf285e6..d094be4c9 100644
--- a/arch/arm64/boot/dts/rockchip/rk3566-bigtreetech-cb2.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3566-bigtreetech-cb2.dtsi
@@ -66,13 +66,6 @@ led-1 {
 		};
 	};
 
-	fan: pwm-fan {
-		compatible = "pwm-fan";
-		#cooling-cells = <2>;
-		cooling-levels = <0 50 100 150 200 255>;
-		pwms = <&pwm7 0 50000 0>;
-	};
-
 	rk809-sound {
 		compatible = "simple-audio-card";
 		simple-audio-card,format = "i2s";

base-commit: b26739a0015c6bf48c488be6965c86b4ae0e95b9
-- 
2.43.0

