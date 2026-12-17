Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501764;
	b=cbJTdzOtwJsNctpFf25lt6Nl4EvYjCVO87w/G/x7YBMZFLE2E09QeAxlg7jGfVIy73Zq
	 oHh3krttcil68aT71XY4nBlWzW4SkN0iOcv8z+C024iKczTS7DXxFNCO3itsPXH6rjYDp
	 CrWGQplPaZI9nXZpd3BhxDERg+Qn6AMvfydtVPdLQvPVWYLFACA+OODNwUSYAiPN1Furo
	 YQe4GaIfVErUT1vdm/n1HqGa8rEvMGNrH32oACG6hI18Zy0lE8FpiGj6U6zQI4H9Cp/Z4
	 mc/X/PwojxHOKPCfI3kfqAIN6XcUoa4suMVoqo+JiQXwH/d5fPng3V0dMJPqalPIEPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TBiSaqcbOjaPauSmMGbrEAJz+WkQwpWyG2HKzE7UkrI=;
	b=HsnAxMdx4qyT/xQJD7blOVCf6raTW8cqTn0/vlX5jr15nreOEMfHmlw1QIApHoaMGKdh
	 M5Z08gPyywlxVn0MHg/fOCO4r762y0sq9ZDGOj+xeVmMDZzwzwdE0n3EO9x1uBxIYO+YI
	 rXKUci8fVmxAtqZnIwg9kebq9thMPj9tApuNDWvl4rtnbDTKMJtMNKaHVRHFXaTAnLNGv
	 6V50ZXY2IzEQSHLI+LqNVZx80PTrWILTWDpayPgSIYDz0Pw2km8V0ldWufCVrN1D4wRIy
	 6+0eVOJxIR+075i+WUw0W9lglVl2fRku7Bk8Bjj4xBez2iKEAAClOFpWhyNJjw3lRKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uokn61mJ;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 244BA606A32C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 244BA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uokn61mJ
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55410acdb0so77307166b.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:02:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797501761; x=1798106561; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TBiSaqcbOjaPauSmMGbrEAJz+WkQwpWyG2HKzE7UkrI=;
        b=uokn61mJZhA0fmDcpa0RGcIROJsEmQ5QM3TJPVf8K44O6TMxTW023Umg3AzvXBq6PO
         E6LqdOh8aa8Ulgk/PyjAkCxRV28yVsjg0rEL1oI2VTidOsUX51nzH+FckP48u9LS2ywD
         yyyUKQryKhg2SwBKtrPf5otO2iesg2vvlXHqD6y7141EEO9kjymhofdCpVo1IHE1KKkV
         4RSqQSVTQuZdLvgWANEsDgR4tmMpghUCG+pSkR/eWLbZEDxxAlifFzbDileo8MPA4yIn
         143m6CMDcLy62IQnQlJLHPQBgcKvSieyKo2CW2KhTgsFm0mIYvawrOYRi7PWsrpBj+GT
         Fzhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501761; x=1798106561;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TBiSaqcbOjaPauSmMGbrEAJz+WkQwpWyG2HKzE7UkrI=;
        b=Y30bydjVvadtlgnBft+zMEWyi1TrSxR7sBYC14sXNpz8AFO/ebCov2JyqkK0uJjJLY
         zPZTZWPk7LF75IkQWxicBZxBaNQj6mZ+ta+7zkjr5Fj8JvpmUYOqFu0l0uCUYnLFEMnx
         3Ouf8YTrBupfAPv7PrBM+uVhQ946E8WvuN1Hv6n+yqYLB+koacyPf9ky/3uCmZrTd0X8
         HwUyihcRDVKwbHK36n4NWwuB6RR2mUH4uNVx/4YZJITLPvEu3crHUzWQTrGxun3b2GZy
         tCTzWm5AI7cYmahMatrLgJUych+SRPgLHIXSjFngjBURomB1IupRLERLB+LtNtCkA1J6
         G10w==
X-Forwarded-Encrypted: i=1; AL+hErEA7prcgbGJKMlxPiCULxEw/sU/bOV109Mvk6a3j2H17oMCJ/D4zMLYiBA5yoaBJebWg2F6vozQ9E/B@vger.kernel.org
X-Gm-Message-State: AB4q+uG1yYMO7fPd3yASy+If/wNXjgr9blZtV2KdvhbtNsOOmfEAFTiN
	MTB5hksdHSxHxICCKNEOt6VSg//CAA3O/AcrF423y2mkPejhSMhOzY2P2mHQkwDTIQk=
