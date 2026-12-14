Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270304;
	b=rH+cB8cQPxAVNhp0iYMDjuc2BRGA38sAPlunNUZ61xPb1QNL7g1WH/jtsN5HcAHi/H9/
	 sh4n6x9CEH+LzhlgzwIFtnhc/3AwcXTl+vWhz7D/3tKvBMExph3tPYj7o7TsI0fMV1yfp
	 n+n/QRPxA3MPgS/XtG78vZ78Iz3zMGv++4GJSdeE+h/d6geQWiBTwz3fqnhfzsVSCjr8P
	 Nn3otM4N1a9P/xX1T6zPQCq5oV+9zb1mErWiD6Lc47HTwGOa3vDTSxvi62CRO877Hjog5
	 P+0wYpmZxZoZIy6CQY91TZj1a/SpgobeHlX10vtqTnPDeC8o9l3lJgHc+MneX1JE+7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TFQWoxWnpcCQLizV+cPJdz/JKwYgNgafma2zm3zFOa0=;
	b=j0dvNYQ2m0GfERI2BIe6tfnVO593Orq3/PhBaaJTjQ5NmLNWWgV//Ej2D61at7ZB0oJ6
	 NjedMxTTqPkELupd6sEgJRhNnzrf4eaLpXd+JMcmui6x365lvDKArkdXcpWs4wVva96pN
	 Qxtggb1MdOlQ1SDkKvesl1ly1r/HvtCt5Rv9TROCu81oyGfS6wNwIgXQ4Q4PGPZTo5BST
	 B2VjUNBmH31lRw9eKlCqJw4iPS3ZiyrJYbel1rEAjuuY4n0CinWo8cB5c0EkheWEzlSLC
	 Ed8AK+5E590WX7tMrzucfw4pTalQR/XAld5PDDQYfnlr8N/04v3tBbWiwIcc2dVP/uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Up4db46W;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF06A606A687
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 17:45:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF06A606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Up4db46W
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so2383430f8f.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:45:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797270301; x=1797875101; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TFQWoxWnpcCQLizV+cPJdz/JKwYgNgafma2zm3zFOa0=;
        b=Up4db46WY0Zv/zDqIYUQtusHpqF/rG/eAk/blsoDYbHqnPxjpYB3CjR0NOeTmFbPb3
         r7jvXWO4EN6zGl7OhkzdFhXPeYRK2sieIfn8GrNOTKlDoLmWMgAg6iS8b0dTFHA0y4Gm
         XBdMD7dylUoRPuuxRHBOji4kiy/Wi8EEX/NMHs+VmMK5s1uS+Hazxlgr/7XjMBYFUWAW
         ul4S5okXI2mp7H5uVi7YQenZQVcAvQoqPLLKPZcNVrUKSwUIhfzTZ+H7Mbh6ImAYyZhZ
         mRmTZwkrdUF1ch6E67rrHWnj/KgFEnXisZYG2nDbihvgBKjKmB4jZI0Ftgf5TgA9vxbJ
         xiZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270301; x=1797875101;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TFQWoxWnpcCQLizV+cPJdz/JKwYgNgafma2zm3zFOa0=;
        b=r4zSGC3cSl2XxXG4U0tkHgfkmpmYtn1dlLCXMhdWGGqQxZqja3o1xpmmZTKEbiRkrq
         8II1GUAJQMQfZW7R0ns+bMigLxz1A+Mhbn99P55pbZ1JoyHyf1YmDMFld4N/Fk50KY/w
         b6NXreHgkiGQcJseWNS7F2T53ZuEJRbdI1BZGeab5AzlhkX7tBBj1CDNOaXLgY0qFORo
         UM87+pfOeqbfuH1GP0V3k1BsKKSsHRgkCUQ1TMtXpel0Gg8j3IpFSj9lKV8irEFZ2buH
         Y5hS1ud48Gx6r9anP5E9JcA2ZR/jmT/o23j6xg0PxlxgeeRukWpXGNeuS+OM2g2EPFXa
         C0Kg==
X-Forwarded-Encrypted: i=1; AL+hErFrVALFZQzfhZBsESGlHxQZfWognLJ1P6uWabg1KMaV/t+20CcTKq/vp1gzc0Mp2hqA2eHZg06d9hlU@vger.kernel.org
X-Gm-Message-State: AB4q+uHI1auV464GkKXzNM51BsRsKrfnYaNxKFgSmSGyzyQI4Z3bzU14
	U9O421ow48TaWwrmsf2cgWvJMdAi2HLEMWDL+QJlBN14qDXWG+7xOoPBn08DANGtV+o=
