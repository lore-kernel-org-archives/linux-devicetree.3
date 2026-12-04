Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427415;
	b=lAsp89RBuHORpGNeFODX7h3XLgdin8AHLExLn6gxjYpXTOPgfKVYJAPYSEGW1FcCRAt3
	 cicDiT2t5ty4EytmDiEPLv8t7yuZnihHP566kwnTwIeieLtvXYX18e/syB7cLoBqF3HAH
	 T2e6mf/kXgcL54+DvDNxHw+XNZnz3NGPy5gm0wOlQjC9/YHs/TJj5LfLii/72yL0xzgSS
	 ttN3hWxveam2buX8Wt6bFJqoWxRIVwPheAD/8g0OTs+8X0I4QnmTRR2TtxIhU4Ip/N5Vi
	 c/C8K8tl5MvkLCB84THj0phoCE6pUFk1ijxxcw0E/27q5Aq3wT6jzHZS8ftzUQqFa3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427415;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6B7gQZzDLdtzdJ9PML082lmZkYCUYnlRRabdnUq2lBU=;
	b=5WkYIirKSXEuYNZtdT98WyBZkM4h+TCVZArfRpavZ4rzlEaplNkr5QiGZr8uh6TNdmMx
	 5wBKF8bpU2O8Pnb88dRfym22fPsHSOxo7MePZMJ3i7A5SrnVsGPI8wsUeFcVQs9hkmAFQ
	 3sS0ZzbMiKzHr6FB8U8kNY6HE59iZXQLELutSG5lFxV5t1H1XwzMV0BoXp+DSVgFfYPaG
	 V9EfHt6tvl/UlFJA68SNk12uhpjEbqjNJ8l639kq8Gcs4SYDbpxkO57aJ317POHy4BEDb
	 WX5k90WNWqBJSrTzcyJHT9IBMgGCcnabtzIHJggxLjecSvHSeh6CvViRY0JrvwNMeKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KuBzgGrW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B136560A5BC2;
	Fri,  4 Dec 2026 23:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KuBzgGrW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DDAD1F00A06;
	Fri,  4 Dec 2026 23:36:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427415;
	bh=6B7gQZzDLdtzdJ9PML082lmZkYCUYnlRRabdnUq2lBU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KuBzgGrWCH3QPtN/LSzNPH02ikH8+zlpraaMVKvM3fuWRtNyhTJpbDnWhSuRIYOuT
	 bHtie5gWtkoKgqy0wR/YGndYpyqr1jAR5rSmFaCKaDi1EWEEnE0NMpyZ05igQ2y7tV
	 g9LYlUUc4BYwOlAQBA9d4CV86MGaQCs3kLpYt2wXeDuQ4SCl6MhLbOG1P1/dRNtW/A
	 TWg3oTHF+YZ2UhkVIp9HVHsNJ3e/lcbhTB2ryp6C66sCUsD+x9cRvXh54WTfowgqEe
	 g/jTvBsdY0cvW6c/yfIXrXQvgBymlyAGIp67RmdNy8+Q20FtGmEv+ZPPo4Rh/7tmtf
	 +RLpO1mJLmAWg==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 0/4] arm64: dts: qcom: add reset to SDHC on IPQ SoCs
Date: Fri,  4 Dec 2026 17:36:13 -0600
Message-ID: <179642739340.1649732.11713729798145800419.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203-ipq_sdhc_reset-v1-0-eaf221188ac8@oss.qualcomm.com>
References: <20261203-ipq_sdhc_reset-v1-0-eaf221188ac8@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit


On Thu, 03 Dec 2026 12:07:17 +0530, Kathiravan Thirumoorthy wrote:
> Add the GCC SDCC block reset to the SDHCI controller node on IPQ5332,
> IPQ5424, IPQ5210 and IPQ9650, so the controller can be reset to avoid
> timeout issues caused by the configuration left behind by the
> bootloader.

Applied, thanks!

[1/4] arm64: dts: qcom: ipq5332: add reset to SDHC
      commit: cb07c67e6c2521fe1098448c1a2266066d622382
[2/4] arm64: dts: qcom: ipq5424: add reset to SDHC
      commit: 9792d8b8f6e7c835c72effccfe34fab952d96500
[3/4] arm64: dts: qcom: ipq5210: add reset to SDHC
      commit: b23791e20249b89819de0e1051b251458f34fcfc
[4/4] arm64: dts: qcom: ipq9650: add reset to SDHC
      commit: 03542fd0ea2bba44800652b1a4fed9f1bb3616c0

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
