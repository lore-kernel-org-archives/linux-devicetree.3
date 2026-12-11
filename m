Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997531;
	b=UEwoYV76Hw21QLu6I+haOTRLXIhUMePAUUnLlreRZOaLTpnWbW2RX7uL7TBZxHXsrrtv
	 DRHQXP7C5lWJABNC9wTFxVl888ggu/7dzHrexvtK28CxNW/HkBatV7YZ5vH1DSbq9/K5t
	 28Xe+2C10m7eDn1qrhz/97nVXwdKoD1sbwMc3btNBwVQo5tCgSlw/ag6dzpLtlNC8pYlt
	 axD3wkkcGmxLWL0MQGMeCKLnhGg3nnCh+TUF2Ii908noPQtCbTXINVGrtEw3QHhGazX03
	 NL9bU0sDgRwanlMNDgShGbr45XfKyUUw78QSO03Ar3na4n+BYmixZVVTgnZaHdobJGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6AwZbUg9Oq8HJ6GZjPE+8+uFXsTj/kt7D6Y2b/88fK4=;
	b=5XJcFB+ZEThhql54TT7UfzF6SU88MUdG9m65thZWYzIos2aDfLmBUAq4ODQiGVDOJnys
	 kIBVINYcD2drdbHuFr/thza1y+KpPjR2yS0duQ+bi6sbbxnQpA50SPMDCkGOYbOOu+Gwc
	 IbICw6uyDNXfNt6C3K/9F4Fx08uW/Zi9ib05OVcsE5+z+vrj45vMu5CbeFnhdCThwnP6W
	 Icf4NvWugRF1NudYcV0wEeQnNvqTQuTFdPPZpkSvG+9uUkFfduUtHwAEmQvc22ezj0Y4z
	 zsnG8Vy6bHk5rmD92vKJ7kCLqzvQjaj7ghRvAWe9m/4wsSV1bfiUfckpWFOQ3cBAXKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KrG4dRY2;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A019606A691
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A019606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KrG4dRY2
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so5784335e9.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997529; x=1797602329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6AwZbUg9Oq8HJ6GZjPE+8+uFXsTj/kt7D6Y2b/88fK4=;
        b=KrG4dRY2zB1StlMtSgjq8VXLPGOGWo6pyH+Pe2cvHure3GfLU1hVEMS0/fyMwpOn0u
         Jbu0DIoYSO/mIVIt9thE/OsSJt/IUdlqQXJnL2SlvmdkpNo/3uV/ZiP+PU16H4Sqf/DW
         yiCbH2jXgHVbcW6xUAW0R7r80Yh6qx+vNiN+te7CbhnZUQeKclOmv6hrKs0poeJQ/qau
         8YNObYF/R9jQFY8lwB3z3YnCjH5oAshFaRmavvXZX2F3FYfDZiVI34TTv1LYEVXcSHYf
         WixE1hV3QrXtOhhN+eglwIzQz1rrDbT1sCdWFu6WjxWFPMGTSbG7IkZ5btg3piztmTXv
         BEpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997529; x=1797602329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6AwZbUg9Oq8HJ6GZjPE+8+uFXsTj/kt7D6Y2b/88fK4=;
        b=IypkFADQkh3ODnzmdr8PjEsAz282KL2LvJtOBtuQqh/5YVNfhMc/H/lB4eBy/frrIA
         6+dRFAlLQvJsCN3hq+ZVVelSs5yl0/F5xex55lzaWojhNjS7jNmodkmob1zPC8HEvyWC
         /SFdisGuH+s6A3HB8J+aOCRLpUs5fny2hzbf0Jp0gGsF84NgNCunP5hyYELL4c/3Rvcp
         jQBBtiH5GOVkL0j19N9Z3rtcKeJar2+VY79nnNwnoro8ZeSd6i6O/mdT/AYeOh5Mzjxa
         eCHYNkanH7tCIR2e3pAVHfy2MFyc+6+SvkTcS5jBIEl9IRaFFHn0+EqKvjf7WKz1/tvE
         LR4Q==
X-Forwarded-Encrypted: i=1; AL+hErGJp1VYf92EieFVQUHNl3tErF+oL/Y8u5zA4+LOUmnDP2pejSK6y2GOg0plBJG3Mtq+9y68AEhp2FRl@vger.kernel.org
X-Gm-Message-State: APuU4Z/4CMB1kU4/84DvUwGsgH7HAGrlx6S1vttlOaJqpExOuWigh2e5
	1o50o5dCWPJfmfyPylakBEEcsouLaVq4JwTK8gDT1mg/D0EYWSQuDumP
X-Gm-Gg: AZFdTZeXMibZCBgNXmsUqp0hus+wI/0+aO00gFs+dUOEN8aCXVoOOWPjB3kN46rgNNW
	XHJyWz6Oh6ijoWLAvZ3R1llbgXGaUY3jLICPpnfAfPqVKKhQi16re0oV5Qa85cbyx6vBUswCnmL
	NlxSYk5v/BDanZ3trtjn+C5e5tCiKQkkcJ1GW+KmkSK5Y3QJdU7aile1CnDbYScHyvBZLexbQ2A
	IXMcDOQDZN2q4bUz+MQL1olIHWyPDqd4B+u8mhtz15FKBL4VHbuCi1BJ0JL/c6EAThwb4y7hS60
	by8XmCnKLpyiucpiorE5ovspdoTIJ6wlxhgQRphR3kxeX6vTlcN4o4pYbYqdA4TvPmVGP52YsCf
	AnOvHqMfd610Dd43oSEsIzO80OFc9RXBxWEzPMUsyANYPeHUWkn3MubpZvi0KK/ZDNWD5+y3S5e
	HxLyvrxUGD3X4KWNlamq/eMQbc9enMr5s7u2sVbOZK0fTGIjnFSGwHR3zJN2zrv2xZJun4ZR4Rn
	tDTrLV5YzJcOCz7nj0ExFGmrArw3Tisb2PB3W0qgK9g4Tmlmn0lpJXrkOOYNseV7PutyWPJqS9J
	qc691qOLC8wRdqeq7c/JP3sWvJHXSh3e4/CocIj8yTJp4gsuSyc=
X-Received: by 2002:a05:600c:c4a4:b0:4bb:6c71:b269 with SMTP id 5b1f17b1804b1-4bc27bdc454mr50167445e9.28.1796997529473;
        Fri, 11 Dec 2026 05:58:49 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:49 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@0x0f.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 5/9] ARM: dts: sigmastar: infinity: Correct opp table name
Date: Fri, 11 Dec 2026 14:58:33 +0100
Message-ID: <20261211135837.1216279-6-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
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

From: Daniel Palmer <daniel@0x0f.com>

The dt validation stuff expects the name of the opp table
to match a regexp and it currently doesn't.

Update the name to match the regexp.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/boot/dts/sigmastar/mstar-infinity.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/sigmastar/mstar-infinity.dtsi b/arch/arm/boot/dts/sigmastar/mstar-infinity.dtsi
index 441a917b88baf..40e38d9955421 100644
--- a/arch/arm/boot/dts/sigmastar/mstar-infinity.dtsi
+++ b/arch/arm/boot/dts/sigmastar/mstar-infinity.dtsi
@@ -9,7 +9,7 @@
 #include <dt-bindings/gpio/msc313-gpio.h>
 
 / {
-	cpu0_opp_table: opp_table0 {
+	cpu0_opp_table: opp-table {
 		compatible = "operating-points-v2";
 		opp-shared;
 
-- 
2.53.0

