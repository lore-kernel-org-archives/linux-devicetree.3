Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796705949;
	b=i0ZcNmbRQ+A8B1x8RepL90dQyU794/lf3AedNrBNq7xGqTx086i0lceMUu5Xa6/AFhin
	 HfS4eQy8ySvVlNm6YAOXrwom/Gmg0TmmSoktefDXeCxHVVZCC0mL63N4Kc1RZtLLf6AEJ
	 D3jTStfhU8f53Egrqbga+fnLgPjf4Ji0ascn/J7DAwPeQHlv0bPbBN6YJJ+euIh18qAKG
	 zztHYFBNPhjVinItNxknHCzT6cvppyuw9bH93dy3/VOreTgkDkIcQgDsUjRStN+C8udH1
	 SrzCj6S4ynU8RqDciMlGEUlRZA5qAj6ofxGLd4KBps5+3IZO8lD9yvlzi6SCNZAKS+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705949;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9LsGphLzH+thx/bae/2rN2TYkd6Fct7lK5KuJJ3Yfm8=;
	b=C4PINwTVfNNVT+9U/0M00DN2B+Hvy3iBCH75zJ+DldPwe01Ut+cCg77oUrzUaKqxHQhA
	 QEIiqTkEJFTJjQ+BEeZLnd9+vs7Tj5DbLM4kpn/atIeNkMyxQVFv6YtavefvsCNKTZwPa
	 D17aWObB2UmgM9zOyy9b2d+v3cEn4w1VRqd22zJPyl0H2enlLr/5NomtcBgcgJM89tEt0
	 EhacZFKFLfZhN70PqnKd55eDlXrEqRrj6oAJXcZK+USXaneEeijKSl0eWKCLzfp2Gpuav
	 xfg9N9jgcvJAbkDUv+ZxQ9y49e698YAhry/mYlZsF90OCVZVCGNlnFbUH0U3LDOmlgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SmIL1FCS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E4E4606A32D;
	Tue,  8 Dec 2026 04:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SmIL1FCS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796705949;
	b=3nD+8jgFDZmCOpxyF+OQjxqaPx/UTJ5waWZfhzaeyywF0tyeS4O7UBbSXMjWL7on7zDZ
	 aXkMmaXupbg1wgliWocMwtsNYFzYtqYU3K6Nk2Sr/2CYkFSOWeXAteewQONsTZslBukuJ
	 DP9piauHSYyhqvnHGN1eTrv25Gu8w1Zaeu9s5xMXP2W6ngXo2Qc2UiW3dlEqmSXMUA7ly
	 LwkHukb8bRFg+h6DfpcpdWQNSTKIblpFEuOjMoBC6DgyaIetIC+00S3jAJHHHZuDsLwYI
	 GKIeM44PtJ6FnuBKVMj3nS8Lz3DfL4Sx13Y2vnOVWcGCWn4W82P81/2AQW8qGKn7lAw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796705949;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9LsGphLzH+thx/bae/2rN2TYkd6Fct7lK5KuJJ3Yfm8=;
	b=hFCktI5PFOCxWsseYhynGP5DskU1KHV5yHHKQ56ZGSeujl87TIJrVyDsjxCFRlL1CJhA
	 5aS+nQ1isURa75YPnkf0pd7q7zK3FH9eoVn+ZnwFYfjCW1d2pySaTCxV4LrtEtk82is2C
	 +CJ02YHLjeQK86wargM/P6kkvZtDPbqAo9xI66kSdBaaT6X56iRUWINpyFbfzEBl8LTZ6
	 sayWGLAA/k0q+EPO+XzxfCNbeJWuWxOhJ3ix3QrEPRyAfSP6jRkgirMGtDoEGLG5YvpDU
	 tzl6Z/O+gV4cBcroCjrU5naMPfhckQd1pO2fu2m1wiqYrVUWoPXc/qIobA5Z22KQJPw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B61901F00A06;
	Tue,  8 Dec 2026 04:59:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796705949;
	bh=9LsGphLzH+thx/bae/2rN2TYkd6Fct7lK5KuJJ3Yfm8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SmIL1FCSn90tGWP+3MBe9r24R5Ghmi98FEXRaEslsuz8DfySEIPnUAoiwOR3g9/+S
	 QqJZLME3u9GjJbZ+J+OB+RYk14iIMvVAhqvepnz5xa4PtO1QpMD8rdCKL1tZoUkhJl
	 mcCPI6va52o4ui1HUku80vp4p4unEcfBq8I3Wt9q6KNZVF8N5DjExHeSM6qDz5fUDL
	 kdRNaPj2HJlup058mP7G2E/TKNuekjeIMuY5gPHjoxQz83/i5KjjJ2GNDx5NR4as0k
	 jOup9Uf/gGsDmL6U8OHa4b92+LKPim0D1DxSzG4XtEsH77gIHw3/v2tNwh9UEds4HS
	 nOeYEDhqlmw7Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 47AA051142;
	Tue,  8 Dec 2026 04:59:08 +0000 (UTC)
