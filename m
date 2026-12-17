Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499298;
	b=ueYsjFj5ilafqQAdLqip4YxKk+y0SqD57ASk0eMBxjIoPC6//w5OaqqOLuOO9VQDFcLg
	 SMnZry3Xs3NSNhJroRdQLmJU915auo1IL0vjbzGR9NLIgzi2p6Rg+mbVHKp/h9KgJGTlh
	 yw7bMLnwdTIU1a8VU/+yww639pogkeGM0Yb2VXllUIu78FuombhwdTKOkQ0F4p2ANRIVX
	 u2g9u1EzNSnuUwV1S0wJ5oeUMy2w8Nvif2LOJXSZkx0geRLddUkJAZrNmaxthJISKIpnH
	 KCOjLJ6nsUzHEp3ZU/GP9Ors1Jju+GdQiY7nz2pS0JTgXZjR90yYw9I1dX9wn7quloQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=7qD+Nm1auAT67L9v4Ijr2wykxxJsb8VOZVFNcjWbn7g=;
	b=uzZCyLUwChKZWm0K80peMkj08tLT4YJaKkiQjN4NO6LoyxWeNvVgKNDt8M8CjUIrshJq
	 Wj/4GPhT2AXjx+rduIWXcDkZIF+Hnt+eWqJb5PCAenNQgfxKHwAMQccU1FDjnwM4056s/
	 LMWOs0TZ7p4FqyE4MZAwtwHQmgWp8/bdvuy3IxeSaWOVsm5IkrUVvkHuUofSZpI5PUyOR
	 8cVZIOrVUkdfKpBgfcL8aFXGtbVgUXQLNWLVWKJUrSYnnWFBZ05RY1Sv70pQWHTeXEKsL
	 1HQu8IQwmGQHn3K9huP+kUm7Ame2Y5VxgDVRjlkpUQMUJbObNNSamsPfvG54u9dUung==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZzeVwjwM;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9962E606A32C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9962E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZzeVwjwM
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so259995f8f.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499296; x=1798104096; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7qD+Nm1auAT67L9v4Ijr2wykxxJsb8VOZVFNcjWbn7g=;
        b=ZzeVwjwMlIy5NbDcKYD5cQK+pk/nPx+gSftA8LCACZsNAXLey260dXnHyZ5FobeU8X
         CabLu6QDBUYGK1p/1iFBi8eVhjXyqmkJqc7U7bRSMWjNaFKH3ckDWk4vXT8lhxf5CQLc
         wBUwiItaAa5PIzdbBgivTifwbYvwv/l4SCvlW7XyzbLAPk1x2O64mW8mnmM3JnlGy7xC
         xPl/w8NMh670vlurmHjE5m2wv8FELgDWEVX5aF+YVwD3FLMVW6KPLq4GSmANNtao8x8Q
         EAR4gLePMR0umjiTMR0ER2LtcZ9q+K9XVxDQqlC1gLE8MRn3hpHQB/k6uupq0/MRdx1Z
         qWiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499296; x=1798104096;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7qD+Nm1auAT67L9v4Ijr2wykxxJsb8VOZVFNcjWbn7g=;
        b=TH2uQQK2YyIbAzf0D+0U2AZVpDMkvH6Qnu2TtftfqWRs/o61RWQHXaPDSRXJIXGkUP
         h21fdxsf0SfKaa5+GbCR02gPOfTH+M5/xVXw8KezZCgqu+RNpDeUw9+C00yuQ5YpiP68
         g+XRChQXtvXXV+UykMXXCYXZ+6WCLotrwNtNZlivTTQ+Wi9WM0sFGS77NBAz1uThFl2W
         x6g522bT4c8W75sJ0//g11eu0CXRE45SeXlZFBFEHSYs/qHcVv8pPACPE4TTbl3NDybf
         1D2Nfr8+ykykGAAhwsJ8EkDFZfPg6ARD9eVlntshjhPHY0P2EwZszFHaNNxjeWnn3sNf
         E5dA==
X-Forwarded-Encrypted: i=1; AL+hErEOj1Vzd6NSnMiyPD342LUsp53PMZ1NsmYa+jB9NWAMgqMVF6wyknOdC9Hkik4euKPR/+lysBUR8Bdu@vger.kernel.org
X-Gm-Message-State: AB4q+uHXng4flg7g0ZB+4s4iGx37bMR9314rtUIo2N3nFKtJ1qCqUmtN
	fK0Xd5dRFPhMutB0C1wVz8E4NUQCU1gOH9ZpdiDJ7BXUhhuvyoRCTfg8SX9CHwgvxLc=
