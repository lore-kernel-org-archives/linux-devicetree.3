Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913579;
	b=4PFddX8A6sKA+1QUSlLwNvEpMeU9DeLXBshxqc82UP/sQe4lhbUKmFGxfz0/m1TcBX5H
	 9yAdc24DpKP/neWsGeNt/ozxoSMXZS0w2/eNIs1KCTk+itP8vDTgzfv2nvD2GRlhRw/5L
	 1kDYg2hA09/lkvz99/bun6RF3jIBgZEmzVKTzPyMIQdrdA4RstZ/7+IID4oP+Y5RSXvR6
	 QVQlh94o+7AycgoDfEgeX4vzeztGANYl+uB+jpsS9JZKgQ/1ClZ4OsnwSYuhScepKeOPG
	 7IzYdDDHcJ1DPPj9MjMcE/cB3thp5nPwzZ4Lf8RyceD57R21K+jsZKm6CM4/wusUwQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=QMJ3wfwoUTpIhLw+RO9GCJ8zLAud1ReVva1lON3Aabw=;
	b=Ckve1n5Ep5OgeDUrlKeNy1bmKQS5FxjAmfF900LL+ByHUA2tk0ffiKLh6rwFpYYZMEKV
	 D4wmCaDkeLavPgqdWqfBXmHqeTj8lri0aqHmKuQqRY4NqM0W0ffLdJY7kNp4viuJrJKqX
	 GezCdGS314agP/0ZQ8vmh6hhDW+hK2+8bZGDXexvRkyPaHHDaNuInFrgb2Azz5PsN1KX0
	 cGQS7dk7AQZC+LSz4xnxdGFctvpul6UZMxWfiIayCwctcmEDdPZG7i0t0PdyQgmyTUnIl
	 n2lgUMUqnRWt+ZEkKSwFMD1TKPwNMaRYZF2bK43HPcbX+k6mLzjqvCOkNnjJzmn31TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=m9i9lFlP;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 112C0606A32F
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 112C0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=m9i9lFlP
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1550124f8f.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:39:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796913576; x=1797518376; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QMJ3wfwoUTpIhLw+RO9GCJ8zLAud1ReVva1lON3Aabw=;
        b=m9i9lFlP5F99qfLzHOKDTDvxiOpoX8bE+nLnoOBQKyDBOLnr+ShICknt7cp402OHvO
         wzvgPIL9f2i0qBl0Yw711HkR6aZRQjmQ6nYTcUNvdndzUBuGgO580T7F/i876tYBmqia
         58rGakqtpeS3w3hJdmPU+B6E4ajnNICuZm4fWWm4y4lLJAqTZqEc7lg12L52GSinQV6B
         nranxRM9OR1iuoaX4zNuu8ylgdF9bPd/qDEahQGLo9iF3Agj2Wy2mYkOyP8Lv4QrFlGf
         Lr8Bsy5LTNplRGxtgQ+5tVmV/s1M8PqQ6Ej9nVceh2gRDd6pJ9lUVFNST9MeSFLuTuq3
         XePw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913576; x=1797518376;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QMJ3wfwoUTpIhLw+RO9GCJ8zLAud1ReVva1lON3Aabw=;
        b=aK/so2SnSNxU6iidan9IOjMgzSXyXBTDbV/oLCAyf88snZXMbYG2cGtmiGOrRGoK9F
         pPtQVQMMiUknahhUW9kKgPkmrCAZGwTbPWoq1n0sjnHVsMUzNGqGPsckmFYYwtkP/tjL
         HO/sSLZkZDiBgv5h5E15V3Mjxwhffr7cRfvBDt5xcgI8aVpRlUGdNMbVSC5AJQr+M+PP
         TrvS+Czz1vsUgvIy4jHhkE+AddzyoyIjbSmyNRnliyxabP48QRwYj9HtzhO0R5IbbQhZ
         NvkuxTqYCBx+UuwHjJ8naTzsgfMtLzc7DicJa8v3TdmVWiuDuiyN4+wRxC/h3l/OV2oq
         cyEQ==
X-Forwarded-Encrypted: i=1; AL+hErE/Y32FV+L/2Z8HWuwMyr/IX35mUpwZTolP3pj9jxkPtIdO1tGYKlbGOEGhQVDFxqPfRvDb+vipSWMg@vger.kernel.org
X-Gm-Message-State: AB4q+uHsoh19s3w+Qpn7Zjiaafty818imrpYNfuU4alDobjfrynkPGY4
	sUFBe8svQUZGXR8TD3BgFi19bKTkKM/el+A/KdSgx28/xznpsGO7UvLCpmYNZbhJo3c=
