Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200261;
	b=0l/2yAHO3h5JrZHPBxjHylwwj2fG7drVF2pXwyUGkmq7C89Jz01VkrN3SVydbQUZB7zW
	 G2HCt5O3T5bqJS2NcZzgaKsh0Q/txOFzlJAKRORvimSYDxryutybBECulbwLcXmENsXNx
	 MgXeX+eGRtKcvAbyC82n9WcWdDEdECgAzpQ5FotNSYqC9huyHiriO+P1+0+gFw1fycOoO
	 5CcovRTlX83z5b7A+aGDi+gADjl51RMKaI5KSO/foU7DSiqjU7di/GP5Utj1qvzkpAu6Q
	 ZwW2NVgdgGoVNTZS5wLOnz6AtnGrqQCGXQPorL+x3ZwZN2b+o5rRCX6vEBDf22WwXZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5gszBpIRSUaLeVeYa9wKqzdX2FBxljm5NfcmKVf/pYc=;
	b=RyYM91puElQeLtO8PjrLJkkoHr24jmO2awuDFEN19SdP/lwQZuICdZD0FtQksBoiyvHB
	 EG6B5k3Rmp6RsRmxfJIyyRCMiArzPibEex+Y0k8LKcJxCqgQGDpmgEsUjB5zfrUUy+iVS
	 rme/VX792zaud5ItG8L8GvlpZ6vTxJUVlJSHQVbKycShlHIq9J4cTXCbFsm6p7KIM/Kcc
	 eD7bIUJuKRKRsots6rF3nTYj4SxPKylhkN+RwokOHbHWwRSbQFx7ep0tCDMLmP2HZMeRM
	 2kH/yiGD90scIbT5ljgQvEtypP/UCGHeWuqznABxaGFIA5/f7wRRWN/eCb///vLsivA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bLz95JGa;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66EBE606A682
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 08:31:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66EBE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bLz95JGa
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cded697ba49so2359319a12.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 00:31:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200261; x=1796805061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5gszBpIRSUaLeVeYa9wKqzdX2FBxljm5NfcmKVf/pYc=;
        b=bLz95JGaqz1lvw3bm4oKsL8mVXjn+YXb6jfqcSnpQCR5J+D1xbCn+v0o37xqo/RNel
         LGOY3/vU2Y8RTH4651jFxvlY2EaYj+yRyo+1p/wpA7PgpRo8BB+ooC6A+OWLZ95Lu7LO
         PcN2oirjhsq0YbTgGP1bnqRf2oeleMP6DU4bY22Jt5oOqUye/1QDgdPiR17PiWo65eyS
         knFV29cERhFi7iXIaAbA2IEKvu/IjBEin656mE4Bc5tBleJBV+CeUHxsAsCR+vDYXuTv
         Apw4KkEesObEoUkW+CTppWoFV8UCZ2OQmUesBQ/RViEa1INU2YQ2ihPrypVHV/Jbb8zr
         eZIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200261; x=1796805061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5gszBpIRSUaLeVeYa9wKqzdX2FBxljm5NfcmKVf/pYc=;
        b=fVh36ih3XDpzV0E6iRAl2nBnOrLVrWx6NCD7QjEuXLcjp2VEqx3ltkfybJ0kpQFOxM
         c9kqO3Ab2ym0dfA7C7KKWkymD/4jefJrB9ir/V64pei7VNH/Q9cGJcm+2WsP9dXJSPnr
         s/cgWhy64WpM6eLYp6A0btTs5bOJfgzBKNJtnclx4gSgBrI0EWAD5MTHBAk/zG6Wn8tU
         jShO/pAxlqKRbRGW0Os4aL7Ozyg/JkD5bONgilaRaqHX0Fr83QFK1Mt10RzYn8NsL2h9
         Uw5V3OuWYCblliD1r1hn+sK34JcnTYteuPyQ23ZtmRePbEGMEoFwLA0rkXpQCPAxCMRP
         kOEw==
