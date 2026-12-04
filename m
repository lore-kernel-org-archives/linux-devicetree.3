Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420436;
	b=jMrXjbjxps0dR1Ai39gjk4L77svgf6np3eh4DXq/5gYK8dkVt7S9ImhWveqd8C6z1lc2
	 gXzsrxxMyR3UEL+Mkfll9jM8D0aD6DM2I4ucvJ3Kdemv1aIycilNx6tu8VFhI00aj3r4W
	 eZJu7Y2Sx8RH0sxGWu91dW558jnwLR/CgMAQBu1yFgkUm8hGvHFfAsw/RZXZtIgQYhOnG
	 ErvfPFDiVoUiyQQNgFz1+l9wxdSRp1x3uydD84IC5miusPcO9VagyFTcSsbrPLVBxcSrY
	 mtVT0aul578Q2KxUc0HFDPGpPSnc7LOIn8HLiurerjg1l7c1X+KWdGzMUPF3pGRRj9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420436;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=216L3vTEmJMQSnuEUPrLHPZL2XDuQzJjG8zG4c+QgG0=;
	b=OGZBzaYpw7KD+aRD6MhPxoodYp8t6sykyU6r5FK0blWshEBMbKWC0nuK9GHD1GMwmL75
	 jIcIxwAwR7UBd+LIRFYkaTMXnTinZXIht45czEX3ocioDlJbbffy7+xOguGKM1lvq7NyX
	 Hxj7f2QppjveiMWYSqL1RobGjKQq/EUBe9dD0ZsJ0rBbVaXeQhBPtSS0GWVqYsBs4gNEI
	 9t2drRxySHdVjvXSxfFgRIvPw4EPTTNr5kYiR90d8T9DuZw+1vZJdexBwn8CKe+FSbeWV
	 vyikWYnzEIs5zKbHfjD124oFFdou4dezvSkZvea/9NlcTyYjNcqCfmGUneKmz9TW6qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DUho/Rmb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 598D260A260C;
	Fri,  4 Dec 2026 21:40:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUho/Rmb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 809431F00A11;
	Fri,  4 Dec 2026 21:40:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420436;
	bh=216L3vTEmJMQSnuEUPrLHPZL2XDuQzJjG8zG4c+QgG0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DUho/RmbSo8/wVSEHrMfevJsYBjwANm/eTkstVoCDOf6icnjGTeY0SOsC7oZCfn9c
	 uWGdanAjRMMrqtLzXnxkpnahMjmQtFxSl+jTGLNQslLOga1HbHInL/p9DoK0kEhk9H
	 cGnyhmoUCR0CvKp+cTgaeVMSTuH5N2m+joIMQwJt6+aGqW0+J6xH2X9hKQnWfZImOC
	 S8YupVGXwpmzxYsPA9wb4Ny1BG1ZVAGNVEIUixlkNyiX2G6jpUhxkrK4o0qMxDi1XL
	 qAXkIgqjkYmMKnk4C8e3UEpiOwONJvZt9x4e9SokttPTmDJWe1dTiHhfRgz6EA7Jn1
	 IdHJCGR8FujAA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Vladimir Zapolskiy <vz@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sm8350-hdk: Add display card overlay
Date: Fri,  4 Dec 2026 15:39:57 -0600
Message-ID: <179642031997.1328189.5398052713635744157.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261101213616.2433513-1-vz@kernel.org>
References: <20261101213616.2433513-1-vz@kernel.org>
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


On Sun, 01 Nov 2026 23:36:16 +0200, Vladimir Zapolskiy wrote:
> Add an overlay for the SM8350-HDK display card kit with the 1080x2340
> Visionox R66451 AMOLED DSI panel and the FocalTech FT3518 touchscreen.
> 
> The panel is connected to DSI0, which is alternatively routed to the
> LT9611UXC HDMI bridge, so disable the bridge and its supplies to enable
> the panel.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: sm8350-hdk: Add display card overlay
      commit: b807daa0268793c7ed089d78b136d489b3ce836f

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
