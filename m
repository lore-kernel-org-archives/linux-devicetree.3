Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796702136;
	b=KsaTwqrM+mlGesIAvX3QtK2IMU41kC7kNJGjSrpdZeYPL6F9u54I6470IfWNtGezO8en
	 Jq1P6U0q8WFjic4n0WMM87PGMdh04fJeviAaKlbTg7ctk7u33cW2TpJ2kK4/65udIe5DV
	 RJMFLvShkapUfoy5gqVYJsn6ktw+wM17KAc1MfHjQK0twpEj7STdH4TcXPWTUrYS9Lih7
	 v0rIREZRt6DaCiAhB0OdP0t5I2jCsqpSixFMNf5BmyEwCM/aZTnHdV8MEklszivV/Oysz
	 n9c6wUrTgrGPxskIU5bGVHOYB425jZxTAziQBYpKwPFmFy/gEJ898Dq0bbYpqPVZ7tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796702136;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GHc+oYv7Nkh9yl98hRg7r3Ob3BUIppH1/1AZBkgktoQ=;
	b=35/ONFil+tpn3yhZXfiuf58rwYiPmT9KvNLbEBQHm14paZJjFphOfNtnfgIV9ThdiA0z
	 hc1e1bR88ojjvqnmrpRGQ1IKasc3ID9NC1Vo37BNIu6chDE3c+kxUVnODlVLaP+mkweUT
	 NCwpgvdcdp3Y6iN5BXm2L9/QTSEp6RB4y6FK7bAPyl/ISQAQ2gFqqxfW/yxyEfuvZJLFQ
	 FbXGfURac75C8ocX5/+vRfIU4Xh7yNQ2CglnOxiywQLlQfUnUAqnc8p569iopOxIJxpgB
	 gW9jC1PK6CqTjG3BLYZ8ahDGqmATw/eC0GHAtQH8BKKgRcqQAJJ2zWqCBvtZSxdOYpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KtnXwIVm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC80D606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 03:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KtnXwIVm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796702136;
	b=S9sU/LfH5z/j/mRD21i69K4X9WYT0rImAZrVKO9WinoYT3T2Ej8/Pbg8A6h/KWkYLunF
	 dQWHNF6xEPCzfuigPaeVqP3N0OQ3tK+YhopV0SsOGFnT9SF67zV6G3TyKOttJj601CoAS
	 5IR+2E6gEzfRzKASwnSSn+tuD7q1RYZMkF2w+290nCtnDwbIfksBbSL5wMPBHePLxQQNi
	 /m8dmJdj+Bv8ApRxlAdHWD5QW/mGD0iiwBPyqzoBeN8ievN1sMRpucQsjJkvuswy7Inp3
	 fOGCdbSWbfTo7yKuVOckd7z+yyXLs3X3sRNJPXL7a8rxD9kyHr/DrRRpL/NvgNe5zkQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796702136;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GHc+oYv7Nkh9yl98hRg7r3Ob3BUIppH1/1AZBkgktoQ=;
	b=1i5WIa1PpEQKFG0l+g5AqqnNBXBL9TZb5gQepyuyap1Jg9ErarSd39Eo1I5xv0rCfv4Y
	 mjUdSFDnyZdCcTPUPmVSMKtTp2RkY/6wiD++8QUJUGDHeMz7Xky5E+rc21ZH33TdKSBPT
	 FeYS4ZeLbCH00RXXcNgyi4x16S44YDRwuBZ663/34fjBxjGNBwg9+4PTtKca08GbjyLyf
	 fqdlHL+1J5nFIj5sVA4T5wQL891r5SSqsouU5GlYq6fOL2QBBZP5ryYoQqK2kXxsTCeXZ
	 oHhOBRACglMDLOlD8943zY1tQCr4Vye2NFK2o/9c4WMKVoOUkmUWudvT+Nm8uAv6oxQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DCD621F00936;
	Tue,  8 Dec 2026 03:55:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796702136;
	bh=GHc+oYv7Nkh9yl98hRg7r3Ob3BUIppH1/1AZBkgktoQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KtnXwIVmA9Gq6YZkISGVZ3m+oJAGjlN1Y/qYH7kgvVz9EQds7OQ5Kh2PI7zsyP8Zo
	 3c604ooH38s4qjlNZJuOkgCrXW0ChtdEJH1YgOZX5vq1xopOT+eLhpyzvOCp1E4MAE
	 +MHNDYALv+BM6wY3aU8kvHZPKYcNUOFmFUQiuxClDgFkoPx/DYYJkk/y2pntRikl+x
	 lk7r6mqFQcNisJv2zOAMWbnXJnfG/fYbzjX64rUcr2OPX+vn72nx++/+oB5/dn3aDT
	 a2/lUNvSrXFaeqXHL2T6dIJPDVGdNx2xuphJVFiuUegRNb797uH+UbyFxE302xceVR
	 l/NLAgIA5lsQQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6A5685110F;
	Tue,  8 Dec 2026 03:55:35 +0000 (UTC)
From: Chiyuki Akatsuki via B4 Relay <devnull+thesnowfield.sakurapi.org@kernel.org>
Date: Tue, 08 Dec 2026 11:55:32 +0800
Subject: [PATCH v2 1/3] dt-bindings: display: rockchip-vop: Add RK3308
 support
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
Message-Id: <20261208-b4-rk3308-vop-v2-1-7697e1ae05c0@sakurapi.org>
References: <20261208-b4-rk3308-vop-v2-0-7697e1ae05c0@sakurapi.org>
In-Reply-To: <20261208-b4-rk3308-vop-v2-0-7697e1ae05c0@sakurapi.org>
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Chiyuki Akatsuki <thesnowfield@sakurapi.org>, 
 Yuanpai Zhang <ssp97@sakurapi.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796702133; l=963;
 i=thesnowfield@sakurapi.org; s=20261208; h=from:subject:message-id;
 bh=hxkM/41UJoyU3KuKN6gqm0+4wSy07qL9xoiEFC/dpWQ=;
 b=JI2hYMaQo47LpWjeC55eFMutQV/KaX/V5bsIjX5vm5aIkGj+wZHRz5iLL8NBPCWRdXuc5D4q7
 CI+Egv1uBCfB4aZxnQa6Uql51rk7qZgiR0NnNkfFdKGW0fRPmQSzOcQ
X-Developer-Key: i=thesnowfield@sakurapi.org; a=ed25519;
 pk=Dqfco+7n8ei1aHjpgdKFE7199peEjAWgpdn1VbeKKCI=
X-Endpoint-Received: by B4 Relay for thesnowfield@sakurapi.org/20261208
 with auth_id=1787
X-Original-From: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
Reply-To: thesnowfield@sakurapi.org
Content-Transfer-Encoding: 7bit

From: Chiyuki Akatsuki <thesnowfield@sakurapi.org>

Add the compatible string for the Rockchip RK3308 Video Output
Processor (VOP).

Co-developed-by: Yuanpai Zhang <ssp97@sakurapi.org>
Signed-off-by: Yuanpai Zhang <ssp97@sakurapi.org>
Signed-off-by: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
---
 Documentation/devicetree/bindings/display/rockchip/rockchip-vop.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop.yaml
index fdf4b1109..5dab85fc8 100644
--- a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop.yaml
+++ b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop.yaml
@@ -26,6 +26,7 @@ properties:
       - rockchip,rk3188-vop
       - rockchip,rk3228-vop
       - rockchip,rk3288-vop
+      - rockchip,rk3308-vop
       - rockchip,rk3328-vop
       - rockchip,rk3366-vop
       - rockchip,rk3368-vop

-- 
2.20.1


