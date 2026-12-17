Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797524027;
	b=Ad4CNFuBJw4a8g51XLWg3hf44tFE7LaN5OoxAz5wujOO7H4Y7RoLgkIb28u1MZ0Adcgz
	 OfgKNK7stnzRKNznJKxZgjOsuUrOvv8Cu9/ENYXAvWeHBy+4Aro9/4U6vjNwnWK4Ph8Nv
	 P8zlYr8Q+SRGKx2s3QZqaHnHzQWpHJL59cHVjcwWIp3HnmZTSWxa/9vUTs6DGWyfFz8E0
	 3eMYOdgHTo69BRVjK4vYiOVN3FIX1UijTJ2rsgU3f7qe66prpaR503C+KnDZkhAi3MPPe
	 aILAXKNlswtpTqRRbIz+oqa43zGvxySWzhskE6VDVZjJN0z7tHLhRjHxIg+3u88rXcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524027;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4mIF1gWLj5RmcU6WIDtkvOiyZiJVDlGcD0jV7cqxYpc=;
	b=FLaegdSkgTz7ym5SFiDnPFA5hS38jFS/xAuwppK8Ctrhe+ter/D9cMdMlbDD7LOK0taA
	 ceybkoJB/kw0+x7GcLxK5NI5tQcE3ZDqwSIhmXLP/E9HhtKfrT4cHWgBGlnZYUIZqt9J/
	 6luMZ4cCOqh3JTf1RYVw6Nxsrkm6vQXYbZ9S7+NK2blH7TvCYNFN38hr9uN0lX6C1P/IK
	 WOESl+bvg6CdhPc87gCJRMTXvlau/hImf1RPMu/31w5SHj9NHQloR4LteKAazjkqg3eoD
	 GlQRC2L5ItTBYI6ThjSPXFcP3r/PDRqS1nqegqh0QwMFySFZSjbLlDQX2Hnu0MAlL0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YoqSpqnQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25889606A33C;
	Thu, 17 Dec 2026 16:13:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YoqSpqnQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797524026;
	b=MFSvL8cHs4Jb29++kMCqtaoShHyz8qZuT6lZ495/ZzrBp/EnfI53uLIKy23F2mzVMrZC
	 1H4l9T+Kw4tdy+HKJg8iXZcHLOOa0luQJC0nMQ1k7A+FMELamBiAQLH950R3/nKpe4RVl
	 Xe4hEFUNbbwyhWi1893opV2ZMHhTph/QRh90pZr+dJuFMWhGJfeeJJ+6opzE6ePwO7bUO
	 mM52LL0jDbI8xeTdEZD5DV9CYt8vtdwqqFvY/XFIOC6ksU86XgsjfDRv2rOQdUS8zz1L9
	 wIbE8c/dLGD90CJHiSV9r2CUGcqJNOb02wuJ7HjAyaSPn1mRbwOVTznWa9cHYztl/xA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797524026;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4mIF1gWLj5RmcU6WIDtkvOiyZiJVDlGcD0jV7cqxYpc=;
	b=udFHh15VMgeeELeshS7aH6ufVKVV4a7LmW9xNAyppo+4bfcopBQEV8gPbHQWXOenaRKb
	 oj5ulF6WLLTXRfvroY8DxkuLToxfF5dtJlMp3NxSlCbGp8sQ8Am9HuMjtyqFvuasPS1Cy
	 rA3hTf+6E7Wzdl4oTUOl4O7Wwph+2+tP16Tw5wjij8C4llp6AV2jd50+IlITbQZB+JxQ9
	 Ue/3cdoJQKTkMyexLraOZAbuLTvdQb10mlhIxGmcTCMKT0HGO563KBNyoP9mp/AiLgTjg
	 R0FU4B8fc/nz4WI7yWMjnBF3XSUUGM4WPh/9i4+W13AMxbBK+l2ASJZXaVM5k5ib/TA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E77571F00AFA;
	Thu, 17 Dec 2026 16:13:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524026;
	bh=4mIF1gWLj5RmcU6WIDtkvOiyZiJVDlGcD0jV7cqxYpc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YoqSpqnQr4jP/hDJ7e2StznAGEb47NbEleowz5ZWKwFiPas+9btyDASU4ooljQwsk
	 xHlUd1/9v53Ximw7a6YaHrOEPWri0UcNkjyuGzskQDBmwbab4fxrN4dlInzg1X9dqp
	 bx+TKuChQdfImcDH5B26QNdjv7Ro47QWZghFXTUE8IyPFuzNqiXuod7bFH9NADWldu
	 2T9bvnzS2UZWirxl/kZPjy9bDRCFMsXP3KkfLJghCqGgYtzye1C9KhylVTRPs9Bg8t
	 7plIuL+Pqkuz9R76llpV4tX4JktrUtlXJ2xzcV6NQXf6uvoDjc4Zeu4yDVSK8gQwnH
	 4CGR1cGeqWZHQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7A20A54DC1;
	Thu, 17 Dec 2026 16:13:45 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay <devnull+azkali.limited.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 23:13:43 +0700
Subject: [PATCH 1/2] arm64: dts: qcom: qcs8550-ayaneo-pocket-ds: set
 chassis-type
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
Message-Id: <20261217-pocketds-additions-v1-1-f7bb09360b0a@gmail.com>
References: <20261217-pocketds-additions-v1-0-f7bb09360b0a@gmail.com>
In-Reply-To: <20261217-pocketds-additions-v1-0-f7bb09360b0a@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797524024; l=711;
 i=azkali.limited@gmail.com; s=20260510; h=from:subject:message-id;
 bh=kvHzNSLKxfDlbiWfn/Aq5wizlygYFpGgvf5aeB0AchE=;
 b=+kDZT4ufA/4FINX/AvNvmll9hy7Cz+bjOdP+8cDktLrPl9i+CUX5Bew1bybexHT8GiB+XUqG+
 pkiAuO2BBa3ANKuyANuWAeMhVpeGLfAXWxJZmcIZcALGApLD7Dr8uek
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=I0Z0IdCdQJqNGX+FQUnXhrHg950u3cM6Xzz3YT6JOyQ=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20260510 with
 auth_id=774
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Reply-To: azkali.limited@gmail.com
Content-Transfer-Encoding: 7bit

From: Alexandre Hamamdjian <azkali.limited@gmail.com>

Set chassis-type to "handset", like the other AYANEO and AYN boards.

Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
 arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts b/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts
index 72c81667c085..044c25ef2753 100644
--- a/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts
+++ b/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts
@@ -30,6 +30,7 @@
 
 / {
 	model = "AYANEO Pocket DS";
+	chassis-type = "handset";
 	compatible = "ayaneo,pocket-ds", "qcom,qcs8550", "qcom,sm8550";
 
 	aliases {

-- 
2.56.1


