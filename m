Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975007;
	b=HBSvYEprpMN5S80R2Ffo7Oz4DhzF/ZiH4fzZu/qD+zhWkLvD6F7n1ZM9/9DbwOyGW5TN
	 RHm/57INZ5MSaXNVvTWXAe96dG1j5xpWsOiRED5eNF9s6EVxqEGZcoARnoHdTV4e8uQsx
	 lW5TJQWodsoM18Mq2a20KjaSFjSoMmrZMjLOFnMTT+Y4b0Ag22tWT0Rd1XCdkAjXVWGCt
	 vw9o7z0b+J4iu9pBg+VKtW2uI7eeURz9ClNCYts5eOlPEFQSa9b9guQMlmqyAc3876beF
	 Tz6RkIjKRW1gxmMZjVt/uPI3E14Pfx9FMvKvutLwH3SNvJu/ciX6pRM4kg66BqARM6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uwSkUvnW8DCqSl5KUlHPbkOgDrcUozj0eJGV4v4Id9Y=;
	b=CbebSjL0DSWQKYpIJVmeFKATWsfCIq2iKkC78r+h+KNjZn2k2YEVk0pCsOlL0wL3PT11
	 ch1DszqbRtlHQbbRiVxJkEBzFaFi7GFGQLyHXX2LabFzdYu1sjslVcSAkafter7H/c+Lk
	 5CjmoPiYwBt5Hi2qsGPA78n5BLO22lym/XhhhQ7B8c1jyzz+0WI8qY579t+tgETiKfS8v
	 meXY5TMDP6N9YoQlS9vH7BVsutzXQqUCK8P9K6GhVEgmoo5vZu930syvhMhA1kbWQFSrz
	 yqmpebovYwhWBdxW+W/J0ujPhXdTTInYV23xcMy6cZkaes4EnIXmmDyocTGB9wSsqNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="f73C/+ev";
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E46D6606A684
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 21:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E46D6606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=f73C/+ev
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so1805038a12.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 13:30:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797975004; x=1798579804; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uwSkUvnW8DCqSl5KUlHPbkOgDrcUozj0eJGV4v4Id9Y=;
        b=f73C/+evJMzKAVm9tbKrMIj9yF9xjxoSlznP51/2kD/fEANH3wLdRCDhj4Dt67TNMr
         3QUfF3Agp0v5MFNkoyfk0oizjoMmrMBGSGm81YPUiZ/pxHHz8jCO+KUr40ShcSkje2jW
         yLKeC0c6nSPGztrkHIQI0C6TqiUVbA5Q/WvEVRq3a3srbzP0HMI5fyqDORtfEAO7kS/E
         KitQpX0yuwJviMh2FoDGs+9dozi/C83Sx47obv88RRUfWNRGPpdb5BlNR24or+QbwH1H
         xQBbgkQhq8s6p6zbQCUZzSLeTa8V86uq+L7ggFsz1nQNCRqHPpMwDs0xaIwufJ2r4NdF
         ZLgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975004; x=1798579804;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uwSkUvnW8DCqSl5KUlHPbkOgDrcUozj0eJGV4v4Id9Y=;
        b=IZNREajvyRx1kXALJVUu1p0YPz4da1MdvuYY8u5LNzXJBYOEHz6/+vBua+5CM6Shed
         JtT9JQzG6QI6pQnUw6URBsxwNZVYOsZsSwMjEUsqCHhG8o46mU8riZ+VZiQSWIKLzuXK
         89CS0IgG1QdODalTlM4OAUqRWQ3gCwPRERzguf7YSAiUT35OoLaOojDEbqN8TzZ0kM14
         jLjJDGjiDf2y7+wHnF18/CUDQfd+OeUjvRXVM647gRvrB6z580aoyAFWS9XIvO2yVtkd
         d5dzVfisONrjh5gH8JlRKpf9MyZDq7hhgyneDybL1OpF8J8WrHLwRVEDzzVc6Qj2NF03
         c4tA==
X-Forwarded-Encrypted: i=1; AL+hErFi5KI06F/E6wha5iGmd/MEHtu93mpGOeVlWwXP9yieOAnGv3kfYQ7U0E9Fl4B5lIHjyejeOK1+/0Wo@vger.kernel.org
X-Gm-Message-State: AB4q+uFDtFncSXmi3VgQevLQwb69Y2B9kWDgPpKIjVErNdDnZMopNxoZ
	5JqNJiAsLcl0fAo8Gk6cpvuzSUgyZgIlQuAXcPXynfUizMFNzw0QG4t4UnHFLBDylg==
