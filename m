Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893131;
	b=JnCF3WTfpRHCclMiVlL+fV1Iv33Vw146Gco0QRN8R3xDeuSg8OmpkMvNI63qvP518UOF
	 gqXO6l+U1z5wKDx65b0LGNb36Z2eF2V3QQxlQ3kzUhFj4MQc37HvON2wIkPm2nmgjrYrc
	 hd3xAZ6SJ7SnWJtkjTcnT3edSrzMG+lHSq4Da6LVzsMdafCpKcRGYoxzeVOb8KnlTCe43
	 Okl2qg2fi6LoM7t3zy07lVFwUa6uRRlL9+qvkxXR0Ux+9U0VjLjCW4fcI/+PRecMozV7x
	 UJC10k6Z4TsCYC8Q54d+C0V16tJWQP2VShTWdWZbHYyQdBFDto2B30Ev7bKZ5Z+ZbxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=0miY1m2itfuFhjS2eXwkTFCGRVRsj31l+oP+FOus/Co=;
	b=krTbWGVMst8VT4RaXAgGmjjsyv8BJEPSMdbEgFDsDoC+hxEUdMuza7NMHcPwFgjQEi7T
	 JrQ5tjpNFJxwWw9Clywa058qEfK57mm3ffmM6GsSQAJwHS/B+89E/0b29FYJ54LvHPFVr
	 bqXhDK7vQiQ0ABti9x4lH8Z1w/1Bvw2uF9OzvHxYasIfqG7+AmyqPQv3UMNqQXQHmL+U6
	 +KdxfUopkfOEalz26TtXJoECPrEo0T+wPw9hPkAfacwM6pD7QZxUE+qglgroq5bc3ZIsq
	 ZjuPyq0nLrXCd7lcVnnWbWJ6xhHhVoowRzaoEpMa8RLfFqwiOOivx1C31/PfGEzudrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=J8iZEBvs;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C09606A323
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4C09606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=J8iZEBvs
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-492690dd5daso300175f8f.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 00:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796893129; x=1797497929; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0miY1m2itfuFhjS2eXwkTFCGRVRsj31l+oP+FOus/Co=;
        b=J8iZEBvsiYAxLSTd7AioJhNG35RSZK+aG5lSAhbLKP4+5uBCiOd6DK2FpnMvNckCmh
         F/kWDMMK4STzHgccZs8yPudG+igdoiN0A1N9zrMxYfV/hhsKOh9K9mQguBbKa9OjDkjA
         +5R4O16Jzl2ZLzFCqpgG8DeijdJKVNnNv0PSsohtqrwwsa9eVISPksmH5c6r8Gid6iCR
         R90MPFJPWHg4Y3v3GnNpWCw7zP55hXexzGEJKgr4UJronCVPflobgzI+2U5Ovc3vPWmv
         kR0T/MZFmLHYUsPlCkWVIXY4XoDlK4i2LInjYjQJ23pAeu/T5XGBZ8iN03ocRZkPZN3w
         SuVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796893129; x=1797497929;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0miY1m2itfuFhjS2eXwkTFCGRVRsj31l+oP+FOus/Co=;
        b=FmSBOETWAS41/vI4R5ABB3ZUrm4ga+iVexH76e8IKuqWhrod9msXS52HMAkWfurS+r
         KD2aqCd+rNuA1ZddtwYrGcOm3fVCaMBRyjT9Ac5jL13ntQyj/p0KL29BnTvJxERIuxVJ
         kCRyGGK2TT/6kWbikyxdCCt0ii4UDpPPqLJQRGb3gq2ivysvc/pEyqMWHsRa4xFYkfTM
         mlpQ74EVPDhm5Y3pG9K/wl4cg5ypSv5oHumpqImj5xgwF7cFYOtvRRktVPhlr1DTfI1Y
         xQhDWnQTqUpxE2MCgDNW/Nem2uv1W5WjuF/umeFg+X+91EbxkAyP9tfbUQ8YUys0G+MY
         qcSw==
X-Forwarded-Encrypted: i=1; AL+hErHXZs1gYj/pU2oireqAhIt0bw2wJmn7IYmbeg+mWftulGPsB4xQ/FEsahyIKeW4WJuaD8XiiPqdxGUY@vger.kernel.org
X-Gm-Message-State: AB4q+uGr3kDffpsW04MtFnRHnO+36fdFlrsGt7UrY8s5ovciQ8cYv6Zh
	uCshCVZmZW6Im75EinTZ3m5+HpUHibOiXaMs7dIXD7YxJDbTLt2mUs8nHpJM9SNvNOo=
X-Gm-Gg: AZFdTZciQSsemB6rUynyighnyGR+8WqQHnZ/l2TRf/KiATztOvW+avFtqVJS/3wdOH6
	VZdpZp40+l0bV6VtMDNpry+1gW0HMBFQl0RIAs4ZCst/SepvXdlGrEZ4uEJSvUZPzlD6Z/ZRe6z
	NuHW/4E4SAE7zTxjmlm4P3z6AaSWCNc7rrHbULRRLdRv5N8qSj2IvVW5PDiEXWyD1szpDNPSCs7
	01TSmMYYwMsprN1XtcEcoRuxesmPgYV3RONwX+YULSbQwn7qIs2MJ0NfC69k+IEN98foKEYCuAJ
	yCdUu7gMjl4gKABZXrZr6uBDRJBYnsL2uocVgVNcT0pm13JXRpPZICxTp1ZQw9rw/HiAgVSKw1W
	OlhcyBxDFisrECENvtsuP/MbsRb5OpQb8CAClR/SCaRVvEW0ZmAcRD//3Pum44yhVEpa3QV5PUv
	rfM+X/uxqMDEitpmp8cJuDmI1t5Oc18dHE+y5jxutOy6AwW3/kbgt2ddOoGi40F4lVjUmE8PqqA
	beS6bNYMJNcB2jUR02YT8oIYSfJbtI1FBzc05V+pwd5dLCcB9WY07BI5kijwHASAFc58MSVwh/1
	CHK9yTH0zpxcGhZuUvPftW4cp97p6xpkgyZxgyRM/yDz6w+A5FQ=
