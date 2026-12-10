Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796871189;
	b=BNGZWfVyuQJjFjxhg+tPx34cZ8GKnupxMQ3SNvNWodZMgsI7RllPAnKZABUOSEkIq9uY
	 eT4fmEGSDls8vj5iVlOuEY14awK6umdyVpOD4jjnRM3VL74Via+kX2cKq8UDs7t8ZumKd
	 khRQT+xqPWNoSpTi1hwOn9xSci8RuGTDyLa65SQEOE7SNT/UNN/F6gRjV1slOIIg31POw
	 R2EDA73YxBdpNmvebsLtmu2B6pXP98EJuvD0VwmK0jGdOful49AWW3unepSOIFdyxE7kQ
	 l6AhpxV3+WjGGUtSrbUvd/LK2+VtIVizg1R/TdsymX7X9eszPgbzM2YeDeyLznIOSTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871189;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=O0h8ImP8V+C73wa0uLhAwBfzevWwJfzR7I8Xzl1IU54=;
	b=vjvr8qOf3m09ScGMPDC+I51RDuJhiiELq6AuI4AxrXeyZfmuK39jjXAsPICiRNLDcCZT
	 ly3zb4gUO9lBZzi0jQnbwp/VDyxRxWNrV0N4m0nQCTejfZM+cCskBbjbDSfmzLb1uuQ6+
	 jG9j9AiFIrSzOHcRinzdtA2v0N2GeL1VSt0HroUCt8YRIHkWv1JcZbAjc55BmUNN0Gdz7
	 6cc51BIp8/IRWkDgfDXYpYTaNUNB/+ceCT/tA5CD+xduhC93FpDrotgRRFyVM2JYSgR+y
	 vOo1rpucLBhDZ1enPafbBBpDT4D1Dfg2I/N7PF3SCw/E7lPk970colI20gwLXtPsClA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZVKyUsO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D47606A31A;
	Thu, 10 Dec 2026 02:53:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZVKyUsO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796871188;
	b=XXtyk0Fwrcrvl+EW8fQQpxnTKspzXTqkYXVXlgkXoLSYxmS8Yo80dg9RY1j3JQuDYavn
	 c38a2PNsbtsqeZyCGyBKjf7WuELFZmBaMHlZcpwkArnIPFPQb/c50jvScS2AjBsZmVt0d
	 EgQBGpqrKlKZ/LfaYun/1J/hMjM9N5GoXvPpLM3Uw2DBCtppUHh+xZo3bp4ys2UPV2UTM
	 cBEiwFOgFyS6ED72+OnC45Og1d+Q1jqQc90udqp0EJkBInqxFU5hvhZmb/ImFZucLMBwz
	 CHBU0VUjBMq9kvaqxZf1yYYNevM7oR2gsj4YuwKDFvdPE24j0sWKGEB2JN+P+Gz/OyQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796871188;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=O0h8ImP8V+C73wa0uLhAwBfzevWwJfzR7I8Xzl1IU54=;
	b=SWdB2avuXpDSJHDLh+oxkY9iN0gExnD/GS3kHn2nXijjuR+ZaDkKNRZqjMWyZHVnumg4
	 jvxcu0Abp+IDe8yuEgyWludTPPTO0qmJr6VHYbMr4ZCugb03vctCycRCFu5oUG7o9Ftkc
	 OvpDZXJ6p3dlTTFdw2oqx5h7gLMwsUgAlPaanZqouHn3/uhoe1O1+wqq8IyHI/mj/9mUx
	 QVaDuFdNeah5J7X18u9ZtUSPAZKmHKI0jUbEVI0fpGfx+MyobfWKGDf22f+O8xa5neru9
	 GQYBF/CvkUtDnfTv4Tmb3AJc5gEmb3VwxbgsoMCv2grpiF5kiikT6GS82XjZh8RdGRw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 422C31F0092B;
	Thu, 10 Dec 2026 02:53:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796871188;
	bh=O0h8ImP8V+C73wa0uLhAwBfzevWwJfzR7I8Xzl1IU54=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=VZVKyUsOx3B5Tla4NTXJqj0pZ86Bb/+QspSXai3Kz9K08JA1ME1U1R709y76FnHtB
	 RCwH0cShJFIJcihF1K5dkspST2/58DjTAlkUfUrQVM6yf7zsUpX46GRxwMATjyqX/j
	 3Ya0HGZsWMmPVh5Z4nqLgvq84cWMR0ELjPZuA2yZUcp0T6tHacmbYUoTf7tI1eYU21
	 cA9j9AVRio0y5rIGLo3KOtQzw6vNDR02165GP2vszOj4s8/4iLKYNab/ZXpDklHZCR
	 DYwodYjBFAK4VcXJopYk1hxuskXbiommusBTElmZko5Vh2czbgM0860M2DMP7oujuM
	 HRcBz6OvWixXg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 91AC851D36;
	Thu, 10 Dec 2026 02:53:07 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Subject: [PATCH 0/2] arm64: dts: qcom: Add Motorola Moto G5S (montana)
Date: Thu, 10 Dec 2026 03:53:06 +0100
Message-Id: <20261210-b4-montana-dts-v1-0-8a6069e1070b@proton.me>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrB1IQrHVq4iLxBnbKRglk5aCe
 HejXb7F/xsoJ2GFrtog8VdUllhg6wrGl49PRqFicMY11lmD4YbzErOPHikr3ieiRxvIN85Aidb
 Ek/yuYT/8rZ/w5jGfF9j3AzAXLLxyAAAA
X-Change-ID: 20261210-b4-montana-dts-7fdd89bda620
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796871186; l=1172;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=MxcrLFXf0+yi+gscj8LwLIMzP3sZMed0iDDwT94JuLg=;
 b=oa252o5rA7U9Inb8TzBWHKXoLcrsJy1u0C0PPIDampte8244uJ6JecO97KxDSCvo4lCcpGuEP
 6/EoaPrmPxIDMh2kEIOJ2IBcdet5EtV3TVWYIOJ42O663EkwYPoeKec
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me

This series adds baseline Device Tree support for the Motorola
Moto G5S (montana), based on the Qualcomm MSM8937 SoC.

The first patch documents the motorola,montana compatible in
qcom.yaml. The second patch adds a minimal board devicetree
enabling the PM8937 regulators, eMMC and microSD storage, the
USB peripheral controller, WCNSS WLAN, NFC, the Synaptics
touchscreen, the Lite-On light/proximity sensor and the volume
keys.

Panel, audio and modem support depend on drivers that are not
mainline yet and are intentionally omitted for now.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
Devon Openheim (2):
      dt-bindings: arm: qcom: Document Motorola Moto G5S (montana)
      arm64: dts: qcom: Add Motorola Moto G5S (montana)

 Documentation/devicetree/bindings/arm/qcom.yaml    |   1 +
 arch/arm64/boot/dts/qcom/Makefile                  |   1 +
 .../boot/dts/qcom/msm8937-motorola-montana.dts     | 409 +++++++++++++++++++++
 3 files changed, 411 insertions(+)
---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261210-b4-montana-dts-7fdd89bda620

Best regards,
--  
Devon Openheim <devopenm@proton.me>