X-Gm-Gg: AZFdTZdujavPWCXRdUMDPRNmsdqEtHXAlAVRd1bIuFfafj65VDTzbhOMJ5Nm1D+qEqS
	FKy5NNLj0CzTsI7/xceEsSjVBcAkj+IKTUqw4Z00+lPkAQof257oliW5c4zrWITzPHDjivScQLs
	EciGRVo3xqpwkrCmheBt2GkB6WZBVL1jlRn1Yw4xup3qPBa2vSh/yb77SrNPvOx1aIUs3DWh/7r
	rquttgR465Y05YcnjJwZKiwknmNPNV7pKrndD0QicyMbP9I4PUP7Zs02lY6h5kJ1K22yBHUnaXP
	9JoQoeoVgwmh6vtbrXLHTORerBdydClf3T+vTujY8JNeC4qmQTYqIPqPnFLmnX3JBaIJ1C0t9mb
	RKeBv8Iznz+ZYEyx7ur/cXrECqgnDo942Qp/DQIoTzClYSCu27DgIZwB1Y/x/QyFXCxsKcfuk7e
	3qKEa8cF3i8rFKlQjhq9UnQIhGvtO7MwKDm0cmM1AKCr2T5sFL9cpv7Xg+/vFcZe5z0PpNW/oJB
	301C2neExqDRxfinQLytGneuTU6eoHZUrf0TsRVPusXBcC3cRL6VUbkRWqAA+MHpFciZ+80y0WR
	FuCOH0eYhrOqQaXBhPBGJi53sSYQDP2hMKyS7MSbwjmr8u81Ur+vzMgp0fbsU3I9beBjwfvEVGl
	+8h5dgCXP2xP75U8/QvN23fdCfvO17eeHNrAxQ4jW+WVO2sPuzMd+P5ImSOCKco5W/8ryUiGQXj
	YwhcNggg0WOkBaKjHuxVM9S7KQHehRfReODAr/QvzOUloX6j2Xsmsa5pjcUDHorBmmMfMhqMgsE
	I+4VgwgPPzFEGndAtEjBz0IbB8gx9LEzM5Rj3xmcXJE0HFJtthsWPQmfsX3b5hWQg93wXicawMf
	yvqZd5KQulbqBvamywqhw5IQCqt3ldA=
X-Received: by 2002:a05:6402:cd8c:10b0:6d1:c8a5:cadf with SMTP id 4fb4d7f45d1cf-6d2ffda18d9mr1461082a12.37.1797975003966;
        Tue, 22 Dec 2026 13:30:03 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d077ef6f15sm2202864a12.26.2026.12.22.13.30.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:30:03 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Taniya Das <taniya.das@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] clk: qcom: gcc-ipq8074: pass the USB3 PHY PIPE clocks through DT
Date: Tue, 22 Dec 2026 22:29:58 +0100
Message-ID: <20261222213001.1600696-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

The two QMP USB3 PHYs of the IPQ8074 feed their PIPE clocks into GCC. The
binding does not list them, and GCC finds them only by their global names.
The PIPE clocks of the PCIe PHYs are inputs already. Do the same for USB3.

GCC falls back to the global names, so existing device trees keep working
and the patches can go through the clock and the DT branch separately.

Tested on a Xiaomi AX3600 with kernel 7.3.10 and both controllers enabled:
clk_summary shows the PHY clocks as parents of usb0_pipe_clk_src and
usb1_pipe_clk_src, and the first xHCI controller registers. The second one
stops earlier, because its USB2 PHY gets no PLL lock on this board, which
has no USB port.

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (3):
  dt-bindings: clock: qcom,gcc-ipq8074: Allow the USB3 PHY PIPE clocks
  clk: qcom: gcc-ipq8074: Align the USB3 PIPE inputs with the binding
  arm64: dts: qcom: ipq8074: Pass the USB3 PHY PIPE clocks to GCC

 .../devicetree/bindings/clock/qcom,gcc-ipq8074.yaml       | 4 ++++
 arch/arm64/boot/dts/qcom/ipq8074.dtsi                     | 8 ++++++--
 drivers/clk/qcom/gcc-ipq8074.c                            | 4 ++--
 3 files changed, 12 insertions(+), 4 deletions(-)


base-commit: fe13a9e3e62e03e2d6daa2754c77a6377b1b12da
-- 
2.53.0