X-Gm-Gg: AZFdTZfq70/D3enIdIShns0yO9XmTQIA0UGcof6eM/opqz7LwPeDo3l2Oc4HoMoYlnZ
	WBNsA+7IWB6IdVCBp+9rO4H5srDUaMBtqzyfdSspRZDM0TQBL6csjTcBNLOpxRIfxLouwLDWqKP
	R9yDkGjsUU8OAS9x0VCmvUfKeiZ2asFN4yfuqWViuyjbd2c6Oe4YXZ1KgiW9wiFO2JiCfOTEwpW
	1NN1LIR1C3ibwE682/uuteuFpGdzEDMzj2+D6srDDPkWv9iaO2kyDbUcv1pYWwTD+z4CLb6ZslQ
	6t5nlku4NKoLcqyDOob7XmdSQSRdNItyfx7gDJNMGGin4T4Ex0G0cmYxLQfK/32Px2BR4dz1cLR
	SKULlSEBfA+NRTkGvSpQCIEK97X6AVbSLal96swv1ivwMdyro/eCG+2VgqYN4yOqnWTcQx+tUkx
	Cq7cOlyNbjSKf5uFkOSXYPiGDurU4c7BtU0kCgD4jdZYHQaYgStA+Fx+607Wi9QavcKfkRZUIyC
	KuuYfGHRvDB86KJtrNl4p+IMgIrtZSnxWLf00zzx134OmBghYP6e8zyWvbmsFF9TKTaIBKtSYr8
	NC3Ux9D5Ux0IxeBFOmoTYNGizjBymEoXPg839wWs5q/Hj9um6yUZ53iLLnXHiesylE9GVwo=
X-Received: by 2002:a05:600c:34d5:b0:4bd:803c:837 with SMTP id 5b1f17b1804b1-4bd9e0fde4emr20665495e9.17.1797499295740;
        Thu, 17 Dec 2026 01:21:35 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm11576152f8f.22.2026.12.17.01.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:21:35 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH v2 00/15] ASoC: qcom: lpass-cpu: fix issues
 introduced/reported by adding sm8650 lpass-cpu
Date: Thu, 17 Dec 2026 10:21:24 +0100
Message-Id: <20261217-topic-sm8650-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAJSpI2sC/42NQQ6CMBBFr0K6dkxbgYgr72FYlHaAMUibDhAN4
 e4WvIDLl//z3ioYIyGLW7aKiAsx+TGBPmXC9mbsEMglFlrqUmklYfKBLPDrWhYShmCYwYYZWno
 jgzNGKqxcXtpSJEWIeAzJ8Kh/zHPzRDvtzv3RE08+fo7+ovbfn6lFgYSmkui0yrFoL/eBRhP92
 cdO1Nu2fQHpo4Oc2wAAAA==
X-Change-ID: 20261210-topic-sm8650-lpass-cpu-fixes-daa01e9d46c6
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Kenneth Westfield <quic_kwestfie@quicinc.com>, 
 Banajit Goswami <quic_bgoswami@quicinc.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Srinivasa Rao <srivasam@codeaurora.org>, 
 V Sujith Kumar Reddy <vsujithk@codeaurora.org>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4518;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=OLZKFAV5ELTSEsWjky72HIggzt5bANE/+bcmOuqD17Q=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI6mYOzedvvLkbQWd+1alayw525Zs1D5XVZYZ9Y8b
 kV+YJoKJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOpmAAKCRB33NvayMhJ0XhBD/
 4gZCZpupd1DZ/LVAC+waUBSDgkleHmVdFGOXfzhAIlhfn1YYbSVRO4vYr/ZGDOgHshxm7D5uuhC9gN
 mK+ujafVDJOlVVjC4ZkBVvUvvsWyNVgqgeYn/fG7N9O/NYOgql6ipoRpipYI6ROPhrRvL65Fp+Vpxe
 PM+dw6uznfvOBDFuaB1oM92DITGGtnvcJ80xJbW7PNQzJmkTfb08V7ri8dMkNd2WD8/5EDTM/chyZx
 ihPwWLUl7nZCZto9G/mHYmR4JE9+8aqTx4l37QWtbeo+G7CDAx4PsVJ/zyalbeZ2oMX6CvOktDNFvu
 Hz0TEsGCtvWrvC02svm4wpb1dVFPkG2wktSUTN+RsnHrsoEathe8cksnEdOI9RLozKsjJDGLlYk2Tz
 hbXQ4JW5X0PntQ5YbqOEV46U3TqwsfWzj/rhqnNnN0vZ4biW1nRhgFJy0n2WiifqcuIME6ZM9zDsJk
 y036uQ5PFFs35BMFLf04Cu2N9c75tZO8EPTaRMyYwOk9Cb+LNL+rcVNXe3Ml1RY1ctKPXGBELCNQBk
 Exz4xtHB5U45+DwgtRX8xpfaEKWkrYusjIlzBXPIgih+dF+0Ul4btWX/i83X1Xjc6RbhVeTSUR9evJ
 c2wkVTTJhTh4kbbXR7mSrxPPIvZYhaJvXenwIt53ZTz8FM08hjEqTAz7whow==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

