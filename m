Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797524027;
	b=LjbOj3RqXQZHBLnuBy8AMRhCeOFZ/pm2UyIB+vpLxzZkh45LdEaz428vm7ASQ8EK1FSF
	 bXYv9GlENzQHJILQRPjoF2q83bNwhAjlytQPgn635jVXXmsBTWA1h79pP64Sdj8oSjnDp
	 3tYgddE/RsL8S+PCowXwrwS2U47sgigOGKZw2nou43cV6sNzgDn5w4pn91eGdm7iGNFnu
	 DmNn8QoRHks37+2e0er8+aaqq6JMTilIedPbDOiPgq+RjIGzh2+tO3YkgrgSqCBF+/8UV
	 bbq7v4VlKk4676xNCk14SStZUWXz71nCgKWqNxiShemKYtagLoh1j7jpVzcXKKfV6Wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524027;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jI8RujxaKdmHPuGaplCzlI4mdfj2CJ0NKTBNUEcmzAM=;
	b=OXCINEQrFgs0DJ5/mwu71sK4fX4LjJrtFw+XETvGoYc/A2Ad1wCZH8/6GmSzTw0uAsgC
	 nr2WyS38Stt2I0b+V/7t5P+Wn4KA3aKPLdNX4Nq8xKOIEHPHfzNS8NlPBfNbgSnsLLnij
	 7Iau6y3lqAChZkFPz+xv1+IYQfTxLTmYhOzwEkdbMQvWewI/Ajhl4ZOaIICEdeNdEdYid
	 pHHy32i5Xbb2OKyAFpjCkPD8lGUPZXygWXK/k3fTtAIMdf9NyoqpiALMc04OHbzvBbvdG
	 vWnaUgrzIM5TK9GR/rzSU0qQVttRiU7peOmIrxs7pS6WUCQVOLlIOJsafkL6MhETYIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DSR/X0s3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47871606A69C;
	Thu, 17 Dec 2026 16:13:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DSR/X0s3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797524027;
	b=PbIQsbZjYChz0CjHXNZmn4IEC/S+2u94nurGDq6DnnvRhz86hjcMNBWrnlOc3kVCb7sI
	 Ocj14/AhQH1cQWd6wiGrJyXC4REIbryZPQXcFgM988ZoyggoJL2Z2iBVvVzuC6Wj+AICo
	 Odewf3FBUYA/75MiEG3/EPHwginWbLC2nyOS2V/+stxBREyW4yFZ0ZAwKef9SF9DjX8L/
	 QI8EtfOjEXiaqfLSeaxlscPEP34hGhSjglsmdn4lM709T+jzoTiXh1QdAjMXYb0qGxc6m
	 lxpZgvNPgSRcLpDg1cFWRwePoVSA0CMPBNspK3XV+DtWvA3Go1sWY2QxLFatCgMZCqA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797524027;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jI8RujxaKdmHPuGaplCzlI4mdfj2CJ0NKTBNUEcmzAM=;
	b=lhV24VFPYVRG+vP4IbItXuP96jjPRqRW1tE0n3W0CRzR6u/k4ltQPlvT1Mlof+YimNTI
	 rxsej4T/VRNIZQBMj9SFxlG1SjT1FU++IbyW1eEg2guEC36tbNG5SLWU2bakRvdpS0YML
	 0XvTwJAdKbgyXJr2oY25ACfOJb4Gd6wGAwIS9YjqE+UzBXOETY/Yjk0lYDol44Rr2rjGv
	 aRbGMLLsAgsp6wjP4tFYri2f7CF+g1+C4rNNNx3x1KhaT6+XIIeLXjAUJyuzq/zZQthzT
	 7yVbiKec23yMUYwEKI7WQsxXhwtaG0TZBmBaWUD3by4rxyXrEbTBeuAYI3pRv2mUADQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2ABD21F00AF9;
	Thu, 17 Dec 2026 16:13:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524027;
	bh=jI8RujxaKdmHPuGaplCzlI4mdfj2CJ0NKTBNUEcmzAM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DSR/X0s3yfDoHVzHP1qrFGgDDxbcHUhBvWMCnZedOp1+T5aVbRGeFeQVllpNlNhMp
	 LcuCviExQmx2zlJAvKgi0gEicotNOsK4++S1cKXvlTTie01KPIEbSkx9jfHE6pzNrN
	 p7FsuHr2Z2ckv4Hcb/+Hb3D2DzX6AY9HAnhx69ax20IOePzD2mRcuSn84AwszSgWFr
	 bgBuGOpqLHWlGb9GmrJye8N7lwBtCOZjv3bZrLcI0n/pmVzosyg/mCDVtDf2EX2xGJ
	 JxBsM3bp5mKRNvbinKh0SiZAD8QN8P72IdUlvB7COyxP9cDSh3c8QAzJktP+DDveJU
	 lbyqVNEXV+mYg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AC94D54DC3;
	Thu, 17 Dec 2026 16:13:45 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay <devnull+azkali.limited.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 23:13:44 +0700
Subject: [PATCH 2/2] arm64: dts: qcom: qcs8550-ayaneo-pocket-ds: add
 DisplayPort audio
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
Message-Id: <20261217-pocketds-additions-v1-2-f7bb09360b0a@gmail.com>
References: <20261217-pocketds-additions-v1-0-f7bb09360b0a@gmail.com>
In-Reply-To: <20261217-pocketds-additions-v1-0-f7bb09360b0a@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797524024; l=928;
 i=azkali.limited@gmail.com; s=20260510; h=from:subject:message-id;
 bh=DjCk7mqKs2O6GiBQYl+FKZ8Q7QSQinhlkHIFjbB0hSo=;
 b=L3T/tkHUUIP8vXJpp7WavYCzM8MK/bPQ87Ma/nxVI+r4rWcb/7Xszh7G5uI2ba87BlaUBx+SJ
 tBBLMqhG5zJDK9DwQ0+kPvi10yynSNw9J8nV91aq3GwBQz1OQMDMsMD
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=I0Z0IdCdQJqNGX+FQUnXhrHg950u3cM6Xzz3YT6JOyQ=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20260510 with
 auth_id=774
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Reply-To: azkali.limited@gmail.com
Content-Transfer-Encoding: 7bit

From: Alexandre Hamamdjian <azkali.limited@gmail.com>

Add the DP0 Playback link so audio follows the picture over the USB-C
DisplayPort output.

Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
 arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts b/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts
index 044c25ef2753..e95d6dbe399f 100644
--- a/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts
+++ b/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts
@@ -234,6 +234,22 @@ platform {
 			};
 		};
 
+		dp0-dai-link {
+			link-name = "DP0 Playback";
+
+			codec {
+				sound-dai = <&mdss_dp0>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai DISPLAY_PORT_RX_0>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
 		va-dai-link {
 			link-name = "VA Capture";
 

-- 
2.56.1


