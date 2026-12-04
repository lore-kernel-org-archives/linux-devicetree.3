Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427411;
	b=dDs8guETDvPzLJr76mIlea6ByPhpWyCsk4mt1ln7FuA2aKLahYSjlvhqa0Imu9HDEpOP
	 oGSj0eusgUELr28XjAb3codfIxXD6w4u6ElqUHKdLKenM1liPOBb9GMa890AqCcv/4moZ
	 GGjqa2JbKtgF5c3y8+yI0KuROaA+fqjKMYfRh13yoo0rJcA5TAOlXr0x2TC4Nac+P9uNS
	 Mnig+y6J6To+9VnsdoPJ2mdyMsUMLAAFKvvNciEE5/czehSG4qT4aWsump9Dh4THqDks1
	 +aE5yCxIbILq43GMgiqq/ZQD8r2Uydm94z8pVGVwnH/dS0ziSa2WF/Wo6OV1fHl4MZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427411;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NlmLog++TXSRFoZ6x53R08jl7QGEgT7G8tE2E9rBGE8=;
	b=VNkH74w1EoMi55NiYZTeZYyc9nnqLzDT6J8pTpulmv2hwuVlWsUwteUDkdCBlHG1GR4d
	 v6IoERmXXYMTIQP6Os/QpOgdf/zvsduMgPhKe2GNDG9GcrK3/NB0Tx9bYxukz8OmsCyxt
	 1AgmtgtH92v2fWHHvp4jVPJIAY8IcDxaHDb8wh9KgnAL8U/V/AVucaVXBusYiCy1AnxLo
	 WPJQIhREWrtqXc2VfoFID8CrlWuTb2QGIQtspuTZTzaUvraytAzCQmGpbf9AVCPD+a14V
	 Td1VdnI8QQKW3mg1sAOFhfQS+C0ID6PP9emezDfxHmp+I2bFH9KoYmij+s3VXC7xHyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="P3Q/fGwz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6737460A380F;
	Fri,  4 Dec 2026 23:36:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P3Q/fGwz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B23BE1F00A22;
	Fri,  4 Dec 2026 23:36:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427411;
	bh=NlmLog++TXSRFoZ6x53R08jl7QGEgT7G8tE2E9rBGE8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P3Q/fGwzCzDe9yhWHsh+8wXXJbpxmjWSguYmoSR4zEpSdzjpLxf5k4QrJgzUFzGyU
	 63ZBLvdihwq31xqEMdPNY80bpezVftXqVPaJKzI4gzirNDwIAf4SZP3WHOZBa3h0CN
	 WfsgwLOzwpMZGGKKs0chVuPeDyXvpOjL7fzb6oEc4gGdtsCvGRiX+ryTTXpLOAR22h
	 VlnY/qWUuXFNJSg2enjWLGisk8JIX7AgPv8HzVBQtRZbPjqwSDBwm5nmWpxxQG0kf4
	 5rp5OKpHl+dFsy5SJARuMeeQRdTi9kmayzsLAf5FzIRuzAXs4RXd3gPjIXBGOoBlfc
	 gAe+SkznHJoqQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Rob Herring <robh@kernel.org>,
	Leo Yan <leo.yan@arm.com>,
	Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
	Mike Leach <mike.leach@arm.com>,
	James Clark <james.clark@linaro.org>,
	Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>,
	Jie Gan <jie.gan@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: (subset) [PATCH 0/4] Fix the TraceNoC probe issue on QCOM platform
Date: Fri,  4 Dec 2026 17:36:10 -0600
Message-ID: <179642739288.1649732.4961249508707856828.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261118-fix-tracenoc-probe-v1-0-0298dc5f05ac@oss.qualcomm.com>
References: <20261118-fix-tracenoc-probe-v1-0-0298dc5f05ac@oss.qualcomm.com>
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


On Wed, 18 Nov 2026 15:01:42 +0800, Jie Gan wrote:
> The traceNoC (Trace Network-On-Chip) node on kaanapali, sm8750 and glymur
> is described with the "qcom,coresight-tnoc", "arm,primecell" compatible,
> so the device is created on the AMBA bus. To bind an AMBA device, the bus
> reads the peripheral and component ID registers (PID/CID) at the top of
> the device's register block and matches them against the primecell ID.
> On these platforms the Component ID returned by the hardware is
> 0x00000000 instead of a valid AMBA Component ID, so the AMBA probe fails
> and the traceNoC is left stuck in deferred probe indefinitely, leaving
> its trace path unavailable.
> 
> [...]

Applied, thanks!

[1/4] dt-bindings: arm: coresight-tnoc: Allow arm,primecell-periphid
      commit: 2709244c36f37b8ef01c592afb2736b6060e93ae

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
