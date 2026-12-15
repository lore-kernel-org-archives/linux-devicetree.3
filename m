Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313076;
	b=o9s7QfHqeU6zjX82wYkFzu/3iqGmSUsQv5p/DCcUTsVZAKe2GHCq02E7bxkqyshKrvDF
	 apnqmE+5DA+0B1rPVCjEv3Kjdg6p2axMtOGQ6usrETTyvQFSi7MAmYqtFnaXjJTmPKHZg
	 wHTDBC4XoMeKzNwGcSorX8rt+a7mvuyiEXy6X/rL1vBK4vqZphDrFNUUlZWrH1lKrwWql
	 2XVk4K8QeT2SF3BMPgc8hMWrRETix/JEh75fiYtwG/TPPCxKhFrUhGMZitg0GlPVjJETE
	 PRoZhng6R9gJU2Nbx3dnMiGXY1eqPEwJ3LCMtXdxVmllllL1VEvm1B0A6madpFsz31Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313076;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/IXmU664kyyWtd/8Pz1ApPP4Ka/qRiRXPsW5wtr5OlI=;
	b=slTgf4KO3re1crD8grwccKJDHdxfUQrbZ3fSiIspRjvnZw9YnewR3stwts8S5KDNaiIo
	 BpvVVXQW0LcP9oOXNxoyMQaLkgfcoEOvskfRjM3MwyEe1m3hCcC6Nuo4aze3EiHHYfHxq
	 M6togk3BTlWfkW0WRcHrSWUU96vVsiNrA5DieSZh6xFwO/cqf2MSTU7+BeEeK5r9OaP2/
	 KPy9tarkyV7fWwJw2tmmma+W4lLvdUJuDgnseblAZNF/Z791sXxGWrEml2rGEJoKcp3ID
	 IYYjWHcRtvADnFMPNu4fcDOZbF8sh209F/Xh8MWN2bkRBHMpY+lZC4pZW7eMsEtq8LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVOBSwoF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40611606A31D;
	Tue, 15 Dec 2026 05:37:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVOBSwoF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1125D1F00936;
	Tue, 15 Dec 2026 05:37:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797313075;
	bh=/IXmU664kyyWtd/8Pz1ApPP4Ka/qRiRXPsW5wtr5OlI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NVOBSwoFhviEwJalWHsEteMII+Tau8VPX66effkShahFlrSHgxVJ7R3EHGj9ui0JX
	 JB7pCTpF8uK6tTZkvFcyRgbBaFgeQvCMaDwamlb1rDKmkZk1ObPUMizzlEPvr5k2Uh
	 DUO4c+VuJKafvm4uo/ils6x+hpdBGSOVKEpD+9TyPF4JxnhQx7fyGvYg2NKVSLmHyI
	 GYS3TXMIy0l/YOE1Knojf+87M7HYcb+auFta/7syAIGY5xuaBJc8GD+UlfBBJwWnp0
	 7C2m9xu4N3+b8ex7RnW/wAMopeU5TPnGA7GX5QovQsZ+DFLywLNzqYotwq0JoBUFG0
	 Voub4gsuqfYnQ==
Date: Tue, 15 Dec 2026 06:37:52 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Devon Openheim <devopenm@proton.me>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH v3 1/2] dt-bindings: arm: qcom: Document Motorola Moto
 G5S (montana)
Message-ID: <20261215-unbiased-delightful-quokka-fc4e3e@quoll>
References: <20261214-b4-montana-dts-v3-0-865f84ac41c8@proton.me>
 <20261214-b4-montana-dts-v3-1-865f84ac41c8@proton.me>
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
In-Reply-To: <20261214-b4-montana-dts-v3-1-865f84ac41c8@proton.me>


On Mon, 14 Dec 2026 07:42:15 +0100, Devon Openheim wrote:
> Add the motorola,montana compatible for the Motorola Moto G5S,
> based on the MSM8937 SoC.
> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---
>  Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




