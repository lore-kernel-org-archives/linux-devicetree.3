Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797524006;
	b=qD8m0S5yBala0W6TOU7+W8c6WOa81gnfRpkwKN+69IgCXchVtiKyomtsn/qsIA5huDX7
	 I9ylDqEOo1y12wQflEW11Bl1PdatB0uvABPboR1kObWZvmSIgQi2mfLCwpQuSjAmlwgTU
	 TUOSt3fElmSf0p4dJeN6XjhJlUNd4atonR8wG8tiviuXKGer+66XeE0wwJoxN4YL0js3e
	 NGVd4KwVYJoYVqiul6SetrnWcpZp+x8fxRWfMmn9j4JvsrZ9gUrj76tkWZinKJeXCcPgp
	 Vz4fAe9m8hgcNnLKaIkBFbQOpHjfDlW7cb36GuFK6fLgU90VjKpi6vFEZeBWVugVKLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524006;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=j99+VHIfX1XfptCM0bAVqZQpsplJ3zdD5mmzkMnsogk=;
	b=L/auD7xOURNkRUmk75TUhvoPqP3+Iy3TjB1ftnBHBdQNRF4TGNhwtyCTNbH7a+xTu/BQ
	 nvRb4ADmYiGTfRoICQeVfWvATHLLLwad8RJ5hZ72hxqzevwx12yToOV0uPilDLniM3C6P
	 9qiyHr0u9E2ZKAEjQV3Z7caCo5hcssuuPgag4oVfix7KnWb/F6PgbxvGyn+UA01dShq50
	 bP2le+rEtQebovkkTvAFIqfvrwqTivi4rN5zZcJj8V5Hli1Ae4oAxDfpbf2Zpfr2/5/Am
	 gmzIXlZbh3ICjVR4FfupCulR92fYpSP3KH1MtpokE/sBl/xnILMTKOHyN0krqrmvSmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2WvjHCR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E00606A31D;
	Thu, 17 Dec 2026 16:13:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2WvjHCR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797524006;
	b=WhQWX2T/XkbBrf97Kc/Fkqxzoh3+uujoItrKF2k6UjhPl/sdhGVO8akzk056BF7yAY+T
	 uVlrVdV8SUKK8CbeOS9sen94aBKwq6e518VcDyktbriHKSZboTAsEoSE5/sOGpPwFSVgN
	 vFNQyCaDn66kOLNePYylOSqSGlkQ01Hrf3exuj0Tku3vWnKvq6UHt4jmoZLvidfkKI35f
	 PFX6pHeHT2f6YTn1+6+8U+jq1x0TodN6iE5MZsNx0zjmqGcWwUtaPm/3DJiisnTDqRR0k
	 rLvZSS87+q2tCtXMVuOjzyNSQM9V3BtrXgoAycMhA5dk77CSQa0UppSsgrD8qzFm8MQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797524006;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=j99+VHIfX1XfptCM0bAVqZQpsplJ3zdD5mmzkMnsogk=;
	b=GaOtCQWE6PVLR+XY2ld+9HjBuo/8FeKCg8sjsu89RxgTOFuUKa4a6+HWn93n1/EzzvPU
	 9pCPF/OqalIyRHAWcQTFyBOb5YVYy6moF3XzSF0I06bcIrtGbQVK3LJXLhYHPuonH+vEL
	 D1oCMndMbYITb+4UVJJ+cnoaLpeaLQS7cOxASeDOTGDDHjoz4GScPHxVtg3CG/UOkMtoT
	 hybXtYH1zWM1idE/Sp1oS1/UZSdfX6BOr230aFR6PMAxNCgrT6ut4cSKOZ+7Qw+Y1w2gS
	 dtrlh2fReQ9GGJL4Yk/pnf38dp8bnaZen6Z92qOoW5jbQ0nZzV8NGgbW8mXGxqKtBZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A72981F000D9;
	Thu, 17 Dec 2026 16:13:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524006;
	bh=j99+VHIfX1XfptCM0bAVqZQpsplJ3zdD5mmzkMnsogk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=N2WvjHCRstTVEEvsaExC/0EQpM7EzEsIbhpALOKsuoMV2cvC7A3psFPhzJUQh8q0l
	 nD1p1JmHUQVJXcLT2j/YHal+hO0wqBlyCazakf0R3ca99Ue5ExPy0oO2K8UQ2UbTP8
	 J6cNlx6nziD0sDQvsJXet56UsUQMpd7I3sRTTZfGlQBWdwspC71qfh2HcrDwTUfCAI
	 vuC3rbruOM7k5Y/K5pWEOwIuzWjl5D/LaUXozA6ozOzSzpXcMfrfK+8V0GuQpZ7VVp
	 Q0phOD1StlcDsd7OEAhFbLsKU0ohTPvBF2nNObOrO3GoKYGMg2sNd6G01r+wsD4vlS
	 iOLX71wE1etCg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0202654DB5;
	Thu, 17 Dec 2026 16:13:25 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay <devnull+azkali.limited.gmail.com@kernel.org>
Subject: [PATCH 0/2] arm64: dts: qcom: qcs8550-ayaneo-pocket-ds: build and
 PCIe fixes
Date: Thu, 17 Dec 2026 23:13:22 +0700
Message-Id: <20261217-pocketds-fixes-v1-0-3768eb15af77@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMUQqDMBCE4avIPhtIUiy2VxEfbHaqa0ElqyKId
 zfVx4/hn50UUaD0znaKWEVlHBJcnlHomqGFEU4mb/3TWfcw0xh+mFnNVzaoeTE7bgBflJZSNEV
 cQ2qq+rYunx5h/r/QcZw9TxvbcgAAAA==
X-Change-ID: 20261013-pocketds-fixes-9dd1daee2580
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Teguh Sobirin <teguh@sobir.in>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797524004; l=732;
 i=azkali.limited@gmail.com; s=20260510; h=from:subject:message-id;
 bh=7I1iP64XAgbkPgN+ZTcljwRXiWK3J4tAJPiQXkQdXNI=;
 b=bC7Q1T/dUW1qpLB/cwuS5277lI4KZabxlVm/DdSe/H9j5Tqg32ruzNXK+QtGUDUMsggyoDyKa
 t4gToBtbMDJCah+ItA3ph6r6JB3/VjVuWQfaNsQEXv4ILxN5iH3xDct
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=I0Z0IdCdQJqNGX+FQUnXhrHg950u3cM6Xzz3YT6JOyQ=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20260510 with
 auth_id=774
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Reply-To: azkali.limited@gmail.com

Two fixes for the Ayaneo Pocket DS: the DTB is not built, and
PERST#/WAKE# are still on the RC nodes. Tested on the device.

Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
Alexandre Hamamdjian (2):
      arm64: dts: qcom: build the Ayaneo Pocket DS DTB
      arm64: dts: qcom: qcs8550-ayaneo-pocket-ds: move PCIe GPIOs to root ports

 arch/arm64/boot/dts/qcom/Makefile                     |  1 +
 arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts | 12 ++++++------
 2 files changed, 7 insertions(+), 6 deletions(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261013-pocketds-fixes-9dd1daee2580

Best regards,
--  
Alexandre Hamamdjian <azkali.limited@gmail.com>


