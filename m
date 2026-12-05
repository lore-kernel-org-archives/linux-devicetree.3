Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796485067;
	b=Iq3E91/P3rUZeQxXXl9DDExJV9tpcAntJ5SlObIBE8LG5rRttAycY5QF21qiF5qp9pYW
	 fTCZguDg/ObIXUOnELU4NBE4EQW+2RkSXCRMSbMHjoQKEkiIneTu/Q52vhnYNlHTn2XOM
	 NaRCuxv7uicizRc+1W4brgASbLD9xoRk900YIpMX+pZc5bRc6nYlfU1TI/OPKa/x5V/qs
	 JceVJVJZB06+48QDrIwN/i9ck9FobZFDod4CPknRQnvX209xR96gVeWh0bAn1K53mpy6i
	 mnxWtgE+eFlE6dNNH65c41HeAnSjDZFkE5UGsdCogEHqU8t4DBv6UYhkZgu6cwBSiDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796485067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HnhUjCEjcKhvhO+NQCkY1gWG3OcpMr5BgBLECpuZtTQ=;
	b=osTeBfWl4KN2t12+dvsE4lx82LrwPGtkf7kbnKooth4dkwXDwukewEcky++i0ZS4u6m+
	 b235oUHbKirX+j8oWdofnLV634hEBjr/w7EG8EfzX1UXGxjTyHexh5JBNEMWycDhGosXG
	 t79OLnLMhnDFywtRBuvjPZaFO7K6HGvotvF+UWQL6rVV/4JdkMF5xOHXnAHsalZa+J8GO
	 dMwGHe7CwyB2arkGywNqisGyGxvzoc+VnSzbQuojCXTTruncbnqAb12aPakB16jdVzZM9
	 mzD1kR95cPUXkbB3zD2krQ7JfRybYu5wyS3g35IDvLFNNWxi9VSyHJCKk83NsjgcJHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mgcrea.io;
	spf=pass smtp.mailfrom=mg-crea.com;
	dkim=pass header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=pSjvMciJ;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 688F9606A6BF
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 15:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 688F9606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mgcrea.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mg-crea.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=pSjvMciJ
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-491971ac844so1707370f8f.2
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 07:37:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mgcrea.io; s=google; t=1796485066; x=1797089866; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HnhUjCEjcKhvhO+NQCkY1gWG3OcpMr5BgBLECpuZtTQ=;
        b=pSjvMciJrf1icRSprhDXJjsGGImcNJc446I0ii1IOlT8hSC/mZ58RXVUl/zgCwplD2
         f+bRwf0KgSrQVlZByCQm6cpAhLp6qyOG1dXO3C5Vp6ipxPwveoXsXnT6yHLvexbxZH+a
         vk/cNtGDiDN+yNmVorKnWTjlbi9i1zyb0v83WUk0SIInjDFidfxWjCQxjIXED3JIB2dq
         U8IW0aS4EQqOYx/0TsQxVjz/S6g/LCO/ttLqQDPMyYj3ofYMiEjAhYGEVXA3WvhUoH06
         /FKqorBhTg3nq3O33ltd7d2Dg+HiuxpKTYoRokxYaj2WhIt4WdpGEhvDTPrj/VL+tfTK
         A1gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796485066; x=1797089866;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HnhUjCEjcKhvhO+NQCkY1gWG3OcpMr5BgBLECpuZtTQ=;
        b=pCky+3TE7fT59DlVKV5pyvK7QtsVzkE0ggKgnuMfibIHyhJcjVfPQifRSR+m1D3pE0
         zEnMG9qs0BdUGbyAe5ceWjHbuFeAoLLwUhYWx7YP/nJnbeaA6N0ETeXAx5y2Dufy5eSu
         Ce02ynbbm98TLgvdL0eXi3BVKQm9r6heCEkRL4jr6LLE/Tq1JXVCyetMt6IoMl6Qym73
         yONFBy+nCahd36J361a0RARt/U0EpNUZIZr/oO9gp1ar344XJ8EYcvHvoRzUYRIAKk2U
         oFcLwboDqu5fZyxsYaW1j9c/UPm1jtLFNNqDjfB1ojpJ7YOXleMle2/UzJVZylo+RIpQ
         Gl0A==