This patchset fix issues introduced and reported with [1].

First the Shrika addition broken the lpass-cpu usage with
the sc8280xp card, but since Shrika QAIF uses the same DAI
indexes as the DSP but is also a DSP bypass, the lpass-cpu
detection broke. This adds a lpass-cpu specific path
and also fixes the Jack removal reported by Sashiko.

For the lpass-cpu, it fixes all the issues reported by
Sashiko, including checking return valus when mapping
and setting memory clocks, race condition in IRQ handling,
LPM meory allocation race, probe order and bindings
regression for sc7280.

[1] https://lore.kernel.org/all/20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org/

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
Changes in v2:
- sc8280xp: 
  - match the lpass-cpu cpu dai node compatible instead of looking up the
    pass-cpu component, to avoid unbind in the middle of the probe
  - new patch detaching the DP jacks from hdmi-codec on the DSP links exit
  - also detach the DP jack on the lpass-cpu links exit
- lpass-cpu:
  - in the interrupt handlers, only load the substream of the channels with a pending interrupt
  - in open, publish the substream with WRITE_ONCE() oncethe channel and runtime are initialized
  - on suspend & resume of the codec DMA regmaps, switch them to a maple cache, to only sync the
    written registers instead of the whole sparse flat cache
  - disable their interrupt while in cache only mode
  - disable the DMA of the prepared streams on suspend, and the non-started codec DMA streams
    on hw_free, so the sync doesn't enable a DMA before its buffer registers are restored
- Link to v1: https://patch.msgid.link/20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org

To: Srinivas Kandagatla <srini@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>
To: Mark Brown <broonie@kernel.org>
To: Jaroslav Kysela <perex@perex.cz>
To: Takashi Iwai <tiwai@suse.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Dmitry Baryshkov <lumag@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Venkata Prasad Potturu <quic_potturu@quicinc.com>
To: Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>
To: Kenneth Westfield <quic_kwestfie@quicinc.com>
To: Banajit Goswami <quic_bgoswami@quicinc.com>
To: Srinivasa Rao <srivasam@codeaurora.org>
To: V Sujith Kumar Reddy <vsujithk@codeaurora.org>
Cc: linux-sound@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org

---
Neil Armstrong (15):
      ASoC: qcom: identify lpass-cpu links by their cpu dai component
      ASoC: qcom: sc8280xp: cleanup the WCD headset jack on exit
      ASoC: qcom: sc8280xp: detach the DP jacks on exit
      ASoC: qcom: sc8280xp: cleanup the jacks on lpass-cpu links exit
      ASoC: qcom: sc8280xp: fix the lpass-cpu links handling
      ASoC: dt-bindings: qcom,lpass-tx-macro: restore the sc7280 clocks constraint
      ASoC: qcom: lpass: only map the RXTX & VA LPAIFs when used
      ASoC: qcom: lpass-platform: check the LPM regions size when allocating
      ASoC: qcom: lpass-cdc-dma: use the common codec_mem clock rate define
      ASoC: qcom: lpass-cdc-dma: check the codec_mem clock enable in startup
      ASoC: qcom: lpass-cpu: name the codec DMA regmaps
      ASoC: qcom: lpass-platform: fix the interrupt handlers race with close
      ASoC: qcom: lpass-platform: restore the codec DMA registers on resume
      ASoC: qcom: lpass-platform: fix the LPM buffers mapping lifetime
      ASoC: qcom: lpass-cpu: register the platform before the cpu dais

 .../bindings/sound/qcom,lpass-tx-macro.yaml        |   3 +
 sound/soc/qcom/common.c                            |  90 +++-
 sound/soc/qcom/common.h                            |  13 +-
 sound/soc/qcom/lpass-cdc-dma.c                     |  78 ++--
 sound/soc/qcom/lpass-cpu.c                         |  77 ++--
 sound/soc/qcom/lpass-platform.c                    | 451 +++++++++++++++------
 sound/soc/qcom/lpass.h                             |   1 +
 sound/soc/qcom/sc8280xp.c                          |  55 ++-
 sound/soc/qcom/sdw.c                               |   3 +-
 9 files changed, 556 insertions(+), 215 deletions(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261210-topic-sm8650-lpass-cpu-fixes-daa01e9d46c6

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

