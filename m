Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975012;
	b=He/qTtnuN676wioD0wMPi8FZP/C0+a7gVyrdemqC1l3MdrmukkLyRvuHTMYHAEIhn2mc
	 OH2Ep2q0T7ki7OlkJaE0dL1bire8KVmEyRsHFLrQb4eXyiaWmwJGzeaIWxYEV63oPfD2Q
	 Oi1nxSTwAxq2TTl4S8hkluCVongCFyCr390AjTtTDY7NLI0eGMSXAiHgL90IqtZ3Fbsi8
	 45QRWmSBKV/NJ2F+I+oFOvF9gBwb1wOuEnx0KQNtNMboLXtm1Gw2vURCQ7iU/lhfYJeoM
	 5kXlkAIutII+UEkHM26GCH3XfOEaV5aKdO9zB/58MMLvJpbx0cnCMksqEd3eU5tKk5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+Pr7QCqlirmvfdpI7hyBjPTch9ToVxRDlhzsSYiyfo8=;
	b=tMtB0bDYr2+HKE+vyj3veUMH1Q3ST0/LrjPonH6t9+HBoX1F1GMagqCcQDjSKHgztNfx
	 LXMqZfXo80fMlGQgewMeuWZR4+eno8EKRDv69KBIw4Vl9sY2WeAi8k4I3YGMCongTio5d
	 hnkVKo9/Vw5hpi/8vX5fabI/omZb+Vhqu+3dwqvMXvQzic0rLBcoo7UewFottqp6satoZ
	 v9SKPBvUYGl3HBlmCJggwlRbCL9mwpklrpZ2hz4Av+fhdYC6sT+1KQ3P434mKH3LfmZz2
	 A6WtwaPrucEfp9wbKhncPJsXE9W8v+khXOLaZvs6wr3uak2SmJwYK5mxuRGMbcvbeMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="F2hyFA/R";
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 712D5606A33B
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 21:30:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 712D5606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=F2hyFA/R
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6d0207e15b8so1695310a12.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 13:30:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797975011; x=1798579811; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Pr7QCqlirmvfdpI7hyBjPTch9ToVxRDlhzsSYiyfo8=;
        b=F2hyFA/R64VrGl5yS/dGUz4KxQaSYRIvIo6SKeMLJdDI3/mX4HuLNdRLR8FErsZWea
         WjwzRceEYFFiCkE6/NhMdQlTRet69zkyuLbDI3YWHfvnGkUD5M5ybIjgjDqyWNtJlmiI
         LwVSbZrCSaoqmNGlRbZQoclZdmREYTki3GxAKf3KdbRZUe714NOoZcXoAKxO5HucTyZv
         3dcF6O9SKBJHMQ14kN6DT4BJqAgXa0/M/8Dd2DAFmOH0x/tav8uKVu/QncePHMCLMQ7s
         CEz7CHP+9bpYDJEXM0/4hzkV08NfWUA7fu0EiiC+eMY4+iUzX1cOX3FNA0+y6o6cJzvP
         OViw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975011; x=1798579811;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+Pr7QCqlirmvfdpI7hyBjPTch9ToVxRDlhzsSYiyfo8=;
        b=DejQxIX8mOA1kwE5OgJIVmlOD1mFu5bzkDuUgmEUG6WGYhBLM4fwIpLXbUHWe5nJPd
         qf9PYSzMjbi3lZeYfpR4kLYO/Y9BkrTKp8TmKQ/Q4JufUXXqYelXfhhV3bBJQ12SmG3f
         xp3kSdVTQB5YuMtcY1tzpf+aTkur7X/oAIYn0d6Hf09f/zoq37cWdJkRNFD+XLTMQ23K
         NdC9oL5Ij+0rd0KDvJWwIv+Bs4LvRYxXZlQk/Xt6RDr8JHTlsUChRPZyncnxYgpeIPx3
         QBcX6eSnYielFokWd1dwwtoIpqoLLcxKDpiBPLhGvfLZU9wQJoe3wncTPsMS0s8bHvCn
         tG2g==
X-Forwarded-Encrypted: i=1; AL+hErErd11IqJ5pVfwvPOyN/JLqLkVEEVTicRVdckoB9ffmjDM0YF9Za7bJ1m8IVMUn7Rt3BgmBJZh485Ij@vger.kernel.org
X-Gm-Message-State: AB4q+uElTf/rdV/908o6Apa2J91PMwi7aAKgGe+sbI7RJLCDOXwwQmFq
	wm3Mhl9e6+YdtZijR7uJ1c199qOLYcbGVWIQlvUY9J8179LFOwN74S1r7mf+islioQ==
