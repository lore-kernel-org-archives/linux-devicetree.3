Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797524008;
	b=xGcRxvLNvMRr7Uw3xkPto2oEjqLydTIt3N7YCgykVGA5rKVLcty85MSY2ZGbPkbRWyBV
	 Pi4wDLbXpyWojLp1skUWgbofHnQ+VeAaIOY6vZCvJWPeaeWurkEIGHaC7/LyOuleksDax
	 wH42rex/cfZzaf3SVLuWv4H5JIARZUF4ZRjfD2KLTewUovAGjNuXvO2emaGK3Oamt24+X
	 pql1CjB45Hgxag0+3KeURW1el/Xo9gbRJ8U1FIbPICXmYgd7B8BxrsN91KlUDXItZwWiR
	 Dbl0m63Mbsnv4PFt4esjL286rdxC26YBT4VwzF0EwcvpwSqIBoFVLnW1em9PsD6duvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524008;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wM15KxoMsDSAm4Qf24nuPIqjZWOeP1AYBJmp1zJU0JA=;
	b=v7M62XAHEPctLZtrAWjIHBCrC8I2GV1bVu08HNg+wmR9QHr/RLntrkFNEnS4poVQOt3/
	 0l/EEoaJJlK9NqBETDBGWU0qC9ynQSKLbfLKkshqduQoeW7c+lyG+x0z2JNLfVefbr9sP
	 iOnfbPL8DnwOUWocPPhNUyUkoxmKFDPQ7+Z2gizn22zmeJJ2pauf0cmRctMNJJr5nFYDo
	 dYuy3Cl1fRH4QM3cec6Xl/CcNf2iVuAttLlHPxPgzN9xzU8LgSyMuRQB2BWf1b7ZQojCi
	 9PYZrJPmnntW+ZACYJu0VyOB3PaVoOXnCQV4mdraroavGXc8hOPHf4eUpPUl/e0VSGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XDfpoA4I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77BE8606A329;
	Thu, 17 Dec 2026 16:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XDfpoA4I
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797524008;
	b=Qjh4JZTSCQI5nceK6TEQGiCcvC/MKzXahQox6ONqiqJTP/E0sOeNYmvFNxU5cb9bIBwa
	 4aGh95J3ebm9aLTw8Dq48wcbfX+TpTcbTzXTJZJJUBjxBx+nfxvUxAGyGgcySCcVGQkUv
	 3O0JfrXj1vaCanN2BMOErZqVXQR+bJv8EFtV/DqzETGz0/QcdJtLV0/MRHbs+/nyWh+u1
	 nkVOwK6GHxWHmzuEzoEs9I+ub2/CrMruE3aNO5jdXQosCacTZiKXRWwjCbkepxw25y+Lr
	 PE12lN4ueGXgNjbWpLTnOaHIxj60g6FRifx4yaTkvQ1FwIZDc3ejE9v59/bKy3+/dCQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797524008;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wM15KxoMsDSAm4Qf24nuPIqjZWOeP1AYBJmp1zJU0JA=;
	b=Z/5PuUo90Bibo3kTo+sujOx/qZlfwUSotOys0r1fh+Z/Nw5OVlMEELQZTbsAMVescKQ0
	 wgxNNZ1Qu4P60OtdoksdsEj6Md/Uqba2AOryu+Kr9is6i53Mzs0LuLBG3vG1OkkC6fu8i
	 VxsOWsNWE+fZW3FdYYBGtGeXxc/aWnZWXDfZ1tsZlX1eqFbMLQZ7OhwtUvqePIfcBccWt
	 eXoXPRjNKAp7zmQgtVSxTuZIQB1/PUsVIVKMoZWOmGN6tODZ233bxFpyjWGONdiM1cd5I
	 1JTEELh2NdG9LD5wJv/vMJTQ3y+rkiwk5IAm3cQk+81G+5dxnacLk9EPO/KZQHB7/cQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D6BBB1F000DB;
	Thu, 17 Dec 2026 16:13:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524008;
	bh=wM15KxoMsDSAm4Qf24nuPIqjZWOeP1AYBJmp1zJU0JA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XDfpoA4I5Npv3ax7iA+d1YXQL6htwu6qXQBRf/v11fjx6tn+BXnyazsZMwDN4l8Hh
	 WesD5ZhtqxDBYuA9nFeIDGN8Ro7DTld/Li06WDMLKSfSEi9pyOwv0GQh/Ss7KYzrKb
	 F7tbtqGvvQqXyVvIJWEkwGued3+ZfqYj/0V1yvRJV0HIdi188ddPmYs5wBZOqAnCft
	 UCDawurbKGGtrvQhr7O9yI/HbmlzB+vwxSoG8Yg8PHibNxCNSeynUzrEMzIIGWlbE8
	 F1U+W3HrdFtzLbwU6cylRV/U8kI5nCV48VnmX83eAojjGtGPTuOXRWDzoaapv7XJA3
	 DfpRqZKVXhsQA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6468554DB9;
	Thu, 17 Dec 2026 16:13:27 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay <devnull+azkali.limited.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 23:13:24 +0700
