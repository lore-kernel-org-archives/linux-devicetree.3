Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453996;
	b=HrJ1jlu5a9JdWdaDu9UZXbg1vgxzS4vlPljOpoUCtyrIkx6pXG3qV9GtSQ2vs28gvkvV
	 grb+ztsQLIyisviJ3GQ+QaK9H/b8b6gEDoJmcvduWykVyQHyO9+Nmzx3r/sWc2xVVhQPZ
	 69w/Zps3cPJqr4Eb1KRDtl/xNke7rMaLojaGgeWj0Uj92FEyK88PoJQNQ9MeU3+TbB0e9
	 MwV1v/fadRVwPvBabbBeDQov+CcwnJauG2ng9AkEl6fVXwwhdkwDsRX6C4NTXe5NEwRY9
	 azfQ2uxIvtr9AT1TEVIs7JEEgFapJApdEVqXxhbN9AJt9tuwFxCIbP4j4ShwAUd2DtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453996;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3dSRGTQajk5QANHXIAVNV/Z4XZ9COQiX5U3nLm3qwaA=;
	b=VPVIbi6QvgOLlZb3wEyv6C2Ss+TXNMzqwgomjXKUE85y9x2v/Aiiu8J1o2rPkJu+Q38q
	 Ico9uQXOT1/vKDUMcaytxtk9WAh0jGlnq72MLQRkuI+WsFZQ++9Na6D3x1M7IpvreXFMz
	 WUdw+e4dovrymbUgLIftI0yvPcKRIWvpbwBhkjag7WME1aF6TO16R6Qu7acF+ootrO/Fu
	 LwBnGJ59tfJartTZhMfVy97pWkfRt8QQMJRgbfgk1PhLNmyboNnEAetJB1aKDlGeeB/+O
	 8BKYKriybXcL8nDKduxRxkEs2zVai7JlFwpoHYKoOlnA0v9ej618qpkpRsRpV5dtEZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEaRTqgy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A843606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 10:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEaRTqgy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB0201F000DD;
	Mon, 28 Dec 2026 10:33:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798453995;
	bh=3dSRGTQajk5QANHXIAVNV/Z4XZ9COQiX5U3nLm3qwaA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MEaRTqgyOf6YJ1D1w1B91aduWMCF1wRKDI/Zjc6ayoWz1Wan4vuyKZg68jbxNBcxn
	 3vKXeZAZIZw6hXuxiyYeL0OjHd4DLDwlKbOMeoZgJh6posUvespr41PLevurtpVEVK
	 Xa97mSpXiM3lkGf6Oi70+BpMFS8JCEmCcOWjAG1LXncnGdPwu6+OwLkCWCCHWonTUn
	 +tJUgYnJ7Q4NL1eB35n7Z4CmmDVJ+9M83qN9WxNCr89G5DJ+SEr+mfIQ1qnrP/7Mq7
	 UmiG1KN7RvXkha1OcMjxuY7qlp/KeULMDdfwcfd/hO34pTxNS+sHFtKvdJzpJrFUyQ
	 +5aaU2AOcp80Q==
Date: Mon, 28 Dec 2026 11:33:11 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Brad Fitzpatrick <brad@danga.com>
Cc: David Airlie <airlied@gmail.com>, linux-rockchip@lists.infradead.org, 
	Sandy Huang <hjc@rock-chips.com>, Conor Dooley <conor+dt@kernel.org>, 
	Rob Herring <robh@kernel.org>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
	Simona Vetter <simona@ffwll.ch>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Heiko =?utf-8?Q?St=C3=BCbner?= <heiko@sntech.de>, linux-arm-kernel@lists.infradead.org, 
	Andy Yan <andyshrk@163.com>, Maxime Ripard <mripard@kernel.org>, 
	Shawn Lin <shawn.lin@rock-chips.com>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	Damon Ding <damon.ding@rock-chips.com>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Subject: Re: [PATCH v2 2/3] dt-bindings: arm: rockchip: add NanoPi R3S-LTS
 board
Message-ID: <20261228-innocent-defiant-hippo-63cbbc@quoll>
References: <20261227-bradfitz-vop2-endpoint-interface-id-v2-0-5b0e8bfa7c11@danga.com>
 <20261227-bradfitz-vop2-endpoint-interface-id-v2-2-5b0e8bfa7c11@danga.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261227-bradfitz-vop2-endpoint-interface-id-v2-2-5b0e8bfa7c11@danga.com>


On Sun, 27 Dec 2026 16:14:11 +0000, Brad Fitzpatrick wrote:
> The LTS revision of the NanoPi R3S is distinct hardware from the original
> (FriendlyELEC's comparison shows it gained an HDMI output, a speaker
> interface, and a third button), so it gets its own board compatible
> for the upcoming board dts.
> 
> Signed-off-by: Brad Fitzpatrick <brad@danga.com>
> ---
>  Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




