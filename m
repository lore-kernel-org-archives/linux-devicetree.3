Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729108;
	b=juCazDlOgVurtLUZ+FOOxxs/34iXL78FCFgMrm6CI4Y2EIl214uzAuB9pUcvE+cSiSDw
	 RLjigatipQW/2DRb7fPlCanmUC7SwutzWPcNRid3x8Y0Bn39dDEF/dZsQGCFzT68GVZFm
	 KoMqBWEekeqeNUtIKxqXnKGCSqHPcSilwSq42bfjqPOHFTjwA29qAYOd54tMkX0qkvgC7
	 Wkpl4jfIFXxsgJcrQ221IfQ3nGwKNwTn7YccWib96a+54DPYTb1Shz8yIB27qfzrMrvuk
	 fmozRarFmz6Vy+ZvSstpkhaJWMi7THWJXJOboN4fSO0gdXMBNMywGUsBIDIDsNhACgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=9wuRGp0p9Sj/+HRF4FBUEE+jXmErMDeFD90DxQCfWNI=;
	b=qK7W6s9Lt6qbAZbr4v8wdsc2ZFIhrcThHuOPMBlY7Dl6+Z4PtDaSEdjp5iq2K9a1n0hP
	 7WLo4vjA5DMXuCNHzc419ci48vfw4qHTIyqEYxjbd+d+EVB+waeem8MAg4VjW0/ibtfgJ
	 3LwLZp4wfOryTZa4TBUlG1DogI10EMA3003SCa5Ump6G4AMyD24MzjUIcTbAJrznRkzpl
	 9BipSzT+gploQyDpSvUCVjv3VvZ4j/eR7HlzRPedwIQFoBEjPuTi3ECYA6HwQ9midSl5N
	 UqLoh+bpekspwmvK18SKa5jIZECuDf77N4aG1p0NYlU7zPYC7Es6srZ5aXZGr6wZ4ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SGxZpCOE;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48FF4606A330
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 11:25:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48FF4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SGxZpCOE
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso42715475e9.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 03:25:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796729107; x=1797333907; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9wuRGp0p9Sj/+HRF4FBUEE+jXmErMDeFD90DxQCfWNI=;
        b=SGxZpCOE0TDCIyti9Zd5efbELa2zu1iqj8CEWUD3k5Zubw4pWDhfnuBbnoAk898OGR
         PFGImwVn8CS1AMhGJ8a85s2EiFZf+qir8ybMulFZMZuivlZDg07XqN6ODv5B3iFrSPDv
         yA1e7lUQLhmcUa2CMOz+3Uqm93uA6XLAkyXopad9ZOfi/zn2i6xL1dC7s2eOSTPFaUQm
         l7ZLokRddvQgoJQkzmqExWg8173DrjJ3oqBawse6+lWu4YMD0HKztrcE8CyLbSA5hqfn
         KjBSQjH8uzlPFGCBVi6f+MnfdgBnsCulf0yMH1mER2t84pWUSWUFXVluREwTg3ybLPlp
         MO6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729107; x=1797333907;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9wuRGp0p9Sj/+HRF4FBUEE+jXmErMDeFD90DxQCfWNI=;
        b=Y6PsLzN54Es6wNtv9OZHkv3tgy95mwmkV2ozBUp/ctLuEifniLuyrtKN5r/MM6tiw6
         XNuZSThHZEyl/DKcM5UpZfGHD1T2NrDRmlSXloSLxnq2BvQ+5xnfJOMd0V+zKvGtKEmO
         s8V/MJa94/gRKdSR6NzLQn02TnqZmbSn3jhmYnh7d7AEZ4GrzdMXPO/L9I0NrxXiQEqe
         tHY5OpAVQYtJwuTf5zIGwTX+XkCXH2s/nmNfGo1rl5EKhIdX/kor2nQ0iuYKu7Yfu3yg
         iEzsJmJbnkfxndiIwNCUo3CYSe3yDyctVW4UnNiUOeFevqNMO/L8M4WESjme5k4nmvan
         YE/Q==
