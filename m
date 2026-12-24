Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798129161;
	b=S7lWc5o0s+41vkKzmzVPDdsFWndRbcA2QpHTneKbACtGec2xm06WdcSoi6c70N15OkaV
	 eStjjYycLnrGXJ9a9BGvqEf5eaqMghXkZFzYSc+WgCJKhSEesoDhXXlQxosmXbnP+y94Y
	 OWJv+iT+5UvE8KlrfRBvvZCoqYVynoppJqFpmH5+yzRoCEgRdez7aNTLsszX+AYI51Xuq
	 2p2qi24ryHVLLVQbT+I0tFY83Y8bWphwJZr9kW5zPobmvp+MHWMeRvX6InKA8+3gQhhJ2
	 sGv3aXgANOzYXPYvyDV2oiHL3+Xaw13sT0soWLE7NYtIPBtHBTRvNzc2e9WqpF8wnkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798129161;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=erHwqBA99M7CPKNDYAxrEV/Vsv+4Oi6vs8WHX3VLBsg=;
	b=uq8wmhE1LOnAXOHoRvr+Qu1g3CICS7vY6VHh1ILe1XgQmBXT3KI4cWc4MzRDvp1Arg3s
	 5bSfVROClWeBp3uY3EQYrSxnp3v/G0Vck7ZRBUEBfnra7JQQXeEei5j1K1sar2IvKg/4i
	 vQ5XMhGXmZjwU7x6c+PsGO30OzFNyb4gVpwuDaeSVBlqkJU1LQLHDOTTik0qDf8EtOU6e
	 Eo6fnNQ0y97G0VBASU45ADX6GeT2VaNnXV6AsOXC56GjNOF4dh8yHRw/rdSIdS2I1Cf0h
	 +W4RabPUAt+Wi+2EQIEfDwZZT0s8cfHXxoTO4W7h7UTNkvJ8+bEy79OcUViMYKsk1/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d24EOYvm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC01C606A32A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 16:19:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d24EOYvm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798129160;
	b=GVpxUuGKe7EeTpy0mLTh3gTMyBFXZZQo3wzxb58MKJO4chx8+e21hj2lZcMlntt7DSsL
	 iG2KsgvZgkACT21YQcSjE1WxaBExyWIMhh1+WyEuM7jSHO+mSkbDEKfdCEXjh8PELUt3e
	 sqPgE8A90J5RWVk31i1/+vDOPMjOQTz4wfeLXojKu0HNy5ls2VLR25Z58WfZEf1t2ZdIO
	 53fGYtxzEr07IdfH51DKKxfg5BhOmtxFqhlzur0wP527FhssItCgRdwkdxVPb95ZfWj66
	 1SSH90kadNjc8LEcVsrfY5+lwgntdMabaRPC8qTB4VZ/rp1ln2aOZWgiAJk3diN1cug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798129160;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=erHwqBA99M7CPKNDYAxrEV/Vsv+4Oi6vs8WHX3VLBsg=;
	b=k4X3glJChJOh4Zbq8xRRf9VOlaHPKo79anVO4WaIMIAYzwm8qlg/VizVIeVXY7izWI9c
	 Rwu40WCwwZQNPZty5WQZ7fArxLlpJfHtO4eMtuJ8m7s1udlSqQCmOWPgW32CgXK/r/l35
	 usueiI70fvOs7RXFvi8H7qb4Xx/Zf3EhGykxx95O/tRN2gBhF7VNuDKgmvPMd40BeqoPH
	 XsXRo09SQxNU9tIph4Cv4kks+9Vq+pz33IbKgVyAhQb4KV15f90AHvv57M8TBiTczu1DU
	 Gk6fqT6oK6RVQWt8APAO39nX0nq4wlNSyOOWZHSEW+ztObyJhtKR0I3tvVELWT495zQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B677F1F000DC;
	Thu, 24 Dec 2026 16:19:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798129160;
	bh=erHwqBA99M7CPKNDYAxrEV/Vsv+4Oi6vs8WHX3VLBsg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=d24EOYvmoCiaqJ8fckllhwzBgbNzX70IVHFYlL+9fVZPiTSvxyA3+F3OHYNiBuvQe
	 9DrqaENvb8KirFkJLiDRdoKZH2iaigXvn1wMcU4rUJ9vXlBmVp4LojmWA9zlcJRqnV
	 rfeLfkO9PGz0yvj8xpGggde3dnItaCwtkSWopS7B9Tp0B1o4RdCmRSuwF3GWyWZSQG
	 FqqHxIGxXAw8o3LEk4sL/tgHqc50rX+HJoyPo69qBXkBt1TA1qeeMHrTU1zoCT+oDL
	 4OzNHu5imIoE/zEAoSULqvE+rQg6UbgoBcur1oM4btImQKEhP8/QyiEBB+EiK73Pam
	 RRhrYGBBRTEnw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 45D67575FA;
	Thu, 24 Dec 2026 16:19:19 +0000 (UTC)
