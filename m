Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798760760;
	b=Qijn/t6dQyfU7zcn7lnTkFeZs3qWFil1q0R6KC4qWwwZyuvcCMBKCzJann/CXvOMnwz/
	 JixdktxPDQv18zXUUSh7cR5P0TlP6dbhMoPvuVaB3i0HSTdaFcqVk2U5uUbh3b3oqT9Ix
	 5WbAgseq9xaykvJccCU4mT5vqi6bgETM74ICFkTRWYzRKlx35366dnoY52bGYcF5EegUX
	 o1LX3UUfZ12HC1xkser3ZUbIU6HDBVB282zvGZXgAPmRZT9/Tw8h3fA7q2TjeSgyyOFNM
	 q0d5K26roegM+2YbsKgzd2a0C/N2jzcu6ZTIETNLo5UmvsAU0NTvnsO7OnwiAhgqOoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798760760;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wfdu79owxGtjyqusfejjO+ghPKc0M/ONN4NEIMIkQoo=;
	b=m14AkO+PrJL35IyYJH+TE0mlgUV4uZmDLdaY2TqpRrs0+sBQ3XvJWy96RmSfM+UTRwDj
	 66LOnyeJP6gutYVsHHZF2tvo0ph4a403qlpabKLnCSAGmMvu3ApNR1gemDZrfyZDkoS7N
	 Ah5YBQT03fpu8v/k+9ucNvR+xuQ5ZO8Iq1rWjeTN/EUmIdFaKejdIR0NkTRHHmk9tiG98
	 ri+p0Y3gYeE4n577Ru4nIXFXfKJOgGJVZ9GgHaVibsOedbyzRLxIOUhklDchq/+ggDxG7
	 BSj7kolmdmDcYvQA4QJl1cHO4/zurKXAS8vyQE0cwK0uIq+w0JmZy83VKc0OGiDt8GQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RLBk+9+C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84EC5606A686;
	Thu, 31 Dec 2026 23:46:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RLBk+9+C
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798760760;
	b=rwRVgq581a/OTEToq/mhKAYdbG/EdjHStDwMchZfXMC9TFBsjcmNtS7KNzgpMb4JrMap
	 j/OnUF18haYKNc3IkLQNqbxZZ5wHmJHWvwniynPeFumpBUcgyN2FP4/LuKnXUA9WI2CIF
	 w7cyMduydEgl4wrwtHAp3Mv8gNDStvZwWI7HrGK1zpGOz1JRGq/YwpFjPNUUVYxjiuYh6
	 Tc0JiA4aSTlpYWvrP+1XjML8m4L7HcgsFLnWWMMyYCpesYtREeLXEN4AMWZo4/eDu/B50
	 KHemIQuumDzsdlf18rVKfSEXMuY3RRPHNFITvZucWgwXdPr4ZorhcVExx+O455hrwNQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798760760;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wfdu79owxGtjyqusfejjO+ghPKc0M/ONN4NEIMIkQoo=;
	b=Uxya0DWN1ctLniJtMWVWjv49RoGsykkn8l5kT+6Aa0EYGt2JUAcxbdH5VWLfDS0Pk1Iq
	 /0VxRrMr7DpdnFjw6YMc1ex8UaODi1wNHXztxhGmxX0+4IdSvMw5j8UPFSvPIs04dsbdE
	 TyLyX+E4nxTfccEefM3T4FHVx0TBDu8jcZyCV7sNesJ35/hMFPZCUrSQ58LfXQqD4GM5T
	 Y+PxB2ppoeOaT75lLbgwUPbCtonKrGgx2bAQ7J29xWiPNhhLoBK7f14CBWS2zeLI91KCi
	 pb+Z/lFByRubdZ60dpKVQJJK7/HHq7VUEp3YGGKRUE7UINVEbmY0DlHRWDR24/9lNnw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9B4521F000CA;
	Thu, 31 Dec 2026 23:45:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798760760;
	bh=wfdu79owxGtjyqusfejjO+ghPKc0M/ONN4NEIMIkQoo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RLBk+9+CgULuUq5EjnKm7D+CNRk39JIqvG/2UFnwQRA3ACdTs9WwgNjmAI/LJhy0h
	 T6kxwFcBL0tEh1HGXw2MakDm5WYE+ffaUw1fTS0sdBo5t+9E5dyyVYt8ZL1fROT9hB
	 YyL6RsiaSOQyrJZu0hbgUFZ1pL0SLGbjx+mjyyuQXIV8pVFWuHf6jmkR0eR8W9ATIZ
	 FWhUYHPlJP6XJijwgp31xuhd+he7AjSAx0Bik1CBhusHTrOCJWIhgf4Jmmgf4eAPeo
	 u2tGmpin4V5+SsxjN3MPjuWonCGuJNK9skOl3FR7/m7TMNp4UTLtaWFwePfxPEuLWj
	 EQLrugHNUHkNQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 26F1F54F3D;
	Thu, 31 Dec 2026 23:45:59 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Fri, 01 Jan 2027 00:45:50 +0100