X-Gm-Gg: AZFdTZctzc1h06ttsWvfoWWvqpiofUSoqoqdH8TLas2Za4JLRxKJvk+qjvD83Y745y1
	uMyHhctGkzj+8YixoBfkBS7e7e3Rp/OkHRT5/y/Hm+ZCxdzkVWuvFteWKQWNc4MJiVoWkrN8rzm
	E1vjppw6lW4ZaCF6RirT33gXy2QSpS0Z0T1VDhdbTxjf6CiQxmGUhly3Pi6W5mikufdt6FlO/MC
	XeZJ10mAcPiCetpoBXOasTppHIqbhbvQE/qmWUhiV5HiZkoYxBnbbu0saD/JmUZu6u5TxPxQvID
	vtyXQO3SP//FYxxlCxVJiWA0drvREEyiR05zpy/sLerB+Mx831KoVEHywN9UnXOezRYKwUIcBdU
	d3qTzsFXoynSd2GPFFQSDMklLG1NiA9tV/8pzwl92Wnz0uc3pPdB4VWUWiBiLy+mAHTNpaxw2+P
	HvT0hyiZAkB108kv8f1zdRP2ztw97Jk3qBBe6G8u1/ykseWg0B4T1WJyp6aRfHkOvKJG9BtYp8v
	97LAE93qHK/CpatKzgODUyhwBLLhSbMQqerHkQfhXs80N+PMyCOya/OaPJiv7B1F1rrrGNAMhXN
	OiiJHjpIIyAGbXJWO/0JXx9IZaMdGyhNr6T5PbFi6+2jbDcyfzUTjPh5u5iZRNsYrMoZ1lEM9A=
	=
X-Received: by 2002:a05:6000:2482:b0:4b4:510c:519e with SMTP id ffacd0b85a97d-4e55823f432mr11194808f8f.27.1797270300928;
        Mon, 14 Dec 2026 09:45:00 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9ce04sm10631923f8f.40.2026.12.14.09.45.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:45:00 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH v5 0/2] clk: qcom: add SM8650 LPASS core & audio clock
 controllers
Date: Mon, 14 Dec 2026 18:44:56 +0100
Message-Id: <20261214-topic-sm8650-el2-clks-v5-0-02f2fde714b7@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIABgrIGsC/33OQW7DIBAF0KtErEs1DBhIV71HlQUmQ0LrmAhcl
 Cry3YvTRVNF7vJLf96fKyuUIxX2srmyTDWWmMYWuqcN80c3HojHfcsMAbUQQvIpnaPn5WR1B5w
 G5H74KNxr74JCabwzrN2eM4V4ublvu59cPvt38tOCLY1jLFPKX7fhKpbePxtVcOCdsDJo5/pt8
 K9DHF1Ozykf2OJXvBNQrXxZsTEWrFYKCD1sHxj5yyDYNUY2BlSPIMk52tsHRt0xAtYY1RgdtHH
 kyYExf5h5nr8Br3WY6p0BAAA=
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4312;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=fbq8zZNKuIztxSWGZRDxpZwamDAlT8PTdAoY4M7ovGQ=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrICsau+6y4sOM6C/5qWvwIi2N3dxVQVLAWgzpX3ds
 XvdOCp2JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayArGgAKCRB33NvayMhJ0WFaD/
 9a/HAUI4pyHve2GS2gpUEvN7Lx8lVIwiTpcojdwa3ws6HNBDlyT7PMA7e6xkR3mDaaDdbcLl2WUxaI
 SOrV8Cy+zcPS4iPXhkoY2QYGjniUgmmQJLws18yvZ+ZILY/U6scJO+WKgqB9QNj9iRQn8rEPEVshRm
 k11NZN/Cf77Nwix4EyJvJh39zRVrl51qx9/NISh97FuvblaetkLbPC/yiPEwUDTxpFD1tkff5V6IC8
 1M5xXKu7KXa7Lxcbe7uzeYzWdlIXxr3SAX1LIqjBvTcmCVOVyfhazVyAvt3BObpjXbyAG/AqIdaFer
 SMbgrBYZaHPH9QCr888YTpraDGm0XCpGIlwrQlvWPjMSj5QKppIs5i5TfIGu+nW6V6tEGZr6I1o8NB
 1h76DzZJVbFgsfB2Vftyk2WeOzbW81uyMkXClN6AsG7WkF5QuUb0YfU9LydcoV20h4T/9XNhGS3ly9
 gQj7hJdXbv+s4zr80hOjXc8SLIq2GHQsE4G33QMIqoLnBrLOsFbUIal73XrsSOve8jGh9X5Gr1gq2r
 xw5aYcVXkMgQw0koIaqhP6JkjUZukgo0+8vA0ooCPwtqVIuIjEJ8hg4HzhBFXY31+Yd1JbMESNtLgH
 ako77XR5pfoohlKq0tDHsEK3kU5EPOPDgAMiBO8FDgbgLX5nixcmWEyw6WGQ==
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

 .../bindings/clock/qcom,sm8650-lpasscorecc.yaml    | 170 +++++
 drivers/clk/qcom/Kconfig                           |  13 +
 drivers/clk/qcom/Makefile                          |   1 +
 drivers/clk/qcom/lpassaudiocc-sm8650.c             | 762 +++++++++++++++++++++
 drivers/clk/qcom/lpasscorecc-sm8650.c              | 504 ++++++++++++++
 .../dt-bindings/clock/qcom,lpassaudiocc-sm8650.h   |  47 ++
 .../dt-bindings/clock/qcom,lpasscorecc-sm8650.h    |  30 +
 7 files changed, 1527 insertions(+)
---
base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
change-id: 20261113-topic-sm8650-el2-clks-c6caf4237ca7

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

