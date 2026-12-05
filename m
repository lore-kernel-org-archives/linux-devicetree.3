Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796460645;
	b=Fz25x8Vu5q5LFQd3MrMIIGTQ+DibmnVOxmKbH+z0FMbs9ncl1morlP4CoyF2gxXcgw8U
	 6fw4GKDljNyD3diSQ+u5Je63FT3PlQNa7xvr1m+Aj1/9jnAvv6BtEMurZepwXFrCvPTcl
	 i2Fr9bvRSNjGV9q/KNz90otenIHoLsMN0VA8oYyD/LT+hPTTVCcJmgnSLQxsfOlMDUhID
	 A8q3WRkFRLoUxn3Qj7+DbqVu3U0ELL0pdMMgmsAp1P6sbx8AJKUVJF1hTTjS0jr/XX0kq
	 tLU7KoqQdeBO7giRcUnjElZhygPIvaXcOqX/U7p3m/eqVIDV+BmxHpI3loi91nX6Ffg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZEurzUDELZZGg5ciJzOXR7aMBt5XeShFJMeWWJ7iaSY=;
	b=UwMoFOUqXdhWRTziY82U0YbW8Ykc8L2/nV+E84Ze7EqgOJzt3pVwU+/BZAQyUP8S3gfy
	 Okl4kkLyZIY+aRL0b7dvX97+zM+rcb+ZGBBGT+sIGMDexRfXr711he+FUIT0sEEcJDofY
	 JKbqriEfYCBTj1mLzRB8ut9Iqj5xQNYAkjygMrMzTw5cssWDfZ874tKe7J/Q1CMZ8df+t
	 FCgVNBIKjaJx+5O7f+5cUKVMneTtza3HdOH+aNbZfJVoXRxYxfaUc141rxMBGhaNGbBv4
	 uLJz2yhbZ/CTf2jRyIUiOzjXoMWDDIJY9CIsBQBwiYnTZyyiJXYKB2wvqIo5UrxE83g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QjhQdU7A;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4CE7606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 08:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4CE7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QjhQdU7A
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0464dd6b6so11989855ad.1
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 00:50:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796460644; x=1797065444; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZEurzUDELZZGg5ciJzOXR7aMBt5XeShFJMeWWJ7iaSY=;
        b=QjhQdU7A/CVIt4UidX2U2vB/wDArV7bffF5Qk5aMxXlvkyo3nqxhOjUxR+F9ikMrLO
         J0rD1Fb4tbOTvMO6xOfMwN1wNUuEhh+7iurBw6uYf3sh456kWsDIT5JNPOEpGrBtsxH5
         QmqeAiuz4ZgM9sGSU4Cdga0WA3vnS7VHsuC0ZZ74GCmMFjrxVBXuBkru+u3vCv/QMWeV
         iufdH7J5xSdUH5nFjM2BlVSaDWLPDQoEbfKSfzk9xgBiftM1U8zpJLuNA3quHjhNpymx
         oqZOw1hjVMUp743f1WI46MhJXqTjqb4JQwzUfDUCMkGELlYZaunEbxh7QM5ff4vxnZbC
         uwaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460644; x=1797065444;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZEurzUDELZZGg5ciJzOXR7aMBt5XeShFJMeWWJ7iaSY=;
        b=zY117SSOsgxjY14WG+R+4ujNGKrM0hz2zjxppQJ3NGRbmoJxg7JL/URIgyv/fn2EbR
         Im8uGZL1fKrFPIP1cE73DN7vb0V5JjRcS1fC04CeKghdDZ5i8pAT6zZzZKlGYRBFgBzE
         LIqTFsDXrhBpb5aAkNK6OYXne9zkPmGFKKUuPyO2P0GzvKyhSFoLnvncjSTPm4NcQ5oX
         xnqhUOluhK5DNOV5URuZ/c21EUFfAnzZB7eoFHkNGCEA3SdarilsUXnl48h/ng8R+pIn
         5eYDi9G/zg1qpD158HdeoCrAurp7lQr8AKJx3gUa8Nxihm7bB8lzN8Qf4nnZzX9MM8S5
         YZww==
X-Forwarded-Encrypted: i=1; AL+hErEeTDRs33eXKc/cUFQJJO82Pm4qFIaIgb4xIH7v2O7uMxqa1rEzTSpXlI9ETuHloQguZ6a9iUPuYdin@vger.kernel.org
X-Gm-Message-State: AB4q+uE8yGmq+uFotAoXFZNIwWYPIui02Biu4jHPJnVZNOj3UV/+FXYe
	6apcCQv35SfomuUwo5oKWxzou+b3jqZQ0EnTrgB5ngqIHoTmX7O36/r+1bRttNnQoA==