X-Gm-Gg: AZFdTZfJOWuNFYrFd9wmw3EhrmNMxdNU8iv8eieP84fsYFcmRqL0e9gqWGYBC3uKbmz
	S2jH03LHYBoftTcr+MXIrUM+hrTtJtShCC82/0xa0LKeNmsLUzXR1/lXQomZb4yy8cbLITXwYJw
	DG+FUjtdqqRYi1+9ygl+0hlfL1OvWR+l3PT6J5lCACDQ+UQcRTSYZSpOkCuTkWAC0IBpR/dZOkX
	BEgfUo7h2S9H0tLtrvG4i/hsQkhTHvYKCglCDIDigpc/x2s9ew6RPIe5q0UFcBOhlQuTZUfk8rt
	sNTSBjMVfg1i/TmUkSPwkwj4R8bG8LCYpiJSi8xBoUeQiUH/Em8d1ENe0+mDnqGRIjR0KLo1AT8
	88JcZXszX/HiILjVQpKOXzgY07UClaUxxCpCAUsZ6NW0zOdrbn/Mm16jk97eH9GVWv+5BM7gLpy
	A+V4bMlgUYfH8rKalKhE4HTBLGz6s/GP+BQaLks/mHqxbwnmPePH4cbQN1UwyEX0XO02c0cY6jv
	I4/bqIzBU8UjIZQICZxkJPi0obUNKS1a739oKhqHojjKqIG9hHa0JcohXiPlQ+juNKwA45dmZgw
	BGO/B22rXMUlv3nPK6p2H8xmJ1+Z35747BxlAfHKuLm9Z5f8WA==
X-Received: by 2002:a05:6000:2304:b0:4a7:518f:bebc with SMTP id ffacd0b85a97d-4e04940b60cmr11070514f8f.25.1796913575314;
        Thu, 10 Dec 2026 06:39:35 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e28834fda2sm2552282f8f.38.2026.12.10.06.39.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:39:35 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH 00/14] ASoC: qcom: lpass-cpu: fix issues
 introduced/reported by adding sm8650 lpass-cpu
Date: Thu, 10 Dec 2026 15:39:23 +0100
Message-Id: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAJu5GmsC/yXMQQqDMBBA0avIrDuQBBtqryJdxMlUp1gNGZWCe
 Pemdvn48HdQzsIK92qHzJuozFOBvVRAQ5h6RonF4Izz1lmDy5yEUN83fzU4pqCKlFZ8yocVYwj
 GchNrTx7KImU+Qzm0j7917V5My+8Jx/EF3bx3iIAAAAA=
X-Change-ID: 20261210-topic-sm8650-lpass-cpu-fixes-daa01e9d46c6
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Kenneth Westfield <quic_kwestfie@quicinc.com>, 
 Banajit Goswami <quic_bgoswami@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2628;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=Idf/8dusdZq+ZM9hRIXfEN8nXCbXR4iII6rLFchQe2I=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGrmg+3YsLIOldnKJl/TRzTCrlbvWkhMuglUiFtpZ
 OtZS4QuJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq5oAAKCRB33NvayMhJ0RwlD/
 4uD+Jf8P4nVTvGYCdmygL6L1ujSGcAnC5ihvw87zWi/eGDBRxae/VO1LBunv1bEGI47c6HX4PXEYMf
 X4t8xVlyuIQeqOhJc0d4/CxRvMNIZRu94XDT0FRzCnt6czNoK1Ba1U7Lh8GD2Zi6R1cbTLsehX5Ksw
 6ESH+29x07W5mzqvKnUrbaTGvg+Eb/5+SV5+FLvrbbrmJEajo8cczCu0YxoV3ypAJ024tqHz+Lf8tZ
 T7JS0MnDYJ5RWzCmoTjGDbiwxn/54D6Iv0Lp4N4TklPKfb7Eya5ppgQOyFqIEJWb+2mnp1wxW4/tbV
 CMcArxMdh0ySOSUlEp9R52BOt4tZUgH+E87A5nsUz9EkZYzsSxOMUtjoJFzMqPWdo0XRDCAEtlZP/G
 ECwfQgVn9uTBtVGliQMrT8GyyBB4lpucVWi/pF+koI/pQFtW/C09NCKE9ArRB7rdIglp15PRgA3XyK
 hHGWHvfnN1fnGiI71JU1y+gdcXasdSHeZpG0JumlMVfWptSTJk76CPrquW2+mQVUqHRgVX/KlxxsQ3
 AmqLtKhdcs5Nwz/yfWyosTWkNA9B1FpCE8LZooQogL9w1gYHAVab/TxEgcPjfvaG3dw1NNmJdjys/e
 bdasM+zuJNg9j9SlsJY9zMjrQNTnQtlR5hP8Sb/I7T3lG7zrMlRaIl3HmoOg==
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
Neil Armstrong (14):
      ASoC: qcom: identify lpass-cpu links by their cpu dai component
      ASoC: qcom: sc8280xp: cleanup the WCD headset jack on exit
      ASoC: qcom: sc8280xp: cleanup the WCD headset jack on lpass-cpu links exit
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
 sound/soc/qcom/common.c                            |  28 +-
 sound/soc/qcom/common.h                            |  12 +-
 sound/soc/qcom/lpass-cdc-dma.c                     |  78 +++---
 sound/soc/qcom/lpass-cpu.c                         |  71 +++--
 sound/soc/qcom/lpass-platform.c                    | 296 +++++++++++++++------
 sound/soc/qcom/lpass.h                             |   1 +
 sound/soc/qcom/sc8280xp.c                          |  39 ++-
 sound/soc/qcom/sdw.c                               |   3 +-
 9 files changed, 365 insertions(+), 166 deletions(-)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261210-topic-sm8650-lpass-cpu-fixes-daa01e9d46c6

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