X-Forwarded-Encrypted: i=1; AL+hErHrdK5chIz2sdvvCJlMYn+pqXnUmU3zx1nzvsQye/uhnqrzh3a/8DS3P+q6oIwIYd4Rrvf16wO8n04H@vger.kernel.org
X-Gm-Message-State: APuU4Z8a4MTXvQxW2SKSUdHcCJ0Fs0I9oOMmMbl8wsvnnTdowRoDkdf1
	TWfqhHGaBiK6CELDIZR+PWlwj5Zu5yBSMtIIrolRXnCG2gqkO8Nr/UJD9qk0RMn5azQ=
X-Gm-Gg: AZFdTZerQlfv7EMPdXaYsZisnUymZKpTB/ToUOt8VnUSt90jcosRwVJXc0I9ml5NDgR
	ULYa8RoDRvJ/A4gDycq4snPPvTeLDezuhNGzZaXqEBi0I8xTYe7GOLBUtldoEi7gCMX5MkcmL1Q
	9QhpKoZpBZJF+mcfs7PEsTVKP5pn1n5QWorrEOCO6lwrrRrr8S0iaykx3JhfiyUJVHpDi6n+u6h
	XuMe57jQeJc45rMzJn872UzriAZw+G76fXztTiEoLL0/63gxdx34qd/NtUeebwNFh2ZNu6yNbkM
	nft8dpU3QRbSYlFhEDbwIKQTOnCY0uekyVVvYtzBqLbCFjOHQx1jzttl6azo8piFlJ45U6XX4JO
	XCBkZQ6j93yvxUCRLnOHa9MAjdLSinJoM6uTPzs0LM94dim3Opfbf37br906pj6MctT+aW+hdDB
	NLTset6+VRjsTWz0RfNFWbmXbyfUoL8hKaMQ10fmwA4yv795jSgcByE2lWEBYHbL+h0R6XmHJ9U
	3e6tpltFcgUAcW1g1qr9w2ej9wWD9q9D6fyThZs3jqEgFj3MZV4wcMwM5zb/Y+gH88B4PBIPBAS
	5CKIrILJFN1Ovyi105+O0Lxc0PY6JO6/chr5Jtw3+8cIMoK/sk1M+DJXCERvInaNA5AFHa/d
X-Received: by 2002:a05:600d:6507:10b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bbeb8d49a8mr179568915e9.19.1796729106508;
        Tue, 08 Dec 2026 03:25:06 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bf67acsm72085615e9.13.2026.12.08.03.25.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:25:06 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH v3 0/2] clk: qcom: add SM8650 LPASS core & audio clock
 controllers
Date: Tue, 08 Dec 2026 12:25:02 +0100
Message-Id: <20261208-topic-sm8650-el2-clks-v3-0-04b203eaaed8@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAA7pF2sC/33OTQ7CIBAF4Ks0rMXwV1pdeQ/jgo7QorU0UImm6
 d2FutGFLl/y5nszo6C91QHtixl5HW2wbkiBbwoEnRpaje05ZcQIk5RSjic3WsDhVsuSYN0zDP0
 1YJCgjGC8AlWhdDt6bexjdY+ndw735qJhylhudDZMzj/X4Uhz789GpJjgktbcSKWanYFDbwfl3
 db5FmU/sg+BiR9fRpaYmtRSCKIZkN0XsyzLCwTS1LQPAQAA
