Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798260986;
	b=hX1riJwgHnNvfa/8c/5zVBAIuUysJfGacM7D525AkOiQXrhoZSpXj22vhW4h64RLYFit
	 Dvjwk1z0EgxDrlQCY1R8zKitcP/E61TgtKljCJixvODT8GJ63GDlvEehJBQBMKm3eH3Ri
	 /RT121zlRwXwsIKo81jXuioAHmRuMQKbMB9U8iRlC/PEyo2Ul/Nj9m+GK4P8/N7mmUsoo
	 279eITUNaNuL/nyHrslxLdaZc3AD7rC+tDVTDY9F8dAff4Yt9uklO1HhdSnqacaE/xjvl
	 LVE2sRo6UlA9OHcOmMa0ocGz1stGGxBUaPpvfoJ2TxQuscc8w91y+A81oNvVb6QsQYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798260986;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=erHwqBA99M7CPKNDYAxrEV/Vsv+4Oi6vs8WHX3VLBsg=;
	b=gbDmW88bdxRcKufETIqet4IcJ/PX2jlGe0UyJlYjay1/bK4j/N95vhnLj4gfYcMt0bna
	 0NUz5KIx6cytPFWODs9aibdjrmrr9vM3Zz8GfInyvn9zlKTl4UJ3WX13u6rVZwOp7/tmP
	 wbprLplZoI9smjnpkffVK5wfvpF+gpYwBiblYJbzx/JgyaG81ANYZ+7E9IoQRsL2wmWH4
	 gX4iN0QTwICH5NL8i8kH9QqZpq2a41Sf9+0jBy81rmqSUPDvxMNmAz8ABitUlI/Mmgsdu
	 wrT5euIe+xlz/IXOIHGLZMoK+TfB5yxMVFhIh2UZEWp1yllt0ujbsdD+iDGGPs40sKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jRFfkDaR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2BCC606A31F
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 04:56:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jRFfkDaR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798260985;
	b=FtOnmdV29m9cAhlo71bMGpi7mbKCb33xlsByqgs27lpyhYWbFA7rvZHT4gj8S4FRWENw
	 NTExcq2gZCACSOcA50SSvk8t+iWqDB9Bx3h8pyhjQi/nB0jRdcEK+x/DUSY31X3C1wbn9
	 sI1ys1hY1bJZSW8K5+bV0VGUp8JQbQi4i14tAPlwfj49QNKbKujeln/7E43k5GVLdFnVE
	 n1JN4ItgLJM6WSgYDuNZ5TDz0IxFoNkuoUUiaxV1azQ2sKQasKnvL9ZEvrpxpLhXfCxmV
	 Fcywd0IwQb9SppZk1veG6L1rM3XHR+s2FsBq3zBNB0do9bsWNsl91W6wxI+xkzoJYIQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798260985;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=erHwqBA99M7CPKNDYAxrEV/Vsv+4Oi6vs8WHX3VLBsg=;
	b=TlWtZdTXLCZcjBvQO6KffEfYgwEdrIAjIIQCf1W+9Uf6A8mUoV0Btw73pocnDT3PSWFH
	 zZJYoJvA+26BatWIHJ3qf0HzxPWDzYc5T9o0ZLzfQhADYFBUEewR7ssCBP3CdP4n6QvLw
	 riBifFw/C2aUrWoK9DjYv/CnQkXaCWRcI+XLB9k/v4Nt3vlDw7rBQ2kNoXVXyw06hBtnX
	 z+9c7mSIYwgUO+1edHsSWci5zU5X05gI8L+dS2sb//Fu42+Ua36AdivD/OnrSqgds6H+2
	 N1DH4MhMlQkx5zT836rMGNd7SAr7F9tRIEOOHHJfm4w2l5vrLW0y1zdp1uOQLlZIlbA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 420511F000DA;
	Sat, 26 Dec 2026 04:56:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798260985;
	bh=erHwqBA99M7CPKNDYAxrEV/Vsv+4Oi6vs8WHX3VLBsg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jRFfkDaRkV/PAAU2zOoOHNRTGL2oEQzb2XMmzcXGpG3/gUUBsOnnW4ynDUlcd9deq
	 Y6iAwkXuD8bE4xigU+Wbx0MbPJO+OGizbDxfh//tC2SvUi5CQ+M8QRC/rlPZCXoBHO
	 bmqFaQu0rurDvEhHT2ikxGcPXNvOCwh5d3wzQcXFAw5t8BTs1Q0vLQrT8vMGWgw10y
	 ZeND5UQxgv5VPQuRN04SQ8LI1QGT1ZMUc3GQ9dIo/8x54N9+esWfWcsF3JhXfioLZD
	 3bLgrjIqjwIbD5mm1Trw9S7fJeUA06zYU0Sm1ufkoD2DKeyCM4kmBGahN42ahpIgZw
	 RKYr+7AHnKERg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C3A4B57B4A;
	Sat, 26 Dec 2026 04:56:24 +0000 (UTC)
From: Ruiqi Liu via B4 Relay <devnull+Pnut.vip.qq.com@kernel.org>
Date: Sat, 26 Dec 2026 12:56:23 +0800
Subject: [PATCH v3 1/2] dt-bindings: soc: rockchip: grf: Add RK3588 PMU0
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
Message-Id: <20261226-b4-rk3588-reboot-mode-v3-1-30ad3125cc6f@vip.qq.com>
References: <20261226-b4-rk3588-reboot-mode-v3-0-30ad3125cc6f@vip.qq.com>
In-Reply-To: <20261226-b4-rk3588-reboot-mode-v3-0-30ad3125cc6f@vip.qq.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, Ruiqi Liu <Pnut@vip.qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798260983; l=1272;
 i=Pnut@vip.qq.com; s=20261224; h=from:subject:message-id;
 bh=+52XJzxPOKnmGoRhAi2gQize875iVjWkc7SUeThrkSk=;
 b=33vm9kNjiDQa5o4K2T+Vbg9MR6SdO+MspagB0tqz3n1cK1DNO9hLUxuj5oo1F8u8j+a7bjA85
 d0/QuZM8urCCobNXu+QfMriiANTIsEyUQNn++AcLLetNKjYaUps61C+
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


