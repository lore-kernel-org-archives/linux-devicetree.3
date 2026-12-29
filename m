Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798566408;
	b=emLX0lQXq6Elms1PEGp8aRjJTmHZIdxss8DanV5zf6hVQW8vxMlIe+QqB0uUemQCqnve
	 FiHGwuIRcKcoICGREUZkSZ94pi8/bH9Movb0ItjdOEI09pjNX0p87QwidrpfSLSLLPZ34
	 rHRLHfPxecPx67mHBCfQKqLVZcNWdfpuxGRSCIzOLO/1rxuTCiQd+udNVFIAOibibiAr3
	 Ge0ifX15oARmWg4c2SN8MSdC/xRPVyEjC8TczO5OoTZfhoPHtZd/smE0FKWnFYj/V70Js
	 TkuztI0ry+ZsubGaY+okr2zKYZIexhpYqo5Xnn0t++61si253G4ORGaMb+9nZgQ7+nA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566408;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=z/MKns6CfQxWznEQHU/ZMb597oOa7QSoKNHrfIA4W4A=;
	b=HNKXa7Kstbecs6wwcjnD4WCcI3SntJCi4oU9D1zOmVjQY0qNpVq5/WC/M6wrw5gI2T5/
	 m56uz9jaMP+TkE/TpSc0r11O2ffXHzJLfeNS2rFsBF9Gens8gNrS7E4rpgBEJTn/X0vWB
	 6l0D/+Zx7MTbQQ/DRaM1mQ9tvEpe6/oHlYH7t4WiLmHYSvXStx8cbP6Qtcndf8j1FhqAL
	 SlXH+Uvr+S4RilNBrJLzS/vAEA7Rozizd0Iirs0f8g/4KJy2FYz7rnw8eVXHv1sIuDKwG
	 FSihThE3af0Rw4CUX6wFOkvWihi4bZ+6ZuKhHeC6ijCg1+QjERaO4MYixQpAfMow63A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dk5wAzne;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F97606A687
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 17:46:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dk5wAzne
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798566408;
	b=o3mjh8LWMRw+S/ekJmnAnzQbFQlqR7kjRNWlx4Ip7HiMy4+YFAKjt7YrWDgR+gdJzvIi
	 zqEInADwVevCGjzl4XXbZjBk9zCtDHYRD+3pjfXREYMwILZus0F7LTbIvwN65w0HCliBD
	 ix2Nn+S0yJojmZbB+pmA7+gw1TgIDgkrV49PGRYiaFEfandde0Ef+UXDIKPR30sYz4+9f
	 LMwn0MTw/jlGCXzJnuntrrCUXPvjYOmTC8t1lg7kBNMO2oQ28kdZv8Pln7URWRCCqYHM3
	 yieoBCQ1S9T+a7CPLERUXisbtp7AQ/ocubqjdckBBTev6fOsEwKPsNpCr5xhLBhXlwA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798566408;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=z/MKns6CfQxWznEQHU/ZMb597oOa7QSoKNHrfIA4W4A=;
	b=LJE8zelTZ2365RRTcGEJmZjpTd+NjUbkYHwA/IzLtIMvbJTZUCw8G/8C3NKnACYXZG/y
	 TeiOipOZWw5iezEFtPJLVa1yxjgjxwbWJdFVZwZTkTf/xet/6qNdaSOk+GKdEs+6wdcQO
	 Q2h1JyIaJiCyrki/vIThWFwu1q4QoeNt4ZmnRbM3TLUCeBYH9tqeNpnRXKpRy/B+QUpJD
	 tfgwbPsm6R7ZLmfktuAzb5p2G88CE0yXc7lzHtObZmW5ipLIX0XuCOgFm5/rjXe/o/IWN
	 tDBSOePIzzHaKH2Prpg2vV5D2QP1M39p02HMxczDkdYctxAWFfO9MHCLWeN5A5XRpfQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D82731F000DB;
	Tue, 29 Dec 2026 17:46:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798566408;
	bh=z/MKns6CfQxWznEQHU/ZMb597oOa7QSoKNHrfIA4W4A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dk5wAzne2TI84q2NJLf5KZJI4P1AeLXP47jnSfp9temkypgg+KTJ22SE6RJWX30zH
	 840LWrwoMZdDWpbuWTtJx5oruaPuwWWvgKlWVGuI6Jdn1vr6CKWUggqm+ZUB+4qqQn
	 FwkMBCV5e8S5zeerVDan2lUBPyd+SpY5h+YwH654QTuHRWBuSF39SeBZPpod+/36kx
	 YZ6ixX9pof3lzEEGTAZ1VcBx/0OqBExw+SFx+KI0EDikuv3oQogsedAL+OhSmxBAUd
	 83Mpu5WuBn4KRm+UxkfP7nWUlvF+0tvknrWSHpkBQEk6pH0CmoibP08mShSGGljrLa
	 QpHHKkYo1PNrg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 66ED458831;
	Tue, 29 Dec 2026 17:46:47 +0000 (UTC)
From: Brad Fitzpatrick via B4 Relay <devnull+brad.danga.com@kernel.org>
Date: Tue, 29 Dec 2026 17:46:48 +0000
Subject: [PATCH v4 2/3] dt-bindings: arm: rockchip: add NanoPi R3S-LTS
 board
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
Message-Id: <20261229-bradfitz-vop2-endpoint-interface-id-v4-2-6810e8ddb453@danga.com>
References: <20261229-bradfitz-vop2-endpoint-interface-id-v4-0-6810e8ddb453@danga.com>
In-Reply-To: <20261229-bradfitz-vop2-endpoint-interface-id-v4-0-6810e8ddb453@danga.com>
To: devicetree@vger.kernel.org, Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Brad Fitzpatrick <brad@danga.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798566406; l=1135;
 i=brad@danga.com; s=20261011; h=from:subject:message-id;
 bh=xh/1H6oxEA+ZBCsqI6sMlYd3+uAiuY1eFHekIHiZHLY=;
 b=1SIgAPTO7xMwzsBR6X46Nx3NLn12bwo1cp5v61gdzTDlbyuM3R8FYDsoOCbUoQcv8DF+IQe9E
 nugJcMPzPjnAs+S17sL0bSvLLjahteLLI76lXjVOVawXEf6rvuh0jrT
X-Developer-Key: i=brad@danga.com; a=ed25519;
 pk=RL25YdOUenVJzQaiZDrw/Aqu9ZEwUQBon30yMHGsIKY=
X-Endpoint-Received: by B4 Relay for brad@danga.com/20261011 with
 auth_id=2018
X-Original-From: Brad Fitzpatrick <brad@danga.com>
Reply-To: brad@danga.com
Content-Transfer-Encoding: 7bit

From: Brad Fitzpatrick <brad@danga.com>

The LTS revision of the NanoPi R3S is distinct hardware from the original
(FriendlyELEC's comparison shows it gained an HDMI output, a speaker
interface, and a third button), so it gets its own board compatible
for the upcoming board dts.

Signed-off-by: Brad Fitzpatrick <brad@danga.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a24949b163cff..a79d938d361c5 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -364,6 +364,11 @@ properties:
           - const: friendlyarm,nanopi-r3s
           - const: rockchip,rk3566
 
+      - description: FriendlyELEC NanoPi R3S-LTS
+        items:
+          - const: friendlyarm,nanopi-r3s-lts
+          - const: rockchip,rk3566
+
       - description: FriendlyElec NanoPi4 series boards
         items:
           - enum:

-- 
2.43.0