X-Gm-Gg: AZFdTZdPCZCk7cCp41xyM0+Tqkh3cUJDtDDJoCJ28Y61TRrJm31fwN9HNtMcCMgtyiF
	eK0KvB2ip1CmukoO9QlzosAQrmO5n20E4dEXrvdv2DeZCCKmyLclxJdkVcd8oHLWwDai4DCuWBT
	iGDoXugtYP9Ow76HZONVeN+JXk33cjFKnoANtTvBStQZyi3t5yxjV48F0geLEm24BlwL6PkmpBb
	6wEk9y/PPwtwZ0vjgGZvp5ovajOlkq1JoVH2b20J8Anc8YulygMo/tBp0uiDj92TmbXpdG0i2qI
	CSV4V7lHrszTPZBdJ9Ebs3yWcK2CKTfZJTYe1EiCZ6G+r8fscGf0ufzo1TjovEoe3r2nNoGqnSe
	xo12Osih2cFu0GaQ5cTIpQfAhIok6AtJmz7DKtENrMLpNi1K80mvjM/HyQjDnJBU/IkV9/Q97vj
	QJYhU8QL6xEBVKfs7dKy0/ovBOj9wmyEOexIs6LaTvsX3GL2H0EBVve3SMgPcSHi8JssmfErwqQ
	Tw8bxk6c6X0pc8qrllZqG39NAjj7NHfkicF8z26bTzYOGFV/EeYRwQF+/7VScRYmpkuqulmZtUm
	uwvPtFM4MJkPu4stD323WoFF3qoCtpQKTOqfp2vIeqBlMzMnFOcOriLSpcNtzWK1+omVfxKx7zt
	a0hpyy9iVtY0a4/M7eBU=
X-Received: by 2002:a17:902:e542:b0:2e9:3dd2:a8fe with SMTP id d9443c01a7336-2f1ba12c5aemr45530145ad.21.1796460644272;
        Sat, 05 Dec 2026 00:50:44 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791d62bsm24884125ad.39.2026.12.05.00.50.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:50:43 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next v2 1/2] dt-bindings: net: altr,socfpga-stmmac: add altr,f2h-ptp-aux-trig
Date: Sat,  5 Dec 2026 15:50:31 +0700
Message-ID: <85ca7cc115d8eb9f17535707275f7163e1f236a9.1796460469.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796460469.git.jjc@jclark.com>
References: <cover.1796460469.git.jjc@jclark.com>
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

On Agilex 5, the trigger input that an EMAC uses for external
timestamps, auxiliary snapshot trigger input 1, comes either from an
HPS pin or from the FPGA fabric. The ppstrig_sel bit of the EMAC's tsn
register in the System Manager selects which. Which one is right
depends on the board's FPGA design. On the Terasic DE25-Nano, the
trigger can only come from the FPGA.

Add a boolean property for an EMAC whose trigger input 1 is driven by
the FPGA design. As the FPGA design is often loaded at run time, the
property will usually be set by the overlay that goes with the design,
which has to be applied before the EMAC is probed.

Signed-off-by: James Clark <jjc@jclark.com>
---
 .../devicetree/bindings/net/altr,socfpga-stmmac.yaml   | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml b/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml
index ce1bd5f2c470..d634920469e4 100644
--- a/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml
+++ b/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml
@@ -130,6 +130,14 @@ properties:
       Should be the phandle to the emac splitter soft IP node if DWMAC
       controller is connected an emac splitter.
 
+  altr,f2h-ptp-aux-trig:
+    type: boolean
+    description:
+      If present, indicates that the FPGA design drives auxiliary snapshot
+      trigger input 1 of the EMAC (ptp_aux_ts_trig_i[1], used for external
+      timestamps). Otherwise, the input is taken from the HPS I/O pin
+      multiplexer.
+
   altr,f2h_ptp_ref_clk:
     $ref: /schemas/types.yaml#/definitions/phandle
     description:
@@ -196,6 +204,8 @@ allOf:
         interrupt-names:
           maxItems: 1
 
+        altr,f2h-ptp-aux-trig: false
+
         dma-coherent: false
 
 unevaluatedProperties: false
-- 
2.56.1