X-Gm-Gg: AZFdTZdUKYpjwz4N7avYL96go77Wvyjg5ZGX5JDXflJ9e4R7HAZXVy2XZpX4uSFREuB
	oBqS12FDJf/CTsMfXT69LqcE3DqEdi70SGmvzhKDn9G2XBpvq9A30smYt6lwdKUVXRbNtpgDZm3
	MWl4daBKXKbxUOeC9EEGAqG6SX5rpy/KdjhL/ykTCnerelePMtjXTkSVd+4b4r62Q69rPCMK7hp
	V/+cpkfH0kebi3rj3bf6lEsbBbskl4Ii+Zhiy/XCBjrz2GJkqS0M90xu/GHza3DGHizjK/86Xez
	dq/uz6h43nBAW9i9CQiKK9oSCQfztu/kgqKxAYcDpSAebzIH3/8mYMnhHfotJiLZEccWRTCJzzb
	pJQho1wtFmb5qy2eYplcR0a82cdk6Lq2rMokqob/PVK8Ya8LeG4AR6lvac+PC6pDe31ogrX58Eo
	knw/jYNpu+sMDUirp/9UcUt5uV9C1M2ILmbaYxsWfaVm8zSyFOO99IFD0EZDUO+aJ0vaPDAlCol
	uNf5gyN/IuJBHXlS7MA7DNozLg/gGAEF4cqCUWNA2/B1Omv/DAQnRbckSQ0lblWSFTEWRQTiPVx
	e04oxRs2BdYv4f0QCVHH3gIyUoKZi/pCpc4KgLeQhUP1k3k1g9HUw81gWGM39pjxG8Nhey8=
X-Received: by 2002:a17:907:94c3:b0:c56:8cd6:46a9 with SMTP id a640c23a62f3a-c56a37889a4mr81938766b.36.1797501761216;
        Thu, 17 Dec 2026 02:02:41 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e7695sm12174645f8f.51.2026.12.17.02.02.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:02:40 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH v6 0/2] clk: qcom: add SM8650 LPASS core & audio clock
 controllers
Date: Thu, 17 Dec 2026 11:02:35 +0100
Message-Id: <20261217-topic-sm8650-el2-clks-v6-0-1007373cf031@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIADuzI2sC/33PwU7EIBAG4FfZcBYzDBRYT76H8UDpsIt2ywZqo
 9n03aXrwZqmHv9k5vtnbqxQjlTY0+HGMk2xxDTUoB8OzJ/dcCIeu5oZAmohhORjukbPy8XqBjj
 1yH3/XrjX3gWF0nhnWN29Zgrx8+6+vP7k8tG+kR8XbJk4xzKm/HUvnsQy90/HJDjwRlgZtHPtM
 fjnPg4up8eUT2zxJ1wJqHaunLAyFqxWCgg9HDeM/GUQ7B4jKwOqRZDkHHV2w6gVI2CPUZXRQRt
 HnhwYs2GaNbP7VLNcgwFDR0ao9i8zz/M34JscXeQBAAA=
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4596;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=lbR4D5V6rEz8mjfjBfM4NynSELNEV3reTOA2aW7sL18=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI7M/ULcf/Rr7Zm9IUY4qInDABFyebWPsVydrALRY
 zuXXuzaJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOzPwAKCRB33NvayMhJ0cAOEA
 CZYyJKvNATd8AW3zsyZyRQ3cW3NKyBI6B/3pgbuEt2IG+nfrSI8cOSi86E9zDROWqPxt+SoRAI3C/o
 kQSk4hPMGPSEHwgDV/1Et7xeJar8zytq7RLWfsoqoQTFGW9t9dwJInNY+WdreX5T4wWO588ZEW9wPo
 imexvoRqk3EVx15cPyo0J8daRKUvssa7EI7qXXm4a09S63kF3zldcM7jN1kR7hoJDM3IFjSeJWLqx8
 Xjcl3NUNd+g9oevX3Pv6MeumSwL429xv8xnKuhhZ7V9IOdSL5YibV7jJcJuqUO1Ms2AoEw6aELHDJu
 Iou88/di3NktCZGFTqzMhR0qKb/q9P+XZtgoev9B1aESC1OsNnqgsgLTkUbeOvvZ4dfSw0hI6LsHuT
 ZlSZ/R9YHdGBz/wSKv+lq8otFYAJfyNUCd8tu8pHP6JykEaKIPCigj1fPY9hpltizxxFg1fOYtyzRt
 BYYhOXtUPFr/IkSn2I2TNoLYuSufQdORvrWeqrn7so55lOmYPdUDEhl5HJPWzWvrUwWMX5GwQGFvP9
 zqQHMlM+p22y4YYG3nado1rGYuDxpzUkCOTFQppeUy0WnWswM60AqirM8ck/8XQXbHLcsGMNNEjeyu
 Of5Mx7A47/wCXl6OTs75IIyoj82gdp/N7V7EASRu6GM++GBt3xbJu51sCP7A==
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
 .../dt-bindings/clock/qcom,lpassaudiocc-sm8650.h   |  47 ++
 .../dt-bindings/clock/qcom,lpasscorecc-sm8650.h    |  30 +
 7 files changed, 1531 insertions(+)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261113-topic-sm8650-el2-clks-c6caf4237ca7

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

