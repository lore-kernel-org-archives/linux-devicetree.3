Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427438;
	b=hoLYjMxR8p7pjU6ckzv+S8q2Q+E547YKfwuRqqAm+WD57iuc0oDYt4kt6hxAZOomCuii
	 ZmucbE3eBGuqTKo1AN1YUxEHCjYMF0kRmwNSbDuZdgRfJebS0/0wLo6xcJGjyNrIdgCLk
	 b/IuvF/oOLobfXFHfHyTy9u2uH69yVNshPZeIsufyN53GoEqb+2tHZ+ygxnWQeF3Fh6dI
	 njDyhcVVVFiQyp5ARRfHcQII6x7qnCnb3ITWFc9QxIzevvEOHKNbvVo1Yfs0rjnxjzgV/
	 pENY3LNJj4+/NEm4f9MhZ0qSXewpx7Mxg8FNZgH8YRMkf6DzvRzKrT0cSVjCJ46aQUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427438;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hu/Wl4EGXQ1DbXrnot0TSCkR6wCY7vN56RFc88DcaJw=;
	b=nKXdAxwm80XMwLQnMfsPpzBEYHwo4/VHveOFuWEMK9ORCHAkof/ExGOAQ2JoU1EyWz6s
	 AJ6vS/CoDwrlfCw3TI8ZjZpBEiiD29FK86C2Ul2UmXhpFe8TFfesx/+E9j1DwZs7iJkai
	 wR0h0gw8xIO0KlwsGSHfmb8rMkIoAWbeAx/tyM0/oUEiGPuuNafPMM50tf1Da5Jhoarvg
	 ibUZeN+XushWul2VJayQQWqqSJrHmoJi8ali5i3bG0lNa9TUTgx3Q5ws2UoDYPkj2F4nt
	 WJmd2wmETC8hW9N2ZTXJJCiZMqu76uyeUnLgixupumMFIz/0DZHxuo/2FESkPjpTtag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9BMZ4Dc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07AE6606BA18;
	Fri,  4 Dec 2026 23:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9BMZ4Dc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E82221F00A22;
	Fri,  4 Dec 2026 23:37:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427437;
	bh=hu/Wl4EGXQ1DbXrnot0TSCkR6wCY7vN56RFc88DcaJw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X9BMZ4DcNybChkeUs4tAsIfRhf6l4lPJwkPyf7Gf/f32lFmf56z4IQAFCbLiUUS9u
	 KHbR/VebKodKjQbcRlycEt8C2iOmTL5Mwops+Ku2D3u/r/lXLL/YdDjbzSbRyRepJB
	 VHG4OoP15mOBtLkrMyneJ8jlZR1EUzXWzLCntX4RdFV8j4WipL6jUHPT2rNPVN7RQm
	 m0cMunOLQDOPU1840WjIcDKFUEuFzn5JsN4gDAPwVrH0taPetanxsmYHM2RCU4/SJ+
	 eOGzTU59tzEuhwtmefiRbWEiIcEVOda848EWsPu50Cw0tGXZ5jEfgb997d4M1IcZVm
	 GeBDz5iGPJAVg==
From: Bjorn Andersson <andersson@kernel.org>
To: shengchao.guo@oss.qualcomm.com,
	konradybcio@kernel.org,
	Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
Cc: bartosz.golaszewski@oss.qualcomm.com,
	abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	Jie Zhang <jie.zhang@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v2] arm64: dts: qcom: nord: widen SoC bus to 40 bits
Date: Fri,  4 Dec 2026 17:36:35 -0600
Message-ID: <179642739326.1649732.8866131038462771305.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128032358.3754156-1-zhangfei.gao@oss.qualcomm.com>
References: <20261128032358.3754156-1-zhangfei.gao@oss.qualcomm.com>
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


On Sat, 28 Nov 2026 11:23:58 +0800, Zhangfei Gao wrote:
> Nord exposes System RAM in the upper DDR window starting at
> 0x8800000000, beyond the current 36-bit bus range. DMA mappings for
> pages in this window are therefore treated as unreachable and may fall
> back to SWIOTLB.
> 
> Widen ranges and dma-ranges to 40 bits so capable devices can address
> the complete DDR map. Devices with narrower address limits must
> constrain their DMA masks individually.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: nord: widen SoC bus to 40 bits
      commit: af534dd07eb74b1dca7d8df7dfe9397a7165364f

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