X-Gm-Gg: AZFdTZe+N5cviz1d9pghMG6ap2UiIvWhqU7bxAOddct7T+U6GudR1E4/hafzYtZviRE
	jV9+a9QYRHhESmmmVGUhlAT1QGCY4syYl/Pd8c9xg0xm2p6OBIIOxHlc8nBSm1i0WGoEOfh82w8
	g4+fzqzcvxb6+zJedm3lZCzXyJyGjP+eQZCKVyHt5vR+eCRK30zXrzNhCjHNF+ig0ASP5xTxGTO
	x3l+cSOWuOmsY99soyPNNiFKL3TIHz1mDftgaCmHwJX42fA/O13Xe/aNpD+/VhXw4nNS6F5uhRi
	H7o6zO5e0A+CS/dkhLnCILFn7UDG3DSzjj/ojPE2PGNMxZy1xNeaWYsjr0YfkpLQU+91NMKlmMl
	58Kazi/MK7U+BPt6aedJhwJUAqNFUevMvBzwvDiFV6HKd81CRrcwKS2jeD5+7+CsuRmjg6gQr6l
	/dsATCccWzGjYjUofOQlD9t7YnYvVhtOGP25nbR9uLsGBUDZoJns/tLibIVxSi1G77/qg0jEe7q
	vpgkPvxvF03jYn10Hx27a3wOBoJmw4t9DkuJCklzVWPuAaBzVYgh5p19BUncJW08yl85uRWAIrM
	4wapXyFMfuIacfBB3b+UHk4Vl7Zi6bazkozhg01VNI8zsjCyhOifOMRxQr5wxr7TunO27I2SNhS
	6iWsfwCdzSjoVr51VmAFp/MnYfSZqVbwVRBcGf4PMcut/KEqG4JYqWOtMtx8eTgInqsaMCxKrAT
	IjBwMRxGl1iTUMFpxmGxBBuZXKqb5kSinCXBEZ9+3c6xP9KjaI3Ju/IVeOFj1u97iiWiSinw3eB
	TOUcJVMW0hIZR65ZewbmGaIGkA6bF0EKUl2vFn4hZSdC4NHER4wEL/UwYdkabslGZT+g1p6CGN0
	SHXrnq6In6G+LCEJvl0Wbg48X8NP5yesqw13B+FF1ONk8M6iWQ+M
X-Received: by 2002:a05:6402:4510:b0:6d0:e82f:de05 with SMTP id 4fb4d7f45d1cf-6d2ff5e4d76mr1932315a12.9.1797975010802;
        Tue, 22 Dec 2026 13:30:10 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d077ef6f15sm2202864a12.26.2026.12.22.13.30.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:30:09 -0800 (PST)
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
Subject: [PATCH 3/3] arm64: dts: qcom: ipq8074: Pass the USB3 PHY PIPE clocks to GCC
Date: Tue, 22 Dec 2026 22:30:01 +0100
Message-ID: <20261222213001.1600696-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222213001.1600696-1-julius@bairaktaris.de>
References: <20261222213001.1600696-1-julius@bairaktaris.de>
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

GCC finds the PIPE clocks of the two USB3 PHYs by their global names.
Pass them as inputs instead, like those of the PCIe PHYs.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 arch/arm64/boot/dts/qcom/ipq8074.dtsi | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
index b1093fbbc15a7..ca8f802aa3130 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
@@ -390,13 +390,17 @@ gcc: clock-controller@1800000 {
 				 <&pcie_qmp0>,
 				 <&pcie_qmp1>,
 				 <&cmn_pll IPQ8074_BIAS_PLL_CC_CLK>,
-				 <&cmn_pll IPQ8074_BIAS_PLL_NSS_NOC_CLK>;
+				 <&cmn_pll IPQ8074_BIAS_PLL_NSS_NOC_CLK>,
+				 <&ssphy_0>,
+				 <&ssphy_1>;
 			clock-names = "xo",
 				      "sleep_clk",
 				      "pcie0_pipe",
 				      "pcie1_pipe",
 				      "bias_pll_cc",
-				      "bias_pll_nss_noc";
+				      "bias_pll_nss_noc",
+				      "usb0_pipe",
+				      "usb1_pipe";
 			#clock-cells = <1>;
 			#power-domain-cells = <1>;
 			#reset-cells = <1>;
-- 
2.53.0

