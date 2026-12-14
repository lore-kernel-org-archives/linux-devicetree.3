Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797275233;
	b=B0QEp4694IlQ5HD1FZM1isP1JVSCDrpk+BdK/Slq0m0HNGk9DMRXljqEqE2RGLHKlW7A
	 CA//FpnUFwUSsxw9jYiEugJTQ0qN0HOENW2k9xYxcjmQLTUhKsAfHYXLHFdTR0zFjmClC
	 Ho5KfvsiVRtAV4plnZh0/lAB36vY6y5uEVDFhEvmDPazCN6I+gIpiDcHSYkBx/dOyrOan
	 AcA++pHrLiafL2drRWyGyRV1DlWmEeJcsndMT3IzHaSj9KBv8P7Vc7oIO1mrN09YQUorZ
	 6WSF/cBjvaWwoHjeL4In/x6JCId5eyv5xCRjlp154ecpPy1tMb376uKvCWzjSfbo3Aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275233;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qfTnHt5LBrilE3PgHhZ93fMtL9/7BvTfQFHVThgm+KY=;
	b=0CZysBKnX/lFzEeFB+FbJr2JxCe5lhzthV2+QY3dJ7/kdDxWgXb8wHQ97h+kdmL2e6mu
	 OPuk4iUmPfNgazt5UnmftDKdp2NiMYVcWt1wBmDYHGZOLn40mTlKeJstCvxQHTMewWdi4
	 tSd9/GxwKHE5jUCaFYCN8IEB3pAjL8X8sUufOLbemKxsdHHFe63GM+wdUUU3RCs5p2tfM
	 Eer91aMCwFaYRsse71Ws/Og7BftFNPfmsPKtJufzl3cx9OwmPp+nvrvrHcPxbwGVutXJT
	 lnOdBpdICmi5HAs6F5135TvHwNcom2dQ0SpIpfCBdarGd8tSty0ajZS9sHNpvlYTXDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hVIDKAKl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E26D4606A324;
	Mon, 14 Dec 2026 19:07:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hVIDKAKl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797275232;
	b=TqajzRuv1KwmTWaGWVh/6rtKZxbAUw2YYij119sjXyWlOMTqkaKEZiQXvjBmPYn24AW8
	 PaK2770olcCYpU9YSJBWLp2V7pht+fg2yOlsk9fD2YxTJACqX35rEPpYtk61RckHv58fQ
	 a7jDO3vCs10Qh6GfCb3cHNF6sRWQSF1uH1j3t2AnAhP5CIp0D90zIdO0mbgipBfZiRWmL
	 JoYlVbekFZ+tn8p10DLASMLaJcgj1YwhNG1E5mse2Pl5CTDuZDhzTNPo/djEe0A9nh3dt
	 yW/6i5BOX7JxzySCRvnJdM1+gVybIvDOflV9JJ0gUnF1l4REzaavUJnfUNaTBoLw9LA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797275232;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qfTnHt5LBrilE3PgHhZ93fMtL9/7BvTfQFHVThgm+KY=;
	b=ABCosnDLAUPYunYMfGUgOTdT8AmIrxZTg2HiHlIeoHzS75pTsZqBfe916mSylAO9vNPN
	 GQ6aDgIGZHlXCR55+25G3l/h2ysEiGPgWa9OFNXAETzJVZ8WQq3RwylRQVYwc4cVy+K+o
	 rZe6owIrqhenJjmIoE4z53DsQZVVfxA/ugOwUWWOGqGDbB4IrFry3g5Hq8fnVmBmBTvcD
	 Dmodocrb4+Y4UGKlZM7YykM29hpsfoO/AXwnnIv/7Rxjq+FohmVX1DC43W16gd6JznBnT
	 srfx8xmTkh3aPGk820mQLWndCQ/LjvvqVYU3g6Q24oNxgX05z+tyAdV7WQL7jEVHprA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DCCE41F01565;
	Mon, 14 Dec 2026 19:07:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797275232;
	bh=qfTnHt5LBrilE3PgHhZ93fMtL9/7BvTfQFHVThgm+KY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=hVIDKAKl7U++TJO34/LCmeUBwVHA2mGr2whG80B6OhhhUyYaWE87Fee7izDrVnORz
	 WeTzwZbtof1Q38A+245XkDNROhekR3L1f/rTGYdUOemxq5oioLY76X/P3s7fqH6VVD
	 FB3mQkU2q/fTxjpTt9bfj/A5AnxCsrFF2GMPP2IHMnztfjn1BcNwOLbzc1IKpx4Efh
	 TyLX/FzXmeRTas2wGLOz8Q+s9IKR4JtpiZ8lZNelbcBp3XtAQeNKzdxfHREDjZhCw2
	 DtEH3UwwfxM8RTHrGDx3bSB7tjTwICnpkBWOlh6YInG/VmN8VB4Vd6UtF/w4VyS6mF
	 CIjOKNiUrxaNQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3F37153CCB;
	Mon, 14 Dec 2026 19:07:11 +0000 (UTC)
