Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269249;
	b=5NuSQMe7N+I3BI/SwYMP7FQGTaVw/hPc9no9DgoB1z0+akqWKWa+YJYl6ZXtfbcqTDhX
	 v0WMmKXsjADok2/5dKox1CnSEd3zwLkcsIBal20cpghP4qCP5fO0k4xTJlXOIKeBQMAAU
	 HijsH2o7gQUR1I10ORHldrc5kr34v4VcWJaujkMER2VApbgJjJl8oNb6RiFovNff+G0/a
	 YtBGMVFJkEnX4RC0j3yhYFMWW0J7f9f8x6USS7sI+exz7pEuTcVLVgSxyLzj+e9MO9I/O
	 WdcITwTNeF9IXOjrKQIvT8pwmfZU66QGilBjSOMBKtm38E4As9dACZqRrDikzI4j8Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/dSYmr1h1nd2tghrvs6o+Xb8xnAKp3UHsUJKacEQTP8=;
	b=0+GoJK/X3XBilh75SyRtawfAJWzCpPZ68FJU3PAYpdCbGHghKSGV35kHrf7a9TtxsSh3
	 rfy9d9WG44oJQY0GIXLturd8CuiGXQ3PH3ehlHBfWhr8HJjcHCp53eeE7QN+G+rK3+ieU
	 3YruhPKaYYG4IKafhu0KXa6Mwuha63C410tiG4fHdVJSq0FORm0qaw5sIuux1OzKhmycy
	 keI2b6/x7OxIWYCiY7KrhQAStPRkQd8JIQ++mkswF3qYBEFTB33LdKcRFelqJzYjADu9v
	 FDHxVjz1JQcHy7KVxn1vBOOoA+yybQ4bxVISuPzRw3TlpXRPWzg/tQ/VmWr18esHFFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O9Pi78Vl;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5520E606A329
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 17:27:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5520E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O9Pi78Vl
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c560b2eaa55so169340066b.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:27:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269248; x=1797874048; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/dSYmr1h1nd2tghrvs6o+Xb8xnAKp3UHsUJKacEQTP8=;
        b=O9Pi78VlZAH+ZsxGWbwZve1zgeOp2NlNU2W6NIIOsscFH9T3edi5dQMdCXA6k7HkCG
         Xw68HywxJ7fGWQyHR55Tgu0Sp6nd6oq78DNIaT2otT8EedEAUa+c6wTWIKX5IX0a4L4y
         ztkLMWV4EuSkjV2q4WQkI/OqCagKDwTYC0IfKLCESBg6kpb6Z4/XZv15mPygaxYrBBUy
         pxkZ7mr74U8b+/jZ6UOj/4te7qhusFKcF/g9LTNd9S8/Y9+HCTM62IIjc4NIWgiKzpNb
         SMy1b7I5aBFtM8qu0jAIzjv7YjivXqYg1IaMpsQhZzCfE5RLmrSL0sLtv0HoVZ4O5/Hy
         XBnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269248; x=1797874048;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/dSYmr1h1nd2tghrvs6o+Xb8xnAKp3UHsUJKacEQTP8=;
        b=vRxj93w/m5Zf+f5vXqFTI1VNHux6aKZFwDuK//HmfteuyV3qaZk+KredvOLUPToO6G
         XnHgz357dpBywq00thni298i9sinbWkTxPZ1ejADbIan8k3zwcVyhUpfI2gyF7Cmos9G
         wa+SoBmwRWFvn72BVyZAaoaQUKyWq3raxK0GUm+SPD4KucLyeytMgZXOA33X/k+dJjf0
         origC6PdE8U+9m/M26y8vtWCoBj1Kb3K4o5E5znbbeBQmoT49cRYJ4Mfuo51mx6ko+kd
         SIBXblUdSawt08vibwrOUAR6XAlPAwEYV41fW21zx4YGkSFAvDqIqCRDk/KmS5yOIp46
         8+3Q==
X-Gm-Message-State: APuU4Z9J15U9niS6xZplAmHNesSTUEGiXHuu2LN8prEC67IgVe6EeTHk
	Mgj99T+kBF/CNYN687jedkQV4xboKBKYi10alBmQHj661wfTiIeymPsDKKwAOYL4