X-Change-ID: 20261113-topic-sm8650-el2-clks-c6caf4237ca7
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3066;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=JjZv8ep6uMYZuQtZruC3pAFNy8EZQmTZWhLqnqAGYJg=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrF+kQFJw6xdHMZI1Y3/MiYYmAEoonboq4tuPRCzZd
 LkvW0sSJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxfpEAAKCRB33NvayMhJ0QI8EA
 CKQ1kWH6dgyaxotRlevSMtlTwgkABIAQx7edvgJsC2UxwY9nXqyBKk6CPhPihMX4HRpSEi1U/sifnY
 zSbyu+gL503tlgCdeTi1dsL2hY3dta/CSrWUHrAwKqXlJ8O3l+LJ7tDsJHEiwml69FcTqRSxBkuIwR
 cui13vxEgkd5DtFRr3g7gnAks1fWZXEAnx6QEkEY1aiEgES1vHVQVDD0wk2lWDFLpFcy+d2zZR9yMz
 tdp1I5JsNQdSrXSqpa9ZdqMmztMOeeL+oOmnQeteqQrbVXDZUkIQXJuSsz0c1ItvRKsfLl1V4Bm9hE
 bTbcspgdC7XP1eJRC0kvr89qXBqawnLOEp8C7Yq4T+g7r3OYizITh0rNtiqyI7bmDwXcygWz9eAqfz
 BWiFF6qBCy+wqmjZDlD2NXiz1ArkdPbCqL7C0jFV5mEEqjb57yEnUoLjjcF0m/w7RUSHkqtceFQzIH
 2eFr2r43vK26QkocVGbptaItS4b8z4Z/NhnqTYr8jjryLqAsBbBbxtp9dlOIZ11wAym2RjIE5wMf4S
 iJLFu2J2zTen9GAcJt1apBCfdMm5b2QMmMla8Ns7M2+gvT78k47x9jDi17E9cqqDHLdb0FjcBBG2Nd
 a+b9PIEEQ8C9uo15lDZNcllfN9/pZog+s+Q63OGA2z+361soscqJ4QvNbSuw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

This patchset is part of a serie adding the necessary plumbing to
drive the SM8650 audio interfaces directly from Linux.
This is required for boards like the Valve Deckard that boot Linux at EL2
without the ADSP audio firmware, meaning the audio interfaces must be driven
directly by the application processor through lpass-cpu.

This patchset is forked from the monoliothic v1 at [1].

Without the ADSP firmware, the LPASS clocks (MI2S bit clocks,
codec macro MCLKs, LPM memory clocks) must be controlled by Linux.

[1] https://patch.msgid.link/20261113-topic-sm8650-el2-v1-0-5183f6aab9fc@linaro.org

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
Changes in v3:
- Moved the clk-names and top and only added minItems/maxItems in the if blocks
- Fixed clk driver commit message
- Fixed lpass_aon_cc_main_rcg_clk_src table
- Fixed lpass_audio_cc_tx_mclk_wsa_clk/lpass_audio_cc_tx_mclk_rx_clk/lpass_audio_cc_tx_mclk_wsa2_clk parent
- Link to v2: https://patch.msgid.link/20261124-topic-sm8650-el2-clks-v2-0-8086440e2c09@linaro.org

Changes in v2:
- Fix qcom,sm8650-lpasscorecc.yaml example
- Correct lpass_aon_cc_ext_if1_clk_src parent map
- Add freq_tbl to lpass_aon_cc_main_rcg_clk_src
- Drop comments
- Drop useless lpass_aon_cc_tx_mclk_clk forward declaration
- Add common probe for  lpass_audio & lpass_aon
- Use correct PM macro
- Use pm_ptr()
- Unregister aon_cc if audio_cc fails to register
- Fix corecc pll user_ctl_val and ops
- Fix parent data index
- Drop pm for lpasscorecc-sm8650
- Unregister lpass_hm if lpass_core fails to register
- Link to v1: https://patch.msgid.link/20261113-topic-sm8650-el2-v1-0-5183f6aab9fc@linaro.org

To: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Stephen Boyd <sboyd@kernel.org>
To: Brian Masney <bmasney+clk@redhat.com>
To: Jerome Brunet <jbrunet+clk@baylibre.com>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-clk@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Neil Armstrong (2):
      dt-bindings: clock: qcom: add SM8650 LPASS core & audio clock controllers
      clk: qcom: add SM8650 LPASS core & audio clock controllers

 .../bindings/clock/qcom,sm8650-lpasscorecc.yaml    | 174 +++++
 drivers/clk/qcom/Kconfig                           |  12 +
 drivers/clk/qcom/Makefile                          |   1 +
 drivers/clk/qcom/lpassaudiocc-sm8650.c             | 766 +++++++++++++++++++++
 drivers/clk/qcom/lpasscorecc-sm8650.c              | 506 ++++++++++++++
 .../dt-bindings/clock/qcom,lpassaudiocc-sm8650.h   |  47 ++
 .../dt-bindings/clock/qcom,lpasscorecc-sm8650.h    |  30 +
 7 files changed, 1536 insertions(+)
---
base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
change-id: 20261113-topic-sm8650-el2-clks-c6caf4237ca7

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