X-Received: by 2002:a05:6000:455a:b0:4ac:5eed:1d62 with SMTP id ffacd0b85a97d-4e047feccc8mr6689448f8f.10.1796893129227;
        Thu, 10 Dec 2026 00:58:49 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e22346a2e3sm2557537f8f.13.2026.12.10.00.58.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:58:48 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH v4 0/2] clk: qcom: add SM8650 LPASS core & audio clock
 controllers
Date: Thu, 10 Dec 2026 09:58:44 +0100
Message-Id: <20261210-topic-sm8650-el2-clks-v4-0-6f67aecea077@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAMRpGmsC/33OQW7CMBAF0Ksgr3E1Hhtjuuo9EAtnmIAhxMgOF
 hXK3evQBVQVLL/05/25icwpcBafs5tIXEIOsa/BzGeC9r7fsQzbmgUCWqWUlkM8B5L55OwCJHc
 oqTtmSZZ8a1AvyS9FvT0nbsP17q43vzlfmgPTMGFTYx/yENP3fbioqfdmoygJcqGcbq33zaqlr
 y70PsWPmHZi8gs+CWhefFmwMg6cNQYYCVb/GP1gENwrRlcGTIOg2Xveuj/MOI4/CC7Y6lYBAAA
 =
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3949;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=eetnqgWvPZ1X3XIe3wuPOvq6qzLvPs3/WduxR8r/25A=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGmnHKY1I8yGvZOHbkAyvPzMqrXs+SE6LN8eamEO0
 JFngsvqJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxppxwAKCRB33NvayMhJ0Z4GD/
 9V06PZzmZLOVd0DLUq4p1w1fxOMGxMsuwQEWSCYtg1U+KZGNEmOmxFy6hJm9oGoCMiWXBFvBVyxWSe
 0e5Z4OmKBZwS7ouvaT1KZHW0Ahx3vJexxVhNBk8Vp64EoWwtbAonOKKKXWw6pIuSuPpdqrqYZC5wsj
 dvpRAMTyxaj8f02BEBbeFBJtqNgwHmcqEZNc9t+CJxClC5Tz1WyRuNVmjsZZFYMsL5NjQZc9ABT0o2
 U9O9fy4Bm6Q5i3eaWhnsWq/msSbtLCPH4HB+cN67YnBfxKza9OJl99VShszU4ZrQOTXy/CcWBZLYwo
 fG8oHYCqwzFXxP/wuzsy5ujxo64TO6SjBaM4pyGO06Hc3ojcU+5n/cDF7IDWCHXi/62qFtEmTYbNC3
 ZAF81V1BPA+fz7Ch5aWbyliqP4G40R0YpNkNcBXByzt+9qJ/bJRGvW+MkfmDISI0mILv1oUJkPa9Bu
 XnWAFaAttdJWgi8C9JVb7rH45g9+ZrjG6Dv/cyunJsJtBovtHWx4MqQPk0Ta24CSTALWcqbN69FSQw
 1xcL82qwa1uboUMCU+2dhN2kBaBAtpt2YV4ul8PUiFvXuxj4ks4BuC784KUgyZTmUM9/k7sXnF0twI
 CNSDh/HDJIE4EwHOCIGV13j3MCcgCMO6E9ta/QQHmuMn74oKbJ9FUZJq71gg==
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
Changes in v4:
- Bindings:
 - drop the clocks descriptions and add minItems/maxItems in the if blocks
 - add the audio CC "tx_mclk" input
 - add power-domains on the AON CC
 - disallow #power-domain-cells for the core & audio CC
 - renumber clock ids from 0 without holes
- Parent the TX MCLK branches to the AON TX CDIV through the "tx_mclk" DT clock input
- Parent the codec mem branches to the "iface" DT clock input instead of referencing the AON CC hw
- Fix the DIG PLL odd post-divider encoding (div - 1)
- set up pm_clk before runtime PM, propagate iface clock errors
- Add a TOFIX comment about the prepare_lock vs pm_clk deadlock
- Now AON CC has a power domain, so enabling the GDSC power the power domain, iface clock is not needed for the GDSC to power up
- Link to v3: https://patch.msgid.link/20261208-topic-sm8650-el2-clks-v3-0-04b203eaaed8@linaro.org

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

 .../bindings/clock/qcom,sm8650-lpasscorecc.yaml    | 175 +++++
 drivers/clk/qcom/Kconfig                           |  12 +
 drivers/clk/qcom/Makefile                          |   1 +
 drivers/clk/qcom/lpassaudiocc-sm8650.c             | 769 +++++++++++++++++++++
 drivers/clk/qcom/lpasscorecc-sm8650.c              | 506 ++++++++++++++
 .../dt-bindings/clock/qcom,lpassaudiocc-sm8650.h   |  47 ++
 .../dt-bindings/clock/qcom,lpasscorecc-sm8650.h    |  30 +
 7 files changed, 1540 insertions(+)
---
base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
change-id: 20261113-topic-sm8650-el2-clks-c6caf4237ca7

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