Subject: [PATCH 1/3] arm64: dts: qcom: msm8998-oneplus: Complete NFC
 compatible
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
Message-Id: <20270101-full-compatible-v1-1-346f70ac4091@ixit.cz>
References: <20270101-full-compatible-v1-0-346f70ac4091@ixit.cz>
In-Reply-To: <20270101-full-compatible-v1-0-346f70ac4091@ixit.cz>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Jami Kettunen <jami.kettunen@somainline.org>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Marijn Suijten <marijn.suijten@somainline.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1004; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=F8ZLVUr+MxG/XlfPnN53jXjCJzcE9ebqaf2oLinC4B0=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrNuk1QL0uUDMe3VYBV129+Fpqa+hlziu4IiXdz
 OlAyA7gzHeJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCazbpNQAKCRBgAj/E00kg
 ckGGD/9wNwaTFkN3Bqa792/J6Hfu39DOrcC/H8ntjuzhBvogLcg6KjkfyOHHLRX+O6nuo5Ih0fd
 lBRL+zhLZuv3aimcb3EVDI730TfwBtJdEnzafW2ghjZUCO86EwzrRGM3igZi1BzP6FVEWzKL+n0
 m3ahzT6M/YKPipaAlHid+zixJE7BtZ4A5Sz8yW8ywbb5wpgdolh6GWk8HXaiwH2HAji26IdPTw9
 V3Ohm7DReMEq1y6937akWCXMjsZd4oPXljn0WNjce4qN1M8gPQwdCTKw+yggVaJ3yRA2S38KkI7
 XSHqa5ddRy+IOLsJvjGOqehx9Av8Ve9JLrRpzDaD6sTt5prURQxC15zR0L5Rercqzraevy3YjhM
 aaBY/jAe3ULjE2jQTIczELpimGz0p432SDQOtR5a2Fc58nmUwMdXktf9lsIohbr8sW5fqWITrYq
 vEjaWnKARMBmWcAoXaqo32vckWMtlEBITqbtv9TDnGsphzf7+bVrxBg+GjX3ehLgswryUVAXVDt
 y9Ru4aAQag7dMr0YwSupmxukayQ3tOMKdl2XnRmPXvE55au2JhzNHYAbWjEVxQhWXILPfjqUa/y
 RHspgjo18nc1L/62bKbIgWjO8UglHSoYqqloLOwV81a17rPHJXugYTluyG/8ON2wWr3Q7GUWhCx
 RbEEP11Lz0B4PCw==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

The device stated by initial commit is PN553, thus define it.

Fixes: 726111e68719 ("arm64: dts: qcom: msm8998-oneplus-common: Add NFC")
Signed-off-by: David Heidelberg <david@ixit.cz>
---
 arch/arm64/boot/dts/qcom/msm8998-oneplus-common.dtsi | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/msm8998-oneplus-common.dtsi b/arch/arm64/boot/dts/qcom/msm8998-oneplus-common.dtsi
index e6a69d942a4a4..64be1d6bbda22 100644
--- a/arch/arm64/boot/dts/qcom/msm8998-oneplus-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8998-oneplus-common.dtsi
@@ -200,17 +200,18 @@ rmi4_f12: rmi4-f12@12 {
 		};
 	};
 };
 
 &blsp1_i2c6 {
 	status = "okay";
 
 	nfc@28 {
-		compatible = "nxp,nxp-nci-i2c";
+		compatible = "nxp,pn553",
+			     "nxp,nxp-nci-i2c";
 		reg = <0x28>;
 
 		interrupt-parent = <&tlmm>;
 		interrupts = <92 IRQ_TYPE_LEVEL_HIGH>;
 
 		enable-gpios = <&tlmm 116 GPIO_ACTIVE_HIGH>;
 
 		pinctrl-names = "default";

-- 
2.55.0


