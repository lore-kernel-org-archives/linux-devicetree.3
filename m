Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544649;
	b=JVXgM89l7xmgmhwF5/duQttYkk0/z0W1OrbbTBpTTTU243AaCVLGwoRqG8Sw1eS0LbNt
	 hWbLf80fdxeFqRzSFhBQIJSnk50fyP6z7GhK1OTLEEShifF5rivAATUCLBRP030YVWRoV
	 peXSsW/5p1WzGqwbtCkdfUzAHVONK4mlgw2nN+py4iF2vAWVQ5v+LP2Z0LtfGrs+QNYZo
	 UgzG/gftkXVMjXRL2hvlBKkhf7yDdCQFukRd/qjh+Cu84ngRfSGOm9Yf4Oij94HoQH22G
	 T3lRGsG5EK5Ud9xCQ3xXYZ7H5EEX6zqerF/yjWDiI7PB8+T5BE4iafXb0ycQD+XNXlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=PaQBBg1MQp9A/Uso+aNtFqHLMTxW3qpA8+XQaxNyPnU=;
	b=sD9u+hfia/d3SQqF+m/mCbqIwi4XHbuPYF/bAsc1S2NU5G7CQ3QTtLw/eLf4P3iy9elQ
	 kW3UsdloTqtnuf0NtBGEu607xXjKtfttnzpVT+ueA5v3SPjrajof65LotbusFurkjjUyt
	 X1Ek+8wOvL/FX94GWmLWG6YFiSdR4f0rYvTzCC9SJwNvRChaeVdAv6DVbMGMB0yQaRgm3
	 AAleaShGr/d3a6PTJvBsv99hkOGRs166qiBa4hr1zP13+Xbpa5gAJ/37daWAcryvzs3Qr
	 tDb7jT2V3O2soaV1XTgnuTzZelm6Gsj3x0jxbuzPz+5YbT3JzjiGcp9USC74c8+kZTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bmbtl9Uy;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F82D606A683
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 11:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F82D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bmbtl9Uy
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f16b07fb09so1185705f8f.3
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 03:44:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798544648; x=1799149448; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PaQBBg1MQp9A/Uso+aNtFqHLMTxW3qpA8+XQaxNyPnU=;
        b=bmbtl9UyCb72GYtpo4KOHlqbsgukjcXGQwwDLfP5McnEKb3BXw/YaUglEEY8SAnI0L
         JwJSWWfdawtN2HT1E7HTcDglni9PKESxY4aTDEVfbu1QbwHIXgFdrIFNzFpW0S4eZxZF
         vcGmDAcO6rvZFuXA5vgGV/5PJc2CGcbMMllFQi6PP/oOwJKF3d/4CEWM+8GZLwElmCdr
         TO6SAU8KaVJuotWk9dtJSeV179JBaK9P58MaLpBF8/wC7Xy63axPkHd9wsX6Z70GhCyF
         wLAzk3RlQZDShv6ikBAjWx1j8eDs3jlTz9OwziKGfqaKAl2bAirO27WHETXz3cg0LFi6
         52Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544648; x=1799149448;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PaQBBg1MQp9A/Uso+aNtFqHLMTxW3qpA8+XQaxNyPnU=;
        b=Nh+S0eWX6H3S1pG64DbMeAueF5hDQ4YLJaimKWOKsFzI6+Mg/17ndpem3tabizKaKX
         T1XmGZ9214diXZyENYP7dn8p/02cI/mTlO/6CEDHGfdqZafCWmHwtbeDNQKY+ra7tH1p
         Kb6twOCJXvaDM1uA+fnSsw4Xr/+L4xACpHpJoHZXwcYOAjmmDrgQru5IS5dVYuDfmmoM
         Pxssfd0ZPZ0k8I8/qI80mg2VnKPZpZmEksE1B/vnu4Vw4dH746Vs6+Dpc7bF0GsfBDqh
         7HxyP0Ch4VFyxxv1HGYZBrLpdF77ENdF8FKSF+MCHwX5gCgln6vCe7FbtKnNUtkkm4bY
         mHaQ==
