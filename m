Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117484;
	b=ZyThJVD3ufGzf6jSYJI8jjUOcpfA6OyKl5S6I7qq/NxxsWL+5ikTsSRqVZCdTTe6vmML
	 sZJMTBj+F3KZoEZscOEpcTnU05XUX3/EyMRnQy5bfi5NfOh4ZWByQlE7rPR1/BIj84JgQ
	 fMVSOgiS5sVfB15oAS5MzY85MNNHjGmsOisThD7l9i5nH9GhKApCzdOBwG0Bi+M+iS4qW
	 Gp6Bp0xPTSggvJFyeNNJLdJD3wMlkjnlB+gpRE072TSuJNU2/uQ0kOeD/HrY82ZPhOtOj
	 YIgi+zqDDnDCJCP0C6CmwEArmJwJd3XuI0WgS/o/RLfBJXIs8SP+97zZDDGFadXiTBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JWAj7n38Q71vCR1t98kzkLdk23+L9ZFW+qkgsna5wEY=;
	b=RxULhtzn9cJHpYPnkyT7Rc4nNoimMSN12c5QlbFLz7cPDszLhxHKqV9R+FJsTPYNDM+x
	 itzonsfEYt9rq7Dx216gL+EfKnikpgriAitWNq7EPtcayH8mFyZRH3/k9MOYzjvlV/JPx
	 nQ+J53Qs4VhTF9947xplSGt4KsAmlQf1QLhdovArBpMQm6+JMjxLaaToG0/R5g8x39wKG
	 4b4tx2MAtYscpYXgKNRXow5U7Rysx0q8K6Z27Fy0XjFKHoa02gvHkrgPd1MPRIMLBS5/a
	 5iIO2ZpeDl/5veMDA4B3/ZujoGK39bkLo0VIJru5A2dl74JBChgpXztW2zau5Tshyww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=lMywCdLM;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCC2B606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:04:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCC2B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=lMywCdLM
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso17704785e9.3
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 05:04:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798117482; x=1798722282; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JWAj7n38Q71vCR1t98kzkLdk23+L9ZFW+qkgsna5wEY=;
        b=lMywCdLMeXDzWFK2bI39+lbUIN9KQQt7Jke+HAXUtRHu3MBL1BDV8I9AzNSQ1uZBBl
         7Syvasgi9U5dpPHNlLSWwhL9fwF7RthyQlaSznddjR5/GGi0wKLfnTuj285or2B/6tiJ
         d/BGfS1AvEAT/h3Slb98Sr5TFdAj+KMyEQ7wWX/L46yzJUpVZJcD8jpvjddMicioqEoX
         JkzVvVDzjXPFigXpBEl0MZ3OsPWaDDJBH5bnAmgx9O/9T/3HBfVU1k33kAdsqf9p8faw
         MuBSbNKmXgYNfjI8lmpGjnx2TgAQ+pZxyUTk/0yV1AlxQzcCsEhw6vunTZi3BvgaGWrP
         rD8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117482; x=1798722282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JWAj7n38Q71vCR1t98kzkLdk23+L9ZFW+qkgsna5wEY=;
        b=p0kovLAWU/HGyUJ2U1/Rv7hmYD2OMpFuZuMuGr1+D1NpWX3EW19SN86dO8TGJVT7ML
         xygeYLjogvCJLxrtVt8/ySdISJR45EryYc5AEmFm7mRvrRyY0C77Df8AdUVvDJkN1Cel
         ARBTCpfvqeGybSEyXlZMjWAOgRrS6Q6ViJC0TIbk+oSTQasw1fmfChq48kyQ6f9F4w7+
         /uSrnTbqjr+BCCSz7b3oI/1PfBvKG0fJS57NQGvHZfQ7xt4tlXicSvD4DyTyu1DYocTS
         fwxfMrB/qzpZlG6FrXFNOZd5bO62s0Kc1xtAdgmcRA9NluEvJII1n8EUX1w4pbvPh8+M
         AZxg==
X-Forwarded-Encrypted: i=1; AL+hErEIyr3hQUxGLfz5f5F8nHPwlzLu/vV+3tKq9cJp2RjHmnM6WP6dYXAQcD79Rko8L9iA0HgB5cjhke8+@vger.kernel.org
X-Gm-Message-State: AB4q+uGW3Culg+y6/BFeqRXIsYVXuDnz6xmSgJg2fFymwty045mh4hLI
	Htoi8gvjp+l/Ii9ZIbixrrQS4BFj6QHeO2VBDQJGFDs764NjyEZ4uDk6a+O+CnB2Oe9ma1KeU67
	QawYu
