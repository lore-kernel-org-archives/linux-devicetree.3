Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413356;
	b=cY094S/09bjL0u2JIf5vzE6RAKxnCJaIsGbZTfmrtxT/AGU69p3u7i6ZBN+zoBom0zrX
	 s2EIz/ccv8r3KODsZiXQY5OhXqNou0CTPhLzLo6foJ/U2c24FyaFG2OdBDJvCv88Schl8
	 B0laRH5LXOIb7VPenCzFUsFiRzYW0RxbD783WVTmXQ72V+5CUxTi9V0v8SoSmCsb0vR0w
	 yi18RodO1AprY+ww8z5jeELwVFofWuPOHuWCeo6FjR3DdJq4QfIe6yQDWpgiph8ixcjJ7
	 my7thLbk+FXPG/x/r6h0c5hKGGcz33eEjmmRiIdm/6b9db6YyZktfZlAmTYdZ22Lhxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413356;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QPXu+GWu3sWfdZJAa9vNDuxESmiglW/eafVaAHoQq+w=;
	b=DgwkamGJHWOHarpT6hGmTmMyNQ835HwYzBcraJynyTmTJZS4tcKaXtpb3LBoKGBsp80O
	 xs1DsQRpqPgw9/PQBGjv+tBM0EaogWvJAndYO8HPgkwGA93PNPB3WcdmSNVLH1IRYcTmB
	 fRPLSmd66AcdZYTqV99nNpWthwSuHIVTsBBdWenz4On0xXh87aLO0dcpe5a4c5Bb5ys4K
	 WjXJ4WNBJ7xDPCVPwd6aVqrjH3N0ase3nqZSZLnKl3vGP30UcUAWyzhYgTnSDUx9dgOn4
	 ecwoQk7onG7l1SBuquS3kA0Gw6YRlIJ00pTlzwXWMS7lgzwOWY/Q4Pew7fhwV0XosCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M1b44Aey;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F85F60A2627;
	Fri,  4 Dec 2026 19:42:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M1b44Aey
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F6991F00A1B;
	Fri,  4 Dec 2026 19:42:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413356;
	bh=QPXu+GWu3sWfdZJAa9vNDuxESmiglW/eafVaAHoQq+w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M1b44Aeyb77BCqpvjInaTLdbZAuLYtC54MUf33IkWeuiyE55KR+tnunQZHkdErNut
	 c6z+KT/XCtMnjYviQwxX0M5XzSWC7PDr+OjKJaI37PEL4CC6+L0yyVP4gSryDCPXpS
	 aJ10MbC/WoLDD1/FjDiSoffekfI/I0Vo0FKgiuLKK3BhwfmjBN3+8iTgLiMG3uoJ3N
	 TAmN0rMwFAwP0aMaDew42IAS1zM/T7nRmLrzJy2IGhF/qyTBjgM9JsrPKk1QT+bu33
	 9gaQ2dNWvlw4z+2ntseDqF4aDcL6wcqCuvx2sjiPgrKnY/+fSnBV7MFyvdL+9fY/hS
	 0j79K0Cmo02zg==
From: Bjorn Andersson <andersson@kernel.org>
To: devicetree@vger.kernel.org,
	Kaipeng Zeng <kaipeng94@gmail.com>
Cc: linux-arm-msm@vger.kernel.org,
	conor+dt@kernel.org,
	krzk+dt@kernel.org,
	robh@kernel.org,
	abelvesa@kernel.org,
	konradybcio@kernel.org
Subject: Re: (subset) [PATCH v6 0/3] Add device tree for Acer Swift Go Pro AI (SFA14-11)
Date: Fri,  4 Dec 2026 13:42:11 -0600
Message-ID: <179641334375.1124094.3483869838963258932.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261030064149.14736-1-kaipeng94@gmail.com>
References: <20261030064149.14736-1-kaipeng94@gmail.com>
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


On Fri, 30 Oct 2026 14:41:46 +0800, Kaipeng Zeng wrote:
> The work started with x1-crd.dtsi as initial template.
> HDMI refers to ThinkPad T14s.
> Bluetooth refers to x1-crd.dtsi from the ubuntu-concept kernel [1].
> PWM brightness control refers to Ratizux's GitHub repository [2].
> 
> Tested on linux-next (next-20261027: 151a134a) / Ubuntu 26.04 LTS.
> 
> [...]

Applied, thanks!

[2/3] arm64: dts: qcom: Add support for Acer Swift Go Pro AI (SFA14-11)
      commit: 7bde0047368525887368ddf112ab590d2da6ea45

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
