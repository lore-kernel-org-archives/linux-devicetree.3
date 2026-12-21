Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854239;
	b=BCxMyq3QVS8SIms3jsC6moi6Cnb6c1Nlg7aguLDc08m6KtPhq2I0M+EoJePoWUy0UuE3
	 DLwoLTiqZTdTG6ngh+VMBSuzH0da0XqIu0dXu2v5CS+tLtmnDeaOL/sL6yzLLMHBp0nBr
	 icXDyPfwF5yyb7KnRvpwz1bEaSRntsEvOVso+NTaXJdZP1aeX+U5nXCcpe5XoPq75u+JA
	 ZT0E4JxLdL9KDV1WoxDQBkDjotbPxqQn8getf7U9COt6uRsdllU/YuRBSVJqCP+fJNfO5
	 NgXBQsO4eQNxpZ2zFV1IK+teiFga0qwRPhQP1Om3oW7UscTIKYN1NCY9xLrQttqMACg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
	b=28akBBD2z/j0AbcUV6+VjABeDeYS6MNsFHaIxaZoY43Cw1lJA2xHJYCraWnVXfAwJbei
	 g6BXc45oWhEsqcCPaa39kbhcjzJ9aIjkWy38LRYWbvjardw2hwT/lUjEpuANEYk8M7Uky
	 HhXJdogbxaJkhoN6XsH0G6rLgV8Cba6ef5RNybSctnTZ76g/qCannQKuWCPUOGs2gWISB
	 Ki+TTpVqmVj0ilq4rzifi2nz6Fn0RTY0qf4qEdZTfUAR6jBOzpUI2HXvv6wif7dZj3qQT
	 eZgnJ1G8YXFVzXfwAZGv0UQu8ZZCa8MNm6X024NxJ8ZZggtYmxTQVCR4dQENXMuwhNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bHy/HQeb";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB2FD606A698
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 11:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB2FD606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHy/HQeb
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso8049035e9.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 03:57:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854237; x=1798459037; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=bHy/HQeb5ApSVC8WOI+n/E2EG7QBu4dSlJI985HDmk4Rg/9VHy+4EW5iniJw28exNt
         BrQ84qK388b9xQLK0BKKPIsr05/TLFCWc6tHcKNlKaKXCcZVKEaKrVvWQ5Svxysm0ilq
         TJjKfhnoJlFgRFeHVRp1/DrAkcHIiJKRtr6mdlqxd6iqXdrrI3aLjs6ktJttt350gO8+
         jDunUdxpFYRg22WmFS59/cD9I5xJ7m9YEnLa0t6ImJk+ZvMpu5+7677szoCgX6coXw9u
         AEIPG7F+hHYowF5ndzP493hKtXhWi2Oh5Dh1Q3rt15xdmCtlgfliaVM97FFfnFB0FbnU
         +apQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854237; x=1798459037;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=K1+KeTiOm+hkH2dQZI/JMMnwkNUOVNznOv2CIzggbFJQAV2rzfdrjzmZNRVeUsojj/
         ohiDqgIXE0PRurzEYhg4FpCJVm03z9OmgmecFqDCZOZ6WAd5QP1SKBlJV0LKRY4vgD/f
         8cI6ClyUO3baO6wndbfzXSDo+KZ3P/TBBaPoBeJcA23qMJh4h1S+8c92tJ2Vyc0aqsYx
         UjGFm4cE8wl8tDX4FD0pznMaX48rp4fXiJEqD7Gu12JhP4yqTj1fvh4nMkxCHuUXRggT
         y4lChlIEgsFeknBcPC8/Pdey5FepztHyG5mVZle+NWXwWwncL5eesiql5vNiNKV90xAK
         E4vw==
X-Forwarded-Encrypted: i=1; AL+hErHIDzZkhULoQOqXP4eI5nZ37GBhs01BJWt8no2zHLCZDbSezOQigDJgq2H94wO+bo74atGdQPhgbIhr@vger.kernel.org
X-Gm-Message-State: AB4q+uElgGS8Mf4GmJnnXegDjjiyPmtO+B1rxLjzTjPmTwClAAt0MZ4Q
	hP5k5NoSSnNxG3QRSAOF9lBy0vT1wC4ppQoCyAMG7EWwvSwXvJ614LlY
X-Gm-Gg: AZFdTZfo+O16g8hOJxQXLJQ29uMN3MCbhS0xOZo3ty3MpMeQcloKfvUPUxpE3vXYOG+
	Y2EAbLolfZVoBFPtySJCD0d/+EUFmbSQa4+ulsBfQpiupnEdftajKXSg6KibEdGEEC9w5WMro0g
	Ia3OMJOozxNjI/Li7bhMrE1aJs8SuJvP7S6+DDU3BEZCY3OzMO6sdEkv5Q5AXMwdkvmFknf0GZG
	WhWA0boBtBd7mrT3gX9rtPRm8vo3ZkQaycWTVqcFV/9t0Qc8uPyS+mp9dzMSF2zumxqHcjSiF+N
	KRDsovuVkUuWJUj05SbHEFZXPdpKyxkr8yq1gSb82ugpPTT1Agy2esTqcHj2+mE/jI7z4mNs/RN
	b1VDwOzkjRe+1i3DWmY055toBSbqks2WO77CpxNEft+tWmVmdKkDffEFLYgwzAVWBYL8lkTaj5+
	N807Xc0LmRglhaBbH3qenZOmYxmeWREz5Qyhc01Y5wILJJ7RUTvhEtgOQOSfXZ1Zqcjjd1Zjf32
	Uaml95Jo6eUqujOV7jrDMzooLkQiRhDT3zrUSycMKSoWcXK+B2erO1N21gtOWbLEdKEQMHbg2LL
	RZNV58zy08TpquPle7s2ZkE7yB8FHt9EA5T9gjBAVn5H8HgnxJ2CiGo2K8Y1n5RIAwSOZPN9LXo
	57uduLkBpJpSt4bKha6al
X-Received: by 2002:a05:600d:82c6:b0:4bd:bb06:c60a with SMTP id 5b1f17b1804b1-4bdbb06ca40mr67709825e9.7.1797854237019;
        Mon, 21 Dec 2026 03:57:17 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm210194635e9.11.2026.12.21.03.57.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:16 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v11 01/05] dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
Date: Mon, 21 Dec 2026 12:57:10 +0100
Message-Id: <20261221115714.99826-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115714.99826-1-midgy971@gmail.com>
References: <20261221115714.99826-1-midgy971@gmail.com>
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

The RK3568 carries a single core of the same NVDLA-derived NPU IP as
the RK3588.  Add its compatible.

The RK3568 NPU has no dedicated SRAM rail, so sram-supply is required
only on RK3588 and disallowed on RK3568.  NPU power gating and NoC
bus-idle are already handled by the RK3568_PD_NPU power domain, so no
rockchip,pmu phandle is added to the binding.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 .../bindings/npu/rockchip,rk3588-rknn-core.yaml   | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
index caca2a490..e5d093dad 100644
--- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
+++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
@@ -21,6 +21,7 @@ properties:
 
   compatible:
     enum:
+      - rockchip,rk3568-rknn-core
       - rockchip,rk3588-rknn-core
 
   reg:
@@ -75,7 +76,19 @@ required:
   - resets
   - reset-names
   - npu-supply
-  - sram-supply
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: rockchip,rk3588-rknn-core
+    then:
+      required:
+        - sram-supply
+    else:
+      properties:
+        sram-supply: false
 
 additionalProperties: false
 
-- 
2.39.5