From: George Moussalem via B4 Relay <devnull+george.moussalem.outlook.com@kernel.org>
Date: Tue, 08 Dec 2026 08:58:59 +0400
Subject: [PATCH v2 1/2] arm64: dts: qcom: ipq5018: fix clock assignments of
 the MDIO controllers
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
Message-Id: <20261208-ipq5018-mdio-swap-v2-1-04e695bff013@outlook.com>
References: <20261208-ipq5018-mdio-swap-v2-0-04e695bff013@outlook.com>
In-Reply-To: <20261208-ipq5018-mdio-swap-v2-0-04e695bff013@outlook.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 George Moussalem <george.moussalem@outlook.com>, 
 Jie Luo <jie.luo@oss.qualcomm.com>
Cc: =?utf-8?q?Dav=C3=AD=C3=B0_Steinn_Geirsson?= <david@dsg.is>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796705946; l=1726;
 i=george.moussalem@outlook.com; s=20250321; h=from:subject:message-id;
 bh=lgkfBQfsAt/pLtvBtpZr8Oc5zn98MdDtLtdn0m4vRLU=;
 b=mT2b5fRRy2KGVxz9fHcOYuqtfI+fCrox3wFEa+LZu2FpjAn3lxHvtzC85RIcZFvy6QQLdZMGd
 FOz0Q55RmsSCvPhBEeq4XLyrlwegJhNwTFqcbQ6DRBsUASNnNh+rd60
X-Developer-Key: i=george.moussalem@outlook.com; a=ed25519;
 pk=/PuRTSI9iYiHwcc6Nrde8qF4ZDhJBlUgpHdhsIjnqIk=
X-Endpoint-Received: by B4 Relay for george.moussalem@outlook.com/20250321
 with auth_id=364
X-Original-From: George Moussalem <george.moussalem@outlook.com>
Reply-To: george.moussalem@outlook.com
Content-Transfer-Encoding: 8bit

From: George Moussalem <george.moussalem@outlook.com>

The clock assignments for the MDIO0 and MDIO1 controllers are swapped on
IPQ5018. Fix this by swapping the assignments.

Fixes: 1e2261a669a9 ("arm64: dts: qcom: ipq5018: Add MDIO buses")
Signed-off-by: Davíð Steinn Geirsson <david@dsg.is>
Signed-off-by: George Moussalem <george.moussalem@outlook.com>
---

This was discovered by Davið Steinn Geirsson:

ipq5018.dtsi enables mdio0 and leaves mdio1 disabled. On a board that
does not enable mdio1, clk_disable_unused() gates 0x58014 and the
controller at 0x88000 stops responding. Its registers then read back a
stale bus value, so MDIO reads return garbage instead of failing.

Observed on a Ubiquiti UniFi 6 Pro, which has the internal GE PHY on
mdio0 and nothing on mdio1:
- Gating 0x58004 leaves the 0x88000 controller working and every
0x90000 register reads 0xffff. Gating 0x58014 does the reverse.
---
 arch/arm64/boot/dts/qcom/ipq5018.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/ipq5018.dtsi b/arch/arm64/boot/dts/qcom/ipq5018.dtsi
index 9f7dec08b63b..9e97208a4350 100644
--- a/arch/arm64/boot/dts/qcom/ipq5018.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5018.dtsi
@@ -220,7 +220,7 @@ mdio0: mdio@88000 {
 			#address-cells = <1>;
 			#size-cells = <0>;
 
-			clocks = <&gcc GCC_MDIO0_AHB_CLK>;
+			clocks = <&gcc GCC_MDIO1_AHB_CLK>;
 			clock-names = "gcc_mdio_ahb_clk";
 			clock-frequency = <6250000>;
 
@@ -243,7 +243,7 @@ mdio1: mdio@90000 {
 			pinctrl-0 = <&mdio_pins>;
 			pinctrl-names = "default";
 
-			clocks = <&gcc GCC_MDIO1_AHB_CLK>;
+			clocks = <&gcc GCC_MDIO0_AHB_CLK>;
 			clock-names = "gcc_mdio_ahb_clk";
 
 			status = "disabled";

-- 
2.53.0


