Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588181;
	b=ILCvYFxiUNoWLCLAS9aOlHUwHxhSnVSfVvbm+Id1uPpf//R/kbqX9BIZ6sMQoxFIXtr5
	 HxJPVOursiXDhsiRE9kpjUR972jaxAwC2pAFx7DP8rkoGyjn3MF1XGA+3hQ2nlB8azplB
	 UxUwQPnTrZ6IUOPNi1nd48GEXALQMxj53GT02Iy256cbBmzMz9/RDHRCGpEwvNwYtLKpW
	 WV3zcTPvaVqSbRkkWY9x9DGXuWTeruQLe5K4h7Awj5j5aJ8i1tGvcdgY0bf+FIvfVe+9Y
	 OFt6pzQnt+emOfQkxlU36vAsUphfOOQJR5JWYWFsSeeNOFODGmLVEh31bYavmT5Sjzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=O+hQhC1x949pDEwzIbxXF5RFvmCNHhCAGOrcFg3KJiQ=;
	b=UCOUNtLvE57w8EaPoseUNCPqfg+/7u4PlfCGUqO8zH8A1RRIHl+vwVGSqx65stiPt2mI
	 qI9xgfRmMmD/KMzLNX5o6Yp/XmdMtA/K31iVjLpAZl4A0fPi5ouVkDCFZ37Zbgw9/ZBeT
	 d6+WGj8LKdyIBAxegSSqOUm3pUG2QShyx9DsZO3AHtjz3yRM19LqbOHBAVQ8Mx1fY6css
	 QTcV4eLRGKHM62Te57W63Z4RH00NYrEsNJDISmOcmixirNMBUvoaLTl4lp34S/hC5hnzs
	 dvW0uieGnmUr+0+rhZNkHrESM90vtfbMOzZELPgQXP+X2cmKIgpyRQgUtv86bn8jYxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="uo0QS/8s";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75167606A333
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:03:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75167606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uo0QS/8s
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1320557f8f.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:03:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797588180; x=1798192980; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=O+hQhC1x949pDEwzIbxXF5RFvmCNHhCAGOrcFg3KJiQ=;
        b=uo0QS/8s3ymrL1saLC44lnqO4G8O29h6NT3wDVCFTIsBBbeXTtJSq+nyX2ly9gVIGi
         3MXfu0/rftikxXMNGApQi9fwNypwyihMIugCDLMfKZrtC59nHliKnFDkQM4D9vbElLZ5
         Sb8MRcCqCACs8wxFxY2n9VHbXSB585/0OkIfsUaxHY3AKVJhLPVnMB0UJj4Fb4WFTsL+
         wbK3K7MXsqlWTo0B6LIUNG9axUhwCvv+LT/wItBizQDzSK6/0E8SBY+4kr+u7Irx//DM
         /KLqTdANS/PmZKf+KbLHjh6wUhwrqk59qDR9Ii1No6FT7BhCpY+1e2dbQGNNPyVeik4b
         +nAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588180; x=1798192980;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=O+hQhC1x949pDEwzIbxXF5RFvmCNHhCAGOrcFg3KJiQ=;
        b=wy3GiPY165i1oJixPkkHTbdgcfTYrRkwiS5oYGMe/N8CIcfhUP0L+B5rqlVdT3Nbtx
         RpfshOg3VOkAW5BufyOoCS0JTqMY2PkoVWRL6Ymwv6FQ/oz+zlEBdAS/OxSxUieHlT7w
         5YWPiB6GOzJcn22uFXE0POya2rpJpmedMlWxixoNLyHJWVicgwz94nLgS7glEuD3MzAs
         50Ogi7dnLCMGYJaLM2Tp024ZccChVZgmD+T9J1/gIgMLWUIuqXoz6EORhoN7j1nyKooO
         gjGcqIg4BK2+fHwnDOEZeTUl5jGVNJKfSKUNeOAiwWZR/4+e6Ss8+Sfl5MYd9mlCFszY
         ajhw==
X-Forwarded-Encrypted: i=1; AL+hErFPMPCs5R+ufdqhh++aHEUC522uZ4MhAvumntPUkyKLS20a60QaBAXqBBXabU6JfjHK5gFk2o6ndWWE@vger.kernel.org
X-Gm-Message-State: AB4q+uElDElH582FwdjJI71zlQfy/GdfrEwbmD8Bc+i1n45LSdVZlD+0
	bDAdxSmVEH7lIn3y9pBeOUuHnvEjisfi76rzWWTkHynFDkLAbUMXTapymFLv8u1Q6/c=
X-Gm-Gg: AZFdTZfDBvQ2M0M3rYjdZuappYWEl10enXRCuvUcWhmZmAENjUPXJ0Cy3cs+n5kGxM3
	VrXKnvHmDBv76ZJb2nkEDP+dnwavcapfBwsjLwcjQd/zDUfdk9e5wcj+zv32EbpzbzVCxUHsRQ8
	a7zkV8pBPSa4rIg2bbqD9F8fguUypKhm7RdiFlTwm4Rz26gVbhOz+CaAraZNz3XZn2Vom8uLUn8
	BC/KX3POGUq5QqJGzMDkSWLVZwq1WqHGYMt4VmsY1p1f5jbp6euD84qnukKod3BBFnKRTyhNBFo
	KA8z2DMNQGmAVxa/nbLA1Nvfy8JN1kixCh7qRJHizGEcMVP5ZFdREPM6N+1v0p/GrN7yu9qCL7D
	/da6lBm0cYKbW0alOmDhzCucZU6WC8dMbH9NX/a5Az1IilmmrqiuC/fheDuHQrjI/BWzQ05B8Wd
	I7KhyOR/L94jxQAnIVBi9zNskcNyfN1ZmfOc+nP1YYEmc5iwfdCxU2NFB2zg41FlElKvLGkrbS0
	X4S3sneoZz338KRns+Vhk3z1pGIv9Rju7DLy4sWeYyFXmcxJVAbsCPg/zsdUGksCZyPzBcuKgRk
	YyL0FKUlz2gIhtrnV5bBuZh8KAbX4wtncmI2x69mNY9UWLtkB6f7oO4Cj1rHBTy06t+AOJju
