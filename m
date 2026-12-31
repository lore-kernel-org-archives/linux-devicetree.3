Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798760760;
	b=m7UdGyIqoAiJUfQdJTKFOOlD71TPqbV4LrMWpea+si1teO8LoStvIduGmdm7TEa9YS96
	 ayggTFxkgx0PmMdsHk/tnt24yC5dJcpCEOK4X8aY3Mgws5OynxqFHafk269jcaatdg/CR
	 vNnZBqN1ep5ycrpnN0sKh3m4bE2+H2cW84u1U9dxPrfSPP92jNSWjGrQg1bQC0Jo+qkCu
	 MoqgMbew7QCvtdMG3dXn4rtIBKN+RuBTaiFbVB5ulCs/F9izpDRaKIiYepSNOss3zB+zh
	 LkUhUwGOqEjFkGJZM85gecyhCZaqvyfX5d0DsRizDhOUrYdm6Pv7XhqtF/XXSuxX8ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798760760;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SvrYmqZyIPgLL/Sq7UmNxT4Cd+v/bEaMHIjlNf2C1JU=;
	b=Mx+scC4lMZNnBkBWhSRJXO0UEb3+lxt2lrB756tX7IQg1ObCXHlvoJV7lk9HSHztde8R
	 RDZLwYpjctHjZAV6CWWolbM2AnawIDM5hlCVBbKs1olagN0HX4Y36I9ihoiLG6rHySDqH
	 tM2oIGn3+oqFkJQ/4/LBdso6wMRZYwvRyA6O6XlL+ApNBtL75se/7GSYQGS24fWBa6iR5
	 sx2mN/uiKB4Je7AIEyq9RWre4C8kjGsl7QKK0BsUPWzHrE878WzroIerE3yhzTva4vYMl
	 ExvW33m8GIpQBIqaJfI82GGWU/11fH+Ls3bvYKhauhGizk/j0v747uDiXOM+LdKqqvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F1cGkpZU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C919A606A68D;
	Thu, 31 Dec 2026 23:46:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F1cGkpZU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798760760;
	b=LY9H2klX7D2Hg13OBxmSQZIy7KUuPOdPFrJyL7/xHdylpoZSR1Jkp9x8zvyvQUkA6tYg
	 CBIga24o88jENkyvdnxPvhsRBtPYhajkL0hWhzMGGDxm5EM8JX3IvM3/Ms8fp+53MnCfF
	 poGNeRUtCB5snBa0xVwzTJ+eWB67xElas3keklnIzyqX85HgFIGcHbiD4wS2C5Owa9mIl
	 EO8mYvm9uHMmwXK3cFoQcxzRL8ySJOBWuYwBkOmmFgdJ6fUy4wLCsGQzWNuii2gWxJBw1
	 FoXn2omg7ni5I0Z0S8G1nZfmEYKuZvwszpQUw2Jpz+nxnVfo5sVnMDR4wvl5jZ0l4Vg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798760760;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SvrYmqZyIPgLL/Sq7UmNxT4Cd+v/bEaMHIjlNf2C1JU=;
	b=kD8OcPSN+flpEKRiAj9b00h7BxPn2iti7vg9Y5punZqtDjZLtjlpRHVHkmujrZrDFOvV
	 aHKdWqQyLsycO36M19ftoLw4ajI2M3NmY+4vLpu7zBPxe74cOphh8dPMEwwPYqbtB2uFx
	 UeTE8UgcjFg1OMUZyRbxFNVUHpeAv97SHEX7xKWacrb9HrkQ5qlLIwDqCOrVGD95UXZj9
	 p3eLcqwhEsaaRaQU14AFbZ6p/YEr5fpE3mdMu17wxeoMufCN+2p9nwp6N/didTGhRylfO
	 wEWBFkJ9XST62eb4ebILCkif4Zl7uWU/V4is0KlxNAQSa7isEe7hUO5gOaSizFuLFGg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 286D51F000D1;
	Thu, 31 Dec 2026 23:46:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798760760;
	bh=SvrYmqZyIPgLL/Sq7UmNxT4Cd+v/bEaMHIjlNf2C1JU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=F1cGkpZUVIXz+pBE9Rms8ofp+AmnT16RrfhYfGhv8VIGRhI0qhjGtkWOsSdvDRFgT
	 +EpiKA0sKb0t8ty8hv1Out6kA4Vk8PLWqm2D18n5JUXlc9ZVcruQQzhoa7G4K2QXnY
	 xbIOvZKrQyS3rSC8iTvrNp2mCIiarDmFLljwViqqEQA0FvEXY2+lt1qTm0fwbq+8KH
	 V1dglfq2RP6L6KV772YCJOzK2Vg3cQRqILRDsk/D40PrliKopZwwYS4qvdXy2wtbJ1
	 aA+mTEmcbZzUP0dh3PMYosscOjtfq4Xj/COeuMiyBzU0K2T+96OFLX4MSOufUhNCBT
	 EL1RDz+BEPWYw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A768754F44;
	Thu, 31 Dec 2026 23:45:59 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Fri, 01 Jan 2027 00:45:52 +0100