From: Alexandru Marc Serdeliuc via B4 Relay <devnull+serdeliuk.yahoo.com@kernel.org>
Date: Mon, 14 Dec 2026 20:08:12 +0100
Subject: [PATCH] arm64: dts: qcom: x1-asus-zenbook-a14: Enable the IR flash
 LED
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
Message-Id: <20261214-b4-a14-ir-led-v1-1-4ad85c24edcb@yahoo.com>
X-B4-Tracking: v=1; b=H4sIAJs+IGsC/x2MywqAIBAAfyX23IKKJfUr0cHHVgthoRCB+O9Jp
 2EOMwUyJaYMc1cg0cOZr9hE9h34w8adkENzUEKNUkmNTqNt4IQnBTTCeTJqGkyQ0Jo70cbv/1v
 WWj+yAAcCXwAAAA==
X-Change-ID: 20261214-b4-a14-ir-led-70bce72957d1
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797275291; l=1671;
 i=serdeliuk@yahoo.com; s=20240326; h=from:subject:message-id;
 bh=dfDiK0Umz1W3yp21hgAAt4pGLc+XTfbtEaonAftyNOw=;
 b=QM30XZqNGVskTqt10A567FWEZ0cXbXHMm98+kw7fDr9SS6U9vgqO72IvRXteaIIP61ccpTZCy
 cYEg/v6oOEaCOjEAqXssuQK5dlXwqHUmSTAnRNcGczlGS7o/MvQogsE
X-Developer-Key: i=serdeliuk@yahoo.com; a=ed25519;
 pk=aWyveUE11qfDOOlRIFayXukrNn39BvZ9k9uq94dAsgY=
X-Endpoint-Received: by B4 Relay for serdeliuk@yahoo.com/20240326 with
 auth_id=147
X-Original-From: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
Reply-To: serdeliuk@yahoo.com
Content-Transfer-Encoding: 7bit

From: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>

The Zenbook A14 has an IR LED next to the IR camera. It is connected to
the flash controller of the PM8550. Enable it.

The LED needs channels 1 and 4 together. With only one of them it does
not light.

The flash current limit is 700 mA, same as in Windows.

Signed-off-by: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
---
Tested on my UX3407QA (x1p42100). With the LED at 250 mA the image from
the IR camera is much brighter. I did not test the flash at 700 mA,
which is the value Windows uses.

The UX3407RA uses the same dtsi, but I do not have one, so it is not
tested there.
---
 arch/arm64/boot/dts/qcom/x1-asus-zenbook-a14.dtsi | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/x1-asus-zenbook-a14.dtsi b/arch/arm64/boot/dts/qcom/x1-asus-zenbook-a14.dtsi
index ceda30b1f2545f652e1625b6128d2fff6aa19545..93376a08934a3175bcbfea8f325d30f062be7469 100644
--- a/arch/arm64/boot/dts/qcom/x1-asus-zenbook-a14.dtsi
+++ b/arch/arm64/boot/dts/qcom/x1-asus-zenbook-a14.dtsi
@@ -1118,6 +1118,19 @@ &pcie6a_port0 {
 	wake-gpios = <&tlmm 154 GPIO_ACTIVE_LOW>;
 };
 
+&pm8550_flash {
+	status = "okay";
+
+	ir_led: led-0 {
+		function = LED_FUNCTION_FLASH;
+		color = <LED_COLOR_ID_IR>;
+		led-sources = <1>, <4>;
+		led-max-microamp = <250000>;
+		flash-max-microamp = <700000>;
+		flash-max-timeout-us = <1280000>;
+	};
+};
+
 &pm8550_gpios {
 	rtmr0_default: rtmr0-reset-n-active-state {
 		pins = "gpio10";

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261214-b4-a14-ir-led-70bce72957d1

Best regards,
-- 
Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>