X-Forwarded-Encrypted: i=1; AL+hErFl1JYLT5Ib6AH/VSDj2vnT+HwAHdp5MlzMIzoB2XxiyZgPrm5I1NlSiNcR+rmtqsJ5aSBqJIvwoAIY@vger.kernel.org
X-Gm-Message-State: AB4q+uFlBtGe43cxE3QJvoXJjWIt+lwjcJw7FdfNoKQ/3MfouVeaLzaK
	nAYRA/8ZO3SkWXDma7drOJgqWTCVeXuXkUNE1q5xgKh3z4t3t03aZmBRYuYErNvcXPE=
X-Gm-Gg: AZFdTZelwXwWy45kq38+jED4MLCienIzp1X5AoWX4CrJuKlDJ8l94Oqpm6yfN2ferO6
	mFiw4/s6sxK1WGEDN1/zw318VjgoUC3u7OCgfd92BMXukBv0w26OAuTJwTy3mwiA3Ypb08T+/xM
	Znpnx8qn36LKjtSzi9LAe14pfq+cToM9lN4mDElterXZ9Sg1yRBfgJLN/w7OXyCq2QfBNpTgIb3
	SBDwXjmlzao/8z0AlCmWly7gsOVRoAFRx1ZGwWGeeEfiUdZL7PLhb+pWmrynHMbp00AqwRuxNL6
	kTxY4Ba6A90976/iGBG0HBEFdaOs2AWvXvI2bHS9HQ/o5E6NmFabWsYI2ZKUwP599+5R74XNu/2
	cgJ0/xliGllcTIF9kUNQsIwSBPAG7te/GloOYJPgBLV0iNAWaMEv2eDezmbbn1D141IOzoPo1uv
	GtgnqydTR5CGYshqDgNv0EjjKZaobPbxy65ZxSkW0aRuks1MsS8mZYcq4adZqRCZsVopxfDOr6l
	pzT+RKLNGUiWgPPItyVMF975ms18LI/3PPy/xDIFYPmZB/R21G7Xp1KvWlVsCubSg1OTqQshPR5
	BxR5rnj+Qeg59vnB2eqWIaIE2WDGIRuzO1zq9VXh0vMbqkQm9xc+40TKWNcONv8=
X-Received: by 2002:a05:6000:290c:b0:4ce:4963:cbdc with SMTP id ffacd0b85a97d-4d1e8db79f9mr12327731f8f.17.1796485065846;
        Sat, 05 Dec 2026 07:37:45 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:9d2:5a71:51b0:ac1f:5c10:21da])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm12196506f8f.59.2026.12.05.07.37.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 07:37:45 -0800 (PST)
From: Olivier Louvignes <olivier@mgcrea.io>
To: Lee Jones <lee@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>
Cc: Olivier Louvignes <olivier@mgcrea.io>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 6/7] dt-bindings: power: supply: axp20x-battery: Add the AXP2101
Date: Sat,  5 Dec 2026 16:36:23 +0100
Message-ID: <20261205153625.21329-7-olivier@mgcrea.io>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261205153625.21329-1-olivier@mgcrea.io>
References: <20261205153625.21329-1-olivier@mgcrea.io>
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

The AXP2101's charger is programmed from the monitored battery and its
registers differ from the other models', so it gets its own compatible.

Signed-off-by: Olivier Louvignes <olivier@mgcrea.io>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Acked-by: Sebastian Reichel <sebastian.reichel@collabora.com>
---
 .../power/supply/x-powers,axp20x-battery-power-supply.yaml       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/power/supply/x-powers,axp20x-battery-power-supply.yaml b/Documentation/devicetree/bindings/power/supply/x-powers,axp20x-battery-power-supply.yaml
index a90d558e7..6a0a0c3f0 100644
--- a/Documentation/devicetree/bindings/power/supply/x-powers,axp20x-battery-power-supply.yaml
+++ b/Documentation/devicetree/bindings/power/supply/x-powers,axp20x-battery-power-supply.yaml
@@ -21,6 +21,7 @@ properties:
       - const: x-powers,axp209-battery-power-supply
       - const: x-powers,axp221-battery-power-supply
       - const: x-powers,axp717-battery-power-supply
+      - const: x-powers,axp2101-battery-power-supply
       - items:
           - const: x-powers,axp803-battery-power-supply
           - const: x-powers,axp813-battery-power-supply
-- 
2.39.5

