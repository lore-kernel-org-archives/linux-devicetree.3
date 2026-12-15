Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797331203;
	b=CPvkynnlyYGVxYCl8osgdtKPOO0bUT64LZvsb31qh/ylEwv9U1vRnVTg5S3NDV43IfRc
	 XsLxR5guS0wstPFd5FJjQtgCIsJ5KfK4HEYUAbRnR0M1prVtQYIVllrB0LJRq8xTEbBFc
	 RVspz4rXp+gkOpTiuBNpZNerXSuuhP7G+1UrqI/bpCetLW7egwINA9j0EE2cIl+XFJ22L
	 SUosA5m4SGzD4yegwpW7aG+Fglii9I+IWIjZi83dc0Ycm68qRIKiv6V47XCqDstnwqdEi
	 Vi+UWYetw3PgBkx8BSwmHdeYPI/B+YxBSjbwTonrG+uCAvYzCORTwEK8rY+IBfBMRoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331203;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AZXzxUcx6cT/f1hmGGQ0FTLJEG4sjeOjrqxdEsA/830=;
	b=SWviawd+rfiznIoP3HYtUxW99bkWIX6WleobJeS51wjc/33QDCQWOW4hP71GYFQHdVxN
	 LXrLUSWQMdbN6RWaIal3neyhqEQv9HevhwsbOluBsX/cqL7u7AvIYKbUg+4g9jjqffm53
	 OGnCRojcnGmS6mS+0+iBCKqnZAmB5hdrWG9sgZglu3tlUunIzwZ5EGiWD+rXsRsUj8SSC
	 x1lJ6fCWLJoifAsM3UnxkGrsG7ITQ8QUVJuy6dRN9TnyIAbL6IqjvuPvlJ7uD2C4dcMtl
	 6coSwkkqRcGCCWHHCbbpYHRI2A3HokWy7PLewWp6td4Dbdt9H7F0K5hnN/dFqAMOjpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dnyub8cd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1B72606A324;
	Tue, 15 Dec 2026 10:40:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dnyub8cd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797331202;
	b=nKFvUOCvBk+jf+MBqtDXGy6n/4T7MY/cw6e4q18D4os9yGhqbL1n0XoWXe1oGoGN1Mib
	 VgeCWCTVJsnYNBPsljxy5+34BP+SmAzdsWXNT5b75x9/Ct1bAtPOvfS6HCG1jsjpN3S0r
	 4ZNx3LQgbEGWLBz3nH4KTMuNTcO19NnzrvgNQJVTku7Y7FljlRhV8ayosVBr+TYdrnmt+
	 Z9xvzq7aDMQj3gh0FrmM8dZbxbXh8ffeyUHbGPRjkIn9/2PgfCDJnQa4Oz4JluHoDVlgg
	 1Oji0E/cNtYEqE/bbfBHuAap1/b2SuW0rX58Dpq0UAv7mQJ+3HQxrku7EXlOjuTUPKg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797331202;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AZXzxUcx6cT/f1hmGGQ0FTLJEG4sjeOjrqxdEsA/830=;
	b=j6Kyr92NaeZeLsB/flHDFLCr6zkSU/KlXAqTa17z8YdI0jTFOBvVnhZnnSV+bTVMPNO0
	 d5w6iYodLzk+FKuh7PBMrEtiLktuNNKa21gz8z0tVO2AgtxFnvdlXT4/qb1iH1QixfX5u
	 HokU8SNWxfS9nEAngT/72FFgJJtzfSxwZGuL30H/XabktSi7TuFFRd5K1CCCdX8vZ0qNZ
	 R+o+PYH9HuTWWE8R8xlMoza88IjOiBdXSc4/9ts1QBC3izg3CwPgZqP2jFDDBHhKEiYAG
	 krnw9Ske0vjZV1ivBRBiWjKe7MEfMzaeU17UrCtA2FEU77GQoHOdQZaZ++fdK6k85HA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DFF161F01564;
	Tue, 15 Dec 2026 10:40:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797331202;
	bh=AZXzxUcx6cT/f1hmGGQ0FTLJEG4sjeOjrqxdEsA/830=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=dnyub8cdp1ZIQ0grL1q+wmcGGhtdbq8YfLeSUIPKIvPDqjwnSJIHeGUqLrFn8FzSM
	 N3LXIEc/ZRTHaKU8B13NlfnATI9iWl45OOsszBm4PnxvbS3wBYy/2JV54U9Ub/yubu
	 yaywgSQbqkSZyAPIhvrVJR9iZ0F3hNHnnYQML+SYC51TM280doypBE+cARbXhQKeqK
	 SeEAowauwhixUIs5L7T8KfVtpgJ0QUSvQESqNrRUwcp7K7+X2FPJzpO//xj73PRRkk
	 6dutWlosk39VLK/OV6eF+Ls7twcOzRySJqTR5c1B5av0VLJh+BMKHm9bHCeDCYgEGO
	 I9yKBQLeVp0Lg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3BDEF540AA;
	Tue, 15 Dec 2026 10:40:01 +0000 (UTC)