X-Forwarded-Encrypted: i=1; AL+hErH3h3ASguYxN12zu2oj7QRbuX3zHpbA5+hcvbwKws1IMqAYavZ3kngsdlFKLuBSYQK6Npdxhds1aQIb@vger.kernel.org
X-Gm-Message-State: APuU4Z+WLuWSURp+5W6CIRb84EDb5O2xj29Hfbnyp+zJvZ/sfjLojwtb
	yVj7yPbWehkqe7sm2cwaK+CFKHxDuoziDgu8VbAIYMFdbec3My02HFBR
X-Gm-Gg: AZFdTZf4Rr4QIMwefrWOvl/j9cD2qYNjCw5CuHdUf8RsZ566OmpSvlnl94dyIp9YuFL
	HpRVD7VURdyxlNnUjMHw54ilE1isd2XKILskjjkUjG8xwSnGWjrsSP8Z8R61A945qEMZJmtQuvp
	R96zPuVCG6Z7mRgi9R7VJ1aiIAWA3jGCYOTffgFr2l6u7t4CahaxIkT7My+EHBcUFuID+Be4GAz
	gvktEUnxfSdOpjQonNnucBl3p2y5yQsNZL/AViDe4HfUSMWrxHlLKNYiXmeXWfl3BKJUW9e7liP
	jOiI9TvCFgQeUq6Ju9Xz7SQXnrXTo5cDAhIpdczkPBydQcgObdLOE3kIepWGVWsTsmw0Hc5os5t
	rCwZnp4VMB1XaryCGMc60/IH66TQ7L6hWxZrBi+BlOF4q71z5jvbe3MHVPYTj49vedLb0RiRyWg
	kcARrSucoytM6FzYjLKnAy3l36m33IAeWXk7m67J61E7DgodiRPG6Aj+8lUB7fGj1hoTDwtNX6b
	ufRQymkGdmwoejKb69I3FFsTABRLuzNiqJdFAbzPUgY2ItcwyOAehegBDSr7vv97E82liD1yx+J
	9gfbu4A+q4eXeVGOPe7dJQJdKxCvwJNVs1ut5A==
X-Received: by 2002:a17:90b:2b50:b0:3b0:9a1b:b708 with SMTP id 98e67ed59e1d1-3b41c98245cmr39743851a91.62.1796200260703;
        Wed, 02 Dec 2026 00:31:00 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5b59f520bsm2296822a91.15.2026.12.02.00.30.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 00:31:00 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v2 2/3] dt-bindings: arm: cpus: add Phytium FTC310 and FTC664
Date: Wed,  2 Dec 2026 16:30:45 +0800
Message-ID: <20261202083046.13304-3-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261202083046.13304-1-idleassetsd@gmail.com>
References: <20261202083046.13304-1-idleassetsd@gmail.com>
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

Document the CPU and PMU compatible strings for Phytium FTC310 and
FTC664 ARMv8 cores integrated in PE220x SoCs.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 Documentation/devicetree/bindings/arm/cpus.yaml | 2 ++
 Documentation/devicetree/bindings/arm/pmu.yaml  | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/cpus.yaml b/Documentation/devicetree/bindings/arm/cpus.yaml
index 96136b70da..658da1fdc4 100644
--- a/Documentation/devicetree/bindings/arm/cpus.yaml
+++ b/Documentation/devicetree/bindings/arm/cpus.yaml
@@ -206,6 +206,8 @@ properties:
           - nvidia,tegra132-denver
           - nvidia,tegra186-denver
           - nvidia,tegra194-carmel
+          - phytium,ftc310
+          - phytium,ftc664
           - qcom,krait
           - qcom,kryo240
           - qcom,kryo250
diff --git a/Documentation/devicetree/bindings/arm/pmu.yaml b/Documentation/devicetree/bindings/arm/pmu.yaml
index f47baaefcd..49976c889f 100644
--- a/Documentation/devicetree/bindings/arm/pmu.yaml
+++ b/Documentation/devicetree/bindings/arm/pmu.yaml
@@ -79,6 +79,8 @@ properties:
           - cavium,thunder-pmu
           - nvidia,denver-pmu
           - nvidia,carmel-pmu
+          - phytium,ftc310-pmu
+          - phytium,ftc664-pmu
           - qcom,krait-pmu
           - qcom,scorpion-pmu
           - qcom,scorpion-mp-pmu
-- 
2.54.0
