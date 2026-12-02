Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249176;
	b=Ksy3/BepjrXfAU4Tu+MUY8GbYstt4/f7t+gXlBvDpv38r9WdIENLNz/PoxHeMtjWXrn6
	 YnaJJk1GJXn7uBwLxtgdAq8TMIAk1xh8zX+PvgXb+Cu+3s41roxhpGhKoGQHlqmr3r6lt
	 i4SU2cTN+DvZTawZ02qhPSoFv4gR5Iwmo4iTwJYDBbZCC76MensuJEcDCcw+JAKRWWF8T
	 k6QJq4lUOKrm2pb6GmV629XLKoXXsxNDCLX06zdw8CQn2I53tDf7uNj6fC1cGwUpd/i46
	 Dhmfr5L4cHzjp0xaNIV/eFso2W9TrvV9GWgAtvUWKeRh8bm3eyExtfGyhTjC7UmC7Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249176;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FL50W6Ljow7AkanMkbnFg66UkS4cp1itqGi1vx1YpkA=;
	b=lpbP1ftlInCRVkSZMZSo6NOv4UdvR94898hUXOe/a/eofraLAT/AcqLKH1SjBR52LPIs
	 HBCOLRSmJ7KI8HkCfpwgN3tOKvslD/tAvvSWopjpbZJLrrHxlgfJlp+Dz7Q+bzSImW6iD
	 oP9V3zveqFOtqo8JUFTS5PA9uczPfaTmDXtlord4iS0pSwkWEQGX1k7dct1TujuFMukeK
	 1JLQNPOKuEJhGtX9O4IcuAhxBfJbs+p9hq9brpaOnNGemXD32/x3LkDbOZGDxmR+8TIqt
	 ZSFjwqeEDJeO0aT2V8LELpv7c/embSiksFQaoR1AsDER0rCQUcZsnLMrZ8WgqDQG4PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PfRD44yS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18B7C606A681;
	Wed,  2 Dec 2026 22:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PfRD44yS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE7401F0092B;
	Wed,  2 Dec 2026 22:06:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796249175;
	bh=FL50W6Ljow7AkanMkbnFg66UkS4cp1itqGi1vx1YpkA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PfRD44ySHeC/jOiVCOH/HRYZCLun7aqFWFijHX/Bula69O3R2Ap52kcuPYv3FebeX
	 ymNXp5qFjAj2I9RsBMNKzuSW6GYs6Pw/KHBc5OIWbU4EQ9W7iYsXW3ujSad6nAZT1B
	 QtJLAqMFcE6ADel/4l9ddrlunOo2LM27imeZMWcA8Tv0owQfkCGQQSLgQdkCMCV/xC
	 d2eXe9FcLwlxkXXiRCJzGKIGk3E+UkKhLAYsTeF7VvsuaZQ229/6wbTl/vZWqpnequ
	 R5XN2P7zgQUaT2PHN2tHWh9KvIuYdUIBAeGZi/93ByDedsllW2BD8VyJsC+jLLApJi
	 pn0FlsjvNQILA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Yijie Yang <yijie.yang@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 0/2] arm64: dts: qcom: Enable WCN7850 on Maili MTP
Date: Wed,  2 Dec 2026 16:05:58 -0600
Message-ID: <179624915610.215017.1362891449778562446.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201-wlan-bt-v3-0-c09de113daa1@oss.qualcomm.com>
References: <20261201-wlan-bt-v3-0-c09de113daa1@oss.qualcomm.com>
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


On Tue, 01 Dec 2026 14:04:48 +0800, Yijie Yang wrote:
> Enable WLAN and Bluetooth support for the WCN7850 on the Maili MTP
> reworked with the Hamilton module.
> 
> Patch 1 describes the shared PMU and PCIe WLAN function. Patch 2 adds
> the Bluetooth enable resources and UART connection.
> 
> 
> [...]

Applied, thanks!

[1/2] arm64: dts: qcom: maili-mtp: Add WCN7850 WLAN support
      commit: 15c47126848254523f1481a4ed1c7e29c8464936
[2/2] arm64: dts: qcom: maili-mtp: Add WCN7850 Bluetooth support
      commit: 72ceb6291a510b6266941cb7805827923bd82f04

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
