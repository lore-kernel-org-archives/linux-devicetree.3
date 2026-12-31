Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798760760;
	b=pyYc3ryyIDOA6nICnSAuzlC0mm17nyIgsFiAYBpBAse6ytdVlc8XYrfWICdL+tgid72y
	 9fbD2cyPnR64AxiPtsPhl7aVFPvSBZE2z4O7N2pN1CfR00+5b7vWOwza6qmLmn9I717Ia
	 ZVnMjU2cz4b5gkoedb+P6w15GDjsRqmONRoq0Xc1gDdVmcOjFL2PL9P70Iqxzoj00FV7a
	 0Wi7LkQIw7+36JpaJosH5Dg8aBpK9e1Q8kM+hNLfs42nr5zfYYsMeHJ5O7arZW/lHv1tj
	 d+1/eLtANB9p7YnqLuEaW9HBtcBGmNlvGE4rKrBcHk3sqS+alJyhAaoGpq3VlzrkYFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798760760;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2Y+bFZIjWl96YG/osoF5V3XJU/YZLFlUeMXRKVhy12c=;
	b=wNGXzKFjvLQqXarP2zmnlyQ/bWNkPg6oBLRaIlbGY101pWme1SDnB3h6YOd1QAfbAc4F
	 6wLSzYY1hYSdteczUkp/JP/wDjsTRI2rADmNUsc8cOlxXO/aiXfVHGkUQoUatfuucswDL
	 XugIxhjuURl4JNXloU/l8yJNpdhoeH5RPRSdzVCkAN26RY99rJRFI8gvjEbp8EpPCJ0uv
	 lU/Qs/q6xcLOsjKPlAnrt4n053D2AB3JPWemLF5b4LI1D/CzwuIqIkBvZc1sc+yMEJEnz
	 7g49T3fI/MzX4Tw+IAAjJiQg9iRAXmjkExWVRdTE4tAmZK4l4L5/Qux5b/OP4fsg1eA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O/nVTC4l";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 986C6606A688;
	Thu, 31 Dec 2026 23:46:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O/nVTC4l
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798760760;
	b=NxLBjLu3NGCY2uLA7iL8ggOVi8VO+VZEEokQoRWhwviiah1rvP0Xhm073TSixOPlziWZ
	 zb9MufioflpBKosWu6g3mKRr+CCkYK/htAyEW8IQtAjAmuBTM5MuuZQ+KLpzQfFu5l3JD
	 gpNlxA8Su7HYL7an9xPgpRynnYDpuLxyfwEkZsTUgQQEXzbxZPWFhKAIj714Z8NXutUof
	 Z7aPONVV1YbK0ZKVJ9R6SCwdKI/ufrHB6egMcG7P5FHHAeKKiMmQ8TmTfwf+yLiD4IhIf
	 e2ucqD9ny2j1lgnJSGr5ufgyxJfrX47AZGjyQrTIpqzOSfilw8mTlTpzgQX+eTloT/w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798760760;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2Y+bFZIjWl96YG/osoF5V3XJU/YZLFlUeMXRKVhy12c=;
	b=tHv43ZHxGULWLkjyZtXZzWVcT5F31eQ/NYJ56nEA2wazggpkySYKBCdtioAFQsYgsmMy
	 mbRn5P1gdu5Sp3qD5vKy4LJCK5L1+8/mRxVUNBQE/Vv0BBwJuYmLQaxcKWm4TBrCXk11X
	 OG+JjaHSOTQ3dis8mW79KhGtDQyu/y+hTX60TiWLr54pc54aBL6UjG6ymGSrtV8PiUX5P
	 sZjK2bhKfMgnfw16o0wqR/7jMNpjWoea7Gc8CjBBKUCWooccMIok9UwSzitQbVZ0UjtMe
	 +cuJ6i2JC0l11lqJXudvKWDOB9RjHZX3IEVWP4HVisGGGvfzErS0EXGKLFlixTaOZNA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DA8861F000D0;
	Thu, 31 Dec 2026 23:45:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798760760;
	bh=2Y+bFZIjWl96YG/osoF5V3XJU/YZLFlUeMXRKVhy12c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O/nVTC4lRGnOQuPQAWS5j6ZZHo+g9bERWPOdLYhCGXA3HCPeoequZq6w9FkB3Mj0K
	 SpEoDsNbOJlRY4XFDaZbm/vUmns6wDDOBhB2V++9muM/aLmcAGaZ7zyvVhUPcuDTD9
	 2izFEzMU/mhqhqhj5wULjMqk1LR19e2j6Y9icAuQiyjNt5G0jg722MbqLEdLF3tDnB
	 9RL8+WxrU4TjTcWgJRROpQ5X7VTzkg50BFz7Q3l5+EFBR7WTbmZ8GVc6AJZzflybfj
	 QS64wDqFesjWIq1yNmTrkpHQ1fDaquOddigdgCQ8fbA/O46qWbO/fVuxDLGyV2SmE2
	 Y0iI3+CAWtt1A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6637654F40;
	Thu, 31 Dec 2026 23:45:59 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Fri, 01 Jan 2027 00:45:51 +0100