X-Received: by 2002:a05:600c:630f:b0:4bd:993d:39e7 with SMTP id 5b1f17b1804b1-4bd9e0aea58mr88963305e9.9.1797588175088;
        Fri, 18 Dec 2026 02:02:55 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm322785765e9.10.2026.12.18.02.02.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:02:54 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH v7 0/2] clk: qcom: add SM8650 LPASS core & audio clock
 controllers
Date: Fri, 18 Dec 2026 11:02:50 +0100
Message-Id: <20261218-topic-sm8650-el2-clks-v7-0-c1dd880dabb6@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAMoEJWsC/33PwU7EIBAG4FfZcBYzDBRYT76H8UDpsIt22w3UR
 rPpu0vXgzUNHv9k5vtnbixTipTZ0+HGEs0xx3EowTwcmD+74UQ8diUzBNRCCMmn8Ro9zxerG+D
 UI/f9e+ZeexcUSuOdYWX3mijEz7v78vqT80f7Rn5asXXiHPM0pq978SzWuX86ZsGBN8LKoJ1rj
 8E/93FwaXwc04mt/owbAVXlyhkLY8FqpYDQw3HHyF8GwdYYWRhQLYIk56izO0ZtGAE1RhVGB20
 ceXJgzI5ptkz1qWa9BgOGjoxQ7Z7RW8bUGF0YAWCkkT6AFH+YZVm+AZA/uvgrAgAA
X-Change-ID: 20261113-topic-sm8650-el2-clks-c6caf4237ca7
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4750;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=pR9Q9KWCTnS8xa76vW0Dra67ETjUkPRqFL1W4OWzmeg=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrJQTMNT9JxITRhyvCOBT13DDotKTZTFb0GHPZsk/e
 KRkKoA+JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayUEzAAKCRB33NvayMhJ0XhUD/
 9f8AfAi/a6GVs2Zb6GkipGNZq0luEwGbs7yg0OV1m8gAZmLeGdlS5xk7YV6F7SXU8zJCveSyPT0SJo
 TPJxYHEibTJPBx/7on1eUB9psMzVgenARon2sbmglyEDdppLefw0dNjM4UNenr1t2lmlhIPuQ7OuHC
 gZTde6ZXtSfL3fKcGgOK/cKHLRdxC+w2Jqm6bkefE0YNK2ixXlSrGlAfAj6JfS+Zp1hYaVPCq2Wmoc
 RVNNZkEjy+pA3tY23EV0a2JfAkjazLSyPQF5c9qUau19MqLNNxQzVe80AqDJsYn2BqcotBC9kYTmmc
 0IenZ75lMW0UPnZxd7qsTOW+r+zk5KfRC+MWKkJzu25sPXDuoUixcuwYVYR1H7JWwAHWY4qnKdqHGb
 mzjLAcP3LHU13kmUt+uHa2sDUkmW6sSKBqwaRoQ/PsxFcqkNikYMqGdfjWyPSE9wundYelV3WjnE3d
 A6lFRWopQZhjhUjk3BFujqPw8n97TYz2wm5hoGaFj9KjP0iQqM4cidh72TNMgzwM8INrn4/02yuQOs
 IlMclM+acP3sBVu06gmsNdC8e9AKW7+A0FnBVoBqpf7szT8j5kSQYQVPMKeJ1L9JAddy8o8AkvTIaT
 odIvj+WM/KhiNXURx+okhRO9VkDRy+sk5x9ZQhi7Chj5ToMF5jcidX1/DJIw==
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
Changes in v7:
- Fixed bindings headers copyright
- Link to v6: https://patch.msgid.link/20261217-topic-sm8650-el2-clks-v6-0-1007373cf031@linaro.org

Changes in v6:
- #clock-cells is no longer required for every controller
- While I was at it, fixed the lpasshw register range in bindings & driver
- Collected driver review tag
- Link to v5: https://patch.msgid.link/20261214-topic-sm8650-el2-clks-v5-0-02f2fde714b7@linaro.org

Changes in v5:
- Bindings: move power-domains to the top-level required list
- Update the copyright, drop unneeded includes
- Rename the shared pm ops to lpass_cc_sm8650_pm_ops
- Use platform_register_drivers() and module_init()
- Depend on PM for pm_clk
- Link to v4: https://patch.msgid.link/20261210-topic-sm8650-el2-clks-v4-0-6f67aecea077@linaro.org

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

 .../bindings/clock/qcom,sm8650-lpasscorecc.yaml    | 174 +++++
 drivers/clk/qcom/Kconfig                           |  13 +
 drivers/clk/qcom/Makefile                          |   1 +
 drivers/clk/qcom/lpassaudiocc-sm8650.c             | 762 +++++++++++++++++++++
 drivers/clk/qcom/lpasscorecc-sm8650.c              | 504 ++++++++++++++
 .../dt-bindings/clock/qcom,lpassaudiocc-sm8650.h   |  45 ++
 .../dt-bindings/clock/qcom,lpasscorecc-sm8650.h    |  28 +
 7 files changed, 1527 insertions(+)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261113-topic-sm8650-el2-clks-c6caf4237ca7

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