X-Gm-Gg: AZFdTZdB1j5GVWvCuH/ejZorsMYRpzarUG9m6WpOeUUuK6AQh2AkZsJg5ECzn4Gh7da
	xiP82kxMBDreeuARod8WwPScP2ZQU1nk525r+VcQr8FQ4t927KfFLM9XZ4tWygQh1gE+0WQAMbN
	gCS6RCd8yw6B2DswbOsrJbOOui5ufjjwzBwq0rcROqDrlRu/oTpYP8f/TggGONcv/yWkQDJErgo
	ODuNbgI5EsTW9DFuLyhV+VRBfiWwYWK7He5PCl816nE6a4hfMAzV04Q7lHualvCsCKEJpc3NTjx
	KF6OoDV+9euUvCfdAzwJ1Xv2SaFPWebOIZJVSw+Ql3fL2ZetvvM+GjOLu7KHF4pAOb9X3hSDX/R
	EDhtFLVWUHSDUFZvTGMWOp3e7NvaBn7dkx1+zr9XVMLmO+bhTjMv1tmm2tpL2G9CxEeus3liU+x
	IDnyZdqJqhkbwekeWtyakNOtShffjX7oFmm7vqmry4t34zQLqbYiL0vjhn8M+6/uUBIHtUhAXy1
	mW2Ele5Ne6nDW2CWx1IiofPdjkNjqw/tynCAzVOsrx8N5NbwmWEjrUdKqfESJX3q/fi5SAD8yuD
	/LePvlj6/r6qDoaVgSvW8dfgeAoYWzasGCrl9dRLTLyNW6inoL3kI5fKv30lPSQym7J5aPjA3IB
	5yZFz4O0KSDlrd5JgdVgYKikDj0Ta5mL1Vj4L4rhR04ej7a5W
X-Received: by 2002:a05:600c:8594:b0:4bd:c2a8:797b with SMTP id 5b1f17b1804b1-4bdcf8d098cmr135185525e9.21.1798117482139;
        Thu, 24 Dec 2026 05:04:42 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm39817442f8f.53.2026.12.24.05.04.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:04:41 -0800 (PST)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
X-Google-Original-From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: geert+renesas@glider.be,
	magnus.damm@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr
Cc: claudiu.beznea@tuxon.dev,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Subject: [PATCH 4/6] arm64: dts: renesas: r9a07g044l2-smarc: Document CAN transceiver standby control
Date: Thu, 24 Dec 2026 15:04:20 +0200
Message-ID: <20261224130422.481754-5-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224130422.481754-1-claudiu.beznea@kernel.org>
References: <20261224130422.481754-1-claudiu.beznea@kernel.org>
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

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

Add GPIO8_CAN0_STB and GPIO9_CAN1_STB defines to document how to enable
standby state control of the CAN transceivers on the RZ/G2L SMARC EVK. The
control is available only when the SW7 (CAN0) or SW8 (CAN1) DIP-switch is
set to the OFF position, which routes the transceiver standby pin to the
SoC GPIO.

No functional change intended. The defines are added only for documentation
purposes.

Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a07g044l2-smarc.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a07g044l2-smarc.dts b/arch/arm64/boot/dts/renesas/r9a07g044l2-smarc.dts
index b36749f94ccb..2c9b10ad31b9 100644
--- a/arch/arm64/boot/dts/renesas/r9a07g044l2-smarc.dts
+++ b/arch/arm64/boot/dts/renesas/r9a07g044l2-smarc.dts
@@ -34,6 +34,20 @@
  */
 #define PMOD0_GPT	0
 
+/*
+ * To enable CAN transceiver standby state control for CAN channel 0:
+ *  - Set DIP-Switch SW7 to OFF position
+ *  - Set GPIO8_CAN0_STB to 0
+ */
+#define GPIO8_CAN0_STB	0
+
+/*
+ * To enable CAN transceiver standby state control for CAN channel 1:
+ *  - Set DIP-Switch SW8 to OFF position
+ *  - Set GPIO9_CAN1_STB to 0
+ */
+#define GPIO9_CAN1_STB	0
+
 #include "r9a07g044l2.dtsi"
 #include "rzg2l-smarc-som.dtsi"
 #include "rzg2l-smarc-pinfunction.dtsi"
-- 
2.43.0