Subject: [PATCH 2/3] arm64: dts: qcom: sm8250-sony-xperia: NFC uses PN557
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
Message-Id: <20270101-full-compatible-v1-2-346f70ac4091@ixit.cz>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1014; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=nnlWOfQ/53YxgAUwENhf9+pKxQXIPTzijADG7j2IP0o=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrNuk1Fj8dm/OSkv7z3MyhaRovAi1AGz0mRnc8S
 ZCBLpAsKYKJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCazbpNQAKCRBgAj/E00kg
 cmVwD/9bVqzl9HNLYj5yABAz0wSrwGGDQe4rL6IRXyARdn1toBhGfsRZXswJ/tFP/VwIg5fRFWh
 5Q/e3tLv1NOXsdXy1SzibJZckNgdc58e6RxrhXf3uzjgJjILUOMK9GUkXWPF+UV1y3c0lNFKD3m
 7PzCjKFPDmfRDTiL0j7SasWgdZZycyXvsZYJsGEbgVuwqxfRsHPE1pjlYcPepMW65d5/f9qXYls
 L+3mZzkOzSv5hMZK2XhwceAGhK1OCmavag+3swkkkOXzG04ErhWSCBbubOoG43aA1LJDHYQLS5W
 hFQevq6ZO8LjJuOXus+i2DsRqdLtDqudg3pgZqhF4ngsCYEdvYJn8aNd6P0pqrVALk81KhHeXXI
 1iNT0E0EB5K1Crk7xOuFIGhpX4TG1jAPgX+ltJdVSbnw3gcSBc8rgbFZEe15BuOhGNihUoAod4E
 lnKnVN4mTWJVtvumD+eV5v/dQPUGQBjw848YDZIUo/kaEFSyYVVpfn+TsESkJUZkErj0SAybLXk
 tgBkNQdeoJZeZqvR/BIUFQpL2lR0a/tn/V3GEFi7FyybWkCasZxuQK4DJhQldlAdO3ZkzE94Iff
 XhpilUYt3ycjNaenfp2EP5g6xciafixhq2gzuNO6JAgs20mgLAB3BgP81hNqMJjtRyEfXY+kjWh
 I2Gb6wncYeH238Q==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

Add missing device compatible.

Fixes: 37eac5a5fe27 ("arm64: dts: qcom: sm8250-edo: Add NXP PN553 NFC")
Signed-off-by: David Heidelberg <david@ixit.cz>
---
 arch/arm64/boot/dts/qcom/sm8250-sony-xperia-edo.dtsi | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8250-sony-xperia-edo.dtsi b/arch/arm64/boot/dts/qcom/sm8250-sony-xperia-edo.dtsi
index 51c0caaf4ea12..51e01f23de3eb 100644
--- a/arch/arm64/boot/dts/qcom/sm8250-sony-xperia-edo.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250-sony-xperia-edo.dtsi
@@ -454,17 +454,18 @@ &gpi_dma2 {
 	status = "okay";
 };
 
 &i2c1 {
 	status = "okay";
 	clock-frequency = <400000>;
 
 	nfc@28 {
-		compatible = "nxp,nxp-nci-i2c";
+		compatible = "nxp,pn557",
+			     "nxp,nxp-nci-i2c";
 		reg = <0x28>;
 
 		interrupt-parent = <&tlmm>;
 		interrupts = <111 IRQ_TYPE_EDGE_RISING>;
 
 		enable-gpios = <&tlmm 6 GPIO_ACTIVE_HIGH>;
 		firmware-gpios = <&tlmm 110 GPIO_ACTIVE_HIGH>;
 	};

-- 
2.55.0