From: Troels Vognbjerg via B4 Relay <devnull+hekatombe.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 11:39:41 +0100
Subject: [PATCH] arm64: dts: qcom: glymur: Fix PDC extended SPI mapping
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
Message-Id: <20261215-glymur-espi-fix-v1-1-a2681f511ba4@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0NT3fScytzSIt3U4oJM3bTMCt20xCRzSwND05Q0g2QloK6ColSgMNj
 E6FgIv7g0KSs1uQRkjFJtLQBq6nhhcwAAAA==
X-Change-ID: 20261215-glymur-espi-fix-fab79015df0c
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Troels Vognbjerg <hekatombe@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1056;
 i=hekatombe@gmail.com; h=from:subject:message-id;
 bh=qlrZ8Lzdi930k7dLvxypLL4d595DfguAE2tVrmNwB0A=;
 b=owGbwMvMwCVmo5KxuyxHyZ/xtFoSQ7aiJENDSdHlEs/lt3TjuvoevkjS0Fikd3lzX16luNbjL
 Qu+PWLvmMjCIMbFYCmmyHIqRtdyDsv7s2+VYr/CzGFlAhkiLdLAAAQsDHy5iXmlRjpGeqbahnqG
 RjrGOkYMXJwCMNVVXgx/xbulJrPtd+k59+Sm5U/DyU07mwTfetXl3ljLt7q5P+QQHyPDnel1xU7
 FmTNXtblXi4T91Qy6JXoztHv9AYfrJRsf2jHzAwA=
X-Developer-Key: i=hekatombe@gmail.com; a=openpgp;
 fpr=CA5C2D399C04EFCDED225DF53C2468BB766C224F
X-Endpoint-Received: by B4 Relay for hekatombe@gmail.com/default with
 auth_id=1865
X-Original-From: Troels Vognbjerg <hekatombe@gmail.com>
Reply-To: hekatombe@gmail.com
Content-Transfer-Encoding: 7bit

From: Troels Vognbjerg <hekatombe@gmail.com>

Correct the ESPI mapping in qcom,pdc-ranges so that lid open and
close events are reported again.

Tested on the ASUS Zenbook A14 (UX3407NA) and A16 (UX3607OA).

Fixes: d793f5346645 ("irqchip/qcom-pdc: Handle ESPIs in qcom,pdc-ranges")
Signed-off-by: Troels Vognbjerg <hekatombe@gmail.com>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 2e347c7e8f43..6e19447ea576 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -6099,7 +6099,7 @@ pdc: interrupt-controller@b220000 {
 					  <130 717 12>,
 					  <142 251 5>,
 					  <147 796 16>,
-					  <171 4104 36>;
+					  <171 4136 36>;
 			#interrupt-cells = <2>;
 			interrupt-parent = <&intc>;
 			interrupt-controller;

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-glymur-espi-fix-fab79015df0c

Best regards,
--  
Troels Vognbjerg <hekatombe@gmail.com>