X-Forwarded-Encrypted: i=1; AL+hErGM5WBgqyLlED/8OdJnTsoYIMQF/tjiHVv0Ns43x+LLIoZ/LUK0r9gRKThUIJha7W2y+Ko8tlWgv3pP@vger.kernel.org
X-Gm-Message-State: AB4q+uHvN84t+MueMR11wK7yXJVnwfz9QxruRKj5W96mtlYxkcWk2V0I
	YrbV7+hJF9IPyu/S6xa2mBOF9+kCShA9xkU8ZFym5IHUX/ooizmU94JFh8jNYV6z7yI=
X-Gm-Gg: AZFdTZcP+XOxw1QlLyFZ9ZRqXZTX5Ytpf1n/rnGPToQrDWLNglZPoS38sOuS+O21RxD
	0j50Dup+3VPIkKP640f/UPFjLz19zZAprimqgm2aSR0BnsMAdwPphtOTJ+cYBxPGjCWRaZg89Gb
	aU6UL7yq2IQ0dk9d8ABkBQH1/YRO+AAqR6ks2tmGSqypMuBFU/c8MCN4GdDRpzZL8hvE433U69T
	Uu7PiABNodfPc3F6H3cUMU/ePQhB1W20UWPBekVELzHCAw+nk8jmj3Z1/Z+SPBoSk98qA6TchFQ
	6aRA5vdyvHz/bQM94NwiIsN3jyTVTjJGlgYXt7OI6R9PdjAILoLi22ZAKtoPhhhBrWw7ssa/XkQ
	lD093m1diKenR5J7Qz7rh8zdV7l5Fz7zLjqTPexhljoKN56x8MkvaFzyhYdOzV109u+O3W8q4DY
	yh0SZpAgD+d/Ho9XT5/XX9cKF9cfejuMLFWzh80Ix3gTvQmNoWS5ghDr9ddjxavirklN2fJJ8LB
	uj+I2WcDsfugMsKsZw32lIhu1pQE3PrIvc8ooTzUChcCJzWOb3uGLdvoYYbtifYOonXwh/d/itu
	pol8giUQMBzQ7Z3C4gERVhcBgkxmeVqe+VAWLXabyDoC0DXWzSyOtEFHtQsLXI3Ib2EOksxFkrV
	2b3IPYGRbjUKeBVA6If9S4IheE7tC3zGFZWHQNNdXu/l7bEcT06hw4Eoo/trEEKWH6PnIiOulHc
	RfX/8=
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr367302685e9.24.1798544647839;
        Tue, 29 Dec 2026 03:44:07 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm775495545e9.9.2026.12.29.03.44.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:44:07 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Tue, 29 Dec 2026 12:44:04 +0100
Subject: [PATCH 1/2] dt-bindings: clock: meson: Add S7 audio clock
 controller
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
Message-Id: <20261229-s7-audio-clk-v1-1-3e46e97f5e82@baylibre.com>
References: <20261229-s7-audio-clk-v1-0-3e46e97f5e82@baylibre.com>
In-Reply-To: <20261229-s7-audio-clk-v1-0-3e46e97f5e82@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Chuan Liu <chuan.liu@amlogic.com>, Jian Hu <jian.hu@amlogic.com>, 
 Jiebing Chen <jiebing.chen@amlogic.com>, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0

The S7 audio clock controller derives from the S4 one, but it has no
PDM, eARC RX or audio top clock selection, so it can't use the S4
compatible.

Add a compatible for it. Like on S4, the controller sits in a power
domain and provides resets.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml b/Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml
index 75ddaf8d8091..a1b32c20c209 100644
--- a/Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml
+++ b/Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml
@@ -21,6 +21,7 @@ properties:
       - amlogic,axg-audio-clkc
       - amlogic,g12a-audio-clkc
       - amlogic,s4-audio-clkc
+      - amlogic,s7-audio-clkc
       - amlogic,sm1-audio-clkc
 
   '#clock-cells':
@@ -120,6 +121,7 @@ allOf:
             enum:
               - amlogic,g12a-audio-clkc
               - amlogic,s4-audio-clkc
+              - amlogic,s7-audio-clkc
               - amlogic,sm1-audio-clkc
     then:
       required:
@@ -133,6 +135,7 @@ allOf:
           contains:
             enum:
               - amlogic,s4-audio-clkc
+              - amlogic,s7-audio-clkc
     then:
       required:
         - power-domains

-- 
2.56.1

