Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843612;
	b=oPq1GRXICrfXl4AF9e5gunGB1zfHu+PduA+fpKjE+cKEnw1y7KI8axeuLPaNpgXhHVoT
	 sM51MyN1/EpUomFKYEox7mafgbpMZ5mMiM7retE2mN6H9orZiAEguxYmahDLS2mL5uxOA
	 orbPdTN73oFjnaku4f87kqvSXq6wsrQy6yVPF6X7ePhZ4Hf1FPogTV0DThefNTPBR9dqm
	 7xG0XURnCNRYCj1Wdpxe0GXd5X+w8e5HFx1C5lDvT5bwm3ZRpCZDiry2w5WZsdyeGeaQD
	 Qf12B+PXedcwKucytxN5YdUadtuml7C2QcaOvZTpjM1YmRT3z0V5XFEXATEbr69uUog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843612;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TxYSdJJfHFMlTl+AIZrACPnoSsl0v9qAFR+akW0h6ns=;
	b=yJe0yxdWE1v0QegiRQ9KZ3poVn48KjmV9MHOqE69IY+ZBvd6N1FQ++AIUEr5FvXm4jqt
	 9EHP+jLaW2D2vYAh/mxomRdw5FqRBW7dR97qrT0GU2fXBACHg3xhCxYYpcFvCk6V4FME3
	 I9ZvNJafBwKLuhA+Vi99HJ+K/d/oBmGNUnSVJjIiEQiY0dZJ8JrZ7txfH3xaFbnijuC7m
	 VNMI483l+pCtVPdOMdf2BILzzQt1flXJmfg/vh1wSe+9YPCnd118IHicsKyddsYOqzv3h
	 ix+b23PVlSLD/8wF7a5NbAgcGg2ONq3IlT/eaU/88TMfu0xG6i4xcFAfDMMCdi6xv3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lyaWE7L5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11E18606A330;
	Wed,  9 Dec 2026 19:13:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lyaWE7L5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 372E81F00A15;
	Wed,  9 Dec 2026 19:13:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843611;
	bh=TxYSdJJfHFMlTl+AIZrACPnoSsl0v9qAFR+akW0h6ns=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lyaWE7L5c5B4ueqj8hLCm8yaG8cDKkOPSpycFYn81y0ak6Emq2HSe9+UrbUPh9OVy
	 OHDceR+Y/Mu1qH4oQiUSQKhtmar280bb0TElJiLQBMH64+Ozdt9yeQIQH6K8RQYZvC
	 GRPDrtUyDPrq5veM1B12KlmnzfRVis99BlYS6RU6FeD1IQqHuaoTIJ3LyJyr+BXzv8
	 Ebc8E7RkN2gjC92amfjK8ESFLgkHmWNsA8ZdxfJp4bQMXVsjvrutM53SRB+6luL4Tq
	 27TwB08Grgwmm8TnltJIo4f5LSaWR9aCZ6KKeTMqvMD1AuCnARusHVgIXqVaM5y+06
	 ODemCMZCeVRQw==
From: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	Jesse Casco <jesse.casco@gmail.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v2] arm64: dts: qcom: glymur-asus-zenbook-a16: Describe the IR LED
Date: Wed,  9 Dec 2026 13:13:17 -0600
Message-ID: <179684360132.665079.11045972623251806984.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209-topic-asus_irled-v2-1-da9142cfa542@oss.qualcomm.com>
References: <20261209-topic-asus_irled-v2-1-da9142cfa542@oss.qualcomm.com>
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


On Wed, 09 Dec 2026 15:56:43 +0100, Konrad Dybcio wrote:
> The Zenbook A16 features an IR LED, intended for use with the nearby
> HM1092 IR sensor. Describe it to let Linux drive it.
> 
> [Konrad: rewrite the commit message, drop unrelated hunks, rebase,
>  lower the torch current out of abundance of caution]
> 
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: glymur-asus-zenbook-a16: Describe the IR LED
      commit: 6005fcc00ee130ce730bd2b5935cb58231b0afef

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