X-Gm-Gg: AZFdTZfBj4x7j9bT0nNgTYE+LfaHTac0innBfdqB8gY6HHsWxXVkbnfpz/z4U02QO9b
	SLglBYDTjmZ5TAdW78tkQkRYCn8xpkCCAe8LgJ1Df4kxGfqxjncig86oFYO2RnPoU7xkzvPu5ac
	/+mGXdmLm/IBRT1zOqj12jFqlRq7D2zIxVXGSU2eQwEAWkJTPYx327/FKbHd7Ahm2WgYekncfPn
	PY+T1yOkoVcbMFTfzBRY7hiHjbjmESw1ExsLKSGhQsrBcH9p/q4dJtvIzF+RX+2iP7SOXXtmFrf
	wAGDsInY8ZvGVHGX0gM7EfvqokQedCdeqqGhdt1wKj9pWpLpGreH0lY3VJuvfJgVYJOlJ6sV/jV
	43krvjsPGqIqJBs4cSPiZcEPKnXDE8xYU/z7XWdKJ8/nDT0DmYvMxf1jo3G6UqryAW4Hve64e9r
	xcXDZsOEMPhLEHFmkBZZzZVhbkA5PnpUd8V7WWhjpY65a5hEQVaMCBhS1wcFbVSQj33xtxrym1y
	SOKb6h285Ker6HKY1wqwkYQmXLHKy/Rg3Q6/atN6mo3ypPUd5xK58Va+auBqinGIPGzcSC6GRng
	kf9mvBKcnIRU9kYD+Spi+a/nAowdOxtqs8exKtLVwYY60TlbxgSlp20p57VBmkUSXQkeUV3HNvC
	GWiYmJ425MUJa+C4sTYNpiCwVzbNnRhOnQ8XrOGcMQYQLPGeMog==
X-Received: by 2002:a17:907:1610:b0:c55:4874:e8ea with SMTP id a640c23a62f3a-c55f39ce9f6mr477480866b.46.1797269247469;
        Mon, 14 Dec 2026 09:27:27 -0800 (PST)
Received: from workstation.home (44-134-210-87.ftth.glasoperator.nl. [87.210.134.44])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017f96d8sm206798766b.66.2026.12.14.09.27.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:27:26 -0800 (PST)
From: Stanislav Zaikin <zstaseg@gmail.com>
To: devicetree@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	phone-devel@vger.kernel.org,
	Stanislav Zaikin <zstaseg@gmail.com>
Subject: [PATCH 0/4] arm64: dts: qcom: sm7325-xiaomi-taoyao: Add peripherals and panel variants
Date: Mon, 14 Dec 2026 18:27:19 +0100
Message-ID: <20261214172723.674944-1-zstaseg@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The Xiaomi 12 Lite 5G (taoyao) has two display panel variants:
CSOT + Goodix gt9916 touchscreen or Tianma FocalTech ft3680 touchscreen.

Patches 1-3 describe more peripherals:
* SPMI ADC channels and thermal zones
* PM8350C front and rear flash LEDs
* IR transmitter on SPI15

Patch 4 splits the board DTS into a common dtsi and per-panel DTS files,
as was done for the Motorola Edge 30 (dubai). This replaces
sm7325-xiaomi-taoyao.dtb, which shipped in v7.3, with
sm7325-xiaomi-taoyao-csot.dtb and sm7325-xiaomi-taoyao-tianma.dtb.
Patches 1-3 do not depend on it.

Stanislav Zaikin (4):
  arm64: dts: qcom: sm7325-xiaomi-taoyao: Add SPMI ADC channels and
    thermal nodes
  arm64: dts: qcom: sm7325-xiaomi-taoyao: Add PM8350C flash LEDs
  arm64: dts: qcom: sm7325-xiaomi-taoyao: Add IR transmitter
  arm64: dts: qcom: sm7325-xiaomi-taoyao: Add CSOT and Tianma DT
    variants

 arch/arm64/boot/dts/qcom/Makefile             |   3 +-
 ...o.dts => sm7325-xiaomi-taoyao-common.dtsi} | 262 ++++++++++++++++--
 .../dts/qcom/sm7325-xiaomi-taoyao-csot.dts    |  37 +++
 .../dts/qcom/sm7325-xiaomi-taoyao-tianma.dts  |  13 +
 4 files changed, 293 insertions(+), 22 deletions(-)
 rename arch/arm64/boot/dts/qcom/{sm7325-xiaomi-taoyao.dts => sm7325-xiaomi-taoyao-common.dtsi} (81%)
 create mode 100644 arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-csot.dts
 create mode 100644 arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-tianma.dts


base-commit: 457855803966543b2fa0d6407e87df50820ec572
-- 
2.55.0

