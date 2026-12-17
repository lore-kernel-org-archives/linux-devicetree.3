Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500273;
	b=speuz0vxSTr+TzQMwovWbA9OdlZVL6CrdSryizc9VrblwUo3w8cW99BXqK+Qq/NUiH7q
	 MyCHb7G3p5Ivrfpz1s3LsutQwK+CpXCDWRBzB6wrqLFC3KxaiRyZht1gIUUqxxhlaKUpj
	 Q/8DyfVfHOtzsmVKzkomMYqBImWpLneePnGmy7iT5Gso8PD3ox8RVw6uOBoADoPx663o/
	 QZxgYZUIJnkUswIcdbhvKLpPWC8MWpIuH7jZbKRRVbxBzbOViEQB/74JSUHMtqgpQ2Tbd
	 UX4aDKc4vdOcwEZewBRhEfxnfThRk+AxMFj+/KscSNUCMALWIHJphgcs1GXwTGWxAtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Os4Va+NtG3pmHyJmJASfRsiT3IToZXSZ8zhZOung81Q=;
	b=r2bKcV9UoFT4NC7HKhsOMq+EfnUXrb+MTIv+PGnCv1N75vG21UFPk/fl2hmLv9otAycT
	 uEEakmYQ4/eVFzXQ9VBai5PS2NDlAGCARHPULbMQoJSGHqxTpYNhP66SYLhS24bM9G8up
	 xMxvWpeK9rzMDtvjtEMG5wL4bXk5AO2KL/Mt9dlF7wA+8vqMZAy3TY93TektpSaPV3LuO
	 tjnnmPd5DDup4q1mSVUJCEKAem5GQjxEi3E9Buq6OD6SWEGVNTjhEclTjxGpcvM97jXS3
	 Oa3mIZ6JrMYJ1TClrdCx0TIjyh7csDzi5pxw7YXaBpkYho4F1IPMVcD+KQSEiiM3yGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yPjku6lS;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C7D6606A32D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C7D6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yPjku6lS
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so4628775e9.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:37:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797500271; x=1798105071; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Os4Va+NtG3pmHyJmJASfRsiT3IToZXSZ8zhZOung81Q=;
        b=yPjku6lSlJqQ9ZG2xHExtfOs5zJ8W9nCvGtuSUBbcAIEyz/b1e0yXHsQ89QjSNZFHI
         yRrQaXWjj96eH1tVuCVavmPhstpapFaeqTNa0God3MV0Nppj3mkD4wyD8wTh7XX3aRkr
         gSPQ2Wu8eYjla6qnozTUvyG6lbuET6SiUrkZjaQ65Bt3WnNweNrUckuyGuxT65UgyHCk
         9qJb8FtmWZRSQhPo5q2+5dG4AGf7L0xGMNPCZn6BUMgmsUf28hN0WRATZOwAe7gHdmXP
         RpjWfrG5ZCRLbE7Zho8bATipbieHcKiscCCkcidTsmUbSZGV+c2vtYsY74kjFGyzdzIl
         25ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500271; x=1798105071;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Os4Va+NtG3pmHyJmJASfRsiT3IToZXSZ8zhZOung81Q=;
        b=XUEZyySMPAd5Tx8nZNDteJU1d7Q/YwNHw9WF53OZaQeOxi5ont6RZ7l7evq0F4FQIG
         TGvHMJmnKEtL1kia7bARixgQ3qwAV0YiPKV2Fs95lv0HaVxHprIO9lS0qcGPiFsvrv7S
         3AND4Aao686hwpl+/0mdb0eiNKeXaVqGQnD6I8eA0rQNrWc/ibstsJsyXrcU4IiotZmD
         4zzd2rhMKDTc/CtWsaK4+xnr7+ngtkDKEFfmdfZ/ACZYtLE0M1dAu3pB0G1hRorrDaUt
         bPa2cFdIcquyzfbIXDbAJHu+4Te3jaP3A0I8YYQP7vXlzP5cuiVASW0erMEdwZPKm2oQ
         I25A==
X-Forwarded-Encrypted: i=1; AL+hErHhVHE1aQg4SR/MS3Bhn+hbs0QyDi2y1I1Yo6UPlTuh0/dDVS64nzD9GsfZ3KlFYSEFBiWcOcY5q2ez@vger.kernel.org
X-Gm-Message-State: AB4q+uEwi7gZn3+jwO52YTKum9Fel5ZuajVCp6C2u9VDvDypvWiwkoGn
	BvIAWO1K/tad8VjoFaqLtFbK/EyOWlA+O7nyIgwqlrGeCZXx2rrfpOBwJnC+IKL3tMc=