Subject: [PATCH 2/2] arm64: dts: qcom: qcs8550-ayaneo-pocket-ds: move PCIe
 GPIOs to root ports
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
Message-Id: <20261217-pocketds-fixes-v1-2-3768eb15af77@gmail.com>
References: <20261217-pocketds-fixes-v1-0-3768eb15af77@gmail.com>
In-Reply-To: <20261217-pocketds-fixes-v1-0-3768eb15af77@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Teguh Sobirin <teguh@sobir.in>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797524004; l=1795;
 i=azkali.limited@gmail.com; s=20260510; h=from:subject:message-id;
 bh=8u4NBhO5G1ZQus2vcp+gmUV/WKSzQpCfJIVl83gCGaI=;
 b=Bjh/QhEK+KSud6ai/KcHVwxd0bWlUwMAvXklH7QlNpFDE2acI0yYKaC/p5/EM1Cp03RApKmAL
 0E4dwquJg6tBr+wfjeIxha/aAUjUCUQpHAt3bxBFf3eZ+yxLKO1Ex0T
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=I0Z0IdCdQJqNGX+FQUnXhrHg950u3cM6Xzz3YT6JOyQ=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20260510 with
 auth_id=774
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Reply-To: azkali.limited@gmail.com
Content-Transfer-Encoding: 8bit

From: Alexandre Hamamdjian <azkali.limited@gmail.com>

PERST# and WAKE# are still on the RC nodes, which pcie-qcom only
tolerates:

  qcom-pcie 1c00000.pcie: Reusing PERST# from Root Complex node. DT needs to be fixed!

Move them to the root ports like the other SM8550 boards, with WAKE#
active-low.

Fixes: b1d387319cdf ("arm64: dts: qcom: qcs8550: add basic devicetree for Ayaneo Pocket DS gaming console")
Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
 arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts b/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts
index 72c81667c085..dc9b2f093185 100644
--- a/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts
+++ b/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts
@@ -1043,9 +1043,6 @@ &mdss_dsi1_phy {
 };
 
 &pcie0 {
-	wake-gpios = <&tlmm 96 GPIO_ACTIVE_HIGH>;
-	perst-gpios = <&tlmm 94 GPIO_ACTIVE_LOW>;
-
 	max-link-speed = <2>;
 
 	pinctrl-0 = <&pcie0_default_state>;
@@ -1062,6 +1059,9 @@ &pcie0_phy {
 };
 
 &pcie0_port0 {
+	reset-gpios = <&tlmm 94 GPIO_ACTIVE_LOW>;
+	wake-gpios = <&tlmm 96 GPIO_ACTIVE_LOW>;
+
 	wifi@0 {
 		compatible = "pci17cb,1107";
 		reg = <0x10000 0x0 0x0 0x0 0x0>;
@@ -1079,9 +1079,6 @@ wifi@0 {
 };
 
 &pcie1 {
-	wake-gpios = <&tlmm 99 GPIO_ACTIVE_HIGH>;
-	perst-gpios = <&tlmm 97 GPIO_ACTIVE_LOW>;
-
 	pinctrl-0 = <&pcie1_default_state>;
 	pinctrl-names = "default";
 
@@ -1097,6 +1094,9 @@ &pcie1_phy {
 };
 
 &pcie1_port0 {
+	reset-gpios = <&tlmm 97 GPIO_ACTIVE_LOW>;
+	wake-gpios = <&tlmm 99 GPIO_ACTIVE_LOW>;
+
 	/* Renesas μPD720201 PCIe USB3.0 HOST CONTROLLER */
 	usb-controller@0 {
 		compatible = "pci1912,0014";

-- 
2.56.1


