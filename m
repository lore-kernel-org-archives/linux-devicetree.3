Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267038;
	b=VZXoIWyZGMz3V+3jStZ8GVnmwkvm7+P3rqhdTXu8Hf2HP5+o0aT36gPlwg4OtbwyUH4+
	 xlL6YzgUIzEmYjzESdIy4JQMkh1BozOtlYMQ568ZrDHl3mYNdWPdArjKhqqdVtgSMuzL0
	 95/CWkC/I4HqHVYXgXmKtf379atYvCwkfNdKMTJpXtKA7BkzQJ16LHiYgpFljCk724UCl
	 nCXVbMlTO4ZvmJZdM6/YgOrEMmwhGCcYPkfZ7gC2A/f9izUo0AUsLXkVDQ7Rb18z/J9t7
	 dDL4T+e1k9HjtDbzC0G6eq2oQf/wQIVqhoniaQXIrfcI4JAsQcqayAuf4IDyFP6riSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267038;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kzjXl1/6AfqZ9bIVioxf2lump7r04wPBis4dup/HfgM=;
	b=0/O9fG9gCAfZWuC8dILnTaUmBimZWqsvEG0KXIsvhQ5CG3ZNwPlLEUkE/DkRk8OvSqzN
	 1/3wcpwCClw4LJjWh0VZOkZQJpjy/MM6NajsiNMqjQ4cZhrMcR8rpQMUezmrD1MBl18eV
	 K2KyCEMHaUu1OHKx/qEzmCrNvmSx1C2NxQ8oOrWfkWkPCw0ylriiNmqCBDPcRsPGaP4uy
	 NFTQ/kNyk79GiWW71sUrZsdFTeRNQBpSJxHWDywDCwOyR/34FPkh7rT/6/MBIom07wz4e
	 MJaxeUxemWAQc7gBX2BsrFdInIE0I+wvSjsHBkQX+yHJ79DfNW6Ya6HAId6uyacHC/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MFIXYooT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14E80606A337;
	Thu,  3 Dec 2026 03:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MFIXYooT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D27961F00896;
	Thu,  3 Dec 2026 03:03:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267037;
	bh=kzjXl1/6AfqZ9bIVioxf2lump7r04wPBis4dup/HfgM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MFIXYooTqa+cQ1fufY+5T2FzH6vBY7ycfN7YTRCb++2LT4VgXpvw9dhVXr+YFQjW8
	 FKkJeJ2gY8LXIRETxb15XvsupKykwI6xTMmOKO4dgMrdZQY8NmpmwFE2UfJAfrPLVp
	 qrBUzncslVNAYxNpVIrSJ0oaGnoGVqXRHG+3Dwtirop8vL7HHKZCahaqcDmkv8xESB
	 3wN7e7GGX9ymwnTRRhDyQD8MfC3y7i5kFokV0kO8sEYFtN95TKNKxK22abznJ9l94u
	 KJxX14Mpkrz8tpc+5mjNMEMTbnfTAvBiLCfvhk634g4BIGSCA0YaIvbmT5uigSUVvV
	 8/fD+J6/GgE5Q==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	=?UTF-8?q?Otto=20Pfl=C3=BCger?= <otto.pflueger@abscue.de>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Dang Huynh <danct12@riseup.net>,
	Vladimir Lypak <vladimir.lypak@gmail.com>,
	Luca Weiss <luca@lucaweiss.eu>,
	=?UTF-8?q?Barnab=C3=A1s=20Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 0/3] MSM8917/MSM8937/MSM8953 fix prng
Date: Wed,  2 Dec 2026 21:03:33 -0600
Message-ID: <179626703010.392760.5702270938861612258.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261123-prng-fix-v2-0-042100ff94f3@mainlining.org>
References: <20261123-prng-fix-v2-0-042100ff94f3@mainlining.org>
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


On Mon, 23 Nov 2026 16:50:52 +0100, Barnabás Czémán wrote:
> On MSM8917/MSM8937/MSM8953 HW QRNG is configured by TZ.
> qcom-rng driver will not have access to the configuration registers.
> Change the compatible to qcom,prng-ee for skip the initialization sequence.
> 
> Compatbile changes are fixing this issue:
> Call trace:
>  qcom_rng_init+0x6c/0xe8 [qcom_rng] (P)
>  crypto_create_tfm_node+0x154/0x198
>  crypto_alloc_tfm_node+0xa4/0x1b4
>  crypto_alloc_rng+0x34/0x48
>  rng_bind+0x60/0xa8 [algif_rng]
>  alg_bind+0x15c/0x1f4 [af_alg]
>  __arm64_sys_bind+0xb8/0x120
>  invoke_syscall+0x6c/0x11c
>  el0_svc_common+0x98/0xe8
>  do_el0_svc+0x2c/0x3c
>  el0_svc+0x40/0x9c
>  el0t_64_sync_handler+0x88/0x134
>  el0t_64_sync+0x1a0/0x1a4
> 
> [...]

Applied, thanks!

[1/3] arm64: dts: qcom: msm8917: change prng compatible
      commit: 86338b4a5128b7394c7042c21f71ebcfb6ad05b6
[2/3] arm64: dts: qcom: msm8937: change prng compatible
      commit: 60d7053f8fb574a42200fdd9ed6290e12e0b03d2
[3/3] arm64: dts: qcom: msm8953: change prng compatible
      commit: e8b5fb061c3dedff4c13f0d0f9772ff0cada6706

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