Subject: [PATCH 3/3] arm64: dts: qcom: sm8150-kumano: Complete NFC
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
Message-Id: <20270101-full-compatible-v1-3-346f70ac4091@ixit.cz>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1158; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=DFW+JsZaQ+DnPSreuocdkCBMS82fXPEXQ1iug8V6+dI=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrNuk26miTABBjBvOv2zJS4KmxY1RNSfwGQd6yf
 rugD7zNE0KJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCazbpNgAKCRBgAj/E00kg
 co1/D/9XPgE39v6sRegn1XghVEL6S00tcKVYrz0RZ9rxqnT6cqRtYp6Fp56b2unTAfb5EuhcYAb
 Gc1q5l5uSWLC9jHR/CXBAz/YEDea57PdZWNXKk02JUdPaiOJV4U8Wyeh7RTvea6oN1phoW/04EE
 eNFrUQpqJancqKbZFnVwdqOkFowprLnvfVgHEAHIXe3XcUzApFrRQIdvfChSb123PGibvBw942h
 0eJYTGUhEeRbgPjDfXM4sMRjmWNsYH258wj9NjdBcHgdtmpqFFltwE0479mnxHW6iiB8IIHtcQo
 1r+2m4yA5lhnESlvTho2FNwTIl4bFZ0mbcGC9flxbxJVNG+cALDnyemk3+gl+1KoR+A5oAfmXat
 w4AxmazkSAdJxBY8p7/qwfNZG0YmuHVjlTbzsxW0PTnnfKmIeH52B+WDiEvSSPK9KGxZIuxwg41
 ZRby88JHW779eR1rHGh0iaS05xk5YcA6oMXSvw9HlMdAtSFROG/whlxic0F/iZGrI7p9+gNI6oi
 6k1SZ+FOVEa0kZ9ARjTAUTDIm+IknU+JsW0WhjjX7uXy/85iMHkJJMN9XwJ+46PUjao+WtxVC3z
 SMR0uqXiywVFi+cZtoBGF/uRKRNoySsS5QwbLmg/8RxdvGcTdIDeHRaovoS5mb5fjBPJIxPea1t
 IRCzXUxBKZ9dVAQ==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

Add missing PN557 device compatible.

Link: https://github.com/sonyxperiadev/device-sony-kumano/pull/30
Fixes: 6cef82a8a7d9 ("arm64: dts: qcom: sm8150-kumano: Add NXP PN553 NFC")
Signed-off-by: David Heidelberg <david@ixit.cz>
---
 arch/arm64/boot/dts/qcom/sm8150-sony-xperia-kumano.dtsi | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8150-sony-xperia-kumano.dtsi b/arch/arm64/boot/dts/qcom/sm8150-sony-xperia-kumano.dtsi
index 6c2e2bf869d0d..002911c7ab0bb 100644
--- a/arch/arm64/boot/dts/qcom/sm8150-sony-xperia-kumano.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8150-sony-xperia-kumano.dtsi
@@ -488,17 +488,18 @@ vreg_l11c_3p3: ldo11 {
 &i2c4 {
 	status = "okay";
 
 	/* Qcom SMB1355 @ c */
 	/* Qcom SMB1390 @ 10 */
 	/* Qcom FSA4480 USB-C audio switch @ 43 */
 
 	nfc@28 {
-		compatible = "nxp,nxp-nci-i2c";
+		compatible = "nxp,pn557",
+			     "nxp,nxp-nci-i2c";
 		reg = <0x28>;
 
 		interrupt-parent = <&tlmm>;
 		interrupts = <47 IRQ_TYPE_EDGE_RISING>;
 
 		enable-gpios = <&tlmm 41 GPIO_ACTIVE_HIGH>;
 		firmware-gpios = <&tlmm 48 GPIO_ACTIVE_HIGH>;
 	};

-- 
2.55.0