X-Gm-Gg: AZFdTZff8weQt3cBO/EFeUd13EJJ4dLYtpnobkBJ+6wk8TAODPjyS9Dgk6PBauikMc6
	XTeoWf5sAh3A7FzRMu7497youAknZz7NuSsQQ6oYaa8qKFWSYQSSuQzli5cGrNWMTm6KjLwqlhY
	+FFXF4ZRW894NO2RD4GgLVlCQpklOcTRsLM//LLnu16pVbHU6ztzFlNnWzFXjNVQsTturI52DII
	4ejmEgroCTPbrz5qScYRfz5KkUBJLANA0nqKF8mxLVh+EyskExoGeUZiIwMDMysuw8gRvx6X+BG
	y55Opw/k15OGcUC/e8ZG9yOmV//l0Q1d8xUwyCreH4wC6pgCPadl9Vj1NVhCkjX6ZGVq4pyvx6B
	6GcG8F3dkrKG+DuTz9/kWo4GT/f48M9B2SElla8f83Wfxz8TRqbCpGWL+4QF9CDm1BZ1dQOGYNT
	fOBMT21lO+keGS+69J1W2g1aOGWzh/k+6RVpvFaLjSCSIGlUazjohMr5EJaAD44ErUyViUnXipn
	U4ZR5n+LnJQ5RnrGBzmpvv3CbAtGx5E8W+3VrMvkyYV1ZWEIji8tyH+d+mCmNRRAcD/Fzky8Zaw
	90tyHISwpyyxYAJmjHi3oJ3C4Nk077cBsxUbRR3X/65arCckw8ET5cWp8yXcT8Kwv7ZJ/pI=
X-Received: by 2002:a05:600c:3e1b:b0:4bc:c059:a349 with SMTP id 5b1f17b1804b1-4bd9e0aede9mr20451465e9.7.1797500270496;
        Thu, 17 Dec 2026 01:37:50 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm92862075e9.4.2026.12.17.01.37.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:37:50 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH v2 0/2] arm64: qcom: sm8650-valve-deckard: enable the
 MAX34417 Power Accumulators
Date: Thu, 17 Dec 2026 10:37:46 +0100
Message-Id: <20261217-topic-sm8650-deckard-iio-max34417-v2-0-ed354fefd742@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAGqtI2sC/5WOQQ6CMBBFr2K6dkw7UFBX3sOwaMsAo0JJiwRDu
 LuAJ3D5kpf//iwiBaYorodZBBo5su9WwONBuMZ0NQGXKwuUmClUEgbfs4PYnjMtoST3NKEEZg+
 tmZI0VTloTKy9oDa5TcW60weqeNob9+LH8W0f5IZteDMajoMPn/3EqDbvn96oQEImkXRiM6x0f
 ntxZ4I/+VCLYlmWL9YOeTPlAAAA
X-Change-ID: 20261210-topic-sm8650-deckard-iio-max34417-523bb925a7b4
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1318;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=CUxzRfsW2FFWTQUOP5nOkp9RkOai2IJrZi4niziB/E0=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI61sGqgynEW2RsFeHIt7J1L1/kzfVYT1nhqgbvcn
 te3GCHWJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOtbAAKCRB33NvayMhJ0fQSEA
 DFc34kZGcPMzfASQrJAN9nb2ODLA+ZHKfE4mQG+nKo8ZnsvUhcysbqSb/5KRacvzvP2LEYcEiPAnwy
 B+GTijnMu0TPp7+bYPcM/yknGYTtzbn6zKC+GwvqEg+sem5AzJilEX4jcCyOSAvdFUO08TTYZPw965
 WmtNioUz5hiJxvDKslJ0ijEc87cvPwd/2y1fjoaPK52ZuX3kJVW/ieIJA+sb/ab8qyQzBgcLiKw5HC
 cTlh42qs3Cb9XLZUetHvqqut9tKn0TLSiN8EAYiG8U+ReM1Pq7VZ0mxKZB5Pf/5clFmvClUkMq42hS
 uX6B0LneBQ2F32BsGLjLksSz6Zg0V9a5uHdZzmoWkGcphkHgLyr++jmSxVc0nerOzRHIozxHSXwjWe
 qGw2cuFMUoq4Fcdo6ayYfIeLeum0FOSKMLrfWpugitGP0XeIlowH/ve7ye/9SKBN/2Xopwukb10bbl
 3uaK2r42MuweAVVhk2TxqGdiq9EA7AfxAJ+XULq6H4xPNE5vBNhXVNQWkKyrSip9VWjKoBu5hpnK8i
 GZffLR5k1yPzKXtgmLpqR+A95JJ39ZMi3SOLPMRZHUWv66xPeCoQWKL0+A3s2W7+hrVKrGHL2yDJz4
 W035QouHoK5dIV7+MxNE4b3sxOewM88QQgy6FCNCFdd6oLim2r66bMKrYRvA==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Add the MAX34417 Power Accumulators nodes and enable
the driver as module in the arm64 defconfig.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
Changes in v2:
- Reordered nodes according to i2c address
- Moved #address/size-cells after supply properties
- Collected review tag on patch 2
- Link to v1: https://patch.msgid.link/20261210-topic-sm8650-deckard-iio-max34417-v1-0-602e53b62f57@linaro.org

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Neil Armstrong (2):
      arm64: dts: qcom: sm8650-valve-deckard: Add the MAX34417 nodes
      arm64: defconfig: enable the MAX34417 Power Accumulator driver

 arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts | 101 ++++++++++++++++++++++
 arch/arm64/configs/defconfig                      |   1 +
 2 files changed, 102 insertions(+)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261210-topic-sm8650-deckard-iio-max34417-523bb925a7b4

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