From: Ruiqi Liu via B4 Relay <devnull+Pnut.vip.qq.com@kernel.org>
Date: Fri, 25 Dec 2026 00:19:17 +0800
Subject: [PATCH v2 1/3] dt-bindings: soc: rockchip: grf: Add RK3588 PMU0
 GRF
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
Message-Id: <20261225-b4-rk3588-reboot-mode-v2-1-0135b767204d@vip.qq.com>
References: <20261225-b4-rk3588-reboot-mode-v2-0-0135b767204d@vip.qq.com>
In-Reply-To: <20261225-b4-rk3588-reboot-mode-v2-0-0135b767204d@vip.qq.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, Ruiqi Liu <Pnut@vip.qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798129158; l=1272;
 i=Pnut@vip.qq.com; s=20261224; h=from:subject:message-id;
 bh=+52XJzxPOKnmGoRhAi2gQize875iVjWkc7SUeThrkSk=;
 b=fILZ8ZVeUwnZMs05pwpwzMjC76xsZTdJQjWGoQHq9UYqYixKVxbtpZl6UBYWfL3fGzYcei0GX
 gwISB592sjZBX6Am16kDU5rQJ65/nJvplN04Gb0Y6ynu+6a9ur08YVL
X-Developer-Key: i=Pnut@vip.qq.com; a=ed25519;
 pk=CdIoF9l3A1vHgPJXQ58zcWntxB44bGqWSczMOfSm8Xk=
X-Endpoint-Received: by B4 Relay for Pnut@vip.qq.com/20261224 with
 auth_id=1990
X-Original-From: Ruiqi Liu <Pnut@vip.qq.com>
Reply-To: Pnut@vip.qq.com
Content-Transfer-Encoding: 7bit

From: Ruiqi Liu <Pnut@vip.qq.com>

Add the "rockchip,rk3588-pmu0-grf" compatible for the RK3588 PMU0
General Register File syscon, which hosts the persistent boot-mode
scratch register (PMU0_GRF_OS_REG0 at offset 0x80), and allow the
reboot-mode child node under it.

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 Documentation/devicetree/bindings/soc/rockchip/grf.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/rockchip/grf.yaml b/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
index e94c83d7c..25bdf1875 100644
--- a/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
+++ b/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
@@ -99,6 +99,7 @@ properties:
               - rockchip,rk3576-ioc-grf
               - rockchip,rk3576-pmu0-grf
               - rockchip,rk3576-usb2phy-grf
+              - rockchip,rk3588-pmu0-grf
               - rockchip,rk3588-usb2phy-grf
               - rockchip,rv1103b-pmu-grf
               - rockchip,rv1108-grf
@@ -234,6 +235,7 @@ allOf:
               - rockchip,rk3036-grf
               - rockchip,rk3308-grf
               - rockchip,rk3368-pmugrf
+              - rockchip,rk3588-pmu0-grf
               - rockchip,rv1103b-pmu-grf
 
     then:

-- 
Git-157)


